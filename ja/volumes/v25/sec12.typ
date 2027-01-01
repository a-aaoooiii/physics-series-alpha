#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let xm(p, col) = {
  import cetz.draw: *
  let d = 0.09
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
}

#let fig121 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 2.3, pad: 0.15, xl: [$op("Re") omega$], yl: [$op("Im") omega$])
  let R = 1.9
  line((-R, 0), (R, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  arc((R, 0), start: 0deg, stop: 180deg, radius: R, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  arc((R, 0), start: 0deg, stop: -180deg, radius: R, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  arr((0.35, R), (-0.05, R), color: c.orange, w: 1.1pt, s: 0.55)
  arr((0.35, -R), (-0.05, -R), color: c.blue, w: 1.1pt, s: 0.55)
  // 実軸の上は、いつも左から右へ（−∞ から ∞ へ）積分する
  arr((-0.9, 0), (-0.5, 0), color: c.ink, w: 1.6pt, s: 0.6)
  arr((0.5, 0), (0.9, 0), color: c.ink, w: 1.6pt, s: 0.6)
  xm((1.1, -0.45), c.red)
  xm((-1.1, -0.45), c.red)
  content((1.37, -0.64), anchor: "north-east", lab(size: 8pt, fill: c.red)[$omega_1 - upright(i) gamma \/ 2$])
  content((-1.37, -0.64), anchor: "north-west", lab(size: 8pt, fill: c.red)[$-omega_1 - upright(i) gamma \/ 2$])
  content((-1.45, 1.45), anchor: "south-east", lab(fill: c.orange)[$t < 0$：上で閉じる])
  content((-1.45, -1.45), anchor: "north-east", lab(fill: c.blue)[$t > 0$：下で閉じる])
})

#let fig122 = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 1.6
  line((-1.6, 0), (6.4, 0), mark: (end: "stealth", fill: c.ink, scale: 0.5), stroke: (paint: c.ink, thickness: 0.6pt))
  line((0, -1.5), (0, 1.9), mark: (end: "stealth", fill: c.ink, scale: 0.5), stroke: (paint: c.ink, thickness: 0.6pt))
  line((-1.5, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, sy * calc.exp(-0.22 * t) * calc.sin(1.4 * t * 1rad)), 0, 11.0, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, sy * calc.exp(-0.22 * t)), 0, 11.0, n: 60, stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  curve(t => (t * sx, -sy * calc.exp(-0.22 * t)), 0, 11.0, n: 60, stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  content((6.5, 0), anchor: "west", lab(size: 8pt)[$t$])
  content((0.1, 1.9), anchor: "west", lab(size: 8pt)[$G(t)$])
  content((-0.8, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$G = 0$])
  content((3.2, 1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$plus.minus upright(e)^(-gamma t \/ 2) \/ (m omega_1)$])
})

#opener(no: 12, title: [振動とフーリエ積分], subtitle: [極の位置が因果律を決める])

#goals(time: [80〜100分],
  [減衰振動子の応答関数の極を求め、それが複素平面の下半分にあることを説明できる],
  [応答関数のフーリエ積分を留数定理で計算して、遅延グリーン関数（因果的なインパルス応答）を求め、運動方程式と初期条件で確かめられる],
  [「$t < 0$ では応答が0」という因果律が、応答関数の極の位置から出てくる理由を説明できる],
)

#prereq[第10巻第11節「応答関数」、第10巻第10節「時間のフーリエ変換」、第10巻第8節「階段関数」、第23巻第6節「ローレンツ模型」、第10節「留数定理」、第11節「ジョルダンの補題」（6つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第10巻で、線形な系の応答を、角振動数ごとに見る方法を学びました。力 $F(t)$ を角振動数 $omega$ の成分に分けると、それぞれの成分は応答関数 $chi(omega)$ 倍されて、変位の成分になります。角振動数の世界では、応答はかけ算です。

