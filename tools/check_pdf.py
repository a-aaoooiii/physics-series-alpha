"""Check rendered navigation and subquestion clearance. Requires Poppler and pypdf."""
import re, subprocess, sys
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree as ET
from pypdf import PdfReader

def check_references(path, pairs):
    """Regression examples for this edition, including two different roles on one line."""
    vol=re.search(r'v(\d+)-(?:study|v[0-9])',Path(path).name)
    if not vol:
        return
    raw=subprocess.check_output(['pdftotext','-layout',path,'-'],text=True)
    pages=['']+[re.sub(r'[\s\u2060\u200b]', '',p) for p in raw.split('\f')]
    assert not re.search('単元[A-Z][0-9]|の到達確認',''.join(pages)), 'editorial metadata'
    def find(title):
        indices=[n for n,p in enumerate(pages) if title in p]
        assert len(indices)==1, (title,indices)
        return indices[0]
    def check_link(source_text,dest_text):
        source,target=find(source_text),find(dest_text)
        assert (source,target) in pairs, (source,source_text,target,dest_text)
    def home_link(title):
        assert (2, find(title)) in pairs, title
    for k in 'ABCDEFGHIJKL':
        q=pages[find('応用問題'+k+'問題へ')]
        assert q.count('問題へ')==q.count('関連節')==q.count('出題内容'), ('split answer', k)
    text=''.join(pages)
    def glossary():
        hits = [
            n for n, page in enumerate(pages)
            if page.startswith('記号・用語')
            and (2, n) in pairs
        ]
        return len(hits) == 1
    if vol[1]=='63':
        assert not any(w in text for w in ('別冊','??','upright','bold','∼','％','である','寄与','働','ることができ'))
        assert glossary() and '測定値とその不確かさは同じ単位' in text
        assert not re.search(r'(?m)^[ \t\u2060\u200b]*[、。）」』：！？％%・ぁぃぅぇぉっゃゅょァィゥェォッャュョー]',raw)
        home_link('計算例振り子の周期を10回測る')
        titles=('同じはかりで量った差','2つの時計で測った時間','中心差分に残る項',
                '隣に広がる熱','棄却した後の記録','1つ遅れたパルス')
        heads=('平均と標準偏差','最小2乗法とテイラー展開','運動方程式と相空間','行列と格子','フーリエ変換と統計力学')
        keys=[('例題'+t,'') for t in titles]+[('前提事項の問題'+str(n),t) for n,t in enumerate(heads,1)]
        keys += [(f'確認問題{i}.{j}','') for i in range(1,13) for j in range(1,4)]
        keys += [('巻末問題'+str(i),'') for i in range(1,9)]+[('応用問題'+k,'') for k in 'ABCDEFGHIJKL']
        for key,title in keys:
            check_link(key+title+'解答へ',key+'問題へ')
            answer=pages[find(key+'問題へ')]
            assert answer.count('問題へ')==answer.count('関連節')==answer.count('出題内容'), key
        return
    if vol[1]=='62':
        assert not any(w in text for w in ('別冊','??','upright','bold','∼','％','である','寄与','働','ることができ'))
        assert glossary() and '確率振幅と確率は無次元' in text
        home_link('計算例状態から、ブロッホ球の上の点を求める')
        titles=('2つの振幅の位相差','相関の符号を読む','準備の記録をなくしたら','補正を1つ省くと',
                '2つの経路が消し合う出力','同じ測定値を返す2つの誤り')
        heads=('行列と固有値','測定と時間発展','スピンとパウリ行列','2つのスピンの相関','離散フーリエ変換とエントロピー')
        keys=[('例題'+t,'') for t in titles]+[('前提事項の問題'+str(n),t) for n,t in enumerate(heads,1)]
        keys += [(f'確認問題{i}.{j}','') for i in range(1,12) for j in range(1,4)]
        keys += [('巻末問題'+str(i),'') for i in range(1,9)]+[('応用問題'+k,'') for k in 'ABCDEFGHIJKL']
        for key,title in keys:
            check_link(key+title+'解答へ',key+'問題へ')
            answer=pages[find(key+'問題へ')]
            assert answer.count('問題へ')==answer.count('関連節')==answer.count('出題内容'), key
        return
    if vol[1]=='61':
        assert not any(w in text for w in ('別冊','??','upright','bold','∼','％','である。'))
        assert glossary() and '単位を明記しない量は無次元' in text
        home_link('計算例ロジスティック成長の解')
        titles=('初めの量を少し変えると','回転の向きと減衰','1周したときのずれ',
                '交互に近づく固定点','測定精度と予測時間','2つのずれが囲む面積')
        heads=('固有値と行列式','連立微分方程式','減衰振動と平衡点','相空間と作用変数','正準方程式と面積')
        keys=[('例題'+t,'') for t in titles]+[('前提事項の問題'+str(n),t) for n,t in enumerate(heads,1)]
        keys += [(f'確認問題{i}.{j}','') for i in range(1,9) for j in range(1,4)]
        keys += [('巻末問題'+str(i),'') for i in range(1,9)]+[('応用問題'+k,'') for k in 'ABCDEFGHIJKL']
        for key,title in keys:
            check_link(key+title+'解答へ',key+'問題へ')
            answer=pages[find(key+'問題へ')]
            assert answer.count('問題へ')==answer.count('関連節')==answer.count('出題内容'), key
        return
    if vol[1]=='55':
        assert not any(word in text for word in ('別冊','??','upright','bold','寄与','働','である。'))
        assert 'この巻ではSIを使います' in text and glossary()
        assert not re.search(r'(?m)^[ \t\u2060\u200b]*[・、。）」』：！？％%]',raw)
        home_link('計算例水素の𝑛=2の微細構造')
        titles=('超微細構造の重心','2つの準位と電離限界','抜けた回転線','パルスの途中で光を弱める',
                '鏡を替えた共振器','光子が来ない確率')
        heads=('水素原子と摂動論','角運動量とスピン','調和振動子とポアソン分布','光による遷移と寿命','熱平衡とドップラー効果')
        keys=[('例題'+t,'') for t in titles]+[('前提事項の問題'+str(n),t) for n,t in enumerate(heads,1)]
        keys += [('確認問題%d.%d'%(i,j),'') for i in range(1,12) for j in range(1,4)]
        keys += [('巻末問題'+str(i),'') for i in range(1,9)]+[('応用問題'+k,'') for k in 'ABCDEFGHIJKL']
        for key,title in keys:
            check_link(key+title+'解答へ',key+'問題へ')
            answer=pages[find(key+'問題へ')]
            assert '出題内容' in answer, key
            if not key.startswith('確認問題'):
                assert '関連節' in answer, key
        return
    if vol[1]=='54':
        assert not any(word in text for word in ('別冊','??','upright','bold','寄与','働','である。'))
        assert 'この巻ではSIを使います' in text and glossary()
        home_link('計算例希土類のイオン')
        for title in ('2種類のイオンを含む塩','逆磁化率の直線を延ばす','同じエネルギーをもつ2つの波',
                      '電流の半分が流れる深さ','転移温度に近づけたときの2つの長さ','輪を1周したときの位相の変化'):
            check_link('例題'+title+'解答へ','例題'+title+'問題へ')
            assert '関連節' in pages[find('例題'+title+'問題へ')]
        for i,title in enumerate(('角運動量と磁気モーメント','磁化と相転移','フェルミ気体とボース分布',
                                  '磁場とゲージ変換','電磁気と熱力学'),1):
            key='前提事項の問題'+str(i)
            check_link(key+title+'解答へ',key+'問題へ')
            assert '関連節' in pages[find(key+'問題へ')]
        for i in range(1,8):
            for j in range(1,4):
                key=f'確認問題{i}.{j}'
                check_link(key+'解答へ',key+'問題へ')
                assert '出題内容' in pages[find(key+'問題へ')]
        for i in range(1,9):
            key='巻末問題'+str(i)
            check_link(key+'解答へ',key+'問題へ')
            n=find(key+'問題へ')
            if i in (4,7,8):
                n+=1
                assert find(key+'解答の続き')==n and '(3)' in pages[n]
            assert '関連節' in pages[n] and '出題内容' in pages[n]
        for letter in 'ABCDEFGHIJKL':
            key='応用問題'+letter
            check_link(key+'解答へ',key+'問題へ')
        return
    if vol[1]=='49':
        assert '別冊' not in text and '??' not in text
        for title in ('逆向きに流れるちり','面積と時計から質量を測る','同じ受信機に届く2つの光',
                      'トレースを2回逆にする','伸び縮みしない向き','膨張率が半分になるまで'):
            check_link('例題'+title+'解答へ','例題'+title+'問題へ')
        for i in range(1,10):
            for j in range(1,4):
                key=f'確認問題{i}.{j}'
                check_link(key+'解答へ',key+'問題へ')
                if key in ('確認問題3.1','確認問題9.1'):
                    assert find(key+'解答の続き')==find(key+'問題へ')+1
            assert '関連節' in pages[find(f'巻末問題{i}問題へ')]
        for i in range(1,6):
            assert '関連節' in pages[find(f'前提事項の問題{i}問題へ')]
        return
    if vol[1]=='48':
        assert '別冊' not in text and '??' not in text
        for i in range(1,10):
            for j in range(1,4):
                key=f'確認問題{i}.{j}'
                check_link(key+'解答へ',key+'問題へ')
        for title in ('横に並んだ2つの球','塔の上から届く信号','速さを変えて戻る時計',
                      '重力が消える点の両側','時計と物差しで半径を調べる','輪の大きさから星の質量を測る'):
            check_link('例題'+title+'解答へ','例題'+title+'問題へ')
        for i in (1,2,6,7):
            second=find(f'巻末問題{i}解答の続き')
            assert second==find(f'巻末問題{i}問題へ')+1 and '関連節' in pages[second]
        return
    if vol[1] in ('04','05','06','07','08','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33'):
        from unicodedata import normalize
        assert '計算例の解答' not in text and '単元' not in text
        declared=set(re.findall(r'確認問題(\d+\.\d+)解答へ',text))
        # Do not glue a list item starting with a number to the previous line's citation.
        rows=re.sub(r'[^\S\n\f]|[\u2060\u200b]', '', raw)
        cited=set(re.findall(r'確認問題(\d+\.\d+)',rows))
        assert len(declared)=={'04':44,'06':32,'10':44,'11':44,'12':31,'13':25,'14':28,'15':27,'16':22,'17':31,'18':25,'19':32,'20':22,'21':21,'22':24,'23':22,'24':24,'25':40,'26':30,'27':24,'28':27,'29':22,'30':18,'31':29,'32':32,'33':24}.get(vol[1],40),declared
        assert not cited-declared, ('missing question',cited-declared)
        for k in declared:
            check_link('確認問題'+k+'解答へ','確認問題'+k+'問題へ')
        if vol[1]=='07':
            lead=normalize('NFKC',pages[find('巻末問題1解答へ')])
            assert '重力の加速度はg=9.8' in lead
            fall=normalize('NFKC',pages[find('確認問題8.3解答へ')])
            assert '高さhから初速0で落とし' in fall and '(1/3)' in fall
        if vol[1]=='08':
            rotation=pages[find('確認問題2.4解答へ')]
            assert '後者が、前者に回転行列' not in rotation and '選んだ理由' in rotation
        if vol[1]=='10':
            for num,definition in [('4.2','−π≤x≤πでf(x)=x2'),('4.3','−π<x<πでf(x)=x'),('4.4','−π≤x≤πで定めた関数g(x)')]:
                key='確認問題'+num+'解答へ'
                assert definition in normalize('NFKC',pages[find(key)]).split(key)[1][:42]
            assert '2回微分の左右の極限は一致しません' in pages[find('確認問題4.4問題へ')]
            assert '新しく加わるのはN+1番目の成分' in normalize('NFKC',text)
        if vol[1]=='11':
            assert '位相がπずれた音' in normalize('NFKC',pages[find('確認問題11.4解答へ')])
            chain=normalize('NFKC',pages[find('確認問題2.4解答へ')])
            assert chain.count('鉛直からの傾き')==1 and '|∂u/∂x|は1より十分小さい' in chain
            assert '半波長L/n' in normalize('NFKC',pages[find('巻末問題5解答へ')])
            n=find('巻末問題5問題へ')
            assert '巻末問題5(3)の続き' in normalize('NFKC',pages[n+1])
            assert '速度そのものが飛ぶからです' not in text
            assert '正弦の絶対値は1以下' in pages[n+1]
        if vol[1]=='12':
            def at(marker):
                return normalize('NFKC',pages[find(marker)])
            assert 'θ−sinθ' in at('確認問題4.2解答へ')
            assert 'ずらし方だけで' in at('確認問題5.3解答へ')
            assert '符号も含めて' in at('確認問題7.2解答へ')
            assert '回る向きはpφの符号' in at('確認問題7.2問題へ')
            assert '初速度' in at('巻末問題6解答へ')
            assert '初速度が厳密に0なら頂上で静止' in at('巻末問題6問題へ')
            assert '正確な初期値' in at('確認問題10.2解答へ')
            modes=at('確認問題10.2問題へ')
            assert all(x in modes for x in ('0.0000503', '0.5%', '速い振動も混じります'))
            assert '1.41421356' in at('確認問題10.2解答へ')
            assert '2本目をlで割ると' in at('確認問題10.3問題へ')
            assert '本冊' not in text and '床の加速度と、斜面' not in text
            assert 'ṙ=0' in at('応用問題G解答へ')
            assert '重力加速度をgとします' in at('応用問題H解答へ').split('応用問題H解答へ')[1].split('応用問題I解答へ')[0]
            assert '4y2' in at('巻末問題2解答へ')
            assert '2.07' in at('巻末問題2解答の続き')
            assert '厳密な運動方程式から始めても同じ' in at('巻末問題8解答の続き')
            for i in (1,2,3,5,6,8):
                assert find(f'巻末問題{i}解答の続き')==find(f'巻末問題{i}問題へ')+1
            assert '隙間は開きません' in at('応用問題J問題へ')
        if vol[1]=='13':
            def at(marker):
                return normalize('NFKC',pages[find(marker)])
            assert '本冊' not in text
            assert '鉛直上向きからの傾き' in at('確認問題9.3解答へ')
            assert '右辺の値をθを0に近づけた極限' in at('確認問題9.3解答へ')
            assert all(x in at('確認問題9.3問題へ') for x in ('境目も谷です','112','4乗の項'))
            for marker in ('巻末問題4解答へ','巻末問題4解答の続き'):
                assert all(x in at(marker) for x in ('CS2','SO2'))
            assert '時間の変化をそろえて' in at('巻末問題4解答の続き')
            assert '24ka4' in at('応用問題G問題へ')
            assert '同じ割合で減ります' in at('応用問題K問題へ')
            assert '16−18=−2' in at('応用問題L問題へ')
            for i in range(1,9):
                n=find(f'巻末問題{i}解答の続き')
                assert n==find(f'巻末問題{i}問題へ')+1 and '関連節' in pages[n]
            assert '小さいほうの折り返し点' in at('巻末問題8解答の続き')
            assert '0.093675' in at('巻末問題8問題へ')
            assert 'Rz(−β)' in at('巻末問題6解答の続き')
            assert 'J>0' in at('応用問題D解答へ')
            assert '同じω3のまま' in at('応用問題L解答へ')
            assert '分子の分子の基準振動' not in text
            for marker in ('確認問題4.2問題へ','巻末問題3問題へ'):
                assert '正の平方根をとると' in at(marker)
        if vol[1]=='14':
            def at(marker):
                return normalize('NFKC',pages[find(marker)])
            assert 'つり合いの点を通る軌道' not in text and '本冊' not in text
            assert '同じエネルギーの曲線' in at('巻末問題3解答へ')
            assert '不安定な点へ向かっても' in at('巻末問題3問題へ')
            assert '密度はその逆数' in at('巻末問題6問題へ')
            assert '角速度の符号' in at('確認問題2.3問題へ')
            for i in (1,2,3,4,5,7,8):
                n=find(f'巻末問題{i}解答の続き')
                assert n==find(f'巻末問題{i}問題へ')+1 and '関連節' in pages[n]
            whole=normalize('NFKC',text)
            assert '真下で静止します' in whole and 'det(1+εA)' not in whole
            assert '偏微分した値' in at('確認問題6.3解答へ')
            assert '同じ手順で作る行列' in at('確認問題6.3問題へ')
        if vol[1]=='15':
            assert '熱のエネルギー' not in text and '内部エネルギー' in pages[find('確認問題9.2解答へ')]
            heat=pages[find('確認問題9.2解答へ')]
            assert '発熱はこのヒーターによるものだけ' in heat and '内部に発熱はありません' not in heat
            assert '内部に発熱もありません' in pages[find('巻末問題7解答へ')]
            assert '左端をx=0、右端をx=L' in normalize('NFKC',pages[find('応用問題F解答へ')])
            assert '特異な点' not in text and '第7節で点の湧き出しも含めて' in text
            for code in ('1.1','3.2','6.1'):
                i=find('確認問題'+code+'問題へ')
                assert '出題内容' in pages[i+1] and '解答の続き' in pages[i+1]
        if vol[1]=='16':
            assert '出題内容' in pages[find('確認問題2.2問題へ')]
            assert '原点では' in pages[find('確認問題7.3問題へ')]
            assert '小さくくり抜いた' in pages[find('確認問題7.4問題へ')]
            assert '角度は何周回っても続けて' in pages[find('巻末問題8解答へ')]
            assert '境目の循環は逆向きに' in pages[find('巻末問題6問題へ')]
            assert '遠くの面の積分は0とします' not in text
            assert '外側の面では' in pages[find('確認問題7.4問題へ')] and '球殻では' in pages[find('確認問題7.4問題へ')]
            assert '粒子は常に' in pages[find('応用問題L解答へ')]
        if vol[1]=='17':
            assert '原点に、双極子モーメント' in pages[find('巻末問題8解答へ')]
            assert '穴のない一様な無限平面' in pages[find('巻末問題2解答へ')]
            assert '単位面積あたりで合計' in pages[find('応用問題I解答へ')]
            assert '同じ点を中心とする' in pages[find('確認問題9.2解答へ')]
            assert '同心の' in pages[find('巻末問題7解答へ')]
            assert '近似なしの値を基準に' in pages[find('確認問題10.2解答へ')]
            assert '1.99%' in normalize('NFKC',pages[find('確認問題10.2問題へ')])
            for name in ('確認問題1.2','確認問題8.1','巻末問題2','巻末問題4'):
                i=find(name+'問題へ')
                assert i+1==find(name+'解答の続き')
        if vol[1]=='18':
            assert 'すべて0とはいえません' in pages[find('例題4重極が見えない向き問題へ')]
            assert '電場にそって内へ進んだ' not in text and 'この4重極の項が消えるのは' in text
            assert '電荷0の金属板' in pages[find('巻末問題2解答へ')]
            assert 'すべて0なら' in pages[find('確認問題6.2問題へ')]
            assert '像の組の双極子' in pages[find('確認問題8.2解答へ')]
            assert '定理の式で表される' not in pages[find('確認問題8.4解答へ')]
            for name in ('確認問題5.1','巻末問題1'):
                assert find(name+'問題へ')+1==find(name+'解答の続き')
        if vol[1]=='19':
            assert '定義磁気モーメント' in text
            assert '扇形の中心' not in text
            assert 'この円弧だけが' in pages[find('確認問題5.2解答へ')]
            assert '中心を通りません' in pages[find('確認問題5.2問題へ')]
            assert 'どこでも吸い込み' in pages[find('確認問題6.1問題へ')]
            for n in (2,3):
                assert '例題の長いソレノイド' not in pages[find(f'確認問題9.{n}解答へ')]
            for n in (5,7):
                assert find(f'巻末問題{n}解答の続き')==find(f'巻末問題{n}問題へ')+1
        if vol[1]=='33':
            check_link('例題栓の前後の温度差解答へ','例題栓の前後の温度差問題へ')
            check_link('応用問題L解答へ','応用問題L問題へ')
            assert '等面積則' in pages[find('応用問題L問題へ')]
        if vol[1]=='32':
            check_link('例題温度計の容器が膨らむとき解答へ','例題温度計の容器が膨らむとき問題へ')
            check_link('応用問題L解答へ','応用問題L問題へ')
            assert 'トムソンの原理' in pages[find('応用問題I問題へ')]
        if vol[1]=='31':
            check_link('例題電荷密度が消える速さ解答へ','例題電荷密度が消える速さ問題へ')
            check_link('応用問題L解答へ','応用問題L問題へ')
            assert '群速度' in pages[find('確認問題8.2問題へ')]
        if vol[1]=='30':
            check_link('例題直交する矢印を別の系で見る解答へ','例題直交する矢印を別の系で見る問題へ')
            check_link('応用問題L解答へ','応用問題L問題へ')
            assert '第51巻第5節「光子」' in text
            assert '第29巻第5節' in pages[find('確認問題5.2問題へ')]
        if vol[1]=='29':
            check_link('例題同時の線と光の交点解答へ','例題同時の線と光の交点問題へ')
            assert '右が0.25' in pages[find('応用問題B問題へ')]
            assert '光速不変の原理' in pages[find('応用問題G問題へ')]
            assert '第8巻第5・6節' in pages[find('確認問題3.2問題へ')]
        if vol[1]=='28':
            assert '無限に長い導線' in pages[find('確認問題1.2解答へ')]
            assert '古典的な水素原子' in pages[find('確認問題5.1解答へ')]
            check_link('応用問題H解答へ','応用問題H問題へ')
            assert 'ベクトルポテンシャルだけが0です' in pages[find('応用問題H問題へ')]
        if vol[1]=='27':
            for key, phrase in [('1.2','大きさ1の球面調和関数'),('3.2','番目の正の零点'),
                                ('4.2','母関数'),('5.2','力積1'),('6.3','像を使って'),
                                ('7.3','遅延グリーン関数'),('8.2','両端を止めた長さ')]:
                assert phrase in pages[find(f'確認問題{key}解答へ')], key
            for key in ('1.3','2.3'):
                second=find(f'確認問題{key}解答の続き')
                assert second==find(f'確認問題{key}問題へ')+1 and '出題内容' in pages[second]
            for n in range(1,9):
                answer=pages[find(f'巻末問題{n}問題へ')]
                assert '出題内容' in answer and '関連節' in answer, n
            assert '弦では同じです' in pages[find('確認問題5.2問題へ')]
            assert '止まっていません' in pages[find('応用問題I問題へ')]
        if vol[1]=='26':
            for key, phrase in [('3.3','両側に無限に長く'),('4.2','頂点を除く'),
                                ('7.3','小数第1位まで'),('9.3','天頂角'),('10.2','円板を')]:
                assert phrase in pages[find(f'確認問題{key}解答へ')], key
            assert '全電荷は0ではありません' in pages[find('応用問題E問題へ')]
            assert '温度は決まりません' in pages[find('応用問題G問題へ')]
            for n in (2,8):
                second=find(f'巻末問題{n}解答の続き')
                assert second==find(f'巻末問題{n}問題へ')+1 and '出題内容' in pages[second]
        if vol[1]=='25':
            for key, phrase in [('4.1','原点で0になるように'),('4.2','外からの極限'),
                                ('4.3','真空中'),('5.3','偏角の主値'),('11.3','実部を比べ'),
                                ('12.2','運動方程式は'),('13.3','平方根には主値')]:
                assert phrase in pages[find(f'確認問題{key}解答へ')], key
            assert '単純な極が1つだけ' in pages[find('巻末問題7解答へ')]
            assert '水は横切りません' in text and '平行移動後は一致します' in text
            assert '応答が残ります' in pages[find('応用問題F問題へ')]
            for k in ('1.1','2.2','3.2','4.1','4.2','5.1','8.1','11.3'):
                second=find(f'確認問題{k}解答の続き')
                assert second==find(f'確認問題{k}問題へ')+1 and '出題内容' in pages[second]
            for n in (1,5):
                second=find(f'巻末問題{n}解答の続き')
                assert second==find(f'巻末問題{n}問題へ')+1
                assert '関連節' in pages[second] and '出題内容' in pages[second]
        if vol[1]=='24':
            assert '反射波の電場の正方向' in text
            assert 'この向きに沿って' in pages[find('確認問題2.2解答へ')]
            assert '上限' in pages[find('確認問題3.2解答へ')]
            assert '589.6' in pages[find('確認問題6.3解答へ')]
            assert '982本' in pages[find('確認問題6.3問題へ')]
            assert 'すき間を空気に戻して' in pages[find('巻末問題4解答へ')]
            assert '0.135' in pages[find('巻末問題7問題へ')]
            assert '平均は0です' in pages[find('応用問題B問題へ')]
            assert '高さは決まりません' in pages[find('応用問題L問題へ')]
            out5=pages[find('巻末問題5問題へ')]
            assert '干渉の因子が最大になる角の間隔' in out5 and '関連節' in out5
            for n in (2,):
                second=find(f'巻末問題{n}解答の続き')
                assert second==find(f'巻末問題{n}問題へ')+1
                assert '関連節' in pages[second] and '出題内容' in pages[second]
        if vol[1]=='23':
            assert '2成分の位相差は' in pages[find('確認問題3.1問題へ')]
            assert '4分の1波長板を外し' in pages[find('確認問題3.3解答へ')]
            assert '境目から奥へ行くほど' in pages[find('確認問題6.3解答へ')]
            assert '回る向きは区別できません' in pages[find('応用問題B問題へ')]
            assert '磁場の符号が逆です' in pages[find('応用問題D問題へ')]
            for n in (2,5,6):
                second=find(f'巻末問題{n}解答の続き')
                assert second==find(f'巻末問題{n}問題へ')+1
                assert '関連節' in pages[second] and '出題内容' in pages[second]
        if vol[1]=='22':
            assert '内径' not in text
            assert '内半径' in pages[find('確認問題3.2解答へ')]
            assert 'すき間でも同じ' in text
        if vol[1]=='21':
            assert '長方形' in pages[find('巻末問題2問題へ')]
            assert '問題で与えた光速' in pages[find('巻末問題2解答の続き')]
            assert '2つの区間の運動量' in pages[find('応用問題I問題へ')]
            assert '2つの電場は一般に一致しません' in pages[find('確認問題7.3問題へ')]
            for n in (1,2,8):
                assert find(f'巻末問題{n}解答の続き')==find(f'巻末問題{n}問題へ')+1
        if vol[1]=='20':
            assert '磁場の符号も含めて足すと' in pages[find('応用問題A問題へ')]
            assert '最後に' in pages[find('確認問題2.2問題へ')]
            assert '棒の中を流れる電流の向き' in pages[find('確認問題1.1解答へ')]
            assert '紙面の上向きです' in pages[find('確認問題1.1問題へ')]
            assert 'どちらも独立に振動' in pages[find('巻末問題7解答へ')]
            assert '差を自由に選べません' in pages[find('巻末問題7問題へ')]
            assert '増え続けることになり' not in text
            assert '自己誘導の項は' in pages[find('巻末問題5解答の続き')]
            for n in (3,5):
                assert find(f'巻末問題{n}問題へ')+1==find(f'巻末問題{n}解答の続き')
        return
    # Reviewed vocabulary drift in these books. Scope to this edition.
    if vol[1] not in ('03','01','02','09'): return
    leaked={'02':'いつも単振動|例題の誤差|ばねの例題|解答図A','03':'倒立振り子|時定数|定常状態|周波数|半値全幅|包絡線|固有振動数',
            '01':'制動距離|力積|のあとの段落と同じ',
            '09':'駆動|特解|モード|励起|節に置いた|重根|鞍点|並進|射影|時系列|線形結合'}[vol[1]]
    assert not re.search(leaked,text),re.search(leaked,text)
    if vol[1]=='02':
        assert '例題の解答' in text and '解答図A' not in text
        for title in ['ばねにつながれた物体が進む時間','ポテンシャルエネルギーの谷の近く','同じ𝜔の2つの振動を足す']:
            assert '計算例'+title in text, title
        for marker in ['同じ高さを通る2つの時刻','何回目まで数えればよいか','どちら向きに動き出すか']:
            check_link(marker+'解答へ',marker+'問題へ')
        assert '崩壊の定数と呼びます' in pages[find('確認問題2.2解答へ')]
        assert '水平な床で瞬時に' in pages[find('確認問題5.2解答へ')]
        for i in range(1,9):
            first=find(f'巻末問題{i}問題へ')
            assert f'巻末問題{i}解答の続き' in pages[first+1] and '関連節' in pages[first+1]
        for i,required in [(1,('0.475','0.00125','0.00119')), (4,('2回目の部分積分',)),
                           (5,('部分和','上限があるため収束')), (6,('加法定理',))]:
            first=find(f'巻末問題{i}問題へ')
            for term in required:
                assert term in pages[first]+pages[first+1],(i,term)
        # In Typst k!= becomes k≠. Test the actual glyphs, independently of the arithmetic.
        from unicodedata import normalize
        ratio=normalize('NFKC',pages[find('巻末問題5解答の続き')])
        assert '(k+1)!/k!=k+1→∞' in ratio, 'factorial and equals must be two marks'
        g=pages[find('応用問題G問題へ')]
        assert all(t in g for t in ['0.775%','0.725%','0.00703','0.00803'])
    elif vol[1]=='09':
        assert '解答図A' not in text
        for name,use,new in [('2行2列の行列を対角化する','行列の何乗も、すぐに計算できる','何回かけても変わらない量'),
                             ('確かめの行列を、ユニタリ行列で対角化する','回転は、円運動の基底で対角になる','固有ベクトルに複素数をかける'),
                             ('ばねでつながれた2つの原子','質量が違うときの基準座標','振れ幅から質量を測る')]:
            assert text.index('計算例'+name)<text.index(use)<text.index('例題'+new+'解答へ')
        check_link('図8.1、確認問題8.1','図8.2ばねでつながれた')
        assert '最小値をもたない場合' in text and 'いくらでも小さくなる' in text
    elif vol[1]=='01':
        assert '図7.1' in text and '図7.2' not in text
        check_link('例題「押される2つの箱」の解答','例題押される2つの箱問題へ')
        check_link('解答図A・図7.1','解答図A上')
        assert '積分定数第8節運動方程式を積分する' in text
        assert '平均の速さ」と呼ぶ' in text and '止まる瞬間はどうなるか' in text
    elif vol[1]=='03':
        assert '単振動とみなせる条件' in pages[1] and 'どんなときに単振動とみなせるか' in pages[3]
        p=pages[find('例題崩壊の式の一般解解答へ')]
        end = re.search(r'必要な初期条件の数も答え(?:てください|ましょう)。', p)
        assert end and end.start() < p.index('ばねの運動に戻る') < p.index('まず1回微分します。')
        check_link('例題崩壊の式の一般解解答へ','例題崩壊の式の一般解問題へ')
        assert '図2.1' in text and '図2.2' not in text
        check_link('解答図A、確認問題2.2','解答図A室温')
        for marker,name in [('確認問題2.3問題へ','水槽が空になるまでの時間'),
                            ('確認問題4.3問題へ','だんだん強くなる力で押す'),
                            ('確認問題9.3問題へ','抵抗がないときの共鳴'),
                            ('例題「コーヒーが冷める時間」、計算例','水槽が空になるまでの時間')]:
            assert '計算例「'+name+'」' in pages[find(marker)]
            check_link(marker,'計算例'+name)
        assert '約分しました' in text and 'の符号は正です' in text

