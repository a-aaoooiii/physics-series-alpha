#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：減衰振動。包絡線 ±e^(-γt/2)（破線）のあいだで振動する
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.42, 1.5)
  let g = 0.3
  let w1 = calc.sqrt(4 - g * g / 4)
  xy-axes(x0: 0, x1: 16.5, y0: -1.1, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$x$])
  for (k, l) in ((1, [$a$]), (-1, [$-a$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  fplot(tt => calc.exp(-g * tt / 2), 0, 16.5, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  fplot(tt => -calc.exp(-g * tt / 2), 0, 16.5, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  fplot(tt => calc.exp(-g * tt / 2) * calc.cos(w1 * tt), 0, 16.5, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.3pt))
  content((3.2 * sx, calc.exp(-g * 3.2 / 2) * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[$a upright(e)^(-gamma t \/ 2)$])
  line((2 * calc.pi / w1 * 4 * sx, -1.0 * sy), (2 * calc.pi / w1 * 5 * sx, -1.0 * sy), stroke: (paint: c.sub, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((2 * calc.pi / w1 * 4.5 * sx, -1.02 * sy - 0.04), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi \/ omega_1$])
})

// 図8.2：同じ位置から静かに離したときの、3つの場合。臨界減衰（橙）が、行き過ぎずにいちばん速く戻る
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 1.9)
  xy-axes(x0: 0, x1: 7.6, y0: -0.6, y1: 1.1, sx: sx, sy: sy, xt: (1, 3, 5, 7), yt: (1,), xl: [$omega_0 t$], yl: [$x \/ x_0$])
  // 減衰振動 γ = 0.5 ω0
  let g1 = 0.5
  let w1 = calc.sqrt(1 - g1 * g1 / 4)
  fplot(tt => calc.exp(-g1 * tt / 2) * (calc.cos(w1 * tt) + g1 / (2 * w1) * calc.sin(w1 * tt)), 0, 7.6, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt))
  // 臨界減衰 γ = 2 ω0
  fplot(tt => (1 + tt) * calc.exp(-tt), 0, 7.6, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.5pt))
  // 過減衰 γ = 5 ω0
  let lp = -2.5 + calc.sqrt(6.25 - 1)
  let lm = -2.5 - calc.sqrt(6.25 - 1)
  fplot(tt => (lm * calc.exp(lp * tt) - lp * calc.exp(lm * tt)) / (lm - lp), 0, 7.6, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((5.2 * sx, 0.42 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[過減衰])
  content((3.7 * sx, 0.17 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[臨界減衰])
  content((3.25 * sx, -0.5 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[減衰振動])
})

#opener(no: 8, title: [減衰振動], subtitle: [抵抗の強さで、止まり方が3つに分かれる])

#goals(time: [70〜90分],
  [抵抗力を受けるばねの運動を $x'' + gamma x' + omega_0^2 x = 0$ と書き、特性方程式から3つの場合を区別できる],
  [#strong[減衰振動]の解から、振れ幅が $upright(e)^(-gamma t \/ 2)$ に比例して減り、角振動数が $omega_0$ より小さくなる理由を説明できる。抵抗が弱いとき、1周期で平均したエネルギーがほぼ $upright(e)^(-gamma t)$ に比例して減ることも示せる],
  [#strong[臨界減衰]と#strong[過減衰]の解を求め、行き過ぎずにいちばん速く止まるのが臨界減衰であることを説明できる],
)

#prereq[第3節（抵抗力）、第5節（単振動、エネルギー）、第6節（特性方程式、重解）、第7節（複素数の解から実数の解、複素表示）、第1巻第9節（仕事と運動エネルギー）、第2巻第1節（1次の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

振り子を空気中で揺らすと、何度も往復しながら振れ幅が小さくなります。ねばりけの強い油の中で、同じ位置から静かに離したらどうでしょう。

抵抗が十分に強いと、振り子は1回も往復せず、ゆっくりつり合いの位置に戻ります。では、抵抗を強くするほど早く元の位置に戻るのでしょうか。

車が段差を越えたときには、車体が何度も揺れるのも、元の高さに戻るのに時間がかかるのも困ります。ばねにつけるダンパーは、この戻り方を調節する装置です。

第6・7節の方法でばねの運動方程式を解き、抵抗の強さによって戻り方がどう変わるか、3つの場合を比べます。

#recall(src: [第3・5・6・7節])[
  - 抵抗力（第3節）：速さに比例する抵抗力は $-b v$（$b > 0$）です。
  - 単振動（第5節）：$x'' + omega_0^2 x = 0$ の解は $a cos (omega_0 t - phi)$ で、ばねでは $omega_0 = sqrt(k \/ m)$ です。エネルギーは $(1 \/ 2) m v^2 + (1 \/ 2) k x^2$ です。
  - 特性方程式（第6節）：$x'' + p x' + q x = 0$（$p$、$q$ は定数）の解は、$lambda^2 + p lambda + q = 0$ の解 $lambda_1$、$lambda_2$ で決まります。異なる実数の解なら $C_1 upright(e)^(lambda_1 t) + C_2 upright(e)^(lambda_2 t)$、重解なら $(C_1 + C_2 t) upright(e)^(lambda_1 t)$ です。
  - 複素数の解（第7節）：特性方程式の解が $-alpha plus.minus ii beta$ なら、一般解は
    $ x = upright(e)^(-alpha t) (C_1 cos beta t + C_2 sin beta t) $
    です。また、振動を $op("Re") [A upright(e)^(-ii omega t)]$ と表すと、微分は $-ii omega$ をかけることです。
]

#part[方程式と、3つの場合]

#step(1, [特性方程式の解を調べる])[
  ばね定数 $k$ のばねにつながれた質量 $m$ の物体に、抵抗力 $-b v$ もはたらくとき、運動方程式は $m x'' = -k x - b x'$ です。

  $m$ で割り、$gamma = b \/ m$、$omega_0 = sqrt(k \/ m)$ とおくと
  $ (dif^2 x) / (dif t^2) + gamma (dif x) / (dif t) + omega_0^2 x = 0 $
  です。特性方程式 $lambda^2 + gamma lambda + omega_0^2 = 0$ の解は
  $ lambda = - gamma / 2 plus.minus sqrt(gamma^2 / 4 - omega_0^2) $
  です。根号の中の符号で、3つの場合に分かれます。$gamma < 2 omega_0$ なら複素数の解、$gamma = 2 omega_0$ なら重解、$gamma > 2 omega_0$ なら異なる2つの実数の解です。

  どの場合も、解の実部は負なので、$x$ は時間とともに0に近づきます。
]

#part[減衰振動]

#step(2, [抵抗が弱いとき])[
  $gamma < 2 omega_0$ のとき、$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$ とおくと、特性方程式の解は $lambda = -gamma \/ 2 plus.minus ii omega_1$ です。第7節から、一般解は
  $ x(t) = upright(e)^(-gamma t \/ 2) (C_1 cos omega_1 t + C_2 sin omega_1 t) = a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi) $
  です（かっこの中を、第5節と同じように1つの $cos$ にまとめました）。
]

今度は複素表示で同じ結果を確かめます。第7節では $omega$ を正の実数としました。ここでは複素数まで許し、減衰も1つの指数関数 $z = A upright(e)^(-ii omega t)$ に含めます（$A != 0$）。微分の規則 $z' = -ii omega z$ は変わりません（第2巻第7節）。
$ z'' + gamma z' + omega_0^2 z = (-omega^2 - ii gamma omega + omega_0^2) z = (omega_1^2 - (omega + (ii gamma) / 2)^2) z $
です。これが0になるのは $omega + ii gamma \/ 2 = plus.minus omega_1$、つまり $omega = plus.minus omega_1 - ii gamma \/ 2$ のときです。このとき、実部 $x = op("Re") z$ がもとの方程式の解です（第7節のステップ1）。

$upright(e)^(-ii omega t) = upright(e)^(-gamma t \/ 2) upright(e)^(minus.plus ii omega_1 t)$ なので、$omega$ の虚部 $-gamma \/ 2$ が振れ幅の減り方を、実部 $plus.minus omega_1$ が振動の角振動数を表しています。

#definition(title: [定義　減衰振動])[
  $gamma < 2 omega_0$ のときの運動 $x(t) = a upright(e)^(-gamma t \/ 2) cos (omega_1 t - phi)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）を、#strong[減衰振動]（damped oscillation）と呼びます。

  $gamma$ を減衰係数（damping coefficient）と呼びます。
]

