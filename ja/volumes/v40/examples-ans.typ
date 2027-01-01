#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E2-0", [平均から逆に確率を求める],kind:[例題],aim:[測る前の平均と、結果を選んだあとの平均を区別しましたか。],back:[#sec-link(2, [第2節])、#study-ref("read-2")[解説例「無限井戸の粒子のエネルギーを測る」]])[
高い方は$9 E_1=1.80$~eVです。その確率を$q$とすると、低い方の確率は$1-q$です。エネルギーをeVで表すと
$ 0.20(1-q)+1.80 q=0.60 $
です。したがって$q=0.40 slash 1.60=1 slash 4$です。

選んだ粒子はすべて第3~準位の固有状態に移っています。次の測定では必ず1.80~eVが出るので、平均も1.80~eVです。
]

#answer("E3-0", [位相の符号を見分ける],kind:[例題],aim:[ブラに移した係数の符号を確かめましたか。],back:[#sec-link(3, [第3節])、#study-ref("read-3")[解説例「無限井戸の2~つの状態の重なり」]])[
ブラは$chevron.l u|=(chevron.l 1| - ii chevron.l 2|) slash sqrt(2)$です。直交する項が消えるので、重なりは
$ frac(2+(-ii)(plus.minus ii),sqrt(10))=frac(2 plus.minus 1,sqrt(10)) $
です。絶対値の2乗は上の符号で$9 slash 10$、下の符号で$1 slash 10$です。したがって負号です。

もとの基底で各成分の絶対値を2乗すると、どちらも$4 slash 5$と$1 slash 5$です。この測り方では符号を区別できません。
]

#answer("E5-0", [同じ2乗をもつ値をまとめる],kind:[例題],aim:[測定器が区別しない成分の間の位相を残しましたか。],back:[#sec-link(5, [第5節])、#study-ref("read-5")[解説例「縮退したエネルギーを測る」]])[
固有値を2乗すると、$u$と$w$が同じ値4に対応します。したがって
$ hat(A)^2=4 (|u chevron.r chevron.l u|+|w chevron.r chevron.l w|) $
です。かっこ内の射影をかけると$v$の成分だけが消えます。残った部分の大きさの2乗は$(1+1) slash 6=1 slash 3$で、これが4の出る確率です。

残った部分を$sqrt(1 slash 3)$で割ると$(|u chevron.r-ii |w chevron.r) slash sqrt(2)$です。次の測定では$-2$と$2$が半分ずつ出ます。
]

#answer("E6-0", [波束をずらすと何が変わるか],kind:[例題],aim:[変数を置き換えたときの指数の符号を追えましたか。],back:[#sec-link(6, [第6節])、#study-ref("read-6")[解説例「ガウス型の波束の運動量表示」]])[
指数をまとめると、積分の中の位相は$ee^(-ii (p-q) x slash ℏ)$です。$y=x-d$とおくと
$ chevron.l p|psi chevron.r=ee^(-ii (p-q) d slash ℏ) integral_(-infinity)^infinity frac(ee^(-ii (p-q) y slash ℏ),sqrt(2 pi ℏ)) f(y) dif y $
です。積分は$g(p-q)$です。

前の因子の絶対値は1なので、確率密度は$|g(p-q)|^2$です。分布全体が正の向きに$q$だけ移り、平均は$q$、標準偏差は$s$です。位置のずれ$d$は運動量の分布に現れません。
]

#answer("E8-0", [井戸に戻る最初の時刻],kind:[例題],aim:[確率を求める前に2つの振幅を足しましたか。],back:[#sec-link(8, [第8節])、#study-ref("read-8")[解説例「2~つの井戸を行き来する粒子」]])[
各成分に時間発展の位相をかけてから左の状態との内積をとると、振幅は
$ chevron.l "L"|psi(t) chevron.r=frac(ee^(-ii E_u t slash ℏ)+ee^(-ii E_v t slash ℏ),2) $
です。共通の位相を除くと、位相差$(E_v-E_u)t slash ℏ$だけが残ります。差が$pi$で打ち消し合い、$2 pi$で再びそろいます。

戻る時刻は$(2 pi ℏ) slash (E_v-E_u) approx 1.0 times 10^(-14)$~sです。最初に確率が0になるのはその半分の$5.2 times 10^(-15)$~sです。
]

#answer("E10-0", [隣り合う準位の確率が等しいとき],kind:[例題],aim:[確率の比で決まる量と、決まらない量は何ですか。],back:[#sec-link(10, [第10節])、#study-ref("read-11")[解説例「ばねにつけたおもり」]])[
$lambda=|alpha|^2$とおくと、ポアソン分布から
$ frac(P(3),P(2))=frac(lambda,3)=1 $
です。したがって数の平均と分散はともに3になります。$E_n=ℏ omega (n+1 slash 2)$なので、エネルギーの平均は$7 ℏ omega slash 2$、標準偏差は$sqrt(3) ℏ omega$です。

確率からわかるのは$|alpha|=sqrt(3)$までです。位置と運動量の平均は、それぞれ$alpha$の実部と虚部に正の係数をかけたものです。したがって虚部は0で、実部は正です。これで$alpha=sqrt(3)$と決まります。
]