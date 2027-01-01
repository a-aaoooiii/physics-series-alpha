#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：時刻に比例して強くなる力で押す。速度は、抵抗のないつり合いの速度 aτt より、時間 τ だけ遅れて追いかける
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 0.85)
  xy-axes(x0: 0, x1: 4.6, y0: 0, y1: 4.2, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [$t \/ tau$], yl: [$v$])
  fplot(tt => tt, 0, 4.4, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(tt => tt - 1, 1, 4.6, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  fplot(tt => tt - 1 + calc.exp(-tt), 0, 4.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((4.4 * sx + 0.05, 4.4 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$a tau t$])
  content((4.6 * sx + 0.05, 3.6 * sy - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$v(t)$])
  content((4.6 * sx + 0.05, 3.6 * sy - 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[$a tau (t - tau)$])
  line((2 * sx, 2 * sy), (3 * sx, 2 * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((2.5 * sx, 2 * sy - 0.06), anchor: "north", lab(size: 8pt, fill: c.red)[$tau$])
})

// 図4.2：周期的な力で押したときの、速度の振幅（左）と遅れ（右）。ωτ が大きいほど、ついていけない
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.62, 2.2)
  xy-axes(x0: 0, x1: 5.2, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (1,), xl: [$omega tau$], yl: [振幅（$a_0 tau$ を1）])
  fplot(w => 1 / calc.sqrt(1 + w * w), 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  let ox = 4.6
  group({
    translate((ox, 0))
    let sy2 = 2.2 / 90
    xy-axes(x0: 0, x1: 5.2, y0: 0, y1: 98, sx: sx, sy: sy2, xt: (1, 2, 3, 4, 5), yt: (45, 90), xl: [$omega tau$], yl: [遅れの角（度）])
    line((0, 90 * sy2), (5.2 * sx, 90 * sy2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    fplot(w => calc.atan(w) / 1deg, 0, 5.2, sx: sx, sy: sy2, stroke: (paint: c.red, thickness: 1.3pt))
  })
})

#opener(no: 4, title: [1階線形微分方程式], subtitle: [同じ関数をかけて、左辺を積の微分にまとめる])

#goals(time: [70〜90分],
  [$dif y \/ upright(d) t + p(t) y = q(t)$ の形の#strong[1階線形微分方程式]を見分けられる],
  [#strong[積分因子]をかけて左辺を積の微分にまとめ、一般解と、初期条件に合う解を求められる],
  [一般解が「右辺を0にした方程式の解」と「1つの解」の和になることを説明し、時刻とともに変わる力を受ける運動に使える],
)

#prereq[第1節（一般解、特解）、第2節（変数分離）、第3節（抵抗力、終端速度と時間の目安）、第1巻第3節（積の微分）、第1巻第5節（微積分の基本定理）、第1巻第6節（部分積分）、第2巻第2節（指数関数）、第2巻第3節（三角関数の微分、逆三角関数）、第2巻第7節（2つの振動を1つの $cos$ にまとめる）（下の「思い出そう」と本文で確認します）]

#part[なぜこれが必要？]

第3節で、抵抗を受けながら落ちる物体の式 $dif v \/ upright(d) t + v \/ tau = g$ を解きました。$g$ は一定なので、速度の変化率を $v$ だけで書けました。

今度は、時刻とともに変わる力 $F(t)$ で押します。式を並べ替えると
$ (dif v)/(upright(d) t) = F(t)/m - v/tau $
です。右辺は、一般には $f(t) g(v)$ のように2つの関数の積に分けられません。

そこで $v \/ tau$ を左辺に戻し、両辺に同じ関数をかけます。どんな関数をかければ、左辺を1つの積の微分にまとめられるでしょうか。

この形にできれば、そのまま積分できます。ここで学ぶ解の組み立て方は、後で振動を調べるときにも使います。

#recall(src: [第1巻第3・5・6節、第2巻第2節、第3節])[
  - 積の微分（第1巻第3節）：$(f g)' = f' g + f g'$。
  - 指数関数の微分（第2巻第2節）：合成関数の微分から、$(upright(e)^(P(t)))' = P'(t) upright(e)^(P(t))$ です。
  - 微積分の基本定理（第1巻第5節）：$integral_(t_0)^t F'(s) dif s = F(t) - F(t_0)$。
  - 部分積分（第1巻第6節）：$integral F' G dif t = F G - integral F G' dif t$。
  - 第3節：速さに比例する抵抗力を受けて落ちる物体の速度は、$tau = m \/ b$ として次の方程式を満たし、$v(0) = 0$ なら $v = g tau (1 - upright(e)^(-t \/ tau))$ です。
    $ (dif v) / (dif t) + v / tau = g $
]

#part[積分因子]

#step(1, [わかっている例で、かける関数を見つける])[
  左辺の $v' + v \/ tau$ は、積の微分 $(mu v)' = mu v' + mu' v$ に似た形をしています。両辺に関数 $mu(t)$ をかけると、左辺は $mu v' + (mu \/ tau) v$ になるので、$mu' = mu \/ tau$ となる $mu$ を選べば、左辺はちょうど $(mu v)'$ になります。

  $mu' = mu \/ tau$ を満たす関数の1つは $upright(e)^(t \/ tau)$ です。そこで、$dif v \/ upright(d) t + v \/ tau = g$ の両辺に $upright(e)^(t \/ tau)$ をかけます。
  $ upright(e)^(t \/ tau) (dif v) / (dif t) + 1 / tau upright(e)^(t \/ tau) v = g upright(e)^(t \/ tau) $
  左辺は、積の微分 $(upright(e)^(t \/ tau) v)' = upright(e)^(t \/ tau) v' + (1 \/ tau) upright(e)^(t \/ tau) v$ そのものです。そこで両辺を積分すると
  $ upright(e)^(t \/ tau) v = g tau upright(e)^(t \/ tau) + C $
  です。$v(0) = 0$ から $C = -g tau$ で、$v = g tau (1 - upright(e)^(-t \/ tau))$ となり、第3節の結果と一致します。
]

#definition(title: [定義　1階線形微分方程式])[
  $p(t)$、$q(t)$ を与えられた関数として
  $ (dif y) / (dif t) + p(t) y = q(t) $
  の形の微分方程式を、#strong[1階線形微分方程式]（first-order linear differential equation）と呼びます。

  「線形」は、わからない関数 $y$ とその導関数が、1次の形（2乗したり、かけ合わせたりしない形）でしか入らないという意味です。
]

#step(2, [一般の場合])[
  ステップ1でかけた $upright(e)^(t \/ tau)$ は、$p = 1 \/ tau$ の原始関数 $t \/ tau$ を指数に入れたものでした。一般に、$P(t)$ を $p(t)$ の原始関数の1つ（$P' = p$）とし、$mu(t) = upright(e)^(P(t))$ とおきます。

  $mu' = p mu$ なので、方程式の両辺に $mu$ をかけると
  $ mu y' + p mu y = mu y' + mu' y = (mu y)' $
  で、左辺は積の微分になります。したがって $(mu y)' = mu q$ です。両辺を積分すると $mu y = integral mu q dif t + C$ なので
  $ y(t) = upright(e)^(-P(t)) (integral upright(e)^(P(t)) q(t) dif t + C) $
  です。どの解 $y$ から始めても、ここまで同じ手順で変形できます。しかも、定数 $C$ の値を選べばどんな初期条件にも合わせられます。これが第1節でいう一般解です。
]

#definition(title: [定義　積分因子])[
  1階線形微分方程式 $y' + p(t) y = q(t)$ で、両辺にかけると左辺が積の微分 $(mu y)'$ になる関数 $mu(t) = upright(e)^(integral p dif t)$ を、#strong[積分因子]（integrating factor）と呼びます。
]

