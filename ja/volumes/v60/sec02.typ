#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：板の形のプラズマで、電子だけを x の向きに ξ ずらす。左の端には電子のいない（正の）層、
// 右の端には電子があまる（負の）層ができ、あいだに +x の向きの電場 E ができる。電子が受ける力は −x の向き。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.0
  let dd = 0.5
  // イオン（動かない）の領域と、ずれた電子の領域
  rect((0, 0), (4, H), stroke: (paint: c.red, thickness: 0.8pt), fill: none)
  rect((dd, 0.06), (4 + dd, H - 0.06), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"), fill: none)
  for j in range(0, 5) {
    let y = 0.25 + 0.375 * j
    content((dd / 2, y), lab(size: 8pt, fill: c.red)[$+$])
    content((4 + dd / 2, y), lab(size: 8pt, fill: c.blue)[$-$])
  }
  // 電場と力
  line((1.3, 1.25), (3.2, 1.25), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((2.25, 1.38), anchor: "south", lab(size: 8pt, fill: c.orange)[電場$bold(E)$])
  line((2.9, 0.55), (1.9, 0.55), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((2.4, 0.45), anchor: "north", lab(size: 8pt, fill: c.blue)[電子が受ける力])
  // ずれ ξ
  line((0, -0.3), (dd, -0.3), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((dd / 2, -0.38), anchor: "north", lab(size: 8pt)[$xi$])
  line((4, -0.3), (4 + dd, -0.3), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((4 + dd / 2, -0.38), anchor: "north", lab(size: 8pt)[$xi$])
  content((-0.12, H / 2), anchor: "east", lab(size: 8pt, fill: c.red)[電子の抜けた層])
  content((4 + dd + 0.12, H / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[電子のあまった層])
  line((4.9, -0.05), (5.6, -0.05), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.65, -0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
})

// 図2.2：温度のある電子の振動の分散関係 ω/ω_p = √(1 + γ (kλ_D)²)。γ = 3（実線）、γ = 1（破線）、冷たいプラズマ（点線）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 1.4
  xy-axes(x0: 0, x1: 1.0, y0: 0, y1: 2.0, sx: sx, sy: sy, xt: (0.5, 1), yt: (1, 2), xl: [$k lambda_"D"$], yl: [$omega slash omega_"p"$])
  line((0, sy), (1.0 * sx, sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  fplot(x => calc.sqrt(1 + x * x), 0, 1.0, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  fplot(x => calc.sqrt(1 + 3 * x * x), 0, 1.0, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  content((1.0 * sx + 0.08, 2.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$gamma = 3$])
  content((1.0 * sx + 0.08, calc.sqrt(2) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$gamma = 1$])
  content((1.0 * sx + 0.08, sy - 0.12), anchor: "west", lab(size: 8pt, fill: c.sub)[冷たい])
})

#opener(no: 2, title: [プラズマ振動], subtitle: [ずらされた電子は、イオンに引きもどされて振動する])

#goals(time: [70〜90分],
  [電子の層をずらしたときの電場をガウスの法則で求め、電子が単振動することから、#strong[プラズマ角振動数]を導ける],
  [連続の式と運動方程式とガウスの法則を1#sym.wj;次まで書いて、電子の密度のゆらぎがプラズマ角振動数で振動することを示し、いろいろなプラズマの振動数を見積もれる],
  [デバイの長さとプラズマ角振動数の積が電子の熱運動の速さになることを示し、温度のある電子の振動の分散関係を説明できる],
)

#prereq[#box[第1節]（デバイの長さ）、#box[第3巻第5節]（単振動）、#box[第17巻第3・6節]（面電荷の電場、ガウスの法則の微分形）、#box[第59巻第1・3節]（流体の連続の式、オイラー方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]では、電荷のかたよりを電子が動いて打ち消すことを見ました。そのとき考えたのは、電子がすでに落ち着いた熱平衡の姿でした。

では、電子をいっせいに少しずらして放すと、どうなるでしょうか。正のイオンが電子を引きもどしますが、電子は質量をもつので、もとの位置で止まれずに行きすぎます。

ばねにつけたおもりと同じく、電子は振動します。この振動の角振動数は、プラズマの密度だけで決まり、電波がプラズマを通れるかどうか（#box[第3節]）や、ランダウ減衰（#box[第7節]）の舞台になる、プラズマのいちばん大切な時間の目盛りです。

#recall(src: [#box[第1節]、#box[第3巻第5節]、#box[第17巻第3・6節]、#box[第59巻第1・3節]])[
  - デバイの長さ（#box[第1節]）：$lambda_"D" = sqrt(epsilon_0 k_"B" T slash (n_0 e^2))$。電子の電荷は$-e$です。
  - 単振動（#box[第3巻第5節]）：$dot.double(x) = -omega^2 x$の解は$x = a cos(omega t - alpha)$で、角振動数$omega$は振幅によりません。
  - 面電荷の電場とガウスの法則の微分形（#box[第17巻第3・6節]）：面密度$sigma$（$sigma > 0$）で一様に帯電した広い平面のつくる電場は、両側に大きさ$sigma slash (2 epsilon_0)$で、面から遠ざかる向きです。電場と電荷密度は$nabla dot bold(E) = rho slash epsilon_0$で結ばれます。
  - 流体の連続の式とオイラー方程式（#box[第59巻第1・3節]）：数の密度$n$、速度$bold(v)$の流れでは$partial n slash partial t + nabla dot (n bold(v)) = 0$です。運動方程式は、粒子の質量を$m$、圧力を$p$として$m n thin upright(D) bold(v) slash upright(D) t = -nabla p + ("体積あたりの力")$です（$upright(D) bold(v) slash upright(D) t = partial bold(v) slash partial t + (bold(v) dot nabla) bold(v)$は物質微分）。
]

#part[ずらされた電子の振動]

#step(1, [電子の層をずらす])[
  電子とイオンの数の密度がどちらも$n_0$の、広い板の形のプラズマを考えます。イオンは重いので動かないとし、電子だけを全体として$x$の向きに$xi$だけずらします（図2.1）。

  板の左の端には、電子が抜けてイオンだけが残った厚さ$xi$の層ができ、面密度$+e n_0 xi$の電荷をもちます。

  右の端には、電子だけがはみ出した層ができ、面密度$-e n_0 xi$です。あいだの部分は中性のままです。
]

#zu("2.1", fig21, [板の形のプラズマの電子を、全体として$xi$だけずらしたところ。両端に正と負の電荷の層ができ、あいだの電場が電子を引きもどす。])

#step(2, [引きもどす電場と、運動方程式])[
  2~つの層を、面密度$plus.minus e n_0 xi$の広い平面とみなします。あいだでは、正の面の電場（正の面から遠ざかる$+x$の向き）と、負の面の電場（負の面に近づく$+x$の向き）が同じ向きに重なるので
  $ E = (e n_0 xi) / (2 epsilon_0) + (e n_0 xi) / (2 epsilon_0) = (e n_0 xi) / epsilon_0 $
  で、#h(1.2pt)$+x$の向きです。板の外では、2~つの面の電場が打ち消し合って0です。あいだの電子1~つ（質量$m_e$）は力$-e E$を受けるので、運動方程式は
  $ m_e dot.double(xi) = -e E = -(n_0 e^2) / epsilon_0 xi $
  です。これは単振動の式で、角振動数は$sqrt(n_0 e^2 slash (epsilon_0 m_e))$です。板の厚さにはよりません。
]

#definition(title: [定義　プラズマ角振動数])[
  プラズマの電子が、動かないイオンに引きもどされて集団で振動する角振動数
  $ omega_"p" = sqrt((n_0 e^2) / (epsilon_0 m_e)) $
  を、#strong[プラズマ角振動数]（plasma angular frequency）と呼びます。

  この振動をプラズマ振動（plasma oscillation）と呼び、振動数$f_"p" = omega_"p" slash (2 pi)$をプラズマ振動数と呼びます。
]

#readeq[
  - #strong[意味]：電子をずらしたときに引きもどす「ばねの強さ」$n_0 e^2 slash epsilon_0$と、電子の質量$m_e$の比で決まります。密度が大きいほど、ずらしたときの電荷が大きく、速く振動します。
  - #strong[符号]：$xi$の符号によらず、力は$xi$と逆向きで、いつも引きもどす力です。
  - #strong[単位]：$n_0 e^2 slash (epsilon_0 m_e)$は$"m"^(-3) dot "C"^2 slash ("C"^2 slash ("N" dot "m"^2) dot "kg") = "N" slash ("kg" dot "m") = "s"^(-2)$で、平方根は角振動数です。
  - #strong[確かめ]：電子を止めてイオンだけを動かすと、質量を$m_i$にかえた$sqrt(n_0 e^2 slash (epsilon_0 m_i))$が出てきます。陽子では、電子の$sqrt(m_e slash m_p) approx 1 slash 43$~倍のゆっくりした振動です。
]

#step(3, [密度のゆらぎで考える])[
  一様にずらす代わりに、電子の密度が$n = n_0 + n_1 (x, t)$、速度が$v_1 (x, t)$とわずかに変わり、電場$E_1 (x, t)$ができたとします。

  $n_1$、$v_1$、$E_1$は小さいので、それらの積の項を落として1#sym.wj;次まで書くと、連続の式、運動方程式（温度を考えない冷たいプラズマで、圧力の項はない）、ガウスの法則は
  $ (partial n_1) / (partial t) + n_0 (partial v_1) / (partial x) = 0, quad m_e (partial v_1) / (partial t) = -e E_1, quad (partial E_1) / (partial x) = -(e n_1) / epsilon_0 $
  です。1~つめの式を$t$で微分し、2~つめと3~つめを入れると
  $ (partial^2 n_1) / (partial t^2) = -n_0 (partial) / (partial x) (partial v_1) / (partial t) = (n_0 e) / m_e (partial E_1) / (partial x) = -(n_0 e^2) / (epsilon_0 m_e) n_1 $
  で、#h(1.2pt)$partial^2 n_1 slash partial t^2 = -omega_"p"^2 n_1$です。どんな形の密度のゆらぎも、その場で角振動数$omega_"p"$で振動します。
]

#stuck[
  - Q：ステップ3の結果には、ゆらぎの波長が入っていません。どんな波長でも同じ振動数なのですか。
  - A：冷たいプラズマでは、そのとおりです。ステップ2で電場が板の厚さによらなかったのと同じで、ずれた電荷が生む電場の強さは、ずれの大きさだけで決まります。どの場所もとなりと関係なく同じ角振動数で振動するので、ゆらぎは進む波にはなりません。電子の熱運動を入れると、ステップ6のように、波長によって少し振動数が変わり、ゆっくり伝わるようになります。
]

#part[大きさと、熱運動の影響]

#step(4, [プラズマ振動数を見積もる])[
  定数を入れると、#h(1.2pt)$sqrt(e^2 slash (epsilon_0 m_e)) approx 56.4$なので
  $ f_"p" = omega_"p" / (2 pi) approx 8.98 sqrt(n_0) "Hz" $
  です（$n_0$は$"m"^(-3)$で測った数値）。電離層（$n_0 approx 10^12 space "m"^(-3)$）では約9~MHzで、短波の電波の振動数です。

  核融合の装置（$10^20 space "m"^(-3)$）では約90~GHzになります。
]

