#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：p_zの状態（灰色の破線）と、それをy軸（紙面の裏向き）のまわりに β = 60° 回した状態（青）の、
// xz面での角度の分布 |ψ|² ∝ cos²(t − β)（tはz軸からxの向きへ測った角）。回した状態はsinβ p_x + cosβ p_z。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.55
  let bt = calc.pi / 3
  line((-1.9, 0), (1.95, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.9), (0, 1.95), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.0, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 2.0), anchor: "south", lab(size: 8pt)[$z$])
  curve(t => (s * calc.pow(calc.cos(t - bt), 2) * calc.sin(t), s * calc.pow(calc.cos(t - bt), 2) * calc.cos(t)), 0, 2 * calc.pi, n: 160, close: true, stroke: 1.0pt + c.blue, fill: c.blue-l)
  curve(t => (s * calc.pow(calc.cos(t), 2) * calc.sin(t), s * calc.pow(calc.cos(t), 2) * calc.cos(t)), 0, 2 * calc.pi, n: 160, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (1.75 * calc.cos(30deg), 1.75 * calc.sin(30deg)), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dotted"))
  arc((0, 1.75), start: 90deg, stop: 30deg, radius: 1.75, stroke: 0.6pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.4))
  content((1.9 * calc.cos(60deg), 1.9 * calc.sin(60deg)), anchor: "south-west", lab(size: 8pt)[$beta$])
  content((-0.62, 1.62), anchor: "east", lab(size: 8pt, fill: c.sub)[$p_z$])
  content((1.62, 0.32), anchor: "west", lab(size: 8pt, fill: c.blue)[回した状態])
})

// 図10.2：zの向きのベクトルを、2~つの順番で90° ずつ回す。上の段はx軸、y軸の順（z → −y → −y）、
// 下の段はy軸、x軸の順（z → x → x）。斜めから見た座標軸（xは左下、yは右、zは上）。
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ex = (-0.42, -0.36)
  let ey = (0.62, 0)
  let ez = (0, 0.62)
  let tri(o, v) = {
    for (e, t, k) in ((ex, [$x$], 1.62), (ey, [$y$], 1.45), (ez, [$z$], 1.5)) {
      line(o, (o.at(0) + e.at(0) * 1.25, o.at(1) + e.at(1) * 1.25), stroke: 0.5pt + c.sub)
      content((o.at(0) + e.at(0) * k, o.at(1) + e.at(1) * k), lab(size: 8pt)[#t])
    }
    line(o, (o.at(0) + v.at(0) * 1.15, o.at(1) + v.at(1) * 1.15), stroke: 1.4pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  }
  let neg(e) = (-e.at(0), -e.at(1))
  let xs = (0.8, 3.6, 6.4)
  let rows = ((2.4, (ez, neg(ey), neg(ey)), ([$x$軸で$90 degree$], [$y$軸で$90 degree$])), (0.0, (ez, ex, ex), ([$y$軸で$90 degree$], [$x$軸で$90 degree$])))
  for (yy, vs, ts) in rows {
    for i in range(3) {
      tri((xs.at(i), yy), vs.at(i))
    }
    for i in range(2) {
      let x1 = xs.at(i) + 0.95
      let x2 = xs.at(i + 1) - 0.75
      line((x1, yy + 0.25), (x2, yy + 0.25), stroke: 0.6pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.4))
      content(((x1 + x2) / 2, yy + 0.33), anchor: "south", lab(size: 8pt)[#ts.at(i)])
    }
  }
})

#opener(no: 10, title: [回転と角運動量], subtitle: [状態を回す演算子を作り、角運動量を回転の生成子として見直す])

#goals(time: [60〜80分],
  [運動量が平行移動を、角運動量が回転を生み出すことを、#strong[回転演算子]で表せる],
  [回転で$l$は変わらず、$m$が混ざることを、具体的な関数で確かめられる],
  [交換関係と、回転対称性から来る保存と縮退を、回転の言葉で説明できる],
)

#prereq[第2〜#box[5節]（角運動量、球面調和関数、動径方程式）、第2巻第5節（テイラー級数）、第9巻第6節（行列の指数関数）、第14巻第9節（回転の生成子）、第40巻第8節（時間発展演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第14巻第9節では、古典力学で、運動量が平行移動を、角運動量が回転を生み出すことを見ました。

量子力学でも、状態をずらしたり回したりする操作は、演算子で表せます。時間を進める演算子$ee^(-ii hat(H) t slash ℏ)$と同じように、回転は角運動量の指数関数で表されます。

この見方から、角運動量の交換関係の意味と、中心力の問題でエネルギーが$m$によらない理由が見えてきます。

この巻の角運動量の話を、回転という見方でまとめます。

#recall(src: [第2〜#box[5節]、第2巻第5節、第14巻第9節、第40巻第8節])[
  - テイラー級数（第2巻第5節）：$f(x + h) = sum_(n = 0)^infinity f^((n)) (x) h^n slash n!$（剰余が0に近づくとき）です。
  - 回転の生成子（第14巻第9節）：古典力学で、$L_z$が生み出す変換は$delta x = -epsilon y$、$delta y = epsilon x$で、$z$軸のまわりの角$epsilon$の回転です。
  - 時間発展演算子（第40巻第8節）：$hat(U)(t) = ee^(-ii hat(H) t slash ℏ)$はユニタリです。また、$hat(U)(t_1) hat(U)(t_2) = hat(U)(t_1 + t_2)$が成り立ちます。
  - 角運動量（第2〜#box[5節]）：$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$など、$hat(L)_z = -ii ℏ partial slash partial phi$、$hat(L)_z Y_(l m) = m ℏ Y_(l m)$です。$hat(L)^2$はどの成分とも交換します。
]

#part[状態をずらす、回す]

#step(1, [平行移動の演算子])[
  波動関数$psi(x)$の形をそのまま$x$の向きに$a$だけずらすと、$psi(x - a)$になります。テイラー級数で$h = -a$とおくと
  $ psi(x - a) & = sum_(n = 0)^infinity 1 / n! (-a dif / (dif x))^n psi(x) \
  & = sum_(n = 0)^infinity 1 / n! (-(ii a) / ℏ (-ii ℏ dif / (dif x)))^n psi(x) = sum_(n = 0)^infinity 1 / n! (-(ii a hat(p)) / ℏ)^n psi(x) $
  です。右辺は指数関数の級数の形なので、$psi(x - a) = ee^(-ii a hat(p) slash ℏ) psi(x)$と書けます。古典力学と同じく、運動量は平行移動を生み出します。
]

