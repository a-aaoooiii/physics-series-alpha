#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：有限井戸のエネルギーをグラフで求める（R = √(2mV0) a/ℏ = 4）。横軸 ξ = ka、縦軸 η = κa（0〜4.6）。
// 青：η = ξ tan ξ（偶関数の解）、橙：η = −ξ cot ξ（奇関数の解）、灰色：円 ξ² + η² = 16。交わり（黒い点）は
// ξ = 1.2524、2.4746、3.5953（η = 3.7989、3.1427、1.7532）。checks/check_v39.pyで確かめる。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let top = 4.6
  line((0, 0), (4.95 * s, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((5.0 * s, 0), anchor: "west", lab(size: 8pt)[$xi = k a$])
  line((0, 0), (0, 4.95 * s), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 5.0 * s), anchor: "south", lab(size: 8pt)[$eta = kappa a$])
  for (v, t) in ((calc.pi / 2, [$pi slash 2$]), (calc.pi, [$pi$]), (3 * calc.pi / 2, [$3 pi slash 2$])) {
    line((v * s, 0), (v * s, top * s), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    content((v * s, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((4 * s, -0.12), anchor: "north", lab(size: 8pt)[$4$])
  line((0, 4 * s), (-0.08, 4 * s), stroke: 0.5pt + c.sub)
  content((-0.12, 4 * s), anchor: "east", lab(size: 8pt)[$4$])
  let pts(f, a, b, n) = range(0, n + 1).map(i => { let x = a + (b - a) * i / n; (x, f(x)) }).filter(p => p.at(1) >= 0 and p.at(1) <= top)
  line(..range(0, 91).map(i => { let t = calc.pi / 2 * i / 90; (4 * calc.cos(t) * s, 4 * calc.sin(t) * s) }), stroke: 1.0pt + c.sub)
  for (a, b) in ((0.0, 1.5), (calc.pi, 4.4)) {
    line(..pts(x => x * calc.tan(x), a, b, 200).map(p => (p.at(0) * s, p.at(1) * s)), stroke: 1.3pt + c.blue)
  }
  line(..pts(x => -x / calc.tan(x), calc.pi / 2, 3.1, 200).map(p => (p.at(0) * s, p.at(1) * s)), stroke: 1.3pt + c.orange)
  for (x, y) in ((1.2524, 3.7989), (2.4746, 3.1427), (3.5953, 1.7532)) {
    circle((x * s, y * s), radius: 0.07, fill: c.ink, stroke: none)
  }
  content((0.12 * s, 2.5 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[偶関数])
  content((2.08 * s, 0.7 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[奇関数])
  content((4.8 * s, 1.5 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$xi^2 + eta^2 = R^2$])
})

// 図3.2：R = 4の有限井戸の3~つの束縛状態。横はaを単位に −2〜2、縦はV0を単位にとる。
// エネルギーE/V0 = 0.098、0.383、0.808（破線）を0として、φ を振れ幅0.085で描く（φ は井戸の中の最大を1にそろえた形）。
// 偶関数：|x| ≤ aでcos ξx/a、外でcos ξ · e^(−η(|x|/a − 1))。奇関数：中でsin ξx/a、外でsgn(x) sin ξ · e^(−η(|x|/a − 1))。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 3.6
  line((-2.1 * sx, 1 * sy), (-1 * sx, 1 * sy), (-1 * sx, 0), (1 * sx, 0), (1 * sx, 1 * sy), (2.1 * sx, 1 * sy), stroke: 1.0pt + c.sub)
  content((2.15 * sx, 1 * sy), anchor: "west", lab(size: 8pt)[$V_0$])
  content((2.15 * sx, 0), anchor: "west", lab(size: 8pt)[$0$])
  line((-2.1 * sx, 0), (-1 * sx, 0), stroke: (paint: c.line, thickness: 0.5pt))
  line((1 * sx, 0), (2.1 * sx, 0), stroke: (paint: c.line, thickness: 0.5pt))
  for (v, t) in ((-1, [$-a$]), (0, [$0$]), (1, [$a$])) {
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  let amp = 0.085
  for (xi, eta, e, ev, nm) in ((1.2524, 3.7989, 0.0980, true, [$E_1$]), (2.4746, 3.1427, 0.3827, false, [$E_2$]), (3.5953, 1.7532, 0.8079, true, [$E_3$])) {
    line((-2.1 * sx, e * sy), (2.1 * sx, e * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    content((-2.15 * sx, e * sy), anchor: "east", lab(size: 8pt)[#nm])
    let f(x) = {
      let ax = calc.abs(x)
      if ax <= 1 { if ev { calc.cos(xi * x) } else { calc.sin(xi * x) } }
      else { let t = calc.exp(-eta * (ax - 1)); if ev { calc.cos(xi) * t } else { (if x > 0 { 1 } else { -1 }) * calc.sin(xi) * t } }
    }
    line(..range(0, 241).map(i => { let x = -2.1 + 4.2 * i / 240; (x * sx, (e + amp * f(x)) * sy) }), stroke: 1.3pt + c.blue)
  }
})

#opener(no: 3, title: [有限の深さの井戸], subtitle: [壁にしみ出しながら、とびとびのエネルギーに閉じこめられる])

#goals(time: [80〜100分],
  [#strong[有限井戸]で、井戸の中と外の解をつなぎ、エネルギーを決める式を導ける],
  [グラフで解を読んで#strong[束縛状態]の数を求め、いちばん低い状態がかならずあることを説明できる],
  [無限井戸とくらべて、エネルギーが低くなる理由を、壁へのしみ出しから説明できる],
)

#prereq[第38巻第7節（無限井戸）、第1節（階段ポテンシャル）、第3巻第6・#box[7節]（特性方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第38巻第7節の無限井戸では、壁が限りなく高いので、粒子は壁の中に少しも入れませんでした。

実際の閉じこめ、たとえば原子の中の電子や、半導体の薄い層に閉じこめた電子では、壁の高さは有限です。

第1節で見たように、粒子は有限の壁の中にしみ出します。

この節では、深さが有限の井戸で、とびとびのエネルギーがどう決まるかを調べます。壁にしみ出すぶん、粒子は少し広い場所にいるのと同じになり、エネルギーは無限井戸より下がります。

また、井戸がどんなに浅くても、閉じこめられた状態が少なくとも1~つはあることがわかります。

#recall(src: [第38巻第7節、第1節、第3巻第6・#box[7節]])[
  - 無限井戸（第38巻第7節）：幅$L$の井戸では、$phi(0) = phi(L) = 0$から$k = n pi slash L$で、$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$です。いちばん低いエネルギーも0ではありません。
  - 階段ポテンシャル（第1節）：境目では$phi$と$phi'$がつながります。$E < V_0$の段の中では$phi prop ee^(-kappa x)$（$kappa = sqrt(2 m (V_0 - E)) slash ℏ$）で、深さ$1 slash kappa$ほどしみ出します。
  - 特性方程式（第3巻第6・#box[7節]）：$phi'' = c phi$（$c$は定数）の解は、$lambda^2 = c$の解$lambda$を使った$ee^(lambda x)$の重ね合わせです。$c < 0$なら$cos$と$sin$、$c > 0$なら$ee^(plus.minus sqrt(c) x)$になります。
]

#part[井戸の中と外]

#step(1, [それぞれの場所の解])[
  $|x| < a$で$V = 0$、$|x| > a$で$V = V_0$の井戸（幅$2 a$）で、$0 < E < V_0$の定常状態を探します。井戸の中では$phi'' = -k^2 phi$（$k = sqrt(2 m E) slash ℏ$）で、特性方程式$lambda^2 = -k^2$から$lambda = plus.minus ii k$なので、解は$cos k x$と$sin k x$の重ね合わせです。

  外では$phi'' = kappa^2 phi$（$kappa = sqrt(2 m (V_0 - E)) slash ℏ$）で、$lambda = plus.minus kappa$です。$x > a$では、遠くで限りなく大きくなる$ee^(kappa x)$を捨てて$ee^(-kappa x)$だけを、$x < -a$では$ee^(kappa x)$だけを残します。

  こうすると、粒子は遠くでは見つからず、規格化できます。
]

#step(2, [偶関数と奇関数に分ける])[
  井戸は左右対称で、$V(-x) = V(x)$です。$phi(x)$が方程式を満たせば、$x$を$-x$に置きかえても方程式の形は変わらないので、$phi(-x)$も同じ$E$で方程式を満たします。

  そこで、$phi(x) + phi(-x)$（偶関数）と$phi(x) - phi(-x)$（奇関数）に分けて、偶関数の解と奇関数の解を別々に探せば十分です。

  閉じこめられた状態が、じつはどちらか一方になることは、第4節で確かめます。
]

#step(3, [つなぎの条件])[
  偶関数の解は、井戸の中で$A cos k x$、$x > a$で$B ee^(-kappa x)$です（$x < -a$は左右を写したもの）。$x = a$で$phi$と$phi'$をつなぐと
  $ A cos k a = B ee^(-kappa a), quad -k A sin k a = -kappa B ee^(-kappa a) $
  で、2~つめを1~つめで割ると$A$と$B$が消えて
  $ k tan k a = kappa $
  です。奇関数の解（井戸の中で$A sin k x$）では、同じようにして$-k cot k a = kappa$（$cot = 1 slash tan$）になります（確認問題3.1）。
]

#step(4, [グラフで解く])[
  $xi = k a$、$eta = kappa a$とおくと、$k^2 + kappa^2 = 2 m V_0 slash ℏ^2$から
  $ xi^2 + eta^2 = R^2, quad R = (sqrt(2 m V_0) a) / ℏ $
  です。$R$は井戸の深さと幅で決まる、単位のない数です（第1節の反射率$R$とは別です）。エネルギーを決める式は、$eta = xi tan xi$（偶関数）と$eta = -xi cot xi$（奇関数）で、$xi > 0$、$eta > 0$の範囲で、半径$R$の円との交わりを探せば解が見つかります（図3.1）。

  エネルギーは$E = ℏ^2 k^2 slash (2 m) = (xi slash R)^2 V_0$です。
]

#zu("3.1", fig31, [$R = 4$の井戸のエネルギーを求めるグラフ。円と曲線の交わり（黒い点）が束縛状態で、偶関数が2~つ、奇関数が1~つ。$xi$が$pi slash 2$ふえるごとに、偶と奇の解が交互に現れる。])

#definition(title: [定義　有限井戸と束縛状態])[
  $|x| < a$で$V = 0$、$|x| > a$で$V = V_0$のような、深さが有限の井戸を#strong[有限井戸]（finite square well）と呼びます。

  粒子が限られた場所に閉じこめられ、遠くで$phi$が0に近づく（規格化できる）定常状態を、#strong[束縛状態]（bound state）と呼びます。

  いちばん低い束縛状態は、第38巻第7節で学んだ基底状態です。有限井戸の束縛状態は$E < V_0$の定常状態で、そのエネルギーは、$xi^2 + eta^2 = R^2$と$eta = xi tan xi$または$eta = -xi cot xi$を満たす$xi$から
  $ E = (xi / R)^2 V_0, quad R = (sqrt(2 m V_0) a) / ℏ $
  で決まり、とびとびです。
]

#readeq[
  - #strong[かならず1~つ]：$eta = xi tan xi$は$xi = 0$で0、$xi -> pi slash 2$で限りなく大きくなるので、どんな半径の円とも1~回交わります。左右の壁の高さが同じ1~次元の井戸は、どんなに浅く狭くても、束縛状態を少なくとも1~つもちます。
  - #strong[数]：$xi$が$pi slash 2$ふえるごとに、偶と奇の解が交互に1~つずつ現れます。束縛状態の数は、$2 R slash pi$以上の最小の整数です。深く広い井戸ほど多くなります。
  - #strong[無限井戸へ]：$V_0 -> infinity$では$R -> infinity$で、交わりは$xi = pi slash 2, pi, 3 pi slash 2, dots$に近づきます。$k = n pi slash (2 a)$で、幅$2 a$の無限井戸と同じです。
]

#part[しみ出しとエネルギー]

#step(5, [無限井戸より低くなる])[
  $R = 4$の井戸には3~つの束縛状態があり、$E slash V_0 approx 0.098$、$0.383$、$0.808$です（図3.2）。幅$2 a$の無限井戸なら$(n pi slash 2)^2 slash R^2$で、$0.154$、$0.617$、$1.39$です。

  有限井戸のほうが低いのは、波動関数が壁にしみ出して、粒子が$2 a$より少し広い場所にいるのと同じになり、波長が長くなるからです。

  上の状態ほど$kappa$が小さく、深くしみ出します。井戸の外に粒子が見つかる確率は、下から順に約2%、9%、29%です。
]

#zu("3.2", fig32, [$R = 4$の有限井戸の3~つの束縛状態。それぞれの$phi$を、エネルギーの破線を0として描いた。井戸の外では指数関数で減り、上の状態ほど深くしみ出す。])

#example("read-4",split:false,title: [幅1~nmの井戸の電子])[
  深さ$V_0 = 1.0$~eV、幅$2 a = 1.0$~nmの井戸に、電子を閉じこめます。
  $ R = (sqrt(2 times 9.11 times 10^(-31) times 1.60 times 10^(-19)) times (0.50 times 10^(-9))) / (1.055 times 10^(-34)) approx 2.56 $
  です。$2 R slash pi$は約1.63なので、束縛状態は2~つです。いちばん低い状態の$xi$は、偶関数の条件を数値で解くと約1.12で
  $ E_1 = (1.12 / 2.56)^2 times 1.0 "eV" approx 0.19 "eV" $
  です。幅1.0~nmの無限井戸の値（0.38~eV）の約半分です。$eta = sqrt(R^2 - xi^2) approx 2.30$なので、しみ出す深さは$1 slash kappa = a slash eta approx 0.22$~nmで、井戸の幅の5分の1ほどもあります。
]

