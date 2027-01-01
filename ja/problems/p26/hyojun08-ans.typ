#import "/template/companion.typ": *

#solution([8], level: "hyojun", title: [誘電体の球は、外の場のどの形をどれだけ通すか], display: [誘電体の球は、\ 外の場のどの形をどれだけ通すか], aim: [球面の境界条件を、$l$ ごとに別々の連立方程式に直すこと。複雑な場を $l$ の形に分け、知りたい点でどの形が残るかを読むこと。], fuda: "26-9, 22-4", back: [第9節の軸対称な一般解と、つながる条件・跳ぶ条件、第22巻第4節の境界条件（電場）と一様電場中の誘電体球])[
  #plan[
    球の中では中心で有限な $r^l P_l$、外に加わる分では遠くで0になる $P_l \/ r^(l + 1)$ を使います。球面では、ポテンシャルと、電束密度の法線成分がつながります。どの項にも同じ $P_l (cos theta)$ がかかるので、条件は角によらない2つの式になり、2つの未知数が決まります。点電荷の場は $l$ の形の和なので、(1) の答えを1つずつ使い、最後に中心で残る項を探します。
  ]
  #solve[
    #strong[(1)]　静電ポテンシャルを $phi$ と書き、中のポテンシャルを $alpha_l A r^l P_l$、外のポテンシャルを $(A r^l + B \/ r^(l + 1)) P_l$ とおきます。$P_l$ は $cos theta$ の関数で、どちらもラプラス方程式の解です。

    $r = R$ でポテンシャルがつながることから
    $ alpha_l A R^l = A R^l + B / R^(l + 1) $
    です。自由な電荷がないので、球面では電束密度の法線成分もつながります。中の電束密度は $-epsilon_0 epsilon_upright(r) partial phi \/ partial r$、外は $-epsilon_0 partial phi \/ partial r$ なので
    $ epsilon_upright(r) l alpha_l A R^(l - 1) = l A R^(l - 1) - (l + 1) B / R^(l + 2) $
    です。見やすくするために、$beta = B \/ (A R^(2 l + 1))$ とおきます。1つめの式を $A R^l$ で、2つめの式を $A R^(l - 1)$ で割ると
    $ alpha_l = 1 + beta, quad epsilon_upright(r) l alpha_l = l - (l + 1) beta $
    です。1つめの式から $beta = alpha_l - 1$ です。これを2つめの式に入れて、$beta$ を消します。
    $ epsilon_upright(r) l alpha_l = l - (l + 1)(alpha_l - 1) = 2 l + 1 - (l + 1) alpha_l $
    $alpha_l$ の項を左辺に集めて、$alpha_l$ について解くと
    $ alpha_l = (2 l + 1) / (l epsilon_upright(r) + l + 1) $
    です。$beta = alpha_l - 1$ に入れると、$beta = -l(epsilon_upright(r) - 1) \/ (l epsilon_upright(r) + l + 1)$ です。
    #kotae[中は $alpha_l = (2 l + 1) \/ (l epsilon_upright(r) + l + 1)$ 倍。\ 外に加わるのは、$-l(epsilon_upright(r) - 1) \/ (l epsilon_upright(r) + l + 1)$ と $A R^(2 l + 1) P_l (cos theta) \/ r^(l + 1)$ の積。]

    #strong[(2)]　$epsilon_upright(r) = 4$ では $alpha_l = (2 l + 1) \/ (5 l + 1)$ です。
    $ alpha_1 = 3 / 6 = 1 / 2, quad alpha_2 = 5 / 11 approx 0.455, quad alpha_3 = 7 / 16 approx 0.438 $
    $l$ が大きいときの値を見るために、分子と分母を $l$ で割ります。
    $ alpha_l = (2 + 1 \/ l) / (epsilon_upright(r) + 1 + 1 \/ l) $
    $l -> infinity$ で $1 \/ l -> 0$ なので、$alpha_l -> 2 \/ (epsilon_upright(r) + 1)$ です。$epsilon_upright(r) = 4$ なら $2 \/ 5 = 0.4$ です。細かい形ほど通りにくくなりますが、どんなに細かくても0.4倍は通ります。
    #kotae[$alpha_1 = 1 \/ 2$、$alpha_2 = 5 \/ 11$、$alpha_3 = 7 \/ 16$。$l -> infinity$ で $2 \/ 5$。一般には $2 \/ (epsilon_upright(r) + 1)$。]

    #strong[(3)]　球を置く前の場は、$A_l = q \/ (4 pi epsilon_0 b^(l + 1))$ とした $A_l r^l P_l$ の和です。境界の条件は線形で、$P_l$ どうしは直交するので、$l$ ごとに (1) を使えます。$l = 0$ の項は一定のポテンシャルです。球に自由な電荷がないので、一定の値を足しても場は変わらず、1倍のまま通ります（$alpha_l$ の式に $l = 0$ を入れても1です）。球の中のポテンシャルは、次のとおりです。
    $ phi = q / (4 pi epsilon_0) sum_(l = 0)^infinity alpha_l r^l / b^(l + 1) P_l (cos theta) $

    中心 $r = 0$ では、$l >= 1$ の項はすべて0です。残るのは $l = 0$ の項だけなので、ポテンシャルは $q \/ (4 pi epsilon_0 b)$ で、球がないときと同じです。

    電場は、$phi$ の傾きから求めます。$l = 1$ の項は $r P_1 (cos theta) = r cos theta = z$ に比例するので、一様な電場になります。$l >= 2$ の項は $r^2$ 以上のべきで、中心での傾きは0です。$l = 0$ の項は一定で、傾きがありません。したがって、中心の電場は $l = 1$ の項だけで決まり
    $ E_z = -(partial phi) / (partial z) = -alpha_1 q / (4 pi epsilon_0 b^2) = -3 / (epsilon_upright(r) + 2) dot q / (4 pi epsilon_0 b^2) $
    です。球がないときの中心の電場は $-q \/ (4 pi epsilon_0 b^2)$（$q > 0$ なら、点電荷から遠ざかる向き）なので、$3 \/ (epsilon_upright(r) + 2)$ 倍です。
    #kotae[ポテンシャルは $q \/ (4 pi epsilon_0 b)$ で、1倍のまま。\ 電場は $E_z = -(3 \/ (epsilon_upright(r) + 2)) q \/ (4 pi epsilon_0 b^2)$ で、$3 \/ (epsilon_upright(r) + 2)$ 倍。]

    #strong[(4)]　一様な電場 $E_0$ のポテンシャルは $-E_0 r cos theta$ で、$l = 1$ の形だけです。球の中の電場は、どこでも $alpha_1 = 3 \/ (epsilon_upright(r) + 2)$ 倍になります。

    点電荷の場には $l >= 2$ の項もあります。これが、場が一様でないことを表す部分です。けれども、$l >= 2$ の項は中心に電場を作りません。球を置いても、$l$ の形は別の $l$ の形にまざらず、$l >= 2$ の項は定数倍になるだけなので、やはり中心に電場を作りません。だから、中心では一様な場のときと同じ倍率になります。

    中心以外の点では、$l >= 2$ の項も電場を作ります。それらの倍率 $alpha_2, alpha_3, dots$ は $alpha_1$ と違うので、電場の倍率は場所によって変わり、$3 \/ (epsilon_upright(r) + 2)$ とは限りません。

    最後に、球の中のポテンシャルの式を見ると、$alpha_l$ にも $r^l \/ b^(l + 1)$ にも $R$ は入っていません。$R < b$ であれば、球の中の決まった点の電場は、球が大きくても小さくても同じです。$R$ によるのは、外に加わる場のほうです。
    #kotae[中心の電場を作るのは $l = 1$ の項だけだから。\ 中心以外では、倍率は場所で変わる。球の中の電場は、どこでも $R$ によらない。]
  ]
  #verify(
    unit: [$alpha_l$ は単位のない数の比です。外に加わる分は $A R^(2 l + 1) \/ r^(l + 1)$ で、長さのべきが $l$ なので、$A r^l$ と同じ V です。$q \/ (4 pi epsilon_0 b^2)$ は電場の V/m です。],
    limit: [$epsilon_upright(r) -> 1$ では $alpha_l -> 1$ で、外に加わる分は0になり、球がないときに戻ります。$epsilon_upright(r) -> infinity$ では、$l >= 1$ の $alpha_l$ は0に近づき、中の電場は0、外に加わる分は $-A R^(2 l + 1) P_l \/ r^(l + 1)$ です。球面で $A r^l P_l$ をちょうど打ち消す、導体球の場合になります。],
    number: [$l = 1$ では $alpha_1 = 3 \/ (epsilon_upright(r) + 2)$ で、一様な電場の中の誘電体の球の結果と同じです。$epsilon_upright(r) = 4$ なら $1 \/ 2$ です。このとき外に加わる分の係数は $-1 \/ 2$ で、球面では $1 - 1 \/ 2 = 1 \/ 2$ となり、中とつながります。],
  )
  #pitfall[
    #slip([球面で、電場の法線成分がつながるとする], [誘電体の表面には分極電荷があるので、電場の法線成分は跳びます。自由な電荷がないときにつながるのは、電束密度の法線成分です。], [$epsilon_upright(r)$ が (1) の2つめの式から消え、$alpha_l = 1$、$B = 0$ になります。球を置いても何も変わらないことになってしまいます。])
    #slip([$epsilon_upright(r)$ を、外の式のほうにかける], [中と外の電束密度を取り違えています。], [$l = 1$ で $3 epsilon_upright(r) \/ (2 epsilon_upright(r) + 1)$ になり、$epsilon_upright(r) = 4$ では $4 \/ 3$ 倍です。誘電体の中で電場が強くなり、分極が電場を弱めることと合いません。])
    #slip([中心のポテンシャルも $3 \/ (epsilon_upright(r) + 2)$ 倍になるとする], [$l = 0$ の項の倍率は1です。], [$l = 0$ は一定のポテンシャルです。もし倍率が1でなければ、外には $1 \/ r$ の項が要り、電荷のないはずの球が電荷をもつことになります。])
  ]
  #further[
    広い誘電体の中に、球の形をした真空のすき間がある場合は、中と外の役が入れかわります。(1) で $epsilon_upright(r)$ を $1 \/ epsilon_upright(r)$ に変えればよく、$l = 1$ では $3 epsilon_upright(r) \/ (2 epsilon_upright(r) + 1)$ 倍です。すき間の中の電場は、まわりより強くなります。
  ]
]