#stuck[
  #qa(
    [積分因子の $integral p dif t$ には定数がつきます。どの定数を選べばよいのですか。],
    [どれでもかまいません。定数を $K$ だけ変えると、$mu$ は $upright(e)^K$ 倍になりますが、$(mu y)' = mu q$ の両辺が同じ数倍になるだけなので、得られる $y$ は変わりません。ふつうは計算が楽になるように、定数を0にとります。],
  )
]

#part[一般解の組み立て]

ステップ2の一般解を、2つの部分に分けて読みます。
$ y(t) = C upright(e)^(-P(t)) + y_p (t), quad y_p (t) = upright(e)^(-P(t)) integral upright(e)^(P(t)) q(t) dif t $
1つ目の $C upright(e)^(-P)$ は、右辺を0にした方程式 $y' + p y = 0$ の解です（$q = 0$ とすると $y_p = 0$ になります）。2つ目の $y_p$ は、もとの方程式の解の1つで、一般解の $C$ を0とした特解（第1節）です。

添字の $p$ は特解（particular solution）の頭文字で、係数の $p(t)$ とは別のものです。

#step(3, [解どうしの差は、右辺を0にした方程式の解])[
  $y_1$ と $y_2$ が、どちらも $y' + p y = q$ の解だとします。2つの式を引き算すると、差 $z = y_1 - y_2$ は
  $ z' + p z = (y'_1 + p y_1) - (y'_2 + p y_2) = q - q = 0 $
  を満たします。右辺の $q$ が打ち消し合うのは、方程式が $y$ について1次（線形）だからです。

  $z' + p z = 0$ の解は $C upright(e)^(-P)$ に限られるので（変数分離で解けます）、もとの方程式の解は、どれも「1つの解 $y_p$」と「$C upright(e)^(-P)$」の和です。
]

