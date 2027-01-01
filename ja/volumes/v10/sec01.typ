#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 波形の例 g(x) = sin x + 0.55 sin 2x + 0.3 cos 3x（周期 2π）
#let g1(x) = calc.sin(x) + 0.55 * calc.sin(2 * x) + 0.3 * calc.cos(3 * x)

// 図1.1：周期関数の例。同じ形が 2π ごとにくり返す
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.4
  let sy = 0.55
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-0.6, 0), P(3 * 2 * calc.pi + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -2.0), P(0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(3 * 2 * calc.pi + 1.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, 2.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  // 周期の区切り
  for k in (1, 2, 3) {
    let xk = 2 * calc.pi * k
    line(P(xk, -1.75), P(xk, 1.85), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    content(P(xk, -1.85), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(2 * k) pi$])
  }
  fplot(g1, 0, 3 * 2 * calc.pi, sx: sx, sy: sy, n: 300, stroke: (paint: c.blue, thickness: 1.0pt))
  // 1周期を示す両矢印
  let y0 = 2.05
  line(P(2 * calc.pi, y0), P(4 * calc.pi, y0), stroke: (paint: c.orange, thickness: 0.7pt),
    mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.45))
  content(P(3 * calc.pi, y0 + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[周期 $2 pi$])
})

// 図1.2：図1.1の波形を、3つの成分に分ける（1周期 −π ≤ x ≤ π）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.42
  let rows = (
    (x => calc.sin(x), [$sin x$], c.blue),
    (x => 0.55 * calc.sin(2 * x), [$0.55 sin 2 x$], c.orange),
    (x => 0.3 * calc.cos(3 * x), [$0.3 cos 3 x$], c.green),
    (g1, [3つの和], c.ink),
  )
  let gap = 1.45
  for (i, r) in rows.enumerate() {
    let (f, name, col) = r
    let y0 = -gap * i
    let st = (paint: c.sub, thickness: 0.45pt)
    line((-calc.pi * sx - 0.15, y0), (calc.pi * sx + 0.25, y0), stroke: st)
    line((0, y0 - 0.62), (0, y0 + 0.62), stroke: st)
    for k in (-calc.pi, calc.pi) {
      line((k * sx, y0 - 0.05), (k * sx, y0 + 0.05), stroke: st)
    }
    curve(t => (t * sx, y0 + f(t) * sy), -calc.pi, calc.pi, n: 120, stroke: (paint: col, thickness: 1.0pt))
    content((-calc.pi * sx - 0.3, y0), anchor: "east", lab(size: 8.5pt, fill: col, name))
    if i < 3 {
      content((calc.pi * sx + 0.45, y0 - 0.72), anchor: "center", lab(size: 10pt, fill: c.sub)[$+$])
    } else {
      // 目盛りの文字は、曲線の端（y0 − 0.13）から離して置く
      content((-calc.pi * sx, y0 - 0.3), anchor: "north", lab(size: 8pt, fill: c.sub)[$-pi$])
      content((calc.pi * sx, y0 - 0.3), anchor: "north", lab(size: 8pt, fill: c.sub)[$pi$])
    }
  }
})

