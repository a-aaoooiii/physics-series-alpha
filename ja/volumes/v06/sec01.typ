#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：2つの質点が引き合う。F_12 は 2 が 1 におよぼす力（1 から 2 へ向かう）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (0, 0)
  let B = (4.2, 0.9)
  let d = (B.at(0) - A.at(0), B.at(1) - A.at(1))
  let L = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  let u = (d.at(0) / L, d.at(1) / L)
  line(A, B, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(A, (A.at(0) + 1.2 * u.at(0), A.at(1) + 1.2 * u.at(1)), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  line(B, (B.at(0) - 1.2 * u.at(0), B.at(1) - 1.2 * u.at(1)), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  circle(A, radius: 0.16, fill: c.ink, stroke: none)
  circle(B, radius: 0.22, fill: c.ink, stroke: none)
  content((A.at(0) - 0.25, A.at(1)), anchor: "east", lab(size: 8.5pt)[$m_1$])
  content((B.at(0) + 0.3, B.at(1)), anchor: "west", lab(size: 8.5pt)[$m_2$])
  content((A.at(0) + 0.7 * u.at(0), A.at(1) + 0.7 * u.at(1) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.red)[$bold(F)_(12)$])
  content((B.at(0) - 0.7 * u.at(0), B.at(1) - 0.7 * u.at(1) - 0.12), anchor: "north", lab(size: 8.5pt, fill: c.red)[$bold(F)_(21)$])
  content((2.1, 0.45 - 0.12), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$r$])
})

// 図1.2：半径 a の球殻を、z 軸のまわりの細い輪に分ける。点 P は z 軸の上で、中心 O から r
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.0
  let r = 3.4
  let th = 55deg
  let th2 = 62deg
  circle((0, 0), radius: a, stroke: (paint: c.ink, thickness: 0.8pt), fill: c.gray-l)
  line((0, -2.4), (0, 4.0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((0, 4.05), anchor: "south", lab(size: 8.5pt)[$z$])
  // 輪（θ と θ + dθ の2本の円を、斜めから見た楕円で描く）
  for t in (th, th2) {
    let rr = a * calc.sin(t)
    let zz = a * calc.cos(t)
    circle((0, zz), radius: (rr, 0.22 * rr), stroke: (paint: c.blue, thickness: 1pt))
  }
  let Q = (a * calc.sin(th), a * calc.cos(th))
  let P = (0, r)
  line((0, 0), Q, stroke: (paint: c.ink, thickness: 0.8pt))
  line(P, Q, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  circle(Q, radius: 0.06, fill: c.blue, stroke: none)
  circle(P, radius: 0.07, fill: c.red, stroke: none)
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8.5pt)[O])
  content((P.at(0) - 0.12, P.at(1)), anchor: "east", lab(size: 8.5pt, fill: c.red)[P])
  content((Q.at(0) + 0.12, Q.at(1) + 0.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[Q])
  content((Q.at(0) / 2 + 0.12, Q.at(1) / 2 - 0.08), anchor: "north-west", lab(size: 8.5pt)[$a$])
  content(((P.at(0) + Q.at(0)) / 2 + 0.12, (P.at(1) + Q.at(1)) / 2 + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[$ell$])
  arc((0, 0), start: 90deg - th, stop: 90deg, radius: 0.38, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.2, 0.45), anchor: "west", lab(size: 8pt)[$theta$])
  let al = calc.atan2(Q.at(0) - P.at(0), Q.at(1) - P.at(1))
  arc(P, start: 270deg, stop: 270deg + (90deg - (0deg - al)), radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((P.at(0) + 0.3, P.at(1) - 0.75), anchor: "north-west", lab(size: 8pt)[$alpha$])
  // r の寸法線（左側）
  line((-2.55, 0), (-2.55, r), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-2.62, r / 2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$r$])
})