#stuck[
  #qa(
    [$E > V_0$では、どうなるのですか。],
    [井戸の外でも波が進むので、遠くで0に近づくという条件がなくなり、どんな$E$でも解があります。第1節・第2節のように、来た粒子が井戸の上を通り過ぎたり、はね返ったりする状態です。とびとびになるのは、遠くで0に近づくことを求めた$E < V_0$だけです。],
  )
]

#misread[
  「井戸が浅いか狭いと、束縛状態は1~つもない」は、左右対称な1~次元の井戸では誤りです。どんなに浅く狭くても、束縛状態が1~つあります。

  ただし、浅いほど深くしみ出し、$R = 0.5$では、粒子が井戸の外に見つかる確率が約3分の2です。片側の壁が無限に高い井戸では、浅いと1~つもなくなります（第4節の確認問題4.3）。
]

#summary[有限井戸のエネルギーは、円$xi^2 + eta^2 = R^2$と曲線の交わりで決まります。\ 束縛状態はかならず1~つはあり、しみ出すぶん無限井戸より低くなります。]

#exercise("E3-0", [井戸の外で半分になる距離],kind:[例題])[
$|x|<a$で0、外側で$V_0>0$の有限井戸に、質量$m$の粒子が束縛されています。井戸の中で波動関数は$sin(k x)$に比例し、$k a=3 pi slash 4$です。

