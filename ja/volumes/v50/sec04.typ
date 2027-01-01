#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：止まった粒子の4つの解。E = +m に上向き・下向きのスピンの2つ、E = −m に2つ。
// 成分の列ベクトルを横に添える。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, -2.2), (0, 2.3), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$E$])
  line((-0.08, 0), (0.08, 0), stroke: 0.5pt + c.sub)
  content((-0.12, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  for (yv, col, nm) in ((1.4, c.blue, [$E = m$]), (-1.4, c.red, [$E = -m$])) {
    line((0.5, yv), (5.6, yv), stroke: 1.2pt + col)
    content((-0.12, yv), anchor: "east", lab(size: 8pt, fill: col)[#nm])
  }
  let st(xc, yv, up, col, vec) = {
    if up { arr((xc, yv - 0.05), (xc, yv + 0.5), color: col, w: 1.1pt, s: 0.5) } else { arr((xc, yv + 0.5), (xc, yv - 0.05), color: col, w: 1.1pt, s: 0.5) }
    content((xc + 0.25, yv + 0.25), anchor: "west", lab(size: 7.5pt)[#vec])
  }
  st(1.1, 1.4, true, c.blue, [$(1, 0, 0, 0)$])
  st(3.5, 1.4, false, c.blue, [$(0, 1, 0, 0)$])
  st(1.1, -1.4, true, c.red, [$(0, 0, 1, 0)$])
  st(3.5, -1.4, false, c.red, [$(0, 0, 0, 1)$])
  content((5.7, 1.4), anchor: "west", lab(size: 8pt, fill: c.blue)[正のエネルギー])
  content((5.7, -1.4), anchor: "west", lab(size: 8pt, fill: c.red)[負のエネルギー])
  line((0.35, 1.25), (0.35, -1.25), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.42, -0.2), anchor: "west", lab(size: 7.5pt)[$2 m$])
})

// 図4.2：正のエネルギーのディラックスピノルの、下の2~成分と上の2~成分の大きさの比 |χ|/|φ| = p/(E + m)（青）。
// 遅いときの近似 p/(2m) = v/2（橙の破線）。p が大きいと 1 に近づく。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 3.0
  xy-axes(x0: 0, x1: 6.2, y0: 0, y1: 1.12, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5, 6), yt: (0.5, 1), xl: [$p slash m$], yl: [$abs(chi) slash abs(phi)$])
  line((0, 1 * sy), (6.1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(u => u / (calc.sqrt(1 + u * u) + 1), 0, 6.1, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
  fplot(u => u / 2, 0, 2.1, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((4.2 * sx, 0.76 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$p slash (E + m)$])
  content((2.15 * sx, 1.05 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$p slash (2 m)$])
})

#opener(no: 4, title: [ディラック方程式の解], subtitle: [4~つの成分は、スピンの向きとエネルギーの符号])

#goals(time: [80〜100#sym.wj;分],
  [止まった粒子の解を求め、4~つの解が、正と負のエネルギーと、スピンの上と下にあたることを説明できる],
  [動く粒子の平面波の解（#strong[ディラックスピノル]）を求め、下の2~成分の大きさが速さとともに増えることを示せる],
  [軌道角運動量だけではハミルトニアン演算子と交換せず、スピンを足した全角運動量が保存することを示し、ディラック方程式がスピン$1 slash 2$の粒子を表すことを説明できる],
)

#prereq[#box[第3節]（ディラック方程式、ディラック表示）、#box[第42巻]#sym.wj;#box[第1・2節]（スピン、パウリ行列、$epsilon_(i j k)$）、#box[第41巻]#sym.wj;#box[第2節]（角運動量演算子と交換関係）、#box[第40巻]#sym.wj;#box[第7・8節]（正準交換関係、ハイゼンベルクの運動方程式と保存量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]で作ったディラック方程式は、4~つの成分をもつ波動関数の方程式でした。4~つの成分は何を表しているのでしょうか。

まず、平面波の解を求めて4つの成分の意味を調べます。次に、軌道角運動量に何を加えると保存するかを調べて、ディラック方程式がスピン$1 slash 2$の粒子を表すことを示します。

#recall(src: [#box[第3節]、#box[第42巻]#sym.wj;#box[第1・2節]、#box[第41巻]#sym.wj;#box[第2節]、#box[第40巻]#sym.wj;#box[第7・8節]])[
  - ディラック方程式（#box[第3節]）：自然単位系で$ii partial_t psi = hat(H) psi$、$hat(H) = bold(alpha) dot bold(p) + beta m$で、ディラック表示では、2#sym.wj;行2#sym.wj;列のブロックで
    $ beta = mat(I, 0; 0, -I), quad alpha_i = mat(0, sigma_i; sigma_i, 0) $
    です（$I$は単位行列、$sigma_i$はパウリ行列）。
  - スピンとパウリ行列（#box[第42巻]#sym.wj;#box[第1・2節]）：スピン$1 slash 2$の演算子は$hat(bold(S)) = bold(sigma) slash 2$（$ℏ = 1$）で、$sigma_z$の固有ベクトル$(1, 0)^upright(T)$、$(0, 1)^upright(T)$が上向きと下向きのスピンです。$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$で、とくに$(bold(sigma) dot bold(a))^2 = a^2 I$です。$epsilon_(i j k)$は、$i j k$が$x y z$を順にずらした並びなら$1$、2~つを入れかえた並びなら$-1$、ほかは$0$です。積の中に同じ添字が2~回出たら、その添字について$x$、$y$、$z$で足します。
  - 角運動量（#box[第41巻]#sym.wj;#box[第2節]）と正準交換関係（#box[第40巻]#sym.wj;#box[第7節]）：$hat(bold(L)) = hat(bold(r)) times hat(bold(p))$、成分では$hat(L)_k = epsilon_(k a b) hat(x)_a hat(p)_b$で、$[hat(x)_a, hat(p)_b] = ii delta_(a b)$（$ℏ = 1$）です。
  - 保存量（#box[第40巻]#sym.wj;#box[第8節]）：ハイゼンベルクの運動方程式は$upright(d) hat(A) slash upright(d) t = ii [hat(H), hat(A)]$（$ℏ = 1$）で、$hat(H)$と交換する演算子の表す量は保存します。
]

#part[止まった粒子]

#step(1, [$bold(p) = 0$の解])[
  運動量が0なら$hat(H) = beta m$です。$psi = u ee^(-ii E t)$とおくと、$beta m u = E u$で、$beta$は対角に$1, 1, -1, -1$が並んだ行列なので
  $ E = m : u = (1, 0, 0, 0)^upright(T), (0, 1, 0, 0)^upright(T), quad E = -m : u = (0, 0, 1, 0)^upright(T), (0, 0, 0, 1)^upright(T) $
  です。正のエネルギーの解が2~つ、負のエネルギーの解が2~つあります（図4.1）。
]

#step(2, [スピンの演算子])[
  パウリ行列を対角のブロックに2~つ並べた4#sym.wj;行4#sym.wj;列の行列
  $ Sigma_k = mat(sigma_k, 0; 0, sigma_k) quad (k = x, y, z) $
  を考えます。$Sigma_k$は$beta$と交換するので、止まった粒子の$hat(H) = beta m$とも交換します。$Sigma_z$は対角に$1, -1, 1, -1$が並ぶので、ステップ1の4~つの解は$Sigma_z$の固有値$+1, -1, +1, -1$の固有ベクトルです。

  $hat(bold(S)) = bold(Sigma) slash 2$は、#box[第42巻]のスピンの演算子と同じ交換関係を満たし（確認問題4.1）、固有値は$plus.minus 1 slash 2$です。

  止まった粒子の4~つの解は、正と負のエネルギーのそれぞれに、スピンが上向き（$s_z = +1 slash 2$）と下向き（$s_z = -1 slash 2$）の2~つずつです。
]

#zu("4.1", fig41, [止まった粒子のディラック方程式の4~つの解（列ベクトルを横に書いた）。正のエネルギー$E = m$（青）と負のエネルギー$E = -m$（赤）に、スピンが上向きと下向きの解が1~つずつある。])

#part[動く粒子]

#step(3, [平面波の解])[
  $psi = u ee^(ii (bold(p) dot bold(x) - E t))$とおき、$u$を上の2~成分$phi$と下の2~成分$chi$に分けます。$hat(H) u = E u$をブロックで書くと
  $ m phi + bold(sigma) dot bold(p) thin chi = E phi, quad bold(sigma) dot bold(p) thin phi - m chi = E chi $
  つまり
  $ (E - m) phi = bold(sigma) dot bold(p) thin chi, quad (E + m) chi = bold(sigma) dot bold(p) thin phi $
  です。2~つめの式に$bold(sigma) dot bold(p)$をかけ、$(bold(sigma) dot bold(p))^2 = p^2 I$を使って1~つめの式に入れると、$(E - m)(E + m) phi = p^2 phi$なので、$E^2 = p^2 + m^2$です。$E = plus.minus E_p$（$E_p = sqrt(p^2 + m^2)$）で、それぞれに2~つずつ解があります。
]

