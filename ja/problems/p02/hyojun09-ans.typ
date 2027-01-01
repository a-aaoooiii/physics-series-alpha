#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：x₀ = L/10, L/10², L/10³, L/10⁴ のときの x(t)/L。κ = 2.0 /s
#let fig-cosh = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 2.2)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (5.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.18 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 1.18 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x \/ L$])
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((0, sy), (5.2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  let cols = (c.blue, c.green, c.orange, c.red)
  let dashes = (none, "dashed", "dash-dotted", "densely-dotted")
  let names = ([$L \/ 10$], [$L \/ 10^2$], [$L \/ 10^3$], [$L \/ 10^4$])
  for i in range(4) {
    let e = calc.pow(10.0, -(i + 1))
    let T = 0.5 * calc.ln(1 / e + calc.sqrt(1 / (e * e) - 1))
    curve(t => (t * sx, e * (calc.exp(2 * t) + calc.exp(-2 * t)) / 2 * sy), 0, T, n: 120, stroke: (paint: cols.at(i), thickness: 1.4pt, dash: dashes.at(i)))
    circle((T * sx, sy), radius: 0.05, fill: cols.at(i), stroke: none)
    content((T * sx, sy + 0.1), anchor: "south", lab(size: 8pt, fill: cols.at(i))[#names.at(i)])
  }
})

#solution([9], level: "hyojun", title: [机の端からすべり落ちるロープ], aim: [変化の割合が量に比例する形を自分で作り、双曲線関数で書ける運動を導くこと。出発点の違いが、時間には対数でしか現れないことを読むこと。], fuda: "2-2, 2-4, 2-7, 1-10", back: [第2節の「変化の割合が量に比例する」、第7節の双曲線関数、第4節の展開、第1巻第10節の力学的エネルギー保存則])[
  #plan[
    ロープを引く力は、垂れた部分の重さです。落ちるほど引く力が強くなるので、加速度が $x$ に比例して増えていきます。

    $x'' = kappa^2 x$ には2回微分が入っていますが、$x'$ と $kappa x$ を足した量、引いた量を考えると、どちらも「変化の割合が、自分自身に比例する」形になります。この形なら、指数関数に限られることがわかっています。時間 $T$ は、$cosh$ を指数関数で書いて、2次方程式にして解きます。
  ]
  #solve[
    #strong[(1)]　ロープは全体が同じ速さ $x'$、同じ加速度 $x''$ で動きます。ロープの動く向きにはたらく外からの力は、垂れた部分の重さだけです。1 m あたりの質量は $m \/ L$ なので、垂れた部分の重さは $(m \/ L) x g$ です。机と管は、動く向きと垂直な力しか出しません。ロープの部分どうしが引き合う力は、作用反作用で打ち消し合います。

    したがって、運動方程式は次のとおりです。
    $ m x'' = (m g) / L x quad "つまり" quad x'' = g / L x = kappa^2 x $

    引く力 $F = (m g \/ L) x$ は位置だけで決まるので、ポテンシャルエネルギーが作れます。$F = -upright(d) U \/ upright(d) x$ で $U(0) = 0$ となるのは $U = -(m g \/ (2 L)) x^2$ です。離した瞬間は速さが0なので、力学的エネルギー保存則から
    $ 1 / 2 m (x')^2 - (m g) / (2 L) x^2 = - (m g) / (2 L) x_0^2 $
    です。左辺の2つ目の項を右辺に移し、両辺に $2 \/ m$ をかけます。$g \/ L = kappa^2$ なので、$(x')^2 = kappa^2 (x^2 - x_0^2)$ になります。
    #kotae[力 $(m g \/ L) x$ が質量 $m$ の全体を動かすので $x'' = kappa^2 x$。\ $U = -(m g \/ (2 L)) x^2$ を使って $(x')^2 = kappa^2 (x^2 - x_0^2)$。]

    #strong[(2)]　$p = x' + kappa x$ を微分して、(1) の $x'' = kappa^2 x$ を入れます。
    $ p' = x'' + kappa x' = kappa^2 x + kappa x' = kappa (x' + kappa x) = kappa p $
    $q = x' - kappa x$ も同じように計算します。
    $ q' = x'' - kappa x' = kappa^2 x - kappa x' = -kappa (x' - kappa x) = -kappa q $

    どちらも、変化の割合が自分自身に比例しています。この形の量は、はじめの値に指数関数をかけたものに限られます。$t = 0$ では $x' = 0$、$x = x_0$ なので、$p(0) = kappa x_0$、$q(0) = -kappa x_0$ です。
    $ p = kappa x_0 ee^(kappa t), quad q = -kappa x_0 ee^(-kappa t) $

    $p - q = 2 kappa x$ なので、引き算して $2 kappa$ で割ると、$x$ が出ます。
    $ x = (p - q) / (2 kappa) = x_0 (ee^(kappa t) + ee^(-kappa t)) / 2 = x_0 cosh kappa t $
    #kotae[$p' = kappa p$、$q' = -kappa q$ から $p = kappa x_0 ee^(kappa t)$、$q = -kappa x_0 ee^(-kappa t)$。$x = (p - q) \/ (2 kappa) = x_0 cosh kappa t$。]

    #strong[(3)]　$x(T) = L$ は $cosh kappa T = L \/ x_0$ です。$w = ee^(kappa T)$ とおくと、$(w + 1 \/ w) \/ 2 = L \/ x_0$ です。両辺に $2 w$ をかけて整理すると、$w$ の2次方程式になります。
    $ w^2 - (2 L) / x_0 w + 1 = 0 quad "より" quad w = L / x_0 plus.minus sqrt(L^2 / x_0^2 - 1) $
    2つの解の積は1なので、一方は1より大きく、もう一方は1より小さい数です。$T > 0$ なら $w = ee^(kappa T) > 1$ なので、プラスのほうをとります。両辺の自然対数をとって $kappa$ で割ると
    $ T = 1 / kappa ln (L / x_0 + sqrt(L^2 / x_0^2 - 1)) $
    となります。$L \/ x_0$ が1よりずっと大きいとき、根号の中の $-1$ は $L^2 \/ x_0^2$ に比べて無視できて、根号は $L \/ x_0$ とほとんど同じです。したがって $T approx (1 \/ kappa) ln (2 L \/ x_0)$ です。

    数を入れます。$kappa = sqrt(9.8 \/ 2.45) = 2.0$~/s です。
    - $x_0 = L \/ 10$：$ln 20 = ln 2 + ln 10 approx 2.996$ なので、$T approx 1.5$~s です。
    - $x_0 = L \/ 10^4$：$ln (2 times 10^4) = ln 2 + 4 ln 10 approx 9.905$ なので、$T approx 5.0$~s です。
    #kotae[$T = (1 \/ kappa) ln (L \/ x_0 + sqrt(L^2 \/ x_0^2 - 1))$。$x_0 = L \/ 10$ で約 1.5 s、$x_0 = L \/ 10^4$ で約 5.0 s。]

    #strong[(4)]　$cosh u = 1 + u^2 \/ 2 + dots.c$ なので、$kappa t$ が1よりずっと小さいあいだは
    $ x approx x_0 (1 + (kappa t)^2 / 2) = x_0 + 1 / 2 (g x_0) / L t^2 $
    です（$kappa^2 = g \/ L$ を使いました）。これは、加速度 $g x_0 \/ L$ の等加速度運動の式です。

    けれども、この見え方は、$kappa t$ が1に近づくと終わります。垂れた部分がのびると、引く力も加速度も大きくなるからです。$kappa t$ が1より大きくなると、$ee^(-kappa t)$ は小さくなって、$x approx (x_0 \/ 2) ee^(kappa t)$ となります。同じ時間がたつごとに、同じ倍率で長くなる増え方です。

    10倍になるのにかかる時間は $(ln 10) \/ kappa approx 1.15$~s で、$x_0$ によりません。だから $x_0$ を10分の1にしても、「もう1回、10倍になる」時間が 1.15 s 増えるだけです。1000分の1なら $3 times 1.15 approx 3.5$~s 増えて、1.5 s が 5.0 s になります（図2）。
    #kotae[はじめは $x approx x_0 + (1 \/ 2)(g x_0 \/ L) t^2$。そのあとは $ee^(kappa t)$ で増える。\ $x_0$ が10分の1になっても、10倍になる時間（約 1.15 s）が1回増えるだけだから。]

    #zu([2], fig-cosh, [$x_0$ を10分の1ずつ小さくしたときの $x(t)$（$kappa = 2.0$~/s）。どの曲線も、のびていく部分の形は同じで、約 1.15 s ずつ右へずれている。])
  ]
  #verify(
    unit: [$kappa = sqrt(g \/ L)$ は、m/s² を m で割った 1/s² の平方根なので 1/s です。だから $kappa t$ は単位のない数になり、$T = (1 \/ kappa) ln (dots)$ は s になります。],
    limit: [$x_0 -> L$ では、$ln$ の中が1に近づき、$T -> 0$ です。はじめからほとんど垂れていれば、すぐに落ちきります。$x_0 -> 0$ では $T$ が限りなく大きくなります。まったく垂れていなければ、引く力がなく、動き出しません。],
    number: [(2) の $x = x_0 cosh kappa t$ から $x' = kappa x_0 sinh kappa t$ です。$cosh^2 - sinh^2 = 1$ を使うと、$(x')^2 = kappa^2 (x^2 - x_0^2)$ となり、(1) と合います。$x_0 = L \/ 10$ で落ちきる速さは $2.0 times sqrt(2.45^2 - 0.245^2) approx 4.9$~m/s です。],
  )
  #pitfall[
    - (1) で、動く質量を垂れた部分だけの $(m \/ L) x$ とする誤りです。$x'' = g$ となって、$x_0$ がどんなに小さくても、はじめから自由落下することになります。机の上の部分も同じ速さで動くので、動かす質量はいつも全体の $m$ です。
    - (1) で、$U = -(m g \/ L) x^2$ と、$1 \/ 2$ を忘れる誤りです。垂れた部分の質量に落ちた長さ $x$ をかけたものですが、部分ごとに落ちた長さは違い、平均は $x \/ 2$ です。このままだと $(x')^2 = 2 kappa^2 (x^2 - x_0^2)$ となり、両辺を微分すると $x'' = 2 kappa^2 x$ で、運動方程式と合わないので気づけます。
    - (4) で、はじめの加速度のまま最後まで落ちると考える誤りです。$x_0 = L \/ 10^4$ では、$L - x_0 = (1 \/ 2)(g x_0 \/ L) T^2$ から約 71 s となり、本当の 5.0 s の10倍以上になります。
  ]
  #further[
    垂れた長さがたった $10^(-10)$~m（原子1個ほど）でも、摩擦がなければ、式の上では約 12 s で落ちきります。つり合いの位置からのごく小さなずれが、指数関数で大きくなる動きは、第3巻第11節「平衡点のまわりの小さな振動」で調べます。出発点の小さな違いが先の予想を難しくする話は、第61巻第6節「カオス」に出てきます。
  ]
]
