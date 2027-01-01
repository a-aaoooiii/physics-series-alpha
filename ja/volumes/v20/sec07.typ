#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "circuit.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1(a)：コンデンサー C とコイル L をつないだ回路。電荷 q は上の極板の電荷、電流 I は上の極板へ流れこむ向き（反時計回り）にとる。
#let fig71a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w0, h0) = (2.0, 1.5)
  capacitor((0, 0), (0, h0), gap: 0.16, h: 0.5)
  content((-0.32, h0 / 2), anchor: "east", lab[$C$])
  content((0.3, h0 / 2 + 0.25), anchor: "west", lab(size: 8pt)[$+q$])
  content((0.3, h0 / 2 - 0.25), anchor: "west", lab(size: 8pt)[$-q$])
  wire((0, h0), (w0, h0))
  inductor((w0, 0), (w0, h0), len: 0.75, n: 4)
  content((w0 + 0.3, h0 / 2), anchor: "west", lab[$L$])
  wire((w0, 0), (0, 0))
  arr((1.2, h0 + 0.16), (0.7, h0 + 0.16), color: c.orange, w: 0.9pt, s: 0.45)
  content((0.95, h0 + 0.22), anchor: "south", lab(fill: c.orange)[$I$])
})
// 図7.1(b)：交流の電源 ℰ(t)、抵抗 R、コイル L、コンデンサー C を1つの輪につないだ回路（RLC回路）。
#let fig71b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w0, h0) = (2.6, 1.5)
  acsource((0, 0), (0, h0))
  content((-0.3, h0 / 2), anchor: "east", lab[$cal(E)(t)$])
  resistor((0, h0), (w0, h0), len: 0.7)
  content((w0 / 2, h0 + 0.2), anchor: "south", lab[$R$])
  inductor((w0, h0), (w0, 0), len: 0.75, n: 4)
  content((w0 + 0.3, h0 / 2), anchor: "west", lab[$L$])
  capacitor((w0, 0), (0, 0), gap: 0.16, h: 0.5)
  content((w0 / 2, -0.34), anchor: "north", lab[$C$])
  arr((0.35, h0 + 0.16), (0.75, h0 + 0.16), color: c.orange, w: 0.9pt, s: 0.45)
  content((0.55, h0 + 0.22), anchor: "south", lab(fill: c.orange)[$I$])
})
// 図7.2：交流の電源がする仕事率の平均（共鳴のときの値を1とする）を、角振動数 ω/ω0 の関数として描く。
// 1/(1 + Q²(x − 1/x)²)。Q = 10（実線）と Q = 3（破線）。半分の高さの幅が ω0/Q。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 2.2
  xy-axes(x0: 0, x1: 2, y0: 0, y1: 1.12, sx: sx, sy: sy, xt: (0.5, 1, 1.5, 2), yt: (0.5, 1), xl: [$omega \/ omega_0$], yl: [$chevron.l P chevron.r \/ chevron.l P chevron.r_"共鳴"$])
  let pw(xq, qq) = 1 / (1 + qq * qq * calc.pow(xq - 1 / xq, 2))
  fplot(u => pw(u, 3), 0.05, 2, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.0pt, dash: "dashed"))
  fplot(u => pw(u, 10), 0.05, 2, sx: sx, sy: sy, n: 240, stroke: (paint: c.orange, thickness: 1.2pt))
  let half(qq, sgn) = sgn / (2 * qq) + calc.sqrt(1 / (4 * qq * qq) + 1)
  line((half(10, -1) * sx, 0.5 * sy), (half(10, 1) * sx, 0.5 * sy), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  line((0.66 * sx, 0.85 * sy), (0.975 * sx, 0.85 * sy), stroke: (paint: c.orange, thickness: 0.4pt))
  content((0.64 * sx, 0.85 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$Q = 10$])
  content((1.45 * sx, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$Q = 3$])
})

#opener(no: 7, title: [回路の振動], subtitle: [電場と磁場がエネルギーを受け渡し、回路の中に振動が生まれる])

