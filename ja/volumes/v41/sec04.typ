#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：球面調和関数の絶対値の2乗 |Y_lm|²の θ による変化を、z軸を含む面で描いたもの（原点からの距離が値。
// 各図でいちばん大きい値をそろえた）。z軸のまわりには回しても同じ形。
// (0,0)：1、(1,0)：cos²θ、(1,±1)：sin²θ、(2,0)：(3cos²θ − 1)²/4、(2,±1)：4sin²θcos²θ、(2,±2)：sin⁴θ。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rr = 0.72
  let panels = (
    (0, 0, t => 1.0, [$l = 0, m = 0$]),
    (2.3, 0, t => calc.pow(calc.cos(t), 2), [$l = 1, m = 0$]),
    (4.6, 0, t => calc.pow(calc.sin(t), 2), [$l = 1, m = plus.minus 1$]),
    (0, -2.3, t => calc.pow(3 * calc.pow(calc.cos(t), 2) - 1, 2) / 4, [$l = 2, m = 0$]),
    (2.3, -2.3, t => 4 * calc.pow(calc.sin(t) * calc.cos(t), 2), [$l = 2, m = plus.minus 1$]),
    (4.6, -2.3, t => calc.pow(calc.sin(t), 4), [$l = 2, m = plus.minus 2$]),
  )
  for (cx, cy, f, t) in panels {
    line((cx, cy - 0.85), (cx, cy + 0.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    curve(th => (cx + rr * f(th) * calc.sin(th), cy + rr * f(th) * calc.cos(th)), 0, 2 * calc.pi, n: 160, close: true, fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((cx, cy - 0.95), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.05, 0.92), anchor: "south-west", lab(size: 8pt)[$z$])
})

// 図4.2：x y平面（θ = π/2）での角度の分布（方位角 φ による変化。原点からの距離が値）。
// |Y_{1,±1}|²は φ によらない輪。実数の組み合わせp_x ∝ x/rはcos²φ、p_y ∝ y/rはsin²φ で、軸の向きに伸びる。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rr = 0.75
  let panels = (
    (0, t => 1.0, [$|Y_(1, plus.minus 1)|^2$]),
    (2.5, t => calc.pow(calc.cos(t), 2), [$|p_x|^2$]),
    (5.0, t => calc.pow(calc.sin(t), 2), [$|p_y|^2$]),
  )
  for (cx, f, t) in panels {
    line((cx - 0.95, 0), (cx + 0.95, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((cx, -0.9), (cx, 0.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    curve(p => (cx + rr * f(p) * calc.cos(p), rr * f(p) * calc.sin(p)), 0, 2 * calc.pi, n: 160, close: true, fill: c.orange-l, stroke: 0.8pt + c.orange)
    content((cx, -1.0), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.98, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 0.95), anchor: "south", lab(size: 8pt)[$y$])
})

#opener(no: 4, title: [軌道角運動量の固有関数], subtitle: [$hat(L)^2$と$hat(L)_z$の同時固有関数は、球面調和関数だった])

#goals(time: [70〜90分],
  [角運動量の演算子を、球座標の角$theta$、$phi$の微分で書ける],
  [#strong[軌道角運動量の固有関数]が球面調和関数$Y_(l m)$になることを示し、いちばん上の$m = l$から$hat(L)_-$で作れる],
  [$Y_(l m)$のパリティと、$l$が整数に限られる理由を説明し、角度の分布を読める],
)

#prereq[第3節（昇降演算子、角運動量の固有値）、第2節（$hat(L)_z = -ii ℏ partial slash partial phi$）、第27巻第1節（球面調和関数）、第39巻第4節・第40巻第2節（パリティ）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、交換関係だけから、角運動量の固有値を求めました。けれども、固有状態が空間のどんな関数なのかは、まだわかっていません。

電子がどの向きに見つかりやすいかを知るには、角度に応じて波動関数がどう変わるかを調べます。位置と運動量から作る角運動量$bold(r) times bold(p)$を#strong[軌道角運動量]（orbital angular momentum）と呼びます。

この節では、演算子を球座標で表し、固有関数として第27巻で扱った球面調和関数を導きます。

#recall(src: [第2節、第3節、第27巻第1節、第39巻第4節、第40巻第2節])[
  - 角運動量（第2節・第3節）：$hat(L)_z = -ii ℏ partial slash partial phi$です。昇降演算子$hat(L)_plus.minus = hat(L)_x plus.minus ii hat(L)_y$と$hat(L)^2$について、次が成り立ちます。
    $ hat(L)_plus.minus |l, m chevron.r = ℏ sqrt((l minus.plus m)(l plus.minus m + 1)) |l, m plus.minus 1 chevron.r, quad hat(L)^2 = hat(L)_- hat(L)_+ + hat(L)_z^2 + ℏ hat(L)_z $
  - 球面調和関数（第27巻第1節）：$Y_(l m)$（$l = 0, 1, 2, dots$、$m = -l, dots, l$）は
    $ 1 / (sin theta) partial / (partial theta) (sin theta (partial Y) / (partial theta)) + 1 / (sin^2 theta) (partial^2 Y) / (partial phi^2) = -l (l + 1) Y $
    を満たし、$phi$には$ee^(ii m phi)$の形でよります。球面の上で正規直交で、$Y_(0 0) = 1 slash sqrt(4 pi)$、$Y_(1 0) = sqrt(3 slash (4 pi)) cos theta$、$Y_(1, plus.minus 1) = minus.plus sqrt(3 slash (8 pi)) sin theta thin ee^(plus.minus ii phi)$です。
  - パリティ（第39巻第4節、第40巻第2節）：$hat(P) phi(x) = phi(-x)$の固有値は偶関数の$+1$と奇関数の$-1$で、$hat(P) hat(x) = -hat(x) hat(P)$、$hat(P) hat(p) = -hat(p) hat(P)$でした。3~次元では$hat(P) psi(bold(r)) = psi(-bold(r))$で、位置と運動量のどの成分も符号が変わります。
]

#part[角運動量を球座標で書く]

#step(1, [1階の微分は、座標の関数にかけた結果で決まる])[
  角運動量の成分のように、1階の微分だけでできた演算子を$hat(D)$とします（たとえば$hat(L)_x = -ii ℏ (y partial slash partial z - z partial slash partial y)$）。球座標の関数$f(r, theta, phi)$にかけると、連鎖律から
  $ hat(D) f = (hat(D) r) (partial f) / (partial r) + (hat(D) theta) (partial f) / (partial theta) + (hat(D) phi) (partial f) / (partial phi) $
  です。$hat(D)$の形は、3~つの座標$r$、$theta$、$phi$にかけた結果で決まります。角運動量の成分はどれも$r$の関数にかけると0なので（第2節）、$hat(D) r = 0$で、$r$の微分は出てきません。

  角運動量は、角$theta$と$phi$だけを微分する演算子です。
]

#step(2, [$theta$と$phi$にかけた結果])[
  $hat(L)_x$、$hat(L)_y$を$x$、$y$、$z$にかけると、位置表示の式から
  $ hat(L)_x x = 0, quad hat(L)_x y = ii ℏ z, quad hat(L)_x z = -ii ℏ y, quad hat(L)_y x = -ii ℏ z, quad hat(L)_y y = 0, quad hat(L)_y z = ii ℏ x $
  です。昇降演算子では、$hat(L)_plus.minus z = minus.plus ℏ (x plus.minus ii y)$、$hat(L)_plus.minus x = plus.minus ℏ z$、$hat(L)_plus.minus y = ii ℏ z$です。$cos theta = z slash r$には$r$が割り算で入っていますが、$hat(L)_plus.minus r = 0$なので
  $ hat(L)_plus.minus (cos theta) = (hat(L)_plus.minus z) / r = minus.plus ℏ sin theta thin ee^(plus.minus ii phi), quad hat(L)_plus.minus theta = plus.minus ℏ ee^(plus.minus ii phi) $
  です（$x plus.minus ii y = r sin theta thin ee^(plus.minus ii phi)$、左辺は$-sin theta thin hat(L)_plus.minus theta$）。$tan phi = y slash x$には、商の微分と同じ形で
  $ hat(L)_plus.minus (y / x) = (hat(L)_plus.minus y) / x - (y hat(L)_plus.minus x) / x^2 = (ii ℏ z (x plus.minus ii y)) / x^2 $
  です。左辺は$hat(L)_plus.minus phi slash cos^2 phi$で、$x^2 = r^2 sin^2 theta cos^2 phi$なので、$hat(L)_plus.minus phi = ii ℏ cot theta thin ee^(plus.minus ii phi)$です。
]

