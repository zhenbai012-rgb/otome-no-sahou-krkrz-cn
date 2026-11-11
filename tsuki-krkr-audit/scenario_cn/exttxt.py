#encoding=utf-8

import os
import re

path1='0本編'
path2='puretxt'
path3='本編'

patSaveScene=re.compile(r'\^savescene,([^,]*),(.*)')
def getPureTxt(ls):
    i=0
    nl=[]
    while i<len(ls):
        l=ls[i].lstrip('\t')
        if len(l)==0:
            i+=1
            continue
        mo=patSaveScene.match(l)
        if mo:
            nl.append(mo.group(1)+','+mo.group(2))
        elif not (l.startswith('^') or l.startswith('@') or l.startswith('％') or
                l.startswith('\\')):
            nl.append(l)
        i+=1
    return nl

repChars2=[
    ['・','·'],
    ['◯','○'],
    ['♪','☆'],
    ['´','`'],
    ['ﾉ','丿'],
    ['【','亂'],
    ['】','亃'],
    ['％','亾'],
    ['＠','仐'],
    ]
def packPureTxt(lso,lst):
    i=0
    nl=[]

    for j in range(len(lst)):
        for rep in repChars2:
            lst[j]=lst[j].replace(rep[0],rep[1])
    j=0
    
    while i<len(lso):
        l=lso[i].lstrip('\t')
        if len(l)==0:
            nl.append(b'')
            i+=1
            continue
        mo=patSaveScene.match(l)
        if mo:
            left,right=lst[j].split(',')
            nl.append(("^savescene,"+left+','+right).encode('936'))
            j+=1
        elif not (l.startswith('^') or l.startswith('@') or l.startswith('％') or
                l.startswith('\\')):
            nl.append(lst[j].encode('936'))
            j+=1
        else:
            nl.append(lso[i].encode('932'))
        i+=1
    return nl

repChars=[
    ['・','·'],
    ['◯','○'],
    ['♪','☆'],
    ['´','`'],
    ['ﾉ','丿'],
    ]

isPack=True

if not isPack:
    for f in os.listdir(path1):
        stm=open(os.path.join(path1,f),'rb').read().decode('932')

        for rep in repChars:
            stm=stm.replace(rep[0],rep[1])

        ns=getPureTxt(stm.split('\r\n'))

        open(os.path.join(path2,f.replace('.s','.txt')),'wb').write('\r\n'.join(ns).encode('u16'))
else:
    for f in os.listdir(path1):
        lso=open(os.path.join(path1,f),'rb').read().decode('932').split('\r\n')
        lst=open(os.path.join(path2,f.replace('.s','.txt')),'rb').read().decode('u16').split('\r\n')
        ns=packPureTxt(lso,lst)

        fs=open(os.path.join(path3,f),'wb')
        fs.write(b'\r\n'.join(ns))
        fs.close()
