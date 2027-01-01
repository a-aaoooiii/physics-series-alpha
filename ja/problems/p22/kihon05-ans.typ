#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸 V/V0、縦軸 Q/(C0V0)。板あり Q = 4C0V（緑）、板なし Q = C0V（灰）。A は横へ（1,4）→（4,4）、B は下へ（1,4）→（1,1）
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 0.95)
  let P(v, q) = (v * sx, q * sy)
  line(P(0, 0), P(1, 4), P(4, 4), close: true, fill: c.orange.lighten(82%), stroke: none)
  line(P(0, 0), P(1, 4), P(1, 1), close: true, fill: c.blue.lighten(72%), stroke: none)
  xy-axes(x0: 0, x1: 4.5, y0: 0, y1: 4.5, sx: sx, sy: sy, xl: [$V$], yl: [$Q$], pad: 0.3)
  for (v, t) in ((1, [$V_0$]), (4, [$4 V_0$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (q, t) in ((1, [$C_0 V_0$]), (4, [$4 C_0 V_0$])) {
    line((-0.06, q * sy), (0.06, q * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.14, q * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line(P(0, 0), P(1.1, 4.4), stroke: (paint: c.green, thickness: 1.2pt))
  line(P(0, 0), P(4.4, 4.4), stroke: (paint: c.ink, thickness: 1.2pt))
  arr(P(1, 4), P(3.95, 4), color: c.orange, w: 1.8pt)
  arr(P(1, 4), P(1, 1.08), color: c.blue, w: 1.8pt)
  line(P(1, 1), P(1, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line(P(4, 4), P(4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line(P(0, 1), P(1, 1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line(P(0, 4), P(1, 4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  circle(P(1, 4), radius: 0.07, fill: c.ink, stroke: none)
  circle(P(4, 4), radius: 0.07, fill: c.ink, stroke: none)
  circle(P(1, 1), radius: 0.07, fill: c.ink, stroke: none)
  content(P(1.15, 4.42), anchor: "west", lab(size: 8pt, fill: c.green)[板あり $Q = 4 C_0 V$])
  content(P(2.0, 1.45), anchor: "west", lab(size: 8pt)[板なし $Q = C_0 V$])
  content(P(2.5, 3.9), anchor: "north", lab(fill: c.orange)[道A])
  content(P(1.07, 2.6), anchor: "west", lab(fill: c.blue)[道B])
})

#solution([5], level: "kihon", title: [板を引き抜く仕事：電池を外してからか、つないだままか], aim: [電荷一定とポテンシャルの差一定を区別し、電池がする仕事まで入れてエネルギーの出入りを数えること。仕事を図の面積として見ること。], fuda: "22-5, 18-4", back: [第5節の誘電体を引きこむ力、第18巻第4節の仮想仕事の方法（電池がつながっているとき）])[
  #plan[抜き方Aでは電荷 $Q$ が、抜き方Bではポテンシャルの差 $V$ が、抜いているあいだ変わりません。変わらない量を先に書き出してから、前と後のエネルギーを比べます。ゆっくり抜くので、運動エネルギーは考えなくてかまいません。

  エネルギーを変えるのは、Aでは手の仕事だけ、Bでは手の仕事と電池の仕事の和です。]
  #solve[
    #strong[(1)]　板が入っているときの静電容量は $4 C_0$ なので、はじめの電荷は $Q = 4 C_0 V_0$ です。電池を外したので、この電荷は変わりません。抜いたあとの静電容量は $C_0$ なので、ポテンシャルの差は $Q \/ C_0 = 4 V_0$ です。

    エネルギーは、はじめが $(1 \/ 2)(4 C_0) V_0^2 = 2 C_0 V_0^2$、あとが $(1 \/ 2) C_0 (4 V_0)^2 = 8 C_0 V_0^2$ です。増えた分が、手の仕事 $W_A$ です。
    $ W_A = 8 C_0 V_0^2 - 2 C_0 V_0^2 = 6 C_0 V_0^2 $
    #kotae[ポテンシャルの差は $4 V_0$、手の仕事は $6 C_0 V_0^2$。]

    #strong[(2)]　ポテンシャルの差は $V_0$ のままです。エネルギーは $2 C_0 V_0^2$ から $(1 \/ 2) C_0 V_0^2$ に変わるので、変化は $-(3 \/ 2) C_0 V_0^2$ です。

    極板の電荷は、$4 C_0 V_0$ から $C_0 V_0$ へ、$3 C_0 V_0$ だけ減ります。この電荷は電池へもどります。電池が送り出した電荷は $-3 C_0 V_0$ なので、電池がした仕事は $V_0 times (-3 C_0 V_0) = -3 C_0 V_0^2$ です。電池は、仕事をするのではなく、エネルギーを受け取っています。

    手の仕事を $W_B$ とすると、エネルギーの変化は $W_B$ と電池の仕事の和です。
    $ -3 / 2 C_0 V_0^2 = W_B - 3 C_0 V_0^2, quad W_B = 3 / 2 C_0 V_0^2 $
    #kotae[エネルギーの変化 $-(3 \/ 2) C_0 V_0^2$、電池の仕事 $-3 C_0 V_0^2$、手の仕事 $+(3 \/ 2) C_0 V_0^2$。]

    #strong[(3)]　板があるときは $Q = 4 C_0 V$、ないときは $Q = C_0 V$ で、どちらも原点を通る直線です。はじめの状態は、板があるときの直線の上の点 $(V_0, 4 C_0 V_0)$ です。Aでは $Q$ が変わらないので横に、Bでは $V$ が変わらないので下に進み、どちらも、板がないときの直線の上で終わります（図1）。
    #zu([1], fig-k05a, [2つの抜き方の道。橙の三角形の全体（青い部分も重なっている）がAの仕事、青い三角形がBの仕事。])
    Aの三角形は、底辺が道Aの長さ $4 V_0 - V_0 = 3 V_0$、高さが $4 C_0 V_0$ です。Bの三角形は、底辺が道Bの長さ $3 C_0 V_0$、高さが $V_0$ です。
    $ "A" : 1 / 2 times 3 V_0 times 4 C_0 V_0 = 6 C_0 V_0^2, quad "B" : 1 / 2 times 3 C_0 V_0 times V_0 = 3 / 2 C_0 V_0^2 $
    (1) と (2) の手の仕事に、それぞれ等しくなります。
    #kotae[直線は $Q = 4 C_0 V$ と $Q = C_0 V$、Aは横向き、Bは下向きの道（図1）。\ 三角形の面積は $6 C_0 V_0^2$ と $(3 \/ 2) C_0 V_0^2$ で、手の仕事と一致する。]

    #strong[(4)]　$6 \/ (3 \/ 2) = 4$ 倍です。

    ゆっくり抜くときの手の力は、板を引きこむ力と同じ大きさです。極板のあいだの電場は $E = V \/ d$ なので、力 $epsilon_0 (epsilon_upright(r) - 1) w V^2 \/ (2 d)$ は $E^2$ に比例します。

    Bでは、$V$ が $V_0$ のまま変わらないので、手の力もずっと同じです。Aでは、板が抜けるにつれて静電容量が小さくなり、同じ電荷を保つために $V$ が $V_0$ から $4 V_0$ まで上がります。電場が強くなり、手の力も大きくなっていきます。抜く距離は同じなので、Aのほうが大きな仕事になります。
    #kotae[4倍。Aでは、抜くにつれて電場が $V_0 \/ d$ から $4 V_0 \/ d$ まで強くなり、力が $E^2$ に比例して大きくなるから。]
  ]
  #verify(
    limit: [比誘電率を $epsilon_upright(r)$ のままにすると、$W_A = epsilon_upright(r) (epsilon_upright(r) - 1) C_0 V_0^2 \/ 2$、$W_B = (epsilon_upright(r) - 1) C_0 V_0^2 \/ 2$ です。$epsilon_upright(r) = 1$ なら、どちらも0です。板が真空と同じなら、抜くのに力は要らないので、合っています。比は、いつも $epsilon_upright(r)$ です。],
    number: [(4) の力から、比を直接求めます。板の入っている割合を $u$ とすると、静電容量は $(1 + 3 u) C_0$ なので、Aでは $V = 4 V_0 \/ (1 + 3 u)$ です。力の比 $(V \/ V_0)^2$ を、抜く道のりで平均すると
      $ integral_0^1 16 / (1 + 3 u)^2 dif u = 16 / 3 (1 - 1 / 4) = 4 $
      で、仕事の比と一致します。],
  )
  #pitfall[
    #slip([Bで電池の仕事を忘れて、手の仕事を $-(3 \/ 2) C_0 V_0^2$ とする], [電池がつながっているときは、手の仕事だけでなく、電池の仕事もエネルギーを変えます。], [手の仕事が負なら、板が手を外へ押していることになります。板は中へ引きこまれるので、抜く手の仕事は正のはずで、気づけます。])
    #slip([Bの電池の仕事を、$(1 \/ 2) V_0 times (-3 C_0 V_0)$ とする], [$1 \/ 2$ がつくのは、$V$ が電荷に比例して変わるときです。電池は、いつも同じ $V_0$ で電荷を受け取ります。], [手の仕事が0になります。引きこむ力があるのに、仕事なしで抜けることになり、おかしいと気づけます。])
  ]
  #further[三角形の面積が仕事になるのは、偶然ではありません。板を入れて少しずつ充電し、Aの抜き方で板を抜いてから放電すると、充電に $2 C_0 V_0^2$ を使い、放電で $8 C_0 V_0^2$ を取り出せます。差の $6 C_0 V_0^2$ は、手の仕事が電気のエネルギーに変わったものです。この1周が、図1の三角形のまわりを1周する道です。]
]
