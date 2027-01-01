#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節 ステップ5・6 と確認問題2.3 は中心力の H と、逆2乗の引力の円軌道。到達テスト2 は球面振り子の円軌道とずれの振動。到達テスト7 は力を受けない物体の S。ここは、一定の大きさの引力という1つの装置で、H・括弧・相空間・主関数を通し、縮尺を変える正準変換と断熱不変量から「形を変えずに縮む」ことを出す。

// 図1：なめらかな水平の台と穴。糸の下の端を装置が大きさ F の力で引く
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 台（斜めに見た平行四辺形）
  line((-3.4, -0.75), (2.6, -0.75), (3.9, 0.95), (-2.1, 0.95), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  let H = (0.2, 0.1)
  // 軌道の円（つぶした楕円）
  curve(u => (H.at(0) + 2.0 * calc.cos(u), H.at(1) + 0.62 * calc.sin(u)), 0, 2 * calc.pi, n: 100, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle(H, radius: (0.1, 0.055), fill: c.ink, stroke: none)
  let P = (H.at(0) + 2.0 * calc.cos(-38deg), H.at(1) + 0.62 * calc.sin(-38deg))
  line(H, (H.at(0) + 2.45, H.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line(H, P, stroke: (paint: c.blue, thickness: 1pt))
  circle(P, radius: 0.12, fill: c.blue, stroke: none)
  content((P.at(0) + 0.2, P.at(1) - 0.03), anchor: "west", lab(size: 8pt, fill: c.blue)[物体 $m$])
  content((H.at(0) + 0.78, H.at(1) - 0.24), anchor: "north-east", lab(size: 8.5pt)[$r$])
  content((H.at(0) + 0.98, H.at(1) - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$phi$])
  content((H.at(0) - 0.16, H.at(1) + 0.04), anchor: "south-east", lab(size: 8pt)[穴])
  // 台の下
  line((H.at(0), -0.75), (H.at(0), -1.1), stroke: (paint: c.blue, thickness: 1pt))
  arr((H.at(0), -1.1), (H.at(0), -1.7), color: c.red, w: 1.3pt)
  content((H.at(0) + 0.14, -1.45), anchor: "west", lab(size: 8.5pt, fill: c.red)[$F$])
})

#problem([1], level: "sogo", title: [穴から糸を引いて、円運動をしめつける], fuda: "14", secs: "14-1, 14-2, 14-3, 14-4, 14-5, 14-6, 14-7, 14-8, 14-9, 6-8", time: [120分], types: ([長い計算], [作図]))[
  なめらかで水平な台に小さな穴があり、軽い糸が通っています。糸の、台の上の端には質量 $m$ の小さな物体がつき、下の端は、装置が、物体の位置によらない大きさ $F$（$> 0$）の力で引いています（図1）。糸はいつも張っているとし、摩擦と、装置の動く部分の質量は無視します。穴から物体までの距離を $r$、向きの角を $phi$ とします。物体は、穴に向かう大きさ $F$ の力を受けるので、ポテンシャルエネルギーは $U = F r$ です。

  (1)〜(6) では $F$ は一定とします。数値が要るときは、$m = 0.10$~kg、$F = 0.80$~N、$p_phi = 0.10$~J·s とし、$sqrt(3) approx 1.73$、$sqrt(2.6) approx 1.61$ を使いなさい。

  #zu([1], fig1, [台の上を動く物体と、穴を通して引く力 $F$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ラグランジアンを書き、速度についてルジャンドル変換をして、ハミルトニアンが次の式になることを示しなさい。
      $ H = p_r^2 / (2 m) + p_phi^2 / (2 m r^2) + F r $],
    [(2)　${p_phi, H} = 0$ を示し、その理由を、$p_phi$ が生み出す変換を使って説明しなさい。また、装置が $F$ を時刻とともに変えても、$p_phi$ が一定であることを示しなさい。],
    [(3)　$p_phi = ell$（$> 0$）とし、$r$ と $p_r$ の相空間を考えます。つり合いの点が $r_0 = (ell^2 \/ (m F))^(1 \/ 3)$、$p_r = 0$ で、そこでの $H$ の値が $E_0 = (3 \/ 2) F r_0$ であることを示し、数値を求めなさい。また、$E > E_0$ の軌道をいくつか描き、どれも閉じている理由を説明しなさい。],
    [(4)　円軌道からのずれが小さいとき、$r$ は角振動数 $omega_r = sqrt(3 F \/ (m r_0))$ で振動することを示しなさい。また、穴にいちばん近い点から、次のいちばん近い点までに、物体が穴のまわりを回る角は、ずれを小さくしていくと約 $208 degree$ に近づくことを示しなさい。回る角がこの近づく先の値のとき、台の上の軌道は閉じますか。],
    [(5)　主関数を $S = ell phi + R(r) - E t$ とおき、ハミルトン-ヤコビ方程式から $R'(r)$（$> 0$ とします）を求めなさい。$partial S \/ partial ell$ が一定であることから、軌道の式 $upright(d) phi \/ upright(d) r = ell \/ (r^2 R'(r))$ を導き、正準方程式から出した $dot(phi) \/ dot(r)$ と比べなさい。],
    [(6)　$F_0$ を、$F$ とは別の一定の力とします。正の定数 $c$ を使って $r = c Q$、$p_r = P \/ c$ とおく取りかえが、正準変換であることを示しなさい。さらに、$c = (F_0 \/ F)^(1 \/ 3)$ と選ぶと、$H$ が次の式になることを示しなさい。
      $ H = (F / F_0)^(2 \/ 3) (P^2 / (2 m) + ell^2 / (2 m Q^2) + F_0 Q) $],
    [(7)　装置が、$r$ の往復の周期よりずっと長い時間をかけて、力を $F_0 = 0.80$~N から8倍にします。$J_r = integral.cont p_r dif r$ と $ell$ が保たれることと (6) から、どんな軌道も、$r$ が $1 \/ 2$ 倍、$p_r$ が2倍の軌道に移ることを示しなさい。円軌道の場合の、あとの半径、角速度、$H$ の値を求め、$H$ の増えた分を、$partial H \/ partial t$ の時間での積分と比べなさい。],
    [(8)　今度は、円軌道を回っているときに、力を一瞬で $0.80$~N から8倍にしました。このあと $r$ が、約 $0.14$~m と $0.50$~m のあいだを往復することを示しなさい。また、$ell$ は同じで、はじめの $r$ と $p_r$ が、円軌道の点を囲む小さな軌道の1つの中に一様に散らばっているとき、相空間でのその点の集まりの面積と形は、(7) と (8) でどう変わりますか。],
  )
]
