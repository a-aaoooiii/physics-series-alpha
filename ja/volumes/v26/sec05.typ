#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：縦に2つに割った円筒（上半分 +V0、下半分 −V0）の中の等ポテンシャル線。
// u/V0 = c の線は、(±a, 0) を通る円の弧（中心 (0, −a/T)、半径 a√(1 + 1/T²)、T = tan(πc/2)）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 1.65
  circle((0, 0), radius: A, fill: c.gray-l, stroke: none)
  for cc in (0.25, 0.5, 0.75) {
    let T = calc.tan(calc.pi * cc / 2 * 1rad)
    let cy = A / T
    let R = A * calc.sqrt(1 + 1 / (T * T))
    let t1 = calc.atan2(A, A / T)
    curve(tt => (R * calc.cos(tt), -cy + R * calc.sin(tt)), t1, 180deg - t1, n: 60, stroke: (paint: c.red, thickness: 0.8pt))
    curve(tt => (R * calc.cos(tt), cy - R * calc.sin(tt)), t1, 180deg - t1, n: 60, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  }
  line((-A, 0), (A, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  arc((0, 0), start: 4deg, stop: 176deg, radius: A, anchor: "origin", stroke: (paint: c.red, thickness: 2.4pt))
  arc((0, 0), start: 184deg, stop: 356deg, radius: A, anchor: "origin", stroke: (paint: c.blue, thickness: 2.4pt))
  for (cc, yy) in ((0.25, 0.1989), (0.5, 0.4142), (0.75, 0.6682)) {
    content((0, yy * A), box(fill: c.gray-l, inset: 1pt, lab(size: 8pt, fill: c.red)[$#cc$]))
    content((0, -yy * A), box(fill: c.gray-l, inset: 1pt, lab(size: 8pt, fill: c.blue)[$-#cc$]))
  }
  content((0, 0), box(fill: c.gray-l, inset: 1pt, lab(size: 8pt)[$0$]))
  content((0, A + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[$+V_0$])
  content((0, -A - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$-V_0$])
  content((A + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[すき間])
  content((-A - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[すき間])
})

#opener(no: 5, title: [円の中のラプラス方程式], subtitle: [極座標で分けると、円の上のフーリエ級数になる])

#goals(time: [70〜90分],
  [平面の極座標でラプラス方程式を変数分離し、角の部分が1周でもとに戻ることから $m$ が整数になることと、$r$ の部分が $r^m$、$r^(-m)$（$m = 0$ では1と $ln r$）になることを導ける],
  [円の上の値をフーリエ級数に分けて円の中の解を求め、中心の値が円の上の平均になること（平均値の性質）を、級数から確かめられる],
  [円の外や2つの円のあいだの領域では、$r^(-m)$ や $ln r$ の項も使って解を作れる],
)

#prereq[第4節（長方形のラプラス方程式）、第16巻第6節（曲線座標のラプラシアン）、第10巻第1・2節（フーリエ級数）、第18巻第6節（平均値の性質）、第25巻第5節（べき級数と初等関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

長い円筒の形の導体を縦に2つに割り、細いすき間をあけて、上半分を $+V_0$、下半分を $-V_0$ に保ったとき、円筒の中の静電ポテンシャルはどうなるでしょうか。

円い板の縁の温度を、場所によって変えて保ったとき、板の中の温度はどうなるでしょうか。

境界が円なので、第4節の直交座標の変数分離は合いません。円の上で一定の値をとる座標、つまり平面の極座標 $(r, phi)$ で分ければ、境界は $r = a$ という1つの式で表されます。

この節では、方位角に $phi$ を使うので、静電ポテンシャルも温度も、未知の関数を $u$ と書きます。

複素数の偏角も、第25巻の $theta$ ではなく、極座標の角と同じ $phi$ で書きます。

#recall(src: [第4節、第16巻第6節、第10巻第1・2節、第18巻第6節、第25巻第5節])[
  - 変数分離（第4節）：積の形の解を重ね合わせ、境界の上の値に合わせました。
  - 曲線座標のラプラシアン（第16巻第6節）：円筒座標 $(s, phi, z)$ では
    $ nabla^2 f = 1 / s (partial) / (partial s) (s (partial f) / (partial s)) + 1 / s^2 (partial^2 f) / (partial phi^2) + (partial^2 f) / (partial z^2) $
    でした。$z$ によらない平面の問題では最後の項がなく、軸からの距離 $s$ は、平面の極座標の $r$ と同じです。
  - フーリエ級数（第10巻第1・2節）：周期 $2 pi$ の区分的になめらかな関数は
    $ f(phi) = a_0 / 2 + sum_(m = 1)^infinity (a_m cos m phi + b_m sin m phi) $
    と書けます。係数は次の積分です。
    $ a_m = 1 / pi integral_0^(2 pi) f(phi) cos m phi dif phi, quad b_m = 1 / pi integral_0^(2 pi) f(phi) sin m phi dif phi $
  - 平均値の性質（第18巻第6節）：ラプラス方程式の解の値は、その点を中心とする球面の上の平均に等しくなります。
  - べき級数と初等関数（第25巻第5節）：複素数 $z = x + ii y = r ee^(ii phi)$ のべき
    $ z^m = r^m ee^(ii m phi) = r^m (cos m phi + ii sin m phi) $
    は正則です。正則関数の実部と虚部は、ラプラス方程式を満たします（第1節の思い出そう）。
]

#part[極座標で分ける]

#step(1, [積の形を入れる])[
  平面のラプラス方程式を、極座標で書きます。
  $ 1 / r (partial) / (partial r) (r (partial u) / (partial r)) + 1 / r^2 (partial^2 u) / (partial phi^2) = 0 $
  $u = R(r) Phi(phi)$ を入れ、両辺に $r^2 \/ (R Phi)$ をかけると
  $ r / R (dif) / (dif r) (r (dif R) / (dif r)) = -1 / Phi (dif^2 Phi) / (dif phi^2) $
  です。左辺は $r$ だけ、右辺は $phi$ だけの関数なので、両辺は同じ定数 $lambda$ です。
]

#step(2, [1周でもとに戻ることから、$m$ は整数])[
  角の式は $dif^2 Phi \/ upright(d) phi^2 = -lambda Phi$ です。方位角 $phi$ と $phi + 2 pi$ は平面の同じ点を表すので、$Phi(phi + 2 pi) = Phi(phi)$ でなければなりません。1つの点の温度は1つです。
  - $lambda < 0$ なら、解は $ee^(plus.minus mu phi)$（$mu = sqrt(-lambda)$）の組み合わせで、1周しても戻りません。
  - $lambda = 0$ なら $Phi = A + B phi$ で、戻るのは $B = 0$ の定数だけです。
  - $lambda > 0$ なら $Phi = A cos m phi + B sin m phi$（$m = sqrt(lambda)$）で、周期 $2 pi$ をもつのは $m$ が自然数のときだけです。
  まとめて、$lambda = m^2$（$m = 0, 1, 2, dots$）です。
]

#step(3, [$r$ の式を解く])[
  $r$ の式は $r (dif \/ upright(d) r)(r thin dif R \/ upright(d) r) = m^2 R$ です。$R = r^p$ を入れると、$r thin dif R \/ upright(d) r = p r^p$、もう1回同じ操作をして $p^2 r^p$ なので、$p^2 = m^2$、$p = plus.minus m$ です。

  $m >= 1$ なら、2つの解は $r^m$ と $r^(-m)$ です。$m = 0$ では $p = 0$ が重なるので、もう1つの解を直接探します。

  $(dif \/ upright(d) r)(r thin dif R \/ upright(d) r) = 0$ から $r thin dif R \/ upright(d) r$ は定数で、$R = ln r$ が出ます。
]

#definition(title: [定義　極座標の変数分離])[
  平面のラプラス方程式の解を、極座標で $R(r) Phi(phi)$ の形で探すことを、#strong[極座標の変数分離]と呼びます。積の形の解は
  $ 1, quad ln r, quad r^m cos m phi, quad r^m sin m phi, quad r^(-m) cos m phi, quad r^(-m) sin m phi quad (m = 1, 2, dots) $
  で、一般の解はこれらの重ね合わせです。
]

#readeq[
  - #strong[意味]：$r^m cos m phi$ と $r^m sin m phi$ は、$z^m = r^m ee^(ii m phi)$ の実部と虚部です。$r^(-m) cos m phi$ は $z^(-m)$ の実部、$ln r$ は複素対数の実部です。
  - #strong[符号]：$r^m$ は中心で0になり、外ほど大きくなります。$r^(-m)$ と $ln r$ は、中心で限りなく大きく（$ln r$ は負に）なります。
  - #strong[単位]：$r^m$ は長さの $m$ 乗の単位をもつので、円の半径 $a$ を使って $(r \/ a)^m$ と書くと、係数が $u$ と同じ単位になります。
  - #strong[確かめ]：$m=1$ の $r cos phi=x$ と $r sin phi=y$ は2回微分すると0です。第17巻第8節の無限に長い直線状の線電荷の静電ポテンシャルには $ln r$ の項があります。線電荷が正ならこの項の係数は負です。
]

#part[円の中の解と、平均値の性質]

#step(4, [円の中では、中心で有限の解だけを使う])[
  半径 $a$ の円の中（$r < a$）では、中心 $r = 0$ に電荷も熱の出入りもないので、$u$ は中心でも有限です。そのため $ln r$ と $r^(-m)$ は使えず
  $ u(r, phi) = a_0 / 2 + sum_(m = 1)^infinity (r / a)^m (a_m cos m phi + b_m sin m phi) $
  です。円の上 $r = a$ で $u = f(phi)$ なら、$f(phi) = a_0 \/ 2 + sum (a_m cos m phi + b_m sin m phi)$ なので、$a_m$、$b_m$ は $f$ のフーリエ係数そのものです。
]

#step(5, [中心の値は、円の上の平均])[
  中心 $r = 0$ では、$m >= 1$ の項がすべて0なので
  $ u(0) = a_0 / 2 = 1 / (2 pi) integral_0^(2 pi) f(phi) dif phi $
  です。中心の値は、円の上の値の平均に等しくなります。第18巻第6節の平均値の性質の、平面での形です。

  円を中心からずらしても、領域の中に入っている円なら、その円の中心を原点に選び直して同じ計算ができるので、同じことが成り立ちます。
]

#zu("5.1", fig51, [縦に2つに割った円筒の中の等ポテンシャル線（数字は $u \/ V_0$）。どれも、すき間の2点を通る円の弧になる（深追い注意）。中心を通る水平な線の上では $u = 0$。])

#example("read-10",split:false,title: [縦に2つに割った円筒])[
  円筒の上半分（$0 < phi < pi$）が $+V_0$、下半分（$pi < phi < 2 pi$）が $-V_0$ です。$f(-phi) = -f(phi)$（奇関数）なので $a_m = 0$ で
  $ b_m = 1 / pi (integral_0^pi V_0 sin m phi dif phi - integral_pi^(2 pi) V_0 sin m phi dif phi) = (2 V_0) / (m pi) (1 - cos m pi) $
  です。2つの積分は、$(1 - cos m pi) \/ m$ と $(cos m pi - 1) \/ m$ です。$b_m$ は、$m$ が奇数なら $4 V_0 \/ (m pi)$、偶数なら0です。
  $ u(r, phi) = (4 V_0) / pi sum_(m = 1, 3, 5, dots) 1 / m (r / a)^m sin m phi $
  中心の値は0で、$+V_0$ と $-V_0$ の平均です。$y$ 軸の上の $r = a \/ 2$（$phi = pi \/ 2$）では、$sin(m pi \/ 2) = 1, -1, 1, dots$ なので
  $ u = (4 V_0) / pi (1 / 2 - 1 / 3 dot 1 / 2^3 + 1 / 5 dot 1 / 2^5 - dots) $
  です。かっこの中は $0.5 - 0.04167 + 0.00625 - 0.00112 + 0.00022 - dots approx 0.4636$ なので、$u approx 0.590 V_0$ です（図5.1 の 0.5 と 0.75 の線のあいだ）。

  項は $1 \/ 2^m$ のように小さくなるので、中ほどでは数項で足ります。
]