#step(4, [正のエネルギーの解])[
  $E = E_p$では、2~つめの式から
  $ chi = (bold(sigma) dot bold(p)) / (E_p + m) phi $
  と書けます。$E_p + m$は正なので、分母は0になりません。上の2~成分$phi$を独立に2つ選べば、下の2~成分$chi$もそれぞれ決まります。ここでは次の定義に示す$phi_+$と$phi_-$を選びます。

  大きさの係数$N$は、$u^dagger u = 2 E_p$となるように決めます（動く粒子の密度は長さの縮みで$E_p$に比例するので、それに合わせます）。

  $(bold(sigma) dot bold(p))^2 = p^2 I$から
  $ u^dagger u = N^2 (1 + p^2 / (E_p + m)^2) = N^2 (2 E_p) / (E_p + m) $
  です。右辺を$2E_p$と等しくして、正の根を選ぶと$N = sqrt(E_p + m)$です。
]

#definition(title: [定義　ディラックスピノル])[
  正のエネルギー$E_p = sqrt(p^2 + m^2)$の平面波の解$psi = u(bold(p), s) ee^(ii (bold(p) dot bold(x) - E_p t))$の、4~つの成分の列ベクトル
  $ u(bold(p), s) = sqrt(E_p + m) mat(phi_s; (bold(sigma) dot bold(p)) phi_s slash (E_p + m)), quad phi_+ = mat(1; 0), quad phi_- = mat(0; 1) $
  を、#strong[ディラックスピノル]（Dirac spinor）と呼びます。大きさは$u^dagger u = 2 E_p$に決めています。
]

