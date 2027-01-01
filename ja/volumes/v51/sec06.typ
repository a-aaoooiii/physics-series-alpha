#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：陽電子の1つの基準振動 (p, s) の段。(a) 交換関係なら、d† をかけるたびにエネルギーが E_p 下がり、下限がない。
// (b) 反交換関係なら、段は 0 と +E_p の2つだけ（(d†)² = 0）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.52
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  line((0, -4.4 * sy), (0, 1.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.95 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  for n in range(0, 4) {
    let yv = -n * sy
    line((0.4, yv), (2.2, yv), stroke: 1.3pt + c.red)
    content((-0.12, yv), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#if n == 0 [$0$] else if n == 1 [$-E_p$] else [$-#n E_p$]])
    content((2.3, yv), anchor: "west", lab(size: 7.5pt)[$n = #n$])
  }
  for n in range(0, 3) {
    arr((1.3, -n * sy - 0.06), (1.3, -(n + 1) * sy + 0.06), color: c.orange, w: 1.0pt, s: 0.45)
  }
  content((1.17, -0.5 * sy), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$hat(d)^dagger$])
  content((1.3, -3.55 * sy), anchor: "north", lab(size: 9pt, fill: c.red)[$dots.v$])
  content((1.3, -4.4 * sy), anchor: "north", lab(size: 7.5pt, fill: c.red)[下限がない])
  content((1.3, -5.3 * sy), anchor: "north", lab(size: 8.5pt)[(a) 交換関係なら])
  // (b)
  let ox = 5.6
  line((ox, -4.4 * sy), (ox, 1.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 1.95 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((ox + 0.4, 0), (ox + 2.2, 0), stroke: 1.3pt + c.blue)
  line((ox + 0.4, sy), (ox + 2.2, sy), stroke: 1.3pt + c.blue)
  content((ox - 0.12, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  content((ox - 0.12, sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$E_p$])
  content((ox + 2.3, 0), anchor: "west", lab(size: 7.5pt)[$n = 0$])
  content((ox + 2.3, sy), anchor: "west", lab(size: 7.5pt)[$n = 1$])
  arr((ox + 1.3, 0.06), (ox + 1.3, sy - 0.06), color: c.orange, w: 1.0pt, s: 0.45)
  content((ox + 1.17, 0.5 * sy), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$hat(d)^dagger$])
  content((ox + 1.3, -0.4 * sy), anchor: "north", align(center, lab(size: 7.5pt, fill: c.blue)[$(hat(d)^dagger)^2 = 0$なので \ 2つめは入らない]))
  content((ox + 1.3, -5.3 * sy), anchor: "north", lab(size: 8.5pt)[(b) 反交換関係なら])
})

// 図6.2：(a) ディラックの海：負のエネルギーの状態がすべて電子で埋まり、穴が陽電子。
// (b) 場の量子論：真空 |0⟩ の上に、電子（b†）と陽電子（d†）が、どちらも正のエネルギーの粒子として乗る。海はない。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  line((0, -1.85), (0, 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  rect((0.3, 0.4), (3.1, 1.7), fill: c.blue-l.lighten(50%), stroke: none)
  rect((0.3, -1.65), (3.1, -0.4), fill: c.blue-l, stroke: none)
  line((0.3, 0.4), (3.1, 0.4), stroke: 0.6pt + c.sub)
  line((0.3, -0.4), (3.1, -0.4), stroke: 0.6pt + c.sub)
  content((-0.12, 0.4), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$m$])
  content((-0.12, -0.4), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$-m$])
  for i in range(0, 6) {
    for j in range(0, 3) {
      let cx = 0.55 + i * 0.47
      let cy = -0.64 - j * 0.38
      if not (i == 3 and j == 1) {
        circle((cx, cy), radius: 0.1, fill: c.blue, stroke: none)
      } else {
        circle((cx, cy), radius: 0.1, fill: white, stroke: 0.8pt + c.red)
      }
    }
  }
  circle((1.5, 1.0), radius: 0.1, fill: c.blue, stroke: none)
  content((1.7, 1.0), anchor: "west", lab(size: 7.5pt, fill: c.blue)[電子])
  content((3.2, -1.02), anchor: "west", lab(size: 7.5pt, fill: c.red)[穴が陽電子に対応])
  content((3.2, -1.5), anchor: "west", lab(size: 7.5pt, fill: c.blue)[埋まった海])
  content((1.7, -2.0), anchor: "north", lab(size: 8.5pt)[(a) ディラックの海（第50巻）])
  // (b)
  let ox = 6.4
  line((ox, -1.85), (ox, 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((ox + 0.3, -1.1), (ox + 3.1, -1.1), stroke: 1.3pt + c.ink)
  content((ox + 3.2, -1.1), anchor: "west", lab(size: 7.5pt)[真空$|0 chevron.r$])
  content((ox - 0.12, -1.1), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  line((ox + 0.3, 0.45), (ox + 1.5, 0.45), stroke: 1.3pt + c.blue)
  line((ox + 1.9, 0.45), (ox + 3.1, 0.45), stroke: 1.3pt + c.orange)
  content((ox - 0.12, 0.45), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$E_p$])
  content((ox + 0.9, 0.55), anchor: "south", align(center, lab(size: 7.5pt, fill: c.blue)[電子 \ $hat(b)^dagger |0 chevron.r$]))
  content((ox + 2.5, 0.55), anchor: "south", align(center, lab(size: 7.5pt, fill: c.orange)[陽電子 \ $hat(d)^dagger |0 chevron.r$]))
  arr((ox + 0.9, -1.04), (ox + 0.9, 0.39), color: c.blue, w: 0.9pt, s: 0.45)
  arr((ox + 2.5, -1.04), (ox + 2.5, 0.39), color: c.orange, w: 0.9pt, s: 0.45)
  content((ox + 1.7, -2.0), anchor: "north", lab(size: 8.5pt)[(b) 場の量子論（この節）])
})

#opener(no: 6, title: [フェルミ場], subtitle: [反交換関係から排他原理と陽電子の正のエネルギーを導く])

#goals(time: [90〜110#sym.wj;分],
  [#strong[反交換関係] ${hat(c), hat(c)^dagger} = 1$、$hat(c)^2 = 0$から、1~つの状態の粒子の数が0か1に限られること（パウリの排他原理）と、状態が入れかえで反対称になることを示せる],
  [ディラック場を平面波の解で展開して反交換関係で量子化し、電子と陽電子が、どちらも正のエネルギーの粒子として現れることを示せる],
  [ディラック場を交換関係で量子化すると、エネルギーに下限がなくなることを示し、スピン$1 slash 2$の粒子がフェルミ粒子になる理由を説明できる],
)

#prereq[#box[第4節]（フォック空間）、#box[第42巻]#sym.wj;#box[第2節]（反交換子）、#box[第44巻]#sym.wj;#box[第4・5節]（同種粒子、パウリの排他原理）、#box[第50巻]#sym.wj;#box[第3・4・7節]（ディラック方程式、ディラックスピノル、反粒子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第50巻]では、ディラック方程式の負のエネルギーの状態がすべて電子で埋まった「海」を考え、その穴として陽電子を予言しました。

しかし、海の電荷とエネルギーは無限大で、粒子の数が変わる現象もそのままでは扱えませんでした。

ディラック場を#box[第3・4節]と同じ交換関係で量子化すると、エネルギーに下限がなくなります。反交換関係を課すとパウリの排他原理が成り立ち、電子も陽電子も正のエネルギーをもちます。

#recall(src: [#box[第42巻]#sym.wj;#box[第2節]、#box[第44巻]#sym.wj;#box[第4・5節]、#box[第50巻]#sym.wj;#box[第3・4・7節]])[
  - 反交換子（#box[第42巻]#sym.wj;#box[第2節]）：${hat(A), hat(B)} = hat(A) hat(B) + hat(B) hat(A)$です。
  - 同種粒子とパウリの排他原理（#box[第44巻]#sym.wj;#box[第4・5節]）：フェルミ粒子の状態は入れかえで符号が変わり、2~つのフェルミ粒子が同じ1~粒子の状態に入ることはありません。
  - ディラック方程式（#box[第50巻]#sym.wj;#box[第3節]）：$ii partial_t psi = (bold(alpha) dot hat(bold(p)) + beta m) psi$で、$hat(bold(p)) = -ii nabla$です。
  - ディラックスピノル（#box[第50巻]#sym.wj;#box[第4節]）：$E_p = sqrt(bold(p)^2 + m^2)$として、正のエネルギーの平面波の解は$u(bold(p), s) ee^(ii (bold(p) dot bold(x) - E_p t))$で、$u(bold(p), s) = sqrt(E_p + m) (phi_s, (bold(sigma) dot bold(p)) phi_s slash (E_p + m))$（$phi_+ = (1, 0)$、$phi_- = (0, 1)$）です。#box[第50巻]では$u^dagger u = 2 E_p$を示しました。スピンがちがう2~つでも、同じ計算に$phi_s^dagger phi_(s') = delta_(s s')$と$(bold(sigma) dot bold(p))^2 = p^2 I$を使うと、次の式が成り立ちます。
    $ (bold(alpha) dot bold(p) + beta m) u = E_p u, quad u(bold(p), s)^dagger u(bold(p), s') = 2 E_p delta_(s s') $
  - 荷電共役（#box[第50巻]#sym.wj;#box[第7節]）：$C = ii gamma^2 = ii beta alpha_2$について、$psi$が自由なディラック方程式の解なら$C psi^*$も解です。ディラック表示の$C$は成分が実数の対称行列なので$C^dagger = C$で、$C^2 = I$から$C^dagger C = I$（ユニタリ）です。
]

#part[反交換関係]

#step(1, [1~つの状態のフェルミ型の演算子])[
  1~つの状態について、消滅演算子$hat(c)$と生成演算子$hat(c)^dagger$が
  $ {hat(c), hat(c)^dagger} = 1, quad {hat(c), hat(c)} = 2 hat(c)^2 = 0 $
  を満たすとします。数演算子$hat(N) = hat(c)^dagger hat(c)$の2#sym.wj;乗は、$hat(c) hat(c)^dagger = 1 - hat(c)^dagger hat(c)$と$hat(c)^2 = 0$から
  $ hat(N)^2 = hat(c)^dagger (hat(c) hat(c)^dagger) hat(c) = hat(c)^dagger (1 - hat(c)^dagger hat(c)) hat(c) = hat(c)^dagger hat(c) - (hat(c)^dagger)^2 hat(c)^2 = hat(N) $
  です。固有値$n$は$n^2 = n$を満たすので、0か1です。$hat(c) |0 chevron.r = 0$とすると、#h(1.2pt)$|1 chevron.r = hat(c)^dagger |0 chevron.r$で、$hat(c)^dagger |1 chevron.r = (hat(c)^dagger)^2 |0 chevron.r = 0$なので、2~つめの粒子は入りません。
]

#definition(title: [定義　反交換関係])[
  いくつもの状態$i$の生成消滅演算子が
  $ {hat(c)_i, hat(c)_j^dagger} = delta_(i j), quad {hat(c)_i, hat(c)_j} = {hat(c)_i^dagger, hat(c)_j^dagger} = 0 $
  を満たすことを、#strong[反交換関係]（anticommutation relations）と呼びます。
]