では、時間の世界に戻ると、どうなるでしょうか。$t = 0$ に一瞬だけ力をかけた（インパルス）とき、変位 $x(t)$ は時間とともにどう変わるでしょうか。

答えはフーリエ積分 $integral chi(omega) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$ で、これは第11節の道具で計算できます。

力を加える前の $t<0$ では変位が0になります。このように原因より前に応答が現れないことを#strong[因果律]（causality）と呼びます。時間因子を $upright(e)^(-upright(i) omega t)$ としたとき、減衰振動子の応答関数の極が下半平面にあることから、この性質を導きます。

それが、運動方程式とフーリエ積分の計算から、ひとりでに出てくるのです。どこから出てくるのかを、この節で見ます。

答えは、応答関数の極が、複素平面の#strong[下半分]にあることです。

#recall(src: [第10巻第8節・第10巻第10節・第10巻第11節・第23巻第6節・第10節・第11節])[
  - 時間のフーリエ変換：$x(t) = integral_(-infinity)^infinity tilde(x)(omega) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$、$tilde(x)(omega) = integral_(-infinity)^infinity x(t) upright(e)^(upright(i) omega t) dif t$。デルタ関数 $delta(t)$ の変換は1です。
  - 応答関数：$tilde(x)(omega) = chi(omega) tilde(F)(omega)$。インパルス $F(t) = delta(t)$ への応答（インパルス応答）を $G(t)$ とすると、一般の力への応答は畳み込み $x(t) = integral G(t - t') F(t') dif t'$ です。
  - 階段関数：$theta(t) = 1$（$t > 0$）、$0$（$t < 0$）。
  - ローレンツ模型：物質の中の電子を、減衰のある振動子 $dot.double(x) + gamma dot(x) + omega_0^2 x = F(t) \/ m$ と見て、電場への応答から複素誘電率を求めました。
  - 留数定理：閉じた曲線 $C$ を反時計回りにたどると、内側の極 $z_j$ について
    $ integral.cont_C f dif z = 2 pi upright(i) sum_j op("Res")(f, z_j) $
    です。時計回りなら、右辺の符号が変わります。1位の極 $a$ での留数は、$(z - a) f(z)$ の $z -> a$ での極限です。
  - 大きさの見積もり：長さ $L$ の曲線の上で $|f| <= M$ なら、$|integral_C f dif z| <= M L$ です。実軸の積分は、大きな半円を足して閉じ、半円に沿う積分が0に近づくことを確かめてから、留数定理を使いました。
  - ジョルダンの補題：$k > 0$ とし、上半分の半円 $C_R$ の上で $|g| <= M_R$、$R -> infinity$ で $M_R -> 0$ なら、$integral_(C_R) upright(e)^(upright(i) k z) g dif z -> 0$ です。$k < 0$ なら、下半分の半円で同じことが言えます。だから、$k > 0$ なら上、$k < 0$ なら下で閉じます。
]

#part[減衰振動子の応答関数と、その極]

減衰振動子 $dot.double(x) + gamma dot(x) + omega_0^2 x = F(t) \/ m$（$gamma > 0$）を考えます。$x(t) = integral tilde(x) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$ を $t$ で微分すると、積分の中の $upright(e)^(-upright(i) omega t)$ だけが微分されて $-upright(i) omega$ がかかります（第1節の時間微分と、第10巻第6節）。

つまり、両辺をフーリエ変換すると、$dif \/ upright(d) t$ は $-upright(i) omega$ をかけることになるので
$ (-omega^2 - upright(i) gamma omega + omega_0^2) tilde(x) = tilde(F)/m, quad chi(omega) = 1/(m (omega_0^2 - omega^2 - upright(i) gamma omega)) $
です。これは第23巻のローレンツ模型の応答関数と同じ形です。