#step(2, [$z$軸のまわりの回転])[
  状態を$z$軸のまわりに角$alpha$だけ回すと、方位角が$phi$の場所には、もとの$phi - alpha$の場所の値が来るので、$psi(r, theta, phi - alpha)$になります。

  方位角についてステップ1と同じ展開をし、$hat(L)_z = -ii ℏ partial slash partial phi$を使うと
  $ psi(r, theta, phi - alpha) = sum_(n = 0)^infinity 1 / n! (-alpha partial / (partial phi))^n psi = ee^(-ii alpha hat(L)_z slash ℏ) psi $
  です。角運動量の$z$成分は、$z$軸のまわりの回転を生み出します。
]

#definition(title: [定義　回転演算子])[
  単位ベクトル$bold(n)$の向きの軸のまわりに、状態を角$alpha$だけ回す演算子
  $ hat(R)_(bold(n)) (alpha) = ee^(-ii alpha bold(n) dot hat(bold(L)) slash ℏ) $
  を、#strong[回転演算子]（rotation operator）と呼びます。$z$軸のまわりでは$hat(R)_z (alpha) = ee^(-ii alpha hat(L)_z slash ℏ)$で、$hat(R)_z (alpha) psi(r, theta, phi) = psi(r, theta, phi - alpha)$です。
]

#readeq[
  - #strong[意味]：時間発展演算子$ee^(-ii hat(H) t slash ℏ)$の$hat(H)$と$t$を、角運動量の成分と角に置きかえた形です。第14巻第9節の生成子の考えの、量子力学での形です。
  - #strong[軸の向き]：$bold(n) dot hat(bold(L))$は、$bold(n)$の向きを$z$軸に選んだ座標での$z$成分です。回す向きは、ステップ2と同じく、$bold(n)$の先から見て反時計回りです。
  - #strong[性質]：$hat(bold(L))$の成分はエルミートなので、第40巻第8節の$hat(U)$と同じ理由で、$hat(R)$はユニタリで、回しても規格化は変わりません。同じ軸のまわりに続けて回すと、角は足されて$hat(R)_(bold(n)) (alpha) hat(R)_(bold(n)) (beta) = hat(R)_(bold(n)) (alpha + beta)$です。
  - #strong[記号]：$hat(R)$は演算子で、動径関数$R(r)$とは別のものです。
]

