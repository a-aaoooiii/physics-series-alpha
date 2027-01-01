#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：ダーウィン項の意味（模式図。h は、実際には原子の大きさの 1/137 ほど）。
// (a) クーロンポテンシャル V = −1/|x|（青）と、半径 h の球面の上で平均したもの −1/max(|x|, h)（橙の破線）。
// 原子核から h より遠いところでは同じで、h より近いところだけが平らになる。
// (b) 原子核を通る直線にそった確率密度：s 状態 1.5 e^{−2|x|}（緑）は原子核の位置で0でなく、
// p 状態 1.1 (x²/4) e^{2−|x|}（紫）は原子核の位置で0。橙の帯は |x| < h。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.9
  let sy = 0.55
  let h = 0.6
  // (a)
  content((-3.1 * sx, 0.75), anchor: "west", lab(size: 8pt)[(a) ポテンシャル])
  line((-3.1 * sx, 0), (3.2 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.25 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(t => -1 / t, 0.27, 3.0, sx: sx, sy: sy, stroke: 1.2pt + c.blue)
  fplot(t => 1 / t, -3.0, -0.27, sx: sx, sy: sy, stroke: 1.2pt + c.blue)
  for sg in (-1, 1) {
    line((sg * h * sx, 0), (sg * h * sx, -sy / h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((sg * h * sx, -0.06), (sg * h * sx, 0.06), stroke: 0.5pt + c.sub)
  }
  content((h * sx + 0.06, -0.1), anchor: "north-west", lab(size: 7.5pt)[$h$])
  content((-h * sx - 0.06, -0.1), anchor: "north-east", lab(size: 7.5pt)[$-h$])
  line((-h * sx, -sy / h), (h * sx, -sy / h), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((0, -sy / h + 0.08), anchor: "south", lab(size: 7.5pt, fill: c.orange)[平均])
  circle((0, 0), radius: 0.06, fill: c.red, stroke: none)
  content((0, 0.1), anchor: "south", lab(size: 7.5pt, fill: c.red)[原子核])
  content((1.5 * sx, -sy / 1.5 - 0.1), anchor: "north-west", lab(size: 7.5pt, fill: c.blue)[$V = -alpha slash r$])
  // (b)
  let ox = 6.7
  let by = -2.0
  let sb = 1.15
  content((ox - 3.1 * sx, 0.75), anchor: "west", lab(size: 8pt)[(b) 確率密度])
  rect((ox - h * sx, by), (ox + h * sx, by + 1.85), fill: c.orange-l, stroke: none)
  line((ox - 3.1 * sx, by), (ox + 3.2 * sx, by), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.25 * sx, by), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(t => (ox + t * sx, by + 1.5 * calc.exp(-2 * calc.abs(t)) * sb), -3.0, 3.0, n: 160, stroke: 1.2pt + c.green)
  curve(t => (ox + t * sx, by + 1.1 * t * t / 4 * calc.exp(2 - calc.abs(t)) * sb), -3.0, 3.0, n: 160, stroke: 1.2pt + c.purple)
  content((ox + 0.3, by + 1.5 * sb - 0.05), anchor: "west", lab(size: 7.5pt, fill: c.green)[s 状態])
  content((ox + 2.0 * sx, by + 1.1 * sb + 0.08), anchor: "south", lab(size: 7.5pt, fill: c.purple)[p 状態])
  circle((ox, by), radius: 0.06, fill: c.red, stroke: none)
  content((ox, by - 0.1), anchor: "north", lab(size: 7.5pt, fill: c.red)[原子核])
})

// 図6.2：水素原子の1s準位の補正（mα⁴ = 1.45 × 10⁻³ eV を単位）。運動エネルギーの補正 −5/8、
// ダーウィン項 +1/2、スピン軌道相互作用 0、合計 −1/8。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 2.4
  let w = 1.0
  let dx = 2.4
  line((0, 0), (4 * dx - 0.3, 0), stroke: 0.6pt + c.sub)
  let data = (
    ([運動エネルギーの補正], -5 / 8, c.blue, [$-5 slash 8$]),
    ([ダーウィン項], 1 / 2, c.orange, [$+1 slash 2$]),
    ([スピン軌道相互作用], 0, c.green, [$0$]),
    ([合計], -1 / 8, c.red, [$-1 slash 8$]),
  )
  for (k, (nm, v, col, tx)) in data.enumerate() {
    let xc = 0.9 + k * dx
    if v != 0 {
      rect((xc - w / 2, 0), (xc + w / 2, v * sy), fill: col.lighten(82%), stroke: 0.9pt + col)
    } else {
      line((xc - w / 2, 0), (xc + w / 2, 0), stroke: 1.6pt + col)
    }
    let up = v >= 0
    content((xc, if up { v * sy + 0.1 } else { v * sy - 0.1 }), anchor: if up { "south" } else { "north" }, lab(size: 8pt, fill: col)[#tx])
    content((xc, if up { -0.12 } else { 0.12 }), anchor: if up { "north" } else { "south" }, lab(size: 7.5pt)[#nm])
  }
})

#opener(no: 6, title: [非相対論極限], subtitle: [速さの2#sym.wj;乗の次まで近似して、相対論の補正を導く])

#goals(time: [80〜100#sym.wj;分],
  [静止エネルギーをくくり出して下の2~成分を消し、#strong[パウリ方程式]を導ける],
  [次の次数まで近似して規格化をそろえ、運動エネルギーの補正、スピン軌道相互作用、#strong[ダーウィン項]を導ける],
  [3~つの補正の意味と水素原子での大きさを説明し、スピン軌道相互作用の因子$1 slash 2$が自然に出ることを示せる],
)

#prereq[#box[第1・3・4・5節]、#box[第43巻]#sym.wj;#box[第1・3・5節]（1#sym.wj;次の摂動、縮退のある摂動論、スピン軌道相互作用）、#box[第41巻]#sym.wj;#box[第6・7節]（水素原子）、#box[第15巻]#sym.wj;#box[第8節]（ラプラシアン）、#box[第30巻]#sym.wj;#box[第3節]（エネルギー運動量関係）、#box[第42巻]#sym.wj;#box[第3節]（スピンの歳差）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第43巻]では、スピン軌道相互作用を、電子の静止系の磁場から導きました。そのとき、エネルギーを半分にする因子$1 slash 2$だけは、導かずに結果を使いました。

遅い粒子について、ディラック方程式を近似します。まず、速さの2#sym.wj;乗までの項を残すと、スピンをもつ粒子の運動を表すパウリ方程式が得られます。

さらに次の次数まで計算すると、運動エネルギーの補正、スピン軌道相互作用、ダーウィン項が現れます。ここでスピン軌道相互作用の因子$1 slash 2$も導けます。

#recall(src: [#box[第1・3・4・5節]、#box[第43巻]#sym.wj;#box[第1・5節]、#box[第41巻]#sym.wj;#box[第6・7節]、#box[第15巻]#sym.wj;#box[第8節]、#box[第30巻]#sym.wj;#box[第3節]])[
  - 非相対論の極限（#box[第1節]）：クライン-ゴルドン方程式の解から、速い振動$ee^(-ii m t)$（静止エネルギーの分）をくくり出しました。
  - ディラック方程式（#box[第3〜5節]）：電磁場の中では$ii partial_t psi = (bold(alpha) dot bold(pi) + beta m + q A^0) psi$、$bold(pi) = bold(p) - q bold(A)$です。確率密度は$psi^dagger psi = phi^dagger phi + chi^dagger chi$で、遅い粒子では下の2~成分が小さく、#h(1.2pt)$abs(chi) slash abs(phi)$は速さの半分ほどでした。$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$です。
  - 1#sym.wj;次の摂動（#box[第43巻]#sym.wj;#box[第1節]）：ハミルトニアンに小さな$hat(H)'$が加わると、エネルギーのずれは、1#sym.wj;次では期待値$chevron.l psi|hat(H)'|psi chevron.r$です。
  - スピン軌道相互作用（#box[第43巻]#sym.wj;#box[第5節]）：電子のスピンと軌道角運動量の相互作用は
    $ hat(H)_"SO" = xi(r) hat(bold(L)) dot hat(bold(S)), quad xi(r) = 1 / (2 m_e^2 c^2) 1 / r (dif V) / (dif r) $
    でした。$1 slash 2$（トーマス因子）は、結果だけを使いました。
  - 水素原子（#box[第41巻]#sym.wj;#box[第6・7節]）：自然単位系では、ポテンシャルエネルギーは$V = -alpha slash r$です。SIの$-e^2 slash (4 pi epsilon_0 r)$で、$e^2 slash (4 pi epsilon_0 ℏ c) = alpha$だからです。エネルギー準位は$E_n = -m alpha^2 slash (2 n^2)$、ボーア半径は$a = 1 slash (m alpha)$で、1s状態は$psi = ee^(-r slash a) slash sqrt(pi a^3)$です。
  - ラプラシアン（#box[第15巻]#sym.wj;#box[第8節]）：ある点から各軸に沿って$plus.minus h$ずれた6~点での平均から中心の値を引くと、$h^2$の項までで$(h^2 slash 6) nabla^2 f$です。#h(1.2pt)$nabla^2 (1 slash r) = -4 pi delta^3 (bold(r))$も使います。
  - エネルギー運動量関係（#box[第30巻]#sym.wj;#box[第3節]）：$E = sqrt(p^2 + m^2)$（$c = 1$）です。
]

#part[パウリ方程式]

#step(1, [静止エネルギーをくくり出す])[
  #box[第1節]と同じく、静止エネルギーの分の速い振動をくくり出して
  $ psi = ee^(-ii m t) mat(phi; chi) $
  とおきます。$ii partial_t (ee^(-ii m t) phi) = ee^(-ii m t) (m + ii partial_t) phi$です。$bold(alpha) dot bold(pi)$は上と下の成分を入れかえ、$beta m$は上に$+m$、下に$-m$をかけるので、上と下の2~成分に分けると
  $ ii (partial phi) / (partial t) = bold(sigma) dot bold(pi) thin chi + q A^0 phi, quad ii (partial chi) / (partial t) = bold(sigma) dot bold(pi) thin phi + q A^0 chi - 2 m chi $
  です。くくり出した$m$を両辺から引いたので、上の式では$m$が消え、下の式には$-2 m$が残りました。
]

#step(2, [下の2~成分を消す])[
  遅い粒子では、$phi$も$chi$も、運動エネルギーほどのゆっくりした振動しかしません。下の式で、$ii partial_t chi$と$q A^0 chi$は$2 m chi$にくらべて小さいので落とすと
  $ chi approx (bold(sigma) dot bold(pi)) / (2 m) phi $
  です。これを上の式に入れ、#box[第5節]の$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$を使います。
]

#definition(title: [定義　パウリ方程式])[
  2~成分の波動関数$phi$に対する方程式
  $ ii (partial phi) / (partial t) = (pi^2 / (2 m) - q / (2 m) bold(sigma) dot bold(B) + q A^0) phi, quad bold(pi) = bold(p) - q bold(A) $
  を、#strong[パウリ方程式]（Pauli equation）と呼びます。電磁場の中の、スピン$1 slash 2$の粒子の、非相対論の方程式です。
]

#readeq[
  - #strong[意味]：#box[第41巻]の磁場の中のシュレディンガー方程式に、スピンと磁場の項$-(q slash (2 m)) bold(sigma) dot bold(B)$（$g = 2$）が加わり、波動関数が2~成分になったものです。
  - #strong[確かめ]：$bold(B) = 0$なら、$phi$の2~つの成分は、それぞれ同じシュレディンガー方程式を満たし、スピンは運動に影響しません。
  - #strong[近似の大きさ]：落とした項の割合は、運動エネルギーを$2 m$で割ったもの、つまり速さの2#sym.wj;乗ほどです。水素原子では、速さは$alpha$ほどなので、$alpha^2 approx 5 times 10^(-5)$ほどです。
]

#part[次の次数：3~つの補正]

#step(3, [静電場だけのとき、近似せずに書く])[
  ここからは、磁場がなく（$bold(A) = 0$）、時間によらない静電場だけがあるとし、ポテンシャルエネルギーを$V = q A^0$と書きます。

  エネルギー$E = m + epsilon$の定常状態では、ステップ1の式の$ii partial_t$を$epsilon$に置きかえて
  $ (epsilon - V) phi = bold(sigma) dot bold(p) thin chi, quad (2 m + epsilon - V) chi = bold(sigma) dot bold(p) thin phi $
  です。2~つめの式から$chi = (2 m + epsilon - V)^(-1) bold(sigma) dot bold(p) thin phi$で、1~つめの式に入れると
  $ (epsilon - V) phi = bold(sigma) dot bold(p) thin (2 m + epsilon - V)^(-1) thin bold(sigma) dot bold(p) thin phi $
  となります。ここまでは厳密な式です。$(2 m + epsilon - V)^(-1)$は位置の関数を掛ける演算子です。一般に$bold(p)$と交換しないので、左右の運動量演算子の間に置いたまま計算します。
]

