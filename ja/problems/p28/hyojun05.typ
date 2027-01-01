#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題と到達テスト3 は、1つの電子が円軌道を回る・止まる場合。ここは2つの粒子が両方動く衝突で、$q/m$ の差が放射を決めること、同じ種類の粒子どうしでは放射が消えることを示し、まっすぐ通りすぎるあいだの放射を積分で求める。

// 図1：電子が、動かない陽子のそばを、まっすぐ通りすぎる
#let fig-pass = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.35
  let x = -2.2
  line((-3.9, b), (3.9, b), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (0, b), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.1, b / 2), anchor: "west", lab[$b$])
  line((0, 0), (x, b), stroke: (paint: c.ink, thickness: 0.6pt))
  content((x / 2 - 0.05, b / 2 - 0.08), anchor: "north-east", lab[$sqrt(b^2 + v^2 t^2)$])
  arc((0, 0), start: 90deg, stop: 90deg + calc.atan(-x / b), radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.32, 0.62), anchor: "south", lab(size: 8pt)[$u$])
  circle((0, 0), radius: 0.13, fill: c.red, stroke: none)
  content((0.2, -0.05), anchor: "north-west", lab(fill: c.red)[陽子（$+e$、動かない）])
  arr((x, b), (x + 0.95, b), color: c.blue, w: 1.2pt)
  content((x + 0.75, b + 0.1), anchor: "south", lab(fill: c.blue)[$v$])
  arr((x, b), (x + 0.55, b - 0.55 * b / 2.2), color: c.orange, w: 1.2pt)
  content((x + 0.02, b - 0.36), anchor: "east", lab(fill: c.orange)[引力])
  circle((x, b), radius: 0.09, fill: c.blue, stroke: none)
  content((x + 0.1, b + 0.14), anchor: "south-east", lab(fill: c.blue)[電子（$-e$、$m$）])
})

#problem([5], level: "hyojun", title: [2つの粒子の衝突：どの組が強く光るか], fuda: "28-3, 28-5, 6-3", time: [35分], types: ([長い計算], [見積もり]))[
  2つの粒子（電荷 $q_1$、$q_2$、質量 $m_1$、$m_2$）が、たがいに力をおよぼし合うだけで、近づいて、すれちがいます。運動は古典物理で考えます。速さはどちらも光の速さ $c$ よりずっと遅く、2つの距離は、出る光の波長よりずっと短いとします。放射は双極子モーメントの和 $bold(p) = q_1 bold(r)_1 + q_2 bold(r)_2$ で決まり、放射電力は $dot.double(bold(p))^2 \/ (6 pi epsilon_0 c^3)$ です。

  電子の質量を $m$、陽子の質量を $1836 m$、重水素の原子核の電荷と質量を、$e$ と陽子の質量の2倍、ヘリウムの原子核の電荷と質量を、$2 e$ と陽子の質量の4倍とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　粒子1が粒子2から受ける力を $bold(F)$ とします。$dot.double(bold(p))$ を $q_1$、$q_2$、$m_1$、$m_2$、$bold(F)$ で表しなさい。],
    [(2)　次の4つの組のうち、双極子放射が出ないものをすべて選び、理由を答えなさい。
    (ア) 陽子と陽子、(イ) 電子と陽子、(ウ) 重水素の原子核とヘリウムの原子核、(エ) 陽子と重水素の原子核。\
    また、同じ大きさの力をおよぼし合う瞬間で比べると、(イ) の放射電力は (エ) の何倍ですか。],
    [(3)　電子が、陽子のそばを、いちばん近いときの距離 $b$、速さ $v$ で通りすぎます。陽子は重いので動かず、電子の道はほとんど曲がらないので、一定の速さでまっすぐ進むとみて力を計算します（図1）。通りすぎるあいだに放射するエネルギー $W$ と、電子の運動エネルギー $K$ の比が、次のようになることを示しなさい。
    $ W / K = (2 pi) / 3 ((r_e c) / (b v))^3, quad r_e = e^2 / (4 pi epsilon_0 m c^2) $],
    [(4)　$v = 1.0 times 10^7$~m/s、$b = 1.0 times 10^(-10)$~m のとき、$W \/ K$ と $W$ を求めなさい。また、電子が道に垂直な向きに受けとる運動量を求めて、道の曲がる角を見積もり、「まっすぐ進む」とみたことが正しかったかを確かめなさい。$r_e = 2.82 times 10^(-15)$~m、$c = 3.00 times 10^8$~m/s、$m = 9.11 times 10^(-31)$~kg とします。],
  )

  #zu([1], fig-pass, [陽子のそばを通りすぎる電子。いちばん近づく時刻を $t = 0$ とする。])
]