#part[回すと何が変わるか]

#step(3, [$Y_(l m)$を回す])[
  $hat(L)_z Y_(l m) = m ℏ Y_(l m)$なので、指数関数の級数のどの項でも$hat(L)_z$は$m ℏ$になり
  $ hat(R)_z (alpha) Y_(l m) = ee^(-ii m alpha) Y_(l m) $
  です。$z$軸のまわりに回しても、$Y_(l m)$には位相がかかるだけです。$m$は整数なので、$alpha = 2 pi$では$ee^(-2 pi ii m) = 1$で、1~回転すると元に戻ります。

  ほかの軸のまわりに回すと、$m$は混ざります。しかし、$hat(L)^2$はどの成分とも交換するので$hat(R)$とも交換し、$hat(L)^2 (hat(R) psi) = hat(R) hat(L)^2 psi$です。

  $psi$の$l$が決まっていれば、回した状態も同じ$l$をもちます。回転で混ざるのは、同じ$l$の$2 l + 1$~個の状態どうしです。
]

#example("read-10",split:false,title: [$p_z$の状態を$y$軸のまわりに回す])[
  $p_z$の状態$psi_z = z f(r)$（$f$は$r$だけの関数で、$psi_z$は規格化ずみ）を、$y$軸のまわりに角$beta$だけ回します。

  回したあとの関数の点$bold(r)$での値は、$bold(r)$を逆向きに$beta$だけ回した点での、もとの値です。$y$軸のまわりに$-beta$回すと、$z$座標は$x sin beta + z cos beta$になり、$r$は変わらないので、回した状態は
  $ (x sin beta + z cos beta) f(r) = sin beta thin psi_x + cos beta thin psi_z $
  です。$psi_x = x f(r)$は、$psi_z$を回して作れるので規格化ずみで、$psi_z$と直交します。$psi_x$は$m = 1$と$m = -1$を半分ずつ重ね合わせたもの（第8節の#study-ref("read-8")[解説例「$N = 1$の3~つの状態」]）なので、回したあとで$L_z$を測ると、0が確率$cos^2 beta$、$ℏ$と$-ℏ$がそれぞれ確率$sin^2 beta slash 2$で出ます。

  $beta = 60 degree$なら、$1 slash 4$、$3 slash 8$、$3 slash 8$です。足すと1で、$l = 1$の外には出ません。
]

#zu("10.1", fig101, [$p_z$の状態（灰色の破線）と、それを$y$軸（紙面の裏向き）のまわりに$beta = 60 degree$回した状態（青）の、$x z$面での$|psi|^2$の角度の分布。回した状態は$sin beta thin psi_x + cos beta thin psi_z$で、$m = 0$と$m = plus.minus 1$が混ざっている。])

#part[回転の順番と交換関係]

#step(4, [回転は順番で結果が変わる])[
  回転は、順番を変えると結果が変わります。$z$の向きのベクトルを、$x$軸のまわりに$90 degree$回してから$y$軸のまわりに$90 degree$回すと$-y$の向きに、逆の順では$x$の向きになります（図10.2、確認問題10.3）。

  演算子では、$hat(R)_x$と$hat(R)_y$が交換しないことにあたります。
]

#zu("10.2", fig102, [$z$の向きのベクトル（橙）を$90 degree$ずつ回す。上の段は$x$軸、$y$軸の順で$-y$の向きに、下の段は$y$軸、$x$軸の順で$x$の向きになる。])

