#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：おもりの列のずれ u_n（縦に描く）と、それをなめらかにつなぐ関数 u(x, t)（破線）
#let fig11 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.95
  let U(x) = 1.05 * calc.sin(0.62 * x + 0.3) + 0.28 * calc.sin(0.21 * x)
  line((-0.4, 0), (9.8 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.8 * sx + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (sx * x, U(x)), -0.25, 9.4, n: 200, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  for n in range(0, 10) {
    let y = U(n)
    line((n * sx, -0.05), (n * sx, 0.05), stroke: st)
    line((n * sx, 0), (n * sx, y), stroke: (paint: c.blue, thickness: 0.6pt))
    circle((n * sx, y), radius: 0.09, fill: c.blue, stroke: none)
  }
  // 間隔 a
  line((0, -0.42), (sx, -0.42), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.5 * sx, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((2 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$x_n$])
  content((2 * sx + 0.08, U(2) / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[$u_n$])
  content((3 * sx + 0.08, U(3) / 2), anchor: "west", lab(size: 8pt, fill: c.blue)[$u_(n + 1)$])
  content((9.4 * sx + 0.1, U(9.4) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$u(x, t)$])
})

// 図1.2：おもりの列の角振動数（青）と、波動方程式の角振動数（橙の破線）。横軸は 2πa/λ
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.7
  let sy = 1.25
  line((0, 0), (3.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.55 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$2 pi a \/ lambda$])
  content((0, 2.8 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  curve(t => (sx * t, sy * t), 0, 2.6, n: 50, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  curve(t => (sx * t, sy * 2 * calc.sin(t / 2)), 0, calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.0pt))
  for (t, l) in ((calc.pi / 2, [$pi \/ 2$]), (calc.pi, [$pi$])) {
    line((sx * t, -0.05), (sx * t, 0.05), stroke: st)
    content((sx * t, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((sx * calc.pi, 0), (sx * calc.pi, 2 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-0.05, 2 * sy), (0.05, 2 * sy), stroke: st)
  content((-0.1, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$2 Omega$])
  line((-0.05, sy), (0.05, sy), stroke: st)
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$Omega$])
  content((sx * 2.2, sy * 2.45), anchor: "east", lab(size: 8pt, fill: c.orange)[$omega = 2 pi v \/ lambda$])
  content((sx * 2.3, sy * 1.45), anchor: "north-west", lab(size: 8pt, fill: c.blue)[おもりの列])
})

#opener(no: 1, title: [格子から弦へ], subtitle: [おもりの列を細かくしていくと、波動方程式が現れる])

#goals(time: [80〜100分],
  [おもりの運動方程式に出てくる $u_(n + 1) - 2 u_n + u_(n - 1)$ が、間隔 $a$ が小さいとき $a^2 partial^2 u \/ partial x^2$ に近いことを、テイラー展開で示せる（#strong[差分近似]）],
  [線密度と列の硬さを変えずに間隔を0にする#strong[連続極限]をとり、#strong[波動方程式]を導いて、波の速さを求められる],
  [おもりの列の分散関係と波動方程式の結果を比べ、なめらかにつながった物体として扱ってよい波長の範囲を説明できる],
)

#prereq[第9巻第9節（格子振動の基準振動、分散関係）、第4巻第6節（偏微分）、第2巻第4節（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ギターの弦、ぴんと張ったロープ、金属の棒は、どれも原子が並んでできています。けれども、原子の間隔（$10^(-10)$~m ほど）は、目に見える振動の波長（cm や m）よりずっと小さいので、ふつうは、なめらかにつながった物体として扱います。

どこまで細かく見ても、物体がすき間なく詰まっていると考えるのです。

第9巻第9節では、同じおもりが同じばねで並んだ列の基準振動を求めました。おもりが $N$ 個なら、運動方程式は $N$ 本の組です。

この節では、おもりの間隔を限りなく小さくして、おもりの列から、なめらかにつながった物体へ移ります。

すると、たくさんの運動方程式の組が、場所と時刻の関数についての1本の式（波動方程式）にまとまります。

この巻の題「粒子から場へ」は、この移り変わりのことです。1つ1つのおもりのずれの代わりに、場所ごとにずれの値をもつ関数を考えます。

#recall(src: [第9巻第9節、第4巻第6節、第2巻第4節])[
  - おもりの列（第9巻第9節）：質量 $m$ のおもりが間隔 $a$ で並び、隣どうしがばね定数 $k$ のばねでつながっています。$n$ 番目のおもりのずれを $x_n$ と書くと、運動方程式は $m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1))$ でした（「′」は時刻での微分）。
  - 分散関係（第9巻第9節）：基準振動の形は $sin n theta$ で、隣どうしの位相のずれ $theta$ と波長 $lambda$ は $theta = 2 pi a \/ lambda$ の関係です。角振動数は $omega = 2 sqrt(k \/ m) sin(theta \/ 2)$ で、波長が長いと $lambda omega \/ 2 pi approx a sqrt(k \/ m)$ と、波長によらない値になりました。
  - 偏微分（第4巻第6節）：$u(x, t)$ の $partial u \/ partial x$ は、$t$ を止めて $x$ だけで微分したものです。2回続けると $partial^2 u \/ partial x^2$ です。
  - テイラー展開（第2巻第4節）：$x$ のまわりで展開すると、次の形です（$h$ は小さな数で、この「′」は $x$ での微分です）。
    $ f(x + h) = f(x) + f'(x) h + (f''(x)) / 2! h^2 + (f'''(x)) / 3! h^3 + dots.c $
]

