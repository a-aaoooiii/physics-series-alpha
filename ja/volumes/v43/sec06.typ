#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：弱い磁場の中の 2p の準位（l = 1）。2p_{3/2} は g_J = 4/3 で4本、2p_{1/2} は g_J = 2/3 で2本に、
// m_j ごとに等間隔に分かれる（間隔は g_J μ_B B）。縦の間隔は見やすく誇張している。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.55
  // 左：磁場なし
  line((0, 1.0), (1.4, 1.0), stroke: 1.4pt + c.orange)
  line((0, -1.0), (1.4, -1.0), stroke: 1.4pt + c.blue)
  content((-0.1, 1.0), anchor: "east", lab(size: 8pt, fill: c.orange)[$2 upright(p)_(3 slash 2)$])
  content((-0.1, -1.0), anchor: "east", lab(size: 8pt, fill: c.blue)[$2 upright(p)_(1 slash 2)$])
  // 右：磁場あり
  for (k, mj) in ((0, 1.5), (1, 0.5), (2, -0.5), (3, -1.5)) {
    let y = 1.0 + (4 / 3) * mj * d
    line((1.4, 1.0), (2.4, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    line((2.4, y), (3.6, y), stroke: 1.2pt + c.orange)
  }
  for (mj, t) in ((1.5, [$3 slash 2$]), (0.5, [$1 slash 2$]), (-0.5, [$-1 slash 2$]), (-1.5, [$-3 slash 2$])) {
    content((3.7, 1.0 + (4 / 3) * mj * d), anchor: "west", lab(size: 8pt, fill: c.orange)[$m_j = #t$])
  }
  for mj in (0.5, -0.5) {
    let y = -1.0 + (2 / 3) * mj * d
    line((1.4, -1.0), (2.4, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    line((2.4, y), (3.6, y), stroke: 1.2pt + c.blue)
  }
  content((3.7, -1.0 + (2 / 3) * 0.5 * d), anchor: "west", lab(size: 8pt, fill: c.blue)[$m_j = 1 slash 2$])
  content((3.7, -1.0 - (2 / 3) * 0.5 * d), anchor: "west", lab(size: 8pt, fill: c.blue)[$m_j = -1 slash 2$])
  content((5.3, 1.0), anchor: "west", lab(size: 8pt)[間隔$4 mu_"B" B slash 3$])
  content((5.3, -1.0), anchor: "west", lab(size: 8pt)[間隔$2 mu_"B" B slash 3$])
  content((0.7, -1.75), anchor: "north", lab(size: 8pt, fill: c.sub)[$B = 0$])
  content((3.0, -1.75), anchor: "north", lab(size: 8pt, fill: c.sub)[弱い磁場])
})

// 図6.2：2p の6つの状態のエネルギーを、磁場の強さ x = μ_B B/ζ（ζ = ⟨ξ⟩ℏ²）の関数として厳密に求めたもの（ζ を単位）。
// x が小さいと m_j ごとの g_J の傾き（弱い磁場）、x が大きいと傾き m_l + 2m_s（強い磁場）になる。
// m_j = ±3/2 は 1/2 ± 2x の直線。m_j = ±1/2 は2行2列の行列の固有値。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -7.0 * sy
  line((0, yb), (0, 7.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, yb), (3.25 * sx, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (3.0 * sx, 0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((3.25 * sx + 0.08, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu_"B" B slash zeta$])
  content((0, 7.25 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E slash zeta$])
  for v in (1, 2, 3) {
    line((v * sx, yb - 0.06), (v * sx, yb + 0.06), stroke: st)
    content((v * sx, yb - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  for v in (-6, -4, -2, 2, 4, 6) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  let up(xv) = ((xv - 0.5) + calc.sqrt(calc.pow(xv + 0.5, 2) + 2)) / 2
  let um(xv) = ((xv - 0.5) - calc.sqrt(calc.pow(xv + 0.5, 2) + 2)) / 2
  let dp(xv) = ((-xv - 0.5) + calc.sqrt(calc.pow(-xv + 0.5, 2) + 2)) / 2
  let dm(xv) = ((-xv - 0.5) - calc.sqrt(calc.pow(-xv + 0.5, 2) + 2)) / 2
  curve(xv => (xv * sx, (0.5 + 2 * xv) * sy), 0, 3, n: 10, stroke: 1.1pt + c.orange)
  curve(xv => (xv * sx, (0.5 - 2 * xv) * sy), 0, 3, n: 10, stroke: 1.1pt + c.orange)
  curve(xv => (xv * sx, up(xv) * sy), 0, 3, n: 80, stroke: 1.1pt + c.orange)
  curve(xv => (xv * sx, dp(xv) * sy), 0, 3, n: 80, stroke: 1.1pt + c.orange)
  curve(xv => (xv * sx, um(xv) * sy), 0, 3, n: 80, stroke: 1.1pt + c.blue)
  curve(xv => (xv * sx, dm(xv) * sy), 0, 3, n: 80, stroke: 1.1pt + c.blue)
  content((3 * sx + 0.08, (0.5 + 6) * sy), anchor: "west", lab(size: 8pt)[$m_l + 2 m_s = 2$])
  content((3 * sx + 0.08, up(3) * sy), anchor: "west", lab(size: 8pt)[$1$])
  content((3 * sx + 0.08, (dp(3) + 0.15) * sy), anchor: "west", lab(size: 8pt)[$0$])
  content((3 * sx + 0.08, (um(3) - 0.35) * sy), anchor: "west", lab(size: 8pt)[$0$])
  content((3 * sx + 0.08, dm(3) * sy), anchor: "west", lab(size: 8pt)[$-1$])
  content((3 * sx + 0.08, (0.5 - 6) * sy), anchor: "west", lab(size: 8pt)[$-2$])
  content((0.15, 2.4 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$j = 3 slash 2$])
  content((0.15, -2.1 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$j = 1 slash 2$])
})

#opener(no: 6, title: [ゼーマン効果], subtitle: [磁場の中で準位が分かれ、その間隔は$j$ごとに違う])

#goals(time: [80〜100分],
  [磁場の中の原子に加わる摂動$(mu_"B" B slash ℏ)(hat(L)_z + 2 hat(S)_z)$を書ける],
  [弱い磁場で準位が$m_j$ごとに等間隔に分かれること（#strong[ゼーマン効果]）を導き、間隔を#strong[ランデのg因子]で表せる],
  [強い磁場での分かれ方を求め、磁場の強さで2~つの極限が入れかわることを説明できる],
)

#prereq[#box[第3・5節]（縮退のある摂動論、スピン軌道相互作用）、#box[第42巻]#box[第1・6節]（ボーア磁子とg因子、クレブシュ-ゴルダン係数）、#box[第41巻]#box[第3節]（昇降演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

1896年、ゼーマンは、炎を強い磁石の間に置くと、ナトリウムのスペクトル線が広がる（実は細かく分かれる）ことを見つけました。

分かれ方は原子の準位の角運動量で決まるので、スペクトル線から準位の性質を読みとる手がかりになります。

また、天体の光のスペクトル線の分かれ方から、太陽の黒点などの磁場の強さもわかります。この節では、前の節のスピン軌道相互作用に磁場を加え、磁場が弱いときと強いときの分かれ方を求めます。

#recall(src: [#box[第3・5節]、#box[第42巻]#box[第1・6節]、#box[第41巻]#box[第3節]])[
  - ボーア磁子とg因子（#box[第42巻]#box[第1節]）：磁場の中のエネルギーは$-bold(mu) dot bold(B)$で、電子の磁気モーメントは
    $ bold(mu) = -mu_"B" / ℏ (bold(L) + 2 bold(S)) quad (mu_"B" approx 5.79 times 10^(-5) "eV/T") $
    です（軌道のg因子は1、スピンのg因子は2）。
  - スピン軌道相互作用（#box[第5節]）：$hat(H)_"SO" = xi(r) hat(bold(L)) dot hat(bold(S))$で、$n$、$l$の準位は$j = l plus.minus 1 slash 2$に分かれ、固有状態は$j$、$m_j$を決めた状態です。
  - 縮退のある摂動論（#box[第3節]）：摂動と交換する演算子の固有値が違う状態どうしの$W$は0です。
  - 昇降演算子（#box[第41巻]#box[第3節]）：$hat(L)_plus.minus |l, m chevron.r = ℏ sqrt((l minus.plus m)(l plus.minus m + 1)) |l, m plus.minus 1 chevron.r$です。
]

#part[磁場の摂動]

#step(1, [摂動を書く])[
  $z$の向きの一様な磁場$B$の中では、電子の磁気モーメントのエネルギー
  $ hat(H)_"Z" = -hat(bold(mu)) dot bold(B) = (mu_"B" B) / ℏ (hat(L)_z + 2 hat(S)_z) $
  が加わります。磁場の2乗に比例する小さな項は考えません。$hat(L)_z + 2 hat(S)_z$は$hat(J)_z + hat(S)_z$と書けます。スピンのg因子が2なので、$hat(J)_z$だけには比例しません。
]

#definition(title: [定義　ゼーマン効果])[
  一様な磁場によって、原子のエネルギー準位が分かれ、スペクトル線が分かれる現象を、#strong[ゼーマン効果]（Zeeman effect）と呼びます。
]

#step(2, [弱い磁場：どこから出発するか])[
  磁場が弱く、$hat(H)_"Z"$がスピン軌道相互作用の分かれ幅よりずっと小さいとします。出発点は、$j$と$m_j$を決めたスピン軌道相互作用の固有状態です。

  同じ$j$の$2 j + 1$~個の状態は縮退していますが、$hat(H)_"Z"$は$hat(J)_z$と交換するので、$m_j$の違う状態どうしの$W$は0です。1~次の補正は対角成分だけで
  $ E^((1)) = mu_"B" B (m_j + (chevron.l S_z chevron.r) / ℏ) $
  です。あとは、$j$、$m_j$を決めた状態でのスピンの$z$成分の平均$chevron.l S_z chevron.r$を求めます。
]

#step(3, [$m_j$を決めた2~つの状態の中で解く])[
  $m_j$を決めると、$m_l + m_s = m_j$の状態は、軌道とスピンの積の状態（#box[第42巻]#box[第6節]の書き方）で$|m chevron.r lr(|arrow.t chevron.r)$と$|m + 1 chevron.r lr(|arrow.b chevron.r)$（$m = m_j - 1 slash 2$）の2~つです（$m_j = plus.minus (l + 1 slash 2)$では片方だけで、下の結果はそのまま成り立ちます）。

  $hat(bold(L)) dot hat(bold(S)) = hat(L)_z hat(S)_z + (hat(L)_+ hat(S)_- + hat(L)_- hat(S)_+) slash 2$を、この2~つの中で$ℏ^2 slash 2$を単位にした行列に書くと
  $ mat(m, sqrt((l - m)(l + m + 1)); sqrt((l - m)(l + m + 1)), -(m + 1)) $
  です。$j = l + 1 slash 2$に当たる固有値$l$の固有ベクトルを$(a, b)$とすると、1~行目から
  $ (m - l) a + sqrt((l - m)(l + m + 1)) b = 0, quad a^2 : b^2 = (l + m + 1) : (l - m) $
  です。$m = m_j - 1 slash 2$を入れて規格化すると、$arrow.t$の確率が$(l + m_j + 1 slash 2) slash (2 l + 1)$、$arrow.b$の確率が$(l - m_j + 1 slash 2) slash (2 l + 1)$で
  $ chevron.l S_z chevron.r = ℏ / 2 ((l + m_j + 1 slash 2) - (l - m_j + 1 slash 2)) / (2 l + 1) = (ℏ m_j) / (2 l + 1) $
  です。$j = l - 1 slash 2$では、確率が入れかわって$chevron.l S_z chevron.r = -ℏ m_j slash (2 l + 1)$です。
]

#definition(title: [定義　ランデのg因子])[
  弱い磁場の中で、$j$の準位が$E^((1)) = g_J mu_"B" B m_j$と分かれるときの係数
  $ g_J = 1 + (j (j + 1) + s (s + 1) - l (l + 1)) / (2 j (j + 1)) $
  を、#strong[ランデのg因子]（Landé g-factor）と呼びます。
]

#readeq[
  - #strong[確かめ]：$s = 1 slash 2$、$j = l + 1 slash 2$では、分子が$l + 3 slash 2$、分母が$(2 l + 1)(l + 3 slash 2)$なので$g_J = 1 + 1 slash (2 l + 1)$で、ステップ3の結果と一致します。$j = l - 1 slash 2$では$g_J = 1 - 1 slash (2 l + 1)$です。
  - #strong[等間隔]：同じ$j$の準位は、$m_j$ごとに間隔$g_J mu_"B" B$で等しく分かれます（図6.1）。2pでは、$2 upright(p)_(3 slash 2)$が$g_J = 4 slash 3$、$2 upright(p)_(1 slash 2)$が$g_J = 2 slash 3$、$l = 0$のs準位は$g_J = 2$です。
  - #strong[両端の値]：純粋な軌道（$s = 0$）なら$g_J = 1$、純粋なスピン（$l = 0$）なら$g_J = 2$で、ほかは$2 upright(p)_(1 slash 2)$の$2 slash 3$のように、間に入るとは限りません。
]

#zu("6.1", fig61, [弱い磁場の中の2pの準位。$2 upright(p)_(3 slash 2)$は間隔$4 mu_"B" B slash 3$で4~本、$2 upright(p)_(1 slash 2)$は間隔$2 mu_"B" B slash 3$で2~本に分かれる（間隔は誇張して描いた）。])

#part[強い磁場]

#step(4, [強い磁場：出発点を取りかえる])[
  磁場が強く、$hat(H)_"Z"$がスピン軌道相互作用よりずっと大きいときは、$hat(H)_"Z"$のほうを先に対角化します。$hat(L)_z + 2 hat(S)_z$の固有状態は$m_l$、$m_s$を決めた状態なので
  $ E approx mu_"B" B (m_l + 2 m_s) + zeta m_l m_s, quad zeta = chevron.l xi chevron.r_(n l) ℏ^2 $
  です。2~つめの項は、スピン軌道相互作用の1~次の補正で、$hat(bold(L)) dot hat(bold(S))$のうち$hat(L)_z hat(S)_z$の部分だけが平均に残ります。

  $m_l + 2 m_s$が同じ2~つの状態は、$m_s$が違うので$m_j = m_l + m_s$も違い、#box[第3節]の定理から、その間の$W$は0です。

  $l = 1$では$m_l + 2 m_s = 2, 1, 0, 0, -1, -2$で、磁場による分かれ方は、ふつうの軌道の磁気モーメントだけのときと同じ等間隔の形に戻ります。
]

