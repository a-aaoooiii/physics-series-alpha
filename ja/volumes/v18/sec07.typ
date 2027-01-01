#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "fieldlines.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1(a)：直線の4重極（z 軸の上に q、−2q、q）の電場の流線。電荷を含む平面の中で描く（縦が z）。
#let fig71a = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let d = 0.5
  let chs = ((0.0, d, 1.0), (0.0, 0.0, -2.0), (0.0, -d, 1.0))
  let (bx, by) = (1.35, 1.35)
  for (cy, a0) in ((d, 15deg), (-d, -15deg)) {
    for p in starts(0, cy, 12, r0: 0.09, a0: a0) {
      let pts = trace(chs, p, h: 0.01, n: 900, bx: bx, by: by, stop: 0.08)
      fline(pts, at: 0.3)
    }
  }
  charge((0, d), 1, r: 0.09)
  charge((0, 0), -1, r: 0.1)
  charge((0, -d), 1, r: 0.09)
  content((0.13, d + 0.1), anchor: "south-west", box(fill: white, inset: 0.6pt, lab(size: 8pt)[$q$]))
  content((0.15, 0.1), anchor: "south-west", box(fill: white, inset: 0.6pt, lab(size: 8pt)[$-2 q$]))
  content((0.13, -d - 0.1), anchor: "north-west", box(fill: white, inset: 0.6pt, lab(size: 8pt)[$q$]))
})
// 図7.1(b)：遠くのポテンシャルの向きによる変わり方 3cos²θ − 1。原点からの距離が |3cos²θ − 1| に比例する曲線。
// 正の部分（z 軸のまわり）を赤、負の部分（真ん中の平面のまわり）を青で塗る。0 になる向き θ ≈ 54.7° を破線で示す。
#let fig71b = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let k = 0.55
  let lobe(t0, t1, col) = {
    let n = 60
    let pts = range(n + 1).map(i => {
      let t = t0 + (t1 - t0) * i / n
      let rr = k * calc.abs(3 * calc.cos(t) * calc.cos(t) - 1)
      (rr * calc.sin(t), rr * calc.cos(t))
    })
    line(..pts, close: true, fill: col.transparentize(75%), stroke: (paint: col, thickness: 0.8pt))
  }
  let t0 = calc.acos(1 / calc.sqrt(3))
  lobe(-t0, t0, c.red)
  lobe(180deg - t0, 180deg + t0, c.red)
  lobe(t0, 180deg - t0, c.blue)
  lobe(180deg + t0, 360deg - t0, c.blue)
  line((0, -1.3), (0, 1.3), stroke: (paint: c.sub, thickness: 0.4pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, 1.3), anchor: "north-west", lab[$z$])
  for s in (1, -1) {
    for u in (1, -1) {
      line((0, 0), (s * 1.05 * calc.sin(t0), u * 1.05 * calc.cos(t0)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    }
  }
  arc((0, 0), start: 90deg - t0, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.38, 0.76), anchor: "west", lab(size: 8pt)[$54.7 degree$])
  content((-0.42, 1.05), anchor: "center", lab(fill: c.red)[$+$])
  content((-0.95, 0.25), anchor: "center", lab(fill: c.blue)[$-$])
})

#opener(no: 7, title: [多重極展開], subtitle: [遠くから見た電荷の集まりを、全電荷・双極子・4重極で表す])