// 図1.3：一様な球（半径 R）が中心から r の点におよぼす力の大きさ。R で割った r と、表面での値で割った力
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 2.0
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [$r \/ R$], yl: [$F \/ F_R$])
  line((0, 0), (1 * sx, 1 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  line(..range(41).map(i => { let q = 1 + 2.2 * i / 40; (q * sx, sy / (q * q)) }), stroke: (paint: c.blue, thickness: 1.3pt))
  line((1 * sx, 0), (1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.5 * sx + 0.05, 0.5 * sy + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$prop r$])
  content((2.0 * sx, 0.25 * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$prop 1 \/ r^2$])
  content((0.5 * sx, 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[球の中])
  content((1.6 * sx, 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[球の外])
})

#opener(no: 1, title: [万有引力], subtitle: [離れた物体が引き合う力と、球がおよぼす力])

#goals(time: [80〜100分],
  [#strong[万有引力の法則]をベクトルの形で書き、地表の重力や月の運動と結びつけられる],
  [球殻を細い輪に分けて積分し、#strong[球殻の定理]を導ける],
  [球の形をした物体が、外や中の点におよぼす力を、球殻の定理から求められる],
)

#prereq[第5巻第6・7節（重積分、球座標）、第5巻第8節（密度）、第4巻第1・4節（単位ベクトル、等速円運動）、第3巻第5節（単振動）、第1巻第6節（置換積分）、高校の数学「余弦定理」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

高校の物理では、質量をもつ2つの物体が、距離の2乗に反比例する力で引き合うこと（万有引力）を学びました。りんごを落とす地球の重力も、月を地球のまわりに回らせる力も、同じ1つの力です。

けれども、この力の式は「大きさの無視できる2つの物体」についてのものです。地球は半径 6400 km の大きな球で、地表のりんごから見ると、地球の各部分までの距離はばらばらです。

それなのに、なぜ「地球の質量が中心に集まっている」として計算してよいのでしょうか。この節では、第5巻で作った重積分を使って、この問いに答えます。

それが、惑星の軌道を求めるこの巻の出発点になります。

#recall(src: [第5巻第6〜8節、第4巻第1・4節、第3巻第5節、第1巻第6節、高校の数学])[
  - 単位ベクトル（第4巻第1節）：$bold(r)$ の向きの単位ベクトルは $hat(bold(r)) = bold(r) \/ r$ です。
  - 等速円運動（第4巻第4節）：加速度は中心向きで、大きさは $v^2 \/ r = r omega^2$ です。
  - 球座標（第5巻第7節）：$z$ 軸からの角 $theta$ を使うと、半径 $a$ の球面の上の小さな部分の面積は $a^2 sin theta Delta theta Delta phi$ です（第5巻確認問題8.4）。
  - 面密度（第5巻第8節）：薄い板や殻の 1 m² あたりの質量です。
  - 単振動（第3巻第5節）：$x'' = -omega^2 x$ の解は $A cos (omega t + delta)$、周期は $2 pi \/ omega$ です。
  - 置換積分（第1巻第6節）：積分の変数を、$u = g(x)$ に取りかえられます。
  - 余弦定理（高校の数学）：2辺 $b$、$c$ とそのあいだの角 $A$ の三角形で、残りの辺 $ell$ は $ell^2 = b^2 + c^2 - 2 b c cos A$ です。
]

#part[万有引力の法則]

#theorem(title: [万有引力の法則])[
  大きさの無視できる質量 $m_1$、$m_2$ の2つの物体は、互いに引き合います。物体 1 が物体 2 から受ける力は、2つの位置ベクトル $bold(r)_1$、$bold(r)_2$ を使って
  $ bold(F)_(12) = -(G m_1 m_2) / r^2 hat(bold(r)), quad bold(r) = bold(r)_1 - bold(r)_2, quad r = |bold(r)| $
  です。$hat(bold(r))$ は、物体 2 から物体 1 への向きの単位ベクトルです。$G$ は万有引力定数で
  $ G = 6.67 times 10^(-11) "N" dot "m"^2"/kg"^2 $
  です。この法則を#strong[万有引力の法則]（law of universal gravitation）と呼びます。
]

#zu("1.1", fig11, [2つの物体が引き合う力。$bold(F)_(12)$ は物体 1 が受ける力で、物体 2 の向きを向く。$bold(F)_(21) = -bold(F)_(12)$（第1巻第7節の作用反作用の法則）。])

#readeq[
  - #strong[意味]：力の大きさは、2つの質量の積に比例し、距離の2乗に反比例します。向きは、相手のいる向きです。
  - #strong[符号]：マイナスは、物体 1 が受ける力が、2 から 1 への向き $hat(bold(r))$ と逆向き、つまり 2 のほうを向くことを表します。
  - #strong[単位]：$"N" dot "m"^2"/kg"^2 times "kg"^2\/"m"^2 = "N"$ で、力の単位です。
  - #strong[確かめ]：物体 1 と 2 を入れかえると $bold(r)$ の符号が変わるので、物体 2 が受ける力は $bold(F)_(21) = -bold(F)_(12)$ で、作用反作用の法則と合います。
]

