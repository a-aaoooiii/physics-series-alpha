#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ1のかっこの中で「F F̃ はある4元ベクトルの発散の形に書ける」と述べるだけにした事実を、自分で示す。止まった磁石と電荷の図で、その意味を読む。
// 図1：上向きに磁化した球（磁石）と、真上の +q、真下の −q
#let fig-mag = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, -2.05), (0, 2.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.75, fill: c.blue-l, stroke: 0.9pt + c.blue)
  for x in (-0.38, 0, 0.38) { arr((x, -0.35), (x, 0.38), color: c.blue, w: 1.0pt) }
  content((0.88, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[磁石（中の磁場は上向き）])
  circle((0, 1.6), radius: 0.15, fill: c.orange, stroke: none)
  circle((0, -1.6), radius: 0.15, fill: c.sub, stroke: none)
  content((0.28, 1.6), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$+q$])
  content((0.28, -1.6), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$-q$])
})

#problem([3], level: "hyojun", title: [$bold(E) dot bold(B)$ は、なぜ方程式に何も足さないのか], fuda: "31-4, 31-9, 15-4", time: [30分], types: ([説明],))[
  電磁場のラグランジアン密度は、不変量 $F_(mu nu) F^(mu nu)$ を使って、次のように作られています。
  $ cal(L) = -1 / (4 mu_0) F_(mu nu) F^(mu nu) + J^mu A_mu $
  もう1つの不変量 $F_(mu nu) tilde(F)^(mu nu) = -(4 \/ c) bold(E) dot bold(B)$ は入っていません。入れても場の方程式が変わらないことを確かめます。双対テンソルは $tilde(F)^(mu nu) = (1 \/ 2) epsilon^(mu nu rho sigma) F_(rho sigma)$ で、成分は $tilde(F)^(0 1) = B_x$、$tilde(F)^(1 2) = -E_z \/ c$、$tilde(F)^(3 1) = -E_y \/ c$ などです。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$partial_mu tilde(F)^(mu nu) = 0$ を使って、$F_(mu nu) tilde(F)^(mu nu) = partial_mu (2 A_nu tilde(F)^(mu nu))$ を示しなさい。],
    [(2)　(1) を3次元の言葉に直し、次の式を示しなさい。
      $ bold(E) dot bold(B) = -1 / 2 ((partial (bold(A) dot bold(B))) / (partial t) + op("div") (phi bold(B) + bold(E) times bold(A))) $
      また、$phi$ と $bold(A)$ が時間によらないときは、$bold(E) dot bold(B) = -op("div") (phi bold(B))$ となることを示しなさい。],
    [(3)　$theta_0$ を定数として、$cal(L)$ に $theta_0 bold(E) dot bold(B)$ を足します。場の方程式が変わらないことを、作用を使う方法と、場のオイラー-ラグランジュ方程式を計算する方法の、2通りで示しなさい。],
    [(4)　一様に磁化した球形の磁石の真上に $+q$、真下に $-q$ の、小さな帯電した球を固定します（図1）。磁石の中の磁場は上向きに一様で、外の磁場は、球の中心に置いた上向きの磁気双極子の磁場と同じです。磁石は、電荷の作る電場を変えないとします。全空間での $integral bold(E) dot bold(B) dif V$ が0になることを示しなさい。また、磁石の中では $bold(E) dot bold(B)$ の符号はどちらですか。それを打ち消すのは、外のどのあたりですか。],
  )

  #zu([1], fig-mag, [上向きに磁化した球形の磁石と、上下に固定した $plus.minus q$。])
]