#goals(time: [80〜100分],
  [コイルとコンデンサーの回路の方程式を立て、ばねにつけた物体と同じ単振動になることを示し、電場と磁場のあいだのエネルギーのやりとりを説明できる],
  [抵抗も入れた#strong[RLC回路]の減衰振動を、第3巻の減衰振動と対応させて求められる],
  [交流の電源につないだ RLC回路を複素表示で解き、#strong[インピーダンス]、共鳴、Q値、平均の仕事率を求められる],
)

#prereq[第2・5・6節（ファラデーの法則、自己インダクタンスと回路の方程式、コイルのエネルギー）、第18巻第2・3節（静電容量、コンデンサーのエネルギー）、第3巻第5・7〜10節（単振動、複素表示、減衰振動、強制振動、時間平均とQ値）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻第8節で、コイル・コンデンサー・抵抗をつないだ回路の電流も、ばねの減衰振動と同じ形の方程式にしたがうと予告しました。

この節で、そのことを確かめます。コンデンサーは電場に、コイルは磁場にエネルギーをたくわえます。

2つをつなぐと、エネルギーが電場と磁場のあいだを行き来して、電流が振動します。ラジオが1つの放送局だけを選び出せるのは、この振動の共鳴が鋭いからです。

第3巻で作った複素表示の方法が、そのまま回路に使えます。

#recall(src: [第3巻第7〜10節、第2・5・6節、第18巻第2・3節])[
  - 静電容量（第18巻第2・3節）：コンデンサーの極板に電荷 $plus.minus q$ があると、ポテンシャルの差は $q \/ C$ で、たくわえられるエネルギーは $q^2 \/ (2 C)$ です。第18巻の $Q$ を、この節では小文字の $q$ で書きます（$Q$ はQ値に使います）。
  - ファラデーの法則と回路（第2・5・6節）：止まった回路を1周する電場の線積分は、回路を通る磁束の減る割合 $-upright(d) Phi \/ upright(d) t$ で、自己インダクタンス $L$ の回路では $Phi = L I$ です。抵抗の中の線積分は $R I$ で、コイルのエネルギーは $L I^2 \/ 2$ です。
  - 減衰振動（第3巻第8節）：$upright(d)^2 x \/ upright(d) t^2 + gamma thin upright(d) x \/ upright(d) t + omega_0^2 x = 0$ は、$gamma < 2 omega_0$ なら $x = a ee^(-gamma t \/ 2) cos (omega_1 t - phi)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）で、$gamma = 2 omega_0$ のとき臨界減衰です。
  - 複素表示（第3巻第7・9節）：角振動数 $omega$ で振動する量を $x(t) = op("Re") [A ee^(-ii omega t)]$ と表すと、時間での微分は $A$ に $-ii omega$ をかけることになり、強制振動の方程式は代数の式になります。
  - 時間平均とQ値（第3巻第10節）：$x = op("Re") [A ee^(-ii omega t)]$、$y = op("Re") [B ee^(-ii omega t)]$ の積の1周期の平均は $chevron.l x y chevron.r = (1 \/ 2) op("Re") [A overline(B)]$ です。共鳴の幅 $Delta omega$ は、仕事率の平均が最大値の半分以上になる範囲の幅で、Q値は $omega_0 \/ Delta omega$ です。
]

#part[コイルとコンデンサーの回路]

#step(1, [回路の方程式])[
  電荷をためたコンデンサー（静電容量 $C$）と、コイル（自己インダクタンス $L$）をつなぎます（図7.1(a)）。

  導線とコイルの抵抗は、まず無視します。上の極板の電荷を $q(t)$ とし、電流 $I(t)$ を、上の極板へ流れこむ向きにとります。極板に流れこんだ電荷が、極板の電荷を増やすので
  $ I = (dif q) / (dif t) $
  です。

  回路を電流の向きに1周すると、ファラデーの法則から、電場の線積分は $-L thin upright(d) I \/ upright(d) t$ です（回路を通る磁束は、ほとんどがコイルの $L I$）。

  電場の線積分を部分ごとに見ると、抵抗のない導線とコイルの導線の中では電場が0です。極板のあいだでは、電流の向きに進むと、電荷 $q$ の極板から $-q$ の極板へ渡るので、線積分は $q \/ C$ です。

  したがって $q \/ C = -L thin upright(d) I \/ upright(d) t$、つまり
  $ L (dif^2 q) / (dif t^2) + q / C = 0 $
  です。
]