#step(4, [次の次数まで展開する])[
  $epsilon - V$は運動エネルギーの程度で、$2 m$にくらべて小さいので
  $ 1 / (2 m + epsilon - V) = 1 / (2 m) dot 1 / (1 + (epsilon - V) slash (2 m)) approx 1 / (2 m) (1 - (epsilon - V) / (2 m)) $
  です。これを入れ、$(bold(sigma) dot bold(p))^2 = p^2$を使うと
  $ (epsilon - V) phi = (p^2 / (2 m) - 1 / (4 m^2) bold(sigma) dot bold(p) thin (epsilon - V) thin bold(sigma) dot bold(p)) phi $
  です。$epsilon$は数なので、$bold(sigma) dot bold(p) thin epsilon thin bold(sigma) dot bold(p) = epsilon p^2$です。$epsilon$を含む項を左辺に集めると
  $ epsilon (1 + p^2 / (4 m^2)) phi = (p^2 / (2 m) + V + 1 / (4 m^2) bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p)) phi $
  です。左辺の$epsilon$には、$phi$のほかに$1+p^2 slash (4 m^2)$が掛かっています。この因子が規格化とどう関係するかを調べましょう。
]

#step(5, [2~成分の波動関数の規格化をそろえる])[
  確率は$psi^dagger psi = phi^dagger phi + chi^dagger chi$で、$chi approx bold(sigma) dot bold(p) thin phi slash (2 m)$なので、全体の確率は
  $ integral (phi^dagger phi + chi^dagger chi) dif V approx integral phi^dagger (1 + p^2 / (4 m^2)) phi dif V $
  です（$bold(sigma) dot bold(p)$はエルミートで、$(bold(sigma) dot bold(p))^2 = p^2$）。上の2~成分$phi$だけでは、確率の合計が1になりません。速さの2#sym.wj;乗の次まで正しく規格化された2~成分の波動関数は
  $ Phi = (1 + p^2 / (8 m^2)) phi $
  です。#h(1.2pt)$integral Phi^dagger Phi dif V = integral phi^dagger (1 + p^2 slash (8 m^2))^2 phi dif V approx integral phi^dagger (1 + p^2 slash (4 m^2)) phi dif V$になるからです。

  $phi = (1 - p^2 slash (8 m^2)) Phi$をステップ4の式に入れ、左から$1 - p^2 slash (8 m^2)$をかけます。左辺は
  $ epsilon (1 - p^2 / (8 m^2)) (1 + p^2 / (4 m^2)) (1 - p^2 / (8 m^2)) Phi approx epsilon Phi $
  です（$p^2 slash m^2$の項は$-1 slash 8 + 1 slash 4 - 1 slash 8 = 0$で消え、残りは$p^4 slash m^4$ほどで落とせます）。右辺では、かっこの中の主な部分$p^2 slash (2 m) + V$の前と後ろに$-p^2 slash (8 m^2)$がかかった項が加わり
  $ epsilon Phi = (p^2 / (2 m) + V - p^4 / (8 m^3) - (p^2 V + V p^2) / (8 m^2) + 1 / (4 m^2) bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p)) Phi $
  となります。運動エネルギー$p^2 slash (2m)$に左右からそれぞれ$-p^2 slash (8m^2)$を掛けた項は、どちらも$-p^4 slash (16m^3)$です。2つを足すと$-p^4 slash (8m^3)$になります。
]