#part[差を、微分で表す]

#step(1, [場所と、ずれの名前を決める])[
  第9巻では、おもりのずれを $x_n$ と書きました。この巻では、場所に $x$ を使います。おもり $n$ のつり合いの位置を $x_n = n a$ とし、そのおもりのずれを $u_n (t)$ と書きます。

  ずれは、実際には列の向き（$x$ の向き）ですが、図1.1では見やすいように縦に描きました。運動方程式は
  $ u''_n = Omega^2 (u_(n + 1) - 2 u_n + u_(n - 1)), quad Omega = sqrt(k / m) $
  です。$Omega$ は、ばね定数をおもりの質量で割った値の平方根（単位は 1/s。角振動数の単位で rad/s とも書きます）です。基準振動の角振動数 $omega$ と区別して、大文字で書きます（第10巻第3節と同じ）。
]

#zu("1.1", fig11, [おもりのずれ $u_n$（青。実際は列の向きのずれを、縦に描いた）と、それをなめらかにつないだ関数 $u(x, t)$（橙の破線）。おもりの位置 $x_n = n a$ での $u$ の値が、ずれ $u_n$ になる。])

#step(2, [2つの隣との差を、テイラー展開する])[
  ずれ $u_n (t)$ が、場所のなめらかな関数 $u(x, t)$ の、おもりの位置での値になっているとします（図1.1）。

  つまり、$u_n (t) = u(n a, t)$ です。時刻 $t$ を止めて、$x$ だけの関数と見てテイラー展開すると
  $ u(x + a) &= u + a (partial u) / (partial x) + a^2 / 2 (partial^2 u) / (partial x^2) + a^3 / 6 (partial^3 u) / (partial x^3) + a^4 / 24 (partial^4 u) / (partial x^4) + dots.c \
  u(x - a) &= u - a (partial u) / (partial x) + a^2 / 2 (partial^2 u) / (partial x^2) - a^3 / 6 (partial^3 u) / (partial x^3) + a^4 / 24 (partial^4 u) / (partial x^4) - dots.c $
  です（右辺の $u$ と偏微分は、すべて点 $x$ での値です）。2つを足して $2 u$ を引くと、$a$ の奇数乗の項が打ち消し合い
  $ (u(x + a) - 2 u(x) + u(x - a)) / a^2 = (partial^2 u) / (partial x^2) + a^2 / 12 (partial^4 u) / (partial x^4) + dots.c $
  が残ります。$a$ が、$u$ の形が目立って変わる長さ（波なら波長）よりずっと短いほど、右辺の2つ目からあとは小さくなります（ステップ4）。
]