右の境界から、確率密度が境界の半分になる点までの距離を$a$の倍数で表してください。$ln 2 approx 0.693$とします。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $|x|<a$で0、外で$V_0$の井戸を考えます。内側の波数を$k$、外側の減衰定数を$kappa$とし、$xi=k a$、$R=a sqrt(2 m V_0) slash ℏ$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　奇関数の解のつなぎの条件から、$-k cot k a = kappa$を導きなさい。],
    [(2)　$R = 1.0$と$R = 10$の井戸には、束縛状態がそれぞれいくつありますか。また、$R$をどれだけ小さくしても束縛状態が残る理由を、円と偶関数の条件を表す曲線を描いて説明しなさい。],
    [(3)　$R = 1$では、偶関数の条件が$xi = cos xi$と同じになることを示し、$xi$と$E slash V_0$を求めなさい（関数電卓で$xi = cos xi$をくり返し計算してよい）。],
  )
]

#exercise("s3.2", [3.2])[
  幅$2 a$の対称な有限井戸で、最低の状態は$eta=xi tan xi$、$xi^2+eta^2=R^2$を満たします。$xi=k a$、$eta=kappa a$とし、$R >> 1$の場合を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$eta approx R$とし、$xi = pi slash 2 - delta$（$delta$は小さい）で$tan xi approx 1 slash delta$を使って、$xi approx (pi slash 2) R slash (R + 1)$を示しなさい。],
    [(2)　(1)の結果が、幅$2 a + 2 slash kappa$の無限井戸の基底状態から求めた$xi$と一致することを示し、その意味を説明しなさい。],
    [(3)　$R = 10$で(1)の値を求め、数値解$xi approx 1.4276$とくらべなさい。],
  )
]