#readeq[
  - #strong[意味]：角振動数 $omega_1$ で振動しながら、振れ幅が $a upright(e)^(-gamma t \/ 2)$ で小さくなります。時間 $2 \/ gamma$ ごとに、振れ幅は $1 \/ upright(e)$ 倍になります（図8.1）。
  - #strong[符号]：$gamma > 0$ なので振れ幅は減ります。$omega_1 < omega_0$ なので、抵抗があると振動は少し遅くなります（周期 $2 pi \/ omega_1$ が少し長くなります）。
  - #strong[単位]：$gamma = b \/ m$ の単位は (kg/s)/kg = 1/s で、$omega_0$ と同じです。$gamma t$ は単位のない数です。
  - #strong[確かめ]：$gamma -> 0$ なら $omega_1 -> omega_0$、$upright(e)^(-gamma t \/ 2) -> 1$ で、第5節の単振動に戻ります。
]

#zu("8.1", fig81, [減衰振動（青）。振れ幅は $a upright(e)^(-gamma t \/ 2)$（赤の破線）で小さくなり、そのあいだで周期 $2 pi \/ omega_1$ の振動を続ける。図は $gamma = 0.15 omega_0$ の場合。])

エネルギーの減り方も調べておきます。$E = (1 \/ 2) m v^2 + (1 \/ 2) k x^2$ を時刻で微分すると、$v = x'$ として
$ (dif E) / (dif t) = m v v' + k x v = v (m x'' + k x) = v (-b v) = -b v^2 $
です。抵抗力は、いつも1秒あたり $b v^2$ の割合でエネルギーを奪います。$gamma$ が $omega_0$ よりずっと小さいときは、エネルギーは振れ幅の2乗に比例するので、1周期ならすと $upright(e)^(-gamma t)$ で減ります。