#step(3, [昇降演算子と$hat(L)^2$の微分の形])[
  ステップ1の式に、ステップ2の結果を入れると
  $ hat(L)_plus.minus = ℏ ee^(plus.minus ii phi) (plus.minus partial / (partial theta) + ii cot theta partial / (partial phi)) $
  です。これと$hat(L)_z = -ii ℏ partial slash partial phi$を、第3節の式
  $ hat(L)^2 = hat(L)_- hat(L)_+ + hat(L)_z^2 + ℏ hat(L)_z $
  に入れて計算すると（確認問題4.1）
  $ hat(L)^2 = -ℏ^2 (1 / (sin theta) partial / (partial theta) (sin theta partial / (partial theta)) + 1 / (sin^2 theta) partial^2 / (partial phi^2)) $
  です。かっこの中は、球面調和関数の式の左辺と同じ形です。
]

#part[固有関数は球面調和関数]

#step(4, [$hat(L)^2$と$hat(L)_z$の固有関数])[
  球面調和関数の式は、ステップ3の式で$hat(L)^2 Y_(l m) = ℏ^2 l (l + 1) Y_(l m)$と書けます。また、$Y_(l m)$は$phi$に$ee^(ii m phi)$の形でよるので、$hat(L)_z Y_(l m) = m ℏ Y_(l m)$です。

  球面調和関数は、$hat(L)^2$と$hat(L)_z$の同時固有関数で、固有値は第3節で求めたものです。
]

