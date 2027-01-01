#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "circuit.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1(a)：レールの上を右へ動く導線を上から見た図。磁場は紙面の表から裏（⊗、緑）。
// 正の電荷は v × B で導線の上向きに押され、電流（橙）は反時計回り。導線にはたらく力（紫）は左向き。
#let fig11a = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let h = 1.4
  let xr = 2.2
  for xx in (0.5, 1.05, 1.6, 2.8, 3.25) {
    for yy in (0.3, 0.7, 1.1) {
      otimes((xx, yy), r: 0.065)
    }
  }
  content((3.6, h + 0.22), anchor: "west", lab(fill: c.green)[$bold(B)$])
  otimes((3.5, h + 0.22), r: 0.065)
  line((0, 0), (3.6, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, h), (3.6, h), stroke: (paint: c.ink, thickness: 0.9pt))
  resistor((0, 0), (0, h), len: 0.6, amp: 0.1)
  content((-0.16, h / 2), anchor: "east", lab[$R$])
  line((xr, -0.15), (xr, h + 0.15), stroke: (paint: c.ink, thickness: 2.2pt))
  arr((xr, h + 0.3), (xr + 0.6, h + 0.3), color: c.red, w: 1pt)
  content((xr + 0.64, h + 0.3), anchor: "west", lab(fill: c.red)[$bold(v)$])
  arr((xr, -0.32), (xr - 0.6, -0.32), color: c.purple, w: 1pt)
  content((xr - 0.64, -0.32), anchor: "east", lab(fill: c.purple)[$bold(F)$])
  arr((xr + 0.14, 0.5), (xr + 0.14, 0.9), color: c.orange, w: 0.9pt, s: 0.45)
  content((xr + 0.2, 0.7), anchor: "west", lab(fill: c.orange)[$I$])
  arr((1.0, h + 0.13), (0.5, h + 0.13), color: c.orange, w: 0.9pt, s: 0.45)
  arr((0.5, -0.13), (1.0, -0.13), color: c.orange, w: 0.9pt, s: 0.45)
  line((3.85, 0), (3.85, h), stroke: (paint: c.sub, thickness: 0.5pt))
  line((3.77, 0), (3.93, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line((3.77, h), (3.93, h), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.95, h / 2), anchor: "west", lab[$ell$])
  line((0, -0.6), (xr, -0.6), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, -0.52), (0, -0.68), stroke: (paint: c.sub, thickness: 0.5pt))
  line((xr, -0.52), (xr, -0.68), stroke: (paint: c.sub, thickness: 0.5pt))
  content((xr / 2, -0.66), anchor: "north", lab[$x$])
})
// 図1.1(b)：動く閉じた導線 C(t)（青）と、時間 dt のあとの C(t + dt)。C が掃いた帯の小さな平行四辺形（橙の地）を、
// dr（C にそった小さな部分）と v dt（その部分が動く向き）がつくる。S(t) に帯をつけ足すと、C(t + dt) を縁とする面になる。
#let fig11b = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let (rx, ry) = (1.15, 0.4)
  let (dx, dy) = (0.3, 0.75)
  let ell(t, ox: 0, oy: 0) = (ox + rx * calc.cos(t), oy + ry * calc.sin(t))
  let ts = range(73).map(i => 2 * calc.pi * i / 72)
  line(..ts.map(t => ell(t)), close: true, fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 0.9pt))
  for k in range(8) {
    let t = 2 * calc.pi * k / 8 + 0.3
    line(ell(t), ell(t, ox: dx, oy: dy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  }
  line(..ts.map(t => ell(t, ox: dx, oy: dy)), close: true, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  let t0 = -2.75
  let t1 = -2.3
  let p0 = ell(t0)
  let p1 = ell(t1)
  line(p0, p1, ell(t1, ox: dx, oy: dy), ell(t0, ox: dx, oy: dy), close: true, fill: c.orange.lighten(70%), stroke: (paint: c.orange, thickness: 0.6pt))
  arr(p0, p1, color: c.orange, w: 1pt, s: 0.4)
  content((p1.at(0) + 0.05, p1.at(1) - 0.08), anchor: "north", lab(fill: c.orange)[$dif bold(r)$])
  arr(p0, ell(t0, ox: dx, oy: dy), color: c.red, w: 0.9pt, s: 0.4)
  content((p0.at(0) - 0.08, p0.at(1) + 0.42), anchor: "east", lab(fill: c.red)[$bold(v) thin dif t$])
  arr((0.6, -0.34), (0.85, -0.27), color: c.blue, w: 0.9pt, s: 0.4)
  arr((0.15, 0.02), (0.15, 0.57), color: c.blue, w: 0.9pt, s: 0.4)
  content((0.21, 0.52), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
  content((-0.32, -0.17), anchor: "west", lab(size: 8pt, fill: c.blue)[$S(t)$])
  content((rx + 0.12, -0.12), anchor: "west", lab(fill: c.blue)[$C(t)$])
  content((rx + dx + 0.1, dy + 0.12), anchor: "west", lab(fill: c.blue)[$C(t + dif t)$])
})
// 図1.2：回る長方形のコイルを、回転の軸の向きから見た図。コイルは辺 b の線分に見え、軸（中心の点）のまわりに反時計回りに回る。
// 磁場（緑）は右向き。法線 n̂（青）と磁場のなす角は θ = ωt。軸に平行な2辺（長さ a）の速度（赤）と、v × B の向き（⊙・⊗、橙）。
#let fig12 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let th = 35 * calc.pi / 180
  let hb = 0.95
  for yy in (-1.0, -0.5, 0.5, 1.0) {
    arr((-1.7, yy), (-1.15, yy), color: c.green, w: 0.8pt, s: 0.45)
  }
  content((-1.75, 1.0), anchor: "east", lab(fill: c.green)[$bold(B)$])
  let e = (-calc.sin(th), calc.cos(th))
  let p1 = (hb * e.at(0), hb * e.at(1))
  let p2 = (-hb * e.at(0), -hb * e.at(1))
  line(p1, p2, stroke: (paint: c.ink, thickness: 1.6pt))
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  arr((0, 0), (0.9 * calc.cos(th), 0.9 * calc.sin(th)), color: c.blue, w: 0.9pt)
  content((0.95 * calc.cos(th) + 0.05, 0.95 * calc.sin(th)), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
  line((0, 0), (0.95, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: 35deg, radius: 0.45, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.64, 0.21), anchor: "center", lab(size: 8pt)[$theta$])
  odot(p1, r: 0.1, col: c.orange)
  otimes(p2, r: 0.1, col: c.orange)
  let vv = (-calc.cos(th), -calc.sin(th))
  arr((p1.at(0) + 0.12 * vv.at(0), p1.at(1) + 0.12 * vv.at(1)), (p1.at(0) + 0.65 * vv.at(0), p1.at(1) + 0.65 * vv.at(1)), color: c.red, w: 0.9pt, s: 0.45)
  arr((p2.at(0) - 0.12 * vv.at(0), p2.at(1) - 0.12 * vv.at(1)), (p2.at(0) - 0.65 * vv.at(0), p2.at(1) - 0.65 * vv.at(1)), color: c.red, w: 0.9pt, s: 0.45)
  content((p1.at(0) + 0.65 * vv.at(0) - 0.02, p1.at(1) + 0.65 * vv.at(1) - 0.08), anchor: "north-east", lab(fill: c.red)[$bold(v)$])
  content((p1.at(0) + 0.13, p1.at(1) + 0.08), anchor: "west", lab(size: 8pt)[辺1])
  content((p2.at(0) + 0.13, p2.at(1) - 0.1), anchor: "west", lab(size: 8pt)[辺2])
  arc((0, 0), start: -120deg, stop: -60deg, radius: 1.25, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((0, -1.4), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega$])
})

#opener(no: 1, title: [運動起電力], subtitle: [磁場の中を動く導線が、電荷を押して電流を流す])

#goals(time: [70〜90分],
  [#strong[起電力]を、回路を1周するあいだに単位電荷あたりの力がする仕事として定義し、静電場だけでは回路に電流が流れ続けない理由を説明できる],
  [磁場の中を動く導線の#strong[運動起電力]を $bold(v) times bold(B)$ から求め、流れる電流、導線にはたらく力、エネルギーの出入りを計算できる],
  [動く回路の起電力が、回路を通る磁束の減る割合 $-upright(d) Phi \/ upright(d) t$ に等しいことを示せる],
)

#prereq[第19巻第1〜3節（オームの法則と仕事率、ローレンツ力、電流にはたらく力）、第19巻第6・9節（磁場の発散が0、磁束）、第17巻第7節（静電場の循環は0）、第4巻第3・9節（スカラー三重積、線積分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第19巻では、電流がつくる磁場と、磁場が電流に及ぼす力を調べました。この巻では、反対に、磁場を使って電流を流すしくみを調べます。

発電所の発電機も、自転車のライトの発電機も、磁場の中で導線を動かして電流を流しています。

まず、回路に電流を流し続けるには何が要るのかを考えます。導線には抵抗があり、電流が流れると熱が出ます。

その分のエネルギーを補って電荷を押し続けるはたらきを、起電力という量で表します。そのあと、磁場の中を動く導線の中の電荷が、ローレンツ力で押されることを見て、その起電力が、回路を通る磁束の変わり方で決まることを示します。

#recall(src: [第4巻第3・9節、第17巻第7節、第19巻第1〜3・6・9節])[
  - スカラー三重積（第4巻第3節）：$bold(a) dot (bold(b) times bold(c)) = bold(b) dot (bold(c) times bold(a))$ のように、3つのベクトルを順に回しても値は変わりません。
  - 線積分（第4巻第9節）：曲線 $C$ にそったベクトル場 $bold(F)$ の線積分 $integral_C bold(F) dot dif bold(r)$ は、$C$ を小さな部分 $dif bold(r)$ に分け、$bold(F) dot dif bold(r)$ を足し合わせたものです。閉じた曲線を1周するときは $integral.cont_C$ と書きます。
  - 静電場の循環（第17巻第7節）：止まった電荷がつくる電場は、どの閉じた曲線にそっても $integral.cont_C bold(E) dot dif bold(r) = 0$ です。2点のポテンシャルの差は $phi(upright(A)) - phi(upright(B)) = integral_upright(A)^upright(B) bold(E) dot dif bold(r)$ です。
  - オームの法則と仕事率（第19巻第1節）：多くの導体の中で $bold(J) = sigma bold(E)$ です。抵抗 $R$ の両端のポテンシャルの差は $V = R I$ で、熱に変わる仕事率は $I^2 R$ です。
  - ローレンツ力（第19巻第2・3節）：速度 $bold(v)$ の電荷 $q$ は、力 $q (bold(E) + bold(v) times bold(B))$ を受けます。磁場からの力 $q bold(v) times bold(B)$ は速度に垂直なので、仕事をしません。電流 $I$ が流れる導線の小さな部分 $dif bold(l)$（電流の向き）は、力 $I dif bold(l) times bold(B)$ を受けます。
  - 磁束（第19巻第6・9節）：閉じた曲線 $C$ を縁とする面 $S$ を通る磁場の流束 $Phi = integral_S (bold(B) dot hat(bold(n))) dif S$ を、磁束と呼びました。$hat(bold(n))$ は、$C$ をたどる向きに右ねじを回したときに進む向きです。磁場には湧き出しがない（$op("div") bold(B) = 0$）ので、$C$ を縁とする2つの面を合わせた閉じた面からの流束は0で、$Phi$ は面のとり方によりません。
]

#part[起電力]

#step(1, [静電場だけでは、電流は流れ続けない])[
  抵抗のある導線で作った閉じた回路に、一定の電流が1つの向きに流れ続けているとします。電荷を押しているのが静電場 $bold(E)$ だけだとすると、導線の中では $bold(J) = sigma bold(E)$ なので、$bold(E)$ は導線のどこでも電流の向きを向きます。

  電流の向きに回路を1周する線積分では、どの部分でも $bold(E) dot dif bold(r) > 0$ なので
  $ integral.cont_C bold(E) dot dif bold(r) > 0 $
  です。ところが、静電場の循環は0でした。この食い違いから、回路のどこかに、静電場とは別の、電荷を押す力がなければならないことがわかります。

  エネルギーで言いかえると、次のとおりです。電流が流れると、抵抗で熱が出ます。静電場は、電荷を1周させるあいだに差し引き0の仕事しかしないので、熱の分のエネルギーを補えません。
]