#step(2, [生成演算子を入れ替えると符号が変わる])[
  反交換関係から$hat(c)_i^dagger hat(c)_j^dagger = -hat(c)_j^dagger hat(c)_i^dagger$なので、2~つの粒子の状態は
  $ hat(c)_i^dagger hat(c)_j^dagger |0 chevron.r = -hat(c)_j^dagger hat(c)_i^dagger |0 chevron.r $
  で、入れかえで符号が変わります。粒子はフェルミ粒子で（#box[第44巻]#sym.wj;#box[第4節]）、$i = j$とおくと$(hat(c)_i^dagger)^2 = 0$から、同じ状態に2~つは入りません（パウリの排他原理）。

  占有数は0か1で、#box[第45巻]#sym.wj;#box[第1節]のフェルミ粒子の占有数表示になります。
]

#part[ディラック場]

#step(3, [平面波の解で展開する])[
  負のエネルギーの解は、$v(bold(p), s) = C u(bold(p), s)^*$とおいて、$v(bold(p), s) ee^(-ii (bold(p) dot bold(x) - E_p t))$と書けます（$u ee^(ii (bold(p) dot bold(x) - E_p t))$の荷電共役）。これは$(-bold(alpha) dot bold(p) + beta m) v = -E_p v$を満たし、$C$がユニタリなので$v(bold(p), s)^dagger v(bold(p), s') = 2 E_p delta_(s s')$です。#box[第4節]の複素スカラー場にならって、時刻0で
  $ hat(psi)(bold(x)) = sum_(bold(p), s) 1 / sqrt(2 E_p V) (hat(b)_(bold(p) s) u(bold(p), s) ee^(ii bold(p) dot bold(x)) + hat(d)_(bold(p) s)^dagger v(bold(p), s) ee^(-ii bold(p) dot bold(x))) $
  とおきます。$hat(b)$と$hat(d)$の交換関係か反交換関係かは、まだ決めません。
]