#step(5, [小さな回転を組み合わせる])[
  4~つの小さな回転$hat(R)_x (epsilon) hat(R)_y (epsilon) hat(R)_x (-epsilon) hat(R)_y (-epsilon)$を考えます。右から順に、$y$軸のまわりに$-epsilon$、$x$軸のまわりに$-epsilon$、$y$軸のまわりに$epsilon$、$x$軸のまわりに$epsilon$回します。

  順番によらなければ、元に戻る組み合わせです。$hat(A) = -ii epsilon hat(L)_x slash ℏ$、$hat(B) = -ii epsilon hat(L)_y slash ℏ$として、$ee^hat(A) approx 1 + hat(A) + hat(A)^2 slash 2$などを2次まで掛けると、1~次の項は$hat(A) + hat(B) - hat(A) - hat(B) = 0$で消え、2~次の項は$hat(A) hat(B) - hat(B) hat(A)$だけが残ります。交換関係から
  $ hat(R)_x (epsilon) hat(R)_y (epsilon) hat(R)_x (-epsilon) hat(R)_y (-epsilon) approx 1 - epsilon^2 / ℏ^2 [hat(L)_x, hat(L)_y] = 1 - (ii epsilon^2) / ℏ hat(L)_z approx hat(R)_z (epsilon^2) $
  です。$x$軸と$y$軸のまわりの小さな回転を行って戻すと、$z$軸のまわりの角$epsilon^2$の回転が残ります。

  角運動量の交換関係は、回転の順番で結果が変わることを、生成子の言葉で書いたものです。
]

#part[回転対称性と縮退]

#step(6, [回しても変わらないハミルトニアン])[
  中心力のハミルトニアン演算子は、角運動量のどの成分とも交換します（$hat(L)_x$、$hat(L)_y$も角だけを微分するので、第5節ステップ2と同じ理由です）。

  すると、指数関数の級数のどの項とも交換するので$hat(R) hat(H) = hat(H) hat(R)$、つまり$hat(R) hat(H) hat(R)^dagger = hat(H)$です。反対に、どんな角$alpha$でも$hat(R)_(bold(n)) (alpha) hat(H) hat(R)_(bold(n)) (alpha)^dagger = hat(H)$なら、$alpha$で微分して$alpha = 0$とおくと
  $ -ii / ℏ (bold(n) dot hat(bold(L))) hat(H) + ii / ℏ hat(H) (bold(n) dot hat(bold(L))) = -ii / ℏ [bold(n) dot hat(bold(L)), hat(H)] = 0 $
  です。$hat(L)_plus.minus = hat(L)_x plus.minus ii hat(L)_y$も$hat(H)$と交換するので、$hat(H) psi = E psi$なら$hat(H) (hat(L)_plus.minus psi) = E hat(L)_plus.minus psi$で、$m$を上げ下げしてもエネルギーは変わりません。
]

#theorem(title: [回転対称性と角運動量])[
  ハミルトニアン演算子が、どの軸のまわりの回転演算子とも交換することと、角運動量のどの成分とも交換することは同じです。

  このとき、角運動量は保存されます。また、動径の関数と$l$が同じで$m$だけがちがう$2 l + 1$~個の状態は、同じエネルギーをもちます。
]

#readeq[
  - #strong[意味]：系を回しても変わらないこと（回転対称性）が、角運動量の保存と、$m$によらないエネルギーを生みます。第14巻第9節の「保存量は、その保存を生む対称性の変換の生成子」の、量子力学での形です。保存は、ハイゼンベルクの運動方程式$upright(d) hat(A)_"H" slash upright(d) t = [hat(A)_"H", hat(H)] slash (ii ℏ)$（第40巻第8節）からわかります。$hat(A)$が$hat(H)$と交換すれば、右辺は0です。
  - #strong[縮退]：第5節の動径方程式が$m$を含まなかったのは、この定理の表れです。水素原子（第6節）や3~次元調和振動子（第8節）で、$l$のちがう状態まで同じエネルギーになるのは、回転だけでは説明できない、もっと大きな対称性によります。
]

#stuck[
  #qa(
    [$hat(R)_z (alpha)$をほどこしても位相がかかるだけなら、$z$軸のまわりに回しても、状態は何も変わらないのですか。],
    [$Y_(l m)$ 1~つだけなら、確率密度$|Y_(l m)|^2$は$phi$によらないので、回しても変わりません。ちがう$m$の重ね合わせでは、$m$ごとにちがう位相$ee^(-ii m alpha)$がかかるので、確率密度の形が回ります。たとえば$psi_x prop x$を$z$軸のまわりに$90 degree$回すと、$psi_y prop y$になります（確認問題10.1）。],
  )
]

