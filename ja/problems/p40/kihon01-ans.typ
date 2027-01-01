#import "/template/companion.typ": *

#solution([1], level: "kihon", title: [確率流は、どんな観測量の期待値か], aim: [順番を入れかえられない2つの演算子から観測量を作るには、2つの順番を平均すればよいことを、確率流を作りながら確かめること。], fuda: "40-1, 38-5", back: [第1節のエルミート演算子と、リングの運動量の固有関数、第38巻第5節の確率流])[
  #plan[デルタ関数をかけて積分すると、$x_0$ での値だけが残ります。(1) は、期待値の積分をそのまま計算します。(2) では、エルミートな $hat(p)$ と $hat(delta)$ を、内積の中で1つずつ左へ移します。すると、2つの順番の期待値がたがいに共役だとわかり、足すと虚数の部分が消えます。(3) は、できた式に波動関数を入れるだけです。]
  #solve[
    #strong[(1)]　積の微分で $psi' = (f' + ii k f) ee^(ii k x)$、共役は $psi^* = f ee^(-ii k x)$ です。$delta(x - x_0)$ をかけて積分すると、残りの部分の $x_0$ での値になるので
    $ chevron.l psi, hat(delta) hat(p) psi chevron.r = integral psi^* delta(x - x_0) (-ii ℏ psi') dif x = -ii ℏ psi^* (x_0) psi' (x_0) $
    です。$psi^* psi' = f (f' + ii k f)$ を入れて、$-ii dot ii = 1$ を使うと、次のようになります。
    $ chevron.l psi, hat(delta) hat(p) psi chevron.r = ℏ k f(x_0)^2 - ii ℏ f(x_0) f'(x_0) $
    第1項は、運動量 $ℏ k$ と確率密度 $f(x_0)^2$ の積で、ほしかった量です。ところが第2項があるので、$f(x_0) f'(x_0) != 0$ の状態では、期待値が複素数になります。観測量の期待値は、どんな状態でも実数でなければなりません。
    #kotae[$ℏ k f(x_0)^2 - ii ℏ f(x_0) f'(x_0)$。\ 虚数の部分が残る状態があるので、エルミートではなく、観測量になれない。]

    #strong[(2)]　2つの関数を $u$、$v$ とします。$hat(p)$ も $hat(delta)$ もエルミートなので、内積の右から左へ、外側のものから1つずつ移せます。
    $ chevron.l u, hat(p) hat(delta) v chevron.r = chevron.l hat(p) u, hat(delta) v chevron.r = chevron.l hat(delta) hat(p) u, v chevron.r $
    同じようにして $chevron.l u, hat(delta) hat(p) v chevron.r = chevron.l hat(p) hat(delta) u, v chevron.r$ です。順番が入れかわりますが、2つを足せば、左へ移しても同じ和になります。
    $ chevron.l u, (hat(p) hat(delta) + hat(delta) hat(p)) v chevron.r = chevron.l (hat(delta) hat(p) + hat(p) hat(delta)) u, v chevron.r $
    これに実数 $1 \/ (2 m)$ をかけた $hat(j)$ も、エルミートです。

    次に期待値を求めます。(1) の計算の1行目は、どんな $psi$ でも成り立ちます。その値を $z = -ii ℏ psi^* (x_0) psi' (x_0)$ とおきます。もう一方の順番は、上の式で $u = v = psi$ としたあと、内積の左右を入れかえると共役になるので
    $ chevron.l psi, hat(p) hat(delta) psi chevron.r = chevron.l hat(delta) hat(p) psi, psi chevron.r = z^* $
    です。$z + z^* = 2 op("Re") z$ なので、$hat(j)$ の期待値は $(op("Re") z) \/ m$ です。$psi^* psi' = a + ii b$（$a$、$b$ は実数）と書くと $-ii ℏ (a + ii b) = ℏ b - ii ℏ a$ で、実部は $ℏ b$、つまり $ℏ op("Im") (psi^* psi')$ です。したがって、期待値は確率流になります。
    $ chevron.l psi, hat(j) psi chevron.r = ℏ / m op("Im") (psi^* (x_0) psi' (x_0)) = j(x_0) $
    #kotae[$hat(p)$ と $hat(delta)$ を左へ移すと2つの順番が入れかわるので、和はエルミート。\ 2つの順番の期待値は $z$ と $z^*$ で、平均は $(op("Re") z) \/ m = j(x_0)$。]

    #strong[(3)]　$psi$ が実数なら、$psi^* psi' = psi psi'$ も実数で、虚部は0です。どの点でも $j = 0$ です。

    リングの $phi_n$ では $phi'_n = (2 pi ii n \/ L) phi_n$、$|phi_n|^2 = 1 \/ L$ なので、$phi_n^* phi'_n = 2 pi ii n \/ L^2$ です。虚部に $ℏ \/ m$ をかけると
    $ j = ℏ / m dot (2 pi n) / L^2 = p_n / (m L) $
    で、どの点でも同じです。$n = 1$、$L = 1.0 times 10^(-9)$~m の電子の速さは
    $ p_1 / m = (2 pi times 1.055 times 10^(-34)) / (9.11 times 10^(-31) times 1.0 times 10^(-9)) "m/s" approx 7.3 times 10^5 "m/s" $
    で、これを $L$ で割ると $j approx 7.3 times 10^14$ /s です。

    確率には単位がないので、$j$ の単位は「1秒あたり」です。速さを円周の長さで割った値は、古典の粒子なら「1秒に何周するか」にあたります。1周するたびに、点 $x_0$ を確率1の粒子がまるごと1回通るので、1秒に通る確率は、1秒に回る回数と同じ数になります。
    #kotae[実数なら $psi^* psi'$ も実数で $j = 0$。リングでは $j = p_n \/ (m L)$、値は $7.3 times 10^14$ /s。\ 速さ $div$ 円周の長さで、「1秒に何周するか」にあたる。]
  ]
  #verify(
    unit: [$integral delta(x - x_0) dif x = 1$ なので、$hat(delta)$ の単位は 1/m です。$hat(p) \/ m$ は m/s なので、$hat(j)$ は 1/s で、「1秒あたりの確率」の単位と合います。],
    other: [$x_0$ を動かして、すべての点の $hat(j)$ を足し合わせます。$integral delta(x - x_0) dif x_0 = 1$ なので、$hat(j)$ の積分は $(hat(p) + hat(p)) \/ (2 m) = hat(p) \/ m$、つまり速度の演算子です。リングの $phi_n$ では、$j = p_n \/ (m L)$ を1周で積分すると $p_n \/ m$ となり、たしかに速度の期待値になります。],
  )
  #pitfall[
    #slip([$hat(delta) hat(p) = hat(p) hat(delta)$ とみなして、$hat(delta) hat(p) \/ m$ のまま使う], [$hat(delta)$ は $x$ の関数をかける演算子で、微分する $hat(p)$ とは順番を入れかえられません。], [(1) の $-ii ℏ f f'$ で気づけます。(3) のリングの $phi_n$ だけで試すと、$f$ が定数で $f' = 0$ なので、正しい答えと同じになり、気づけません。])
    #slip([(3) で、$j$ を $p_1 \/ m = 7.3 times 10^5$ とする], [規格化した $phi_n$ の確率密度は1ではなく、$1 \/ L$ です。], [$p_1 \/ m$ の単位は m/s で、「1秒あたりの確率」になっていません。])
  ]
  #further[$hat(delta)$ は理想化した演算子です。実際の装置のように、面積1の細い山 $w(x)$ をかける演算子に取りかえても、(2) の計算はそのまま通り、期待値は $integral w(x) j(x) dif x$（$w$ の幅でならした確率流）になります。また、左向きの運動量をまったく含まない状態でも、流れが左向きの点ができることがあります。リングの $(2 phi_0 + phi_1) \/ sqrt(5)$ では $j = p_1 (1 + 2 cos (2 pi x \/ L)) \/ (5 m L)$ で、$x = L \/ 2$ では $-p_1 \/ (5 m L)$ です。]
]