#zu("7.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
    fig71a, fig71b,
    [(a) コイルとコンデンサー], [(b) RLC回路],
  )
}, [(a) 上の極板の電荷を $q$ とし、電流 $I$ を上の極板へ流れこむ向きにとる。(b) 交流の電源、抵抗、コイル、コンデンサーを1つの輪につないだ回路。$q$ は、$I$ が流れこむ右の極板の電荷。])

#step(2, [電気の単振動])[
  方程式を $L$ で割ると、$upright(d)^2 q \/ upright(d) t^2 = -q \/ (L C)$ で、ばねにつけた物体の単振動と同じ形です。はじめ（時刻0）に電荷が $q_0$、電流が0なら
  $ q = q_0 cos omega_0 t, quad I = -q_0 omega_0 sin omega_0 t, quad omega_0 = 1 / sqrt(L C) $
  です。コンデンサーとコイルのエネルギーの和は
  $ q^2 / (2 C) + 1 / 2 L I^2 = q_0^2 / (2 C) cos^2 omega_0 t + 1 / 2 L q_0^2 omega_0^2 sin^2 omega_0 t = q_0^2 / (2 C) $
  で、一定です（$L omega_0^2 = 1 \/ C$ を使いました）。電荷が最大のときはエネルギーがすべてコンデンサーの電場にあり、電流が最大のときはすべてコイルの磁場にあります。

  エネルギーが、電場と磁場のあいだを行き来しています。
]

#readeq[
  - #strong[比べる]：ばねにつけた物体（第3巻第5節）と、次のように対応します。
    #align(center, table(columns: (auto, auto, auto), align: (left, center, center), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
      [], [ばねにつけた物体], [回路],
      [振動する量], [位置 $x$], [電荷 $q$],
      [その時間微分], [速度 $v$], [電流 $I$],
      [変化を妨げるもの], [質量 $m$], [自己インダクタンス $L$],
      [もとに戻すもの], [ばね定数 $k$], [$1 \/ C$],
      [エネルギー], [$m v^2 \/ 2 + k x^2 \/ 2$], [$L I^2 \/ 2 + q^2 \/ (2 C)$],
    ))
  - #strong[単位]：$L C$ の単位は $"H" times "F" = ("V" dot "s/A") times ("C/V") = "s"^2$ なので、$omega_0 = 1 \/ sqrt(L C)$ の単位は 1/s です。
]

#step(3, [抵抗があるときの減衰振動])[
  回路に抵抗 $R$ を入れると、ステップ1の電場の線積分に、抵抗の中の分 $R I$ が加わり、$R I + q \/ C = -L thin upright(d) I \/ upright(d) t$ です。

  $I = upright(d) q \/ upright(d) t$ を使って $L$ で割ると
  $ (dif^2 q) / (dif t^2) + R / L (dif q) / (dif t) + 1 / (L C) q = 0 $
  で、第3巻の減衰振動の式で $gamma = R \/ L$、$omega_0^2 = 1 \/ (L C)$ としたものです。抵抗、コイル、コンデンサーを1つの輪につないだ回路を、#strong[RLC回路]（RLC circuit）と呼びます。

  $R < 2 sqrt(L \/ C)$（$gamma < 2 omega_0$）なら、電荷は
  $ q = a ee^(-R t \/ (2 L)) cos (omega_1 t - phi), quad omega_1 = sqrt(1 / (L C) - R^2 / (4 L^2)) $
  と減衰振動します。$R = 2 sqrt(L \/ C)$ のときが臨界減衰です。$L$ で割る前の式の両辺に $I = upright(d) q \/ upright(d) t$ をかけて整理すると、$upright(d) \/ upright(d) t (q^2 \/ (2 C) + L I^2 \/ 2) = -R I^2$ で、電場と磁場のエネルギーの和は、抵抗で熱に変わる分だけ減っていきます。
]

