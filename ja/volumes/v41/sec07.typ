#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：動径の確率密度P(r) = r²|R_nl|²（a_0を単位）。左はn = 1、2（1s青、2s橙、2p緑）、右はn = 3（3s青、3p橙、3d緑）。
// 1sの山はr = a_0。距離の向きの節の数はn − l − 1。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：n = 1, 2
  let sx = 0.3
  let sy = 4.0
  line((0, 0), (15 * sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.6 * sy + 0.3), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((15 * sx + 0.35, 0), anchor: "west", lab(size: 8pt)[$r slash a_0$])
  content((0, 0.6 * sy + 0.32), anchor: "south", lab(size: 8pt)[$a_0 P(r)$])
  for t in (5, 10, 15) {
    line((t * sx, 0), (t * sx, -0.07), stroke: 0.6pt + c.sub)
    content((t * sx, -0.1), anchor: "north", lab(size: 8pt)[$#t$])
  }
  for v in (0.2, 0.4) {
    line((0, v * sy), (-0.07, v * sy), stroke: 0.6pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
  }
  fplot(p => 4 * p * p * calc.exp(-2 * p), 0, 15, sx: sx, sy: sy, n: 150, stroke: 1.0pt + c.blue)
  fplot(p => p * p * (2 - p) * (2 - p) * calc.exp(-p) / 8, 0, 15, sx: sx, sy: sy, n: 150, stroke: 1.0pt + c.orange)
  fplot(p => calc.pow(p, 4) * calc.exp(-p) / 24, 0, 15, sx: sx, sy: sy, n: 150, stroke: 1.0pt + c.green)
  content((1.55 * sx, 0.56 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[1s])
  content((8.6 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[2s])
  content((4.2 * sx, 0.228 * sy), anchor: "south", lab(size: 8pt, fill: c.green)[2p])
  // 右：n = 3
  let ox = 6.4
  let sx2 = 0.15
  let sy2 = 20.0
  line((ox, 0), (ox + 30 * sx2 + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((ox, 0), (ox, 0.12 * sy2 + 0.3), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((ox + 30 * sx2 + 0.35, 0), anchor: "west", lab(size: 8pt)[$r slash a_0$])
  content((ox, 0.12 * sy2 + 0.32), anchor: "south", lab(size: 8pt)[$a_0 P(r)$])
  for t in (10, 20, 30) {
    line((ox + t * sx2, 0), (ox + t * sx2, -0.07), stroke: 0.6pt + c.sub)
    content((ox + t * sx2, -0.1), anchor: "north", lab(size: 8pt)[$#t$])
  }
  for v in (0.05, 0.1) {
    line((ox, v * sy2), (ox - 0.07, v * sy2), stroke: 0.6pt + c.sub)
    content((ox - 0.1, v * sy2), anchor: "east", lab(size: 8pt)[$#v$])
  }
  let f3s = p => 4 / 27 * calc.pow(1 - 2 * p / 3 + 2 * p * p / 27, 2) * p * p * calc.exp(-2 * p / 3)
  let f3p = p => 32 / 2187 * calc.pow(p, 4) * calc.pow(1 - p / 6, 2) * calc.exp(-2 * p / 3)
  let f3d = p => 8 / 98415 * calc.pow(p, 6) * calc.exp(-2 * p / 3)
  curve(p => (ox + p * sx2, f3s(p) * sy2), 0, 30, n: 200, stroke: 1.0pt + c.blue)
  curve(p => (ox + p * sx2, f3p(p) * sy2), 0, 30, n: 200, stroke: 1.0pt + c.orange)
  curve(p => (ox + p * sx2, f3d(p) * sy2), 0, 30, n: 200, stroke: 1.0pt + c.green)
  content((ox + 16.5 * sx2, 0.105 * sy2), anchor: "west", lab(size: 8pt, fill: c.blue)[3s])
  content((ox + 3.6 * sx2, 0.065 * sy2), anchor: "east", lab(size: 8pt, fill: c.orange)[3p])
  content((ox + 9.0 * sx2, 0.116 * sy2), anchor: "south", lab(size: 8pt, fill: c.green)[3d])
})

// 図7.2：x z平面の上の確率密度 |ψ|²を、点の濃さで描いたもの（点は、決まった手順の擬似乱数で、密度に比例する割合で選んだ）。
// 左は1s（|ψ|² ∝ e^{−2r/a_0}、−3a_0 < x, z < 3a_0）、右は2pのm = 0（|ψ|² ∝ z² e^{−r/a_0}、−10a_0 < x, z < 10a_0）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panels = (
    (0.0, 3.0, 0.5, [1s（$-3 a_0$〜$3 a_0$）]),
    (4.2, 10.0, 0.15, [2p、$m = 0$（$-10 a_0$〜$10 a_0$）]),
  )
  for (cx, half, sc, t) in panels {
    rect((cx - half * sc, -half * sc), (cx + half * sc, half * sc), stroke: 0.5pt + c.line)
    line((cx, -half * sc), (cx, half * sc), stroke: (paint: c.line, thickness: 0.4pt, dash: "dashed"))
    content((cx, half * sc + 0.05), anchor: "south", lab(size: 8pt)[$z$])
    content((cx, -half * sc - 0.08), anchor: "north", lab(size: 8pt)[#t])
  }
  let pts1 = ()
  let pts2 = ()
  let s = 12345
  for i in range(12000) {
    s = calc.rem(s * 48271, 2147483647)
    let x = (s / 2147483647 * 2 - 1) * 3.0
    s = calc.rem(s * 48271, 2147483647)
    let z = (s / 2147483647 * 2 - 1) * 3.0
    s = calc.rem(s * 48271, 2147483647)
    let u = s / 2147483647
    if u < calc.exp(-2 * calc.sqrt(x * x + z * z)) { pts1.push((x * 0.5, z * 0.5)) }
  }
  for i in range(12000) {
    s = calc.rem(s * 48271, 2147483647)
    let x = (s / 2147483647 * 2 - 1) * 10.0
    s = calc.rem(s * 48271, 2147483647)
    let z = (s / 2147483647 * 2 - 1) * 10.0
    s = calc.rem(s * 48271, 2147483647)
    let u = s / 2147483647
    if u * 4 * calc.exp(-2) < z * z * calc.exp(-calc.sqrt(x * x + z * z)) { pts2.push((4.2 + x * 0.15, z * 0.15)) }
  }
  for p in pts1 { circle(p, radius: 0.016, fill: c.blue, stroke: none) }
  for p in pts2 { circle(p, radius: 0.016, fill: c.blue, stroke: none) }
})

#opener(no: 7, title: [水素原子の波動関数], subtitle: [動径関数を作り、電子の広がりを確率の分布で見る])

#goals(time: [80〜100分],
  [漸化式から$n <= 3$の動径関数を作って規格化し、#strong[水素原子の波動関数]を$R_(n l) Y_(l m)$の形で書ける],
  [動径の確率密度から、いちばん見つかりやすい距離と距離の期待値を求め、節の数を説明できる],
  [$1 slash r$の期待値からポテンシャルエネルギーの期待値を求め、運動エネルギーとの関係を確かめられる],
)

#prereq[第6節（漸化式、主量子数）、第4節（球面調和関数）、第10巻第7節（ガンマ関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節では、水素原子のエネルギーを求めました。けれども、電子が原子核からどれくらいの距離にいるのか、原子の大きさや形はどうなっているのかは、波動関数を見ないとわかりません。

第6節の漸化式から$n<=3$の波動関数を作ります。電子が見つかりやすい距離と、距離の平均がどれほど違うかを調べましょう。

#recall(src: [第6節、第4節、第10巻第7節])[
  - 水素原子（第6節）：$rho = r slash a_0$で、$u = r R = rho^(l + 1) ee^(-rho slash n) f(rho)$、$f = sum c_k rho^k$は漸化式$c_(k + 1) = 2 (kappa (k + l + 1) - 1) c_k slash ((k + 1)(k + 2 l + 2))$（$kappa = 1 slash n$）で決まる$n - l - 1$次の多項式です。エネルギーは$E_n = -E_"R" slash n^2$で、$E_"R" = e^2 slash (8 pi epsilon_0 a_0) approx 13.6$~eVです。
  - 球面調和関数（第4節）：$Y_(l m)$は球面の上で規格化されていて、$integral |Y_(l m)|^2 dif Omega = 1$です。
  - ガンマ関数（第10巻第7節）：$integral_0^infinity x^j ee^(-x) dif x = j!$です（主量子数の$n$と分けて$j$と書きます）。$x = alpha r$と置きかえると、$integral_0^infinity r^j ee^(-alpha r) dif r = j! slash alpha^(j + 1)$です。
]

#part[動径関数を作る]

#step(1, [規格化の条件])[
  波動関数を$psi = R(r) Y_(l m) (theta, phi)$と書くと、$dif V = r^2 dif r dif Omega$なので
  $ integral |psi|^2 dif V = integral_0^infinity |R|^2 r^2 dif r times integral |Y_(l m)|^2 dif Omega = integral_0^infinity |R|^2 r^2 dif r $
  です。$R$は、$integral_0^infinity |R|^2 r^2 dif r = 1$となるように規格化します。
]

#step(2, [$n = 1$の動径関数])[
  $n = 1$では$l = 0$だけで、$f = 1$です。$R = u slash r$なので、$R_(1 0) = C ee^(-r slash a_0)$です。思い出そうの積分で$j = 2$、$alpha = 2 slash a_0$とおくと
  $ integral_0^infinity C^2 ee^(-2 r slash a_0) r^2 dif r = C^2 (2!) / (2 slash a_0)^3 = (C^2 a_0^3) / 4 = 1 $
  なので、$C = 2 a_0^(-3 slash 2)$です。
]

#step(3, [$n = 2$と$n = 3$])[
  第6節の漸化式で、$f$を求めます。$n = 2$、$l = 0$では$f = 1 - rho slash 2$（確認問題6.2）、$l = 1$では$f = 1$です。$n = 3$、$l = 0$では、$kappa = 1 slash 3$で
  $ c_1 = (2 (1 / 3 - 1)) / (1 times 2) = -2 / 3, quad c_2 = (2 (2 / 3 - 1)) / (2 times 3) c_1 = 2 / 27 $
  なので、$c_0 = 1$として$f = 1 - 2 rho slash 3 + 2 rho^2 slash 27$です。$l = 1$では
  $ c_1 = (2 (2 / 3 - 1)) / (1 times 4) = -1 / 6 $
  で$f = 1 - rho slash 6$、$l = 2$では$f = 1$です。$R = u slash r prop rho^l ee^(-rho slash n) f$を、ステップ2と同じ積分で規格化すると、次の定義の式になります。
]

#definition(title: [定義　水素原子の波動関数])[
  水素原子の、エネルギー・$hat(L)^2$・$hat(L)_z$の同時固有関数$psi_(n l m) = R_(n l) (r) Y_(l m) (theta, phi)$を、#strong[水素原子の波動関数]と呼びます。

  $n <= 3$の動径関数は、$rho = r slash a_0$として次のとおりです。
  $ R_(1 0) = 2 a_0^(-3 slash 2) ee^(-rho), quad R_(2 0) = 1 / sqrt(2) a_0^(-3 slash 2) (1 - rho / 2) ee^(-rho slash 2), quad R_(2 1) = 1 / (2 sqrt(6)) a_0^(-3 slash 2) rho ee^(-rho slash 2) $
  $ R_(3 0) = 2 / (3 sqrt(3)) a_0^(-3 slash 2) (1 - (2 rho) / 3 + (2 rho^2) / 27) ee^(-rho slash 3), quad R_(3 1) = 8 / (27 sqrt(6)) a_0^(-3 slash 2) rho (1 - rho / 6) ee^(-rho slash 3) $
  $ R_(3 2) = 4 / (81 sqrt(30)) a_0^(-3 slash 2) rho^2 ee^(-rho slash 3) $
]

#readeq[
  - #strong[名前]：$n = 1$、$l = 0$の状態を1s、$n = 2$、$l = 1$の状態を2pのように、主量子数の数と$l$の文字（第4節）を並べて呼びます。
  - #strong[原点の近く]：$R_(n l) prop r^l$です。s状態（$l = 0$）だけが原点で0でなく、電子が原子核の位置にも見つかります。
  - #strong[節]：$R_(2 0)$は$r = 2 a_0$で、$R_(3 0)$は2か所で0になります。動径方向の節は$n - l - 1$~個です。
]

#part[電子はどこにいるか]

#step(4, [動径の確率密度])[
  向きによらず、電子が$r$と$r + dif r$のあいだに見つかる確率は、厚さ$dif r$の球殻の上で$|psi|^2$を足したもので
  $ P(r) dif r = |R_(n l)|^2 r^2 dif r $
  です（$Y_(l m)$の部分の積分は1）。$P(r)$を、動径の確率密度と呼ぶことにします。1sでは$P(r) = 4 r^2 ee^(-2 r slash a_0) slash a_0^3$で、$P' = 0$から、いちばん見つかりやすい距離は$r = a_0$です。

  ボーア模型の半径と同じですが、電子はそこを回っているのではなく、そのあたりにいる確率が高いということです（図7.1）。
]

#step(5, [距離の期待値])[
  1sの距離の期待値は、思い出そうの積分で
  $ chevron.l r chevron.r = integral_0^infinity r P(r) dif r = 4 / a_0^3 integral_0^infinity r^3 ee^(-2 r slash a_0) dif r = 4 / a_0^3 times (3!) / (2 slash a_0)^4 = 3 / 2 a_0 $
  です。$P(r)$は山の右側に長い裾をひくので、期待値は山の位置$a_0$より大きくなります。ほかの状態でも同じように計算すると、$chevron.l r chevron.r$は2sで$6 a_0$、2pで$5 a_0$、$n = 3$では$10.5 a_0$〜$13.5 a_0$で、$n^2 a_0$の程度で大きくなります。
]

#zu("7.1", fig71, [動径の確率密度$P(r) = r^2 |R_(n l)|^2$（$a_0$を単位）。左は$n = 1$、$2$、右は$n = 3$。1sの山は$r = a_0$にある。同じ$n$では、$l$が小さいほど節が多く、原点の近くにも山がある。])

#step(6, [ポテンシャルエネルギーの期待値])[
  1sで$1 slash r$の期待値を求めると
  $ chevron.l 1 / r chevron.r = 4 / a_0^3 integral_0^infinity r ee^(-2 r slash a_0) dif r = 4 / a_0^3 times 1 / (2 slash a_0)^2 = 1 / a_0 $
  です。ポテンシャルエネルギーの期待値は$chevron.l V chevron.r = -e^2 slash (4 pi epsilon_0 a_0) = -2 E_"R"$で、エネルギー$E_1 = -E_"R"$のちょうど2~倍です。運動エネルギーの期待値は、残りの$chevron.l T chevron.r = E_1 - chevron.l V chevron.r = E_"R"$です。

  $n = 2$、$3$の状態でも$chevron.l 1 slash r chevron.r = 1 slash (n^2 a_0)$となり（$n = 2$は確認問題7.3）、どの状態でも$chevron.l V chevron.r = 2 E_n$、$chevron.l T chevron.r = -E_n$です。
]

#zu("7.2", fig72, [$x z$平面の上の確率密度を、点の濃さで描いたもの（点は、密度に比例する割合で選んだ）。1sは原子核の位置でいちばん濃く、2p（$m = 0$）は$z$軸の向きの2~つのかたまりになる。])

#example("read-7",split:false,title: [1sの電子が$a_0$より内側にいる確率])[
  $r < a_0$に見つかる確率は、$x = 2 r slash a_0$と置きかえて
  $ integral_0^(a_0) 4 / a_0^3 r^2 ee^(-2 r slash a_0) dif r = 1 / 2 integral_0^2 x^2 ee^(-x) dif x = 1 / 2 [-(x^2 + 2 x + 2) ee^(-x)]_0^2 = 1 - 5 ee^(-2) approx 0.32 $
  です。山の位置$a_0$の内側には、約3分の1しかいません。また、陽子（半径約0.84~fm）の中では、$|psi|^2$は原点の値$R_(1 0) (0)^2 |Y_(0 0)|^2 = 1 slash (pi a_0^3)$とほぼ同じなので、そこにいる確率は、陽子の体積をかけて
  $ 1 / (pi a_0^3) times (4 pi) / 3 (0.84 times 10^(-15) "m")^3 = 4 / 3 ((0.84 times 10^(-15)) / (5.29 times 10^(-11)))^3 approx 5 times 10^(-15) $
  です。
]