#example("read-5",split:false,title: [1~Tは強いか弱いか])[
  $B = 1$~Tでは$mu_"B" B approx 5.8 times 10^(-5)$~eVです。ナトリウムの3pでは、スピン軌道相互作用による分かれ幅は$2.1 times 10^(-3)$~eV（#box[第5節]の確認問題5.3）で、$mu_"B" B$はその約36~分の1なので、弱い磁場です。

  $3 upright(p)_(3 slash 2)$は間隔$(4 slash 3) mu_"B" B approx 7.7 times 10^(-5)$~eVの4~本に分かれます。一方、水素の2pの分かれ幅は$4.5 times 10^(-5)$~eV（#box[第5節]の#study-ref("read-4")[解説例「水素原子の2pの分かれ幅」]）で、$mu_"B" B$と同じ程度です。

  どちらの極限でもないので、ステップ2・4の近似は使えず、2~行2~列の行列を厳密に対角化します（図6.2、確認問題6.3）。
]

#zu("6.2", fig62, [2pの6~つの状態のエネルギーを、磁場$mu_"B" B slash zeta$の関数として厳密に求めたもの（$zeta = chevron.l xi chevron.r_(n l) ℏ^2$）。弱い磁場では$g_J m_j$の傾きで、強い磁場では傾き$m_l + 2 m_s$（右の数字）に近づく。])

