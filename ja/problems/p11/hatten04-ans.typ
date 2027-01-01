#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横に時刻 t、縦に場所 x。原点から出る直線（波数ごとの波、傾き v_g）と、n 番目の山の放物線 x = g t²/(8πn)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let W = 6.6
  let H = 3.6
  line((-0.2, 0), (W + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, H + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, H + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  // 波数ごとの波（傾き m の直線）
  for m in (0.2, 0.42, 0.95) {
    let tm = calc.min(W, H / m)
    line((0, 0), (tm, m * tm), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  }
  // 山の線 x = a t²
  for a in (0.055, 0.12) {
    let tm = calc.min(W, calc.sqrt(H / a))
    curve(t => (t, a * t * t), 0, tm, n: 100, stroke: (paint: c.blue, thickness: 1.2pt))
  }
  // 交点（直線 0.42 と放物線 0.12：t = 3.5）と、そこでの山の傾き 0.84
  let tp = 3.5
  let xp = 0.42 * tp
  line((tp - 0.85, xp - 0.85 * 0.84), (tp + 0.85, xp + 0.85 * 0.84), stroke: (paint: c.red, thickness: 1.3pt))
  circle((tp, xp), radius: 0.07, fill: c.red, stroke: none)
  // 岸
  line((0, 3.2), (W, 3.2), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  content((W + 0.06, 3.2), anchor: "west", lab(size: 8pt, fill: c.orange)[岸])
  content((W + 0.06, 0.42 * W - 0.03), anchor: "west", lab(size: 8pt, fill: c.sub)[波（傾き $x \/ t$）])
  content((W + 0.06, 0.055 * W * W), anchor: "west", lab(size: 8pt, fill: c.blue)[山])
  content((W - 0.1, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[赤：山の速さ（傾き $2 x \/ t$）])
})

#solution([4], level: "hatten", title: [遠いうねりから、嵐をさがす], aim: [波数ごとに分かれた波の位相を、多変数の連鎖律で調べ、「場所ごとの波数と角振動数」の意味をつかむこと。振動数の上がり方から、波が生まれた場所と時刻を逆算すること。], fuda: "11-4, 11-9, 4-7", back: [第9節の群速度とうなり、第4節の位相と位相速度、第4巻第7節の多変数の連鎖律])[
  #plan[
    (1) では、$k$ が $x$ と $t$ の関数なので、$theta$ を $x$ で微分すると、$k$ を通した項も出ます。この項の係数が、$k$ の決まり方 $v_"g" = x \/ t$ のために0になることを見つけます。

    (2) は、$v_"g" (k) = x \/ t$ を $k$ について解いて入れます。(3) は、岸では $x$ が一定なので、振動数が時刻に比例して上がることを使います。上がる割合から距離、はじめの振動数から、嵐からたった時間がわかります。
  ]
  #solve[
    #strong[(1)]　$t$ を止めて $theta = k x - omega(k) t$ を $x$ で微分します。$k$ も $x$ とともに変わるので、1つ目の項には積の微分、2つ目の項には連鎖律を使います。
    $ (partial theta) / (partial x) = k + x (partial k) / (partial x) - (dif omega) / (dif k) (partial k) / (partial x) t = k + (x - v_"g" t) (partial k) / (partial x) $
    $k$ は、$v_"g" (k) = x \/ t$、つまり $x - v_"g" t = 0$ となるように決めた値です。そのため、2つ目の項は消えて、$partial theta \/ partial x = k$ だけが残ります。

    $x$ を止めて $t$ で微分すると、同じように
    $ (partial theta) / (partial t) = x (partial k) / (partial t) - omega - (dif omega) / (dif k) (partial k) / (partial t) t = -omega + (x - v_"g" t) (partial k) / (partial t) = -omega $
    です。途中で使ったのは $x - v_"g" t = 0$ だけで、$omega(k)$ の具体的な形は使っていません。したがって、どんな分散関係でも成り立ちます。

    1つの正弦波 $cos(k x - omega t)$ なら、位相を $x$ で微分すると $k$、$t$ で微分すると $-omega$ です。(1) の結果は、波が広がって $k$ が場所と時刻で変わっても、狭い範囲を見れば、波数 $k$、角振動数 $omega$ のふつうの正弦波に見えることを表しています。

    #kotae[$partial theta \/ partial x = k$、$partial theta \/ partial t = -omega$。$k$ を通した項の係数 $x - v_"g" t$ が、$k$ の決まり方のために0になるので、分散関係の形によらない。]

    #strong[(2)]　$omega = sqrt(g k)$ を $k$ で微分すると、$v_"g" = (1 \/ 2) sqrt(g \/ k)$ です。これを $x \/ t$ に等しいとおいて2乗すると、$g \/ (4 k) = x^2 \/ t^2$ なので
    $ k = (g t^2) / (4 x^2), quad omega = sqrt(g k) = (g t) / (2 x) $
    です。位相は
    $ theta = k x - omega t = (g t^2) / (4 x) - (g t^2) / (2 x) = -(g t^2) / (4 x) $
    となります。(1) の確かめとして、これを直接微分すると $partial theta \/ partial x = g t^2 \/ (4 x^2) = k$、$partial theta \/ partial t = -g t \/ (2 x) = -omega$ で、合っています。

    $n$ 番目の山は $theta = -2 pi n$ の点なので、$g t^2 \/ (4 x) = 2 pi n$ を $x$ について解いて
    $ x = g / (8 pi n) t^2 $
    です。時刻の2乗に比例するので、山は、止まった状態から一定の加速度 $g \/ (4 pi n)$ で速くなる運動をします。速さは
    $ (dif x) / (dif t) = (g t) / (4 pi n) = (2 x) / t $
    です（最後は、$x$ の式から $g t \/ (4 pi n) = 2 x \/ t$ と直しました）。

    まわりの波の群速度は $x \/ t$ なので、山の速さは、いつもその2倍です。これは、深い水の波で位相速度 $omega \/ k$ が群速度の2倍であることと、同じことです。1つの山は、まわりの波を次々に追いこしながら、より波長の長い波のある前のほうへ進み、それにつれて速くなります（図1）。

    #zu([1], fig1, [横軸は時刻、縦軸は場所。破線は、波数ごとの波の進み方（傾きが群速度で、一定）。青い曲線は、1つ1つの山の進み方。どの交点でも、山の傾き（赤）は、破線の傾きの2倍。岸では、波長の長い波から順に届く。])

    #kotae[
      $k = g t^2 \/ (4 x^2)$、$omega = g t \/ (2 x)$、$theta = -g t^2 \/ (4 x)$。\
      山の位置は $x = g t^2 \/ (8 pi n)$、速さは $g t \/ (4 pi n)$ で、一定の加速度 $g \/ (4 pi n)$ の運動。速さは、まわりの波の群速度 $x \/ t$ の2倍。
    ]

    #strong[(3)]　振動数を $f = omega \/ (2 pi)$ とすると、(2) から $f = g t \/ (4 pi x)$ です。岸では $x$ が一定なので、$f$ は時刻に比例して上がります。その割合は
    $ g / (4 pi x) = (0.070 - 0.050) / (24 times 3600) "Hz/s" = 0.020 / 86400 "Hz/s" approx 2.31 times 10^(-7) "Hz/s" $
    です。これを $x$ について解くと、嵐までの距離は
    $ x = 9.8 / (4 pi times 2.31 times 10^(-7)) "m" approx 3.4 times 10^6 "m" $
    で、およそ 3400 km です。

    $f$ は $t = 0$ で0から始まり、24時間に 0.020 Hz ずつ上がります。0.050 Hz になるまでの時間は
    $ 0.050 / 0.020 times 24 "時間" = 60 "時間" $
    なので、嵐は 0.050 Hz を観測したときの 2.5 日前です。0.050 Hz の波の群速度は $x \/ t = 3.4 times 10^6 \/ (2.16 times 10^5) approx 16$~m/s で、岸に来るまで 2.5 日かかったことになります。

    #strong[嵐が6時間続いたとき]。嵐の始まりに出た波も、6時間あとの終わりに出た波もあります。岸で同じ時刻に見ると、前のほうの波は、あとの波より6時間長く旅をしてきています。$f = g t \/ (4 pi x)$ の $t$ が6時間だけ違います。24時間で 0.020 Hz 上がるので、6時間分の振動数の幅は、その4分の1の 0.0050 Hz です。

    振動数の差が 0.0050 Hz の2つの波を重ねると、強弱は、差の逆数の時間でくり返します（うなり）。幅 0.0050 Hz の中に混ざった波でも、強弱が変わる時間は、およそ
    $ 1 / 0.0050 "s" = 200 "s" $
    です。0.050 Hz のうねりは、この時間に $0.050 times 200 = 10$ 回来ます。つまり、およそ 200 s ごと、10波ごとに、大きなうねりが来ます。

    #kotae[嵐までの距離はおよそ $3.4 times 10^6$~m（3400 km）で、嵐は 2.5 日前。6時間続いた嵐なら、幅 0.0050 Hz の振動数が混ざり、0.050 Hz のころは、およそ 200 s ごと、10波ごとに大きなうねりが来る。]
  ]
  #verify(
    unit: [$g t^2 \/ (4 x)$ は (m/s²)·s² ÷ m で、単位のない数（rad）になり、位相です。$g \/ (4 pi x)$ は (m/s²) ÷ m $=$ 1/s² $=$ Hz/s で、振動数が上がる割合の単位です。],
    limit: [分散のない波（$omega = v k$）では、群速度はいつも $v$ なので、$v_"g" = x \/ t$ を満たすのは $x = v t$ の1点だけです。波は波数ごとに分かれず、嵐の作った形のまま、一度に届きます。うねりの振動数が少しずつ上がるのは、分散があるからです。],
    number: [0.050 Hz の深い水の波の群速度を、$v_"g" = (1 \/ 2) g \/ omega = 9.8 \/ (4 pi times 0.050)$ と直接計算すると約 16 m/s で、距離を時間で割った値と一致します。波長は $g \/ (2 pi f^2) approx 620$~m なので、深さ数千 m の海なら、深い水として扱えます。],
  )
  #pitfall[
    #slip([群速度の代わりに、位相速度を使って $omega \/ k = x \/ t$ とする。], [波のかたまりを運ぶのは群速度です。この誤りでは $f = g t \/ (2 pi x)$ となり、距離が2倍の約 $6.7 times 10^6$~m になります。嵐が 2.5 日前という答えは変わらないので、そこでは気づけません。], [うねりが進む速さが約 31 m/s となり、0.050 Hz の群速度 16 m/s と合わないことで気づけます。また、$omega \/ k = x \/ t$ なら $theta = k x - omega t$ がどこでも0になり、山が1つもなくなってしまいます。])
    #slip([$omega$ と $f$ を取り違え、$0.050 = g t \/ (2 x)$ とする。], [$2 pi$ 倍だけ違う式になり、距離が約 $2.1 times 10^7$~m になります。], [地球を半周する長さ（約 $2.0 times 10^7$~m）をこえることで気づけます。])
    #slip([(1) で、$k$ を定数と見て微分する。], [答えの $k$、$-omega$ は同じになるので、答えからは気づけません。$k$ を通した項があり、それが0になる理由まで書いて、はじめて示したことになります。], [「$k$ は $x$ と $t$ の関数」という問題文の条件を使ったかを、見直して確かめます。])
  ]
  #further[
    (1) の2つの式に偏微分の順序交換を使うと、$partial k \/ partial t = -partial omega \/ partial x$ となります。長さ1あたりの山の数 $k \/ (2 pi)$ が変わるのは、その区間に入ってくる山の数と、出ていく山の数が違うときだけだ、という意味です。同じ形の式は、流れるものの保存を表す式として、第15巻第9節「連続の式と拡散方程式」で広く使います。
  ]
]