#step(5, [デバイの長さとの関係])[
  #box[第1節]のデバイの長さと、プラズマ角振動数をかけると
  $ lambda_"D" omega_"p" = sqrt((epsilon_0 k_"B" T) / (n_0 e^2)) sqrt((n_0 e^2) / (epsilon_0 m_e)) = sqrt((k_"B" T) / m_e) $
  です。右辺は電子の熱運動の速さの目安で、1~つの向きの速さの2#sym.wj;乗平均の平方根です（#box[第36巻第7節]の$chevron.l v_x^2 chevron.r = k_"B" T slash m_e$から）。

  デバイの長さは、熱運動している電子が、振動の1~周期の$1 slash (2 pi)$のあいだに進む距離にあたります。電子はその間に$lambda_"D"$ほど動き、電荷のかたよりを打ち消せます。
]

#example("read-2",split:false,title: [電離層のプラズマ振動と電子の熱運動])[
  電離層（$n_0 = 1.0 times 10^12 space "m"^(-3)$、$T = 1000$~K）で、プラズマ角振動数と、電子の熱運動の速さの目安を求め、#box[第1節]のデバイの長さと比べます。
  $ omega_"p" approx 56.4 sqrt(10^12) space "s"^(-1) med approx 5.6 times 10^7 space "s"^(-1), quad f_"p" approx 9.0 "MHz" $
  です。熱運動の速さの目安は
  $ sqrt((k_"B" T) / m_e) = sqrt((1.381 times 10^(-23) times 1000) / (9.109 times 10^(-31))) "m/s" med approx 1.23 times 10^5 "m/s" $
  で、$omega_"p"$でわると$2.2 times 10^(-3)$~mとなり、#box[第1節]の#study-ref("read-1")[解説例「電離層と核融合の装置のデバイの長さ」]のデバイの長さと一致します。
]

