#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：ばねでつないだ2つの振り子の、2つの基準振動。左：同じ向きに振れる（ばねは伸びない）。右：逆向きに振れる（ばねが伸び縮みする）
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.7
  let spring(a, b) = {
    let (x0, y0) = a
    let (x1, y1) = b
    let n = 8
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let pts = (a, (x0 + 0.12 * ux, y0 + 0.12 * uy))
    for j in range(n) {
      let f = 0.12 + (len - 0.24) * (j + 0.5) / n
      let sg = if calc.rem(j, 2) == 0 { 1 } else { -1 }
      pts.push((x0 + f * ux - sg * 0.09 * uy, y0 + f * uy + sg * 0.09 * ux))
    }
    pts.push((x1 - 0.12 * ux, y1 - 0.12 * uy))
    pts.push(b)
    line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
  }
  let panel(ox, a1, a2, ttl) = {
    line((ox - 0.2, 0), (ox + 2.6, 0), stroke: (paint: c.sub, thickness: 1.3pt))
    let p1 = (ox + 0.6, 0)
    let p2 = (ox + 1.8, 0)
    line(p1, (p1.at(0), -L), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    line(p2, (p2.at(0), -L), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    let b1 = (p1.at(0) + L * calc.sin(a1 * 1deg), -L * calc.cos(a1 * 1deg))
    let b2 = (p2.at(0) + L * calc.sin(a2 * 1deg), -L * calc.cos(a2 * 1deg))
    line(p1, b1, stroke: (paint: c.ink, thickness: 0.7pt))
    line(p2, b2, stroke: (paint: c.ink, thickness: 0.7pt))
    spring((b1.at(0) + 0.15, b1.at(1)), (b2.at(0) - 0.15, b2.at(1)))
    circle(b1, radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    circle(b2, radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    let sg(v) = if v > 0 { 1 } else { -1 }
    arr((b1.at(0), b1.at(1) - 0.3), (b1.at(0) + 0.4 * sg(a1), b1.at(1) - 0.3), color: c.red, w: 1.1pt)
    arr((b2.at(0), b2.at(1) - 0.3), (b2.at(0) + 0.4 * sg(a2), b2.at(1) - 0.3), color: c.red, w: 1.1pt)
    content((ox + 1.2, -L - 0.55), anchor: "north", align(center, lab(size: 8pt)[#ttl]))
  }
  panel(0, 12, 12, [同じ向き $(1, 1)$ \ $omega_1 = sqrt(g \/ ell)$])
  panel(3.6, -12, 12, [逆向き $(1, -1)$ \ $omega_2 = sqrt(g \/ ell + 2 k \/ m)$])
})

// 図7.2：振り子1だけを振らせてはなしたときの振れ角（ω1 = 1、ω2 = 1.2 の例）。振れ幅（破線）がゆっくり行き来する（うなり）
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.2
  let sy = 0.5
  let T = 32
  let w1 = 1.0
  let w2 = 1.2
  let dw = (w2 - w1) / 2
  let wb = (w1 + w2) / 2
  let row(y0, f, env, name) = {
    line((0, y0), (T * sx + 0.3, y0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 1.15 * sy), (0, y0 + 1.15 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((T * sx + 0.35, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((-0.1, y0), anchor: "east", lab(size: 8.5pt)[#name])
    for sgn in (1, -1) {
      curve(t => (t * sx, y0 + sgn * env(t) * sy), 0, T, n: 120, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    }
    curve(t => (t * sx, y0 + f(t) * sy), 0, T, n: 500, stroke: (paint: c.blue, thickness: 0.8pt))
  }
  row(0, t => calc.cos(dw * t) * calc.cos(wb * t), t => calc.abs(calc.cos(dw * t)), [$theta_1$])
  row(-1.5, t => calc.sin(dw * t) * calc.sin(wb * t), t => calc.abs(calc.sin(dw * t)), [$theta_2$])
  let tm = calc.pi / (w2 - w1)
  line((tm * sx, 0.7), (tm * sx, -2.2), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  content((tm * sx, -2.25), anchor: "north", lab(size: 8pt, fill: c.red)[$t = pi \/ (omega_2 - omega_1)$])
})

#opener(no: 7, title: [連成振動], subtitle: [からみ合った振動を、それぞれが単振動する動き方に分ける])

#goals(time: [80〜100分],
  [ばねでつながれた物体の振動（#strong[連成振動]）の運動方程式を行列で書き、固有値の問題に直せる],
  [#strong[基準振動]の形と角振動数を求め、どんな動きも基準振動の重ね合わせで書けることを説明できる],
  [角振動数の近い2つの基準振動の重ね合わせで、エネルギーが行き来する#strong[うなり]が起こることを説明し、その周期を求められる],
)

#prereq[第3節（実対称行列の対角化）、第5節（2次形式、つり合いの安定）、第3巻第5節（単振動、振り子）、第3巻第6節（重ね合わせの原理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

同じ長さの2つの振り子を、弱いばねでつないで、片方だけを振らせてはなします。はじめに振れていた振り子の振れ幅はだんだん小さくなり、止まっていたほうが振れ始めます。

やがて、はじめの振り子がほとんど止まり、もう一方が大きく振れます。そしてまた、もとに戻ります。

2つの振り子が、エネルギーを行き来させているのです。

1つの振り子なら単振動ですが、つながれた2つは、たがいに引っぱり合うので、それぞれが単振動するわけではありません。

第8巻第8節では、うまい基底を見つけると、2つのおもりの動きがばらばらの単振動に分かれることを見ました。

この節では、その基底を、固有値と固有ベクトルで、いつでも見つけられることを示します。そして、振り子のエネルギーの行き来を、2つの単振動の重ね合わせとして説明します。

#recall(src: [第3・5節、第3巻第5・6節])[
  - 実対称行列の対角化（第3節）：実対称行列の固有値は実数で、固有ベクトルは、たがいに直交するように選べ、基底になります。
  - つり合いの安定（第5節）：ポテンシャルエネルギーの行列が正定値（固有値がすべて正）なら、どの向きにずらしても戻す力がはたらきます。
  - 単振動（第3巻第5節）：$x'' = -omega^2 x$ の解は $x = a cos omega t + b sin omega t$（$a$、$b$ は定数）です。長さ $ell$ の振り子では、振れの角が小さいと $theta'' = -(g \/ ell) theta$ で、$omega = sqrt(g \/ ell)$ です。
  - 重ね合わせの原理（第3巻第6節）：線形同次方程式では、解を何倍かして足したものも解です。
]

#part[基準振動]

#definition(title: [定義　連成振動])[
  ばねなどでつながれ、たがいに力をおよぼし合いながら振動する、いくつもの物体の振動を、#strong[連成振動]（coupled oscillation）と呼びます。
]

#step(1, [形を変えずに振動する動きを探す])[
  同じ質量 $m$ のおもりが $n$ 個、ばねでつながれているとします。つり合いの位置からのずれ $bold(x) = (x_1, dots, x_n)$ の運動方程式は
  $ m bold(x)'' = -K bold(x) $
  と書けます（$K$ はばね定数を含めた実対称行列で、第5節の $k K$ にあたります）。両辺を $m$ で割り、$B = K \/ m$ とすると、$bold(x)'' = -B bold(x)$ です。

  ここで、すべてのおもりが同じ角振動数 $omega$ で、そろって単振動する動き
  $ bold(x)(t) = bold(v) cos(omega t - phi) $
  を探します（$bold(v)$ は時刻によらないベクトルで、動きの形を表します）。2回微分すると $bold(x)'' = -omega^2 bold(v) cos(omega t - phi)$ なので、運動方程式に入れ、すべての時刻で等しくなるよう $cos(omega t - phi)$ の係数を比べると
  $ B bold(v) = omega^2 bold(v) $
  です。#strong[形 $bold(v)$ は $B$ の固有ベクトルで、角振動数の2乗 $omega^2$ はその固有値です]。

  $B$ は実対称行列なので、固有値は実数で、固有ベクトルは直交するように選べます。つり合いが安定なら（第5節）固有値 $lambda$ はすべて正で、$omega = sqrt(lambda)$ が決まります。
]

#definition(title: [定義　基準振動])[
  連成振動で、すべての部分が同じ角振動数でそろって単振動し、動きの形（固有ベクトル）を変えない動き方を、#strong[基準振動]（normal mode）と呼びます。その角振動数を、基準振動の角振動数と呼びます。
]

#step(2, [ばねでつないだ2つの振り子])[
  長さ $ell$、質量 $m$ の2つの振り子のおもりを、ばね定数 $k$ のばねでつなぎます（図7.1）。

  振れの角 $theta_1$、$theta_2$ が小さいとき、円に沿った向きはほぼ水平で、横のずれは $ell theta_1$、$ell theta_2$、ばねの伸びは $ell (theta_2 - theta_1)$ です。

  おもり1が円に沿って受ける力は、重力の $-m g theta_1$ と、ばねの $k ell (theta_2 - theta_1)$ なので、円に沿った位置 $ell theta_1$ の運動方程式は
  $ m ell theta''_1 = -m g theta_1 + k ell (theta_2 - theta_1) $
  です。おもり2も同じように書け、$m ell$ で割ってまとめると
  $ bold(theta)'' = -B bold(theta), quad B = mat(g \/ ell + k \/ m, -k \/ m; -k \/ m, g \/ ell + k \/ m) $
  です。1行目が $(p, q)$、2行目が $(q, p)$ の形の行列では、$B (1, 1) = (p + q) (1, 1)$、$B (1, -1) = (p - q) (1, -1)$ です。$p = g \/ ell + k \/ m$、$q = -k \/ m$ を入れると、固有値と固有ベクトルは

  - $(1, 1)$：固有値 $g \/ ell$、角振動数 $omega_1 = sqrt(g \/ ell)$
  - $(1, -1)$：固有値 $g \/ ell + 2 k \/ m$、角振動数 $omega_2 = sqrt(g \/ ell + 2 k \/ m)$

  です。$(1, 1)$ は、2つが同じ向きに同じだけ振れる動きで、ばねは伸びず、1つの振り子と同じ角振動数です。

  $(1, -1)$ は、逆向きに同じだけ振れる動きで、ばねが伸び縮みして、どちらのおもりも余分に引き戻されるので、角振動数が大きくなります。
]

#zu("7.1", fig71, [ばねでつないだ2つの振り子の、2つの基準振動。左：2つが同じ向きに振れる $(1, 1)$ では、ばねは伸びず、1つの振り子と同じ角振動数 $omega_1$ で振動する。右：逆向きに振れる $(1, -1)$ では、ばねが伸び縮みして、角振動数 $omega_2$ が大きくなる。])

#step(3, [どんな動きも、基準振動の重ね合わせ])[
  運動方程式は線形同次方程式なので、基準振動を何倍かして足したものも解です（重ね合わせの原理）。

  $n$ 個の基準振動の形 $bold(v)_1$、…、$bold(v)_n$ と角振動数 $omega_1$、…、$omega_n$ を使って
  $ bold(x)(t) = sum_(i = 1)^n bold(v)_i (a_i cos omega_i t + b_i sin omega_i t) $
  とします。$t = 0$ では、$bold(x)(0) = sum_i a_i bold(v)_i$、$bold(x)'(0) = sum_i omega_i b_i bold(v)_i$ です。$bold(v)_i$ は基底なので、どんなはじめの位置と速度にも、ちょうど合う $a_i$、$b_i$ が1組だけ決まります。

  $bold(v)_i$ がたがいに直交するので、$bold(x)(0)$ と $bold(v)_i$ の内積をとれば、ほかの項が消えて
  $ a_i = (bold(v)_i dot bold(x)(0)) / (bold(v)_i dot bold(v)_i), quad b_i = (bold(v)_i dot bold(x)'(0)) / (omega_i (bold(v)_i dot bold(v)_i)) $
  と求まります。#strong[どんな動きも、基準振動の重ね合わせです]。1つ1つの基準振動は単振動ですが、角振動数の違うものが重なるので、それぞれのおもりの動きは、一般には単振動ではありません。
]

#part[うなり]

#step(4, [振り子のエネルギーが行き来するわけ])[
  ステップ2の振り子で、振り子1だけを角 $theta_0$ 傾け、2つとも静かにはなします。$bold(theta)(0) = (theta_0, 0)$、$bold(theta)'(0) = (0, 0)$ なので、ステップ3から $b_1 = b_2 = 0$、$a_1 = (theta_0 + 0) \/ 2$、$a_2 = (theta_0 - 0) \/ 2$ で
  $ theta_1 = theta_0 / 2 (cos omega_1 t + cos omega_2 t), quad theta_2 = theta_0 / 2 (cos omega_1 t - cos omega_2 t) $
  です。ここで $overline(omega) = (omega_1 + omega_2) \/ 2$、$delta = (omega_2 - omega_1) \/ 2$ とおくと、$omega_1 = overline(omega) - delta$、$omega_2 = overline(omega) + delta$ です。加法定理 $cos(alpha minus.plus beta) = cos alpha cos beta plus.minus sin alpha sin beta$ を使うと
  $ cos omega_1 t + cos omega_2 t = 2 cos delta t cos overline(omega) t, quad cos omega_1 t - cos omega_2 t = 2 sin delta t sin overline(omega) t $
  なので
  $ theta_1 = theta_0 cos delta t space cos overline(omega) t, quad theta_2 = theta_0 sin delta t space sin overline(omega) t $
  です。ばねが弱いと、$omega_1$ と $omega_2$ は近く、$delta$ は $overline(omega)$ よりずっと小さくなります。すると、2つの振り子は角振動数 $overline(omega)$ で速く振動しながら、その振れ幅 $theta_0 abs(cos delta t)$、$theta_0 abs(sin delta t)$ が、ゆっくり入れかわります（図7.2）。$delta t = pi \/ 2$、つまり
  $ t = pi / (omega_2 - omega_1) $
  で振り子1の振れ幅は0になり（ほとんど止まり）、振り子2がはじめの振り子1と同じ振れ幅で振れます。エネルギーが、ほぼそっくり移ったのです。
]

#definition(title: [定義　うなり])[
  角振動数の近い2つの振動を重ね合わせたとき、振れ幅が、角振動数の差で決まるゆっくりした周期で大きくなったり小さくなったりする現象を、#strong[うなり]（beat）と呼びます。

  振れ幅（の大きさ）がくり返す周期は $2 pi \/ abs(omega_2 - omega_1)$ です。
]

#zu("7.2", fig72, [振り子1だけを傾けて静かにはなしたときの振れの角（$omega_1 = 1$、$omega_2 = 1.2$ の例）。速い振動の振れ幅（破線）が、2つの振り子の間をゆっくり行き来する。$t = pi \/ (omega_2 - omega_1)$（点線）で、振り子1の振れ幅は0になり、振り子2の振れ幅が最も大きくなる。])

#readeq[
  - #strong[意味]：振れ幅がくり返す周期 $2 pi \/ abs(omega_2 - omega_1)$ は、2つの角振動数の差だけで決まります（単位は s）。差が小さいほど、ゆっくり行き来します。
  - #strong[弱いばね]：$2 k \/ m$ が $g \/ ell$ よりずっと小さいとき、$epsilon$ の1次の近似 $sqrt(1 + epsilon) approx 1 + epsilon \/ 2$ から $omega_2 = omega_1 sqrt(1 + (2 k \/ m) \/ omega_1^2) approx omega_1 + k \/ (m omega_1)$ なので、$omega_2 - omega_1 approx k \/ (m omega_1)$ です。ばねが弱いほど、エネルギーが移るのに時間がかかります。
  - #strong[音]：振動数の近い2つの音叉を同時に鳴らすと、音が大きくなったり小さくなったりします。これも同じうなりで、1秒あたりのくり返しの回数は、2つの振動数の差です。
]

#misread[
  「連成振動では、それぞれのおもりも単振動する」は誤りです。単振動するのは、基準振動の形にそろえて動かしたときだけです。

  ステップ4の振り子1の振れ $theta_0 cos delta t cos overline(omega) t$ は、振れ幅が変わり続けるので、単振動ではありません。$omega_2 \/ omega_1$ が整数の比で書けないと、どれだけ待っても、はじめとまったく同じ状態には戻りません。
]

#stuck[
  #qa(
    [固有値と角振動数の関係が、わからなくなります。],
    [$bold(x)'' = -B bold(x)$ の形に書いたときの $B$ の固有値が、角振動数の2乗 $omega^2$ です。固有値そのものは角振動数ではありません。$m bold(x)'' = -K bold(x)$ のままなら、$K$ の固有値を $m$ で割ったものが $omega^2$ です。確かめるには、つながりのない1つのおもり（$K$ が1行1列の $k$）で、$omega^2 = k \/ m$ に戻るかを見ます。],
  )
]

#summary[$bold(x)'' = -B bold(x)$ の $B$ の固有ベクトルが基準振動の形、固有値が角振動数の2乗です。どんな動きも基準振動の重ね合わせで、角振動数が近いとうなりが起こります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  質量 $m$ の2つのおもりを、両側の壁とはばね定数 $k$ のばねで、おもりどうしはばね定数 $k_"c"$ のばねでつなぎます（第5節確認問題5.3 と同じつなぎ方です）。

  2つの基準振動の形と角振動数を求め、真ん中のばねが伸び縮みする形はどちらかも答えなさい。
]

#exercise("s7.2", [7.2])[
  第8巻第8節の、3本の同じばね（ばね定数 $k$）でつながれた質量 $m$ の2つのおもりで、おもり1だけを $a$ だけずらし、2つとも静かにはなします。$x_1(t)$、$x_2(t)$ を求めなさい。
]

