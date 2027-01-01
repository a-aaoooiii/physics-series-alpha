#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[偏光で選んだ終状態に対して時間積分をしましたか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs1.1")[確認問題1.1]])[
$z$は方位角によらないので、方位角の積分が残るのは$m=0$だけです。軌道角運動量の量子数は0から1へ変わり、パリティも反対です。

行列要素は$e F d$で一定です。振幅は
$ frac(e F d,ii ℏ) integral_0^T ee^(ii omega t) dif t=frac(e F d,ℏ omega)(1-ee^(ii omega T)) $
です。したがって$P=4 abs(e F d slash (ℏ omega))^2 sin^2 (omega T slash 2)$で、初めて0に戻るのは$T=2pi slash omega$です。選択則が許しても、時間積分で打ち消し合う場合があります。
]

#answer("TB", [B],kind:[初見問題],aim:[2つの放出先を合わせて寿命を求めましたか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.3")[確認問題3.3]])[
自然放出の速さは角振動数の3~乗と行列要素の大きさの2~乗に比例します。第2の速さは第1の$2^3 slash 2^2=2$倍です。和が寿命の逆数なので、順に$1 slash 12$~ns#super[−1]と$1 slash 6$~ns#super[−1]です。

8.0~ns後に残る割合は$ee^(-2)$です。それまでに放出した原子のうち3~分の2が高い振動数の光を出すので、求める割合は$2(1-ee^(-2)) slash 3 approx 0.576$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[入れかえの対称性をスピンと空間に分けましたか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
粒子番号の順に積を書き、空間部分を$psi_±=(a b±b a) slash sqrt(2)$とします。スピン部分も$chi_±=(arrow.t arrow.b±arrow.b arrow.t) slash sqrt(2)$とおきます。行列式を展開すると
$ frac(a b arrow.t arrow.b-b a arrow.b arrow.t,sqrt(2))=frac(psi_+ chi_-+psi_- chi_+,sqrt(2)) $
です。右辺の2つの状態は直交します。空間部分が対称な1~重項は$J+K=2.1$~eV、反対称な3~重項は$J-K=1.5$~eVで、確率は各$1 slash 2$です。平均は交換積分が消えて1.8~eVです。
]

#answer("TD", [D],kind:[初見問題],aim:[4つの空席からも量子数を確かめましたか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.3")[確認問題6.3]])[
$m=-3,-2,-1,0,1,2,3$に上向きを1つずつ入れても3つ残ります。下向きは互いに別の軌道を占めるので、2つずつ入る軌道は3つで、$S=(7-3) slash 2=2$です。

上向きの$m$の和は0です。下向きを$3,2,1$に入れると和は最大の6になり、$L=6$です。空席の$m$の和が$-6$なのとも合います。半分を超えているので$J=L+S=8$です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[振幅を2~乗してから立体角で積分しましたか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs8.2")[確認問題8.2]])[
ボルン近似の振幅は変換に$-m slash (2pi ℏ^2)$をかけたものです。したがって$D=(m C slash (2pi ℏ^2))^2$です。$u=cos theta$とおくと$q^2=2k^2(1-u)$なので、$s=k^2 b^2$として
$ sigma=2pi D integral_(-1)^1 ee^(-s(1-u)) dif u=2pi D frac(1-ee^(-2s),s) $
です。$s$が小さいと分子はほぼ$2s$です。どの向きでも微分断面積がほぼ$D$になり、$sigma approx 4pi D$です。
]

#answer("TF", [F],kind:[初見問題],aim:[前後の差と全断面積で干渉項を区別しましたか。],back:[#sec-link(9, [#box[第9節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs9.1")[確認問題9.1]])[
$ee^(ii delta) sin delta$は順に$ii$と$(1+ii) slash 2$です。$u=cos theta$とおくと
$ k f=ii+frac(3,2)(1+ii)u, quad k^2 abs(f)^2=1+3u+frac(9,2)u^2 $
です。$u=1,-1$では順に$17 slash 2,5 slash 2$なので比は$17 slash 5$です。干渉項$3u$は奇関数で、全方向にわたる積分では消えます。