#stuck[
  #qa(
    [弱い磁場と強い磁場で、出発点の状態が違うのはなぜですか。],
    [縮退のある摂動論では、大きいほうの項の固有状態から出発するからです。磁場が弱いと、先にスピン軌道相互作用が$bold(L)$と$bold(S)$を結びつけて$j$を決め、その上で磁場が$m_j$ごとに分けます。磁場が強いと、$bold(L)$と$bold(S)$の磁場の向きの成分$m_l$、$m_s$がそれぞれ別々に決まり、スピン軌道相互作用はその上の小さな補正になります。図6.2の曲線は、2~つの極限をなめらかにつないでいます。],
  )
]

#misread[
  「磁場の中の準位の間隔は、いつも$mu_"B" B$の整数倍である」は誤りです。弱い磁場の間隔は$g_J mu_"B" B$で、$g_J$は$4 slash 3$や$2 slash 3$のような値です。

  スピンのg因子が軌道の2~倍なので、全体の角運動量$bold(J)$と磁気モーメントの向きがそろわないからです。
]

#summary[磁場の摂動は$(mu_"B" B slash ℏ)(hat(L)_z + 2 hat(S)_z)$で、弱い磁場では$g_J mu_"B" B m_j$と分かれます。\ 強い磁場では$m_l + 2 m_s$で分かれ、間は2~行2~列の行列の対角化でつながります。]