#definition(title: [定義　軌道角運動量の固有関数])[
  軌道角運動量の$hat(L)^2$と$hat(L)_z$の同時固有関数を、#strong[軌道角運動量の固有関数]と呼びます。

  角$theta$、$phi$の関数として、球面調和関数$Y_(l m) (theta, phi)$です。
  $ hat(L)^2 Y_(l m) = ℏ^2 l (l + 1) Y_(l m), quad hat(L)_z Y_(l m) = m ℏ Y_(l m) quad (l = 0, 1, 2, dots, quad m = -l, dots, l) $
]

#zu("4.1", fig41, [球面調和関数の$|Y_(l m)|^2$を、$z$軸（破線）を含む面で描いたもの。原点からの距離が値で、図ごとにいちばん大きい値をそろえた。$z$軸のまわりに回した形が、実際の分布。])

#step(5, [いちばん上から作る])[
  $m = l$の関数を$Theta(theta) ee^(ii l phi)$とおくと、$hat(L)_+ Y = 0$は、ステップ3の式から
  $ ℏ ee^(ii (l + 1) phi) ((dif Theta) / (dif theta) - l cot theta thin Theta) = 0 $
  です（$partial slash partial phi$は$ii l$をかけるのと同じ）。$Theta' slash Theta = l cos theta slash sin theta$を積分すると、$Theta = C sin^l theta$です。いちばん上の関数は$sin^l theta thin ee^(ii l phi)$に比例し、ここに$hat(L)_-$をくり返しかけると、残りの$Y_(l m)$がすべて作れます（#study-ref("read-4")[解説例「$l = 1$の固有関数を、上から作る」]）。
]

#step(6, [$l$は整数に限られる])[
  交換関係だけからは$l = 1 slash 2$なども許されました。けれども、$l = 1 slash 2$のいちばん上の関数$sin^(1 slash 2) theta thin ee^(ii phi slash 2)$は、$phi$を1~周すると符号が変わり、空間の1点で値が1~つに決まりません。

  軌道角運動量では、$l$は$0, 1, 2, dots$の整数だけです。第2節で$m$が整数になったことと同じ理由です。
]