#definition(title: [定義　起電力])[
  回路の各点で、そこにある電荷が受ける力を電荷で割ったもの（単位電荷あたりの力）を $bold(f)$ とします。回路 $C$ にそって1周したときの線積分
  $ cal(E) = integral.cont_C bold(f) dot dif bold(r) $
  を、回路の#strong[起電力]（electromotive force）と呼びます。単位電荷を回路にそって1周させるあいだに、力がする仕事です。単位は J/C = V（ボルト）です。
]

名前に「力」とありますが、起電力は力ではなく、単位電荷あたりの仕事です。$bold(f)$ のうち静電場の分は、1周の線積分が0なので、起電力は静電場以外の力だけで決まります。

$cal(E)$ は、電場 $E$ と区別するための筆記体の E です。

#step(2, [電池の起電力])[
  電池の中では、化学反応が、正の電荷を負の極から正の極へ運ぶ力を生みます。その単位電荷あたりの力を $bold(f)_upright(s)$ とします。

  電池の外の回路では、電荷を押すのは静電場だけです。電池の中の抵抗が無視できるときは、抵抗の小さい導線の中の電場が小さいのと同じく、電荷を流し続けるのに正味の力はほとんど要りません。

  両極にたまった電荷の静電場 $bold(E)$ が $bold(f)_upright(s)$ を打ち消し、電池の中で $bold(f)_upright(s) + bold(E) = bold(0)$ となります。電池の中を負の極から正の極へたどると
  $ cal(E) = integral_(-)^(+) bold(f)_upright(s) dot dif bold(r) = -integral_(-)^(+) bold(E) dot dif bold(r) = phi(+) - phi(-) $
  です。最後の等号は、ポテンシャルの差の式を、A を負の極、B を正の極として使いました。電池の起電力は、両極のポテンシャルの差に等しくなります。

  外に抵抗 $R$ をつなぐと、$phi(+) - phi(-) = R I$ なので、$cal(E) = R I$ です。
]

