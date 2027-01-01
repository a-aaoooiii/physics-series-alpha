#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：v² を x の関数として描く（x は x0、v² は g x0 を単位に）。実線：v² = g x0 − (2/3) g x（0 ≤ x ≤ 1.5 x0）、破線：v² = 2 g x0 − g x（0 ≤ x ≤ 2 x0）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0, sy), (1.5 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  line((-0.2, 0), (2.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v^2$])
  line((0, 2 * sy), (2 * sx, 0), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  line((0, sy), (1.5 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line((sx, 0), (sx, sy / 3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (k, tx) in ((1, [$x_0$]), (1.5, [$3 x_0 \/ 2$]), (2, [$2 x_0$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((1, [$g x_0$]), (2, [$2 g x_0$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  content((0.12, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[失われた分は\ この面積 $times lambda \/ 2$])
  content((0.92 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[力学的エネルギーが保存されると思いこんだ場合])
  content((0.5 * sx, 0.78 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[(2) の結果])
})

#solution([1], level: "hatten", title: [積んだ鎖を引き上げる：仕事の一部はどこへ行く？], display: [積んだ鎖を引き上げる：\ 仕事の一部はどこへ行く？], aim: [動く部分の質量が増えていく運動を、鎖全体の運動量で追うこと。くっつく衝突が続くときに失われるエネルギーを、衝突1回分の計算から足し上げること。], fuda: "5-1, 5-2, 5-3", back: [第3節の内力と外力（質点系の運動量）、第1節の運動量と力積、第2節の完全非弾性衝突で失われる運動エネルギー])[
  #plan[
    持ち上がった部分は質量が増えていくので、そこだけに運動方程式 $m a = F$ をあてはめることはできません。そこで、床に積まれた部分もふくめた鎖全体を、1つの質点系とみます。全体の質量は変わらないので、「運動量の和の変わる速さは、外力の和に等しい」がそのまま使えます。輪が引かれる瞬間の大きな力は内力なので、式に出てきません。

    いっぽう、輪が加わるのは完全非弾性衝突と同じなので、力学的エネルギーは保存されません。(2) は、運動量の式だけから $v$ を求めます。失われるエネルギーは、輪1つの衝突で失われる分を計算して、足し合わせます。
  ]
  #solve[
    #strong[(1)]　鎖全体の長さを $ell$ とします。鎖全体にはたらく外力は、次の3つです（上向きを正とします）。

    - 手が引く力 $F$
    - 重力 $-lambda ell g$
    - 床が積まれた部分（長さ $ell - x$）を押し上げる力 $lambda (ell - x) g$

    3つを足すと、外力の和は
    $ F - lambda ell g + lambda (ell - x) g = F - lambda g x $
    です。動いているのは、持ち上がった部分（質量 $lambda x$、速さ $v$）だけなので、鎖全体の運動量は上向きに $lambda x v$ です。したがって
    $ upright(d) / (upright(d) t) (lambda x v) = F - lambda g x $
    です。この式は、$v$ が一定でなくても成り立ちます。

    $v$ が一定なら、左辺は $lambda v (dif x \/ upright(d) t) = lambda v^2$ なので
    $ F = lambda g x + lambda v^2 = lambda (g x + v^2) $
    です。$v = 2.0$~m/s、$x = 1.0$~m では
    $ F = 0.50 times (9.8 times 1.0 + 2.0^2) = 4.9 + 2.0 = 6.9 "N" $
    です。4.9 N は、持ち上がった部分の重さです。残りの 2.0 N は、新しく加わる輪に運動量を与える力です。1 s に質量 $lambda v = 1.0$~kg の輪が、速さ0から 2.0 m/s になるからです。

    次に、エネルギーをくらべます。長さが0から $x$ になるまでに手がした仕事は、積分の変数を $x'$ と書いて
    $ W = integral_0^x lambda (g x' + v^2) dif x' = 1 / 2 lambda g x^2 + lambda v^2 x $
    です。鎖の運動エネルギーは $(1 \/ 2) lambda x v^2$ です。ポテンシャルエネルギーは、床から高さ $y$ の小さな部分（質量 $lambda dif y$）の分を足して
    $ integral_0^x lambda g y dif y = 1 / 2 lambda g x^2 $
    です。力学的エネルギーは、はじめの0からこの2つの和まで増えます。仕事との差は
    $ W - (1 / 2 lambda x v^2 + 1 / 2 lambda g x^2) = 1 / 2 lambda v^2 x $
    で、手がした仕事のほうが大きくなります。

    この差は、輪が加わる衝突で失われます。質量 $mu$ の輪が1つ加わる瞬間を考えます。質量 $M = lambda x$、速さ $v$ の持ち上がった部分に、止まっている輪がくっつくのと同じです。完全非弾性衝突（反発係数0）で失われる運動エネルギーは
    $ 1 / 2 (M mu) / (M + mu) v^2 $
    です。輪は小さいので、$mu$ は $M$ よりずっと小さく、$M \/ (M + mu) approx 1$ です。失われるのは、輪1つにつき $(1 \/ 2) mu v^2$ になります。

    はじめの数個の輪だけは、$M$ と $mu$ が同じくらいなので、失われる量がこれより少なくなります。けれども、輪を小さく考えるほど、その数個の分は全体にくらべて無視できます。加わった輪の質量の和は $lambda x$ なので、失われる運動エネルギーの和は $(1 \/ 2) lambda x v^2$ で、上の差と一致します。

    #kotae[
      $F = lambda (g x + v^2)$、数値は 6.9 N。仕事と力学的エネルギーの増加の差は $lambda v^2 x \/ 2$。\
      質量 $mu$ の輪が1つくっつくたびに、$mu v^2 \/ 2$ の運動エネルギーが失われるため。
    ]

    #strong[(2)]　(1) で導いた運動量の式で $F = F_0$ とすると
    $ lambda upright(d) / (upright(d) t) (x v) = F_0 - lambda g x $
    です。右辺は、時刻ではなく $x$ の式なので、このままでは時刻で積分できません。そこで、両辺に $x v$ をかけます。$v = upright(d) x \/ upright(d) t$ なので、右辺は「$x$ だけの関数」と $dif x \/ upright(d) t$ の積になります。
    $ lambda (x v) upright(d) / (upright(d) t) (x v) = (F_0 x - lambda g x^2) (dif x) / (dif t) $
    左辺は、$x v$ をひとまとまりの量とみると、合成関数の微分から $(lambda \/ 2) (x v)^2$ の時間微分です。右辺は、$F_0 x^2 \/ 2 - lambda g x^3 \/ 3$ の時間微分です。

    引き始めでは $x = 0$ で、$v$ は限りなく大きくはならないので、$x v = 0$ です。両辺を引き始めから積分すると
    $ lambda / 2 (x v)^2 = F_0 / 2 x^2 - (lambda g) / 3 x^3 $
    です。両辺を $lambda x^2 \/ 2$ で割ると
    $ v^2 = F_0 / lambda - 2 / 3 g x, quad v = sqrt(F_0 / lambda - 2 / 3 g x) $
    です。$x -> 0$ とすると $v -> sqrt(F_0 \/ lambda)$ です。引き始めの瞬間は、持ち上がった質量が0なので、速さがいきなりこの値になります。これは、輪を限りなく小さいとみなしたためです。

    最大の高さでは $v = 0$ なので、$x = 3 F_0 \/ (2 lambda g)$ です。いっぽう、つり合う長さは、$lambda g x_0 = F_0$ から $x_0 = F_0 \/ (lambda g)$ です。したがって
    $ x_"max" = 3 / 2 x_0 $
    で、$F_0$ や $lambda$ の値によらず、ちょうど $3 \/ 2$ 倍です。数値では
    $ x_0 = 9.8 / (0.50 times 9.8) = 2.0 "m", quad x_"max" = 3.0 "m" $
    です。$x = x_0$ では力はつり合っていますが、$v^2 = F_0 \/ (3 lambda)$ で、まだ上向きに動いています。だから、つり合う長さを通りこして上がります。

    #kotae[$v = sqrt(F_0 \/ lambda - 2 g x \/ 3)$。最大の高さは $x_0 = F_0 \/ (lambda g)$ の $3 \/ 2$ 倍。\ 数値は $x_0 = 2.0$~m、最大の高さ 3.0 m。]

    #strong[(3)]　1つ目の方法です。力 $F_0$ は一定で、最大の高さまで $x_"max" = 3 x_0 \/ 2$ だけ引くので、手がした仕事は、$F_0 = lambda g x_0$ を使って
    $ W = F_0 x_"max" = 3 / 2 lambda g x_0^2 $
    です。最大の高さでは $v = 0$ なので、力学的エネルギーはポテンシャルエネルギーだけです。
    $ 1 / 2 lambda g x_"max"^2 = 1 / 2 lambda g times 9 / 4 x_0^2 = 9 / 8 lambda g x_0^2 $
    差は $(3 \/ 2 - 9 \/ 8) lambda g x_0^2 = (3 \/ 8) lambda g x_0^2$ です。$W$ で割ると $(3 \/ 8) \/ (3 \/ 2) = 1 \/ 4$ で、仕事の 1/4、つまり2割5分が失われます。

    2つ目の方法です。(1) の衝突の計算は、輪が1つ加わる一瞬の話なので、$v$ が変わっていく運動でも、その瞬間の $v$ で成り立ちます。長さが $x$ から $x + Delta x$ になるあいだに加わる輪の質量は $lambda Delta x$ なので、失われるのは $(1 \/ 2) lambda v^2 Delta x$ です。$v^2 = g x_0 - (2 \/ 3) g x$ を入れ、0から $3 x_0 \/ 2$ まで足し合わせると
    $ integral_0^(3 x_0 \/ 2) 1 / 2 lambda v^2 dif x &= 1 / 2 lambda g integral_0^(3 x_0 \/ 2) (x_0 - 2 / 3 x) dif x \
      &= 1 / 2 lambda g [x_0 x - x^2 / 3]_0^(3 x_0 \/ 2) \
      &= 1 / 2 lambda g (3 / 2 - 3 / 4) x_0^2 = 3 / 8 lambda g x_0^2 $
    で、1つ目の方法と一致します。これは、$v^2$ を $x$ の関数として描いたグラフの下の面積に、$lambda \/ 2$ をかけたものです（図2の橙の三角形）。

    #zu([2], fig2, [一定の力 $F_0 = lambda g x_0$ で引くときの、$v^2$ と $x$ の関係。実線が (2) の結果で、$x = 3 x_0 \/ 2$ で止まる。破線は、力学的エネルギーが保存されると思いこんだ場合。])

    最後に、力学的エネルギーが保存されると思いこんだ場合です。最大の高さで、手がした仕事がすべてポテンシャルエネルギーになったとすると
    $ F_0 x = 1 / 2 lambda g x^2 quad "より" quad x = (2 F_0) / (lambda g) = 2 x_0 $
    で、2倍という答えになります。衝突で失われる分まで、高さに変わると数えてしまうからです。

    #kotae[失われるのは、手がした仕事の 1/4（2割5分）。どちらの方法でも $3 lambda g x_0^2 \/ 8$。\ 力学的エネルギーが保存されると思いこむと、最大の高さは $x_0$ の2倍になってしまう。]
  ]
  #verify(
    unit: [$lambda v^2$ の単位は $("kg/m") times ("m/s")^2 = "kg" dot "m/s"^2 = "N"$ で、$lambda g x$ と同じ力です。$F_0 \/ lambda$ は N ÷ (kg/m) $=$ m²/s² で、$g x$ と同じく速さの2乗です。],
    limit: [(1) で $v -> 0$ とすると $F -> lambda g x$ で、止めたまま支える力に戻ります。(2) で $g -> 0$ とすると、$v = sqrt(F_0 \/ lambda)$ で一定です。これは、(1) で $g = 0$ とした $F = lambda v^2$ と同じです。],
    number: [$v^2 = F_0 \/ lambda - (2 \/ 3) g x$ を時刻で微分すると $2 v (dif v \/ upright(d) t) = -(2 \/ 3) g v$ なので、加速度は一定の $-g \/ 3$ です。はじめの $v^2 = 9.8 \/ 0.50 = 19.6 space "m"^2"/s"^2$ から、大きさ $9.8 \/ 3 space "m/s"^2$ の加速度で遅くなって止まるまでに進む距離は、$19.6 \/ (2 times 9.8 \/ 3) = 3.0$~m で、(2) と一致します。(3) は、仕事 29.4 J、ポテンシャルエネルギー 22.05 J で、差は 7.35 J です。],
  )
  #pitfall[
    - (1) で、手がした仕事がすべて力学的エネルギーになるとして $F = lambda g x + (1 \/ 2) lambda v^2$ とする誤り：数値は 5.9 N になります。新しく加わる輪の運動量は、1 s に $lambda v times v = 2.0 "kg" dot "m/s"$ ずつ増えるのに、重さをのぞいた力は 1.0 N しかありません。運動量の変化と力積をくらべると、合わないことで気づけます。
    - 持ち上がった部分だけに $lambda x (dif v \/ upright(d) t) = F - lambda g x$ をあてはめる誤り：$v$ が一定なら $F = lambda g x$ で、(1) の答えは 4.9 N になります。止めたまま支える力と同じで、止まっていた輪を動かす力が入っていないことで気づけます。
    - (2) で、力がつり合う $x_0$ を最大の高さとする誤り：2.0 m になります。つり合うのは力で、速さが0になるわけではありません。$x_0$ での速さを (2) の式で求めると $sqrt(19.6 \/ 3) approx 2.6$~m/s で、まだ上がっていることで気づけます。
  ]
  #further[
    本物の鎖では、輪の形や積み方しだいで、失われる量はここでの計算と変わります。逆に、机のふちに積んだ鎖が、ふちから真下へ、輪を1つずつ引き出しながら落ちるときは、同じ計算で $F_0 = 0$ とし、重力の向きを逆にすると $v^2 = (2 \/ 3) g x$ です。加速度は、いつも $g \/ 3$ になります。
  ]
]