#step(6, [$bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p)$を計算する])[
  パウリ行列の積の公式$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$から
  $ bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p) = sum_(i, j) sigma_i sigma_j p_i V p_j = sum_i p_i V p_i + ii epsilon_(i j k) sigma_k p_i V p_j $
  です。$p_i V = V p_i - ii (partial_i V)$なので、$p_i V p_j = V p_i p_j - ii (partial_i V) p_j$です。$V p_i p_j$は$i$、$j$について対称なので、$epsilon_(i j k)$をかけて足すと0になり
  $ ii epsilon_(i j k) sigma_k p_i V p_j = epsilon_(i j k) sigma_k (partial_i V) p_j = bold(sigma) dot (nabla V times bold(p)) $
  です。また、交換子$[p_i, [p_i, V]] = [p_i, -ii partial_i V] = -partial_i^2 V$を、$i$について足すと
  $ p^2 V - 2 sum_i p_i V p_i + V p^2 = -nabla^2 V $
  です。ステップ5の式で$V$を含む補正のうち、スピンに依存しない部分にこの関係を使うと
  $ -(p^2 V + V p^2) / (8 m^2) + 1 / (4 m^2) sum_i p_i V p_i = 1 / (8 m^2) nabla^2 V $
  とまとまります。
]

#theorem(title: [定理　ディラック方程式の非相対論極限])[
  静電場の中（ポテンシャルエネルギー$V$）のディラック方程式の正のエネルギーの解は、速さの2#sym.wj;乗の次の補正まで、2~成分の波動関数$Phi$の固有値の式
  $ epsilon Phi = (p^2 / (2 m) + V - p^4 / (8 m^3) + 1 / (4 m^2) bold(sigma) dot (nabla V times bold(p)) + 1 / (8 m^2) nabla^2 V) Phi $
  で表されます（$epsilon = E - m$）。
]