#part[磁場の中を動く導線]

#step(3, [レールの上を動く導線])[
  $x$ 軸に平行な2本のレールを、距離 $ell$ だけ離して置き、左の端を抵抗 $R$ でつなぎます。レールの上に導線を渡し、一定の速度 $bold(v) = v bold(e)_x$ で右へ動かします（図1.1(a)）。

  一様な磁場は紙面の表から裏への向きで、$bold(B) = -B bold(e)_z$（$B > 0$）とします。

  動く導線の中の電荷は、導線といっしょに速度 $bold(v)$ で動くので、磁場から力 $q bold(v) times bold(B)$ を受けます。
  $ bold(v) times bold(B) = v bold(e)_x times (-B bold(e)_z) = -v B (bold(e)_x times bold(e)_z) = v B bold(e)_y $
  です（$bold(e)_x times bold(e)_z = -bold(e)_y$）。正の電荷は、導線にそって $+y$ の向きに押されます。止まっているレールと抵抗の中では、この力ははたらきません。

  回路を、導線の中を $+y$ の向きにたどる向き（図1.1(a) で反時計回り）に1周すると、起電力は
  $ cal(E) = integral_0^ell (v B bold(e)_y) dot (bold(e)_y dif y) = v B ell $
  です。

  電流が流れると、電荷は導線にそっても速度 $bold(u)$ で動きます。その分の力 $q bold(u) times bold(B)$ は導線に垂直なので、この力の導線にそった線積分は0です。

  この力は、次のステップで見る、導線全体にはたらく力になります。
]

