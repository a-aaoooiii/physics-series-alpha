#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：φ2（青）と φ3（橙）。y = x/ℓ で φ2 ∝ (y² − 1/2)e^(−y²/2)、φ3 ∝ (y³ − 3y/2)e^(−y²/2)。
// 高さは、いちばん大きい値が1になるようにそろえる（φ2 は y² = 5/2 で 2e^(−5/4) = 0.5730、φ3 は y² = (9 + √57)/4 = 4.13746 で 0.67782）。節は φ2 が ±0.7071、φ3 が 0、±1.2247。
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.35
  line((-3.6 * sx, 0), (3.75 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.8 * sx, 0), anchor: "west", lab(size: 8pt)[$x \/ ell$])
  for v in (-3, -2, 2, 3) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for v in (-0.7071, 0.7071) { line((v * sx, -1.15 * sy), (v * sx, 1.15 * sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed")) }
  fplot(y => (y * y - 0.5) * calc.exp(-y * y / 2) / 0.5730, -3.5, 3.5, sx: sx, sy: sy, n: 240, stroke: 1.4pt + c.blue)
  fplot(y => (y * y * y - 1.5 * y) * calc.exp(-y * y / 2) / 0.67782, -3.5, 3.5, sx: sx, sy: sy, n: 240, stroke: 1.4pt + c.orange)
  for v in (-0.7071, 0.7071) { circle((v * sx, 0), radius: 0.07, fill: c.blue, stroke: none) }
  for v in (-1.2247, 0, 1.2247) { circle((v * sx, 0), radius: 0.07, fill: c.orange, stroke: none) }
  content((-1.75 * sx, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi_2$])
  content((2.1 * sx, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[$phi_3$])
})

#solution([6], level: "kihon", title: [直交と節だけで、上の状態を作る], aim: [パリティ・節の数・直交という性質だけで、固有関数の形がどこまで決まるかを確かめること。], fuda: "39-4, 39-5", back: [第4節のパリティと節定理、第5節の量子調和振動子の固有関数])[
  #plan[パリティで、多項式に残る項が半分に減ります。残った定数の符号は、節の数で決まります。定数の値は、下の状態と直交する条件で決まります。偶関数と奇関数の積の積分はいつも0なので、パリティの同じ状態との直交だけを計算すれば足ります。]
  #solve[
    #strong[(1)]　$phi_2$ は2次の多項式で、偶関数です。$ee^(-x^2 \/ (2 ell^2))$ が偶関数なので、多項式も偶関数で、$x$ の項はありません。全体の定数倍は自由に選べるので、$x^2$ の係数を1として $x^2 + ("定数")$ と書けます。節が2つあるには、$x^2 + ("定数") = 0$ が0でない実数の解を2つもつ必要があるので、定数は負です。これを $-c$（$c > 0$）と書きます。

    $phi_3$ は3次の多項式で、奇関数です。偶数次の項はなく、$x^3 + ("定数") x$ と書けます。節が3つあるには、$x = 0$ のほかに $x^2 + ("定数") = 0$ が2つの解をもつ必要があるので、定数はやはり負で、$-c'$（$c' > 0$）と書けます。
    #kotae[パリティから $x^2$ と定数、$x^3$ と $x$ の項だけが残り、節の数（2個と3個）から定数の符号が負に決まる。]

    #strong[(2)]　$phi_2$ と $phi_1$ の積は奇関数なので、積分は、$c$ がどんな値でも0です。残る条件は、$phi_0$ との直交だけです。指数関数どうしの積は $ee^(-x^2 \/ ell^2)$ になるので、条件は次のとおりです。
    $ integral_(-infinity)^infinity (x^2 - c) ee^(-x^2 \/ ell^2) dif x = (1 / 2 ell^2 - c) I_0 = 0 quad "より" quad c = 1 / 2 ell^2 $

    $phi_3$ は奇関数なので、偶関数の $phi_0$、$phi_2$ とは、$c'$ がどんな値でも直交します。残る条件は、$phi_1$ との直交だけです。
    $ integral_(-infinity)^infinity x (x^3 - c' x) ee^(-x^2 \/ ell^2) dif x = (3 / 4 ell^4 - 1 / 2 c' ell^2) I_0 = 0 quad "より" quad c' = 3 / 2 ell^2 $
    #kotae[$c = ell^2 \/ 2$、$c' = 3 ell^2 \/ 2$。パリティのちがう状態とは、いつも直交するから、同じパリティの状態との条件だけで足りる。]

    #strong[(3)]　$phi_2$ の節は $x^2 = ell^2 \/ 2$ から $x = plus.minus ell \/ sqrt(2) approx plus.minus 0.71 ell$ です。$phi_3$ の節は、$x = 0$ と、$x^2 = 3 ell^2 \/ 2$ から $x approx plus.minus 1.22 ell$ です。

    $phi_2$ の節で区切った3つの範囲は、$x < -0.71 ell$、$-0.71 ell < x < 0.71 ell$、$x > 0.71 ell$ です。$phi_3$ の節 $-1.22 ell$、$0$、$1.22 ell$ は、1つずつ入ります（図1）。上の状態の節は、下の状態の節のあいだ（遠くの端までのあいだもふくめて）に、かならず現れるという性質のとおりです。
    #zu([1], fig-k06, [$phi_2$（青）と $phi_3$（橙）。点は節。青の破線で区切った3つの範囲に、$phi_3$ の節が1つずつある。])
    #kotae[$phi_2$ は $plus.minus 0.71 ell$、$phi_3$ は $0$ と $plus.minus 1.22 ell$。3つの範囲に、$phi_3$ の節が1つずつある。]

    #strong[(4)]　方程式 $-(ℏ^2 \/ (2 m)) phi'' + V phi = E phi$ で $x -> 0$ とすると、$V$ の項が消えて
    $ E = -ℏ^2 / (2 m) (phi'') / phi quad (x -> 0) $
    です。$phi$ を $x$ の小さいところで展開し、$phi''$ を求めるのに必要な項まで残します。$ee^(-x^2 \/ (2 ell^2)) approx 1 - x^2 \/ (2 ell^2)$ なので
    $ phi_2 prop (x^2 - 1 / 2 ell^2)(1 - x^2 / (2 ell^2)) approx -1 / 2 ell^2 + 5 / 4 x^2 $
    です（$x^2$ の係数は、$1$ と $1 \/ 4$ の和です）。2回微分すると $5 \/ 2$ なので、$phi'' \/ phi -> -5 \/ ell^2$ です。

    $phi_3$ も同じように展開すると
    $ phi_3 prop (x^3 - 3 / 2 ell^2 x)(1 - x^2 / (2 ell^2)) approx -3 / 2 ell^2 x + 7 / 4 x^3 $
    です（$x^3$ の係数は、$1$ と $3 \/ 4$ の和です）。2回微分すると $(21 \/ 2) x$ なので、$phi'' \/ phi -> -7 \/ ell^2$ です。

    $ell^2 = ℏ \/ (m omega)$ から $ℏ^2 \/ (2 m ell^2) = ℏ omega \/ 2$ なので、エネルギーは次のとおりです。固有関数では $E$ がどの点でも同じなので、1つの点で調べれば決まります。
    $ E_2 = 5 times (ℏ omega) / 2 = 5 / 2 ℏ omega, quad E_3 = 7 times (ℏ omega) / 2 = 7 / 2 ℏ omega $
    #kotae[$phi_2$ は $(5 \/ 2) ℏ omega$、$phi_3$ は $(7 \/ 2) ℏ omega$。]
  ]
  #verify(
    unit: [$c$、$c'$ は、$x^2$ から引く量なので、長さの2乗の単位をもつはずです。$ell^2$ に数をかけた形で、合っています。],
    number: [$E_n = (n + 1 \/ 2) ℏ omega$ に $n = 2$、$3$ を入れた値と一致します。同じやり方で $phi_0$、$phi_1$ を調べると、$phi'' \/ phi -> -1 \/ ell^2$、$-3 \/ ell^2$ で、$ℏ omega \/ 2$、$3 ℏ omega \/ 2$ になります。],
  )
  #pitfall[
    #slip([$phi_0$ との直交の積分で、指数関数を1つ分の $ee^(-x^2 \/ (2 ell^2))$ のままにする], [$phi_0$ にも $phi_2$ にも指数関数がついているので、積では2つ分の $ee^(-x^2 \/ ell^2)$ になります。], [$c = ell^2$ となります。これで (4) を計算すると $phi'' \/ phi -> -3 \/ ell^2$ で、$phi_1$ と同じ $3 ℏ omega \/ 2$ です。同じエネルギーの束縛状態は2つないので、おかしいとわかります。])
    #slip([(4) で、多項式だけを微分し、指数関数を1とみなす], [指数関数の $-x^2 \/ (2 ell^2)$ も、2回微分すると0でない値を残します。], [$phi_2$ も $phi_3$ も $phi'' \/ phi -> -4 \/ ell^2$ で、同じ $2 ℏ omega$ になります。上の状態ほどエネルギーが高いことに反します。])
  ]
  #further[同じ手は、いくらでも続けられます。$phi_4$ は4次の偶関数で、決める定数が2つになり、$phi_0$ と $phi_2$ との直交の2つの条件で $x^4 - 3 ell^2 x^2 + 3 ell^4 \/ 4$ と決まります。方程式を解かずに上の状態へ1つずつ登る方法は、もう1つあります。第40巻第9節「生成消滅演算子」で扱います。]
]