#stuck[
  #qa(
    [図7.2では1sの点が原点にいちばん多いのに、図7.1の$P(r)$は原点で0です。どちらが正しいのですか。],
    [どちらも正しい図です。図7.2は単位体積あたりの確率$|psi|^2$で、原点でいちばん大きくなります。図7.1は、半径$r$の球殻ぜんぶの確率で、球殻の体積$4 pi r^2 dif r$が原点で0なので、$P(r)$も0になります。],
  )
]

#misread[
  「1sの電子は、半径$a_0$の円の上を回っている」は誤りです。$a_0$は動径の確率密度の山の位置で、電子は原点から遠くまで広がって分布しています。1sの状態の角運動量は0で、回ってもいません。
]

#summary[水素原子の波動関数は$R_(n l) Y_(l m)$で、動径関数は漸化式の多項式と指数関数の積です。\ 1sの動径の確率密度は$r = a_0$で最大で、$chevron.l V chevron.r = 2 E_n$が成り立ちます。]

#exercise("E7-0", [同じ厚さの球殻を比べる],kind:[例題])[
水素原子の1s状態で$R(r)=2 a_0^(-3 slash 2) ee^(-r slash a_0)$です。半径$a_0$と$2 a_0$から外へ同じ厚さ$delta$だけ広がる2つの球殻を考えます。$delta slash a_0 -> 0$の極限で、外の殻で見つかる確率は内の殻の何倍ですか。