#definition(title: [定義　運動起電力])[
  磁場の中を動く導線の中の電荷が受ける力 $q bold(v) times bold(B)$ による起電力
  $ cal(E) = integral.cont_C (bold(v) times bold(B)) dot dif bold(r) $
  を、#strong[運動起電力]（motional electromotive force）と呼びます。$bold(v)$ は、回路の各部分が動く速度です。
]

#step(4, [電流、力、エネルギー])[
  レールと導線の抵抗は無視します。回路に流れる電流は
  $ I = cal(E) / R = (v B ell) / R $
  で、導線の中を $+y$ の向きに流れます。導線（長さ $ell$）が磁場から受ける力は
  $ bold(F) = I ell bold(e)_y times (-B bold(e)_z) = -I ell B bold(e)_x = -(B^2 ell^2 v) / R bold(e)_x $
  で、運動と逆の向きです。速さを一定に保つには、手で $+x$ の向きに大きさ $B^2 ell^2 v \/ R$ の力で押し続けなければなりません。手がする仕事率と、抵抗で熱に変わる仕事率は
  $ (B^2 ell^2 v) / R times v = (B^2 ell^2 v^2) / R, quad I^2 R = ((v B ell) / R)^2 R = (B^2 ell^2 v^2) / R $
  で、等しくなります。手がした仕事が、抵抗で熱に変わっています。
]