#example("read-1",title: [2人のあいだの引力])[
  質量 60 kg の2人が、1.0 m 離れて立っています。引き合う力の大きさは
  $ (6.67 times 10^(-11) times 60 times 60) / 1.0^2 approx 2.4 times 10^(-7) "N" $
  です。1人にはたらく重力 $60 times 9.8 approx 590$~N の、約 $4 times 10^(-10)$ 倍にすぎません。万有引力は、地球や太陽のように質量がとても大きい物体が相手のときに、はじめて目に見える大きさになります。
]

#part[球殻の定理]

#step(1, [球殻を細い輪に分ける])[
  半径 $a$、質量 $M$ の一様な薄い球殻（球面の形をした薄い殻）が、点 P にある質量 $m$ の物体におよぼす力を求めます。

  球殻の中心 O を原点にし、P を $z$ 軸の上の $z = r$ にとります（図1.2）。球殻を、$z$ 軸からの角 $theta$ から $theta + dif theta$ までの細い輪に分けます。

  この輪は、半径 $a sin theta$、幅 $a dif theta$ なので、面積は $2 pi a sin theta times a dif theta$ です。これは、「思い出そう」で見た球面の小さな部分の面積 $a^2 sin theta Delta theta Delta phi$ を $phi$ について1周足したものと同じです（球面の上の重積分で、$phi$ の積分を先にすませたことになります）。

  面密度は $M \/ (4 pi a^2)$ なので、輪の質量は
  $ dif M = M / (4 pi a^2) times 2 pi a^2 sin theta dif theta = M / 2 sin theta dif theta $
  です。
]

#zu("1.2", fig12, [半径 $a$ の球殻（灰色の円は断面）を、$z$ 軸のまわりの細い輪（青）に分ける。輪の上の点 Q と P の距離は $ell$、$z$ 軸と OQ のなす角は $theta$、PO と PQ のなす角は $alpha$。])

#step(2, [輪がおよぼす力は、P と O を結ぶ向きだけが残る])[
  輪の上の点 Q と P の距離を $ell$ とします。三角形 OPQ で、角 $theta$ をはさむ2辺は $a$ と $r$ なので、余弦定理から
  $ ell^2 = r^2 + a^2 - 2 a r cos theta $
  です。輪の上のどの点も P から同じ距離 $ell$ にあります。輪の小さな部分が P におよぼす力は、P から Q の向きで、大きさは距離 $ell$ の2乗に反比例します。

  この力を、P から O への向きの成分と、それに垂直な成分に分けます。輪の反対側の点の力と組にすると、垂直な成分は打ち消し合い、P から O への向きの成分だけが残ります。

  PO と PQ のなす角を $alpha$ とすると、$cos alpha = (r - a cos theta) \/ ell$（Q の高さは $a cos theta$）なので、輪全体が P におよぼす力は、O の向きに
  $ dif F = (G m dif M) / ell^2 cos alpha = (G m (r - a cos theta) dif M) / ell^3 $
  です。
]

#step(3, [距離 $ell$ を積分の変数にする])[
  $ell^2 = r^2 + a^2 - 2 a r cos theta$ の両辺を $theta$ で微分すると $2 ell dif ell = 2 a r sin theta dif theta$ なので、$sin theta dif theta = ell dif ell \/ (a r)$ です。また、同じ式から $a cos theta = (r^2 + a^2 - ell^2) \/ (2 r)$ なので、$r - a cos theta = (r^2 - a^2 + ell^2) \/ (2 r)$ です。これらを $dif F$ に入れると
  $ dif F = G m M / 2 times (ell dif ell) / (a r) times (r^2 - a^2 + ell^2) / (2 r ell^3) = (G m M) / (4 a r^2) (1 + (r^2 - a^2) / ell^2) dif ell $
  です。$theta$ が 0 から $pi$ まで動くと、$ell$ は $|r - a|$ から $r + a$ まで動くので、力の大きさは
  $ F = (G m M) / (4 a r^2) [ell - (r^2 - a^2) / ell]_(|r - a|)^(r + a) $
  です。
]

#step(4, [外の点と中の点で、場合を分ける])[
  P が球殻の外にあるとき（$r > a$）は、$|r - a| = r - a$ です。$r^2 - a^2 = (r + a)(r - a)$ を使うと、かっこの中は
  $ (r + a) - (r - a) = 2 a quad (ell = r + a), quad (r - a) - (r + a) = -2 a quad (ell = r - a) $
  なので、差は $4 a$ です。したがって
  $ F = (G m M) / (4 a r^2) times 4 a = (G m M) / r^2 $
  です。

  P が球殻の中にあるとき（$r < a$）は、$|r - a| = a - r$ です。$r^2 - a^2 = -(a + r)(a - r)$ を使うと、かっこの中は
  $ (a + r) + (a - r) = 2 a quad (ell = a + r), quad (a - r) + (a + r) = 2 a quad (ell = a - r) $
  で同じ値なので、差は0です。したがって $F = 0$ です。
]

