#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：円軌道（半径 r）を回る時計が、地上の時計にくらべて1日に進む時間（μs）。k = (GM/(Rc²)) × 86400 s ≈ 60.1 μs。
// 重力による進み k(1 − R/r)（橙の破線）、速さによる遅れ −k R/(2r)（緑の一点鎖線）、合わせて k(1 − 3R/(2r))（青）。
// ISS（r = 1.063R）−24.7、GPS（4.17R）+38.5、静止衛星（6.62R）+46.5。r = 1.5R で0。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 0.04
  let k = 60.1
  let ylo = -35.0
  let P(x, y) = ((x - 1) * sx, y * sy)
  line(P(1, ylo), P(7.4, ylo), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((P(7.4, ylo).at(0) + 0.08, P(7.4, ylo).at(1)), anchor: "west", lab(size: 8pt)[$r slash R$])
  line(P(1, ylo), P(1, 68), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((P(1, 68).at(0), P(1, 68).at(1) + 0.05), anchor: "south", lab(size: 8pt)[1日に進む時間（μs）])
  for x in (1, 2, 3, 4, 5, 6, 7) {
    line(P(x, ylo), (P(x, ylo).at(0), P(x, ylo).at(1) - 0.08), stroke: 0.5pt + c.sub)
    content((P(x, ylo).at(0), P(x, ylo).at(1) - 0.12), anchor: "north", lab(size: 7.5pt)[#x])
  }
  for (v, t) in ((-20, [$-20$]), (0, [$0$]), (20, [$20$]), (40, [$40$]), (60, [$60$])) {
    line(P(1, v), (-0.08, P(1, v).at(1)), stroke: 0.5pt + c.sub)
    content((-0.12, P(1, v).at(1)), anchor: "east", lab(size: 7.5pt)[#t])
  }
  line(P(1, 0), P(7.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let xs = range(0, 81).map(j => 1 + 6.2 * j / 80)
  line(..xs.map(x => P(x, k * (1 - 1 / x))), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line(..xs.map(x => P(x, -k / (2 * x))), stroke: (paint: c.green, thickness: 1.1pt, dash: "dash-dotted"))
  line(..xs.map(x => P(x, k * (1 - 1.5 / x))), stroke: 1.4pt + c.blue)
  // 点
  for (x, nm, anc, dx, dy) in ((4.169, [GPS], "north-west", 0.08, -0.12), (6.618, [静止衛星], "north", 0, -0.2)) {
    let y = k * (1 - 1.5 / x)
    circle(P(x, y), radius: 0.06, fill: c.blue, stroke: none)
    content((P(x, y).at(0) + dx, P(x, y).at(1) + dy), anchor: anc, lab(size: 7.5pt, fill: c.blue)[#nm])
  }
  let xi = 1.063
  let yi = k * (1 - 1.5 / xi)
  circle(P(xi, yi), radius: 0.06, fill: c.blue, stroke: none)
  line((P(xi, yi).at(0) + 0.06, P(xi, yi).at(1) - 0.03), (P(1.85, -27).at(0), P(1.85, -27).at(1)), stroke: 0.4pt + c.blue)
  content((P(1.9, -27).at(0), P(1.9, -27).at(1)), anchor: "west", lab(size: 7.5pt, fill: c.blue)[ISS])
  circle(P(1.5, 0), radius: 0.05, fill: white, stroke: 0.8pt + c.blue)
  content((P(1.55, -2).at(0), P(1.55, -2).at(1)), anchor: "north-west", lab(size: 7.5pt, fill: c.blue)[$r = 1.5 R$])
  // 凡例（グラフの右）
  for (i, (st, t)) in (
    ((paint: c.orange, thickness: 1.1pt, dash: "dashed"), [重力による進み]),
    (1.4pt + c.blue, [合わせた進み]),
    ((paint: c.green, thickness: 1.1pt, dash: "dash-dotted"), [速さによる遅れ]),
  ).enumerate() {
    let yv = 30.0 - 10.0 * i
    line(P(7.9, yv), P(8.6, yv), stroke: st)
    content((P(8.6, yv).at(0) + 0.1, P(8.6, yv).at(1)), anchor: "west", lab(size: 7.5pt)[#t])
  }
})

#opener(no: 9, title: [衛星の時計], subtitle: [GPS衛星の時計は、1~日に38~マイクロ秒進む])

#goals(time: [80〜100分],
  [円軌道を回る時計の進み方を、重力による進みと速さによる遅れに分けて式にできる],
  [#strong[GPSの相対論補正]（1~日に約38~マイクロ秒）を計算し、補正しないと衛星までの距離の読みがどれだけずれるかを見積もれる],
  [重力の効果と速さの効果がつり合う軌道の高さを求められる],
)

#prereq[#box[第2節]（重力赤方偏移）、#box[第5節]（ニュートン極限）、#box[第6節]（シュヴァルツシルト計量、止まった時計）、#box[第7節]（円軌道）、#box[第6巻]#sym.wj;#box[第2節]（重力ポテンシャルエネルギー）、#box[第29巻]#sym.wj;#box[第4節]（時間の遅れ）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

カーナビやスマートフォンの位置は、GPS衛星から届く電波の時刻で決まります。受信機は、いくつもの衛星からの電波が「いつ出たか」を読み、届くまでの時間に光速をかけて、衛星までの距離を出します。

時刻が1~nsずれると、距離は30~cmずれます。そのため、衛星には原子時計がのっています。

ところが、高いところを速く回る時計は、重力が弱いぶん速く進み、速く動くぶん遅れます。この節では、シュヴァルツシルト計量を使って、2~つの効果を同時に計算し、GPSで欠かせない補正の大きさを求めます。

#recall(src: [#box[第2節]、#box[第5〜7節]、#box[第6巻]#sym.wj;#box[第2節]、#box[第29巻]#sym.wj;#box[第4節]])[
  - 止まった時計（#box[第6節]）：シュヴァルツシルト時空で、$r$に止まった時計は$upright(d) tau = sqrt(1 - 2 M slash r) dif t$で進みます（$t$は遠くの時計の時間）。地球は$M = 4.43$~mmです。
  - ニュートン極限（#box[第5節]）と重力赤方偏移（#box[第2節]）：重力ポテンシャル（1~kgあたり）は、$G = c = 1$（#box[第6節]）で$Phi = -M slash r$です。$Phi$が高い場所の時計ほど速く進みます。
  - 時間の遅れ（#box[第29巻]#sym.wj;#box[第4節]）：速さ$v$で動く時計は、$upright(d) tau = sqrt(1 - v^2) dif t$で進みます（$c = 1$）。
  - 円軌道（#box[第7節]、#box[第6巻]#sym.wj;#box[第2節]）：ニュートンの重力では、半径$r$の円軌道の速さは$v^2 = G M slash r$です。
]

#part[回る時計の進み方]

#step(1, [計量から])[
  シュヴァルツシルト計量（#box[第6節]）
  $ upright(d) s^2 = -(1 - (2 M) / r) dif t^2 + (dif r^2) / (1 - 2 M slash r) + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
  の赤道面（$theta = pi slash 2$）で、半径$r$の円を、角速度$Omega = upright(d) phi slash upright(d) t$で回る時計を考えます。$upright(d) r = upright(d) theta = 0$、$upright(d) phi = Omega dif t$なので、$upright(d) tau^2 = -upright(d) s^2$から
  $ upright(d) tau^2 = (1 - (2 M) / r) dif t^2 - r^2 Omega^2 dif t^2 $
  です。$v = r Omega$（遠くの時計の時間で測った速さ）とおくと
  $ (dif tau) / (dif t) = sqrt(1 - (2 M) / r - v^2) $
  です。
]

#step(2, [弱い重力と、ゆっくりした運動])[
  $M slash r$と$v^2$が小さいときは、#h(1.2pt)$sqrt(1 - x) approx 1 - x slash 2$から、次の定理になります。重力による遅れ$M slash r$と、速さによる遅れ$v^2 slash 2$が、足し算で入ります。
]

#theorem(title: [定理　回る時計の進み方])[
  半径$r$を速さ$v$で回る時計は、遠くに止まった時計にくらべて
  $ (dif tau) / (dif t) approx 1 - M / r - v^2 / 2 $
  の割合で進みます（$M slash r$と$v^2$は1より十分に小さいとします）。SIでは、右辺は$1 - G M slash (r c^2) - v^2 slash (2 c^2)$です。
]

#readeq[
  - #strong[円軌道]：$v^2 = M slash r$なので、$upright(d) tau slash upright(d) t approx 1 - 3 M slash (2 r)$です。重力による遅れの半分の大きさの、速さによる遅れが加わります（確認問題9.1では、正確な式$sqrt(1 - 3 M slash r)$を導きます）。
  - #strong[地上の時計]：地球の自転の速さは赤道でも465~#box[m/s]で、$v^2 slash 2$は$M slash R approx 7 times 10^(-10)$の0.2%ほどです。ここでは地上の時計を、止まった時計$upright(d) tau slash upright(d) t approx 1 - M slash R$とします。
]

#part[GPSの時計]

#step(3, [衛星と地上をくらべる])[
  半径$r$の円軌道の衛星と、地上（半径$R$）の時計の進む速さは、どちらも1に近いので、比は$1 slash (1 - x) approx 1 + x$を使い、小さい量どうしの積を落とすと
  $ (1 - 3 M slash (2 r)) / (1 - M slash R) approx 1 + underbrace(M / R - M / r, "重力による進み") - underbrace(M / (2 r), "速さによる遅れ") $
  です。右辺の$M slash R-M slash r$が、地上と衛星のポテンシャルの差です。#box[第2節]で見たように、高い場所にある衛星の時計はその分だけ進みます。最後の項は衛星の運動による遅れです。
]

#example("read-12",split:false,title: [GPSの相対論補正])[
  GPS衛星は、半径$r = 2.656 times 10^7$~m（高さ約2万km）を、半日に1~周しています。地球の$M = 4.43 times 10^(-3)$~m、$R = 6.371 times 10^6$~mを入れると
  $ M / R - M / r = 4.43 times 10^(-3) times (1 / (6.371 times 10^6) - 1 / (2.656 times 10^7)) approx 5.29 times 10^(-10) $
  $ M / (2 r) = (4.43 times 10^(-3)) / (2 times 2.656 times 10^7) approx 8.3 times 10^(-11) $
  です。1~日（86400~s）にすると、重力で45.7~μs進み、速さで7.2~μs遅れ、合わせて約38.5~μs進みます。

  光がこの時間に進む距離は約11.5~kmです。時計を補正しなければ、信号の伝わる時間から求めた距離に、1~日でこれだけの誤差が生じます。

  そこでGPSでは、地球の自転なども入れた割合$4.4647 times 10^(-10)$だけ、衛星の時計の振動数を打ち上げる前に低くし、10.23~MHzを10.22999999543~MHzにしてあります。

  この補正を、#strong[GPSの相対論補正]（relativistic correction）と呼びます。
]

#step(4, [効果がつり合う高さ])[
  重力による進みと速さによる遅れの差は
  $ M / R - (3 M) / (2 r) $
  です。これが0になるのは$r=3 R slash 2$のときです。半径から地球の半径$R$を引くと、地上からの高さは$R slash 2 approx 3200$~kmです。これより低い軌道では衛星の時計が遅れ、高い軌道では進みます。図9.1で符号を確かめましょう。
]

#zu("9.1", fig91, [円軌道を回る時計が、地上の時計にくらべて1~日に進む時間。重力による進み（橙）と速さによる遅れ（緑）を合わせると青になり、$r = 1.5 R$で0。国際宇宙ステーション（ISS）の時計は遅れ、GPSと静止衛星の時計は進む。])

#stuck[
  #qa(
    [衛星から見れば、地上の時計のほうが動いています。なぜ衛星の時計だけが遅れるのですか。],
    [速さによる遅れが「おたがいさま」になるのは、まっすぐ等速に動く2~つの時計を1~度だけくらべるときです（#box[第29巻]#sym.wj;#box[第4節]）。衛星は地上の時計の上に何度も戻ってくるので、そのあいだの2~つの固有時は、どちらの立場で計算しても同じ値です。重力が時間によらない、地球の中心に止まった座標で計算すると、動いているのは衛星なので、速さによる遅れは衛星だけに出ます。],
  )
]

#misread[
  「GPSの時計がずれるのは、速く動くからだ（特殊相対論の効果）」は、半分しか正しくありません。

  速さによる遅れ（1~日に7.2~μs）より、重力が弱いことによる進み（45.7~μs）のほうがずっと大きく、合わせると衛星の時計は進みます。
]

#summary[回る時計は、重力が弱いぶん進み、速く動くぶん遅れます。\ GPS衛星の時計は、合わせて1~日に約38~マイクロ秒進みます。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  円軌道の時計を、近似なしで調べます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　#box[第6節]の保存量$E = (1 - 2 M slash r) dot(t)$、$L = r^2 dot(phi)$（ドットは$tau$での微分）と、#box[第7節]の確認問題7.1の$L^2 = M r^2 slash (r - 3 M)$、$E^2 = (1 - 2 M slash r)^2 slash (1 - 3 M slash r)$を使い、円軌道の$Omega = upright(d) phi slash upright(d) t$が$Omega^2 = M slash r^3$を正確に満たすことを示しなさい。],
    [(2)　円軌道を回る時計は$upright(d) tau slash upright(d) t = sqrt(1 - 3 M slash r)$で進むことを示しなさい。],
    [(3)　$r = 6 M$の円軌道の時計は、遠くの時計の何倍の速さで進みますか。],
  )
]