この組み立てを使うと、解を1つ、どんな方法で見つけてもかまいません。見当で探した関数が解なら、それに $C upright(e)^(-P)$ を足すだけで一般解になります。

#readeq[
  - #strong[意味]：一般解は、右辺を0にした方程式の一般解と、もとの方程式の解の1つの和です。初期条件で決める定数は、右辺を0にした方程式の解の側にだけ入ります。
  - #strong[符号]：抵抗のある運動では $p = 1 \/ tau > 0$ なので、$C upright(e)^(-t \/ tau)$ は時間とともに消えていきます。長い時間のあとには、初期条件によらない $y_p$ だけが残ります。
  - #strong[単位]：$p y$ と $y'$ が同じ単位なので、$p$ の単位は 1/s（時刻を s で測るとき）で、$P = integral p dif t$ は単位のない数です。指数関数に入れられます。
  - #strong[確かめ]：$p$ が定数 $1 \/ tau$、$q$ が定数 $g$ なら、$y_p = g tau$（終端速度）で、一般解は $g tau + C upright(e)^(-t \/ tau)$ です。ステップ1と一致します。
]

#part[時刻とともに変わる力で押す]

#example("read-6",title: [だんだん強くなる力で押す])[
  水平に動ける物体が静止しています。時刻 $t=0$ から、力 $F=m a t$ で押し始めます。$a$ は $F \/ m$ が1秒あたりに増える量で、単位は m/s³ です（$a>0$）。動き始めると、速さに比例する抵抗力もはたらきます。

  初期条件は $v(0) = 0$、運動方程式は $v' + v \/ tau = a t$ で、積分因子は $upright(e)^(t \/ tau)$ です。$(upright(e)^(t \/ tau) v)' = a t upright(e)^(t \/ tau)$ の右辺を部分積分で積分すると
  $ integral a t upright(e)^(t \/ tau) dif t = a tau t upright(e)^(t \/ tau) - integral a tau upright(e)^(t \/ tau) dif t = a tau (t - tau) upright(e)^(t \/ tau) + C $
  なので、$v = a tau (t - tau) + C upright(e)^(-t \/ tau)$ です。$v(0) = 0$ から $C = a tau^2$ で
  $ v(t) = a tau (t - tau + tau upright(e)^(-t \/ tau)) $
  です。
]

時間がたつと $upright(e)^(-t \/ tau)$ の項は小さくなり、$v approx a tau (t - tau)$ になります。もし速度がすぐに変わって、押す力と抵抗力がいつもつり合っていたとすると（方程式の $v'$ の項を0とすると）、速度は $F \/ b = a tau t$ になるはずです。

