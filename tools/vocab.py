"""Flag new words in staged exercises and answers, including edited confirmation questions."""
from pathlib import Path
import argparse, re
from collections import defaultdict

ROOT=Path(__file__).resolve().parents[1]
STAGE=ROOT/'ja/volumes'
BLOCK=re.compile(r'^#(exercise|answer)\("([^"]+)"(.*?)^\]', re.M|re.S)
TERM=re.compile(r'[一-龠々]{2,}|[ァ-ヶー]{3,}')
# Each replacement has been reviewed for this book. Different books may teach
# these terms explicitly, so never replace a word globally across the series.
REVIEWED={
    'v01':{'制動距離':'止まるまでの距離','力積':'力の時間についての積分'},
    'v03':{'倒立振り子':'上向きに立てた振り子','時定数':'時間の目安',
           '定常状態':'時間が十分にたったときの状態','半値全幅':'共鳴の幅',
           '包絡線':'振れ幅の減り方','固有振動数':'物体自身の振動数','周波数':'振動数'},
    'v09':{'駆動':'押す力','特解':'押す力と同じ角振動数で振動する部分',
           'モード':'基準振動','励起':'ゆさぶる','鞍点':'鞍の形','重根':'重解',
           '直交射影':'内積で取り出す','並進':'平行移動','時系列':'時間に沿った記録',
           '線形結合':'重ね合わせ','節に置いた':'動かない位置に置いた'},
}
def plain(s):
    s=re.sub(r'//[^\n]*','',s)
    s=re.sub(r'\$[^$]*\$',' ',s)
    return re.sub(r'#study-ref\("[^"]+"\)','',s)

def scan(v,source):
    # Align an answer with what had actually appeared before its question.
    seen=''
    earlier={}
    flags=[]
    new=defaultdict(set)
    for key in ['front']+sorted(k for k in source if re.fullmatch('sec[0-9]+',k))+['back','review']:
        s=source.get(key,'')
        cursor=0
        for m in BLOCK.finditer(s):
            seen+=plain(s[cursor:m.start()])+'\n'
            earlier[m[2]]=seen
            cursor=m.end()
        if key.startswith('sec'): seen+=plain(s[cursor:])+'\n'
    for key,s in sorted(source.items()):
        if re.search(r'[\w)]!=',s):
            raise ValueError(f'{v}/{key} で != が直前の文字に接しています。階乗なら ! =、不等号なら前後に空白を入れてください')
        for m in BLOCK.finditer(s):
            where=key+':'+m[2]
            segment=plain(m[3])
            for word,hint in REVIEWED.get(v,{}).items():
                if word in re.sub(r'\s+','',segment):
                    flags.append((v,where,word,hint))
            for term in TERM.findall(segment):
                if term not in earlier.get(m[2],'') and term not in ('入口','テスト','到達','初見問題','確認問題','例題','問題','解答','計算','方法','理由','説明'):
                    new[term].add(where)
    return flags,new

def regress():
    for v,word,kind in [('v03','倒立振り子','exercise'),('v09','駆動','exercise'),('v09','特解','exercise'),('v01','制動距離','answer')]:
        body=f'#{kind}("s1.1", [1.1])[\\n{word}\\n]'.replace('\\n','\n')
        flags,_=scan(v,{'sec01':body})
        assert flags and flags[0][2]==word
    flags,unseen=scan('v02',{'sec01':'高さを測る。\n#exercise("s1.1", [1.1])[\n偏光板\n]\n偏光板の意味'})
    assert '偏光板' in unseen and not flags

def check(v,d,report=False):
    source={p.stem:p.read_text() for p in sorted(d.glob('*.typ'))}
    if 'review' not in source or 'review-ans' not in source: raise ValueError(f'Build {v} first')
    flags,new=scan(v,source)
    if flags: raise ValueError(('本文の用語と照合',flags))
    if report:
        for word,places in sorted(new.items()):
            print(v,word,','.join(sorted(places)))
    print(v,'既知の表記漏れなし。本文に先行用例が見当たらない候補',len(new),'件（一般語を含む）')
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('volumes',nargs='*',type=int)
    parser.add_argument('--report',action='store_true')
    args=parser.parse_args()
    regress()
    for v in args.volumes or range(1,64):
        name=f'v{v:02d}'
        check(name,STAGE/name,args.report)
