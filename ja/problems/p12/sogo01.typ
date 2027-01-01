#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節の回る輪のビーズ（自由度1）と、第10節の2重振り子（回さない）は別々の装置。到達テスト7 は、回る棒とばねのビーズ1つ。ここは2重振り子を回し、基準振動の形は変わらず ω² が Ω² だけ下がること、開き始める形、傾いたつり合い、棒の張力、モーターのトルクまでを、1つの装置で通す。

// 図1：回る鉛直な軸の下の端につないだ2重振り子
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 1.75
  let a = 28deg
  let b = 42deg
  let P = (l * calc.sin(a), -l * calc.cos(a))
  let Q = (P.at(0) + l * calc.sin(b), P.at(1) - l * calc.cos(b))
  let dash = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  let thin = (paint: c.sub, thickness: 0.5pt)
  // 回る平面
  line((-1.45, 0.35), (2.75, 0.35), (2.75, -3.45), (-1.45, -3.45), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.7, -3.4), anchor: "south-east", lab(size: 8pt, fill: c.sub)[回る平面])
  // モーターと軸
  rect((-0.32, 1.05), (0.32, 1.5), fill: white, stroke: (paint: c.sub.darken(30%), thickness: 0.8pt))
  content((0.42, 1.28), anchor: "west", lab(size: 8pt, fill: c.sub)[モーター])
  line((0, 1.05), (0, 0), stroke: (paint: c.sub.darken(30%), thickness: 2pt))
  arc((0, 0.68), start: 200deg, stop: 520deg, radius: (0.34, 0.1), anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.38))
  content((0.44, 0.7), anchor: "west", lab(size: 8.5pt, fill: c.green)[$Omega$])
  line((0, 0), (0, -3.3), stroke: dash)
  line(P, (P.at(0), P.at(1) - 1.35), stroke: dash)
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.4pt))
  line(P, Q, stroke: (paint: c.ink, thickness: 1.4pt))
  arc((0, 0), start: -90deg, stop: -90deg + a, radius: 0.85, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  arc(P, start: -90deg, stop: -90deg + b, radius: 0.6, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.25, -1.05), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta_1$])
  content((P.at(0) + 0.31, P.at(1) - 0.82), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta_2$])
  circle((0, 0), radius: 0.06, fill: white, stroke: 0.8pt + c.ink)
  circle(P, radius: 0.14, fill: c.blue, stroke: none)
  circle(Q, radius: 0.14, fill: c.blue, stroke: none)
  content((P.at(0) + 0.22, P.at(1) + 0.05), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m$])
  content((Q.at(0) + 0.05, Q.at(1) + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$m$])
  content((P.at(0) / 2 + 0.08, P.at(1) / 2 + 0.05), anchor: "south-west", lab(size: 8.5pt)[$ell$])
  content(((P.at(0) + Q.at(0)) / 2 + 0.1, (P.at(1) + Q.at(1)) / 2 + 0.02), anchor: "south-west", lab(size: 8.5pt)[$ell$])
  content((-0.1, -2.6), anchor: "east", lab(size: 8pt, fill: c.sub)[回転の軸])
})

#problem([1], level: "sogo", title: [回る軸につるした2重振り子], fuda: "12", secs: "12-1, 12-5, 12-6, 12-7, 12-8, 12-9, 12-10, 9-7", time: [110分], types: ([長い計算], [説明]))[
  モーターで回る鉛直な軸の下の端に、2重振り子をつなぎます。棒は2本とも長さ $ell$ で軽く、おもりは2つとも質量 $m$ です。つなぎ目はなめらかなちょうつがいで、2本の棒は、軸といっしょに回る1つの鉛直な平面の中だけで動けます。棒が鉛直下向きとなす角を、上から $theta_1$、$theta_2$ とします（図1）。重力の加速度の大きさを $g$ とし、$omega_0 = sqrt(g \/ ell)$、$kappa = Omega^2 \/ omega_0^2$ と書きます。空気の抵抗は無視します。

  #zu([1], fig1, [回る軸につるした2重振り子。灰色の平面ごと、角速度 $Omega$ で回る。])

  (1)〜(6) では、モーターが軸の角速度を一定の値 $Omega$ に保ちます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つのおもりの速度を、回る平面の中の成分と、平面に垂直な成分に分けて考え、ラグランジアンが次の式になることを示しなさい。
      $ L &= m ell^2 (dot(theta)_1^2 + 1 / 2 dot(theta)_2^2 + dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2)) \
        &quad "" + 1 / 2 m ell^2 Omega^2 (sin^2 theta_1 + (sin theta_1 + sin theta_2)^2) + m g ell (2 cos theta_1 + cos theta_2) $],
    [(2)　振れが小さいとき、$L$ を、角と角速度の2次まで残しなさい。$Omega^2$ のかかった項が、運動エネルギーの項の $dot(theta)_1$、$dot(theta)_2$ を $theta_1$、$theta_2$ におきかえて $Omega^2$ をかけたものになることを示し、そうなる理由を説明しなさい。],
    [(3)　小さな振れの基準振動を求めなさい。軸を回しても、基準振動の形は回さないときと同じで、角振動数の2乗が $Omega^2$ だけ小さくなることを示しなさい。],
    [(4)　2本の棒がまっすぐ下がった位置は、軸を速く回すと不安定になります。その境の角速度 $Omega_"c"$ を求めなさい。$ell = 0.50$~m、$g = 9.8 space "m/s"^2$ では、1分に約何回転ですか。境を少しこえると、棒はどんな形に開き始めますか。\
      （$sqrt(19.6) approx 4.43$、$sqrt(2 - sqrt(2)) approx 0.765$ を使ってかまいません。）],
    [(5)　棒が平面の中で傾いたまま止まっている、つり合いを考えます。次の2つの式が成り立つことを示しなさい。
      $ 2 tan theta_1 = kappa (2 sin theta_1 + sin theta_2), quad tan theta_2 = kappa (sin theta_1 + sin theta_2) $
      また、2本の棒が同じ側へ開くとき（$0 < theta_1 < 90 degree$、$0 < theta_2 < 90 degree$）、$theta_2 > theta_1$ であることを示し、境のすぐ上での $theta_2 \/ theta_1$ の値を (4) の形と比べなさい。],
    [(6)　棒の長さを、いったん変数 $r_1$、$r_2$ とみなし、拘束 $r_1 - ell = 0$、$r_2 - ell = 0$ に乗数を1つずつかけて、ラグランジアンに足します。(5) のつり合いで、上の棒の張力が $2 m g \/ cos theta_1$、下の棒の張力が $m g \/ cos theta_2$ であることを示しなさい。],
    [(7)　軸の回った角 $phi$ も座標に加えます。軸のまわりに回る部分のうち、おもりを除いたものの慣性モーメントを $I$ とします。$phi$ に対応する一般化運動量 $p_phi$ を書きなさい。角速度を一定の $Omega$ に保つために、モーターが加えるトルクが $2 m Omega (x_1 dot(x)_1 + x_2 dot(x)_2)$ であることを示し、コリオリ力を使って意味を説明しなさい。$x_1$、$x_2$ は、2つのおもりの、軸からの距離です。また、モーターを切り離して自由に回すと、棒が開くにつれて、軸の回る速さはどうなりますか。],
  )
]
