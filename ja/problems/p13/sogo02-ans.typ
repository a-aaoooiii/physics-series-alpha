#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U_eff ≈ −pH cos α（H = Ω cos λ）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0 / 90
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-205 * sx, 0), (212 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((215 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$alpha$])
  content((0, 1.5 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$U_"eff"$])
  curve(a => (a * sx, -sy * calc.cos(a * 1deg)), -200, 200, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  for (a, l) in ((-180, [南]), (-90, [東]), (90, [西]), (180, [南])) {
    line((a * sx, -0.06), (a * sx, 0.06), stroke: st)
  }
  content((90 * sx + 0.1, -0.1), anchor: "north-west", lab(size: 8.5pt)[$90 degree$（西）])
  content((-90 * sx - 0.1, -0.1), anchor: "north-east", lab(size: 8.5pt)[$-90 degree$（東）])
  content((180 * sx, -0.12), anchor: "north", lab(size: 8.5pt)[$180 degree$])
  content((-180 * sx, 0.1), anchor: "south", lab(size: 8.5pt)[$-180 degree$])
  line((0, -sy), (0.55, -sy), stroke: dot)
  content((0.95, -sy - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.green)[安定（北）])
  line((0.12, -sy), (0.9, -sy), stroke: (paint: c.green, thickness: 0.4pt))
  circle((0, -sy), radius: 0.075, fill: c.green, stroke: none)
  circle((180 * sx, sy), radius: 0.07, fill: white, stroke: (paint: c.red, thickness: 1pt))
  circle((-180 * sx, sy), radius: 0.07, fill: white, stroke: (paint: c.red, thickness: 1pt))
  content((180 * sx, sy + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.red)[不安定（南）])
  content((-180 * sx, sy + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.red)[不安定（南）])
})