#stuck[
  #qa(
    [電流の向きや、どちらの極板の電荷を $q$ にするかを変えると、方程式は変わりませんか。],
    [「$q$ は、電流 $I$ が流れこむ側の極板の電荷」という約束を守れば、どちらの向きにとっても、同じ形の方程式になります。電流の向きを逆にとると、$I$ も $q$ も符号が変わり、方程式の両辺がそろって符号を変えるだけだからです。$I$ を極板から流れ出る向きにとると $I = -upright(d) q \/ upright(d) t$ になり、符号を誤りやすくなります。],
  )
]

#part[交流の電源につないだ回路]

#step(4, [複素表示で解く])[
  RLC回路に、起電力が $cal(E)(t) = cal(E)_0 cos omega t$ の交流の電源を入れます（図7.1(b)。$cal(E)$ は、電流 $I$ の向きに押すときを正とします）。電源の分だけ起電力が増えるので
  $ L (dif^2 q) / (dif t^2) + R (dif q) / (dif t) + q / C = cal(E)_0 cos omega t $
  です。第3巻の強制振動と同じく、減衰する部分が消えたあとの、角振動数 $omega$ の振動を求めます。

  $cal(E)(t) = op("Re") [cal(E)_0 ee^(-ii omega t)]$、$q = op("Re") [tilde(q) ee^(-ii omega t)]$、$I = op("Re") [tilde(I) ee^(-ii omega t)]$ とおくと、$I = upright(d) q \/ upright(d) t$ から $tilde(I) = -ii omega tilde(q)$、つまり $tilde(q) = ii tilde(I) \/ omega$ です。微分を $-ii omega$ のかけ算にかえると
  $ (-omega^2 L - ii omega R + 1 / C) (ii tilde(I)) / omega = cal(E)_0 $
  で、左辺を展開すると $(R - ii omega L + ii \/ (omega C)) tilde(I)$ です。したがって
  $ tilde(I) = cal(E)_0 / Z, quad Z = R - ii omega L + ii / (omega C) $
  です。
]

#definition(title: [定義　インピーダンス])[
  起電力の複素振幅と、電流の複素振幅の比 $Z = cal(E)_0 \/ tilde(I)$ を、回路の#strong[インピーダンス]（impedance）と呼びます。

  RLC回路では $Z = R - ii omega L + ii \/ (omega C)$ で、その大きさは
  $ abs(Z) = sqrt(R^2 + (omega L - 1 / (omega C))^2) $
  です。単位は $Omega$ です。
]

時間の変化を $ee^(-ii omega t)$ で表すこのシリーズの約束では、コイルの分は $-ii omega L$、コンデンサーの分は $ii \/ (omega C)$ です。

電気回路の本では、時間の変化を $ee^(j omega t)$（$j$ は虚数単位）で表して、それぞれ $j omega L$、$-j \/ (omega C)$ と書くことが多くあります。

$j$ を $-ii$ と読みかえると、どれもこの節の式になるので、同じ内容です。

#step(5, [共鳴と平均の仕事率])[
  電流の振幅 $abs(tilde(I)) = cal(E)_0 \/ abs(Z)$ は、$omega L = 1 \/ (omega C)$、つまり $omega = omega_0 = 1 \/ sqrt(L C)$ のとき最大の $cal(E)_0 \/ R$ になります。これが回路の共鳴です。

  電源がする仕事率 $P = cal(E) I$ の1周期の平均は、時間平均の式から
  $ chevron.l P chevron.r = 1 / 2 op("Re") [cal(E)_0 overline(tilde(I))] = 1 / 2 op("Re") [Z tilde(I) overline(tilde(I))] = 1 / 2 abs(tilde(I))^2 R $
  です（$cal(E)_0 = Z tilde(I)$ を代入し、$tilde(I) overline(tilde(I)) = abs(tilde(I))^2$、$op("Re") Z = R$ を使いました）。電源の仕事は、平均するとすべて抵抗で熱になり、コイルとコンデンサーは、エネルギーを受け取っては返しているだけです。

  $abs(tilde(I))^2 = cal(E)_0^2 \/ abs(Z)^2$ を代入すると
  $ chevron.l P chevron.r = (cal(E)_0^2 R) / (2 (R^2 + (omega L - 1 \/ (omega C))^2)) $
  です。最大値（共鳴のとき）の半分になるのは $omega L - 1 \/ (omega C) = plus.minus R$ のときで、両辺に $omega \/ L$ をかけた $omega^2 minus.plus (R \/ L) omega - omega_0^2 = 0$ の正の解は
  $ omega_plus.minus = plus.minus R / (2 L) + sqrt(R^2 / (4 L^2) + omega_0^2) $
  です。共鳴の幅とQ値は
  $ Delta omega = omega_+ - omega_- = R / L, quad Q = omega_0 / (Delta omega) = (omega_0 L) / R = 1 / R sqrt(L / C) $
  です。抵抗が小さいほど、共鳴は鋭くなります（図7.2）。
]