#stuck[
  #qa(
    [$Phi$ が周期 $2 pi$ でなければならないのは、なぜですか。],
    [方位角 $phi$ と $phi + 2 pi$ は、平面の同じ点を表すからです。1つの点の温度やポテンシャルは1つなので、1周したら同じ値に戻らなければなりません。この条件が、弦の両端の条件と同じように、$m$ を整数に決めます。],
  )
  #qa(
    [円の中で $ln r$ や $r^(-m)$ を捨ててよいのは、なぜですか。],
    [中心で限りなく大きくなるからです。中心に線電荷のような源があれば $ln r$ の項が必要ですが、源がなければ、$u$ は中心でも有限です。],
  )
]

#misread[
  「中心の値は、円の上の最大値と最小値の平均」は誤りです。平均値の性質の平均は、円の1周にそった平均です。

  たとえば、円の4分の1が $V_0$、残りが0なら、中心の値は $V_0 \/ 2$ ではなく $V_0 \/ 4$ です。
]

#part[円の外と、2つの円のあいだ]

#step(6, [円の外の解])[
  円の外（$r > a$）では、中心は領域の外なので、$r^(-m)$ や $ln r$ も使えます。遠くで $u$ がどうなるかで、使う項を決めます。

  たとえば、遠くで $u$ が有限なら、そこで限りなく大きくなる $r^m$（$m >= 1$）と $ln r$ は使えません。遠くで一様な電場の静電ポテンシャル $-E_0 x = -E_0 r cos phi$ との差が0に近づくなら、$r^m$ の中から残るのは $m = 1$ の $r cos phi$ の項だけで、$ln r$ も使えません（確認問題5.2）。
]