// 図3：北へ進む船の上での、地面の軸の角速度の水平な成分（上から見た図。西の成分は大きく描いた）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.3
  let w = 0.75
  line((0, -0.25), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0, 2.8), anchor: "south", lab(size: 8.5pt, fill: c.sub)[北])
  line((0.25, 0), (-1.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((-1.65, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[西])
  arr((0, 0), (0, H), color: c.green, w: 1.3pt)
  arr((0, H), (-w, H), color: c.orange, w: 1.3pt)
  arr((0, 0), (-w, H), color: c.blue, w: 1.5pt)
  content((0.1, 1.15), anchor: "west", lab(size: 8.5pt, fill: c.green)[$Omega cos lambda$（地球の自転）])
  content((-w - 0.08, H), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$v \/ R$（船の動き）])
  content((-0.62, 1.2), anchor: "east", lab(size: 8.5pt, fill: c.blue)[軸の落ち着く向き])
  arc((0, 0), start: 90deg, stop: 90deg + calc.atan(w / H), radius: 0.95, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((-0.13, 1.0), anchor: "south", lab(size: 8.5pt, fill: c.red)[$delta$])
})

#solution([2], level: "sogo", title: [北を指すこま（ジャイロコンパス）を設計する], aim: [回っている地面の上に置いた剛体のラグランジアンを、角速度の成分から作り、循環座標とエネルギー関数を使って、向きの安定、揺れの周期、支える枠のトルクまでを通して求めること。], fuda: "13", back: [第6節の角速度の足し合わせ、第7節の主慣性モーメントで書いた運動エネルギー、第1・2節の対称性と保存量、第3節のエネルギー関数、第9節の有効ポテンシャル、第4節の小さな振動、第8節の回る座標系での角運動量の変わり方])[
  #plan[
    車輪は、地面、枠、車輪の軸という3段の回転を重ねています。角速度はベクトルとして足せるので、足したものを、車輪の軸の向きと、それに垂直な2つの向きに分けます。車輪は対称なので、その2つの向きは、車輪といっしょに回っていなくても主軸です。

    あとは、こまと同じ進め方です。$psi$ の一般化運動量が一定なので、エネルギー関数から $dot(psi)$ を消すと、$alpha$ だけの1次元の運動になります。(7) は、角運動量の向きが地面といっしょに回ることに注目します。(8) は、船の動きが、地面の軸の角速度をどう変えるかを考えます。
  ]
  #solve[
    よく出る組み合わせなので、地球の自転の角速度の水平な成分を $H = Omega cos lambda$ と書きます。

    #strong[(1)]　車輪の角速度は、地面の軸の回転 $bold(Omega)$、枠が地面に対して鉛直な軸のまわりに回る $dot(alpha) bold(e)_z$、車輪が枠に対して回る $dot(psi) bold(e)_3$ の和です。
    $ bold(omega) = bold(Omega) + dot(alpha) bold(e)_z + dot(psi) bold(e)_3 $
    $bold(e)_3 = (cos alpha, sin alpha, 0)$、$bold(e)_"横" = (-sin alpha, cos alpha, 0)$、$bold(e)_z = (0, 0, 1)$ は、たがいに垂直な単位ベクトルです。そこで、それぞれとの内積をとれば成分が出ます。$bold(Omega) = (H, 0, Omega sin lambda)$ なので、次のとおりです。
    $ bold(omega) dot bold(e)_3 &= H cos alpha + dot(psi) \
      bold(omega) dot bold(e)_"横" &= -H sin alpha \
      bold(omega) dot bold(e)_z &= Omega sin lambda + dot(alpha) $

    #kotae[$bold(omega) = bold(Omega) + dot(alpha) bold(e)_z + dot(psi) bold(e)_3$ の、$bold(e)_3$、$bold(e)_"横"$、$bold(e)_z$ との内積が、問題文の3つの成分になる。]

    #strong[(2)]　$I_1 = I_2$ の車輪では、軸に垂直な向きは、どれも主慣性モーメントが $I_1$ の主軸です。車輪が $psi$ だけ回っても、$bold(e)_"横"$ と $bold(e)_z$ はいつも主軸なので、重心のまわりの運動エネルギーは、(1) の成分の2乗で書けます。
    $ T = 1 / 2 I_1 [H^2 sin^2 alpha + (dot(alpha) + Omega sin lambda)^2] + 1 / 2 I_3 (dot(psi) + H cos alpha)^2 $

    重心は、地面といっしょに、地軸のまわりを一定の速さで回ります。その運動エネルギーは $alpha$ にも $psi$ にもよらない定数です。重力のポテンシャルエネルギーも、重心の高さが変わらないので定数です。定数は運動方程式を変えないので、除いて考えます。

    #kotae[$L = T = (1 \/ 2) I_1 [Omega^2 cos^2 lambda sin^2 alpha + (dot(alpha) + Omega sin lambda)^2] + (1 \/ 2) I_3 (dot(psi) + Omega cos lambda cos alpha)^2$。\ 重心の速さも高さも、$alpha$ と $psi$ によらず一定。]

    #strong[(3)]　$L$ は $dot(psi)$ を含みますが、$psi$ を含みません。$psi$ は循環座標です。車輪を自分の軸のまわりに、どれだけ余分に回しておいても、軸のまわりに対称なので、もとと同じ形で、運動の法則が変わらないからです。対応する一般化運動量は一定です。
    $ p = (partial L) / (partial dot(psi)) = I_3 (dot(psi) + H cos alpha) = I_3 omega_3 $

    $alpha$ は循環座標ではありません。地球の自転があるので、軸の向きを水平な面の中で回すと、$L$ が変わるからです。

    #kotae[循環座標は $psi$。車輪を軸のまわりに回しても同じ形であるという対称性から、$p = I_3 omega_3 = I_3 (dot(psi) + Omega cos lambda cos alpha)$ が一定。]

    #strong[(4)]　$L$ は時刻 $t$ をじかに含まないので、エネルギー関数 $h$ は一定です。地球が一定の角速度で回っているので、いつ実験しても同じ結果になります。

    $h$ を、(1) のベクトルの和を使って計算します。$T = (1 \/ 2) bold(omega) dot bold(L)$ で、$bold(omega)$ が少し変わると、$T$ は $bold(L) dot Delta bold(omega)$ だけ変わります。$bold(omega)$ は、$dot(alpha)$ に $bold(e)_z$、$dot(psi)$ に $bold(e)_3$ をかけた項を含むので、一般化運動量は、角運動量のその向きの成分です。
    $ (partial T) / (partial dot(alpha)) = bold(L) dot bold(e)_z, quad (partial T) / (partial dot(psi)) = bold(L) dot bold(e)_3 $
    これをエネルギー関数の式に入れ、$dot(alpha) bold(e)_z + dot(psi) bold(e)_3 = bold(omega) - bold(Omega)$ を使います。
    $ h = bold(L) dot (dot(alpha) bold(e)_z + dot(psi) bold(e)_3) - T = bold(L) dot (bold(omega) - bold(Omega)) - T = 2 T - bold(Omega) dot bold(L) - T = T - bold(Omega) dot bold(L) $

    $h$ が一定なので、$T$ の変わった分は $bold(Omega) dot bold(L)$ の変わった分と同じです。$bold(L)$ は、枠が車輪にトルク $bold(N)$ を加えることで変わり、$bold(Omega)$ は一定なので、次の式になります。
    $ (dif T) / (dif t) = bold(Omega) dot (dif bold(L)) / (dif t) = bold(Omega) dot bold(N) $
    右辺は、角速度 $bold(Omega)$ で回る地面が、枠を通して車輪にする仕事の割合です。車輪の運動エネルギーが増えるとき、その分は地球の自転から来ています。

    #kotae[$L$ が時刻をじかに含まないので $h$ は一定。$h = bold(L) dot (bold(omega) - bold(Omega)) - T = T - bold(Omega) dot bold(L)$。\ 仕事をするのは、枠を通して車輪を押す、自転している地球。]

    #strong[(5)]　定義どおりに、$h = dot(alpha) (partial L \/ partial dot(alpha)) + dot(psi) (partial L \/ partial dot(psi)) - L$ を計算します。$alpha$ と $psi$ の部分に分けます。

    $I_1$ のかかる部分は、次のようになります。$dot(alpha) Omega sin lambda$ の項は打ち消し合います。
    $ & I_1 (dot(alpha) + Omega sin lambda) dot(alpha) - 1 / 2 I_1 [H^2 sin^2 alpha + (dot(alpha) + Omega sin lambda)^2] \
      & quad = 1 / 2 I_1 dot(alpha)^2 - 1 / 2 I_1 H^2 sin^2 alpha - 1 / 2 I_1 Omega^2 sin^2 lambda $

    $I_3$ のかかる部分は $p dot(psi) - (1 \/ 2) I_3 omega_3^2$ です。$dot(psi) = omega_3 - H cos alpha$ と $I_3 omega_3^2 = p^2 \/ I_3$ を使って、$dot(psi)$ を消します。
    $ p (omega_3 - H cos alpha) - p^2 / (2 I_3) = p^2 / (2 I_3) - p H cos alpha $

    2つを足し、$alpha$ も $dot(alpha)$ も含まない $p^2 \/ (2 I_3)$ と $-(1 \/ 2) I_1 Omega^2 sin^2 lambda$ を定数にまとめると、$H = Omega cos lambda$ なので、問題文の式になります。
    $ h = 1 / 2 I_1 dot(alpha)^2 + U_"eff" (alpha) + "定数", quad U_"eff" (alpha) = -p H cos alpha - 1 / 2 I_1 H^2 sin^2 alpha $

    #strong[グラフ]。2つの項の大きさの比は、およそ $I_1 H \/ (2 p)$ です。$p >> I_1 Omega$ なら、2つめの項は無視でき、$U_"eff" approx -p H cos alpha$ です（図2）。谷の底は $alpha = 0$、山の頂上は $alpha = 180 degree$ です。軸は、$bold(e)_3$ が北を向くときに安定で、南を向くときは、つり合ってはいますが不安定です。

    #zu([2], fig2, [$p >> I_1 Omega$ のときの有効ポテンシャル。$bold(e)_3$ が北を向く $alpha = 0$ が谷の底。])

    #kotae[$h$ から $dot(psi)$ を消すと問題文の式になる。グラフは図2で、$bold(e)_3$ が北を向くとき（$alpha = 0$）が安定、南を向くときは不安定。]

    #strong[(6)]　$alpha$ が小さいとき、$cos alpha approx 1 - alpha^2 \/ 2$ から $U_"eff" approx -p H + (1 \/ 2) p H alpha^2$ です。$h$ は、質量のかわりに $I_1$、ばね定数のかわりに $p H$ をもつ単振動のエネルギーの形なので、角振動数は $sqrt(p H \/ I_1)$ です。
    $ (2 pi) / sqrt(p H \/ I_1) = 2 pi sqrt(I_1 / (I_3 omega_3 Omega cos lambda)) $

    数値を入れます。$I_3 \/ I_1 = 2$、$cos 60 degree = 1 \/ 2$ なので、根号の中の逆数は次の値です。
    $ (I_3 omega_3 Omega cos lambda) / I_1 = 2 times 2.0 times 10^3 times 7.3 times 10^(-5) times 1 / 2 = 0.146 space "s"^(-2) $
    角振動数は $sqrt(0.146) approx 0.382$~rad/s で、周期は $6.28 \/ 0.382 approx 16$~s です。

    #kotae[周期は $2 pi sqrt(I_1 \/ (I_3 omega_3 Omega cos lambda))$ で、約 16 s。]

    #strong[(7)]　$alpha = 0$、$dot(alpha) = 0$ のとき、(1) の成分に主慣性モーメントをかけて、角運動量は次のとおりです。
    $ bold(L) = I_3 omega_3 bold(e)_3 + I_1 Omega sin lambda bold(e)_z = (p, 0, I_1 Omega sin lambda) $
    これは、地面の軸で見ると一定です。けれども地面の軸は、慣性系に対して $bold(Omega)$ で回っているので、慣性系では $bold(L)$ の向きが変わり続けます。その変わり方がトルクです。
    $ bold(N) = (dif bold(L)) / (dif t) = bold(Omega) times bold(L) = (0, p Omega sin lambda - I_1 Omega^2 sin lambda cos lambda, 0) $
    2つめの項は、1つめの $I_1 Omega cos lambda \/ p$ 倍で、とても小さいので無視できます。トルクは $y$ の正の向き、つまり西向きで、大きさは $p Omega sin lambda$ です。

    数値は、$p = 2.0 times 10^(-3) times 2.0 times 10^3 = 4.0 "kg" dot "m"^2\/"s"$、$sin 60 degree approx 0.866$ から求まります。
    $ p Omega sin lambda = 4.0 times 7.3 times 10^(-5) times 0.866 approx 2.5 times 10^(-4) "N" dot "m" $

    #strong[軸を自由にすると]、トルクがなくなるので、慣性系では軸の向きが変わりません。地面のほうが $bold(Omega)$ で回るので、地面から見ると、軸の先は $-bold(Omega) times bold(e)_3$ の速さで動きだします。$bold(e)_3 = (1, 0, 0)$ を入れると $(0, -Omega sin lambda, 0)$ で、東向きです。西向きのトルクは、東へずれていこうとする軸を、北へ向け直し続けています。

    #kotae[西向きで、大きさ $I_3 omega_3 Omega sin lambda approx 2.5 times 10^(-4) "N" dot "m"$。\ 軸を自由にすると、地面から見て東へ動きだす。]

    #strong[(8)]　(1) から (5) で使ったのは、装置を置いた場所の軸（北、西、鉛直上向き）が、慣性系に対してどんな角速度で回っているかだけです。北を向いたのは、その角速度の水平な成分が北向きだったからです。軸は、この水平な成分の向きに落ち着きます。

    地球の半径を $R$ とします。船が北へ速さ $v$ で進むと、船の場所の鉛直な向きは、地球の中心のまわりを角速度 $v \/ R$ で北へ傾いていきます。鉛直上向きを北へ倒す回転の軸は、右ねじの規則で西向きです（$bold(e)_y times bold(e)_z = bold(e)_x$）。したがって、水平な成分は、北向きの $Omega cos lambda$ と、西向きの $v \/ R$ を足したものになります（図3）。

    #zu([3], fig3, [北へ進む船の上での、北・西・鉛直の軸の角速度の水平な成分（上から見た図。西の成分は大きく描いた）。])

    真北からのずれの角 $delta$ は、2つの成分の比で決まります。
    $ tan delta = (v \/ R) / (Omega cos lambda) = v / (R Omega cos lambda) = 10 / (6.4 times 10^6 times 7.3 times 10^(-5) times 0.50) = 10 / 234 approx 0.043 $
    小さな角なので $delta approx 0.043$~rad で、$57.3 degree$ をかけて、約 $2.5 degree$ です。船で使うときは、速さと緯度に応じて、この分を直さなければなりません。

    #strong[北極では]、$lambda = 90 degree$ で $cos lambda = 0$ なので、自転の角速度は鉛直で、水平な成分がありません。$U_"eff"$ はどの $alpha$ でも同じ値になり、軸を引きもどすはたらきがなくなります。地面から見て、どの水平な向きも特別ではないからです。北極に近づくだけでも、揺れの周期が長くなり、船の速さによるずれも大きくなります。

    #kotae[真北から西へ約 $2.5 degree$ ずれる（$tan delta = v \/ (R Omega cos lambda)$）。\ 北極では、自転の角速度に水平な成分がなく、どの向きも同じになるので使えない。]
  ]
  #verify(
    unit: [$p Omega$ は $"kg" dot "m"^2\/"s" times 1\/"s" = "kg" dot "m"^2\/"s"^2$ で、エネルギーの単位 J であり、トルクの単位 N·m とも同じです。(6) の根号の中は、$I_1 \/ I_3$ が単位のない数なので 1 ÷ (1/s²) $=$ s² で、周期は s になります。],
    limit: [$omega_3 -> infinity$ では周期が0に近づき、速く回すほど、すばやく北を向きます。赤道（$lambda = 0$）では、周期がいちばん短く、(7) のトルクは0です。北を向いた軸が地軸と平行なので、地球が回っても、軸の向きを変えなくてよいからです。],
    number: [(5) で落とした項の割合は $I_1 H \/ (2 p) = H \/ (4 omega_3) approx 5 times 10^(-9)$ で、無視してかまいません。(7) のトルクは、質量 1 g のおもりを、軸から 2.6 cm のところにつるしたときの重力のトルク（$10^(-3) times 9.8 times 0.026 approx 2.5 times 10^(-4) "N" dot "m"$）くらいの、小さなものです。],
  )
  #pitfall[
    #slip([(5) で、$dot(psi) + H cos alpha = p \/ I_3$ を、ラグランジアンに先に入れる], [$alpha$ のラグランジュ方程式は、$dot(psi)$ を止めて $alpha$ で偏微分して作ります。先に入れると、$I_3$ のかかる項が定数になり、$p H cos alpha$ がまるごと消えます。], [残るのは $-(1 \/ 2) I_1 H^2 sin^2 alpha$ だけで、軸は東か西を向くのが安定、揺れの周期は $2 pi \/ H approx 1.7 times 10^5$~s（約2日）になります。答えに $omega_3$ が入らず、車輪を回しても回さなくても同じになることで気づけます。])
    #slip([(7) で、「軸は止まっているから、トルクは0」とする], [止まって見えるのは、地面から見たときです。慣性系では、軸は地面といっしょに向きを変えています。], [トルクが0なら、軸は星に対して同じ向きを保つはずで、地面といっしょに回って北を指し続けることはできません。])
    #slip([(8) で、$tan delta = v \/ (R Omega)$ とする], [比べる相手は、自転の角速度の全体ではなく、その水平な成分 $Omega cos lambda$ です。], [ずれが約 $1.2 degree$ と、半分になります。この式では緯度が入らないので、北極でもふつうに使えることになり、(8) の後半と合いません。])
  ]
  #further[
    枠をはずして軸を自由にすると、軸は慣性系で同じ向きを保ち、地面から見ると、星と同じように、地軸のまわりを約1日で1周します。車輪を逆向きに回すと、枠のある装置では $bold(e)_3$ と逆の端が北を向きます。どちらに回しても、車輪の回る向きが、地球の自転の向きにできるだけそろおうとします。
  ]
]
