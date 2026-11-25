# -*- coding: utf-8 -*-
"""
QLIE 表达式 -> TJS 表达式翻译

QLIE 的变量语法与 TJS 接近，但不能直接求值：
  - 裸标识符      mizflag / ResultInt / SelfFileName      -> Q.mizflag
  - 井号前缀      #Afteropen / #SystemVoice               -> Q.Afteropen
  - 数组下标      ResultBtnInt[0] / Game_ClearFlag[16]     -> Q.ResultBtnInt[0]
  - 逻辑运算符    && || !  (TJS 同样支持，保留)
  - 位与          单 & 在 QLIE 里当布尔与用               -> &&
  - 字符串/数字   原样保留
"""
import re

KEYWORDS = {
    "true", "false", "void", "null", "new", "this", "in", "instanceof",
    "typeof", "delete", "int", "real", "string", "octet", "if", "else",
    "return", "function", "var", "while", "for", "do", "switch", "case",
    "break", "continue", "try", "catch", "finally", "throw", "class",
    "extends", "property", "setter", "getter", "super", "global",
}

TOKEN_RE = re.compile(r"""
    (?P<str>"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*')
  | (?P<num>0[xX][0-9a-fA-F]+|\d+\.\d+|\d+)
  | (?P<id>[\#]?[A-Za-z_\u0080-\uffff][A-Za-z0-9_\u0080-\uffff]*)
  | (?P<op>&&|\|\||==|!=|<=|>=|\+\+|--|\+=|-=|\*=|/=|\S)
""", re.VERBOSE)

PREFIX = "Q."


def translate(expr, declared=None):
    """把 QLIE 表达式转成 TJS 表达式。declared 可给出已知变量集合（未用到）。"""
    out = []
    pos = 0
    prev_tok = None
    for m in TOKEN_RE.finditer(expr):
        if m.start() > pos:
            out.append(expr[pos:m.start()])
        pos = m.end()
        kind = m.lastgroup
        text = m.group()
        if kind == "str" or kind == "num":
            out.append(text)
        elif kind == "id":
            text = text.lstrip("#")
            if text in KEYWORDS:
                out.append(text)
            elif prev_tok == "dot":
                out.append(text)          # 属性名，不加前缀
            else:
                # QLIE exposes ResultStr's default member as slot zero. TJS
                # arrays have no matching scalar string comparison behavior.
                suffix='[0]' if text=='ResultStr' and not expr[pos:].lstrip().startswith('[') else ''
                out.append(PREFIX + text + suffix)
        else:                              # 运算符
            if text == "&":
                out.append("&&")           # QLIE 把单 & 当布尔与
            elif text == "=":
                out.append("==")           # 条件里的 = 一律视为比较
            else:
                out.append(text)
            prev_tok = "dot" if text == "." else None
            continue
        prev_tok = None
    if pos < len(expr):
        out.append(expr[pos:])
    res = "".join(out)
    # Q.#Name 这种形式（井号写在前面）要修正成 Q.Name
    res = re.sub(r"\bQ\.#", "Q.", res)
    res = res.replace("Q.Q.", "Q.")
    return res


ASSIGN_RE = re.compile(r"^([#A-Za-z_][\w#\[\]]*)\s*(=|==|\+\+|--|\+=|-=|\*=|/=)\s*(.*)$", re.S)


def translate_assign(stmt):
    """把 QLIE 赋值语句转成 TJS。返回 (目标名, TJS 表达式) 或 None。"""
    s = stmt.strip().strip(",")
    m = ASSIGN_RE.match(s)
    if not m:
        return None
    target, op, rhs = m.group(1), m.group(2), m.group(3)
    if op == "==":
        op = "="
    tname = target.lstrip("#")
    if op in ("++", "--"):
        return tname, f"{PREFIX}{tname}{op}"
    if rhs == "":
        return None
    if op == "=":
        return tname, f"{PREFIX}{tname} = {translate(rhs)}"
    return tname, f"{PREFIX}{tname} {op[0]}= {translate(rhs)}"


if __name__ == "__main__":
    samples = [
        'ResultInt==1', 'ResultBtnInt[0]==1', '(mizflag >= yurflag)&(mizflag >= minflag)',
        '#Afteropen==1', 'lunflag < 3,', 'RouteName=="ルナ"',
        '(yurflag <= 1)&&(mizflag <= 1)', 'SPOpenflag=1', '#SystemVoice="瑞穂"',
        'Game_ClearFlag[0] = 1',
    ]
    for s in samples:
        print(f"{s!r:52} -> {translate(s)!r}")
    for s in ['badendflag=1', '#SystemVoice="瑞穂"', 'yurflag++']:
        print(f"assign {s!r:30} -> {translate_assign(s)}")
