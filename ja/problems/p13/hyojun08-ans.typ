#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上から見た車輪の中心の道。(x, y) = 2a cos(Δt)(cos νt, sin νt)、ν = −0.08Δ（回る速さを大きくした例）。t は 3 往復ぶん
#let fig-path = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 1.7
  let nu = -0.08
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.1, 0), (2.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.0), (0, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let g(t) = (A * calc.cos(t * 1rad) * calc.cos(nu * t * 1rad), A * calc.cos(t * 1rad) * calc.sin(nu * t * 1rad))
  curve(g, 0, 6 * calc.pi, n: 400, stroke: (paint: c.blue, thickness: 1.0pt))
  circle(g(0), radius: 0.07, fill: c.orange, stroke: none)
  content((A + 0.05, 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[はじめ])
  // 直線の回る向き（時計回り）
  line(..range(0, 13).map(i => { let q = -8deg - 4.5deg * i; (2.05 * calc.cos(q), 2.05 * calc.sin(q)) }), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((2.2 * calc.cos(-32deg), 2.2 * calc.sin(-32deg)), anchor: "west", lab(size: 8pt, fill: c.red)[往復する線の回る向き（車輪と同じ）])
})

#solution([8], level: "hyojun", title: [回る車輪をつるすと、振り子の振動面が回る], aim: [立てたこまと同じ式を、つるした場合の符号で読み直すこと。角速度の少し違う2つの円運動を重ねて、振動面の回転を導くこと。], fuda: "13-9, 7-8", back: [第9節の一定の傾きの歳差運動、第7巻第8節のフーコーの振り子])[
  #plan[
    傾きが一定の運動は、$dot.double(theta) = 0$ とおけば、立てたこまと同じ手順で調べられます。違うのは $cos theta_0$ が負になることだけですが、それで2つの解の符号が変わります。

    小さな振れでは、式が線形なので、解の和も解です。右まわりと左まわりの円運動を同じ半径で重ねると往復運動になり、2つの角速度の大きさの違いが、往復する線をゆっくり回します。
  ]
  #solve[
    #strong[(1)]　$dot.double(theta) = 0$、$theta = theta_0$ とおき、$sin theta_0 != 0$ で割ると、$I_1 cos theta_0 dot(phi)^2 - p dot(phi) + M g d = 0$ です。$theta_0 > 90 degree$ なので $cos theta_0 = -C$ です。これを入れて、全体に $-1$ をかけると
    $ I_1 C dot(phi)^2 + p dot(phi) - M g d = 0 $
    です。解の公式から
    $ dot(phi) = (-p plus.minus sqrt(p^2 + 4 I_1 C M g d)) / (2 I_1 C) $
    です。根号の中は、$p$ がどんなに小さくても正なので、解はいつも2つあります。また、2つの解の積は $-M g d \/ (I_1 C)$ で負なので、符号は逆です。立てたこまと違って、「十分速く回らないと傾きを保てない」という条件はありません。

    $p = 0$ なら $dot(phi) = plus.minus sqrt(M g d \/ (I_1 C))$ です。車輪が回っていない振り子が、どちら向きにも同じ速さで円を描く、円錐振り子です。
    #kotae[$I_1 C dot(phi)^2 + p dot(phi) - M g d = 0$。根号の中がいつも正で、解の積が負なので、符号の違う解が2つある。\ $p = 0$ では、どちらの向きにも同じ速さで回れる円錐振り子。]

    #strong[(2)]　$C approx 1$ とした2次方程式 $I_1 dot(phi)^2 + p dot(phi) - M g d = 0$ の2つの解の和は、解と係数の関係から求まります。
    $ Omega_1 + Omega_2 = -p / I_1 $
    $Omega_1 > 0$、$Omega_2 < 0$ とすると、負の $Omega_2$ のほうが、大きさが $p \/ I_1$ だけ大きいということです。
    #kotae[$Omega_1 + Omega_2 = -p \/ I_1$]

    #strong[(3)]　棒が $dot(phi) = Omega_i$ で鉛直な軸のまわりを回ると、車輪の中心も、水平な面の中を同じ角速度で回ります。はじめ $(a, 0)$ にある円運動は $(a cos Omega_i t, a sin Omega_i t)$ です。問題文の1つめの式に入れると、両辺を $a cos Omega_i t$ で割って
    $ -Omega_i^2 = -omega_0^2 + p / I_1 Omega_i $
    で、(2) の2次方程式を $I_1$ で割ったものになります（2つめの式も同じです）。どちらの円運動も解です。

    問題文の式は、$x$、$y$ とその時間微分の1次の項だけなので、解の和も解です。三角関数の和を積に直す公式を使うと
    $ x & = a cos Omega_1 t + a cos Omega_2 t = 2 a cos (Omega_1 - Omega_2) / 2 t cos (Omega_1 + Omega_2) / 2 t \
      y & = a sin Omega_1 t + a sin Omega_2 t = 2 a cos (Omega_1 - Omega_2) / 2 t sin (Omega_1 + Omega_2) / 2 t $
    です。2つの式に共通の $2 a cos ((Omega_1 - Omega_2) t \/ 2)$ は、正にも負にもなって往復する量です。残りの部分は、$x$ 軸から角 $(Omega_1 + Omega_2) t \/ 2$ の向きの単位ベクトルです。車輪の中心は、この向きの直線の上を往復し、直線は
    $ (Omega_1 + Omega_2) / 2 = -p / (2 I_1) = -(I_3 omega_3) / (2 I_1) $
    の角速度で回ります（図2）。

    負なので、上から見て時計回りです。$bold(e)_3$ は下を向いているので、$omega_3 > 0$ の車輪も、上から見ると時計回りです。2つの向きは同じです。
    #kotae[往復する直線が、角速度 $-I_3 omega_3 \/ (2 I_1)$ で回る。上から見て時計回りで、車輪の回る向きと同じ。]

    #zu([2], fig-path, [上から見た車輪の中心の道（3往復ぶん。見やすいように、線の回る速さを大きくした例）。はじめ（橙の丸）は、重ねた2つの円運動の速度が打ち消しきれず、横向きの小さな速度をもつ。])

    #strong[(4)]　$p = I_3 omega_3 = 5.0 times 10^(-3) times 20 = 0.10 "kg" dot "m"^2\/"s"$ なので、振動面の回る角速度の大きさと、1周の時間は
    $ p / (2 I_1) = 0.10 / 2.0 = 0.050 "rad/s", quad (2 pi) / 0.050 approx 126 "s" $
    で、2分ほどで1周します。

    2組の式を比べると、$p \/ I_1$ と $2 Omega sin lambda$ を入れかえただけで、同じ形です。どちらにも、水平な速度に比例し、速度に垂直で、右へ曲げる向きの項があります。そのため、振動面はどちらも、上から見て時計回りに、この項の係数の半分の角速度で回ります。

    違うのは、その項の原因です。フーコーの振り子では、回っているのは地面です。右へ曲げるのは、回る地面から見たときだけ現れるコリオリ力で、慣性系から見た振動面は、鉛直な軸のまわりには回りません。

    つるした車輪では、地面は回っていないとしてよく、振動面が慣性系から見ても本当に回ります。棒が動くと、車輪の角運動量も向きを変えます。ところが、重力のトルクは振り子をもどす分だけで、車輪の角運動量の向きを変える分はありません。そのため、棒の振れの角運動量がその分だけ逆向きに変わり、棒の動く向きが横へずれていくのです。
    #kotae[0.050 rad/s、1周に約 126 s。\ 同じなのは、速度に比例して横へ曲げる項があること。違うのは原因で、フーコーの振り子は地面の回転、つるした車輪は車輪の角運動量。]
  ]
  #verify(
    unit: [$p \/ I_1$ は（kg·m²/s）÷（kg·m²）で 1/s、角速度の単位です。(1) の2次方程式の3つの項は、どれも kg·m²/s² = N·m です。],
    limit: [$p -> 0$ では、直線は回らず、ふつうの振り子にもどります。反対に、車輪がとても速い（$p^2$ が $4 I_1 C M g d$ よりずっと大きい）と、2つの解は $M g d \/ p$ と $-p \/ (I_1 C)$ に近づきます。遅いほうは正で、上から見て車輪と逆の向きに首を振る、速いこまの歳差運動です。],
    number: [$M = 1.0$~kg、$d = 1.0$~m、$g = 9.8 space "m/s"^2$ とすると、(4) の値で $Omega_1 approx 3.08$~rad/s、$Omega_2 approx -3.18$~rad/s です。和は $-0.10$~rad/s で、$-p \/ I_1$ と合います。],
  )
  #pitfall[
    #slip([$cos theta_0 = +C$ のまま、$I_1 C dot(phi)^2 - p dot(phi) + M g d = 0$ とする], [$theta$ は鉛直上向きから測るので、つるしたこまでは $cos theta_0$ が負です。これは、立てたこまの式です。], [$p = 0$ とすると $dot(phi)^2 < 0$ となり、円錐振り子がなくなってしまいます。])
    #slip([振動面の回る角速度を、$Omega_1 + Omega_2 = -p \/ I_1$ とする], [往復する線の向きの角は $(Omega_1 + Omega_2) t \/ 2$ で、2つの円運動の角の平均です。], [もし $Omega_1$ と $Omega_2$ が同じ $Omega$ なら、和の運動も角速度 $Omega$ の円のはずですが、この式では $2 Omega$ になってしまいます。(4) の答えは、2倍の 0.10 rad/s、約 63 s になります。])
    #slip([$omega_3 > 0$ の車輪は、上から見て反時計回りだとする], [反時計回りに見えるのは、$bold(e)_3$ の先から見たときです。つるした車輪では、$bold(e)_3$ の先は下にあります。], [図1の緑の矢印では、手前の側が右から左へ動きます。上から見ると時計回りです。])
  ]
  #further[
    磁場の中を動く電荷も、速度に垂直で、速さに比例する力を受けます。そのため、電荷をもつおもりの振り子を鉛直な磁場の中で振らせると、(3) と同じ形の式になり、やはり振動面が回ります。この力は、第19巻第2節「ローレンツ力」で扱います。
  ]
]