#readeq[
  - #strong[運動エネルギーの補正]：$-p^4 slash (8 m^3)$は、エネルギー運動量関係の展開
    $ sqrt(p^2 + m^2) = m + p^2 / (2 m) - p^4 / (8 m^3) + dots $
    の3~つめの項そのものです。
  - #strong[スピン軌道相互作用]：中心力$V(r)$では$nabla V = (dif V slash upright(d) r) bold(r) slash r$なので、$hat(bold(S)) = bold(sigma) slash 2$として
    $ 1 / (4 m^2) bold(sigma) dot (nabla V times bold(p)) = 1 / (4 m^2) 1 / r (dif V) / (dif r) bold(sigma) dot (bold(r) times bold(p)) = 1 / (2 m^2) 1 / r (dif V) / (dif r) hat(bold(L)) dot hat(bold(S)) $
    です。$c$を戻すと$1 slash (2 m^2)$は$1 slash (2 m^2 c^2)$になり、#box[第43巻]の$xi(r)$と、因子$1 slash 2$まで含めてぴったり一致します。
]

#definition(title: [定義　ダーウィン項])[
  非相対論極限の最後の項$(1 slash (8 m^2)) nabla^2 V$を、#strong[ダーウィン項]（Darwin term）と呼びます。
]

#stuck[
  #qa(
    [ステップ5で、上の2~成分$phi$を、そのまま2~成分の波動関数にしてはいけないのは、なぜですか。],
    [確率の一部$integral chi^dagger chi dif V approx integral phi^dagger p^2 phi dif V slash (4 m^2)$が、下の2~成分に入っているからです。$phi$のままでエネルギーの式を作ろうとすると、#h(1.2pt)$+(ii slash (4 m^2)) nabla V dot bold(p)$のようなエルミートでない項が残り、固有値は同じでも、通常の内積では固有状態の直交性は保証されません。規格化をそろえた$Phi$にかえると、補正の演算子はどれもエルミートになります。],
  )
  #qa(
    [スピン軌道相互作用の$1 slash 2$は、物理的にはどこから来るのですか。],
    [#box[第43巻]では、電子と同じ速度で動く慣性系の磁場から、半分にする前のエネルギーを求めました。原子核のまわりを回る電子の速度の向きは変わり続けるので、電子の静止系は、瞬間ごとに乗りかえる慣性系です。乗りかえる慣性系どうしをローレンツ変換でつなぐと、座標軸そのものが少しずつ回ってしまいます（トーマス歳差。この巻では導きません）。この回転の分だけスピンの歳差の速さがずれ、エネルギーにすると、ちょうど半分を差し引きます。ディラック方程式は相対論の形で書かれているので、この効果を自動的に含んでいます。],
  )
]