#step(4, [ハミルトニアン])[
  ハミルトニアンは、1~つの粒子のエネルギーの期待値$integral psi^dagger (bold(alpha) dot hat(bold(p)) + beta m) psi dif^3 x$の$psi$を$hat(psi)$にした$hat(H) = integral hat(psi)^dagger (-ii bold(alpha) dot nabla + beta m) hat(psi) dif^3 x$です。#h(1.2pt)$-ii bold(alpha) dot nabla + beta m$は、$u ee^(ii bold(p) dot bold(x))$の項に$E_p$を、$v ee^(-ii bold(p) dot bold(x))$の項に$-E_p$をかけます。

  直交性で積分すると、$hat(b)^dagger hat(d)^dagger$と$hat(d) hat(b)$の項には$u(bold(p), s)^dagger v(-bold(p), s')$が出てきて、これは0です（手が止まりやすいところ）。残りは
  $ hat(H) = sum_(bold(p), s) E_p (hat(b)_(bold(p) s)^dagger hat(b)_(bold(p) s) - hat(d)_(bold(p) s) hat(d)_(bold(p) s)^dagger) $
  です（確認問題6.2）。
]

#step(5, [交換関係を課すとエネルギーに下限がない])[
  $hat(d)$が交換関係$[hat(d), hat(d)^dagger] = 1$を満たすなら、#h(1.2pt)$-hat(d) hat(d)^dagger = -hat(d)^dagger hat(d) - 1$なので、$hat(d)^dagger$を1~回かけるたびにエネルギーが$E_p$下がります。

  何回でもかけられるので、エネルギーに下限がありません（図6.1(a)）。反交換関係${hat(d), hat(d)^dagger} = 1$なら、#h(1.2pt)$-hat(d) hat(d)^dagger = hat(d)^dagger hat(d) - 1$なので
  $ hat(H) = sum_(bold(p), s) E_p (hat(b)_(bold(p) s)^dagger hat(b)_(bold(p) s) + hat(d)_(bold(p) s)^dagger hat(d)_(bold(p) s)) - sum_(bold(p), s) E_p $
  で、最後の定数を零点エネルギーと同じく差し引けば、すべての状態のエネルギーが0以上になります（図6.1(b)）。

  電子の$hat(b)$も同じ場の量子なので、同じ反交換関係にそろえます（電子もパウリの排他原理にしたがいます）。
]