#theorem(title: [球殻の定理])[
  一様な薄い球殻（半径 $a$、質量 $M$）は、中心から距離 $r$ にある質量 $m$ の物体に
  - 殻の外（$r > a$）なら、全質量が中心に集まった1つの質点と同じ力 $G M m \/ r^2$（中心の向き）をおよぼします。
  - 殻の中（$r < a$）なら、どこにあっても力をおよぼしません。
  これを#strong[球殻の定理]（shell theorem）と呼びます。
]

#misread[
  「球殻の中の物体は、近いほうの殻の壁に強く引かれる」は誤りです。物体を頂点にして、反対の2つの向きに同じだけ開いた細い円すいを考えます。

  円すいが近い側の壁から切り取る部分は、1 m² あたりの引く力は強いのですが、面積は距離の2乗に比例して小さくなります（壁の傾きは両側で同じです）。

  遠い側の部分は、力は弱いのですが、面積が大きくなります。距離の2乗に反比例する力では、この2つがちょうど打ち消し合い、合力は0になります。
]

#part[球の形をした物体]

密度が中心からの距離だけで決まる球（地球や太陽をよく近似します）は、薄い球殻を何枚も重ねたものとみなせます。

球の外の点では、どの殻も「中心に集まった質点」と同じ力をおよぼすので、球全体も、全質量が中心に集まった質点と同じ力をおよぼします。

地表のりんごに対して、地球を中心の1点とみてよいのは、このためです。

#example("read-2",title: [地球の質量をはかる])[
  地表での重力の加速度 $g = 9.8 space "m/s"^2$ と、地球の半径 $R = 6.37 times 10^6$~m から、地球の質量 $M$ を求めます。地表の物体（質量 $m$）が受ける力は、球殻の定理から $G M m \/ R^2$ で、これが重力 $m g$ に等しいので
  $ M = (g R^2) / G = (9.8 times (6.37 times 10^6)^2) / (6.67 times 10^(-11)) approx 6.0 times 10^24 "kg" $
  です。体積 $(4 \/ 3) pi R^3 approx 1.08 times 10^21$~m³ で割ると、平均の密度は約 $5.5 times 10^3 space "kg/m"^3$ で、地表の岩石（約 $3 times 10^3 space "kg/m"^3$）より大きいことがわかります。

  地球の中心部には、密度の大きいものが詰まっています。
]

#example("read-3",title: [月が落ちる加速度])[
  月は地球の中心から約 $r = 3.84 times 10^8$~m（地球の半径の約60倍）のところを、周期 $T = 27.3$~日 $approx 2.36 times 10^6$~s で、ほぼ円を描いて回っています。円運動の加速度は中心向きで、大きさは
  $ r omega^2 = r ((2 pi) / T)^2 = 3.84 times 10^8 times ((2 pi) / (2.36 times 10^6))^2 approx 2.72 times 10^(-3) space "m/s"^2 $
  です。いっぽう、万有引力が距離の2乗に反比例するなら、地球の中心から60倍の距離での加速度は $g \/ 60^2 = 9.8 \/ 3600 approx 2.72 times 10^(-3) space "m/s"^2$ です。

  2つが一致することは、りんごを落とす力と月を回らせる力が同じ1つの力であることの、大事な証拠になります。
]

球の中の点ではどうなるでしょうか。中心から $r$ の点では、それより外側の殻は、球殻の定理から力をおよぼしません。

内側の半径 $r$ の球だけが、中心に集まった質点として力をおよぼします。一様な球（半径 $R$、質量 $M$）なら、内側の球の質量は $M r^3 \/ R^3$ なので、力の大きさは次のとおりです。
$ F = (G m) / r^2 times (M r^3) / R^3 = (G M m) / R^3 r $
球の中では、力は中心からの距離 $r$ に比例します（図1.3）。

#zu("1.3", fig13, [一様な球（半径 $R$）が中心から $r$ の点におよぼす力の大きさ（表面での値 $F_R$ を1とする）。球の中では $r$ に比例し、球の外では $r^2$ に反比例する。])

#stuck[
  #qa(
    [ステップ2で、輪の力のうち P と O を結ぶ向きに垂直な成分が打ち消し合うのは、なぜですか。],
    [輪は $z$ 軸のまわりで回しても同じ形なので、輪の上の点 Q と、$z$ 軸について反対側の点 Q′ は、P からの距離が同じです。2つの点の小さな部分がおよぼす力は、大きさが同じで、$z$ 軸に垂直な成分が逆向きです。輪をこのような点の組に分けると、垂直な成分はすべて打ち消し合います。],
  )
]