#readeq[
  - #strong[意味]：上の2~成分$phi_s$は、#box[第42巻]のスピンの状態と同じ形です。下の2~成分は、運動によって生じた部分です。
  - #strong[大きさ]：下と上の大きさの比は$|bold(p)| slash (E_p + m)$です。遅い粒子では$p slash (2 m) = v slash 2$で小さく、光に近い速さでは1に近づきます（図4.2）。
  - #strong[負のエネルギー]：$E = -E_p$では、1~つめの式から$phi = -bold(sigma) dot bold(p) thin chi slash (E_p + m)$で、下の2~成分$chi$が大きい解です。$bold(p) -> 0$で、ステップ1の下の2~つの解に戻ります。
]

#zu("4.2", fig42, [正のエネルギーのディラックスピノルの、下の2~成分と上の2~成分の大きさの比$|bold(p)| slash (E + m)$（青）。遅いときは$p slash (2 m) = v slash 2$（橙の破線）に近く、速いと1に近づく。])

#example("read-3",split:false,title: [原子の中の電子と、速い電子])[
  水素原子の電子の速さは$v approx alpha = 1 slash 137$（#box[第1節]）なので、下の2~成分の大きさは上の$v slash 2 approx 3.6 times 10^(-3)$~倍で、ほとんど上の2~成分だけです。

  一方、運動量$p = 1.0$~MeVの電子（$m = 0.511$~MeV）では$E_p = sqrt(1.0^2 + 0.511^2) = 1.12$~MeVで
  $ (|bold(p)|) / (E_p + m) = 1.0 / (1.12 + 0.511) approx 0.61 $
  です。下の2~成分の大きさは上の約6割もあるので、下の成分を無視できません。
]

#part[スピンと全角運動量]