十分に時間がたつと、実際の速度はそれをほぼ $tau$ だけ遅れて追いかけます（図4.1）。質量があると、速度を変えるのに時間がかかるからです。

#zu("4.1", fig41, [時刻に比例して強くなる力で押したときの速度 $v(t)$（青）。押す力と抵抗力がつり合う速度 $a tau t$（橙の破線）より遅れて増え、やがて $a tau (t - tau)$（灰色の点線）に近づく。])

#pagebreak(weak:true)
#example("read-7",title: [周期的に変わる力で押す])[
  速さに比例する抵抗力を受ける物体を、周期的に変わる力 $F = m a_0 cos omega t$（$a_0$、$omega$ は正の定数）で押します。方程式は次のとおりです。
  $ (dif v) / (dif t) + v / tau = a_0 cos omega t $
  1つの解を、見当で $v_p = A cos omega t + B sin omega t$ と探します。代入すると
  $ (-A omega + B \/ tau) sin omega t + (B omega + A \/ tau) cos omega t = a_0 cos omega t $
  です。すべての $t$ で成り立つには、$sin$ と $cos$ の係数がそれぞれ等しくなければなりません（$t = 0$ を入れると $cos$ の係数どうしが、$omega t = pi \/ 2$ を入れると $sin$ の係数どうしが比べられます）。

  したがって $-A omega + B \/ tau = 0$、$B omega + A \/ tau = a_0$ です。1つ目から $B = A omega tau$ で、これを2つ目に入れて解くと
  $ A = (a_0 tau) / (1 + omega^2 tau^2), quad B = (a_0 omega tau^2) / (1 + omega^2 tau^2) $
  です。一般解は、$v_p$ に $C upright(e)^(-t \/ tau)$ を足したもので、時間がたつと $v_p$ だけが残ります。$v_p$ は、第2巻第7節の解説例「同じ $omega$ の2つの振動を足す」と同じように、1つの $cos$ にまとめられます。

  $cos phi = A \/ sqrt(A^2 + B^2)$、$sin phi = B \/ sqrt(A^2 + B^2)$ となる角 $phi$ をとると、加法定理から
  $ A cos omega t + B sin omega t = sqrt(A^2 + B^2) (cos omega t cos phi + sin omega t sin phi) = sqrt(A^2 + B^2) cos (omega t - phi) $
  です。振幅 $sqrt(A^2+B^2)$ を求めましょう。$A^2+B^2$ に先ほどの $A$ と $B$ を代入し、分子で $a_0^2 tau^2$ をくくります。
  $ A^2+B^2 &= (a_0^2 tau^2 + a_0^2 omega^2 tau^4)/(1+omega^2 tau^2)^2 \
    &= (a_0^2 tau^2 (1+omega^2 tau^2))/(1+omega^2 tau^2)^2 = (a_0^2 tau^2)/(1+omega^2 tau^2) $
  分子と分母の $1+omega^2 tau^2$ を1つ約分しました。よって
  $ v_p = (a_0 tau) / sqrt(1 + omega^2 tau^2) cos (omega t - phi), quad tan phi = B / A = omega tau $
  振幅は $a_0 tau \/ sqrt(1 + omega^2 tau^2)$ です。$phi = arctan omega tau$ は、押す力から速度がどれだけ遅れるかを表す角です（$A > 0$、$B > 0$ なので、$phi$ は $0$ と $90 degree$ のあいだです）。
]

$omega tau$ が小さい（ゆっくり押す）と、振幅は $a_0 tau$ で、遅れはほとんどありません。$omega tau$ が大きい（速く押す）と、物体は力の変化についていけず、振幅は小さくなり、遅れは $90 degree$ に近づきます（図4.2）。

#zu("4.2", fig42, [周期的な力で押したときの速度の振幅（左。$a_0 tau$ を1とする）と、押す力からの遅れの角（右）。速く押すほど振幅は小さくなり、遅れは $90 degree$ に近づく。])