#summary[万有引力は、大きさ $G m_1 m_2 \/ r^2$ の引力です。\ 一様な球殻は、外には中心の質点と同じ力を、中には0の力をおよぼします。]

#exercise("E1-0", [半径が2倍の惑星],kind:[例題])[
一様な密度の球形の惑星が2つあります。密度は同じで、B の半径は A の2倍です。自転を無視すると、B の表面での重力加速度は A の何倍ですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　太陽の質量は $2.0 times 10^30$~kg、地球の質量は $6.0 times 10^24$~kg、太陽と地球の距離は $1.5 times 10^11$~m です。太陽の中心を原点、地球の位置ベクトルを $bold(r)$ として、地球が受ける力をベクトルで書き、その大きさを求めなさい。],
    [(2)　地球が太陽のまわりを等速円運動しているとみなして、(1) の力から地球の公転の速さを求めなさい。],
  )
]

#exercise("s1.2", [1.2])[
  月の半径は $1.74 times 10^6$~m、質量は $7.35 times 10^22$~kg です。月の表面での重力の加速度を求め、地表の $g = 9.8 space "m/s"^2$ の何倍かを答えなさい。
]

#exercise("s1.3", [1.3])[
  半径 $a$、質量 $M$ の一様な細い輪の中心を通り、輪の面に垂直な直線を考えます。この直線の上で、輪の中心から距離 $z$ の点にある質量 $m$ の物体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　輪がこの物体におよぼす力の大きさが $G M m z \/ (a^2 + z^2)^(3 \/ 2)$ で、向きが輪の中心の向きであることを示しなさい。],
    [(2)　$z$ が $a$ よりずっと大きいとき、(1) の力が $G M m \/ z^2$ に近づくことを確かめなさい。],
  )
]

#exercise("s1.4", [1.4])[
  地球を、半径 $R = 6.37 times 10^6$~m の一様な球とします。地球の中心を通って反対側までつながる、まっすぐな細いトンネルを考えます（空気の抵抗や摩擦は無視します）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　トンネルの中で、中心から $x$（中心をはさんで負にもとる）の位置にある質量 $m$ の物体の運動方程式が、$m x'' = -(m g \/ R) x$ になることを示しなさい（$g = G M \/ R^2$）。],
    [(2)　トンネルの入り口から静かに物体をはなすと、反対側の出口に着くまでにかかる時間はいくらですか（$g = 9.8 space "m/s"^2$）。],
  )
]

#deepdive[
  球殻の定理は、力が距離の2乗に反比例するときだけ成り立ちます。ステップ4で、近い壁と遠い壁の効果がちょうど打ち消し合ったのは、力が $1 \/ ell^2$ だからでした。

  同じことは、ポテンシャルを足し合わせる道でも示せます（第2節の確認問題）。また、この定理は「閉じた面を出ていく力の線の量」で考えると見通しよく理解でき、電荷の作る電場にもそのまま使えます（第15巻第4節「ガウスの定理」、第17巻第5節「ガウスの法則の使い方」）。

  地球は少しつぶれた形をしているので、厳密には球ではなく、人工衛星の軌道にはそのずれの影響が現れます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([万有引力の法則をベクトルの形で書き、地表の重力や月の運動と結びつけられる], [法則「万有引力の法則」、図1.1、式を読む、#study-ref("read-1")[解説例「2人のあいだの引力」]、#study-ref("read-2")[解説例「地球の質量をはかる」]、#study-ref("read-3")[解説例「月が落ちる加速度」]、確認問題1.1・1.2]),
  ([球殻を細い輪に分けて積分し、球殻の定理を導ける], [ステップ1〜4、図1.2、定理「球殻の定理」、よくある誤解、手が止まりやすいところ、確認問題1.3]),
  ([球の形をした物体が、外や中の点におよぼす力を求められる], [球の形をした物体の段落、図1.3、確認問題1.4]),
)

#nextsec([第2節　重力ポテンシャル])[
  万有引力は、中心の向きを向き、大きさが距離の2乗に反比例する力です。第4巻第10節の解説例「重力、ばね、逆2乗の力のポテンシャルエネルギー」で見たように、このような力は保存力で、ポテンシャルエネルギーで表せます。

  次の節では、万有引力のポテンシャルエネルギーを求め、地球から飛び出すのに必要な速さを計算します。
]
]