#exercise("s9.2", [9.2])[
  いろいろな軌道の時計をくらべます（地球の$M = 4.43$~mm、$R = 6.371 times 10^6$~m）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　国際宇宙ステーション（$r = 6.771 times 10^6$~m）の時計は、地上の時計にくらべて1~日に何μs進むか、または遅れますか。],
    [(2)　ステーションに1~年いる人は、地上の人より何ms若くなりますか。],
    [(3)　静止衛星（$r = 4.216 times 10^7$~m）の時計は、地上の時計にくらべて1~日に何μs進みますか。],
    [(4)　地上の時計と同じ速さで進む円軌道は、地上から何kmの高さにありますか。],
  )
]

#exercise("s9.3", [9.3])[
  GPSの数値を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　10.23~MHzに$4.4647 times 10^(-10)$をかけると、何Hzですか。それを引いて、衛星の時計の振動数10.22999999543~MHzを確かめなさい。],
    [(2)　時刻が1~nsずれると、距離は何mずれますか。38.5~μsではどうですか。],
    [(3)　赤道の地上の時計は、自転のため465~#box[m/s]で動いています。この速さによる遅れは、1~日に何μsですか。],
  )
]

#deepdive[
  2014~年に打ち上げられたヨーロッパの測位衛星ガリレオの2機は、まちがって細長い楕円の軌道に入り、高さが約8500~kmも上下するようになりました。

  2018~年、この衛星の原子時計の進み方が、高さとともに変わるようすから、重力赤方偏移が、1976~年のロケットの実験の約5~倍の精度で確かめられました。

  楕円の軌道の時計の進み方も、定理の式$1 - M slash r - v^2 slash 2$に、その時刻の$r$と速さ$v$を入れれば計算できます（円軌道の$1 - 3 M slash (2 r)$は使えません）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([円軌道を回る時計の進み方を、2~つの効果に分けて式にできる], [ステップ1・2、定理（回る時計の進み方）、式を読む、手が止まりやすいところ、確認問題9.1]),
  ([GPSの相対論補正を計算し、距離の読みのずれを見積もれる], [ステップ3、#study-ref("read-12")[解説例「GPSの相対論補正」]、よくある誤解、確認問題9.3]),
  ([重力と速さの効果がつり合う高さを求められる], [ステップ4、図9.1、確認問題9.2]),
)

#nextsec([第49巻　一般相対論Ⅱ])[
  この巻では、シュヴァルツシルト計量を与えられたものとして使いました。次の巻では、物質が時空をどう曲げるかを決めるアインシュタイン方程式を導き、その解としてシュヴァルツシルト計量を求め、ブラックホールと重力波を調べます。
]
]