#step(7, [2つの円のあいだ])[
  2つの円 $r = a$ と $r = b$（$a < b$）のあいだでは、中心も無限遠も領域の外なので、$r^m$ と $r^(-m)$、1と $ln r$ のすべてを使い、2つの円の上の条件で係数を決めます。

  同軸ケーブルのように、2つの円の上で値が一定なら、$m = 0$ の $A + B ln r$ だけで足ります（確認問題5.3）。
]

#summary[極座標で分けると、解は $r^(plus.minus m) cos m phi$、$r^(plus.minus m) sin m phi$、1、$ln r$ の和です。\ 円の中では係数が円の上のフーリエ係数で、中心の値は円の上の平均です。]

#exercise("E5-0", [円の内側から縁の値を求める],kind:[例題])[
極座標 $(r,phi)$ で、半径 $a$ の円内の温度 $u$ はラプラス方程式を満たし、中心で有限です。縁の温度は $A+B sin 2 phi$ です。

$r=a \/ 2$ で測ると最高が23 ℃、最低が17 ℃で、$phi=pi \/ 4$ で最高でした。縁の最高温度と最低温度を求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  極座標 $(r,phi)$ でラプラス方程式を満たし、中心で有限な $u$ を求めます。$x=r cos phi$、$y=r sin phi$ とします。
  半径 $a$ の円の上の値が $f(phi) = V_0 cos^2 phi$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$cos^2 phi$ を $cos 2 phi$ で書き直し、円の中の解を求めなさい。],
    [(2)　(1) の解を $x$ と $y$ で書き、ラプラス方程式を満たすことを確かめなさい。],
    [(3)　中心の値を求め、円の上の平均に等しいことを確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  真空中で端の影響を無視します。断面の極座標を $(r,phi)$ とし、$x=r cos phi$ です。球と比べるときは電場の向きから角を測ります。
  一様な電場 $E_0 bold(e)_x$ の中に、半径 $a$ の長い導体の円柱を、軸を $z$ 軸に合わせて置き、接地します（$u = 0$）。

  遠くでは、$u$ と $-E_0 x$ の差が0に近づきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円柱の外の静電ポテンシャルが $u = -E_0 (r - a^2 \/ r) cos phi$ であることを、極座標の変数分離の解から説明しなさい。],
    [(2)　導体の表面の電荷密度は、外向きの電場の法線成分を $E_r$ として $sigma = epsilon_0 E_r$ です。$sigma$ を求め、導体の球の場合（$3 epsilon_0 E_0 cos theta$、第18巻第8節）と比べなさい。],
  )
]