// 図1.3：くり返す四角い波（灰）と、ステップ6の和。n = 1 まで（橙）、n = 3 まで（緑）、n = 9 まで（青）
#let sq(x) = if x > 0 { 1 } else { -1 }
#let sqsum(x, nmax) = {
  let s = 0
  for n in range(1, nmax + 1, step: 2) { s += calc.sin(n * x) / n }
  4 / calc.pi * s
}
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.2
  let sy = 1.2
  let P(x, y) = (sx * x, sy * y)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-calc.pi - 0.4, 0), P(calc.pi + 0.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.55), P(0, 1.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(calc.pi + 0.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(0, 1.7), anchor: "south", lab(size: 8pt, fill: c.sub)[$f(x)$])
  for (k, t) in ((-calc.pi, [$-pi$]), (calc.pi, [$pi$])) {
    line(P(k, -0.06), P(k, 0.06), stroke: st)
  }
  content(P(-calc.pi, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$-pi$])
  content(P(calc.pi, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$pi$])
  for (k, t) in ((1, [$1$]), (-1, [$-1$])) {
    line(P(-0.06, k), P(0.06, k), stroke: st)
  }
  // 目盛りの文字は、曲線と太線の通らない側に置く（1 は縦軸の左、−1 は縦軸の右。凡例はその右へずらす）
  content(P(-0.12, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content(P(0.12, -1), anchor: "west", lab(size: 8pt, fill: c.sub)[$-1$])
  // 四角い波
  let gst = (paint: c.sub, thickness: 1.6pt)
  line(P(-calc.pi, -1), P(0, -1), stroke: gst)
  line(P(0, 1), P(calc.pi, 1), stroke: gst)
  line(P(0, -1), P(0, 1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(x => sqsum(x, 1), -calc.pi, calc.pi, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  fplot(x => sqsum(x, 3), -calc.pi, calc.pi, sx: sx, sy: sy, n: 160, stroke: (paint: c.green, thickness: 0.8pt))
  fplot(x => sqsum(x, 9), -calc.pi, calc.pi, sx: sx, sy: sy, n: 300, stroke: (paint: c.blue, thickness: 1.0pt))
  // 凡例
  let lx = 0.95
  let ly = -0.42
  for (i, it) in ((c.orange, "dashed", [$n = 1$ まで]), (c.green, none, [$n = 3$ まで]), (c.blue, none, [$n = 9$ まで])).enumerate() {
    let (col, d, t) = it
    let y = ly - 0.3 * i
    line(P(lx, y), P(lx + 0.55, y), stroke: (paint: col, thickness: 0.9pt, dash: d))
    content(P(lx + 0.65, y), anchor: "west", lab(size: 8pt, fill: col, t))
  }
})

#opener(no: 1, title: [波形を成分に分ける], subtitle: [くり返す形を、単振動の形の和に分ける])

#goals(time: [70〜90分],
  [#strong[周期関数]の意味を説明し、関数の周期を求められる],
  [$1$、$cos n x$、$sin n x$ が、長さ $2 pi$ の区間でたがいに直交することを、積分で確かめられる],
  [有限個の $cos n x$ と $sin n x$ の和で書かれた関数の係数を、内積で取り出せる],
)

#prereq[第8巻第10節（関数の内積、直交関数）、第8巻第7節（成分を内積で取り出す）、第1巻第5節（定積分、微積分の基本定理）、高校の数学（三角関数の性質、積を和に直す式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

音さ（おんさ）をたたくと、空気の圧力は時間とともに正弦関数の形で変わり、きれいな単振動になります。

同じ高さの音をバイオリンで出すと、圧力の変わり方はもっと複雑な形になります。それでも、その形は一定の時間ごとに同じようにくり返し、くり返しの時間（周期）が同じなので、耳には同じ高さの音に聞こえます。違うのは、1周期の中の形で、これが音色の違いです。

この複雑な形は、基本の振動数の単振動に、2倍、3倍、… の振動数の単振動を、いろいろな大きさで足したものとして書けます。

どの振動数がどれだけ含まれているかがわかれば、音色を数で表せます。第8巻第10節では、関数を内積で直交する形に分け、係数を内積1回で取り出しました。

この節では、その考え方を、くり返す形（周期関数）に使います。この巻では、時刻の関数も位置の関数も、まず変数を $x$ と書いて扱います。時刻に特有の約束は、第10節で決めます。

#recall(src: [第8巻第7節・第10節、第1巻第5節、高校の数学])[
  - 関数の内積と直交関数（第8巻第10節）：区間 $a <= x <= b$ の実数の関数について、内積を $chevron.l f, g chevron.r = integral_a^b f(x) g(x) dif x$ と決めます。内積が0の2つの関数は直交すると言い、$|f| = sqrt(chevron.l f\, f chevron.r)$ を $f$ の大きさとします。どの2つも直交する関数の組を、直交関数と呼びました。
  - 成分を内積で取り出す（第8巻第7節・第10節）：直交関数 $phi_n$ で $f = sum_n c_n phi_n$ と書けているとき、$phi_m$ との内積で $m$ の項だけが残り、$c_m = chevron.l phi_m, f chevron.r \/ chevron.l phi_m, phi_m chevron.r$ です。大きさの2乗で割ることを忘れないようにします。
  - 微積分の基本定理（第1巻第5節）：積分 $integral_a^b h(x) dif x$ を上端 $b$ で微分すると $h(b)$、下端 $a$ で微分すると $-h(a)$ です。
  - 三角関数（高校の数学）：$sin x$ と $cos x$ は、$2 pi$ ごとに同じ値をくり返します。$cos(-x) = cos x$、$sin(-x) = -sin x$ です。加法定理から、積を和に直す次の式が出ます。
    $ cos A cos B = 1 / 2 [cos(A - B) + cos(A + B)], quad sin A sin B = 1 / 2 [cos(A - B) - cos(A + B)] $
    $ sin A cos B = 1 / 2 [sin(A + B) + sin(A - B)] $
]

#part[周期関数]

#step(1, [同じ形がくり返す関数])[
  図1.1の関数 $f(x)$ は、$x$ が $2 pi$ 進むごとに、まったく同じ形をくり返します。どの $x$ でも
  $ f(x + 2 pi) = f(x) $
  が成り立つ、ということです。$x$ が時刻なら、一定の時間ごとに同じ変わり方をくり返す音の波形です。$x$ が位置なら、一定の間隔ごとに同じ形が並ぶ、結晶の中の原子の並びのようなものです。
]

#zu("1.1", fig11, [周期関数の例 $f(x) = sin x + 0.55 sin 2 x + 0.3 cos 3 x$。$x$ が $2 pi$ 進むごとに、同じ形をくり返す。])

#definition(title: [定義　周期関数])[
  正の数 $P$ があって、すべての $x$ で
  $ f(x + P) = f(x) $
  が成り立つとき、$f$ を#strong[周期関数]（periodic function）と呼び、$P$ をその周期と呼びます。
]

#readeq[
  - #strong[意味]：$x$ を $P$ だけずらしても、関数の値が変わらないことです。同じ形のくり返しなので、1周期分の形がわかれば、全体がわかります。
  - #strong[周期は1つではない]：$P$ が周期なら、$x$ を $P$ ずつ2回ずらしても値は変わらないので、$2 P$ も周期です。同じように、$3 P$、$4 P$、… も周期です。ふつう「周期」と言えば、その中でいちばん短いものを指します。
  - #strong[単位]：周期 $P$ の単位は $x$ と同じです。$x$ が時刻（s）なら $P$ も s、$x$ が位置（m）なら $P$ も m です。
  - #strong[確かめ]：$sin 2 x$ は、$x$ が $pi$ 進むと、中身の $2 x$ が $2 pi$ 進むので、周期は $pi$ です。$pi$ が周期なので、$2 pi$ も $sin 2 x$ の周期です。
]