#zu("6.1", fig61, [陽電子の1~つの基準振動$(bold(p), s)$の段。(a)交換関係で量子化すると、$hat(d)^dagger$をかけるたびにエネルギーが$E_p$下がり、下限がない。(b)反交換関係なら、段は0と$E_p$の2~つだけで、エネルギーは0以上。どちらも定数を差し引き、$n = 0$の段を0とした。])

#theorem(title: [定理　ディラック場の量子化])[
  ディラック場は、反交換関係${hat(b)_(bold(p) s), hat(b)_(bold(p)' s')^dagger} = {hat(d)_(bold(p) s), hat(d)_(bold(p)' s')^dagger} = delta_(bold(p) bold(p)') delta_(s s')$（ほかの組み合わせの反交換子は0）で量子化します。このとき、定数を差し引いて
  $ hat(H) = sum_(bold(p), s) E_p (hat(b)^dagger hat(b) + hat(d)^dagger hat(d)), quad hat(bold(P)) = sum_(bold(p), s) bold(p) (hat(b)^dagger hat(b) + hat(d)^dagger hat(d)), quad hat(Q) = q sum_(bold(p), s) (hat(b)^dagger hat(b) - hat(d)^dagger hat(d)) $
  です（$hat(b)$、$hat(d)$の添字$bold(p) s$は省きました。$q$は粒子の電荷）。
]