#goals(time: [70〜90分],
  [$1 \/ abs(bold(r) - bold(r)')$ を $r' \/ r$ について2次まで展開し、電荷の集まりの遠くのポテンシャルを、全電荷、双極子、#strong[4重極]の項に分けられる（#strong[多重極展開]）],
  [電荷の配置から4重極モーメントを計算し、その性質（対称で、対角の和が0）を説明できる],
  [項ごとの弱まり方を説明し、0でない最初の項が遠くのポテンシャルを決めることを使える],
)

#prereq[第17巻第8・10節（ポテンシャルの重ね合わせ、電気双極子）、第8巻第7節（クロネッカーのデルタ）、第9巻第3節（実対称行列の対角化）、第13巻第7節（慣性テンソル）、第2巻第4節（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

分子や原子核のような小さな電荷の集まりを遠くから見ると、細かな配置は見分けられません。第17巻第10節では、全電荷がつくる $1 \/ r$ のポテンシャルの次に、双極子がつくる $1 \/ r^2$ のポテンシャルが現れることを見ました。

けれども、二酸化炭素の分子のように、全電荷も双極子モーメントも0の分子もあります。そのような分子のまわりにも、電場はできます。

この節では、遠くのポテンシャルの展開をもう1段進め、双極子の次の項（4重極の項）を求めます。展開のそれぞれの項は、電荷の分布の「形」を表す量で決まり、遠くなるほど速く弱まります。

#recall(src: [第2巻第4節、第8巻第7節、第9巻第3節、第13巻第7節、第17巻第8・10節])[
  - ポテンシャルの重ね合わせ（第17巻第8節）：点 $bold(r)_a$ にある電荷 $q_a$（$a = 1, dots, N$）のポテンシャルは、$phi(bold(r)) = sum_a q_a \/ (4 pi epsilon_0 abs(bold(r) - bold(r)_a))$ です。
  - 電気双極子（第17巻第10節）：原点の近くに集まった電荷の、遠くのポテンシャルは、$1 \/ abs(bold(r) - bold(r)_a)$ の1次の近似から
    $ phi approx Q / (4 pi epsilon_0 r) + (bold(p) dot hat(bold(r))) / (4 pi epsilon_0 r^2), quad Q = sum_a q_a, quad bold(p) = sum_a q_a bold(r)_a $
    でした。全電荷 $Q$ が0なら、$bold(p)$ は原点の選び方によりません。
  - テイラー展開（第2巻第4節）：$epsilon$ が小さいとき、次の近似が成り立ちます。
    $ (1 + epsilon)^n approx 1 + n epsilon + (n(n - 1)) / 2 epsilon^2 $
  - クロネッカーのデルタ（第8巻第7節）：$j = k$ なら $delta_(j k) = 1$、$j != k$ なら0です。
  - 実対称行列の対角化（第9巻第3節）：実対称行列 $A$ は、直交行列 $P$ を選ぶと $P^upright(T) A P$ を対角行列にできます。座標軸を回すことにあたります。
  - 慣性テンソル（第13巻第7節）：$I_(j k) = sum_a m_a (r_a^2 delta_(j k) - x_(a j) x_(a k))$ は実対称行列で、対角行列にする座標軸を主軸と呼びました。
]

この節では、電荷の番号に $a$ を、ベクトルの成分の番号に $j$、$k$（1、2、3 が $x$、$y$、$z$）を使います。

$bold(r)_a$ の $j$ 成分を $x_(a j)$、$hat(bold(r))$ の $j$ 成分を $hat(r)_j$、$bold(r)_a$ の大きさを $r_a$ と書きます。

#part[2次までの展開]

#step(1, [距離の逆数を2次まで展開する])[
  $bold(r)'$ の大きさ $r'$ が、$r$ よりずっと小さいとします。
  $ abs(bold(r) - bold(r)')^2 = r^2 - 2 bold(r) dot bold(r)' + r'^2 = r^2 (1 + epsilon), quad epsilon = -(2 hat(bold(r)) dot bold(r)') / r + r'^2 / r^2 $
  です。$n = -1 \/ 2$ のテイラー展開で
  $ 1 / abs(bold(r) - bold(r)') = 1 / r (1 + epsilon)^(-1\/2) approx 1 / r (1 - epsilon / 2 + 3 / 8 epsilon^2) $
  です。$r' \/ r$ について2次の項まで残します。$-epsilon \/ 2 = (hat(bold(r)) dot bold(r)') \/ r - r'^2 \/ (2 r^2)$ で、$epsilon^2$ のうち2次の項は $4 (hat(bold(r)) dot bold(r)')^2 \/ r^2$ だけです（残りは3次と4次）。したがって
  $ 1 / abs(bold(r) - bold(r)') approx 1 / r + (hat(bold(r)) dot bold(r)') / r^2 + (3 (hat(bold(r)) dot bold(r)')^2 - r'^2) / (2 r^3) $
  です。はじめの2つの項は第17巻第10節と同じで、3つめが新しい項です。
]

#step(2, [電荷の集まりのポテンシャル])[
  ステップ1の $bold(r)'$ を $bold(r)_a$ にして、ポテンシャルの重ね合わせに入れると
  $ phi(bold(r)) approx 1 / (4 pi epsilon_0) (Q / r + (bold(p) dot hat(bold(r))) / r^2 + 1 / (2 r^3) sum_a q_a (3 (hat(bold(r)) dot bold(r)_a)^2 - r_a^2)) $
  です。3つめの項を成分で書きます。$(hat(bold(r)) dot bold(r)_a)^2 = sum_j sum_k hat(r)_j hat(r)_k x_(a j) x_(a k)$ で、$sum_j hat(r)_j^2 = 1$ から $r_a^2 = r_a^2 sum_j sum_k hat(r)_j hat(r)_k delta_(j k)$ と書けるので
  $ sum_a q_a (3 (hat(bold(r)) dot bold(r)_a)^2 - r_a^2) = sum_j sum_k Q_(j k) hat(r)_j hat(r)_k, quad Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k)) $
  です。見る向き（$hat(r)_j$）と、電荷の分布で決まる量（$Q_(j k)$）が分かれました。電荷が連続に分布していれば、$sum_a q_a (dots.c)$ を体積積分 $integral rho(bold(r)') (dots.c) dif V'$ に置きかえます。
]