#misread[
  「状態を角$alpha$だけ回すと$psi(r, theta, phi + alpha)$になる」は誤りです。回したあとの方位角$phi$の場所には、もとの$phi - alpha$の場所にあった値が来るので、$psi(r, theta, phi - alpha)$です。

  波の形を右に$a$ずらすと$psi(x - a)$になるのと同じです。
]

#summary[回転は$hat(R)_(bold(n)) (alpha) = ee^(-ii alpha bold(n) dot hat(bold(L)) slash ℏ)$で表され、回しても$l$は変わりません。\ 交換関係は回転の順番による違いを、回転対称性は保存と縮退を表します。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  平行移動と回転の演算子を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面波$ee^(ii k x)$に$ee^(-ii a hat(p) slash ℏ)$をほどこすと$ee^(-ii k a) ee^(ii k x)$になることを示し、$ee^(ii k (x - a))$と一致することを確かめなさい。],
    [(2)　$hat(R)_z (alpha)$がユニタリで、$hat(R)_z (alpha) hat(R)_z (beta) = hat(R)_z (alpha + beta)$になることを示しなさい。],
    [(3)　$z$軸のまわりに角$alpha$だけ状態を回すと、波動関数の因子$x plus.minus ii y$が$ee^(minus.plus ii alpha) (x plus.minus ii y)$になることを座標の回転から示し、ステップ3と合うことを確かめなさい。],
  )
]

#exercise("s10.2", [10.2])[
  状態を右ねじの向きに回します。$p_z$は規格化した$z f(r)$とし、$f$は動径関数です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z$を$x$軸のまわりに角$beta$だけ回したあとの関数を求めなさい。],
    [(2)　$p_z$の状態を$x$軸のまわりに角$beta$だけ回したあとで$L_z$を測ると、$0$、$ℏ$、$-ℏ$がそれぞれどんな確率で出ますか。],
    [(3)　$l = 2$の関数$x y$を$z$軸のまわりに$45 degree$回したあとの関数を求め、$l = 2$のまま変わらないことを、角度の部分を$Y_(2,plus.minus 2) prop sin^2 theta thin ee^(plus.minus 2 ii phi)$で表して確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  回転の順番と、回転対称性を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x$の向きの単位ベクトルを、ステップ5と同じ順（$y$軸のまわりに$-epsilon$、$x$軸のまわりに$-epsilon$、$y$軸のまわりに$epsilon$、$x$軸のまわりに$epsilon$）に回したものを$epsilon$の2次まで求め、$z$軸のまわりに$epsilon^2$回したものと一致することを確かめなさい。],
    [(2)　交換関係から許される$l=1 slash 2$で、$m=plus.minus 1 slash 2$の各状態に$hat(R)_z (alpha)$を作用させます。角$2 pi$と$4 pi$で、状態全体にかかる係数を求めなさい。],
    [(3)　2原子分子の回転を$hat(H) = hat(L)^2 slash (2 I)$（$I$は慣性モーメント）で表します。角運動量が保存される理由を説明し、エネルギーと縮退の数を求め、$l$から$l + 1$へのエネルギーの差が$(l + 1) ℏ^2 slash I$になることを示しなさい。],
  )
]

#deepdive[
  $l$が半整数のときは、確認問題10.3(2)のように、1~回転で状態の符号が変わり、2~回転で元に戻ります。

  軌道角運動量では$m$が整数です。どの成分にも$ee^(-2 pi ii m)=1$がかかるため、重ね合わせも1~回転で元に戻ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動量が平行移動を、角運動量が回転を生み出すことを、回転演算子で表せる], [ステップ1・2、定義（回転演算子）、式を読む、よくある誤解、確認問題10.1]),
  ([回転で$l$は変わらず、$m$が混ざることを確かめられる], [ステップ3、#study-ref("read-10")[解説例「$p_z$の状態を$y$軸のまわりに回す」]、図10.1、手が止まりやすいところ、確認問題10.2]),
  ([交換関係と、回転対称性から来る保存と縮退を説明できる], [ステップ4〜6、図10.2、定理、式を読む、確認問題10.3]),
)

#nextsec([第42巻　量子力学Ⅴ])[
  古典的な対応物のない角運動量（スピン）を、2行2列の行列で扱います。2~つの角運動量を足し合わせる規則を作り、量子力学に特有の「もつれ」を見ます。
]
]