#step(6, [電荷と、海のない真空])[
  電荷は$hat(Q) = q integral hat(psi)^dagger hat(psi) dif^3 x$で、ステップ4と同じ計算で$q sum (hat(b)^dagger hat(b) + hat(d) hat(d)^dagger)$になります。反交換関係で$hat(d) hat(d)^dagger = 1 - hat(d)^dagger hat(d)$とし、定数を差し引くと定理の形です。

  電子では$q = -e$なので、$hat(b)^dagger$は電荷$-e$の電子を、$hat(d)^dagger$は電荷$+e$の陽電子を作ります。真空$|0 chevron.r$は$hat(b) |0 chevron.r = hat(d) |0 chevron.r = 0$の状態で、エネルギーも電荷も0です（図6.2）。
]

#zu("6.2", fig62, [(a)#box[第50巻]の海の考え：負のエネルギーの状態がすべて電子で埋まり、その穴が陽電子。(b)場の量子論：真空$|0 chevron.r$の上に、電子（$hat(b)^dagger$）と陽電子（$hat(d)^dagger$）が、どちらも正のエネルギーの粒子として現れる。海はいらない。])

#readeq[
  - #strong[海はいらない]：#box[第50巻]#sym.wj;#box[第7節]で、海の無限大の電荷とエネルギーを0と決め直したことは、ここでは、ステップ5・6で差し引いた定数にあたります。電子と陽電子は1~つの場の2~種類の量子として対等に現れ、粒子の数が変わる現象も、生成消滅演算子でそのまま書けます。
  - #strong[スピンと統計]：スピン$1 slash 2$のディラック場は、エネルギーに下限があるためには、反交換関係で量子化するしかありません。そのため、スピン$1 slash 2$の粒子はフェルミ粒子になります（深追い注意）。
]

#example("read-6",split:false,title: [電子と陽電子の対の状態])[
  運動量$bold(p)$の電子と運動量$-bold(p)$の陽電子の状態$hat(b)_(bold(p) s)^dagger hat(d)_(-bold(p) s')^dagger |0 chevron.r$で、#h(1.2pt)$abs(bold(p)) = 1.0$~MeVとします。定理から、エネルギー・運動量・電荷は
  $ E = 2 sqrt((1.0 "MeV")^2 + (0.511 "MeV")^2) approx 2.25 "MeV", quad bold(P) = bold(0), quad Q = -e + e = 0 $
  です。$bold(p) = bold(0)$のとき最も小さい$2 m approx 1.02$~MeVで、対の静止エネルギーに等しくなります。真空中では光子1個からこの対だけを作ると運動量とエネルギーを同時に保存できません。

  一方、同じ電子を2~つ入れた$hat(b)_(bold(p) s)^dagger hat(b)_(bold(p) s)^dagger |0 chevron.r$は、反交換関係から0で、そのような状態はありません。
]