#exercise("E6-0", [磁場で重なる準位],kind:[例題])[
$l=2$、$s=1 slash 2$の電子に強い磁場をかけます。磁場によるエネルギーは$mu_"B" B(m_l+2m_s)$です。$0<zeta<<mu_"B" B$とし、スピン軌道相互作用$zeta hat(bold(L)) dot hat(bold(S)) slash ℏ^2$を1~次まで考えます。

磁場によるエネルギーが0の2つの状態を挙げ、相互作用で分かれるか判定してください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  ランデのg因子を使います（$mu_"B" = 5.79 times 10^(-5)$~eV/T）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$2 upright(s)_(1 slash 2)$、$3 upright(d)_(5 slash 2)$、$3 upright(d)_(3 slash 2)$の$g_J$を求めなさい。],
    [(2)　$s = 1 slash 2$、$j = l - 1 slash 2$で、定義の式が$1 - 1 slash (2 l + 1)$になることを確かめなさい。],
    [(3)　$B = 0.10$~Tのとき、$2 upright(p)_(3 slash 2)$の4~本の準位の、磁場がないときからのずれをeVで求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  強い磁場の中の2pを調べます。$l=1$、$s=1 slash 2$、$mu_"B"=5.79 times 10^(-5)$~eV/Tとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$m_l$、$m_s$の6~つの組と、$m_l + 2 m_s$の値を並べ、縮退した組を答えなさい。],
    [(2)　スピン軌道相互作用の補正$zeta m_l m_s$を加えると、(1)の縮退は解けますか。],
    [(3)　水素の2pで、$mu_"B" B$がスピン軌道相互作用の分かれ幅$4.5 times 10^(-5)$~eVに等しくなる磁場の強さを求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  $l = 1$、$m_j = 1 slash 2$の2~つの状態$|0 chevron.r lr(|arrow.t chevron.r)$、$|1 chevron.r lr(|arrow.b chevron.r)$で、$hat(H) = (zeta slash ℏ^2) hat(bold(L)) dot hat(bold(S)) + hat(H)_"Z"$を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(bold(L)) dot hat(bold(S))$の行列が、$ℏ^2$を単位に1~行目$(0, 1 slash sqrt(2))$、2~行目$(1 slash sqrt(2), -1 slash 2)$であることを示し、固有値が$1 slash 2$と$-1$であることを確かめなさい。],
    [(2)　$x = mu_"B" B slash zeta$として、$hat(H)$の2~つの固有値を$zeta$を単位に求めなさい。],
    [(3)　(2)の固有値の$x = 0$での傾きが$g_J m_j$（$2 slash 3$と$1 slash 3$）になることと、$x$が大きいとき$x$と$-1 slash 2$に近づくことを確かめなさい。],
  )
]