def check(path):
    r = PdfReader(path)
    if Path(path).name=='physics-series-map.pdf':
        coords={p.indirect_reference.idnum:i for i,p in enumerate(r.pages,1)}
        assert len(coords)==4
        for p in r.pages:
            dest={coords[t.get_object()['/Dest'][0].idnum] for t in p.get('/Annots',[]) if '/Dest' in t.get_object()}
            assert dest=={1,2,3,4}
        print(Path(path).name,'all 4 navigation targets on each page')
        return
    data = subprocess.check_output(['pdftotext','-bbox',path,'-'])
    pages = ET.fromstring(data).findall('.//{*}page')
    assert len(pages)==len(r.pages)
    coords = {p.indirect_reference.idnum:i for i,p in enumerate(r.pages,1)}
    links, pagepairs, forward, backward = 0, set(), Counter(), Counter()
    distances=[]
    tall=[]
    for n,(p,xp) in enumerate(zip(r.pages,pages),1):
        for item in p.get('/Annots',[]):
            tag=item.get_object()
            if tag.get('/Subtype')!='/Link': continue
            if '/Dest' not in tag: continue
            to = coords[tag['/Dest'][0].idnum]
            links+=1
            pagepairs.add((n,to))
        if n>1: assert (n,2) in pagepairs, ('home',n)
        words=[(float(w.get('xMin')),float(w.get('yMin')),w.text or '') for w in xp.findall('.//{*}word')]
        for x,y,t in words:
            if t not in ('問題へ','解答へ'): continue
            pg=''.join(s for u,v,s in sorted(words) if abs(v-y)<3 and u>x+2)
            m=re.search(r'p\.(\d+)',pg)
            assert m,(n,pg)
            target=int(m[1])
            assert (n,target) in pagepairs,(n,target)
            if t=='解答へ':forward[n,target]+=1
            else:backward[target,n]+=1
        questions=[y for x,y,t in words if t=='解答へ']
        if not questions: continue
        rows=sorted((y,int(t[1:-1])) for x,y,t in words if 50<x<52 and re.fullmatch(r'\([0-9]+\)',t) and y>min(questions))
        for (y,i),(z,j) in zip(rows,rows[1:]):
            if j!=i+1 or any(y<u<z for u in questions):continue
            gap=round(z-y,2)
            distances.append((gap,n,i,j))
            if any(t in ('∫','∑','∏') and y-4<=v<=z+6 for x,v,t in words):tall.append((gap,n,i,j))
    check_references(path,pagepairs)
    assert forward==backward and len(forward)>0, (forward-backward,backward-forward)
    assert min(distances)[0]>=16.9, sorted(distances)[:6]
    if tall: assert min(tall)[0]>=21, sorted(tall)[:6]
    print(Path(path).name,len(pages),'pages',sum(forward.values()),'reciprocal question/answer pairs',len(distances),'subquestion pairs, min top-to-top',min(distances)[0], 'pt, tall',min(tall) if tall else 'none')
    if re.search(r'v0[23]-(?:study|v[0-9])',Path(path).name):
        first=min(n for n,_ in forward)
        entry=[(gap,i,j) for gap,n,i,j in tall if n==first]
        assert [(i,j) for _,i,j in entry]==[(1,2),(2,3)],entry
        print("Entry integrals:",entry)

for f in sys.argv[1:]:
    check(f)