#exercise("s7.3", [7.3])[
  質量 $m$ の3つのおもりを、4本の同じばね（ばね定数 $k$）で、両側の壁とたがいにつなぎます。

  運動方程式は $m bold(x)'' = -K bold(x)$ で、無次元行列 $K \/ k$ の固有値は $2 - sqrt(2)$、$2$、$2 + sqrt(2)$ です。対応する固有ベクトルは順に $(1, sqrt(2), 1)$、$(1, 0, -1)$、$(1, -sqrt(2), 1)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　3つの基準振動の角振動数を求めなさい。],
    [(2)　それぞれの基準振動で、3つのおもりがどう動くかを説明しなさい。角振動数が大きいものほど、どんな特徴がありますか。],
  )
]

#exercise("s7.4", [7.4])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ2の振り子で、$omega_1 = 3.00 "rad/s"$、$omega_2 = 3.10 "rad/s"$ でした。振り子1だけを傾けてはなしてから、振り子1の振れ幅がはじめて0になるまでの時間を求めなさい。],
    [(2)　振動数440 Hzと442 Hzの音叉を同時に鳴らすと、音の大きさは1秒あたり何回大きくなりますか。そのわけも、2つの振動の重ね合わせで説明しなさい。],
  )
]

#deepdive[
  分子の中の原子も、ばねでつながれたおもりのように振動し、その基準振動の多くは、分子が吸収する赤外線の振動数として観測されます（第13巻第5節「分子の振動」）。

  直線の二酸化炭素分子では、分子が曲がる振動が、曲がる向き（2つの直交する向き）によらず同じ角振動数をもち、第3節の固有値の縮退の例です。
]

#part[要点・関連節]

#clear-check(
  ([連成振動の運動方程式を行列で書き、固有値の問題に直せる], [連成振動の定義、ステップ1・2、手が止まりやすいところ、確認問題7.1]),
  ([基準振動の形と角振動数を求め、どんな動きも基準振動の重ね合わせであることを説明できる], [ステップ1〜3、基準振動の定義、図7.1、よくある誤解、確認問題7.1〜7.3]),
  ([うなりが起こるわけを説明し、その周期を求められる], [ステップ4、うなりの定義、図7.2、式を読む、確認問題7.4]),
)

#nextsec([第8節　基準座標])[
  この節では、どんな動きも基準振動の重ね合わせで書けることを見ました。次の節では、それぞれの基準振動の大きさ（係数）そのものを新しい変数（基準座標）にとると、運動方程式もエネルギーも、ばらばらの単振動の和になることを示し、質量の違うおもりにも広げます。
]