#definition(title: [定義　差分近似])[
  $(u(x + a) - 2 u(x) + u(x - a)) \/ a^2$ を、間隔 $a$ の#strong[2階差分]と呼びます。$a$ が小さいとき
  $ (partial^2 u) / (partial x^2) approx (u(x + a) - 2 u(x) + u(x - a)) / a^2 $
  として、2階の微分を2階差分で置きかえる近似を、#strong[差分近似]（finite-difference approximation）と呼びます。

  誤差は、およそ $(a^2 \/ 12) partial^4 u \/ partial x^4$ です。
]

#readeq[
  - #strong[意味]：2階差分は、両隣の平均 $(u(x + a) + u(x - a)) \/ 2$ から自分の値 $u(x)$ を引いて、$2 \/ a^2$ をかけたものです。両隣より低いところ（谷）で正、高いところ（山）で負になり、グラフの曲がり方を表します。
  - #strong[符号]：おもりのずれ $u_n$ が、両隣のずれの平均より小さいと、2本のばねの力の合計は $u_n$ を増やす向き（平均に近づける向き）です。運動方程式の右辺の符号が正なのは、このためです。
  - #strong[単位]：2階差分も $partial^2 u \/ partial x^2$ も、m を m² で割った 1/m です。
  - #strong[確かめ]：$u = x^2$ なら、$(x + a)^2 - 2 x^2 + (x - a)^2 = 2 a^2$ で、2階差分はちょうど2です。$partial^2 (x^2) \/ partial x^2 = 2$ と一致します。4回微分すると0なので、誤差の項も0です。
]

#part[連続極限]

#step(3, [間隔を0にして、1本の式にまとめる])[
  ステップ1の運動方程式に $m$ をかけて、両辺を $a$ で割ると
  $ m / a u''_n = k a dot (u_(n + 1) - 2 u_n + u_(n - 1)) / a^2 $
  です。ここで、間隔 $a$ を小さくしていきます。ただし、物体そのものは変えないように、次の2つの量を一定に保ちます。
  - $rho = m \/ a$：長さ1あたりの質量（線密度）。おもりを細かくするほど、1つのおもりは軽くなります。
  - $k a$：列の硬さ。ばねを短くするほど、1本のばねは硬くなります（下の「手が止まりやすいところ」）。
  $a -> 0$ で、右辺の2階差分は $partial^2 u \/ partial x^2$ になります。左辺の $u''_n$ は、場所 $x_n$ を止めて時刻で2回微分したもので、関数 $u(x, t)$ では $partial^2 u \/ partial t^2$ です。こうして
  $ rho (partial^2 u) / (partial t^2) = k a (partial^2 u) / (partial x^2), quad "つまり" quad (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2), quad v = sqrt((k a) / rho) = a Omega $
  が得られます。$m$ は $a$ に、$k$ は $1 \/ a$ に比例するので、$Omega = sqrt(k \/ m)$ は $1 \/ a$ に比例して大きくなり、$v = a Omega$ は変わりません。

  第5巻第8節では線密度を $lambda$ と書きましたが、この巻では $lambda$ を波長に使うので、線密度を $rho$ と書きます。
]

#definition(title: [定義　波動方程式と連続極限])[
  正の定数 $v$ について、場所 $x$ と時刻 $t$ の関数 $u(x, t)$ が満たす
  $ (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2) $
  を、1次元の#strong[波動方程式]（wave equation）と呼びます。おもりの列で、線密度 $rho = m \/ a$ と列の硬さ $k a$ を変えずに間隔 $a$ を0にすることを、#strong[連続極限]（continuum limit）と呼びます。

  おもりの列は、連続極限で波動方程式に従います（$v = sqrt(k a \/ rho)$）。
]

#readeq[
  - #strong[意味]：各点の加速度は、その点のまわりの曲がり方 $partial^2 u \/ partial x^2$ に比例します。谷の点は、両隣に引かれて、谷を埋める向きに加速されます。
  - #strong[単位]：$k a \/ rho$ は $"N" dot "m/kg" = "m"^2"/s"^2$ で、$v$ は速さの単位 m/s です。
  - #strong[確かめ]：$v = a Omega = a sqrt(k \/ m)$ は、第9巻第9節で、波長の長い基準振動について求めた値と同じです。これが波の伝わる速さであることを、第3節で確かめます。
]