#step(6, [電子の熱運動を入れる])[
  温度$T$の電子は圧力をもちます。密度が$n_1$ふえたところでは圧力が$p_1 = gamma k_"B" T n_1$ふえるとします（温度が変わらないなら$gamma = 1$です）。運動方程式に圧力の勾配を加えると
  $ m_e n_0 (partial v_1) / (partial t) = -e n_0 E_1 - gamma k_"B" T (partial n_1) / (partial x) $
  です。連続の式を$t$で微分し、この式とガウスの法則を代入すると
  $ (partial^2 n_1) / (partial t^2) = -omega_"p"^2 n_1 + (gamma k_"B" T) / m_e (partial^2 n_1) / (partial x^2) $
  です。波$n_1 prop ee^(ii (k x - omega t))$を入れると$-omega^2 = -omega_"p"^2 - gamma (k_"B" T slash m_e) k^2$なので
  $ omega^2 = omega_"p"^2 + gamma (k_"B" T) / m_e k^2 = omega_"p"^2 (1 + gamma k^2 lambda_"D"^2) $
  です（ステップ5の$k_"B" T slash m_e = lambda_"D"^2 omega_"p"^2$を使いました）。波長がデバイの長さよりずっと長い（$k lambda_"D" << 1$）と、振動数は$omega_"p"$とほとんど同じです。

  振動はとても速く、熱が逃げるひまのない変化なので、温度は一定ではありません。ただし、押し縮められるのは波の向きの運動だけなので、$gamma$は単原子の気体の比熱比$5 slash 3$ではなく$3$になります（電子の速度の分布から#box[第6節]で導きます。図2.2）。
]