部分波の和は$(4pi slash k^2)(1+3 slash 2)=10pi slash k^2$です。真正面では$op("Im") f(0)=5 slash (2k)$なので、光学定理でも同じ値です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[1つの終状態での増え方と総和の増え方を区別しましたか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.1")[確認問題2.1]])[
エネルギー差が0なら、位相は積分中に回りません。振幅の大きさは$v T slash ℏ$、確率はその2~乗なので9~倍になります。

一方、状態密度は$1 slash delta$です。黄金律から全遷移確率は$2pi v^2 T slash (ℏ delta)$で、3~倍になります。山の中心から最初の0までのエネルギー差は$2pi ℏ slash T$です。山の高さが9~倍でも幅が3~分の1になるので、面積は3~倍です。
]

#answer("TH", [H],kind:[初見問題],aim:[2つの成分から同じ終状態への振幅を足しましたか。],back:[#sec-link(3, [#box[第3節]])、#study-ref("qs3.2")[確認問題3.2]])[
$x$の行列要素は$d(1-ee^(ii phi)) slash sqrt(2)$です。光の強さが同じなら速さの比は
$ frac(abs(1-ee^(ii phi))^2,2)=1-cos phi $
です。$phi=0$では消え、$phi=pi$では2~倍です。どちらの状態から出たかを区別しないので、位相が結果に残ります。

$z$は磁気量子数を変えません。どちらの成分からも$m=0$の$g$へ移れないので、$z$偏光での速さはどの位相でも0です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[同じエネルギーでも別の軌道なら区別して数えましたか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs4.2")[確認問題4.2]])[
$a$には上向きと下向きが1つずつ入ります。2つの電子の空間部分は対称なので、スピン部分は$(arrow.t arrow.b-arrow.b arrow.t) slash sqrt(2)$です。残る1つには軌道とスピンがそれぞれ2~通りあり、基底エネルギーは$D$、縮退度は4です。

$2D$では$a$に1つだけ入れます。そのスピンの選び方が2~通り、上の4つのスピン軌道から2つを選ぶ方法が$4 times 3 slash 2=6$通りです。粒子の番号を入れかえても独立な状態は増えないので、答えは12~通りです。
]

#answer("TJ", [J],kind:[初見問題],aim:[準位の中心と全状態の平均を区別しましたか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.2")[確認問題6.2]])[
1~重項は$J+K$、3~重項は$J-K$です。差が$2K=0.40$~eVなので、$K=0.20$~eVです。4つの状態の平均は
$ frac((J+K)+3(J-K),4)=J-K slash 2 $
です。したがって$J=1.20$~eVで、補正は1~重項が1.40~eV、3~重項が1.00~eVです。低い側に3つの状態があるので、平均は2準位の中点より低くなります。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[2つの散乱源からの位相差を角度で表しましたか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs7.2")[確認問題7.2]])[
散乱後と散乱前の波数ベクトルの差の$z$成分は$q_z=k(cos theta-1)$です。各ポテンシャルの中心を積分の原点に移すと、フーリエ変換にはそれぞれ$ee^(±ii q_z a slash 2)$がかかります。和をとると振幅は$2 f_1 (theta) cos(q_z a slash 2)$なので、微分断面積の比は
$ 4 cos^2 (k a (1-cos theta) slash 2) $
です。真正面で4から始まり、$k a=pi$なら$1-cos theta=1$で初めて0になります。答えは$theta=pi slash 2$です。
]

#answer("TL", [L],kind:[初見問題],aim:[位相のずれのどちら側にいるかを実部から判断しましたか。],back:[#sec-link(9, [#box[第9節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs10.2")[確認問題10.2]])[
$op("Im") f=1 slash (5k)$なので、光学定理から$sigma=4pi slash (5k^2)$です。$l=0$の上限$4pi slash k^2$の5~分の1で、全方向で一定の$abs(f)^2=1 slash (5k^2)$を積分しても一致します。

$k f=ee^(ii delta_0) sin delta_0$なので、実部を虚部で割ると$cot delta_0=-2$です。共鳴の近くでは$cot delta_0 approx 2(E_"r"-E) slash Gamma$ですから、$E approx E_"r"+Gamma$です。断面積だけでは決まらない左右の区別が、実部の符号から分かります。
]