#zu("1.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
    fig11a, fig11b,
    [(a) レールの上を動く導線], [(b) 動く回路が掃く帯],
  )
}, [(a) 磁場（緑、紙面の表から裏）の中を右へ動く導線。電流（橙）は反時計回りに流れ、導線は運動と逆向きの力（紫）を受ける。(b) 時間 $dif t$ のあいだに、$C$ の小さな部分 $dif bold(r)$ は $bold(v) dif t$ だけ動き、帯の小さな平行四辺形（橙の地）を掃く。])

#readeq[
  - #strong[意味]：導線を速く動かすほど、起電力は大きくなります。流れる電流が導線に及ぼす力は、いつも運動を妨げる向きです。
  - #strong[単位]：$v B ell$ の単位は、$"m/s" times "N/(A" dot "m)" times "m" = "N" dot "m/(A" dot "s)"$ で、$"A" dot "s" = "C"$ なので J/C = V です。
  - #strong[確かめ]：$v = 5.0$~m/s、$B = 1.0$~T、$ell = 0.10$~m なら、$cal(E) = 0.50$~V です。乾電池（約 1.5 V）より小さく、手で動かす導線で大きな起電力を得るには、強い磁場か、何回も巻いた導線が要ることがわかります。
]

#stuck[
  #qa(
    [磁場は仕事をしないのに、電流を流す仕事はどこから来るのですか。],
    [導線の中の電荷は、導線といっしょの速度 $bold(v)$ と、導線にそった速度 $bold(u)$ を合わせた $bold(v) + bold(u)$ で動きます。磁場からの力 $q (bold(v) + bold(u)) times bold(B)$ は、この速度に垂直なので、仕事の合計は0です。力を2つに分けると、$q bold(v) times bold(B)$ は導線にそった向きで、速度 $bold(u)$ の運動に、仕事率 $q v B u$ で正の仕事をします。$q bold(u) times bold(B)$ は運動と逆の向きで、速度 $bold(v)$ の運動に、仕事率 $-q u B v$ で負の仕事をし、2つは打ち消します。後ろ向きの力は、電荷を閉じこめている導線に伝わり、ステップ4の力 $bold(F)$ になります。手は、この力に逆らって仕事をしています。磁場は、手の押す仕事を、電荷を導線にそって押す仕事に向きを変えて渡す役をしています。],
  )
]

#part[動く回路と磁束]