#part[ダーウィン項の意味]

#step(7, [まわりの平均として読む])[
  #box[第15巻]#sym.wj;#box[第8節]で見たように、点のまわりの、各方向に$plus.minus h$ずれた6~つの点での値の平均は
  $ ("6つのとなりの平均") - V approx h^2 / 6 nabla^2 V $
  です。ディラック方程式の電子の位置は、質量に対応する長さ$1 slash m$（#box[第1節]）ほどの範囲で細かく震えています（#box[第3節]の深追い注意）。

  電子がポテンシャルを、まわり$h approx 1 slash m$の範囲で平均して感じるとすると、エネルギーのずれは$(1 slash (6 m^2)) nabla^2 V$ほどで、ダーウィン項と同じ形です。

  係数までは合いませんが（正しくは$1 slash 8$）、ダーウィン項は「電子が、$1 slash m$ほどの範囲でポテンシャルをならして感じる」効果と読めます。

  原子核から$h$より遠いところでは、#h(1.2pt)$nabla^2 V = 0$なので平均しても変わらず、ずれは原子核のまわり$h$ほどの範囲に集まります（図6.1(a)）。
]

#zu("6.1", fig61, [ダーウィン項の意味（模式図。$h$は、実際には原子の大きさの$1 slash 137$ほど）。(a)クーロンポテンシャル（青）を半径$h$の範囲で平均すると（橙の破線）、原子核から$h$より近いところだけが平らになる。(b)原子核の位置で、s状態（緑）の確率密度は0でないが、p状態（紫）では0。])