#step(2, [周期 $2 pi$ の部品])[
  周期 $2 pi$ の関数を分けるための部品を集めます。正の整数 $n$ について、$cos n x$ と $sin n x$ は、$x$ が $2 pi$ 進むと中身の $n x$ が $2 pi n$ 進み、$2 pi$ の整数倍なので
  $ cos n (x + 2 pi) = cos(n x + 2 pi n) = cos n x, quad sin n (x + 2 pi) = sin n x $
  です。どれも周期 $2 pi$ の関数で、$x$ が $2 pi$ 進むあいだに、ちょうど $n$ 回振動します。定数の関数 $1$ も、どんな $x$ でも同じ値なので、周期 $2 pi$ の関数の仲間に入れます。

  これらを数倍して足したものも、周期 $2 pi$ の関数です。図1.1の関数は、図1.2のように
  $ f(x) = sin x + 0.55 sin 2 x + 0.3 cos 3 x $
  と、3つの部品の和で書かれています。音で言えば、$sin x$ が基本の振動数の音、$sin 2 x$ と $cos 3 x$ が、2倍と3倍の振動数の音です。
]

#zu("1.2", fig12, [図1.1の波形を成分に分けたもの。1周期 $-pi <= x <= pi$ で、上の3つのグラフを足すと、いちばん下の形になる。])

#part[直交する部品]

#step(3, [1周期の区間で内積を決める])[
  部品の係数を内積で取り出すために、周期 $2 pi$ の関数どうしの内積を、1周期の区間の積分で決めます。
  $ chevron.l f, g chevron.r = integral_(-pi)^pi f(x) g(x) dif x $
  1周期より長く積分しても、同じ形の部分をくり返し足すだけなので、1周期で十分です。

  区間の始まりは、どこでもかまいません。周期 $2 pi$ の関数 $h$ について、始まりを $a$ とした1周期の積分
  $ I(a) = integral_a^(a + 2 pi) h(x) dif x $
  を $a$ で微分すると、微積分の基本定理から
  $ (dif I) / (dif a) = h(a + 2 pi) - h(a) = 0 $
  なので、$I(a)$ は $a$ によらない一定の値です。$0$ から $2 pi$ でも $-pi$ から $pi$ でも、同じ積分になります。

  この巻では、$0$ について左右対称な $-pi <= x <= pi$ を使います（対称性の使い方は第2節で見ます）。
]

