#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：弦の小さな部分（x から x + Δx）と、両端を引く張力。傾きは見やすいように大げさに描く
#let fig21 = cetz.canvas(length: 1.55cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let U(X) = 0.75 + 0.17 * calc.pow(X - 0.9, 2)
  let dU(X) = 0.34 * (X - 0.9)
  let x1 = 1.7
  let x2 = 3.5
  line((-0.2, 0), (5.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(X => (X, U(X)), 0, 4.4, n: 120, stroke: (paint: c.sub, thickness: 0.7pt))
  curve(X => (X, U(X)), x1, x2, n: 80, stroke: (paint: c.blue, thickness: 1.6pt))
  for (X, l) in ((x1, [$x$]), (x2, [$x + Delta x$])) {
    line((X, 0), (X, U(X)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((X, -0.05), (X, 0.05), stroke: st)
    content((X, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  // 右端：右へ、接線の向き
  let a2 = calc.atan(dU(x2))
  let p2 = (x2, U(x2))
  line(p2, (x2 + 1.3 * calc.cos(a2), U(x2) + 1.3 * calc.sin(a2)), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  line(p2, (x2 + 1.0, U(x2)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc(p2, start: 0deg, stop: a2, radius: 0.62, anchor: "origin", stroke: (paint: c.orange, thickness: 0.6pt))
  content((x2 + 0.68, U(x2) + 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[$alpha(x + Delta x)$])
  content((x2 + 1.3 * calc.cos(a2) + 0.05, U(x2) + 1.3 * calc.sin(a2)), anchor: "west", lab(size: 8pt, fill: c.red)[$S$])
  // 左端：左へ、接線の向き
  let a1 = calc.atan(dU(x1))
  let p1 = (x1, U(x1))
  line(p1, (x1 - 1.3 * calc.cos(a1), U(x1) - 1.3 * calc.sin(a1)), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  line(p1, (x1 + 0.95, U(x1)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc(p1, start: 0deg, stop: a1, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.6pt))
  content((x1 + 0.8, U(x1) + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$alpha(x)$])
  content((x1 - 1.3 * calc.cos(a1) - 0.05, U(x1) - 1.3 * calc.sin(a1)), anchor: "east", lab(size: 8pt, fill: c.red)[$S$])
  content((0.15, U(0.15) + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$u(x, t)$])
})

// 図2.2：張った軽い糸に、間隔 a でビーズを通した列。糸の向きの張力 S が、ビーズを縦に引く
#let fig22 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let ys = (0, 0.55, 1.25, 0.95, 0.15, 0)
  let sx = 1.3
  line((-0.3, 0), (5 * sx + 0.4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  for i in range(0, 5) {
    line((i * sx, ys.at(i)), ((i + 1) * sx, ys.at(i + 1)), stroke: (paint: c.sub, thickness: 0.8pt))
  }
  rect((-0.25, -0.35), (0, 0.35), fill: c.sub.lighten(60%), stroke: none)
  rect((5 * sx, -0.35), (5 * sx + 0.25, 0.35), fill: c.sub.lighten(60%), stroke: none)
  for i in range(1, 5) {
    circle((i * sx, ys.at(i)), radius: 0.11, fill: c.blue, stroke: none)
  }
  // ビーズ n = 2 にはたらく2つの張力
  let p = (2 * sx, ys.at(2))
  for j in (1, 3) {
    let dx = (j - 2) * sx
    let dy = ys.at(j) - ys.at(2)
    let l = calc.sqrt(dx * dx + dy * dy)
    line(p, (2 * sx + 0.95 * dx / l, ys.at(2) + 0.95 * dy / l), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  }
  content((2 * sx - 0.55, ys.at(2) + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.red)[$S$])
  content((2 * sx + 0.6, ys.at(2) + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.red)[$S$])
  line((2 * sx, 0), (2 * sx, ys.at(2) - 0.12), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  content((2 * sx + 0.08, 0.45), anchor: "west", lab(size: 8pt, fill: c.blue)[$u_n$])
  line((3 * sx, -0.45), (4 * sx, -0.45), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((3.5 * sx, -0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
})

#opener(no: 2, title: [張られた弦], subtitle: [小さな部分に運動方程式を立てると、同じ波動方程式が出てくる])

#goals(time: [80〜100分],
  [張られた弦の小さな部分にはたらく張力を、弦の傾きで表し、小角近似で縦向きの合力を求められる],
  [#strong[弦の運動方程式]を導き、それが波動方程式で、波の速さが $v = sqrt(S \/ rho)$ であることを示せる],
  [傾きを小さいとした近似と、重力を無視した近似が成り立つことを、数で確かめられる],
)

#prereq[第1節（波動方程式）、第2巻第8節（小角近似）、第1巻第7節（運動方程式、張力）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、おもりの列の極限として波動方程式を得ました。おもりのずれは、列の向きでした。ギターの弦では、弦は張られた向きに垂直にずれます。

このように、ずれが伝わる向きに垂直な波を横波、第1節のように伝わる向きのずれの波を縦波と呼びます。

この節では、図の上下（$u$ の向き）を「縦」、左右（$x$ の向き）を「横」と呼びます。縦波・横波の「縦」「横」とは別の意味です。

この節では、弦を、はじめからなめらかにつながった物体として扱います。弦の小さな部分を1つ取り出し、その部分に運動方程式を立てるのです。

物体や空間を小さな部分に分けて、部分ごとに式を立てる考え方は、この先、膜や流体や電磁場まで、何度も使います。

弦の場合、結果はやはり波動方程式で、波の速さが、弦の張力と線密度で決まることがわかります。張力は、第1巻などでは $T$ と書きましたが、この巻では $T$ を透過率（第8節）に使うので、$S$ と書きます。

#recall(src: [第1節、第2巻第8節、第1巻第7節])[
  - 波動方程式（第1節）：$partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ です。線密度（長さ1あたりの質量）を $rho$ と書きます。
  - 小角近似（第2巻第8節）：角 $alpha$（弧度法）が小さいとき、$sin alpha approx alpha$、$tan alpha approx alpha$、$cos alpha approx 1 - alpha^2 \/ 2$ です。
  - 運動方程式と張力（第1巻第7節）：物体の質量と加速度の積は、はたらく力の合計に等しくなります。ぴんと張った糸は、つながった物体を、糸の向きに引きます。この力の大きさが張力です。
  - 曲線の傾き（高校の数学）：グラフ $y = f(x)$ の接線と $x$ 軸のなす角を $alpha$ とすると、$tan alpha = f'(x)$ です（この「′」は $x$ での微分です）。
]

#part[弦の小さな部分]

#step(1, [弦のずれを、関数で表す])[
  張力 $S$、線密度 $rho$ の弦を、$x$ 軸に沿って張ります。弦の点が $x$ 軸に垂直な向きにずれる横波だけを考え、場所 $x$ の点の時刻 $t$ でのずれを $u(x, t)$ とします。

  時刻 $t$ の弦の形は、グラフ $y = u(x, t)$ です（図2.1）。弦の傾きは小さく、重力は無視します（どちらも、ステップ4で確かめます）。

  弦のうち、$x$ から $x + Delta x$ までの小さな部分を考えます。この部分の質量は $rho Delta x$ です（曲がっている分だけ長さは $Delta x$ より長くなりますが、その違いは、傾きが小さいと無視できます。下の「手が止まりやすいところ」）。
]

#step(2, [両端を引く張力の、縦の成分])[
  この部分は、右どなりの部分に右端を、左どなりの部分に左端を、それぞれ大きさ $S$ の張力で、弦の接線の向きに引かれています（図2.1）。

  接線と $x$ 軸のなす角を $alpha(x)$ とすると、$tan alpha = partial u \/ partial x$ です（$t$ を止めたときの、グラフの傾き）。

  - 右端の力は、接線に沿って右へ引くので、縦（$u$ の向き）の成分は $S sin alpha(x + Delta x)$ です（$alpha$ は、右上がりなら正、右下がりなら負の角です）。
  - 左端の力は、接線に沿って左へ引くので、縦の成分は $-S sin alpha(x)$ です。

  傾きが小さいので、小角近似で $sin alpha approx tan alpha = partial u \/ partial x$ とすると、縦の力の合計は
  $ S [(partial u) / (partial x) (x + Delta x) - (partial u) / (partial x) (x)] approx S (partial^2 u) / (partial x^2) Delta x $
  です（$Delta x$ が小さいとき、$partial u \/ partial x$ の差は、その傾き $partial^2 u \/ partial x^2$ と $Delta x$ の積です）。
]

#zu("2.1", fig21, [張られた弦の、$x$ から $x + Delta x$ までの部分（青の太線）。両端は、となりの部分から接線の向きに大きさ $S$ の張力で引かれる（赤）。角 $alpha$ は、見やすいように大げさに描いた。2つの張力の縦の成分の差が、この部分を縦に動かす。])

#step(3, [運動方程式を立てる])[
  この部分の縦の加速度は $partial^2 u \/ partial t^2$ です（$x$ を止めて $t$ で2回微分）。運動方程式は
  $ rho Delta x (partial^2 u) / (partial t^2) = S (partial^2 u) / (partial x^2) Delta x $
  で、両辺を $rho Delta x$ で割ると
  $ (partial^2 u) / (partial t^2) = S / rho (partial^2 u) / (partial x^2) $
  です。第1節の波動方程式で、$v^2 = S \/ rho$ としたものになりました。

  横（$x$ の向き）の力の合計は
  $ S cos alpha(x + Delta x) - S cos alpha(x) $
  です。小角近似で $cos alpha approx 1 - alpha^2 \/ 2$ なので、この差には $alpha$ の2乗の項しか残りません。傾きが小さいとき、弦の点は横には動かず、縦にだけ動くと考えてよいのです。
]

#definition(title: [定義　弦の運動方程式])[
  張力 $S$、線密度 $rho$ の弦で、傾きが小さい、$x$ 軸に垂直なずれ $u(x, t)$ が満たす
  $ rho (partial^2 u) / (partial t^2) = S (partial^2 u) / (partial x^2) $
  を、#strong[弦の運動方程式]（equation of motion of a string）と呼びます。

  これは波動方程式で、波の速さは $v = sqrt(S \/ rho)$ です。
]

#readeq[
  - #strong[意味]：張力は、曲がった弦をまっすぐに戻そうとします。谷になったところ（$partial^2 u \/ partial x^2 > 0$）は上へ、山になったところは下へ加速されます。
  - #strong[単位]：$S \/ rho$ の単位は $"N/(kg/m)" = "N" dot "m/kg" = "m"^2"/s"^2$（$1 "N" = 1 "kg" dot "m/s"^2$）で、$v$ は m/s です。
  - #strong[確かめ]：強く張るほど（$S$ が大きいほど）波は速く、重い弦ほど（$rho$ が大きいほど）遅くなります。ギターの低い音の弦が太く重いのは、同じ長さと同じくらいの張力で、遅い波（低い音）を作るためです。
]

#stuck[
  #qa(
    [張力は、弦のどの点でも同じ大きさ $S$ だとしてよいのですか。],
    [弦の各点は横には動かないので、横の力はつり合い、張力の横の成分$S cos alpha$はどの点でも同じです。$cos alpha approx 1 - alpha^2 \/ 2$なので、張力の大きさが場所によって変わる割合は傾きの2乗に比例します。縦の力を傾きの1乗まで求めるときは、この違いを無視できます。],
  )
  #qa(
    [曲がった部分の長さは $Delta x$ より長いので、質量は $rho Delta x$ より大きいのではありませんか。],
    [長さは $Delta x sqrt(1 + (partial u \/ partial x)^2) approx Delta x (1 + (partial u \/ partial x)^2 \/ 2)$ で、$Delta x$ との違いは、傾きの2乗の割合です。傾きが0.05なら0.13%しか違わないので、$rho Delta x$ としてかまいません。],
  )
]

#example("read-3",title: [ギターの弦])[
  張力 $S = 90$~N、線密度 $rho = 1.0 times 10^(-3)$~kg/m の弦では
  $ v = sqrt(S / rho) = sqrt(90 / (1.0 times 10^(-3))) "m/s" = sqrt(9.0 times 10^4) "m/s" = 300 "m/s" $
  です。空気中の音の速さ（およそ 340~m/s）と同じくらいの速さです。同じ張力で、線密度が4倍の弦にすると、$v$ は半分の 150~m/s になります。
]

#part[近似を確かめる]

#step(4, [弦の傾きや重力の影響はどれくらいか])[
  - #strong[傾き]：ステップ2の小角近似で無視したのは、$sin alpha$ と $tan alpha$ の違いで、$tan alpha$ に対して $alpha^2 \/ 2$ ほどの割合です。ギターの弦を、長さ 0.65~m のまん中で 3~mm ずらしても、傾きはおよそ $0.003 \/ 0.33 approx 0.01$ で、無視した割合は $alpha^2 \/ 2 approx 5 times 10^(-5)$ です。
  - #strong[重力]：長さ1あたりの重力 $rho g$ は、長さ1あたりの張力の縦の成分 $S partial^2 u \/ partial x^2$ がそれとつり合う形まで、弦をたるませるだけです。そのたるみは、確認問題2.3で求めるように $rho g L^2 \/ (8 S)$ です。ギターの弦では
    $ (rho g L^2) / (8 S) = (1.0 times 10^(-3) times 9.8 times 0.65^2) / (8 times 90) "m" approx 6 times 10^(-6) "m" $
    で、振動の大きさ（mm ほど）よりずっと小さいので、無視できます。張力が弱いロープや長い鎖では、重力によるたるみを無視できません（確認問題2.4）。
]

#misread[
  「強くはじくほど、波は速く伝わる」は誤りです。波の速さ $v = sqrt(S \/ rho)$ は、弦の張力と線密度だけで決まり、ずれの大きさによりません。

  強くはじくと、ずれが大きくなるだけです（傾きが小さく、張力が変わらないあいだは）。
]

#part[第1節のおもりの列とのつながり]

#step(5, [糸に通したビーズの列])[
  質量の無視できる糸を張力 $S$ で張り、質量 $m$ のビーズを間隔 $a$ で通します（図2.2）。

  ビーズ $n$ の縦のずれを $u_n$ とします。ビーズ $n$ から右どなりへの糸は、傾きが $(u_(n + 1) - u_n) \/ a$ の直線です。

  傾きが小さいので、ビーズ $n$ を右の糸が引く力の縦の成分は $S (u_(n + 1) - u_n) \/ a$、左の糸が引く力の縦の成分は $-S (u_n - u_(n - 1)) \/ a$ です。運動方程式は
  $ m u''_n = S / a (u_(n + 1) - 2 u_n + u_(n - 1)) $
  で、第1節のおもりの列で、ばね定数を $k = S \/ a$ としたものと同じ形です。連続極限での波の速さは
  $ v^2 = (k a) / rho = S / rho quad (rho = m \/ a) $
  で、ステップ3と一致します。$k a = S$ は $a$ によらないので、張力を変えずにビーズを細かくしていくこと（$rho = m \/ a$ は一定）が、そのまま第1節の連続極限になります。

  弦の運動方程式は、ビーズの列の連続極限でもあります。
]

#zu("2.2", fig22, [張った軽い糸に、間隔 $a$ でビーズ（青）を通した列。ビーズ $n$ は、左右の糸から、糸の向きに大きさ $S$ の張力で引かれる（赤）。2つの力の縦の成分の差が、ビーズを縦に動かす。])

#summary[張られた弦の小さな部分に運動方程式を立て、傾きが小さいとして縦の力を求めると、波動方程式 $rho partial^2 u \/ partial t^2 = S partial^2 u \/ partial x^2$ が出ます。波の速さは $sqrt(S \/ rho)$ です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  線密度 $rho = 1.0 times 10^(-3)$~kg/m の弦を、張力 $S = 40$~N で張ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　弦を伝わる波の速さ $v$ を求めなさい。],
    [(2)　同じ弦で、波の速さを2倍にするには、張力をいくらにすればよいですか。],
    [(3)　長さ 0.50~m の弦の両端を同じ高さに固定し、中央を 2.0~mm 引き上げて左右を直線にします。その傾きの大きさと、ステップ2の小角近似で無視した割合 $alpha^2 \/ 2$ を見積もりなさい。],
  )
]

#exercise("s2.2", [2.2])[
  密度 $7.9 times 10^3$~kg/m³ の鋼でできた、直径 0.50~mm の針金を、張力 100~N で張ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　針金の線密度 $rho$ を求めなさい。],
    [(2)　針金を伝わる横波の速さを求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  両端を、同じ高さの2点 $x = 0$ と $x = L$ に固定した弦（張力 $S$、線密度 $rho$）が、重力（重力加速度 $g$）でわずかにたるみ、静止しています。上向きを $u$ の正の向きとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ2と同じように考えて、弦の形が $S dif^2 u \/ upright(d) x^2 = rho g$ を満たすことを説明しなさい。],
    [(2)　$u(0) = u(L) = 0$ を満たす解を求め、まん中でのたるみの大きさが $rho g L^2 \/ (8 S)$ であることを示しなさい。],
  )
]