#part[臨界減衰と過減衰]

#step(3, [ちょうど振動しなくなるとき])[
  $gamma = 2 omega_0$ のとき、特性方程式は重解 $lambda = -omega_0$ をもち、一般解は $x = (C_1 + C_2 t) upright(e)^(-omega_0 t)$ です。$x(0) = x_0$ で静かに離すと（$x'(0) = 0$）、$C_1 = x_0$、$C_2 - omega_0 C_1 = 0$ なので
  $ x(t) = x_0 (1 + omega_0 t) upright(e)^(-omega_0 t) $
  です。$1 + omega_0 t$ は $t>0$ で正なので、$x$ は0を横切りません。では、増え続ける $omega_0 t$ に $upright(e)^(-omega_0 t)$ をかけた項も、最後には0に近づくでしょうか。
  $s=omega_0 t>0$ とおきます。指数関数の級数から $upright(e)^s > s^2 \/ 2$ なので、$0<s upright(e)^(-s)<2 \/ s$ です。右端が0に近づくので、真ん中の項も0に近づきます。したがって $x$ も0に近づきます。
]

#step(4, [抵抗が強いとき])[
  $gamma > 2 omega_0$ のとき、特性方程式の2つの解
  $ lambda_(plus.minus) = - gamma / 2 plus.minus sqrt(gamma^2 / 4 - omega_0^2) $
  はどちらも負の実数で、一般解は $x = C_1 upright(e)^(lambda_+ t) + C_2 upright(e)^(lambda_- t)$ です。長い時間のあとに残るのは、0に近いほうの $lambda_+$ の項です。

  $gamma$ が $2 omega_0$ よりずっと大きいときは、$u = 4 omega_0^2 \/ gamma^2$ が1よりずっと小さく、第2巻第1節の1次の近似 $sqrt(1 - u) approx 1 - u \/ 2$ が使えます。
  $ lambda_+ = - gamma / 2 + gamma / 2 sqrt(1 - u) approx - gamma / 2 + gamma / 2 (1 - (2 omega_0^2) / gamma^2) = - omega_0^2 / gamma $
  なので、$gamma$ が大きいほど $lambda_+$ は0に近く、戻るのが遅くなります。ねばりけの強い油の中のばねが、ゆっくり戻るのはこのためです。
]

#definition(title: [定義　臨界減衰と過減衰])[
  $gamma = 2 omega_0$ のときの、振動せずに $(C_1 + C_2 t) upright(e)^(-omega_0 t)$ で0に近づく運動を#strong[臨界減衰]（critical damping）、$gamma > 2 omega_0$ のときの、振動せずに2つの指数関数の和で0に近づく運動を#strong[過減衰]（overdamping）と呼びます。
]

#zu("8.2", fig82, [同じ位置 $x_0$ から静かに離したときの3つの場合。減衰振動（青、$gamma = 0.5 omega_0$）は行き過ぎて振動し、過減衰（緑の破線、$gamma = 5 omega_0$）はゆっくり戻る。臨界減衰（橙、$gamma = 2 omega_0$）が、行き過ぎずにいちばん速く0に近づく。])

#misread[
  「抵抗が強いほど、早く止まる」は誤りです。過減衰では、抵抗が強いほど戻るのが遅くなります（ステップ4）。

  最後まで残る項の減り方を比べると、減衰振動では $upright(e)^(-gamma t \/ 2)$（$gamma \/ 2 < omega_0$）、過減衰では $upright(e)^(lambda_+ t)$（$|lambda_+| < omega_0$）で、どちらも $upright(e)^(-omega_0 t)$ より遅く減ります。

  行き過ぎずに最も速く止まるのは、臨界減衰です。実際の乗用車のダンパーは、乗り心地とのかね合いで、臨界減衰になる $b$ の 0.2〜0.4 倍ほどに選ばれることが多く、段差のあと少し揺れてから止まります。
]