2つの位置で単位体積あたりの確率密度を比べた場合はどうですか。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  $rho=r slash a_0$とします。$R_(2 0)=(1-rho slash 2)ee^(-rho slash 2) slash (sqrt(2) a_0^(3 slash 2))$、$R_(3 0) prop (1-2 rho slash 3+2 rho^2 slash 27) ee^(-rho slash 3)$です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$n = 2$、$l = 1$の$f$を漸化式から求め、$R_(2 1) = C rho ee^(-rho slash 2)$を規格化して、$C = a_0^(-3 slash 2) slash (2 sqrt(6))$を示しなさい。],
    [(2)　$R_(2 0)$が規格化されていることを、$integral_0^infinity |R|^2 r^2 dif r$を計算して確かめなさい。],
    [(3)　$R_(3 0)$の動径方向の節の位置を、$a_0$を単位にして求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  $rho=r slash a_0$とし、2pでは$R prop rho ee^(-rho slash 2)$、3dでは$R prop rho^2 ee^(-rho slash 3)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2pと3dの状態で、動径の確率密度の山の位置を求めなさい。],
    [(2)　$l = n - 1$の状態では、山の位置が$n^2 a_0$になることを示しなさい。],
    [(3)　2pの$chevron.l r chevron.r$を求め、(1)の山の位置とくらべなさい。],
  )
]