#step(5, [レールの回路の磁束])[
  レールの回路を、ステップ3と同じく図1.1(a) で反時計回りにたどると、右ねじの向きは $hat(bold(n)) = bold(e)_z$ です。

  導線が抵抗から距離 $x$ のところにあるとき、回路が囲む長方形の面積は $ell x$ なので、回路を通る磁束は
  $ Phi = integral_S (bold(B) dot hat(bold(n))) dif S = -B ell x $
  です。$upright(d) x \/ upright(d) t = v$ なので
  $ (dif Phi) / (dif t) = -B ell v = -cal(E) $
  となり、起電力は、磁束の減る割合 $-upright(d) Phi \/ upright(d) t$ に等しくなっています。
]

#step(6, [どんな形の回路でも])[
  一般に、止まった（時間とともに変わらない）磁場の中で、閉じた導線 $C$ が動くとします。導線の形が変わってもかまいません。

  各点は速度 $bold(v)$ で動き、時間 $dif t$ のあいだに、$C$ の小さな部分 $dif bold(r)$ は $bold(v) dif t$ だけ動いて、小さな平行四辺形を掃きます（図1.1(b)）。

  $C(t)$ を縁とする面 $S(t)$ に、$C$ が掃いた帯をつけ足すと、$C(t + dif t)$ を縁とする面になります。磁束は面のとり方によらないので、この面で $Phi(t + dif t)$ を求めてかまいません。

  帯の平行四辺形の向きは、縁を「$bold(v) dif t$ の向きに進み、次に $dif bold(r)$ の向きに進む」順にたどる向きにとります。

  ベクトルで書くと、面積と向きは $(bold(v) dif t) times dif bold(r)$ です。こうとると、平行四辺形の縁は、$C(t)$ の上では $dif bold(r)$ と逆向き、$C(t + dif t)$ の上では $dif bold(r)$ の向きにたどられます。

  となりの平行四辺形と共有する辺は、逆向きにたどられて打ち消し合います。$C(t)$ の上の部分は $S(t)$ の縁と打ち消し合うので、つないだ面の縁は、$C(t + dif t)$ をもとの向きにたどる曲線です。したがって
  $ Phi(t + dif t) = Phi(t) + integral.cont_C bold(B) dot ((bold(v) dif t) times dif bold(r)) $
  です。スカラー三重積は、3つのベクトルを順に回しても変わらないので
  $ bold(B) dot (bold(v) times dif bold(r)) = upright(d) bold(r) dot (bold(B) times bold(v)) = -(bold(v) times bold(B)) dot dif bold(r) $
  です。$dif t$ で割ると、次の定理が得られます。
]

#theorem(title: [定理　動く回路の起電力])[
  止まった磁場の中を動く閉じた回路 $C$ の運動起電力は、$C$ を通る磁束 $Phi$ の減る割合に等しくなります。
  $ cal(E) = integral.cont_C (bold(v) times bold(B)) dot dif bold(r) = -(dif Phi) / (dif t) $
  $Phi$ の向き $hat(bold(n))$ と、$cal(E)$ を測る向き（$C$ をたどる向き）は、右ねじの関係にとります。
]

#readeq[
  - #strong[符号]：起電力が正なら、電流は $C$ をたどる向きに流れます。磁束が増えるとき（$upright(d) Phi \/ upright(d) t > 0$）は、起電力は負で、電流は $C$ と逆向きに流れます。
  - #strong[単位]：$Phi$ の単位は T·m² です。$upright(d) Phi \/ upright(d) t$ の単位 T·m²/s は、ステップ3の $v B ell$ と同じ組み合わせで、V です。
  - #strong[確かめ]：レールの回路では、ステップ5で $-upright(d) Phi \/ upright(d) t = v B ell$ となり、ステップ3の結果と合います。
]

#zu("1.2", fig12, [回る長方形のコイルを、回転の軸の向きから見た図。コイルは長さ $b$ の線分に見える。法線 $hat(bold(n))$（青）と磁場（緑）のなす角は $theta = omega t$。軸に平行な2辺（辺1・辺2）の速度（赤）と、$bold(v) times bold(B)$ の向き（橙。$dot.o$ は紙面の裏から表、$times.o$ は表から裏）。])