#zu("2.2", fig22, [温度のある電子の振動の分散関係$omega slash omega_"p" = sqrt(1 + gamma (k lambda_"D")^2)$。$gamma = 3$（実線）と$gamma = 1$（破線）、冷たいプラズマ（点線）。この式が使えるのは$k lambda_"D" << 1$のところ。])

#misread[
  プラズマ振動を音波と同じように圧力で起こる振動と考えると、熱運動を無視しても振動が起きる理由を説明できません。電子を引き戻すのは電気の力です。

  熱運動を無視すると、密度のゆらぎはその場で振動するだけです。熱運動を考慮すると、振動数は少し上がり、ゆらぎも伝わります。ただし、$k lambda_"D" << 1$なら群速度$dif omega slash upright(d) k$は熱運動の速さよりずっと小さくなります。確認問題2.3で確かめます。
]

#summary[ずらされた電子は、角振動数$omega_"p" = sqrt(n_0 e^2 slash (epsilon_0 m_e))$で振動します。\ $lambda_"D" omega_"p"$は熱運動の速さで、熱運動は振動数を上げ、ゆらぎを伝えます。]

#exercise("E2-0", [振動の周期から熱運動を測る],kind:[例題])[
イオンが動かないプラズマで、電子全体が振動する周期は$2 pi$~ns、電子のデバイの長さは0.40~mmです。