#deepdive[
  ステップ3は$s = 1 slash 2$の計算でしたが、ランデのg因子の式は、多電子原子の$L$、$S$、$J$でもそのまま成り立ちます。

  同じ$J$の状態の中では、どんなベクトル演算子の平均も$bold(J)$の平均に比例するからです（射影定理。#box[第46巻]#box[第7節]「対称性と選択則」）。

  強い磁場での分かれ方は、パッシェン-バック効果と呼ばれます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([磁場の中の原子に加わる摂動を書ける], [ステップ1、定義（ゼーマン効果）、よくある誤解、確認問題6.3(2)]),
  ([弱い磁場で準位が$m_j$ごとに等間隔に分かれることを導き、間隔をランデのg因子で表せる], [ステップ2・3、定義（ランデのg因子）、式を読む、図6.1、確認問題6.1・6.3]),
  ([強い磁場での分かれ方を求め、磁場の強さで2~つの極限が入れかわることを説明できる], [ステップ4、#study-ref("read-5")[解説例「1~Tは強いか弱いか」]、図6.2、手が止まりやすいところ、確認問題6.2・6.3]),
)

#nextsec([第7節　変分法])[
  摂動論が使えない、解ける問題から遠い場合にも使える近似として、試しの波動関数でエネルギーの平均を計算し、いちばん小さくなるように選ぶ変分法を学びます。

  得られる値は、いつも本当の基底状態のエネルギー以上です。
]
]