#exercise("s7.3", [7.3])[
  $E_n=-13.6 "eV" slash n^2$、$V(r)=-2 E_"R" a_0 slash r$、$E_"R"=13.6$~eVです。動径関数は$rho=r slash a_0$として、1sで$ee^(-rho)$、2sで$(1-rho slash 2)ee^(-rho slash 2)$、2pで$rho ee^(-rho slash 2)$に比例します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2sと2pで、$chevron.l 1 slash r chevron.r = 1 slash (4 a_0)$を示しなさい。],
    [(2)　(1)から、$n = 2$の状態の$chevron.l V chevron.r$と$chevron.l T chevron.r$をeVで求めなさい。],
    [(3)　古典力学では、1sのエネルギー$E_1$の電子は、ポテンシャルエネルギーが$E_1$より高い場所（$r > 2 a_0$）には入れません。そこに見つかる確率を求めなさい。],
  )
]

#deepdive[
  動径関数の多項式$f$は、ラゲール陪多項式（associated Laguerre polynomial）と呼ばれる多項式で表せます。

  ここで必要なのは、漸化式の分子が初めて0になるところで級数が終わり、多項式の次数が決まることです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([漸化式から$n <= 3$の動径関数を作り、規格化できる], [ステップ1〜3、定義（水素原子の波動関数）、式を読む、確認問題7.1]),
  ([動径の確率密度から、いちばん見つかりやすい距離と期待値を求め、節の数を説明できる], [式を読む、ステップ4・5、図7.1・7.2、#study-ref("read-7")[解説例「1sの電子が$a_0$より内側にいる確率」]、手が止まりやすいところ、よくある誤解、確認問題7.1(3)・7.2]),
  ([$1 slash r$の期待値からポテンシャルエネルギーの期待値を求められる], [ステップ6、確認問題7.3]),
)

#nextsec([第8節　3~次元の調和振動子])[
  3~つの向きにばねがついた粒子を、直交座標と球座標の2~通りで解きます。2~つの解き方で、状態の数の数え方がそろうことを確かめます。
]
]