#misread[
  「解を見当で探すのは、ずるい方法だ」と感じるかもしれません。けれども、どの方法で見つけた解でも、それに $C upright(e)^(-P)$ を足せばすべての解が得られることを、ステップ3で確かめました。

  代入して確かめた解は、正しい解です。積分因子の公式で計算しても同じ $v_p$ が得られますが、部分積分を2回くり返す必要があり、見当で探すほうが短くすみます。
]

#summary[$y' + p y = q$ は、積分因子 $mu = upright(e)^(integral p dif t)$ をかけると $(mu y)' = mu q$ になり、積分で解けます。\ 一般解は、右辺を0にした方程式の解 $C \/ mu$ と、1つの解の和です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  次の微分方程式を $y' + p(t) y = q(t)$ の形に直して $p(t)$ と $q(t)$ を答え、与えられた初期条件のもとで解きなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$y' + 2 y = 4$、$y(0) = 0$　　(2)　$y' + y = t$、$y(0) = 0$],
    [(3)　$t y' + y = t^2$（$t > 0$）、$y(1) = 1$],
  )
]

#exercise("s4.2", [4.2])[
  $y_1 = upright(e)^t \/ 4$ と $y_2 = upright(e)^t \/ 4 + 5 upright(e)^(-3 t)$ について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　どちらも $y' + 3 y = upright(e)^t$ の解であることを確かめなさい。],
    [(2)　差 $y_2 - y_1$ が $y' + 3 y = 0$ の解であることを確かめ、$y' + 3 y = upright(e)^t$ の一般解を書きなさい。],
  )
]

#exercise("s4.3", [4.3])[
  静止した物体を時刻に比例する力で押します。物体には、速さに比例して運動を妨げる抵抗力もはたらきます。速度は $v'+v\/tau=a t$、$v(0)=0$ に従います。$tau=10$~s、$a=0.050 space "m/s"^3$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$t = 30$~s での速さを求めなさい。],
    [(2)　$t = 30$~s で、押す力と抵抗力がつり合うと仮定した速度 $a tau t$ との差を求め、この差がつり合いの速度の何秒分の増加にあたるかを答えなさい。],
  )
]

#exercise("s4.4", [4.4])[
  速度が $v'+v\/tau=a_0 cos omega t$ に従います（$a_0, tau, omega>0$）。$omega tau=1$ のとき、十分に時間がたってからの速度の振幅と、押す力に対する遅れの角を求めなさい。また、$omega tau=10$ のときの振幅は、ゆっくり押した極限の何倍ですか。
]

#deepdive[
  「一般解は、右辺を0にした方程式の一般解と1つの解の和」という組み立ては、方程式が線形であることだけから出ます。

  第9節「強制振動と共鳴」では、振動する物体を周期的な力で押すときに、2階の方程式で同じ組み立てが現れます。

  線形であることからは、右辺を0にした方程式の解をたし合わせても解になることも出ます。これは第6節「2階線形微分方程式」の重ね合わせの原理です。
]

#part[要点・関連節]

#clear-check(
  ([1階線形微分方程式を見分け、積分因子を作れる], [1~階線形微分方程式の定義、ステップ1・2、積分因子の定義、手が止まりやすいところ、確認問題4.1]),
  ([積分因子で一般解を求め、初期条件で定数を決められる], [ステップ2、#study-ref("read-6")[解説例「だんだん強くなる力で押す」]、確認問題4.1・4.3]),
  ([一般解が「右辺を0にした方程式の解」と「1つの解」の和だと説明できる], [ステップ3、式を読む、よくある誤解、確認問題4.2]),
  ([時刻とともに変わる力を受ける運動の、遅れと振幅を読める], [図4.1・4.2、#study-ref("read-7")[解説例「周期的に変わる力で押す」]、確認問題4.3・4.4]),
)

#nextsec([第5節　単振動])[
  ここまでは、速度についての1階の方程式でした。次の節からは、ばねの力のように位置で決まる力を受ける運動、つまり位置についての2階の方程式に戻ります。

  第1節で一般解を求めたばねの運動を、振幅・角振動数・位相という言葉で読み直し、振り子や、ばねにつるした物体の運動に使います。
]