#step(8, [クーロンポテンシャルでは])[
  水素原子の$V = -alpha slash r$では、原子核の外で$nabla^2 (1 slash r) = 0$なので、ダーウィン項は0です。原子核の位置では、#h(1.2pt)$nabla^2 (1 slash r) = -4 pi delta^3 (bold(r))$から$nabla^2 V = 4 pi alpha delta^3 (bold(r))$で
  $ 1 / (8 m^2) nabla^2 V = (pi alpha) / (2 m^2) delta^3 (bold(r)) $
  です。1#sym.wj;次の摂動で、エネルギーのずれは
  $ chevron.l 1 / (8 m^2) nabla^2 V chevron.r = (pi alpha) / (2 m^2) abs(psi(bold(0)))^2 $
  となります。ずれを決めるのは原子核の位置での確率密度です。水素原子でこの値が0でないのは、$l = 0$のs状態だけです。

  $l >= 1$では、遠心力ポテンシャルのために、原点の近くの波動関数は$r^l$に比例して0になります。ダーウィン項は、s状態のエネルギーだけを上げます（図6.1(b)）。
]

#part[水素原子の1s準位]

#example("read-5",split:false,title: [水素原子の1s準位の補正])[
  1s状態$psi = ee^(-r slash a) slash sqrt(pi a^3)$（$a = 1 slash (m alpha)$、$E_1 = -m alpha^2 slash 2$）で、3~つの補正を1#sym.wj;次の摂動として求めます。積分$integral_0^infinity r^k ee^(-2 r slash a) dif r = k! (a slash 2)^(k + 1)$を使うと、球座標の体積要素$4 pi r^2 dif r$で
  $ chevron.l 1 / r chevron.r = 4 / a^3 integral_0^infinity r ee^(-2 r slash a) dif r = 1 / a, quad chevron.l 1 / r^2 chevron.r = 4 / a^3 integral_0^infinity ee^(-2 r slash a) dif r = 2 / a^2 $
  です。

  #strong[運動エネルギーの補正]　$p^2 psi = 2 m (E_1 - V) psi$で、$p^2$はエルミートなので
  $ chevron.l p^4 chevron.r = chevron.l p^2 psi|p^2 psi chevron.r = 4 m^2 chevron.l (E_1 - V)^2 chevron.r $
  です。$V = -alpha slash r$と上の平均から
  $ chevron.l (E_1 - V)^2 chevron.r = E_1^2 + 2 E_1 alpha chevron.l 1 / r chevron.r + alpha^2 chevron.l 1 / r^2 chevron.r = (1 / 4 - 1 + 2) m^2 alpha^4 = 5 / 4 m^2 alpha^4 $
  なので、$chevron.l -p^4 slash (8 m^3) chevron.r = -(1 slash (2 m)) chevron.l (E_1 - V)^2 chevron.r = -(5 slash 8) m alpha^4$です。

  #strong[ダーウィン項]　ステップ8の式に$abs(psi(bold(0)))^2 = 1 slash (pi a^3)$を入れて、$(1 slash 2) m alpha^4$です。

  #strong[スピン軌道相互作用]　$l = 0$なので0です。

  3~つを合わせると
  $ (-5 / 8 + 1 / 2) m alpha^4 = -1 / 8 m alpha^4 $
  です。単位の大きさは
  $ m alpha^4 = (0.511 times 10^6 "eV") / 137.0^4 approx 1.45 times 10^(-3) "eV" $
  なので、1s準位は$1.8 times 10^(-4)$~eVだけ下がります（図6.2）。
]