#stuck[
  #qa(
    [ステップ4の$u(bold(p), s)^dagger v(-bold(p), s') = 0$は、なぜですか。],
    [$v(-bold(p), s')$も$u(bold(p), s)$も、同じエルミート行列$bold(alpha) dot bold(p) + beta m$の固有ベクトルで、固有値は$-E_p$と$E_p$です。エルミート行列の、ちがう固有値の固有ベクトルは直交するので（#box[第9巻]#sym.wj;#box[第4節]）、内積は0です。],
  )
  #qa(
    [$hat(d)_(bold(p) s)^dagger$には$ee^(-ii bold(p) dot bold(x))$がついているのに、陽電子の運動量は$-bold(p)$ではないのですか。],
    [$+bold(p)$です。運動量$hat(bold(P)) = integral hat(psi)^dagger (-ii nabla) hat(psi) dif^3 x$を計算すると、$hat(d)$の項は$-bold(p) hat(d) hat(d)^dagger = bold(p) hat(d)^dagger hat(d) - bold(p)$となり、定理の形になります。#box[第4節]の図4.2と同じく、負の振動数の項の生成演算子は、運動量$+bold(p)$、正のエネルギー$E_p$の粒子を作ります。],
  )
]

#misread[
  「パウリの排他原理は、電子どうしが電気の力で反発するために成り立つ」というのは誤りです。力をおよぼし合わない自由な場でも、反交換関係から$(hat(b)^dagger)^2 = 0$で、同じ状態に2~つは入れません。

  排他原理は、力ではなく、場の量子化のしかた（統計）から出てきます。
]

#summary[フェルミ場は反交換関係で量子化し、1~つの状態の粒子は0か1~個です。\ 電子と陽電子は、どちらも正のエネルギーの粒子です。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  フェルミ型の演算子を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$|0 chevron.r = (1, 0)^upright(T)$、#h(1.2pt)$|1 chevron.r = (0, 1)^upright(T)$として、次の$hat(c)$が${hat(c), hat(c)^dagger} = 1$、$hat(c)^2 = 0$を満たすことを確かめ、$hat(N) = hat(c)^dagger hat(c)$を行列で書きなさい。
    $ hat(c) = mat(0, 1; 0, 0) $],
    [(2)　$hat(c)^dagger |1 chevron.r = 0$、$hat(c) |1 chevron.r = |0 chevron.r$を示しなさい。],
    [(3)　2~つの状態で、$hat(c)_1^dagger hat(c)_2^dagger |0 chevron.r$の大きさの2#sym.wj;乗が1であることを、反交換関係だけで示しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  ディラック場のハミルトニアンを導きます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　止まった粒子$u(bold(0), +) = sqrt(2 m) (1, 0, 0, 0)^upright(T)$について、$v(bold(0), +) = C u(bold(0), +)^*$を求め、$beta m v = -m v$を確かめなさい（$C$は#box[第50巻]#sym.wj;#box[第7節]の行列）。],
    [(2)　ステップ4の計算をたどり、$hat(b)^dagger hat(b)$の項の係数が$E_p$、$hat(d) hat(d)^dagger$の項の係数が$-E_p$になることを示しなさい（$u^dagger u = v^dagger v = 2 E_p$を使います）。],
    [(3)　ステップ6の$integral hat(psi)^dagger hat(psi) dif^3 x = sum (hat(b)^dagger hat(b) + hat(d) hat(d)^dagger)$を、(2)と同じように示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  交換関係と反交換関係をくらべます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$[hat(d), hat(d)^dagger] = 1$のとき、$hat(H) = -E_p hat(d) hat(d)^dagger$の状態$(hat(d)^dagger)^n |0 chevron.r$のエネルギーを求め、下限がないことを示しなさい（定数は差し引きません）。],
    [(2)　${hat(d), hat(d)^dagger} = 1$のとき、同じ$hat(H)$の固有値をすべて求めなさい。また、(1)とくらべて、スピン$1 slash 2$の粒子がフェルミ粒子になる理由を説明しなさい。],
    [(3)　質量0.511~MeVの電子と陽電子がそれぞれ運動量$bold(p)$と$-bold(p)$をもつとします。#h(1.2pt)$abs(bold(p)) = 0.50$~MeVのときのエネルギーを求めなさい。],
  )
]

#deepdive[
  スピンと統計の関係は、1939年のフィールツと1940年のパウリが、任意のスピンの自由な場について、相対論的な場の量子論から導きました。

  スピンが半整数の場を交換関係で量子化すると、この節のようにエネルギーに下限がなくなります。逆に、スピンが整数の場を反交換関係で量子化すると、離れた2#sym.wj;点で測る量どうしが交換せず、光より速く影響が伝わることになってしまいます。

  電子の場と電磁場をあわせて量子化した量子電磁力学で、電子と陽電子が光子を出し入れする反応を計算する方法は、#box[第57巻]#sym.wj;#box[第8節]「ファインマン図」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([反交換関係から、粒子の数が0か1に限られることと、入れかえで反対称になることを示せる], [ステップ1・2、定義（反交換関係）、よくある誤解、確認問題6.1]),
  ([ディラック場を反交換関係で量子化し、電子と陽電子がどちらも正のエネルギーの粒子として現れることを示せる], [ステップ3・4・6、定理、図6.2、式を読む（1~つめ）、#study-ref("read-6")[解説例「電子と陽電子の対の状態」]、手が止まりやすいところ、確認問題6.2]),
  ([交換関係ではエネルギーに下限がなくなることを示し、スピン$1 slash 2$の粒子がフェルミ粒子になる理由を説明できる], [ステップ5、図6.1、式を読む（2~つめ）、確認問題6.3]),
)

#nextsec([第7節　経路積分])[
  量子力学の時間発展を、粒子が通りうるすべての道についての和として書きなおします。作用が停留する道の近くでは振幅が強め合います。この道が古典力学の軌道です。
]
]