#exercise("s5.3", [5.3])[
  極座標 $(r,phi)$ でラプラス方程式を満たす $u$ を求めます。方位角の周期は $2 pi$ です。
  2つの円 $r = a$ と $r = b$（$a < b$）のあいだの領域を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　内側の円の上で $u = 0$、外側の円の上で $u = V_0$（一定）のとき、解を求めなさい。],
    [(2)　内側の円の上で $u = 0$、外側の円の上で $u = V_0 cos phi$ のとき、解を求めなさい。],
    [(3)　$r^(1 \/ 2) cos(phi \/ 2)$ も、$r$ の式と角の式（$lambda = 1 \/ 4$）を満たします。それでも2つの円のあいだの解に使えない理由を説明しなさい。],
  )
]

#deepdive[
  #study-ref("read-10")[解説例「縦に2つに割った円筒」]の級数は、複素数で $(4 V_0 \/ pi) op("Im") sum (z \/ a)^m \/ m$（$m$ は奇数）と書け、対数で足し上げられます。その結果、上半分では、点から直径を見込む角を $alpha$ として $u = 2 V_0 (1 - alpha \/ pi)$ になり、円周角の定理から、等ポテンシャル線はすき間の2点を通る円の弧です（図5.1）。

  一般の $f$ でも、級数を足し上げて、円の上の値の積分で中の値を表す式（ポアソンの積分公式）が得られます。

  円い太鼓の膜のように、$nabla^2 u = -k^2 u$ の形の方程式を極座標で分けると、$r$ の式からベッセル関数が出ます（第27巻第3節「ベッセル関数」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([極座標でラプラス方程式を変数分離し、$m$ が整数になる理由と、$r$ の部分の解を導ける], [ステップ1〜3、定義、式を読む、手が止まりやすいところ、確認問題5.3(3)]),
  ([円の上の値のフーリエ級数から円の中の解を求め、中心の値が円の上の平均になることを確かめられる], [ステップ4・5、#study-ref("read-10")[解説例「縦に2つに割った円筒」]、図5.1、よくある誤解、確認問題5.1]),
  ([円の外や2つの円のあいだで、$r^(-m)$ や $ln r$ も使って解を作れる], [ステップ6・7、確認問題5.2・5.3]),
)

#nextsec([第6節　球座標の変数分離])[
  3次元で境界が球なら、球座標で分けます。次の節では、角の部分から、極座標の $cos m phi$ に代わる新しい関数の方程式が出てくることを見ます。
]
]