#zu("6.2", fig62, [水素原子の1s準位の、速さの2#sym.wj;乗の次の補正（$m alpha^4 = 1.45 times 10^(-3)$~eVを単位）。運動エネルギーの補正とダーウィン項がほぼ打ち消し合い、合計は$-1 slash 8$。])

#readeq[
  - #strong[大きさ]：1sの補正の大きさ$m alpha^4 slash 8$を、結合エネルギー$m alpha^2 slash 2 = 13.6$~eVとくらべると、$alpha^2 slash 4 approx 1.3 times 10^(-5)$~倍です。速さが$alpha$ほどなので、速さの2#sym.wj;乗の補正がこの大きさになるのは自然です。
  - #strong[足し合わせ]：3~つの項はそれぞれ$l$で変わりますが、足すと、同じ$n$の中では量子数$j$だけで決まります。確認問題6.3で、$n = 2$の場合を確かめます。
]

#misread[
  「非相対論の2~成分の波動関数は、ディラックスピノルの上の2~成分$phi$そのものだ」というのは、速さの2#sym.wj;乗の次では誤りです。

  確率の一部が下の2~成分にあるので、正しく規格化された波動関数は$Phi = (1 + p^2 slash (8 m^2)) phi$です（ステップ5、手が止まりやすいところ）。
]

#summary[パウリ方程式に、速さの2#sym.wj;乗の次の補正が3~つ加わります。\ スピン軌道相互作用の因子$1 slash 2$も、方程式から自然に出てきます。]

#exercise("E6-0", [原点以外にも残るダーウィン項],kind:[例題])[
自然単位系で、質量$m$の粒子が静電ポテンシャルエネルギー$V=b(x^2+2y^2+3z^2)$の中をゆっくり動きます。$b>0$です。ダーウィン項だけを取り出し、2つの準位のエネルギー差がどう変わるかを答えてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  パウリ方程式を調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi$の上と下の2~成分を$ee^(-ii m t) phi$、$ee^(-ii m t) chi$とおいてディラック方程式に入れ、ステップ1の2~つの式を導きなさい。さらに$chi$を消して、パウリ方程式を導きなさい。],
    [(2)　$z$の向きの一様な磁場$B$の中で、スピンの項$-(q slash (2 m)) bold(sigma) dot bold(B)$を$omega_0 hat(S)_z$と書きなさい。電子（$q = -e$）では、スピンの歳差の角振動数$omega_0$（#box[第42巻]#sym.wj;#box[第3節]）が、サイクロトロン運動の角振動数$omega_"c" = e B slash m$と等しいことを確かめなさい。],
    [(3)　gが2から少しずれると、スピンの歳差と運動の向きの回転の角振動数の差は$a omega_"c"$（$a = (g - 2) slash 2$）になります。1.45~Tの中の遅いミュー粒子（質量$1.88 times 10^(-28)$~kg）で$a = 0.00116$のとき、差の振動数$a omega_"c" slash (2 pi)$を求めなさい（$e = 1.60 times 10^(-19)$~C）。],
  )
]

