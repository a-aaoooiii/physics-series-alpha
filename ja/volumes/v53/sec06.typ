#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：1~次元の帯 E = ε0 − (W/2) cos ka（上、青）と、その速さ v = (Wa/(2ℏ)) sin ka（下、橙）。横は ka/π（−1〜1）。
// 速さは k = 0 とゾーンの境目で0、k = ±π/(2a) で最大 Wa/(2ℏ)。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.5
  let x0 = -1.2 * sx
  // 上の段：E
  let yE = 2.2
  line((x0, yE - 1.25 * sy), (x0, yE + 1.45 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((x0, yE + 1.45 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$E$])
  for (v, s) in ((-1, [$epsilon_0 - W slash 2$]), (1, [$epsilon_0 + W slash 2$])) {
    line((x0 - 0.05, yE + v * sy), (x0 + 0.05, yE + v * sy), stroke: 0.5pt + c.sub)
    content((x0 - 0.09, yE + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  curve(t => (t * sx, yE - calc.cos(calc.pi * t) * sy), -1, 1, n: 120, stroke: 1.1pt + c.blue)
  // 下の段：v
  let yv = 0.0
  line((x0, yv), (1.25 * sx, yv), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((1.25 * sx + 0.06, yv), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k$])
  line((x0, yv - 1.25 * sy), (x0, yv + 1.45 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((x0, yv + 1.45 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$v$])
  for (v, s) in ((-1, [$-W a slash (2 ℏ)$]), (1, [$W a slash (2 ℏ)$])) {
    line((x0 - 0.05, yv + v * sy), (x0 + 0.05, yv + v * sy), stroke: 0.5pt + c.sub)
    content((x0 - 0.09, yv + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  curve(t => (t * sx, yv + calc.sin(calc.pi * t) * sy), -1, 1, n: 120, stroke: 1.1pt + c.orange)
  for (t, s) in ((-1, [$-pi slash a$]), (0, [$0$]), (1, [$pi slash a$])) {
    line((t * sx, yv - 1.25 * sy), (t * sx, yE + 1.2 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((t * sx, yv - 1.3 * sy), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
})

// 図6.2：一定の力 F（> 0）の中の、1~次元の帯の電子（散乱なし）。上：ゾーンの中の波数 k(t)（ka/π、−1〜1 で折り返す）、
// 下：位置 x(t) = (W/(2F))(1 − cos(Fat/ℏ))（0〜W/F）。横は t/T_B（0〜2）、T_B = 2πℏ/(Fa)。はじめ k = 0。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.55
  let yk = 2.25
  line((0, yk), (2.15 * sx, yk), stroke: 0.4pt + c.sub)
  line((0, yk - 1.15 * sy), (0, yk + 1.35 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((0, yk + 1.35 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$k$])
  for (v, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$])) {
    line((-0.05, yk + v * sy), (0.05, yk + v * sy), stroke: 0.5pt + c.sub)
    content((-0.09, yk + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  // のこぎりの歯：t/T = 0〜0.5 で 0→1、0.5 で −1 にとび、1.5 まで −1→1、…
  line((0, yk), (0.5 * sx, yk + sy), stroke: 1.1pt + c.blue)
  line((0.5 * sx, yk - sy), (1.5 * sx, yk + sy), stroke: 1.1pt + c.blue)
  line((1.5 * sx, yk - sy), (2.0 * sx, yk), stroke: 1.1pt + c.blue)
  for x in (0.5, 1.5) { line((x * sx, yk + sy), (x * sx, yk - sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted")) }
  // x(t)
  let yx = 0.0
  line((0, yx), (2.15 * sx, yx), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.15 * sx + 0.06, yx), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$t$])
  line((0, yx), (0, yx + 1.35 * sy * 1.6), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((0, yx + 1.35 * sy * 1.6 + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$x$])
  let hx = 1.6 * sy
  line((-0.05, hx), (0.05, hx), stroke: 0.5pt + c.sub)
  content((-0.09, hx), anchor: "east", lab(size: 8pt, fill: c.sub)[$W slash F$])
  curve(t => (t * sx, yx + hx * (1 - calc.cos(2 * calc.pi * t)) / 2), 0, 2, n: 160, stroke: 1.1pt + c.orange)
  for (t, s) in ((1, [$T_"B"$]), (2, [$2 T_"B"$])) {
    line((t * sx, yx - 0.05), (t * sx, yx + 0.05), stroke: 0.5pt + c.sub)
    content((t * sx, yx - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
})

#opener(no: 6, title: [結晶中の電子の運動], subtitle: [速さは帯の傾きで決まり、波数は外からの力で変わる])

#goals(time: [80〜100分],
  [ブロッホ関数の電子の平均の速度が$bold(v) = (1 slash ℏ) nabla_(bold(k)) E(bold(k))$であることを、1#sym.wj;次の摂動から導き、群速度と結びつけられる],
  [一様な電場の中で$ℏ upright(d) bold(k) slash upright(d) t = -e bold(E)$を導き、$ℏ bold(k)$が#strong[結晶運動量]として運動量のようにふるまうことと、ふつうの運動量とのちがいを説明できる],
  [1~次元の帯で、電場の中の電子の波数・速度・位置の時間変化を求め、散乱がなければ電子が行き来すること（ブロッホ振動）を説明できる],
)

#prereq[#box[第11巻]#sym.wj;#box[第9節]（群速度）、#box[第21巻]#sym.wj;#box[第6節]（時間変化する場のポテンシャル）、#box[第41巻]#sym.wj;#box[第9節]（最小結合）、#box[第43巻]#sym.wj;#box[第1節]（1#sym.wj;次の摂動）、#box[第43巻]#sym.wj;#box[第11節]（断熱定理）、#box[第52巻]#sym.wj;#box[第6節]（フォノン）、#box[第53巻]#sym.wj;#box[第2節]（ブロッホの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第5節]で、とちゅうまで埋まった帯の電子は電場で入り方が変わり、電流が流れることを見ました。けれども、結晶の中の電子がどのくらいの速さで動き、電場の中で波数がどう変わるのかは、まだ求めていません。

#box[第2節]で注意したように、$ℏ bold(k)$は電子の運動量ではありません。この節では、ブロッホ関数の電子の速度が帯の傾きで決まり、波数が外からの力でニュートンの法則と同じ形で変わることを導きます。

この2~つの式が、#box[第7節]の有効質量と正孔、#box[第8〜10節]の半導体とホール効果の出発点です。

#recall(src: [#box[第11巻]#sym.wj;#box[第9節]、#box[第21巻]#sym.wj;#box[第6節]、#box[第41巻]#sym.wj;#box[第9節]、#box[第43巻]#sym.wj;#box[第1節]、#box[第43巻]#sym.wj;#box[第11節]、#box[第53巻]#sym.wj;#box[第2節]])[
  - 群速度（#box[第11巻]#sym.wj;#box[第9節]）：分散関係$omega(k)$の波を重ねたかたまりは、$v_"g" = upright(d) omega slash upright(d) k$で進みます。物質波では$omega = E slash ℏ$です。
  - 電磁場と最小結合（#box[第21巻]#sym.wj;#box[第6節]、#box[第41巻]#sym.wj;#box[第9節]）：$bold(E) = -nabla phi - partial bold(A) slash partial t$です。電荷$q$の粒子のハミルトニアンは$(hat(bold(p)) - q bold(A))^2 slash (2 m) + q phi$で、電子では$q = -e$です。
  - 1#sym.wj;次の摂動（#box[第43巻]#sym.wj;#box[第1節]）：$hat(H)_0$に小さな$hat(H)'$を加えると、縮退していない準位のエネルギーは$chevron.l n|hat(H)'|n chevron.r$だけずれます。
  - 断熱定理（#box[第43巻]#sym.wj;#box[第11節]）：準位が縮退せず、ハミルトニアンが十分ゆっくり変わるなら、はじめ$n$番めの固有状態にあった系は、$n$番めの瞬間ごとの固有状態にとどまります。
  - $u_(bold(k))$の方程式（#box[第2節]ステップ4）：$psi_(bold(k)) = ee^(ii bold(k) dot bold(r)) u_(bold(k))$の周期関数$u_(bold(k))$は、
    $ hat(H)_(bold(k)) = -ℏ^2 / (2 m) (nabla + ii bold(k))^2 + V $
    の固有関数で、固有値が$E_n (bold(k))$です。
]

#part[帯の傾きと速度]

#step(1, [波数を少し変える])[
  $hat(H)_(bold(k))$で$bold(k)$を$bold(k) + delta bold(k)$にかえると、$(nabla + ii bold(k) + ii delta bold(k))^2 = (nabla + ii bold(k))^2 + 2 ii delta bold(k) dot (nabla + ii bold(k)) + dots$なので
  $ hat(H)_(bold(k) + delta bold(k)) = hat(H)_(bold(k)) + ℏ^2 / m delta bold(k) dot (-ii nabla + bold(k)) + dots $
  です。増えた部分を摂動とみなすと、#box[第43巻]#sym.wj;#box[第1節]から、エネルギーのずれは
  $ delta E = ℏ^2 / m delta bold(k) dot chevron.l u_(bold(k))|(-ii nabla + bold(k))|u_(bold(k)) chevron.r $
  です。$(-ii nabla + bold(k)) u_(bold(k)) = ee^(-ii bold(k) dot bold(r)) (-ii nabla) psi_(bold(k))$なので、右の平均は$chevron.l psi_(bold(k))|hat(bold(p))|psi_(bold(k)) chevron.r slash ℏ$と同じです。
]

#step(2, [速度は帯の傾き])[
  したがって$delta E = ℏ delta bold(k) dot chevron.l hat(bold(p)) slash m chevron.r$で、平均の速度$bold(v) = chevron.l hat(bold(p)) chevron.r slash m$は
  $ bold(v) = 1 / ℏ nabla_(bold(k)) E(bold(k)) $
  です。自由な電子なら$E = ℏ^2 k^2 slash (2 m)$で$bold(v) = ℏ bold(k) slash m$に戻ります。$omega = E slash ℏ$とすれば、これは#box[第11巻]#sym.wj;#box[第9節]の群速度$upright(d) omega slash upright(d) k$そのもので、ブロッホ関数を重ねた波のかたまりは、この速度で進みます。
]

#example("read-7",split:false,title: [1~次元の帯の電子の速度])[
  #box[第4節]の1~次元の帯を、幅$W = 4 t$を使って$E(k) = epsilon_0 - (W slash 2) cos k a$と書きます。波数で微分すると速度は
  $ v(k) = 1 / ℏ (upright(d) E) / (upright(d) k) = (W a) / (2 ℏ) sin k a $
  で、$k = 0$と境目$k = plus.minus pi slash a$で0、$k = plus.minus pi slash (2 a)$で最大です（図6.1）。$W = 2.0$~eV、$a = 0.30$~nmなら、最大の速さは
  $ (W a) / (2 ℏ) = (2.0 times 1.602 times 10^(-19) times 0.30 times 10^(-9)) / (2 times 1.055 times 10^(-34)) "m/s" med approx 4.6 times 10^5 "m/s" $
  です。境目で速さが0になるのは、そこでの状態が、#box[第3節]で見たどちらにも進まない定在波だからです。
]

#zu("6.1", fig61, [1~次元の帯$E(k) = epsilon_0 - (W slash 2) cos k a$（上）と、電子の速度$v = (1 slash ℏ) upright(d) E slash upright(d) k$（下）。速度は帯の傾きで、帯の底と上の端で0になる。])

#part[電場の中で波数が変わる]

#step(3, [電場をベクトルポテンシャルで入れる])[
  一様な電場$bold(E)$を、$phi = 0$、場所によらない$bold(A)(t)$（$upright(d) bold(A) slash upright(d) t = -bold(E)$）で表します。最小結合で、電子のハミルトニアンは
  $ hat(H)(t) = (hat(bold(p)) + e bold(A)(t))^2 / (2 m) + V(bold(r)) $
  です。$bold(A)$は場所によらないので、$hat(H)(t)$はいつも格子の並進と交換し、並進の固有値$ee^(ii bold(k) dot bold(R))$の$bold(k)$は時間がたっても変わりません。

  $psi = ee^(ii bold(k) dot bold(r)) u$を入れると、確認問題2.3(3)と同じ計算で$ℏ bold(k)$が$ℏ bold(k) + e bold(A)$にかわり、$u$の方程式は$hat(H)_(bold(k))$の$bold(k)$を$bold(kappa)(t) = bold(k) + e bold(A)(t) slash ℏ$にかえたものになり、瞬間ごとのエネルギーは$E_n (bold(kappa)(t))$です。

  電場が弱く、ほかの帯に飛び移らないなら、断熱定理から電子は$n$~番めの帯の、波数$bold(kappa)(t)$の状態にとどまり、その波数は
  $ ℏ (upright(d) bold(kappa)) / (upright(d) t) = e (upright(d) bold(A)) / (upright(d) t) = -e bold(E) $
  で変わります。速度は、ステップ2の式を$bold(kappa)$で使って$(1 slash ℏ) nabla E_n (bold(kappa))$です（速度は$(hat(bold(p)) + e bold(A)) slash m$の平均だから）。

  以下では、エネルギーと速度を決めるこの$bold(kappa)$を、あらためて$bold(k)$と書きます。
]

#definition(title: [定義　結晶運動量])[
  ブロッホ関数の波数$bold(k)$に$ℏ$をかけた$ℏ bold(k)$を、#strong[結晶運動量]（crystal momentum）と呼びます。

  外からの力$bold(F)$を受けると、$ℏ upright(d) bold(k) slash upright(d) t = bold(F)$と、ニュートンの法則の運動量と同じ形で変わります。ただし、格子の周期的な力の効果は、帯の形$E_n (bold(k))$にすでに入っています。
]

#definition(title: [定義　準古典的な運動方程式])[
  結晶の中の電子を、帯$n$の波数$bold(k)$と位置$bold(r)$をもつ波のかたまりとみなし
  $ (upright(d) bold(r)) / (upright(d) t) = bold(v) = 1 / ℏ nabla_(bold(k)) E_n (bold(k)), quad ℏ (upright(d) bold(k)) / (upright(d) t) = -e (bold(E) + bold(v) times bold(B)) $
  で動かす式を、#strong[準古典的な運動方程式]（semiclassical equations of motion）と呼びます。

  電場の項はステップ3で導きました。磁場の項はローレンツ力と同じ形で、速度に垂直なので仕事をせず、エネルギーを変えません。磁場の項の導き方は、この巻では扱いません。
]

#readeq[
  - #strong[速度は傾き、加速は波数]：力は、速度ではなく波数を変えます。速度がどう変わるかは、帯の形で決まります。
  - #strong[結晶運動量は運動量ではない]：$ℏ bold(k)$は$chevron.l hat(bold(p)) chevron.r = m bold(v)$とはちがいます（確認問題6.3）。周期的な格子は運動量を受けとれるので、電子どうしやフォノンとの衝突では、$ℏ bold(k)$の和は逆格子ベクトル$ℏ bold(G)$の分だけゆるく保存されます。#box[第52巻]#sym.wj;#box[第6節]のフォノンの$ℏ bold(k)$と同じです。
  - #strong[とどまる条件]：ほかの帯に飛び移らないためには、電場が弱く、すき間$E_g$が大きいことが必要です。
]

#part[ブロッホ振動]

#step(4, [一定の力の中の1~次元の帯])[
  1~次元の帯$E(k) = epsilon_0 - (W slash 2) cos k a$の電子に、一定の力$F = -e E$（$E$は電場の$x$~成分）がはたらき、散乱はないとします。

  $F > 0$とし、はじめ$k = 0$、$x = 0$なら、$k(t) = F t slash ℏ$で、波数は一定の速さで増えます。速度は$v = (W a slash (2 ℏ)) sin(F a t slash ℏ)$なので、位置は
  $ x(t) = integral_0^t v dif t' = W / (2 F) (1 - cos (F a t) / ℏ) $
  です。波数がゾーンの境目に届くと、$k$と$k - 2 pi slash a$は同じ状態なので、波数は反対側の境目から入り直します。

  電子は$0$から$W slash F$のあいだを行き来し、その周期は
  $ T_"B" = (2 pi ℏ) / (F a) $
  です（図6.2）。これを#strong[ブロッホ振動]（Bloch oscillation）と呼びます。境目でのブラッグ反射のために、一定の力で押し続けても、電子は1~方向へ進み続けません。
]

#zu("6.2", fig62, [一定の力$F$の中の、1~次元の帯の電子（散乱なし）。波数（上）は一定の速さで増え、境目に届くと反対側から入り直す。位置（下）は$0$から$W slash F$のあいだを、周期$T_"B" = 2 pi ℏ slash (F a)$で行き来する。])

#step(5, [ふつうの結晶で見えないわけ])[
  電場$E = 1.0 times 10^4$~#box[V/m]、$a = 0.30$~nmなら、$T_"B" = 2 pi ℏ slash (e E a) approx 1.4 times 10^(-9)$~sです。#box[第1節]の銅では、電子は$tau approx 2.5 times 10^(-14)$~sごとに散乱されるので、そのあいだに波数は$e E tau slash ℏ approx 3.8 times 10^5 space "m"^(-1)$しか変わらず、ゾーンの幅$2 pi slash a approx 2.1 times 10^10 space "m"^(-1)$のごく一部です。

  電子は境目に届くずっと前に散乱され、フェルミ球がわずかにずれた状態が保たれて、#box[第1節]のドルーデ模型のとおりの電流が流れます。
]

#stuck[
  #qa(
    [電場をかけ続けると、電子はどこまでも加速されるのではないのですか。],
    [結晶の中では、速度は波数ではなく帯の傾きで決まります。波数が増えて帯の上半分に入ると傾きが小さくなり、境目で速さが0になり、その先では逆向きに動きます。格子がブラッグ反射で電子に運動量をわたすからです。ふつうの結晶で見えないのは、境目に届くずっと前に散乱されるからです（ステップ5）。],
  )
]

#misread[
  「$ℏ bold(k)$は結晶の中の電子の運動量」というのは誤りです。ブロッホ関数は運動量の固有状態ではなく、平均の運動量は$m bold(v) = (m slash ℏ) nabla_(bold(k)) E$で、$ℏ bold(k)$とはちがいます。

  たとえばゾーンの境目では、$ℏ bold(k)$は0でないのに、定在波なので平均の運動量は0です。$ℏ bold(k)$が運動量と同じなのは、外からの力で変わる割合$ℏ upright(d) bold(k) slash upright(d) t = bold(F)$だけです。
]

#summary[速度は帯の傾き$bold(v) = (1 slash ℏ) nabla_(bold(k)) E$、力は波数を$ℏ upright(d) bold(k) slash upright(d) t = bold(F)$で変えます。\ 散乱がなければ、一定の力の中の電子は行き来します（ブロッホ振動）。]

#exercise("E6-0", [電子が初めて折り返す位置],kind:[例題])[
間隔$a>0$の鎖の帯を$E(k)=-2t cos(k a)$、$t>0$とします。波数$pi slash (3a)$の電子に一定の力$F>0$がかかります。散乱と別の帯への遷移を無視して、最初に速度が0になるまでの時間と変位を求めてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  帯の傾きから速さを求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ1の、$(-ii nabla + bold(k)) u_(bold(k)) = ee^(-ii bold(k) dot bold(r)) (-ii nabla) psi_(bold(k))$を確かめなさい。],
    [(2)　$W = 1.0$~eV、$a = 0.40$~nmの1~次元の帯$E(k)=epsilon_0-(W slash 2) cos(k a)$で、速さが最大になる波数と、最大の速さを求めなさい。],
    [(3)　単純立方格子の帯を$E(bold(k)) = epsilon_0 - (W slash 6)(cos k_x a + cos k_y a + cos k_z a)$と書きます。$bold(k) = (pi slash (2 a))(1, 1, 0)$の電子の速度の向きと大きさを求め、速度がエネルギーの等しい面に垂直なことを説明しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  ブロッホ振動を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4の$x(t)$を導き、行き来する幅$W slash F$が帯の幅と力の仕事で決まることを説明しなさい。],
    [(2)　周期$a = 10$~nmの半導体の超格子（2~種類の半導体の薄い層を交互に重ねた結晶）で、帯の幅$W = 20$~meV、電場$E = 1.0 times 10^6$~#box[V/m]のとき、ブロッホ振動の周期と振動数、行き来する幅を求めなさい。],
    [(3)　ステップ5で、散乱までに波数が変わる量は、ゾーンの幅の何分の1ですか。],
  )
]

#exercise("s6.3", [6.3])[
  結晶運動量を調べます。鎖の周期を$a$とし、波数は$-pi slash a < k <= pi slash a$の範囲で答えてください。定在波は整数個の波長を含む輪の上で規格化します。

  フォノンを吸収する過程では、エネルギー保存の条件も満たされていると仮定します。最後の小問では速度が0でない時刻を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次元で、ゾーンの境目の定在波$psi prop cos(pi x slash a)$の運動量の平均が0であることを示し、$ℏ k = ℏ pi slash a$とくらべなさい。],
    [(2)　1~次元の結晶で、波数$0.8 pi slash a$の電子が、波数$0.6 pi slash a$のフォノンを吸収します。結晶運動量の保存から、電子のあとの波数をゾーンの中で求めなさい。],
    [(3)　1~次元で、エネルギーの変わる割合$upright(d) E slash upright(d) t$と力の仕事率$F v$が等しいことから、$ℏ upright(d) k slash upright(d) t = F$を導きなさい。],
  )
]

#deepdive[
  ブロッホ振動は、周期の長い半導体の超格子で1992~年に、光の干渉で作った格子の中の冷えた原子で1996~年に観測されました。

  超格子では、周期$a$が大きいので$T_"B"$が短く、散乱の前に振動が起きます。冷えた原子では、$T_"B"$はミリ秒ほどと長いものの、散乱がほとんどありません。

  電場がとても強いと、電子はすき間を越えてほかの帯へ飛び移ります（ゼナーのトンネル、1934~年）。

  結晶の対称性とブロッホ関数の形によっては、速度に電場に垂直な補正（ベリー曲率による速度）が加わり、#box[第43巻]#sym.wj;#box[第11節]「断熱近似」のベリー位相と結びついています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([速度$bold(v) = (1 slash ℏ) nabla_(bold(k)) E$を導き、群速度と結びつけられる], [ステップ1・2、#study-ref("read-7")[解説例「1~次元の帯の電子の速度」]、図6.1、確認問題6.1]),
  ([$ℏ upright(d) bold(k) slash upright(d) t = -e bold(E)$を導き、結晶運動量と運動量のちがいを説明できる], [ステップ3、定義（結晶運動量、準古典的な運動方程式）、式を読む、よくある誤解、確認問題6.3]),
  ([1~次元の帯でブロッホ振動を求め、ふつうの結晶で見えない理由を説明できる], [ステップ4・5、図6.2、手が止まりやすいところ、確認問題6.2]),
)

#nextsec([第7節　有効質量と正孔])[
  帯の底や上の端の近くの電子を、質量をかえた自由な粒子とみなす有効質量を定義し、ほとんど埋まった帯の空いた状態が、正の電荷の粒子（正孔）のように動くことを示します。
]
]
