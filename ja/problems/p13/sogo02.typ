#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節は、重力のトルクで首を振るこま。第3節 ステップ6・確認問題3.2(3) は、回る輪と棒のビーズの E − Ωℓ_z = h。ここは、重力のトルクのない車輪が、軸を水平に保つ枠と地球の自転だけで北を向く装置を、角速度 → ラグランジアン → 保存量 → 有効ポテンシャル → 揺れの周期 → 枠のトルク → 船の上での誤差と通す。

// 図1：左 上から見た図（北が上、西が左）。右 東から西を見た図（北が右、鉛直上向きが上）で、地球の自転の角速度
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.6pt)
  // 左
  let al = 32deg
  arr((0, -1.15), (0, 1.7), color: c.sub, w: 0.7pt)
  arr((1.35, 0), (-1.85, 0), color: c.sub, w: 0.7pt)
  content((0, 1.73), anchor: "south", lab(size: 8.5pt, fill: c.sub)[北（$x$）])
  content((-1.9, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[西（$y$）])
  let u = (-calc.sin(al), calc.cos(al))
  let v = (-calc.cos(al), -calc.sin(al))
  let at(a, b) = (a * u.at(0) + b * v.at(0), a * u.at(1) + b * v.at(1))
  line(at(-0.8, -0.95), at(0.8, -0.95), at(0.8, 0.95), at(-0.8, 0.95), close: true, stroke: (paint: c.ink, thickness: 0.9pt))
  line(at(-0.12, -0.75), at(0.12, -0.75), at(0.12, 0.75), at(-0.12, 0.75), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line(at(-0.8, 0), at(0.8, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  arr(at(0.8, 0), at(1.75, 0), color: c.blue, w: 1.4pt)
  content(at(1.8, 0.05), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(e)_3$])
  arc((0, 0), start: 90deg, stop: 90deg + al, radius: 1.3, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((-0.42, 1.36), anchor: "south", lab(size: 8.5pt, fill: c.red)[$alpha$])
  content((1.0, 0.95), anchor: "west", lab(size: 8pt)[枠])
  line((0.98, 0.93), (at(0.55, -0.95).at(0), at(0.55, -0.95).at(1)), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0, -1.4), lab(size: 8pt)[上から見た図])
  // 右
  let ox = 4.6
  let la = 48deg
  line((ox - 0.6, -0.6), (ox + 2.6, -0.6), stroke: (paint: c.ink, thickness: 0.9pt))
  arr((ox, -0.6), (ox + 2.5, -0.6), color: c.sub, w: 0.7pt)
  arr((ox, -0.6), (ox, 1.55), color: c.sub, w: 0.7pt)
  content((ox + 2.62, -0.6), anchor: "west", lab(size: 8.5pt, fill: c.sub)[北（$x$）])
  content((ox, 1.6), anchor: "south", lab(size: 8.5pt, fill: c.sub)[鉛直上向き（$z$）])
  arr((ox, -0.6), (ox + 2.2 * calc.cos(la), -0.6 + 2.2 * calc.sin(la)), color: c.green, w: 1.5pt)
  content((ox + 2.2 * calc.cos(la) + 0.08, -0.6 + 2.2 * calc.sin(la)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(Omega)$])
  arc((ox, -0.6), start: 0deg, stop: la, radius: 0.75, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt))
  content((ox + 0.82, -0.27), anchor: "west", lab(size: 8.5pt, fill: c.red)[$lambda$])
  content((ox + 1.1, -1.4), lab(size: 8pt)[東の側から見た図])
})

#problem([2], level: "sogo", title: [北を指すこま（ジャイロコンパス）を設計する], fuda: "13", secs: "13-1, 13-2, 13-3, 13-4, 13-6, 13-7, 13-8, 13-9", time: [120分], types: ([作図], [説明]))[
  速く回る車輪で、磁石を使わずに真北を知る装置を考えます。軸のまわりに対称な車輪を、重心で支えて枠に取りつけます（図1）。枠は軽くてなめらかで、車輪の軸をいつも水平に保ちますが、軸が水平な面の中でどちらを向くかは自由です。

  装置を、北緯 $lambda$（$0 < lambda < 90 degree$）の地面に置き、北、西、鉛直上向きを $x$、$y$、$z$ 軸とします。この3本の軸は、慣性系から見ると、地球の自転の角速度ベクトル $bold(Omega) = Omega (cos lambda, 0, sin lambda)$ で回っています。車輪の軸の向きの単位ベクトル $bold(e)_3$ は、北から西へ角 $alpha$ の向きです。枠に対する車輪の回転の角を $psi$ とします（$bold(e)_3$ の向きに進む右ねじの回る向きが正）。車輪の重心のまわりの主慣性モーメントは $I_1 = I_2$ と $I_3$（軸のまわり）です。

  #zu([1], fig1, [左：装置を上から見た図。右：地面の軸と、地球の自転の角速度 $bold(Omega)$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　慣性系から見た車輪の角速度の成分が、$bold(e)_3$ の向きで $omega_3 = dot(psi) + Omega cos lambda cos alpha$、水平で $bold(e)_3$ に垂直な向き $bold(e)_"横" = (-sin alpha, cos alpha, 0)$ で $-Omega cos lambda sin alpha$、鉛直上向きで $dot(alpha) + Omega sin lambda$ であることを示しなさい。],
    [(2)　$alpha$ と $psi$ を一般化座標として、ラグランジアンを書きなさい。重心の運動と重力が、定数しか生まない理由も答えなさい。],
    [(3)　循環座標を1つ見つけ、それがどんな対称性から来るのかを説明しなさい。対応する一定の量を $p$ とします。$p$ を書きなさい。],
    [(4)　エネルギー関数 $h$ が一定である理由を答えなさい。また、車輪の重心のまわりの角運動量を $bold(L)$、運動エネルギーを $T$ とすると、$h = T - bold(Omega) dot bold(L)$（定数を除く）であることを示しなさい。$T$ が変わるとき、仕事をしているのは何ですか。],
    [(5)　$h = (1 \/ 2) I_1 dot(alpha)^2 + U_"eff" (alpha) + "定数"$ と書けて、
      $ U_"eff" (alpha) = -p Omega cos lambda cos alpha - 1 / 2 I_1 Omega^2 cos^2 lambda sin^2 alpha $
      となることを示しなさい。$p$ が正で、$I_1 Omega$ よりずっと大きいとき、$U_"eff"$ のグラフを描き、軸がどちらを向くと安定かを答えなさい。],
    [(6)　安定な向きのまわりの、小さな揺れの周期を求めなさい。また、$I_3 = 2 I_1$、$lambda = 60 degree$、$omega_3 = 2.0 times 10^3$~rad/s として、周期が何秒かを答えなさい。地球の自転の $Omega$ は $7.3 times 10^(-5)$~rad/s です（$sqrt(0.146) approx 0.382$ を使ってかまいません）。],
    [(7)　揺れがおさまり、軸が安定な向きで止まって見えるとき、枠が車輪に加えているトルクの向きと大きさを求めなさい。$I_3 = 2.0 times 10^(-3) "kg" dot "m"^2$ とし、ほかは (6) の値を使います。また、枠がトルクを加えずに軸を自由にすると、地面から見て、軸ははじめどちらへ動きだしますか。],
    [(8)　この装置をのせた船が、(6) の緯度の海を、北へ $v = 10$~m/s で進んでいます。軸が落ち着く向きは、真北からどちらへ何度ずれますか。地球の半径を $6.4 times 10^6$~m とし、船が進むあいだの緯度の変化は無視します。また、北極でこの装置が使えない理由を答えなさい。],
  )
]