#example("read-4",split:false,title: [$l = 1$の固有関数を、上から作る])[
  ステップ5から、$Y_(1 1) = C sin theta thin ee^(ii phi)$です。球面の上の面積の要素$dif Omega = sin theta dif theta dif phi$で規格化すると
  $ integral |Y_(1 1)|^2 dif Omega = 2 pi |C|^2 integral_0^pi sin^3 theta dif theta = 2 pi |C|^2 times 4 / 3 = 1 $
  から$|C| = sqrt(3 slash (8 pi))$で、第27巻と同じく$C = -sqrt(3 slash (8 pi))$と選びます。$hat(L)_-$をかけると
  $ hat(L)_- Y_(1 1) &= ℏ ee^(-ii phi) (-partial / (partial theta) + ii cot theta partial / (partial phi)) (C sin theta thin ee^(ii phi)) \
  &= ℏ ee^(-ii phi) (-C cos theta - C cos theta) ee^(ii phi) = -2 C ℏ cos theta $
  です。これが$ℏ sqrt((1 + 1)(1 - 1 + 1)) Y_(1 0) = sqrt(2) ℏ Y_(1 0)$なので
  $ Y_(1 0) = -sqrt(2) C cos theta = sqrt(3 / (4 pi)) cos theta $
  で、第27巻の$Y_(1 0)$と一致します。もう1回$hat(L)_-$をかけると、$Y_(1, -1) = sqrt(3 slash (8 pi)) sin theta thin ee^(-ii phi)$が出ます（確認問題4.1）。
]

#part[パリティと角度の分布]

#step(7, [$Y_(l m)$のパリティ])[
  空間の反転$bold(r) arrow.r -bold(r)$は、球座標では$theta arrow.r pi - theta$、$phi arrow.r phi + pi$です。いちばん上の関数は、$sin (pi - theta) = sin theta$、$ee^(ii l (phi + pi)) = (-1)^l ee^(ii l phi)$なので、$(-1)^l$~倍になります。

  $hat(bold(L)) = hat(bold(r)) times hat(bold(p))$は反転で$(-1) times (-1) = 1$~倍で変わらないので、$hat(L)_-$をかけてもパリティは変わりません。$Y_(l m)$のパリティは、どれも$(-1)^l$です。
]

#readeq[
  - #strong[名前]：$l = 0, 1, 2, 3$の状態を、s、p、d、fと呼びます（原子の光の線の分類から来た名前）。
  - #strong[形]：$|Y_(l m)|^2$は$phi$によらず、$z$軸のまわりに回しても同じ形です（図4.1）。$l >= 1$なら、$m = plus.minus l$で$x y$平面のまわりに集まり、$m = 0$で$z$軸の向きに伸びます。
]

#step(8, [実数の組み合わせ])[
  $Y_(1, plus.minus 1)$は複素数の値をとりますが、組み合わせると実数の関数が作れます。思い出そうの式から
  $ x / r = sqrt((2 pi) / 3) (Y_(1, -1) - Y_(1 1)), quad y / r = ii sqrt((2 pi) / 3) (Y_(1, -1) + Y_(1 1)) $
  です。$z slash r = sqrt(4 pi slash 3) Y_(1 0)$とあわせた3~つを、$p_x$、$p_y$、$p_z$と呼びます。どれも$l = 1$ですが、$p_x$、$p_y$は$hat(L)_z$の固有関数ではありません（図4.2）。
]

#zu("4.2", fig42, [$x y$平面での角度の分布（原点からの距離が値で、図ごとにいちばん大きい値をそろえた）。$|Y_(1, plus.minus 1)|^2$は方位角によらない輪で、組み合わせた$p_x$、$p_y$は、それぞれ$x$軸、$y$軸の向きに伸びる。])