熱平衡にある電子の速度の1~成分について、2#sym.wj;乗の平均の平方根を求めてください。平均速度は0です。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  ステップ1・2の板の形のプラズマで、エネルギーを調べます（電場のエネルギー密度は$epsilon_0 E^2 slash 2$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　電子の運動エネルギーと、あいだの電場のエネルギーの、体積あたりの量を、$xi$と$dot(xi)$で表しなさい。],
    [(2)　2~つの和が時間によらないことを、ステップ2の運動方程式から示しなさい。],
    [(3)　$xi = xi_0 cos omega_"p" t$のとき、運動エネルギーと電場のエネルギーの、1~周期についての平均を求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  プラズマの振動数を見積もり、イオンの振動を1#sym.wj;次の式から導きます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　蛍光灯の放電（電子の数の密度$1.0 times 10^17 space "m"^(-3)$）のプラズマ振動数を求めなさい。],
    [(2)　核融合の装置（$1.0 times 10^20 space "m"^(-3)$）で、電子を止めて、陽子だけを動かすとします。ステップ3の3~つの式を陽子について1#sym.wj;次まで書いて、陽子の密度のゆらぎの角振動数を導き、その振動数を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  ステップ6の分散関係（$gamma = 3$）を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$k lambda_"D" = 0.10$と$0.30$のとき、$omega slash omega_"p"$を求めなさい。],
    [(2)　群速度$dif omega slash upright(d) k$を求め、熱運動の速さの目安$sqrt(k_"B" T slash m_e)$の何倍か、（1）の2~つの場合について答えなさい。],
  )
]

#deepdive[
  金属の中の伝導電子も、イオンを背景にした電子の集団なので、同じ式の角振動数で振動します。数の密度が$10^29 space "m"^(-3)$ほどなので、振動数は$10^15$~Hzほどで、紫外線の振動数です。

  #box[第53巻第1節]「自由電子模型と電気伝導」では、この角振動数より低い振動数の光が金属で反射されることを扱っています。

  プラズマの中を進む電磁波のふるまいは、次の#box[第3節]で調べます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ずらした電子の層の電場をガウスの法則で求め、プラズマ角振動数を導ける], [ステップ1・2、図2.1、定義（プラズマ角振動数）、式を読む、確認問題2.1]),
  ([連続の式・運動方程式・ガウスの法則を1#sym.wj;次まで書いて、密度のゆらぎの振動を示し、振動数を見積もれる], [ステップ3・4、手が止まりやすいところ、#study-ref("read-2")[解説例「電離層のプラズマ振動と電子の熱運動」]、確認問題2.2]),
  ([$lambda_"D" omega_"p"$が熱運動の速さになることを示し、温度のある電子の振動の分散関係を説明できる], [ステップ5・6、図2.2、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　プラズマ中の電磁波])[
  電子は、角振動数$omega_"p"$ほどの速さの変化まで、ついていって電荷のかたよりを打ち消せます。では、それより低い角振動数の電磁波は、プラズマの中を進めるでしょうか。

  電子の応答を誘電率に入れて、プラズマの中の電磁波の分散関係を求めます。
]
]