#zu("7.2", fig72, [電源がする仕事率の平均（共鳴のときの値を1とする）と、角振動数の関係。$Q = 10$（橙）では山が鋭く、$Q = 3$（青の破線）では幅が広い。橙の両向きの矢印が、半分の高さでの幅 $Delta omega = omega_0 \/ Q$。])

#readeq[
  - #strong[比べる]：$Delta omega = R \/ L = gamma$ と $Q = omega_0 \/ gamma$ は、第3巻第10節の強制振動と同じ結果です。
  - #strong[符号]：$Z$ の虚部 $1 \/ (omega C) - omega L$ は、$omega < omega_0$ で正、$omega > omega_0$ で負です。$tilde(I) = cal(E)_0 \/ Z$ の偏角は $Z$ の偏角の符号を変えたもので、偏角が大きいほど遅れる（第3巻第7節）ので、$omega < omega_0$ では電流が起電力より早く最大になり（$1 \/ (omega C) > omega L$）、$omega > omega_0$ では遅れ（$1 \/ (omega C) < omega L$）、共鳴では同時に最大になります。
  - #strong[単位]：$omega L$ の単位は H/s で、H = V·s/A なので V/A = Ω です。$1 \/ (omega C)$ の単位は s/F で、F = C/V なので V·s/C = V/A = Ω です。
  - #strong[確かめ]：$omega -> 0$ では $abs(Z) -> infinity$ で、電流は流れません。直流はコンデンサーを通れないからです。$omega -> infinity$ でも、コイルが速い変化を妨げるので、電流は流れません。
]

#example("read-13",split:false,title: [ラジオの同調回路])[
  AM ラジオの受信回路で、$200$~μH のコイルに、静電容量を変えられるコンデンサーをつなぎます。

  1.0 MHz の放送を受けるには、$omega_0 = 2 pi times 1.0 times 10^6$~rad/s に合わせて
  $ C = 1 / (omega_0^2 L) = 1 / ((2 pi times 1.0 times 10^6)^2 times 2.0 times 10^(-4)) approx 1.3 times 10^(-10) "F" $
  （約 130 pF）にします。回路の抵抗が $10 thin Omega$ なら、Q値は
  $ Q = (omega_0 L) / R approx (6.28 times 10^6 times 2.0 times 10^(-4)) / 10 approx 1.3 times 10^2 $
  で、共鳴の幅は、振動数にすると $1.0$~MHz の $1 \/ Q$ で、約 8 kHz です。日本の AM 放送の振動数は 9 kHz おきに並んでいるので、となりの放送局をおおよそ分けられます。
]

#misread[
  「共鳴のとき、コンデンサーやコイルの両端のポテンシャルの差は、電源の起電力より小さい」は誤りです。

  共鳴のとき電流の振幅は $cal(E)_0 \/ R$ で、コンデンサーの両端のポテンシャルの差の振幅は $abs(tilde(q)) \/ C = abs(tilde(I)) \/ (omega_0 C) = Q cal(E)_0$ と、起電力の $Q$ 倍にもなります。

  コイルの両端（第5節の $L thin upright(d) I \/ upright(d) t$）も同じ大きさですが、2つは向きがいつも逆なので打ち消し合い、合わせると抵抗の分の $cal(E)_0$ だけが残ります。
]