#definition(title: [定義　4重極モーメント])[
  電荷の分布から決まる9つの数
  $ Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k)) $
  を、4重極モーメント（quadrupole moment）と呼び、これで表される電荷の分布の性質を#strong[4重極]（quadrupole）と呼びます。

  単位は C·m² です。添字のついた $Q_(j k)$ は、全電荷 $Q$ とは別の量です。
]

#theorem(title: [多重極展開（$r' \/ r$ について2次まで）])[
  原点の近くに集まった電荷の、十分遠くの点のポテンシャルは
  $ phi(bold(r)) approx 1 / (4 pi epsilon_0) (Q / r + (bold(p) dot hat(bold(r))) / r^2 + 1 / (2 r^3) sum_(j, k) Q_(j k) hat(r)_j hat(r)_k) $
  です。遠くのポテンシャルを、$1 \/ r$、$1 \/ r^2$、$1 \/ r^3$、…と速く弱まる項の和に分けることを、#strong[多重極展開]（multipole expansion）と呼びます。
]

#readeq[
  - #strong[意味]：遠くから見ると、全電荷 $Q$、双極子 $bold(p)$、4重極 $Q_(j k)$ の順に見えます。
  - #strong[符号]：正の電荷が $hat(bold(r))$ の向きに並ぶと3つめの項は正、垂直に並ぶと負です。
  - #strong[単位]：3つめの項は $("C" dot "m"^2) \/ ("C"^2"/(N" dot "m"^2")" times "m"^3) = "V"$ です。
  - #strong[性質]：定義から $Q_(j k) = Q_(k j)$（対称）です。対角の和は、$sum_j x_(a j)^2 = r_a^2$、$sum_j delta_(j j) = 3$ から $sum_j Q_(j j) = sum_a q_a (3 r_a^2 - 3 r_a^2) = 0$ です。
  - #strong[確かめ]：電荷が1つだけ原点にあれば、$bold(r)_a = bold(0)$ なので $bold(p) = bold(0)$、$Q_(j k) = 0$ で、近似なしのポテンシャル $Q \/ (4 pi epsilon_0 r)$ と一致します。
]

#part[直線の4重極]

#zu("7.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig71a, fig71b,
    [(a) 電場の流線], [(b) 遠くのポテンシャルの向きによる変わり方],
  )
}, [直線の4重極（$z$ 軸の上に $q$、$-2 q$、$q$）。(a) 電荷を含む平面の中の電場の流線。$q$ から出た流線は、$-2 q$ に入るか、遠くを回って $-2 q$ へ戻る。(b) 原点からの距離が $abs(3 cos^2 theta - 1)$ に比例する曲線。$z$ 軸の近く（赤）で4重極の項は正、真ん中の平面の近く（青）で負。破線はこの項が消える向きを表す。])

#step(3, [3つの電荷を直線に並べる])[
  $z$ 軸の上の点 $(0, 0, d)$ と $(0, 0, -d)$ に電荷 $q$、原点に電荷 $-2 q$ を置きます。全電荷は $Q = q - 2 q + q = 0$、双極子モーメントは $bold(p) = q d bold(e)_z - q d bold(e)_z = bold(0)$ です。

  4重極モーメントを計算します。原点の電荷では $bold(r)_a = bold(0)$ なので、4重極モーメントの各項は0です。$(0, 0, plus.minus d)$ の電荷では、$x_(a j) x_(a k)$ が0でないのは $j = k = 3$ のときの $d^2$ だけで、$r_a^2 = d^2$ です。したがって
  $ Q_(z z) = 2 q (3 d^2 - d^2) = 4 q d^2, quad Q_(x x) = Q_(y y) = 2 q (0 - d^2) = -2 q d^2 $
  で、$j != k$ の成分は0です。対角の和は $4 q d^2 - 2 q d^2 - 2 q d^2 = 0$ です。$z$ 軸からの角を $theta$ とすると、$hat(r)_x^2 + hat(r)_y^2 = sin^2 theta$、$hat(r)_z^2 = cos^2 theta$ なので
  $ sum_(j, k) Q_(j k) hat(r)_j hat(r)_k = -2 q d^2 sin^2 theta + 4 q d^2 cos^2 theta = 2 q d^2 (3 cos^2 theta - 1) $
  です。全電荷と双極子の項は0なので、遠くのポテンシャルは
  $ phi approx (q d^2 (3 cos^2 theta - 1)) / (4 pi epsilon_0 r^3) $
  です。この4重極の項が消えるのは $cos theta=plus.minus 1\/sqrt(3)$、つまり約54.7°と125.3°の向きです（図7.1(b)）。この向きでも、さらに小さな項まで含めたポテンシャルが0とは限りません。
]