#exercise("s6.2", [6.2])[
  ステップ6の計算を確かめます（$V$は位置の関数）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(sigma) dot bold(p) thin V thin bold(sigma) dot bold(p) = sum_i p_i V p_i + bold(sigma) dot (nabla V times bold(p))$を示しなさい。],
    [(2)　$[p_i, [p_i, V]]$を計算して、$p^2 V - 2 sum_i p_i V p_i + V p^2 = -nabla^2 V$を示しなさい。],
    [(3)　中心力$V(r)$では、次の式が成り立つことを示しなさい（$hat(bold(S)) = bold(sigma) slash 2$、$hat(bold(L)) = bold(r) times bold(p)$）。
      $ bold(sigma) dot (nabla V times bold(p)) = 2 / r (dif V) / (dif r) hat(bold(S)) dot hat(bold(L)) $],
  )
]

#exercise("s6.3", [6.3])[
  水素原子の$n = 2$の準位の補正を、$m alpha^4$を単位にして求めます。3~つの補正は$hat(L)^2$、$hat(J)^2$、$hat(J)_z$と交換するので、$l$、$j$、$m_j$ごとの期待値がエネルギーのずれです（#box[第43巻]#sym.wj;#box[第3節]）。

  $E_2 = -m alpha^2 slash 8$、$a = 1 slash (m alpha)$で、使う値は次のとおりです。
  $ "2s" : chevron.l 1 / r chevron.r = 1 / (4 a), quad chevron.l 1 / r^2 chevron.r = 1 / (4 a^2), quad abs(psi(bold(0)))^2 = 1 / (8 pi a^3) $
  $ "2p" : chevron.l 1 / r chevron.r = 1 / (4 a), quad chevron.l 1 / r^2 chevron.r = 1 / (12 a^2), quad chevron.l 1 / r^3 chevron.r = 1 / (24 a^3) $
  また、$hat(bold(L)) dot hat(bold(S)) = (j (j + 1) - l (l + 1) - 3 slash 4) slash 2$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2s（$j = 1 slash 2$）の3~つの補正と、その合計を求めなさい。],
    [(2)　2pの$j = 3 slash 2$と$j = 1 slash 2$の合計を求め、2sと2pの$j = 1 slash 2$が同じになることを確かめなさい。2pでダーウィン項が0になる理由も述べなさい。],
    [(3)　2pの$j = 3 slash 2$と$j = 1 slash 2$の差を、eVと振動数で求めなさい（$m alpha^4 = 1.45 times 10^(-3)$~eV、$h = 4.14 times 10^(-15)$~#box[eV·s]）。#box[第43巻]#sym.wj;#box[第5節]の分かれ幅とくらべなさい。],
  )
]

#deepdive[
  パウリ（1927年）は、ディラック方程式より前に、スピンを含む2~成分の方程式を書きました（g = 2は実験に合わせて入れました）。

  フォルディとワウトハイゼン（1950年）は、上と下の成分をユニタリ変換で順に切りはなし、この節の補正を高い次数まで導きました。

  水素原子のディラック方程式は厳密に解け（この巻では解きません。#box[第4節]）、エネルギーは$n$と$j$だけで決まります。

  2sと2pの$j = 1 slash 2$のわずかなずれ（ラムシフト、約1058 MHz）は、1947年にラムとレザフォードが測り、電子と電磁場の場の理論で説明されました。

  水素原子の準位の細かな分かれは、#box[第55巻]#sym.wj;#box[第1節]「微細構造」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([静止エネルギーをくくり出して下の2~成分を消し、パウリ方程式を導ける], [ステップ1・2、定義（パウリ方程式）、確認問題6.1]),
  ([次の次数まで近似して規格化をそろえ、3~つの補正を導ける], [ステップ3〜6、定理、手が止まりやすいところ、確認問題6.2]),
  ([3~つの補正の意味と水素原子での大きさを説明し、因子$1 slash 2$が出ることを示せる], [式を読む（2~つ）、ステップ7・8、図6.1、#study-ref("read-5")[解説例「水素原子の1s準位の補正」]、図6.2、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　反粒子])[
  #box[第2節]の負のエネルギーの解の問題に、ディラックは大胆な答えを出しました。負のエネルギーの状態はすべて埋まっている、という考えから、電子と同じ質量で電荷が逆の粒子が予言され、やがて見つかります。
]
]