#step(5, [軌道角運動量は保存しない])[
  力を受けない粒子でも、ディラック方程式では軌道角運動量$hat(bold(L))$は保存しません。$[hat(p)_j, hat(x)_a] = -ii delta_(j a)$から
  $ [hat(p)_j, hat(L)_k] = epsilon_(k a b) [hat(p)_j, hat(x)_a] hat(p)_b = -ii epsilon_(k j b) hat(p)_b $
  です（$hat(p)$どうしは交換します）。$alpha_j$と$beta$は$hat(bold(L))$と交換するので
  $ [hat(H), hat(L)_k] = alpha_j [hat(p)_j, hat(L)_k] = -ii epsilon_(k j b) alpha_j hat(p)_b = -ii (bold(alpha) times hat(bold(p)))_k $
  となり、一般には0になりません。自由粒子のシュレディンガー方程式では、$[hat(p)^2, hat(bold(L))] = 0$なので軌道角運動量は保存します。
]

#step(6, [スピンを足すと保存する])[
  ブロックのかけ算で
  $ alpha_j Sigma_k - Sigma_k alpha_j = mat(0, [sigma_j, sigma_k]; [sigma_j, sigma_k], 0) = 2 ii epsilon_(j k l) alpha_l $
  です。$beta$の対角ブロックは$I$と$-I$なので、どちらも$sigma_k$と交換します。したがって$[beta,Sigma_k]=0$です。運動量の項だけが残り、
  $ [hat(H), Sigma_k] = hat(p)_j [alpha_j, Sigma_k] = 2 ii epsilon_(j k l) alpha_l hat(p)_j = 2 ii (bold(alpha) times hat(bold(p)))_k $
  です（$epsilon_(j k l) = epsilon_(k l j)$）。したがって$[hat(H), Sigma_k slash 2] = ii (bold(alpha) times hat(bold(p)))_k$で、ステップ5の$[hat(H), hat(L)_k]$とちょうど打ち消し合います。
]

#theorem(title: [定理　全角運動量の保存])[
  力を受けない粒子のディラック方程式で、軌道角運動量とスピンの和
  $ hat(bold(J)) = hat(bold(L)) + hat(bold(S)), quad hat(bold(S)) = 1 / 2 bold(Sigma) $
  はハミルトニアン演算子と交換し、保存します。$hat(bold(L))$と$hat(bold(S))$は、それぞれ別々には保存しません。
]

#readeq[
  - #strong[意味]：角運動量が保存するためには、粒子は軌道角運動量のほかに、スピンの角運動量$hat(bold(S))$をもっていなければなりません。$hat(S)^2 = (3 slash 4) I$の$3 slash 4$は$s (s + 1)$で、$s = 1 slash 2$にあたります。スピンは手で入れたのではなく、方程式から出てきました。
  - #strong[確かめ]：止まった粒子では$bold(p) = 0$なので、$bold(alpha) times bold(p)$も0です。ステップ2で見たように、スピン$hat(bold(S))$だけでも保存します。
]

#stuck[
  #qa(
    [動いている粒子では、スピンの$z$#sym.wj;成分$Sigma_z slash 2$は保存しないのですか。],
    [$bold(p)$が$z$#sym.wj;軸に平行でなければ、保存しません。保存するのは、運動の向きのスピンの成分$bold(Sigma) dot bold(p) slash (2 abs(bold(p)))$です。ステップ6から$[hat(H), bold(Sigma) dot bold(p)] = 2 ii (bold(alpha) times bold(p)) dot bold(p) = 0$だからです。運動の向きのスピンの成分をヘリシティ（helicity）と呼び、動く粒子の2~つのスピンの状態は、ヘリシティ$plus.minus 1 slash 2$で区別できます。],
  )
]

#misread[
  「ディラック方程式の4~つの成分は、電子のスピンの状態が4~通りあることを表す」は誤りです。スピン$1 slash 2$の状態は上向きと下向きの2~通りで、もう1~つの2は、正と負のエネルギーの区別です。

  止まった粒子では、上の2~成分が正のエネルギー、下の2~成分が負のエネルギーの、スピンの上下にあたります（図4.1）。
]

#summary[4~つの成分の自由度は、正と負のエネルギーと、スピンの上と下です。\ 保存するのは$hat(bold(L)) + bold(Sigma) slash 2$で、ディラック方程式はスピン$1 slash 2$の粒子を表します。]