#step(1, [極を求める])[
  $chi$ の分母のかっこの中が0になる $omega$ を求めます。$omega_0^2 - omega^2 - upright(i) gamma omega = 0$ の両辺に $-1$ をかけた $omega^2 + upright(i) gamma omega - omega_0^2 = 0$ に解の公式を使うと（係数が複素数でも、平方完成はそのまま使えます）、$(upright(i) gamma)^2 = -gamma^2$ なので $omega = (-upright(i) gamma plus.minus sqrt(4 omega_0^2 - gamma^2)) \/ 2$、つまり
  $ omega_(plus.minus) = plus.minus omega_1 - upright(i) gamma/2, quad omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4) $
  です（ここでは減衰が弱く、$omega_0 > gamma \/ 2$ とします）。かっこの中は $-(omega - omega_+)(omega - omega_-)$ と因数分解できるので、$chi = -1 \/ (m (omega - omega_+)(omega - omega_-))$ です。
]

2つの極は、どちらも虚部が $-gamma \/ 2 < 0$ で、#strong[複素平面の下半分]にあります（図12.1）。減衰 $gamma$ が、極を実軸から下へずらしているのです。

#readeq[
  - #strong[意味]：極の実部 $plus.minus omega_1$ は揺れる角振動数、虚部の大きさ $gamma \/ 2$ は振動が弱まる速さです（$upright(e)^(-upright(i) omega_(plus.minus) t) = upright(e)^(minus.plus upright(i) omega_1 t) upright(e)^(-gamma t \/ 2)$）。
  - #strong[符号]：虚部が負（下半分）なら時間とともに弱まり、正（上半分）なら強まります。
  - #strong[単位]：$omega_1$ も $gamma$ も 1/s で、$omega$ と同じです。
  - #strong[確かめ]：$gamma -> 0$ なら、極は実軸の上の $plus.minus omega_0$ に来て、減衰のない振動子の角振動数に戻ります（あとの「手が止まりやすいところ」で扱います）。
]

#zu("12.1", fig121, [2つの極は下半平面にあります。実軸を左から右へ進み、半円の弧で戻ります。$t<0$ なら上を通って反時計回り、$t>0$ なら下を通って時計回りです。])

#part[インパルス応答を計算する]

インパルス $F(t) = delta(t)$ では $tilde(F) = 1$ なので、応答は
$ G(t) = integral_(-infinity)^infinity chi(omega) upright(e)^(-upright(i) omega t) (dif omega)/(2 pi) $
です。$omega = omega_r + upright(i) omega_i$ とすると $|upright(e)^(-upright(i) omega t)| = upright(e)^(omega_i t)$ なので、どちらに閉じるかは $t$ の符号で決まります。

#step(2, [$t < 0$：上で閉じる])[
  $t < 0$ なら、$omega_i > 0$（上半分）で $upright(e)^(omega_i t) <= 1$ なので、上半分の半円で閉じます（第11節の選び方で、$k = -t > 0$ にあたります）。

  半円 $|omega| = R$ の上では、三角形の不等式を逆向きに使って
  $ |omega_0^2 - omega^2 - upright(i) gamma omega| >= R^2 - gamma R - omega_0^2, quad |chi| <= 1/(m (R^2 - gamma R - omega_0^2)) $
  です。上半分では $|upright(e)^(-upright(i) omega t)| <= 1$ で、半円の長さは $pi R$ なので、大きさの見積もりから、半円の積分は $pi R \/ (m (R^2 - gamma R - omega_0^2))$ 以下になり、$R -> infinity$ で0に近づきます。

  $chi$ が $1 \/ omega^2$ のように速く小さくなるので、ジョルダンの補題を使わなくても足ります。上半分には極がないので、留数の和は0で
  $ G(t) = 0 quad (t < 0) $
  です。
]