#exercise("s2.4", [2.4])[
  線密度 $rho$ の長い鎖を、上端を固定して鉛直につるします。鎖の下端から上へ測った距離を $x$ とし、鎖の水平のずれを $u(x, t)$ とします。鉛直からの傾き $|partial u \/ partial x|$ は1より十分小さいとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　位置 $x$ での鎖の張力 $S(x)$ は、その下の部分の重さに等しいことから、$S(x) = rho g x$ であることを説明しなさい。],
    [(2)　張力が場所によって変わるとき、$x$ から $x + Delta x$ までの部分を水平に引く力の合計が $(partial \/ partial x)(S partial u \/ partial x) Delta x$ になることを、ステップ2と同じように考えて説明しなさい。それを使って、運動方程式が $partial^2 u \/ partial t^2 = g (partial \/ partial x)(x partial u \/ partial x)$ になることを示しなさい。],
  )
]

#deepdive[
  弦の運動方程式は、張力が変わらず、傾きが小さいときの近似です。大きく振ると、弦が伸びて張力が増え、傾きの3乗に比例する力が加わります。

  この項があると、重ね合わせの原理が成り立たなくなり、波の形が少しずつ崩れていきます。また、太い弦や金属の棒は、曲げに逆らう硬さをもちます。

  その効果は $partial^4 u \/ partial x^4$ の項になり、ピアノの高い倍音の振動数が、基本振動数の#box[整数倍]からわずかにずれる原因になります。

  曲げの硬さを決める弾性定数は、第59巻第11節「弾性体」で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([弦の小さな部分にはたらく張力を傾きで表し、縦の合力を求められる], [ステップ1・2、図2.1、手が止まりやすいところ、確認問題2.3]),
  ([弦の運動方程式を導き、波の速さ $sqrt(S \/ rho)$ を求められる], [ステップ3・5、弦の運動方程式の定義、式を読む、#study-ref("read-3")[解説例「ギターの弦」]、確認問題2.1・2.2・2.4]),
  ([傾きと重力を無視した近似が成り立つことを、数で確かめられる], [ステップ4、よくある誤解、確認問題2.1(3)・2.3]),
)

#nextsec([第3節　ダランベールの解])[
  弦も、おもりの列の極限も、同じ波動方程式に従います。次の節では、この方程式の解を、すべて書き下します。

  どんな解も、形を変えずに右へ進む波と、左へ進む波の和になり、$v$ がその進む速さであることがわかります。
]
]
