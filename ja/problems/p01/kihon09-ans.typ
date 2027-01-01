#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：F-x グラフ。硬くなるばね F = −100x − 5000x³（実線）と、ふつうのばね F = −100x（点線）。
// 0〜0.2 m と −0.2〜0 m の、曲線と横軸のあいだの面積（同じ形で、原点について点対称）に色をつける
#let k09-f(x) = -100 * x - 5000 * x * x * x
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (11, 0.026)
  let n = 40
  let right = range(n + 1).map(i => (0.2 * i / n * sx, k09-f(0.2 * i / n) * sy))
  let left = range(n + 1).map(i => (-0.2 * i / n * sx, k09-f(-0.2 * i / n) * sy))
  line((0, 0), ..right, (0.2 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  line((0, 0), ..left, (-0.2 * sx, 0), close: true, fill: c.green-l, stroke: none)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25 * sx, 0), (0.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -66 * sy), (0, 66 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, 66 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$F$（N）])
  for k in (-0.2, -0.1, 0.1, 0.2) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
  }
  content((0.1 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$0.1$])
  content((0.2 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$0.2$])
  content((-0.1 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-0.1$])
  content((-0.2 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-0.2$])
  for k in (-60, 60) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
  }
  content((-0.12, 60 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$60$])
  content((0.12, -60 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$-60$])
  line((-0.2 * sx, 20 * sy), (0.2 * sx, -20 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  fplot(k09-f, -0.2, 0.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.2 * sx + 0.12, -58 * sy), anchor: "west", lab(fill: c.orange)[0.2 m から 0 までの仕事 $+4$~J])
  content((-0.2 * sx - 0.12, 58 * sy), anchor: "east", lab(fill: c.green)[0 から $-0.2$~m までの仕事 $-4$~J])
})

#solution([9], level: "kihon", title: [硬くなるばねの仕事], aim: [位置で決まる力の仕事を積分し、仕事と運動エネルギーの関係から、いちばん大きな速さと折り返し点を求めること。], fuda: "1-9", back: [第9節の仕事と運動エネルギーの関係（ばねの力の仕事）])[
  #plan[はじめは止まっているので、仕事と運動エネルギーの関係から $(1 \/ 2) m v^2 = W(x)$ です。速さは $W$ がいちばん大きいところでいちばん大きく、$W$ が再び0になるところで0（折り返し点）になります。$W$ は $F$ を $x = 0.2$ から $x$ まで積分して求めます。]
  #solve[
    #strong[(1)]　積分の変数を $s$ として
    $ W(x) = integral_(0.2)^x (-100 s - 5000 s^3) dif s = [-50 s^2 - 1250 s^4]_(0.2)^x = 4 - 50 x^2 - 1250 x^4 $
    です（単位は J）。下端での値 $-4$ を引くので、はじめの項は 4 です。
    $ 50 times 0.2^2 + 1250 times 0.2^4 = 50 times 0.04 + 1250 times 0.0016 = 2 + 2 = 4 $
    文字で書くと、$A = 0.2$~m として $W = (k \/ 2)(A^2 - x^2) + (beta \/ 4)(A^4 - x^4)$ です。
    #kotae[$W(x) = 4 - 50 x^2 - 1250 x^4$（単位は J）。]

    #strong[(2)]　$(1 \/ 2) times 1 times v^2 = W(x)$ より
    $ v^2 = 8 - 100 x^2 - 2500 x^4 $
    です。引く2つの項はどちらも0以上で、$x = 0$ のときだけ0なので、いちばん速いのは $x = 0$ です。そのとき $v^2 = 8$ なので、$v = 2 sqrt(2) approx 2.8$~m/s です。

    ふつうのばねでは $W(0) = (k \/ 2) A^2 = 2$~J なので、$v^2 = 4$ より $v = 2$~m/s です。硬くなるばねのほうが速いのは、$x^3$ の項のする仕事 $(beta \/ 4) A^4 = 2$~J が、ふつうのばねの分 2 J に上乗せされるからです。仕事が2倍なので、速さは $sqrt(2)$ 倍（およそ 1.4 倍）になります。
    #kotae[$x = 0$ で、$2 sqrt(2) approx 2.8$~m/s。ふつうのばねの $sqrt(2)$ 倍。]

    #strong[(3)]　折り返す位置では速さが0なので、$W(x) = 0$、つまり $1250 x^4 + 50 x^2 - 4 = 0$ です。$y = x^2$ とおくと $1250 y^2 + 50 y - 4 = 0$ で
    $ y = (-50 plus.minus sqrt(50^2 + 4 times 1250 times 4)) / (2 times 1250) = (-50 plus.minus 150) / 2500 $
    です。$y = x^2 >= 0$ なので $y = 0.04$ で、$x = plus.minus 0.2$ です。$x = 0.2$ は出発点なので、折り返すのは $x = -0.2$~m です。

    面積で見ると、$F(-x) = -F(x)$ なので、$F$-$x$ グラフは原点について点対称です（図1）。0.2 m から 0 m までは、力が動く向きと同じなので、仕事は正で、色をつけた面積の分（4 J）です。

    0 m から $-0.2$~m までは、力が動く向きと逆なので、仕事は負で、大きさは同じ形の面積の 4 J です。ここまで動くと2つが打ち消し合い、運動エネルギーがちょうど0に戻ります。
    #kotae[$x = -0.2$~m。$+4$~J と $-4$~J の仕事が打ち消し合い、速さが0に戻るから。]
  ]
  #zu([1], fig-k09a, [硬くなるばねの $F$-$x$ グラフ（実線）と、ふつうのばね（点線）。2つの色の面積は同じ形で、原点について点対称。0.2 m から 0 m までの仕事 4 J が、0 m から $-0.2$~m までで打ち消される。])
  #verify(
    unit: [$beta x^4 \/ 4$ の単位は（N/m³）×（m⁴）$=$ N·m $=$ J で、仕事の単位です。],
    limit: [$beta -> 0$ では $W(0) -> (k \/ 2) A^2$ で、いちばん大きな速さは $A sqrt(k \/ m) = 2$~m/s になり、本編のふつうのばねの式に戻ります。],
  )
  #pitfall[
    - 積分を $x$ から 0.2 まで（逆向き）とって、$W$ の符号を逆にする→仕事は、はじめの位置から終わりの位置まで積分します。→0.2 m から原点へ戻るあいだは力が動く向きと同じなので、$W > 0$ になるはずです。
    - 「硬くなるばねなので、いちばん速いのは力の大きい端のほう」→速さがいちばん大きいのは、力の向きが変わる（$W$ がいちばん大きい）$x = 0$ です。→端の $x = plus.minus 0.2$~m では $W = 0$ で、速さは0なので、気づけます。
  ]
  #further[このばねのポテンシャルエネルギーは $U = (1 \/ 2) k x^2 + (1 \/ 4) beta x^4$ です。振れ幅を小さくすると $x^4$ の項が無視できるようになり、ふつうのばねに近づきます。このことは、第3巻第11節「平衡点のまわりの小さな振動」で扱います。]
]