#block(breakable:false)[
#step(3, [$t > 0$：下で閉じて、留数を計算する])[
  $t > 0$ なら下半分の半円で閉じます。下の半円でも、$omega_i < 0$、$t > 0$ なので $|upright(e)^(-upright(i) omega t)| <= 1$ で、同じ見積もりから半円に沿う積分は0に近づきます。

  曲線は時計回りになるので、$-2 pi upright(i)$ に留数の和をかけます。積分する関数は $f = chi(omega) upright(e)^(-upright(i) omega t) = -upright(e)^(-upright(i) omega t) \/ (m (omega - omega_+)(omega - omega_-))$ で、$omega_+$ と $omega_-$ に1位の極があります。

  $omega_+$ での留数は、$(omega - omega_+)$ をかけてから $omega -> omega_+$ とした値です（第10節のステップ2）。
  $ op("Res")(f, omega_+) = -(upright(e)^(-upright(i) omega_+ t))/(m (omega_+ - omega_-)) = -(upright(e)^(-upright(i) omega_+ t))/(2 m omega_1), quad op("Res")(f, omega_-) = (upright(e)^(-upright(i) omega_- t))/(2 m omega_1) $
  です。$upright(e)^(-upright(i) omega_(plus.minus) t) = upright(e)^(-gamma t \/ 2) upright(e)^(minus.plus upright(i) omega_1 t)$ を使って和をまとめると
  $ op("Res")(f, omega_+) + op("Res")(f, omega_-) = upright(e)^(-gamma t \/ 2) (upright(e)^(upright(i) omega_1 t) - upright(e)^(-upright(i) omega_1 t))/(2 m omega_1) = upright(i) upright(e)^(-gamma t \/ 2) (sin omega_1 t)/(m omega_1) $
  です。時計回りの $-2 pi upright(i)$ と、$G$ の式の $dif omega \/ 2 pi$ の $1 \/ 2 pi$ を合わせて、$-2 pi upright(i) \/ (2 pi) = -upright(i)$ をかけると
  $ G(t) = upright(e)^(-gamma t \/ 2) (sin omega_1 t)/(m omega_1) quad (t > 0) $
  です。
]
]

#definition(title: [定義　遅延グリーン関数])[
  $t < 0$ で0になる、因果的なインパルス応答を、#strong[遅延グリーン関数]（retarded Green's function）と呼びます。減衰振動子では、階段関数を使って
  $ G(t) = theta(t) thin upright(e)^(-gamma t \/ 2) (sin omega_1 t)/(m omega_1) $
  です。
]

#zu("12.2", fig122, [遅延グリーン関数は時刻0に力積を受けるまで0です。その後は点線 $plus.minus upright(e)^(-gamma t \/ 2) \/ (m omega_1)$ の間で減衰振動します。])

#readeq[
  - #strong[意味]：$t = 0$ にたたかれた振動子は、その瞬間から角振動数 $omega_1$ で揺れ始め、$upright(e)^(-gamma t \/ 2)$ で弱まっていきます。たたかれる前には動きません。
  - #strong[符号]：$t$ が0を少し過ぎたところで $G > 0$ です。正の向きの力で正の向きへ動き出すので、正しい向きです。
  - #strong[単位]：$G$ は「力積 1 N·s あたりの変位」なので、単位は m/(N·s) です。右辺の $1 \/ (m omega_1)$（$m$ は質量）の単位は $1 \/ (#text[kg] dot #text[s]^(-1)) = #text[s] \/ #text[kg]$ です。N = kg·m/s² を使うと m/(N·s) = s/kg なので、両辺はそろっています。
  - #strong[確かめ]：$t$ が正の側から0に近づくと $G -> 0$、$dot(G) -> 1 \/ m$ です。$t < 0$ では $dot(G) = 0$ なので、$t = 0$ で速さが0から $1 \/ m$ へ跳びます。力積1を受けた質量 $m$ の物体が、位置はそのままで、速さ $1 \/ m$ をもらうことと合っています（確認問題12.2）。
]

#part[因果律と極の位置]