#stuck[
  #qa(
    [間隔 $a$ を小さくするとき、なぜ、ばね定数 $k$ を大きくするのですか。],
    [同じ物体の、長さ $ell$ の部分を考えます。そこには $ell \/ a$ 本のばねが直列に並んでいます。ばね定数 $k$ のばねを $N$ 本直列につなぐと、全体のばね定数は $k \/ N$ です（確認問題1.4）。なので、長さ $ell$ の部分のばね定数は $k a \/ ell$ です。物体を変えないなら、これは $a$ によらないはずなので、$k a$ を一定にします。間隔を半分にすると、1本のばねは半分の長さで、ばね定数は2倍です。],
  )
  #qa(
    [$u''_n$ はふつうの微分なのに、なぜ $partial^2 u \/ partial t^2$ と偏微分になるのですか。],
    [$u_n (t)$ は、1つのおもりの時刻の関数です。$u(x, t)$ では、そのおもりは場所 $x = x_n$ を止めたものにあたるので、$x$ を止めて $t$ で微分する偏微分になります。],
  )
]

#misread[
  「おもりの数が限りなく多くなるので、全体の質量も限りなく大きくなる」は誤りです。おもりを細かくするとき、1つのおもりの質量 $m = rho a$ も小さくなります。

  長さ $L$ の部分の質量は、おもりの数 $L \/ a$ と $m$ の積で $rho L$ のまま変わりません。
]

#part[連続とみなせる波長]

#step(4, [おもりの列と波動方程式を比べる])[
  波動方程式に $u = sin(2 pi x \/ lambda) cos omega t$ を入れます。$t$ を止めて $x$ で2回微分すると $-(2 pi \/ lambda)^2 u$、$x$ を止めて $t$ で2回微分すると $-omega^2 u$ なので、$omega^2 = v^2 (2 pi \/ lambda)^2$、つまり
  $ omega = (2 pi v) / lambda $
  のときに解です。どんな波長 $lambda$ でもよく、角振動数は波長に反比例します。

  一方、おもりの列の基準振動の角振動数は、$theta = 2 pi a \/ lambda$ として $omega = 2 Omega sin(theta \/ 2)$ でした。$v = a Omega$ なので、2つの比は
  $ (2 Omega sin(theta \/ 2)) / (Omega theta) = (sin(theta \/ 2)) / (theta \/ 2) approx 1 - theta^2 / 24 $
  です（$sin y approx y - y^3 \/ 6$）。波長が間隔の10倍（$theta = 0.2 pi$）でも、比は 0.984 で、2%も違いません。波長が間隔よりずっと長いとき、おもりの列は、波動方程式に従うなめらかな物体と同じようにふるまいます（図1.2）。

  違いが大きいのは、波長が間隔の数倍しかないときです。おもりの列では、波長は $2 a$ より短くなれず、角振動数は $2 Omega$ より大きくなれません。

  波動方程式には、そのような上限がありません。連続極限は、波長の長い振動だけを正しく表す近似です。
]

#zu("1.2", fig12, [おもりの列の角振動数（青）と、波動方程式の角振動数 $omega = 2 pi v \/ lambda$（橙の破線）。横軸は隣どうしの位相のずれ $2 pi a \/ lambda$。波長が長い（横軸が小さい）ところでは2つは重なり、波長が $2 a$（横軸 $pi$）に近づくと離れる。])

#example("read-1",title: [固体の原子の列])[
  固体の中では、原子がおよそ $a = 3 times 10^(-10)$~m の間隔で並んでいます。この固体を伝わる音の振動数が 1~kHz、波長が $lambda = 5$~m ほどだとすると
  $ theta = (2 pi a) / lambda approx (6.28 times 3 times 10^(-10)) / 5 approx 3.8 times 10^(-10) $
  で、ステップ4の比と1との違いは $theta^2 \/ 24 approx 6 times 10^(-21)$ です。どんな測定でも区別できない小ささなので、音を考えるときは、固体を連続な物体として扱って十分です。

  一方、固体の熱運動には、波長が原子の間隔の数倍しかない振動もあります。このときは原子の並びによって振動の様子がはっきり変わります。同じ物体でも、連続体として扱ってよいかどうかは波長で決まります。
]