#example("read-1",title: [回る長方形のコイル（発電機）])[
  辺の長さが $a$ と $b$ の長方形のコイルを、一様な磁場 $bold(B) = B bold(e)_x$ の中で、長さ $a$ の辺に平行な軸（$z$ 軸。コイルの中心を通る）のまわりに、一定の角速度 $omega$ で回します（図1.2）。

  コイルの法線 $hat(bold(n))$ と磁場のなす角を $theta = omega t$ とします。

  #strong[磁束から]　コイルの面積は $a b$ なので、1回巻きの磁束は $Phi = B a b cos omega t$ で
  $ cal(E) = -(dif Phi) / (dif t) = B a b omega sin omega t $
  です。

  #strong[$bold(v) times bold(B)$ から]　軸に平行な2辺は、半径 $b \/ 2$ の円の上を速さ $omega b \/ 2$ で動きます。辺1の位置は $(b \/ 2)(-sin theta, cos theta, 0)$、速度は $(omega b \/ 2)(-cos theta, -sin theta, 0)$ なので
  $ bold(v) times bold(B) = (omega b B) / 2 (-cos theta, -sin theta, 0) times (1, 0, 0) = (omega b B) / 2 (0, 0, sin theta) $
  で、辺にそった向きです。$hat(bold(n))$ と右ねじの関係でたどると、辺1は $+z$、辺2は $-z$ の向きで、辺2では $bold(v) times bold(B)$ も逆向きなので、2辺の線積分は同じ符号になります。

  長さ $b$ の2辺では、$bold(v)$ も $bold(B)$ も軸に垂直なので、$bold(v) times bold(B)$ は軸に平行で、辺に垂直です。この2辺では線積分が0なので、辺1と辺2の線積分を足すと
  $ cal(E) = 2 times a times (omega b B) / 2 sin omega t = B a b omega sin omega t $
  で、磁束から求めたものと一致します。

  #block(breakable:false)[導線を $N$ 回巻いたコイルでは、導線が同じ形の輪を $N$ 回たどるので、起電力は $N$~倍の $N B a b omega sin omega t$ です。

  $N = 100$、$a = b = 0.10$~m、$B = 0.50$~T で、1秒に 50 回まわす（$omega = 2 pi times 50 approx 314$~rad/s）と、起電力の最大値は
  $ N B a b omega approx 100 times 0.50 times 0.010 times 314 approx 1.6 times 10^2 "V" $
  です。向きが1秒に 100 回入れかわる電圧が生まれます。]
]

#misread[
  「磁場の中で導線が動けば、いつも起電力が生まれる」は誤りです。閉じた回路を、一様な磁場の中で向きを変えずに平行に動かすと、回路のどの部分にも $bold(v) times bold(B)$ がはたらきますが、1周の線積分は打ち消し合って0です（$bold(v)$ も $bold(B)$ も一定なので、$integral.cont_C (bold(v) times bold(B)) dot dif bold(r) = (bold(v) times bold(B)) dot integral.cont_C dif bold(r) = 0$）。

  磁束が変わらないので、定理からも $cal(E) = 0$ です。
]

#summary[動く導線の中の電荷は $bold(v) times bold(B)$ で押され、回路に運動起電力が生まれます。\ その大きさは、回路を通る磁束の減る割合 $-upright(d) Phi \/ upright(d) t$ に等しくなります。]

#exercise("E1-0", [中央を軸に回す棒],kind:[例題])[
長さ $2a$ の導体の棒 PQ を、中央 O を軸にして $x y$ 平面で回します。正の $z$ 軸の側から見て反時計回りに角速度 $omega$ で回し、一様な磁場 $B bold(e)_z$ をかけます（$a,omega,B>0$）。