#summary[エネルギーが電場と磁場を行き来し、電荷は角振動数 $1 \/ sqrt(L C)$ で振動します。\ 交流にはインピーダンス $Z$ で応え、Q値 $omega_0 L \/ R$ の鋭さで共鳴します。]

#exercise("E7-0", [電場と磁場に半分ずつ],kind:[例題])[
抵抗のない閉回路に、自己インダクタンス $L>0$ のコイルと静電容量 $C>0$ のコンデンサーがあります。

時刻0に電荷は $q_0>0$、電流は0です。両方のエネルギーが初めて等しくなる時刻と、そのときの電荷を求めてください。電源はありません。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  静電容量 $1.0$~μF のコンデンサーに電荷 $10$~μC をためて、$L = 10$~mH のコイルにつなぎます（時刻0で電流は0）。抵抗は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動の振動数と周期を求めなさい。],
    [(2)　電流の大きさの最大値を求めなさい。],
    [(3)　コンデンサーのエネルギーの最大値と、コイルのエネルギーの最大値が等しいことを確かめなさい。],
  )
]

#exercise("s7.2", [7.2])[
  自己インダクタンス 10 mH、静電容量 $1.0$~μF、抵抗 $2.0 thin Omega$ の直列 RLC回路（電源なし）を考えます。はじめにコンデンサーに電荷をため、電流は0とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$gamma = R \/ L$ を求め、電荷が減衰振動することを確かめなさい。],
    [(2)　電荷の振動の振幅が半分になるまでの時間と、そのあいだに振動する回数を求めなさい。],
    [(3)　臨界減衰になる抵抗の大きさを求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  抵抗 $10 thin Omega$、自己インダクタンス 10 mH、静電容量 $1.0$~μF の直列 RLC回路に、振幅 $cal(E)_0 = 1.0$~V の交流の電源（起電力は $cal(E)_0 cos omega t$）をつなぎます。十分時間がたったあとの電流の振幅が最大となるときを共鳴とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　共鳴の角振動数とQ値を求めなさい。],
    [(2)　共鳴のときの電流の振幅と、電源がする仕事率の平均を求めなさい。コンデンサーの両端のポテンシャルの差の振幅も求めなさい。],
    [(3)　角振動数が共鳴の2倍のときの、インピーダンスの大きさと電流の振幅を求めなさい。],
  )
]

#deepdive[
  この節の回路の式は、準定常電流の近似の上に立っています。回路の大きさが、交流の波長（光の速さを振動数で割ったもの）に近づくと、この近似が使えなくなり、回路から電磁波が出ていきます。

  電磁波は第23巻、電荷や電流が電磁波を出すしくみは第28巻「放射」で扱います。また、コイルの代わりに、量子力学で扱う超伝導の素子（ジョセフソン接合）を使った振動する回路は、量子コンピューターの部品になっています。

  超伝導は第54巻第4節「超伝導の現象」、量子ビットは第62巻第1節「量子ビット」で扱います（ジョセフソン接合は扱いません）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([コイルとコンデンサーの回路が単振動になることを示し、エネルギーのやりとりを説明できる], [ステップ1・2、図7.1(a)、式を読む、手が止まりやすいところ、確認問題7.1]),
  ([RLC回路の減衰振動を、第3巻の減衰振動と対応させて求められる], [ステップ3、確認問題7.2]),
  ([交流の電源につないだ RLC回路を複素表示で解き、インピーダンス、共鳴、Q値、平均の仕事率を求められる], [ステップ4・5、定義、図7.2、式を読む、#study-ref("read-13")[解説例「ラジオの同調回路」]、よくある誤解、確認問題7.3]),
)

#nextsec([第21巻　マクスウェル方程式の完成])[
  コンデンサーの極板のあいだには、電荷の流れがありません。それでも回路には電流が流れ続けます。

  極板のあいだを通る面と、導線を通る面でアンペールの法則を使うと、答えが食い違います。第21巻では、この食い違いを解くために変位電流を加え、電場と磁場の法則をマクスウェル方程式として完成させます。
]
]