#exercise("E4-0", [下の成分から運動量を求める],kind:[例題])[
自然単位系で、質量$m>0$の自由な粒子が正のエネルギーをもち、$z$#sym.wj;軸の正の向きに進みます。ディラック表示でスピノルは$(1,0,1 slash 3,0)^upright(T)$に比例します。

$E slash m$と$p slash m$を求め、$u^dagger u=2E$となる正の比例係数を決めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  止まった粒子とスピンを調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(p) = 0$のディラック方程式の解を4~つ求め、それぞれのエネルギーを答えなさい。],
    [(2)　$Sigma_z$が$beta$と交換することを示し、(1)の4~つの解の$Sigma_z$の固有値を答えなさい。],
    [(3)　$hat(S)_k = Sigma_k slash 2$が$[hat(S)_x, hat(S)_y] = ii hat(S)_z$と$hat(S)_x^2 + hat(S)_y^2 + hat(S)_z^2 = (3 slash 4) I$を満たすことを示しなさい。],
  )
]

#pagebreak(weak:true)
#exercise("s4.2", [4.2])[
  動く粒子の解を調べます（自然単位系。電子の質量は$m = 0.511$~MeV）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3の2~つの式から、$(bold(sigma) dot bold(p))^2 = p^2 I$を使って$E^2 = p^2 + m^2$を導きなさい。],
    [(2)　$bold(p) = (0, 0, p)$、$phi = (0, 1)^upright(T)$のディラックスピノル$u$を4~つの成分で書き、$hat(H) u = E_p u$を確かめなさい。],
    [(3)　運動エネルギーが10~keVの電子と10~MeVの電子で、下と上の2~成分の大きさの比$|bold(p)| slash (E + m)$を求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  角運動量の保存を、$z$#sym.wj;成分で確かめます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(p)_x, hat(L)_z] = -ii hat(p)_y$、$[hat(p)_y, hat(L)_z] = ii hat(p)_x$を示し、$[hat(H), hat(L)_z] = -ii (alpha_x hat(p)_y - alpha_y hat(p)_x)$を導きなさい。],
    [(2)　ブロックのかけ算で$[alpha_x, Sigma_z] = -2 ii alpha_y$、$[alpha_y, Sigma_z] = 2 ii alpha_x$を示し、$[hat(H), hat(L)_z + Sigma_z slash 2] = 0$を確かめなさい。],
    [(3)　$bold(p)$が$z$#sym.wj;軸に平行なとき、$Sigma_z$が$hat(H)$と交換することを示しなさい。$phi_+$と$phi_-$のディラックスピノルの$Sigma_z$の固有値はいくらですか。],
  )
]

#deepdive[
  ステップ6から、ディラック方程式で$hat(bold(L)) + bold(Sigma) slash 2$が保存することは、方程式が回転に対して形を変えないこと（#box[第3節]の手が止まりやすいところ）と結びついています。

  保存する量と対称性のこのつながりは、ネーターの定理の量子力学版です。原子のように中心力がある場合も、$hat(bold(J))$は保存し、エネルギーの準位は$j$で区別されます。

  水素原子のディラック方程式は厳密に解けて、エネルギーは$n$と$j$だけで決まります（この巻では解きません）。

  水素原子の準位の細かい分かれ方は、#box[第6節]と#box[第55巻]#sym.wj;#box[第1節]「微細構造」で、摂動として扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([止まった粒子の4~つの解を求め、エネルギーとスピンの向きとの対応を説明できる], [ステップ1・2、図4.1、よくある誤解、確認問題4.1]),
  ([ディラックスピノルを求め、下の2~成分の大きさが速さとともに増えることを示せる], [ステップ3・4、定義（ディラックスピノル）、式を読む（定義のあと）、図4.2、#study-ref("read-3")[解説例「原子の中の電子と、速い電子」]、確認問題4.2]),
  ([スピンを足した全角運動量が保存することを示し、スピン$1 slash 2$を説明できる], [ステップ5・6、定理（全角運動量の保存）、式を読む（定理のあと）、手が止まりやすいところ、確認問題4.3]),
)

#nextsec([第5節　電磁場との結合])[
  電磁場の中のディラック方程式を作ります。非相対論の極限にすると、スピンの磁気モーメントが自然に出てきて、そのg因子が2になることがわかります。
]
]