ステップ2で $G(t) = 0$（$t < 0$）が出た理由は2つでした。上半分に極がないことと、$chi$ が遠くで小さくなるので、上の半円に沿う積分が0に近づくことです。そこから、次のことがわかります。

#theorem(title: [定理　因果律と極の位置])[
  応答関数 $chi(omega)$ が、複素平面の上半分（実軸を含む）で正則で、上半分の大きな半円 $|omega| = R$ の上での $|chi|$ の最大値が、$R -> infinity$ で0に近づくなら、インパルス応答 $G(t) = integral chi(omega) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$ は $t < 0$ で0です。
]

上半平面で正則であることと、大きな半円上での減り方の両方を使いました。今度は、無限遠で0に近づき、実軸上に極がない有理関数を考えます。

上半平面に単純な極が1つだけあると、$t<0$ で実軸に上半円を足して閉じたとき、その極の留数が残ります。指数関数は0にならないので、力を加える前にも応答が現れます。

したがって、このような極の配置では因果律を満たせません。時間因子の符号を変えると、積分路を閉じる側も変わります。確認問題12.3で確かめます。

減衰振動子では、エネルギーが失われること（$gamma > 0$）が、極を下へずらしていました。

一般の力 $F(t)$ への応答は、畳み込みで
$ x(t) = integral_(-infinity)^infinity G(t - t') F(t') dif t' = integral_(-infinity)^t G(t - t') F(t') dif t' $
です。$G(t - t')$ は $t' > t$ で0なので、時刻 $t$ の変位を決めるのは、$t$ より前の力だけです。

#misread[
  「因果律は、物理の約束として、あとから $G(t) = 0$（$t < 0$）と付け加えるもの」ではありません。この節では、運動方程式から応答関数を作り、それを積分しただけで、$t < 0$ の0が自然に出てきました。

  この振動子では $gamma>0$ なら、因果律は計算の結果として現れます。減衰のない振動子も、減衰を小さくしていった極限として扱えば、同じ答えになります（次の「手が止まりやすいところ」）。
]

#stuck[
  #qa(
    [減衰がない（$gamma = 0$）と、極は実軸の上に来ます。そのときはどうなるのですか。],
    [積分路の上に極があるので、そのままでは積分が決まりません（第10節の手が止まりやすいところ）。けれども、現実の振動子には、どんなに小さくても減衰があります。そこで、$gamma = 0$ を「$gamma$ を小さな正の数 $epsilon$ にして、0に近づけた極限」と考えます。極は実軸から $epsilon \/ 2$ だけ下にあるので、ステップ2・3がそのまま使えます。その答えで $epsilon -> 0$ とすると、$omega_1 -> omega_0$、$upright(e)^(-epsilon t \/ 2) -> 1$ なので、因果的な答え $G(t) = theta(t) sin(omega_0 t) \/ (m omega_0)$ になります。もし極を上へずらすと、$t > 0$ で0、$t < 0$ で揺れている答えになり、力をかける前に動き出してしまいます。極を下へずらすのは、わずかな減衰という物理を計算に入れることなのです。],
  )
]

#summary[減衰振動子の応答関数の極は、複素平面の下半分にあります。\ だから応答は $t < 0$ で0になり、因果律が計算から現れます。]

#exercise("E12-0", [応答が最大になる時刻],kind:[例題])[
正の定数 $a$ の単位を1/s、時刻 $t$ の単位をsとします。応答関数 $chi(omega)=1 \/ (a-upright(i) omega)^2$ に対し、次の積分を $t != 0$ で求めてください。応答が最も大きくなる時刻はいつですか。
$ G(t)=1/(2 pi) integral_(-infinity)^infinity chi(omega) upright(e)^(-upright(i) omega t) dif omega $
]

#part[確認問題]