#step(4, [部品どうしの内積を計算する])[
  まず、0でない整数 $k$ について、1周期の積分は
  $ integral_(-pi)^pi cos k x dif x = [(sin k x) / k]_(-pi)^pi = 0, quad integral_(-pi)^pi sin k x dif x = [- (cos k x) / k]_(-pi)^pi = 0 $
  です（$sin k pi = 0$、$cos k pi = cos(-k pi)$ だからです）。$k = 0$ なら、$cos 0 = 1$ の積分で $2 pi$ です。

  $m$ と $n$ を正の整数とします。積を和に直すと
  $ integral_(-pi)^pi cos m x cos n x dif x = 1 / 2 integral_(-pi)^pi [cos (m - n) x + cos (m + n) x] dif x $
  です。$m + n$ は0でない整数なので、2つ目の積分は0です。1つ目は、$m != n$ なら0、$m = n$ なら $cos 0 = 1$ で $2 pi$ です。

  したがって、$m != n$ なら0、$m = n$ なら $pi$ です。$sin m x sin n x$ も、同じように $(1 \/ 2)[cos (m - n) x - cos (m + n) x]$ に直して、$m != n$ なら0、$m = n$ なら $pi$ です。

  $sin m x cos n x$ は $(1 \/ 2)[sin (m + n) x + sin (m - n) x]$ で、$sin$ の積分はいつも0なので、$m = n$ のときも含めて0です。最後に、$1$ との内積は $cos n x$ と $sin n x$ の1周期の積分そのもので、どちらも0です。
]

#theorem(title: [定理　三角関数の直交関係])[
  $m$、$n$ を正の整数とします。$-pi <= x <= pi$ の関数の内積で
  $ chevron.l cos m x, cos n x chevron.r = pi delta_(m n), quad chevron.l sin m x, sin n x chevron.r = pi delta_(m n), quad chevron.l sin m x, cos n x chevron.r = 0 $
  $ chevron.l 1, cos n x chevron.r = chevron.l 1, sin n x chevron.r = 0, quad chevron.l 1, 1 chevron.r = 2 pi $
  です（$delta_(m n)$ はクロネッカーのデルタ：$m = n$ のとき1、ほかは0）。$1$、$cos x$、$sin x$、$cos 2 x$、$sin 2 x$、… は、たがいに直交する関数の組です。
]

#readeq[
  - #strong[意味]：違う部品の積は、1周期の中で正の部分と負の部分の面積がちょうど打ち消し合います。部品どうしは、たがいに「まったく似ていない」形です。
  - #strong[大きさ]：$|cos n x|^2 = |sin n x|^2 = pi$ で、$|1|^2 = 2 pi$ です。$cos^2 n x$ は0と1のあいだを振動して、1周期の平均が $1 \/ 2$ なので、積分が $2 pi$ の半分になります。
  - #strong[単位]：周期を $2 pi$ にとったので、$x$ は単位のない数です（時刻 $t$ なら、$x = omega t$ のような角度にあたります）。$f$ と $g$ の単位の積が、内積の単位です。
  - #strong[確かめ]：$m = n = 1$ では、$sin^2 x = (1 - cos 2 x) \/ 2$ なので
    $ integral_(-pi)^pi sin^2 x dif x = 1 / 2 integral_(-pi)^pi (1 - cos 2 x) dif x = 1 / 2 times 2 pi = pi $
    で、定理の $pi delta_(1 1) = pi$ と一致します。
]

#misread[
  「振動数が同じ部品どうしは直交しない」と考えるのは誤りです。$sin n x$ と $cos n x$ は振動数が同じですが、積 $sin n x cos n x = (1 \/ 2) sin 2 n x$ の1周期の積分は0なので、直交します。

  同じ振動数でも、山の位置が $1 \/ 4$ 周期ずれた形は、たがいに独立な部品です。たとえば $cos(n x - alpha) = cos alpha cos n x + sin alpha sin n x$ のように、山の位置（位相）がずれた振動は、この2つの部品の和で書けます。
]

#part[係数を取り出す]