#exercise("s3.3", [3.3])[
  深さ$V_0 = 5.0$~eV、幅$2 a = 0.40$~nmの対称な井戸に電子を入れます。底をエネルギーの基準とし、$R=a sqrt(2 m V_0) slash ℏ$、$xi=k a$とします \
  （$m = 9.11 times 10^(-31)$~kg、$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $= 1.60 times 10^(-19)$~J）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R$と、束縛状態の数を求めなさい。],
    [(2)　いちばん低い状態は$xi = 1.08$です。$E_1$を求め、幅0.40~nmの無限井戸の値とくらべなさい。],
    [(3)　この状態で、井戸の外の確率密度が、井戸の端の値の$1 slash ee$になる距離を求めなさい。],
  )
]

#deepdive[
  井戸の外で減衰することが、束縛状態を数える条件です。円と曲線の交点が横軸上に来ると、$eta=0$で、外側の方程式は$phi''=0$になります。

  その解は定数か1次関数です。どちらも無限遠で0になるには外側で恒等的に0となり、境界で値と傾きをつなぐと内側でも0になります。この交点は数えません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([有限井戸で、井戸の中と外の解をつなぎ、エネルギーを決める式を導ける], [ステップ1〜4、確認問題3.1]),
  ([グラフで束縛状態の数を求め、いちばん低い状態がかならずあることを説明できる], [図3.1、定義（有限井戸と束縛状態）、式を読む、よくある誤解、確認問題3.1]),
  ([無限井戸より低くなる理由を、しみ出しから説明できる], [ステップ5、図3.2、#study-ref("read-4")[解説例「幅1~nmの井戸の電子」]、確認問題3.2・3.3]),
)

#nextsec([第4節　束縛状態の性質])[
  束縛状態の波動関数がもつ、左右の対称性と節の数の決まりを見ます。
]
]