#summary[間隔を0にすると、おもりの列の運動方程式は、波動方程式 $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ にまとまります。波長が間隔よりずっと長いときに使えます。]

#exercise("E1-0", [刻みを半分にする],kind:[例題])[
間隔 $a$、質量 $m$、ばね定数 $K$ の一様な列で、波長が $a$ より十分長いときの速さは $v=a sqrt(K \/ m)$ です。

間隔を半分にし、長さあたりの質量と $v$ をどちらも変えないようにします。新しい質量とばね定数はそれぞれ何倍ですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = x^3$ の、間隔 $a$ の2階差分を計算し、$partial^2 u \/ partial x^2$ と比べなさい。],
    [(2)　$u = x^4$ の2階差分を計算し、ステップ2の誤差の項 $(a^2 \/ 12) partial^4 u \/ partial x^4$ が、2階差分と $partial^2 u \/ partial x^2$ のずれにちょうど一致することを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  質量 $m = 0.015$~kg のおもりを、間隔 $a = 0.030$~m で、ばね定数 $k = 150$~N/m のばねで1列につなぎます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　線密度 $rho$、$Omega$、連続極限での波の速さ $v$ を求めなさい。],
    [(2)　波長 $lambda = 0.60$~m と $lambda = 0.060$~m について、分散関係から求めたおもりの列の角振動数と、波動方程式の角振動数 $2 pi v \/ lambda$ を比べなさい。],
  )
]

#exercise("s1.3", [1.3])[
  $v$ を正の定数とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = sin(2 pi x \/ lambda) cos omega t$ が波動方程式を満たすのは、$omega = 2 pi v \/ lambda$ のときだけであることを、偏微分を計算して確かめなさい（$omega > 0$、$lambda > 0$）。],
    [(2)　$u = (x - v t)^2$ も波動方程式を満たすことを確かめなさい。],
  )
]

#exercise("s1.4", [1.4])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ばね定数 $k$ の軽いばね2本を直列につなぎ、両端を引いて全体を $d$ だけ伸ばします。2本のばねの伸びが等しいことを説明し、全体のばね定数が $k \/ 2$ であることを示しなさい。],
    [(2)　ばね定数 $k$ のばねを $N$ 本直列につなぐと、全体のばね定数は $k \/ N$ です。これを使って、間隔 $a$ のおもりの列の長さ $ell$ の部分の硬さが $k a \/ ell$ であることを説明しなさい。],
  )
]

#deepdive[
  場所ごとに値をもつ量 $u(x, t)$ を、物理では「場」と呼びます。電場や磁場もその仲間で、第15巻第1節「場」で、あらためて言葉を決めます。

  差分近似は、逆向きにも使えます。微分の式を、コンピュータで計算できる差の式に置きかえるのです（第18巻第6節「ラプラス方程式の解の性質」、第63巻第6節「数値微分と数値積分」）。

  固体の音の速さが、原子のあいだの力の強さでどう決まるかは、第52巻第5節「格子振動」で、3次元の結晶について調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2階差分が $partial^2 u \/ partial x^2$ に近いことをテイラー展開で示し、誤差の大きさを言える], [ステップ2、差分近似の定義、式を読む、確認問題1.1]),
  ([連続極限をとって波動方程式を導き、波の速さを求められる], [ステップ1・3、波動方程式と連続極限の定義、式を読む、手が止まりやすいところ、よくある誤解、確認問題1.2・1.4]),
  ([おもりの列と波動方程式の角振動数を比べ、連続とみなせる波長の範囲を言える], [ステップ4、図1.2、#study-ref("read-1")[解説例「固体の原子の列」]、確認問題1.2・1.3]),
)

#nextsec([第2節　張られた弦])[
  この節では、おもりの列の極限として波動方程式を得ました。次の節では、ぴんと張った弦を、はじめからなめらかな物体として扱い、小さな部分に運動方程式を立てて、同じ波動方程式を導きます。波の速さは、弦の張力と線密度で決まります。
]
]
