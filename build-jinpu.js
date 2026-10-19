'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const assert = require('assert/strict');
const root = __dirname;
const template = fs.readFileSync(path.join(root, 'jinpu-template.html'), 'utf8');
const prompt = fs.readFileSync(path.join(root, 'outputs', 'jinpu-agent-prompt.txt'), 'utf8');
assert.equal((template.match(/__JINPU_PROMPT_JSON__/g) || []).length, 1);
const html = template.replace('__JINPU_PROMPT_JSON__', JSON.stringify(prompt).replace(/</g, '\\u003c'));
const scripts = [...html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/g)];
for (const [, attrs, code] of scripts) {
  if (!attrs.includes('application/json')) new vm.Script(code);
}
const context = vm.createContext({});
const dataCode = scripts.find(s => s[1].includes('lesson-data'))[2];
vm.runInContext(dataCode, context);
const core = context.JinpuCore;
assert.equal(core.knowledge.length, 5);
assert.equal(core.qa.length, 12);
assert.equal(core.quiz.length, 6);
const ids = new Set(core.sources.map(s => s.id));
for (const item of [...core.knowledge, ...core.qa]) {
  for (const ref of item.refs) assert(ids.has(ref), 'Missing source: ' + ref);
}
for (const item of core.quiz) {
  assert(ids.has(item.ref));
  assert(item.answer >= 0 && item.answer < item.options.length);
}
assert.equal(core.filterQuestions('').length, 12);
assert(core.filterQuestions('蛋白A').some(r => r.item.q.includes('蛋白 A')));
assert(core.filterQuestions('mrsa').length >= 3);
assert.equal(core.filterQuestions('不匹配的词语xyz').length, 0);
assert.equal(core.scoreAnswers([]), 0);
assert.equal(core.scoreAnswers(core.quiz.map(q => q.answer)), 6);
assert.equal(core.scoreAnswers(core.quiz.map(q => (q.answer + 1) % q.options.length)), 0);
const promptCode = scripts.find(s => s[1].includes('prompt-data'))[2];
assert.equal(JSON.parse(promptCode), prompt);
assert(html.includes('未连接大模型'));
assert(!html.includes('__JINPU_PROMPT_JSON__'));
const allIds = [...html.matchAll(/\bid="([^"]+)"/g)].map(m => m[1]);
assert.equal(allIds.length, new Set(allIds).size, 'Duplicate HTML id');
for (const [, target] of html.matchAll(/\bdata-(?:panel|go)="([^"]+)"/g)) assert(allIds.includes(target));
const appCode = scripts.find(s => s[1].includes('app-code'))[2];
for (const [, id] of appCode.matchAll(/\bel\('([^']+)'\)/g)) assert(allIds.includes(id), 'Missing element: ' + id);
assert(!/<script[^>]+src=/.test(html), 'Expected no external scripts');
assert(!/\bfetch\s*\(/.test(appCode), 'Expected offline behavior');
fs.writeFileSync(path.join(root, 'outputs', 'jinpu-agent.html'), html, 'utf8');
console.log(JSON.stringify({result: 'PASS', output: path.join(root, 'outputs', 'jinpu-agent.html'), modules: core.knowledge.length, presetQuestions: core.qa.length, quizQuestions: core.quiz.length, sources: core.sources.length, htmlBytes: Buffer.byteLength(html), promptBytes: Buffer.byteLength(prompt), checks: ['script syntax', 'reference integrity', 'question filters', 'score boundaries', 'prompt equality', 'unique IDs', 'navigation targets', 'offline behavior'], note: 'Static and pure-function checks only; not browser rendering or live LLM tests.'}, null, 2));