#step(5, [内積で係数を取り出す])[
  周期 $2 pi$ の関数が、有限個の部品の和で
  $ f(x) = a_0 / 2 + sum_(n = 1)^N (a_n cos n x + b_n sin n x) $
  と書けているとします。定数の項を $a_0$ ではなく $a_0 \/ 2$ と書く理由は、このすぐあとで見ます。

  両辺と $cos m x$（$m >= 1$）の内積をとると、直交関係から、$a_m cos m x$ の項だけが残り
  $ chevron.l cos m x, f chevron.r = a_m chevron.l cos m x, cos m x chevron.r = pi a_m $
  です。同じように、$sin m x$ との内積は $pi b_m$ です。$1$ との内積は、定数の項だけが残って $(a_0 \/ 2) times 2 pi = pi a_0$ です。どれも $pi$ で割れば係数が出ます。
  $ a_n = 1 / pi integral_(-pi)^pi f(x) cos n x dif x quad (n = 0, 1, 2, dots) $
  $ b_n = 1 / pi integral_(-pi)^pi f(x) sin n x dif x quad (n = 1, 2, dots) $
  $cos 0 x = 1$ なので、$a_0$ も $a_n$ と同じ式で求まります。定数の項を $a_0 \/ 2$ と書いたのは、$|1|^2 = 2 pi$ が $|cos n x|^2 = pi$ の2倍なのを吸収して、式をそろえるためです。
]

#readeq[
  - #strong[意味]：$a_n$ と $b_n$ は、$f$ の中に、$n$ 倍の振動数の部品がどれだけ含まれているかを表します。$a_0 \/ 2 = (1 \/ 2 pi) integral_(-pi)^pi f dif x$ は、$f$ の1周期の平均です。
  - #strong[単位]：$a_n$、$b_n$ の単位は $f$ と同じです。
  - #strong[確かめ]：$f(x) = 3$（定数）なら、$a_0 = (1 \/ pi) times 3 times 2 pi = 6$ で、定数の項は $a_0 \/ 2 = 3$ です。ほかの係数は、$cos n x$ と $sin n x$ の1周期の積分が0なので、すべて0です。
]

#example("read-1",title: [波形の成分を取り出す])[
  図1.1の $f(x) = sin x + 0.55 sin 2 x + 0.3 cos 3 x$ について、$b_2$ を内積で取り出してみます。直交関係から
  $ chevron.l sin 2 x, f chevron.r &= chevron.l sin 2 x, sin x chevron.r + 0.55 chevron.l sin 2 x, sin 2 x chevron.r + 0.3 chevron.l sin 2 x, cos 3 x chevron.r \
    &= 0 + 0.55 pi + 0 $
  なので、$b_2 = 0.55 pi \/ pi = 0.55$ で、もとの係数に戻ります。

  式の形がわからなくても、積分で係数が求まることも確かめます。$f(x) = cos^3 x$ の $a_1$ は
  $ a_1 = 1 / pi integral_(-pi)^pi cos^4 x dif x $
  です。$cos^2 x = (1 + cos 2 x) \/ 2$ を2回使うと
  $ cos^4 x = 1 / 4 (1 + cos 2 x)^2 = 1 / 4 (1 + 2 cos 2 x + cos^2 2 x) = 3 / 8 + 1 / 2 cos 2 x + 1 / 8 cos 4 x $
  で、1周期の積分は $(3 \/ 8) times 2 pi = 3 pi \/ 4$ なので、$a_1 = 3 \/ 4$ です。実際、3倍角の公式 $cos 3 x = 4 cos^3 x - 3 cos x$ から $cos^3 x = (3 \/ 4) cos x + (1 \/ 4) cos 3 x$ で、$cos x$ の係数は $3 \/ 4$ です。
]

#step(6, [有限個の和では書けない形])[
  くり返す四角い波（図1.3の灰色）を考えます。1周期で
  $ f(x) = cases(1 & quad (0 < x < pi), -1 & quad (-pi < x < 0)) $
  で、この形を $2 pi$ ごとにくり返します。値が飛ぶところがあるので、有限個のなめらかな $cos n x$ と $sin n x$ の和では書けません。

  それでも、係数の式は計算できます。第8巻第10節で見たように、$b_n sin n x$ は、$f$ の中の $sin n x$ の向きの部分だからです。

  $f$ は $f(-x) = -f(x)$ を満たすので、$f(x) cos n x$ は左右で符号が反対になり、$a_n = 0$ です。$f(x) sin n x$ は左右で同じ値なので、右半分の2倍で
  $ b_n = 2 / pi integral_0^pi sin n x dif x = 2 / pi [- (cos n x) / n]_0^pi = 2 / (n pi) (1 - cos n pi) $
  です。$cos n pi = (-1)^n$ なので、$n$ が偶数なら $b_n = 0$、奇数なら $b_n = 4 \/ (n pi)$ です。奇数の $n$ の部品を順に足していくと
  $ 4 / pi (sin x + (sin 3 x) / 3 + (sin 5 x) / 5 + dots.c) $
  で、図1.3のように、足す項を増やすほど四角い形に近づいていきます。限りなく多くの項を足すと $f$ に一致するのか、一致するとしたらどんな意味でか、が次の節からの問題です。
]

