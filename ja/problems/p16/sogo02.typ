#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節の例題と確認問題7.3 は、一様に湧き出す球の中と外の場を組み立てる。到達テスト6 は円柱の中と外の φ の向きの場。ここは、湧き出しでなく渦が詰まった球で、ベクトルポテンシャルから球の中の流れを作り、外の渦なしの流れとつないで、遠くの水が止まって見える立場まで通す。

// 図1：球の形の渦と座標（z 軸を含む断面）。渦とともに動く立場では、遠くの水は下向きに速さ U で流れる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1.35), (0, 1.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, 1.5), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line((0, -R), (0, R), stroke: st)
  // 点と座標
  let th = 52deg
  let r = 0.85
  let p = (r * calc.sin(th), r * calc.cos(th))
  line((0, 0), p, stroke: (paint: c.ink, thickness: 0.7pt))
  line((0, p.at(1)), p, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle(p, radius: 0.05, fill: c.ink, stroke: none)
  content((0.36, 0.17), anchor: "west", lab[$r$])
  content((0.36, p.at(1) + 0.04), anchor: "south", lab[$s$])
  curve(u => (0.27 * calc.sin(u), 0.27 * calc.cos(u)), 0deg, th, n: 10, stroke: st)
  content((-0.06, 0.28), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$theta$])
  // 半径 a
  line((0, 0), (R * calc.cos(215deg), R * calc.sin(215deg)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.38, -0.42), anchor: "north-west", lab(fill: c.sub)[$a$])
  // 遠くの流れ
  for x in (-2.7, -2.1, 2.1, 2.7) {
    arr((x, 0.9), (x, -0.1), color: c.orange, w: 1pt)
  }
  content((2.85, 0.4), anchor: "west", lab(size: 8.5pt, fill: c.orange)[遠くの水（速さ $U$）])
})

#problem([2], level: "sogo", title: [球の形をした渦], fuda: "16", secs: "16-1, 16-2, 16-3, 16-4, 16-5, 16-6, 16-7", time: [120分], types: ([長い計算], [作図]))[
  水の中を、半径 $a$ の球の形をした渦が、形を変えずに一定の速さで進んでいます。渦とともに動く立場で見ると、流れは時刻によらず、遠くの水は $-z$ の向きに一定の速さ $U$ で流れてきます（図1）。円筒座標 $(s, phi, z)$ と球座標 $(r, theta, phi)$ の原点を、球の中心にとります。球の中（$r <= a$）の水の速度 $bold(v)$ は、次のベクトルポテンシャルで書けるとします（$k$ は正の定数）。
  $ bold(v) = op("rot") bold(A), quad bold(A) = k s (a^2 - s^2 - z^2) hat(bold(phi)) $

  #zu([1], fig1, [$z$ 軸を含む平面で切った、球の形の渦。$s = r sin theta$、$z = r cos theta$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球の中で $bold(v) = 2 k s z thin hat(bold(s)) + 2 k (a^2 - z^2 - 2 s^2) bold(e)_z$ となることを示しなさい。また、計算しなくても発散が0だと言える理由を答え、水が球面を通り抜けないことを示しなさい。],
    [(2)　球の中で $op("rot") bold(v) = 10 k s thin hat(bold(phi))$ となることを示しなさい。また、小さな羽根車（長さの等しい2本の腕を直角に組んだ十字で、2本の腕が流れに回される角速度の平均で回る）がいちばん速く回るのは、球の中のどこに、軸をどの向きにして置いたときですか。角速度も求めなさい。],
    [(3)　球面の上の速度が $2 k a^2 sin theta thin hat(bold(theta))$ であることを示しなさい。また、$z$ 軸の上を $z = -a$ から $z = a$ へ進み、球面の経線（$phi$ が一定の半円）にそって戻る道の循環が $20 k a^3 \/ 3$ となることを、線積分と、半円板の上の回転の面積分の2通りで示しなさい。],
    [(4)　球の中（球面を含む）で $bold(v) = bold(0)$ となる点をすべて求めなさい。また、流線の上で $s^2 (a^2 - r^2)$ が一定であることを示し、$z$ 軸を含む断面に球の中の流線を描きなさい。],
    [(5)　球の外の流れは、渦なしで湧き出しなしです。$bold(v) = -nabla Phi$、$Phi = f(r) cos theta$ の形で探し、水が球面を通り抜けないことと、遠くでの速度が $-U bold(e)_z$ になることから、$Phi = U (r + a^3 \/ (2 r^2)) cos theta$ であることを示しなさい。$phi$ によらない $Phi$ のラプラシアンは、球座標で次の式になります（使ってかまいません）。
      $ nabla^2 Phi = 1 / r^2 (partial) / (partial r) (r^2 (partial Phi) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial Phi) / (partial theta)) $],
    [(6)　球面の内と外で速度がつながるように、$k$ を $U$ と $a$ で表しなさい。],
    [(7)　遠くの水が止まって見える立場に移ります。球の中心にある水は、渦が進む速さ $U$ の何倍の速さで、どちら向きに動いていますか。],
    [(8)　(7) の立場で、$z$ 軸の上を下から上へ限りなく遠くまで進み、遠くを大きく回って戻る道の循環を、線積分で求め、(3) の循環と等しいことを確かめなさい。また、水全体に広がる流れが、球の中の渦だけから組み立てられる理由を、ヘルムホルツの定理で説明しなさい。],
  )
]