#exercise("E8-7", [自動車のダンパー],kind:[例題])[
車体のつり合いの位置を原点とし、下向きの変位を正とします。上下運動は $m x''+b x'+k x=0$ に従い、$m=250$~kg、$k=2.5 times 10^4$~N/m です。臨界減衰になる $b>0$ を求めましょう。車体が 1 cm 沈んで速度が0になった瞬間から、0.5 秒後の変位はいくらですか。
]

#summary[抵抗が弱いと減衰振動、ちょうど $gamma = 2 omega_0$ で臨界減衰、強いと過減衰です。\ 減衰振動の振れ幅は $upright(e)^(-gamma t \/ 2)$ で減り、最も速く止まるのは臨界減衰です。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  次の方程式は、減衰振動・臨界減衰・過減衰のどれを表しますか。一般解も求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x'' + 2 x' + 26 x = 0$　　(2)　$x'' + 6 x' + 9 x = 0$　　(3)　$x'' + 5 x' + 4 x = 0$],
  )
]

#exercise("s8.2", [8.2])[
  質量 0.50 kg の物体が、ばね定数 50 N/m のばねと、抵抗力 $-b v$（$b = 1.0$~kg/s）を受けて振動します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$gamma$、$omega_0$、$omega_1$ を求めなさい。],
    [(2)　振れ幅が半分になるまでの時間と、そのあいだに振動する回数を求めなさい。],
    [(3)　(2) の時間のあいだに、エネルギーはおよそ何分の1になりますか。],
  )
]

#exercise("s8.3", [8.3])[
  臨界減衰 $x(t) = x_0 (1 + omega_0 t) upright(e)^(-omega_0 t)$ について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x'(t)$ を求め、$t > 0$ でいつも $x' < 0$（$x_0 > 0$ のとき）であることを示しなさい。],
    [(2)　$omega_0 = 10$~rad/s とします。$t = 0.60$、0.65、0.70 s での $x$ を比べて、$x$ が $x_0$ の 1% 以下になるのはおよそ何秒後かを答えなさい。],
    [(3)　同じ $omega_0$ で $gamma = 50$~1/s（過減衰）にすると、長い時間のあとに残る項 $upright(e)^(lambda_+ t)$ が 0.01 になるのは、およそ何秒後ですか。(2) と比べなさい。],
  )
]

#exercise("s8.4", [8.4])[
  $gamma = 0.10$~1/s、$omega_0 = 2 pi$~rad/s の減衰振動について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega_1$ は $omega_0$ より#box[#set text(cjk-latin-spacing: none);何%]小さいですか。$sqrt(1 - u) approx 1 - u \/ 2$ を使って見積もりなさい。],
    [(2)　1周期のあいだに失われるエネルギーは、はじめのエネルギーのおよそ#box[#set text(cjk-latin-spacing: none);何%]ですか。],
  )
]

#deepdive[
  減衰振動の遅さを、1周期あたりに失われるエネルギーの割合から表す数（Q値。割合が小さいほど大きい）は、第10節「共鳴の鋭さ」で、共鳴の鋭さとしても現れます。

  コイル・コンデンサー・抵抗をつないだ電気回路を流れる電流も、同じ形の方程式にしたがって減衰振動をします。

  そのことは、第20巻第7節「回路の振動」で扱います。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([運動方程式を $x'' + gamma x' + omega_0^2 x = 0$ と書き、3つの場合を区別できる], [ステップ1、確認問題8.1]),
  ([減衰振動の解を求め、振れ幅の減り方と角振動数 $omega_1$ を説明できる], [ステップ2、減衰振動の定義、式を読む、図8.1、確認問題8.2・8.4(1)]),
  ([エネルギーが失われる割合を求められる], [エネルギーの段落、確認問題8.2(3)・8.4(2)]),
  ([臨界減衰と過減衰の解を求め、臨界減衰が最も速く止まることを説明できる], [ステップ3・4、定義、図8.2、よくある誤解、#study-ref("qE8-7")[例題「自動車のダンパー」]、確認問題8.3]),
)

#nextsec([第9節　強制振動と共鳴])[
  ここまでの振動は、はじめに与えたエネルギーが、抵抗によって失われていくだけでした。次の節では、振動する物体を、周期的に変わる力で押し続けます。

  方程式の右辺に時刻の関数が入り、第4節で見た、一般解を「右辺を0にした方程式の解」と「1つの解」の和として組み立てる方法が、2階の方程式でも使えることを確かめます。

  押す力の振動数がばねの振動数に近いとき、振れ幅が大きくなる共鳴が起こります。
]