#zu("1.3", fig13, [くり返す四角い波（灰色）と、ステップ6の奇数の $n$ の部品を、$n = 1$ まで（橙の破線）、$n = 3$ まで（緑）、$n = 9$ まで（青）足したもの。足す項を増やすほど、四角い形に近づく。])

#stuck[
  #qa(
    [係数の積分を $0$ から $2 pi$ で計算したら、教科書と違う値になりました。],
    [ステップ3で見たように、周期 $2 pi$ の関数の1周期の積分は、どこから始めても同じ値です。違う値になったなら、$-pi < x < 0$ での $f$ の形を、$pi < x < 2 pi$ に正しく写せているかを確かめます。たとえば四角い波では、$pi < x < 2 pi$ での値は $-1$ です。],
  )
]

#summary[周期 $2 pi$ の関数の部品 $1$、$cos n x$、$sin n x$ は、1周期の区間でたがいに直交し、係数は $a_n = (1 \/ pi) integral_(-pi)^pi f cos n x dif x$、$b_n = (1 \/ pi) integral_(-pi)^pi f sin n x dif x$ で取り出せます。]

#exercise("E1-0", [読めない成分を探す],kind:[例題])[
周期 $2 pi$ の波を調べる装置は、1周期の平均と、$cos x$、$sin x$ の係数だけを表示します。3つとも0でした。

波はどこでも0と言えますか。0でない波を1つ考え、3つの読みを確かめてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  次の関数の周期（いちばん短いもの）を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sin 3 x$],
    [(2)　$cos(x \/ 2) + sin x$],
    [(3)　$|sin x|$],
  )
]

#exercise("s1.2", [1.2])[
  積を和に直す式を使って、次の2つの積分を計算しなさい。
  $ integral_(-pi)^pi sin 2 x sin 3 x dif x, quad integral_(-pi)^pi sin^2 3 x dif x $
]

#exercise("s1.3", [1.3])[
  $f(x) = sin^3 x$ について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　3倍角の公式 $sin 3 x = 3 sin x - 4 sin^3 x$ を使って、$f$ を $sin x$ と $sin 3 x$ の和で書き、$b_1$ と $b_3$ を答えなさい。],
    [(2)　$b_1 = (1 \/ pi) integral_(-pi)^pi sin^4 x dif x$ を計算して、(1) の $b_1$ と一致することを確かめなさい。],
  )
]

#exercise("s1.4", [1.4])[
  ある楽器の音の圧力の変化が、時刻 $t$ の関数として $p(t) = A sin omega t + B sin 2 omega t$ と書けるとします（$A$、$B$ は正の定数、$omega = 2 pi times 220 "rad/s"$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの成分の振動数（Hz）と周期を、それぞれ求めなさい。],
    [(2)　$p(t)$ の周期を求めなさい。また、$A = 0$ にすると周期はどう変わりますか。],
  )
]

#deepdive[
  周期関数を $cos n x$ と $sin n x$ に分ける考え方は、フーリエが熱の伝わり方を調べるために作ったものです。

  金属の棒の温度の分布を成分に分けると、細かい形の成分ほど速く消えていくことがわかります。この使い方は、第26巻第2節「拡散方程式を解く」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([周期関数の意味を説明し、関数の周期を求められる], [ステップ1・2、周期関数の定義、式を読む、図1.1・1.2、確認問題1.1・1.4]),
  ([$1$、$cos n x$、$sin n x$ が1周期の区間で直交することを、積分で確かめられる], [ステップ3・4、定理「三角関数の直交関係」、式を読む、よくある誤解、確認問題1.2]),
  ([有限個の $cos n x$ と $sin n x$ の和で書かれた関数の係数を、内積で取り出せる], [ステップ5・6、#study-ref("read-1")[解説例「波形の成分を取り出す」]、図1.3、手が止まりやすいところ、確認問題1.3]),
)

#nextsec([第2節　フーリエ級数])[
  この節では、周期 $2 pi$ の関数を、有限個の部品に分けました。次の節では、限りなく多くの部品を使った和（フーリエ級数）で、値の飛ぶところがある形も表せることを見て、周期が $2 pi$ でない関数や、両端を固定した弦の形にも広げます。
]
]