両端をどこにもつながず、電荷の分布が落ち着きました。ポテンシャルの差 $phi_"P"-phi_"Q"$ と $phi_"P"-phi_"O"$ を求めてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  水平な2本のレールの左端を抵抗 $R$ でつなぎ、レールの間隔 $ell$ に合わせた導体の棒をレールに垂直に保って右へ速さ $v$ で動かします。一様な磁場は紙面の表から裏へ向きます（図1.1(a)）。$ell = 0.20$~m、$B = 0.50$~T、$v = 2.0$~m/s、$R = 0.10 thin Omega$ とします（摩擦、レールと棒の抵抗、回路の自己誘導は無視します）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　起電力と電流の大きさを求め、棒の中を流れる電流の向きも答えなさい。],
    [(2)　導線の速さを一定に保つのに要る力と、その仕事率を求め、抵抗で熱に変わる仕事率と比べなさい。],
    [(3)　導線を止めると電流が止まる理由を、静電場の1周の線積分から説明しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  長さ $ell$ の導線の棒を、一端 O のまわりに、一様な磁場 $bold(B) = B bold(e)_z$（$B > 0$）に垂直な平面の中で、$z$ 軸の正の側から見て反時計回りに、角速度 $omega>0$ で回します。(1)、(2) では両端はどこにもつながず、電荷の分布が落ち着いたとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　O から先端 P まで、棒にそって $bold(v) times bold(B)$ を積分した値を求めなさい。],
    [(2)　O と P では、どちらのポテンシャルが高くなりますか。理由とともに答えなさい。],
    [(3)　P が半径 $ell$ の円形のレールの上をすべり、レールと O を導線でつないだ回路を考えます。棒が1秒あたりに掃く面積から $upright(d) Phi \/ upright(d) t$ を求め、(1) と大きさが等しいことを確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  1辺 $a$、抵抗 $R$ の正方形の導線を、紙面の中で $+x$ の向きに一定の速さ $v$ で動かします。

  $x > 0$ の領域には、紙面に垂直な一様な磁場 $B$ があり、$x < 0$ の領域には磁場がありません。正方形の2辺は $x$ 軸に平行です。自己誘導と摩擦は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正方形が磁場の領域に入りかけているとき（前の辺だけが $x > 0$ にあるとき）の、起電力と電流の大きさを求めなさい。],
    [(2)　入りかけているあいだ、速さを一定に保つのに要る力を求めなさい。また、正方形が入りきるまでに抵抗で出る熱を求めなさい。],
    [(3)　正方形がすべて $x > 0$ に入ったあとは、起電力が0になります。その理由を、$bold(v) times bold(B)$ と磁束の両方から説明しなさい。],
  )
]

#deepdive[
  導線といっしょに動く人から見ると、導線の中の電荷は止まっているので、磁場からの力は受けません。

  それでも電荷は押されるので、その人には電場 $bold(v) times bold(B)$ があるように見えます。電場と磁場は、見る人の動きによって混じり合う、1つのものの2つの面です。

  このことは、第31巻第5節「電場と磁場の変換」で、相対論を使って正確に扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([起電力を定義し、静電場だけでは回路に電流が流れ続けない理由を説明できる], [ステップ1・2、定義（起電力）、確認問題1.1]),
  ([運動起電力を $bold(v) times bold(B)$ から求め、電流・力・エネルギーの出入りを計算できる], [ステップ3・4、定義（運動起電力）、図1.1(a)、式を読む、手が止まりやすいところ、確認問題1.1・1.2]),
  ([動く回路の起電力が $-upright(d) Phi \/ upright(d) t$ に等しいことを示せる], [ステップ5・6、定理、図1.1(b)・1.2、#study-ref("read-1")[解説例「回る長方形のコイル（発電機）」]、よくある誤解、確認問題1.2・1.3]),
)

#nextsec([第2節　ファラデーの法則])[
  回路が止まっていて、磁石のほうが動いたら、どうなるでしょうか。磁場が時間とともに変わるときにも、同じ $-upright(d) Phi \/ upright(d) t$ の起電力が生まれます。

  次の節では、そのとき止まった電荷を押しているのが、循環が0でない電場であることを見ます。
]
]
