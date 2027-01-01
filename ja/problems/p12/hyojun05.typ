#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.2 は、傾けて静かにはなした2重振り子の動きを、1つの基準振動で答える。第7節 ステップ1 は「2重振り子の θ₁ では、こう簡単には読めない」と断るだけ。ここは一般化運動量 p₁ の中身を読み、打撃のあとの速度を p の変わり方から決め、2つの基準振動の重ね合わせで動きを書く。

// 図1：(a) 角 θ₁、θ₂ の決め方。(b) まっすぐぶら下がった2重振り子の下のおもりを、水平に打つ
#let fig-dp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hatch(x) = {
    line((x - 0.7, 0), (x + 0.7, 0), stroke: (paint: c.sub, thickness: 1pt))
    for k in range(6) { line((x - 0.6 + k * 0.24, 0), (x - 0.48 + k * 0.24, 0.14), stroke: (paint: c.sub, thickness: 0.4pt)) }
  }
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  // (a)
  hatch(0)
  let (t1, t2) = (24deg, 42deg)
  let p1 = (1.7 * calc.sin(t1), -1.7 * calc.cos(t1))
  let p2 = (p1.at(0) + 1.7 * calc.sin(t2), p1.at(1) - 1.7 * calc.cos(t2))
  line((0, 0), (0, -1.5), stroke: dash)
  line(p1, (p1.at(0), p1.at(1) - 1.4), stroke: dash)
  line((0, 0), p1, stroke: (paint: c.ink, thickness: 1.2pt))
  line(p1, p2, stroke: (paint: c.ink, thickness: 1.2pt))
  arc((0, 0), start: -90deg, stop: -90deg + t1, radius: 0.85, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt))
  content((0.21, -1.08), anchor: "center", lab(size: 8pt, fill: c.green)[$theta_1$])
  arc(p1, start: -90deg, stop: -90deg + t2, radius: 0.65, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt))
  content((p1.at(0) + 0.32, p1.at(1) - 0.86), anchor: "center", lab(size: 8pt, fill: c.green)[$theta_2$])
  circle(p1, radius: 0.13, fill: c.blue, stroke: none)
  circle(p2, radius: 0.13, fill: c.orange, stroke: none)
  content((p1.at(0) + 0.2, p1.at(1) + 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[$m_1$])
  content((p2.at(0) + 0.2, p2.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[$m_2$])
  content((p1.at(0) / 2 + 0.12, p1.at(1) / 2 + 0.05), anchor: "west", lab(size: 8pt)[$ell_1$])
  content(((p1.at(0) + p2.at(0)) / 2 + 0.1, (p1.at(1) + p2.at(1)) / 2 + 0.1), anchor: "west", lab(size: 8pt)[$ell_2$])
  content((0.6, -3.75), anchor: "north", lab(size: 8.5pt)[(a)])
  // (b)
  let x = 5.6
  hatch(x)
  line((x, 0), (x, -3.4), stroke: (paint: c.ink, thickness: 1.2pt))
  circle((x, -1.7), radius: 0.13, fill: c.blue, stroke: none)
  circle((x, -3.4), radius: 0.13, fill: c.orange, stroke: none)
  content((x + 0.22, -1.7), anchor: "west", lab(size: 8pt, fill: c.blue)[上のおもり])
  content((x + 0.22, -3.4), anchor: "west", lab(size: 8pt, fill: c.orange)[下のおもり])
  arr((x - 1.35, -3.4), (x - 0.2, -3.4), color: c.red, w: 1.4pt)
  content((x - 0.8, -3.28), anchor: "south", lab(size: 8pt, fill: c.red)[力積 $J$])
  content((x, -3.75), anchor: "north", lab(size: 8.5pt)[(b)])
})

#problem([5], level: "hyojun", title: [2重振り子をたたく：2つの一般化運動量の意味], display: [2重振り子をたたく：\ 2つの一般化運動量の意味], fuda: "12-7, 12-10, 5-1", time: [35分], types: ([説明],))[
  上から順に、長さ $ell_1$ の軽い棒、質量 $m_1$ のおもり、長さ $ell_2$ の軽い棒、質量 $m_2$ のおもりをつないだ2重振り子が、1つの鉛直な平面の中で動きます。支点とつなぎ目はなめらかです。2本の棒が鉛直下向きとなす角を $theta_1$、$theta_2$ とすると（図1 (a)）、ラグランジアンは
  $ L = 1 / 2 (m_1 + m_2) ell_1^2 dot(theta)_1^2 + 1 / 2 m_2 ell_2^2 dot(theta)_2^2 + m_2 ell_1 ell_2 dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2) & \
    + (m_1 + m_2) g ell_1 cos theta_1 + m_2 g ell_2 cos theta_2 & $
  です。おもりの水平な位置は $x_1 = ell_1 sin theta_1$、$x_2 = ell_1 sin theta_1 + ell_2 sin theta_2$ です。時刻だけで決まる水平な力 $F(t)$ がおもりにはたらくときは、そのおもりの $x$ を使って、$L$ に $F(t) x$ を足せばよいことを使ってかまいません（$x$ で微分すると力 $F(t)$ になるからです）。

  2本の棒がまっすぐぶら下がって止まっているところで、おもりの1つを、短い時間だけ水平に打ちます（図1 (b)）。打つ力を時間で積分した力積を $J$ とします。打つあいだ、棒は鉛直のままだとみなします。

  #zu([1], fig-dp, [(a) 角 $theta_1$、$theta_2$ は、どちらも鉛直下向きから測る。(b) まっすぐぶら下がった2重振り子の、下のおもりを水平に打つ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2本の棒が鉛直な瞬間（$theta_1 = theta_2 = 0$）の、おもりの水平な速度を $v_1$、$v_2$ とします。一般化運動量 $p_1 = partial L \/ partial dot(theta)_1$、$p_2 = partial L \/ partial dot(theta)_2$ を、$v_1$、$v_2$ で表しなさい。$p_1$ が「上のおもりの、支点のまわりの角運動量」ではないのはなぜか、$theta_1$ だけを動かすと何が動くかに注目して説明しなさい。],
    [(2)　下のおもりを打った直後の $v_1$、$v_2$ を求めなさい。上のおもりを打った場合も求めなさい。どちらの場合も、打たれなかったおもりが動き出さない理由を、棒の力の向きから説明しなさい。],
    [(3)　$m_1 = m_2 = m$、$ell_1 = ell_2 = ell$ とし、下のおもりを弱く打ちます。そのあとの振れは小さく、動きは2つの基準振動の重ね合わせになります。$omega_0^2 = g \/ ell$ として、基準振動は次の2つです（使ってよい）。
    - 角振動数 $omega_- = sqrt(2 - sqrt(2)) thin omega_0$ で、いつも $theta_2 = sqrt(2) thin theta_1$
    - 角振動数 $omega_+ = sqrt(2 + sqrt(2)) thin omega_0$ で、いつも $theta_2 = -sqrt(2) thin theta_1$
    打った時刻を $t = 0$、$u = J \/ m$ として、$theta_1 (t)$ と $theta_2 (t)$ を求めなさい。],
    [(4)　打ってすぐのあいだ（$omega_0 t$ が1よりずっと小さいとき）、$theta_1$ は $t$ の何乗に比例しますか。$z$ が小さいときの $sin z approx z - z^3 \/ 6$ を使って、比例する係数まで求めなさい。それより低い次数の項がない理由も説明しなさい。],
  )
]