#example("read-17",title: [$z$ 軸の上と、真ん中の平面の上での確かめ])[
  $z$ 軸の上（$theta = 0$）の遠い点 $(0, 0, r)$ では、近似なしのポテンシャルは
  $ q / (4 pi epsilon_0) (1 / (r - d) + 1 / (r + d) - 2 / r) = q / (4 pi epsilon_0) (2 d^2) / (r (r^2 - d^2)) $
  です。$r$ が $d$ よりずっと大きければ、分母の $r^2 - d^2$ を $r^2$ とみなせて、$2 q d^2 \/ (4 pi epsilon_0 r^3)$ になります。ステップ3の式でも $3 cos^2 0 - 1 = 2$ で、一致します。

  真ん中の平面の上（$theta = pi \/ 2$）の点では、2つの $q$ までの距離が $sqrt(r^2 + d^2)$ なので
  $ q / (4 pi epsilon_0) (2 / sqrt(r^2 + d^2) - 2 / r) approx q / (4 pi epsilon_0) 2 / r ((1 - d^2 / (2 r^2)) - 1) = -(q d^2) / (4 pi epsilon_0 r^3) $
  です（1次の近似 $(1 + d^2 \/ r^2)^(-1\/2) approx 1 - d^2 \/ (2 r^2)$ を使いました）。ステップ3の式でも $3 cos^2 (pi \/ 2) - 1 = -1$ で、一致します。
]

二酸化炭素の分子は、直線に並んだ酸素・炭素・酸素からなり、両はしの酸素がわずかに負、真ん中の炭素がわずかに正に帯電しています。

電荷の符号がステップ3と逆の、直線の4重極と見なせます。全電荷も双極子モーメントも0なので、遠くのポテンシャルは4重極の項から始まります。

#part[項の大きさと、原点の選び方]

#step(4, [遠くでは、0でない最初の項が決める])[
  電荷が原点から距離 $L$ 以内に集まっているとします。1つ1つの電荷の大きさを $q$ とすると、$abs(bold(p))$ はおよそ $q L$、$Q_(j k)$ はおよそ $q L^2$ の程度なので、項の大きさは順に $1$、$L \/ r$、$(L \/ r)^2$ の割合で小さくなります。

  $r$ が $L$ よりずっと大きいところでは、0でない最初の項が、遠くのポテンシャルを決めます。電場は、ポテンシャルを距離で微分するので、全電荷の項で $1 \/ r^2$、双極子で $1 \/ r^3$、4重極で $1 \/ r^4$ と、さらに1つずつ速く弱まります。

  0でない最初の項は、原点の選び方によりません。原点を $bold(b)$ だけずらすと、$x_(a j)$ は $x_(a j) - b_j$ に変わります。

  定義に入れて展開すると、新しい原点で測った4重極モーメント（′ は微分の印ではありません）は
  $ Q'_(j k) = Q_(j k) - 3 (b_j p_k + b_k p_j) + 3 Q b_j b_k + (2 bold(b) dot bold(p) - Q abs(bold(b))^2) delta_(j k) $
  です。$Q = 0$ かつ $bold(p) = bold(0)$ なら $Q'_(j k) = Q_(j k)$ です。
]

#misread[
  「多重極展開は、どの点のポテンシャルにも使える」は誤りです。$r' \/ r$ が小さいとして展開したので、使えるのは、原点からの距離 $r$ が $L$（ステップ4）よりずっと大きい点だけです。

  電荷の集まりの中や、細長い集まりのすぐ横（電荷の外でも $r < L$ の点）では、項を足しても近似がよくなるとは限りません。
]