#exercise("s12.1", [12.1])[
  時間因子を $upright(e)^(-upright(i) omega t)$ とし、実軸を左から右へ積分します。1階の系 $dot(x) + gamma x = F(t)$（$gamma > 0$）を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　応答関数が $chi(omega) = 1 \/ (gamma - upright(i) omega)$ であることを示し、極の位置を答えてください。],
    [(2)　$G(t) = integral chi(omega) upright(e)^(-upright(i) omega t) dif omega \/ 2 pi$ を留数定理で計算し、$G(t) = theta(t) upright(e)^(-gamma t)$ を示してください（$t != 0$）。$chi$ は $1 \/ abs(omega)$ でしか小さくならないので、半円に沿う積分にはジョルダンの補題を使います。],
  )
]

#exercise("s12.2", [12.2])[
  $m>0$、$0<gamma<2 omega_0$、$omega_1=sqrt(omega_0^2-gamma^2 \/ 4)$ とします。運動方程式は $m(dot.double(G)+gamma dot(G)+omega_0^2 G)=delta(t)$ で、$t<0$ では $G=0$ です。遅延グリーン関数 $G(t) = upright(e)^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$（$t > 0$）について答えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$t > 0$ で $dot.double(G) + gamma dot(G) + omega_0^2 G = 0$ を満たすことを確かめてください。],
    [(2)　$G(0) = 0$、$dot(G)(0^+) = 1 \/ m$ を確かめ、$dot(G)(0^+) = 1 \/ m$ になる理由を、運動方程式を $t = 0$ をはさむ短い時間で積分して説明してください。],
  )
]

#exercise("s12.3", [12.3])[
  $m(dot.double(x)+gamma dot(x)+omega_0^2 x)=F(t)$ で $m>0$、$0<gamma<2 omega_0$ とします。時間変化の複素表示の約束（$upright(e)^(-upright(i) omega t)$）を逆にして、$x(t) = integral tilde(x)(omega) upright(e)^(+upright(i) omega t) dif omega \/ 2 pi$ と書いたとします（時間の向きを逆にするのではありません）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　このときの減衰振動子の応答関数と、その極の位置を求めてください。時間因子が $upright(e)^(-upright(i) omega t)$ の場合と比べて何が変わり、何が変わらないかを答え、どちらの約束でも、極を実軸から離しているのが減衰 $gamma$ であることを説明してください。],
    [(2)　この約束でのインパルス応答 $G(t) = integral chi(omega) upright(e)^(+upright(i) omega t) dif omega \/ 2 pi$ も $t < 0$ で0になることを、閉じる側の選び方から説明してください。],
  )
]

#deepdive[
  応答関数が上半分で正則であることから、$chi(omega)$ の実部と虚部は、実軸の上の積分で互いに結びつきます。

  これをクラマース-クローニッヒの関係（Kramers-Kronig relations）と呼びます。

  物質の屈折率（分散）と吸収が独立に決められないのは、このためです。このシリーズでは、この関係を導くところまでは扱いません。

  また、時間のかわりに空間の点に源を置いて、その応答を重ね合わせる考えは、第27巻第5節「グリーン関数の考え方」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([減衰振動子の応答関数の極を求め、下半分にあることを示せる], [ステップ1、図12.1、確認問題12.3(1)]),
  ([フーリエ積分を、$t$ の符号で閉じる側を選んで留数で計算できる], [ステップ2・3、確認問題12.1]),
  ([遅延グリーン関数を書き、初期条件と運動方程式で確かめられる], [定義、式を読む、確認問題12.2]),
  ([因果律が極の位置から出てくる理由を説明できる], [因果律と極の位置、確認問題12.3]),
)

#nextsec([第13節　等角写像])[
  この節では、正則関数の積分の力を、振動の応答に使いました。最後の節では、第2節・第4節の「写像」と「複素ポテンシャル」に戻ります。

  正則な写像が角度を保つことを使って、角のある壁のまわりの流れや、板の縁の電場のように、形が複雑な平面の場の問題を、簡単な問題に写して解きます。
]
]