#stuck[
  #qa(
    [$p_x$も$l = 1$なのに、$hat(L)_z$の固有関数でないのはなぜですか。],
    [$p_x$は、$m = 1$と$m = -1$の固有関数を同じ重みで重ね合わせたものです。$hat(L)^2$の固有値は2~つとも$2 ℏ^2$なので、重ね合わせても$hat(L)^2$の固有関数のままですが、$hat(L)_z$の固有値はちがうので、$hat(L)_z$の固有関数ではなくなります。$L_z$を測ると、$ℏ$と$-ℏ$が半分ずつ出ます。],
  )
]

#misread[
  「$Y_(l m)$の図は、電子の軌道（電子が回る道すじ）の形だ」は誤りです。図4.1は、角度ごとに粒子が見つかる確率の大きさを表したもので、粒子がその線の上を回っているわけではありません。
]

#summary[軌道角運動量の固有関数は、球面調和関数$Y_(l m)$です。\ $l$は整数に限られ、$Y_(l m)$のパリティは$(-1)^l$です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  $hat(L)_plus.minus=ℏ ee^(plus.minus ii phi)(plus.minus partial_theta+ii cot theta thin partial_phi)$と$hat(L)_z=-ii ℏ partial_phi$を使います。$partial_theta$と$partial_phi$はそれぞれの変数による偏微分です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(L)_- hat(L)_+ + hat(L)_z^2 + ℏ hat(L)_z$を計算し、$hat(L)^2$を角度の微分で表しなさい。],
    [(2)　$hat(L)_+ (sin^2 theta thin ee^(2 ii phi)) = 0$と、$hat(L)^2 Y_(1 0) = 2 ℏ^2 Y_(1 0)$を、微分の形で確かめなさい。],
    [(3)　$Y_(1 0)=sqrt(3 slash (4 pi)) cos theta$と$hat(L)_- Y_(1 0) = sqrt(2) ℏ Y_(1, -1)$から$Y_(1, -1)$を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  球面調和関数のパリティと、$l$が整数に限られる理由を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(r) arrow.r -bold(r)$が、球座標では$theta arrow.r pi - theta$、$phi arrow.r phi + pi$になることを示しなさい。],
    [(2)　$Y_(2 0) prop 3 cos^2 theta - 1$と$Y_(2 1) prop sin theta cos theta thin ee^(ii phi)$のパリティを確かめなさい。],
    [(3)　$x y$と$x^2 - y^2$を、$r^2 sin^2 theta$と$phi$の式で書き、どちらも$l = 2$、$m = plus.minus 2$の組み合わせになることを示しなさい。],
    [(4)　$l = 3 slash 2$のいちばん上の関数を書き、$phi$を$2 pi$ふやすと何倍になるかから、軌道角運動量では$l = 3 slash 2$が許されない理由を説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  角度の部分が$(x + z) slash r$に比例する状態を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(x + z) slash r$を$Y_(1 m)$の重ね合わせで書き、粒子がいちばん見つかりやすい向きを答えなさい。],
    [(2)　$L^2$と$L_z$を測ったとき、出る値とその確率を求めなさい。],
    [(3)　実数の波動関数では、角運動量の期待値がどの成分も0になる理由を説明しなさい。],
  )
]

#deepdive[
  $Y_(l m)$は角度の関数です。たとえば$Y_(1 0)$に$r$をかけると$z$に比例し、$r$を変えても角度の分布の形は変わりません。

  ただし、距離ごとの確率を求めるには動径関数も必要です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([角運動量の演算子を、球座標の角の微分で書ける], [ステップ1〜3、確認問題4.1]),
  ([軌道角運動量の固有関数が$Y_(l m)$になることを示し、いちばん上から作れる], [ステップ4・5、定義（軌道角運動量の固有関数）、#study-ref("read-4")[解説例「$l = 1$の固有関数を、上から作る」]、確認問題4.1]),
  ([$Y_(l m)$のパリティと、$l$が整数に限られる理由を説明し、角度の分布を読める], [ステップ6〜8、式を読む、図4.1・4.2、手が止まりやすいところ、よくある誤解、確認問題4.2・4.3]),
)

#nextsec([第5節　中心力と動径方程式])[
  ポテンシャルが原点からの距離だけで決まるとき、波動関数は$Y_(l m)$と、距離だけの関数の積になります。距離の部分が満たす方程式を作ります。
]
]