#stuck[
  #qa(
    [9つの成分 $Q_(j k)$ をすべて覚えておく必要があるのですか。],
    [いいえ。$Q_(j k) = Q_(k j)$ で対角の和が0なので、独立な数は5つです。さらに、$Q_(j k)$ を並べた行列は実対称行列なので、直交行列で座標軸を回すと対角行列にでき（第9巻第3節）、$j != k$ の成分をすべて0にできます。第13巻第7節の慣性テンソルの主軸と同じ考えです。そうすると、主軸の向きを決める3つの角のほかは、対角の和が0なので、2つの数で決まります（合わせて5つ）。直線の4重極のように $z$ 軸のまわりに対称な配置では、$Q_(x x) = Q_(y y)$ なので、1つの数 $Q_(z z)$ で決まります。],
  )
]

#summary[遠くのポテンシャルは、全電荷 $1 \/ r$、双極子 $1 \/ r^2$、4重極 $1 \/ r^3$ の項の和です。\ 4重極モーメントは $Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k))$ です。]

#exercise("E7-0", [4重極が見えない向き],kind:[例題])[
$x$ 軸上の $x=plus.minus a$ に各 $+q$、$y$ 軸上の $y=plus.minus a$ に各 $+2q$、原点に $-6q$ を置きます（$a,q>0$）。遠くの $x$ 軸上と $y$ 軸上で、ポテンシャルの4重極の項を比べてください。

片方の軸でこの項が0なら、4重極モーメントはすべて0でしょうか。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  点 $(d, 0, 0)$ と $(-d, 0, 0)$ に電荷 $q$、点 $(0, d, 0)$ と $(0, -d, 0)$ に電荷 $-q$ を置きます（正方形の頂点、$d>0$）。遠くは $r >> d$ とし、無限遠をポテンシャルの基準とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　全電荷と双極子モーメントを求めなさい。],
    [(2)　4重極モーメントの成分をすべて求めなさい。],
    [(3)　$x$ 軸の上の遠い点 $(r, 0, 0)$ のポテンシャルを、多重極展開から求め、近似なしの値を展開したものと比べなさい。],
  )
]

#exercise("s7.2", [7.2])[
  点 $(0,0,d)$ にだけ電荷 $q$ があります（$d>0$）。無限遠を基準に、$r >> d$ で考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点のまわりの全電荷、双極子モーメント、4重極モーメントを求めなさい。],
    [(2)　$z$ 軸の上の遠い点 $(0, 0, r)$ で、多重極展開の3つの項を足したものが、近似なしのポテンシャルを $d \/ r$ について2次まで展開したものと一致することを確かめなさい。],
    [(3)　原点を電荷の位置にとりなおすと、双極子モーメントと4重極モーメントはどうなりますか。0でない最初の項は原点の選び方によらない、ということとの関係も答えなさい。],
  )
]

#exercise("s7.3", [7.3])[
  半径 $R$ の球面に、電荷 $Q$ が一様な面電荷密度 $sigma = Q \/ (4 pi R^2)$ で広がっています。中心を原点として、双極子モーメントと4重極モーメントがすべて0になることを示しなさい。

  この結果を、一様な球殻の外の電場について知っていることと比べなさい。
]

#deepdive[
  展開を3次、4次と続けると、項の角による変わり方は、ルジャンドル多項式という決まった多項式で表されます（直線の4重極の $(3 cos^2 theta - 1) \/ 2$ はその2次のもの）。

  一般の形は、第26巻第10節「多重極展開の一般形」で扱います。原子核の4重極モーメントは、原子核の形が球からどれだけずれているか（のびているか、つぶれているか）を表します。

  質量の4重極が時間とともに変わると、重力波が出ます（第49巻第7節「重力波の放射と検出」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$1 \/ abs(bold(r) - bold(r)')$ を $r' \/ r$ について2次まで展開し、遠くのポテンシャルを3つの項に分けられる], [ステップ1・2、定理、確認問題7.2]),
  ([電荷の配置から4重極モーメントを計算し、その性質を説明できる], [定義、式を読む、ステップ3、図7.1、#study-ref("read-17")[解説例「$z$ 軸の上と、真ん中の平面の上での確かめ」]、手が止まりやすいところ、#study-ref("qE7-0")[例題「4重極が見えない向き」]、確認問題7.1・7.3]),
  ([項ごとの弱まり方を説明し、0でない最初の項が遠くを決めることを使える], [ステップ4、よくある誤解、確認問題7.2]),
)

#nextsec([第8節　一様電場の中の導体球])[
  一様な電場の中に導体球を置くと、表面に現れる電荷は、球の外に双極子と同じ電場をつくります。次の節では、ラプラス方程式の解を組み合わせてこれを求め、鏡像法の見方とも結びつけます。
]
]
