#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1(a)：z 軸の上の線分（z1 から z2）と、距離 s の点 P。図の右 = x、上 = z、紙面の表から裏 = y。
// P での磁場は e_y の向き（紙面の表から裏、⊗）。α は P から垂線の足 O への向きから測り、上が正（図では α1 < 0）。
#let fig41a = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let s = 1.9
  let z1 = -0.9
  let z2 = 1.3
  let zp = 0.75
  line((0, z1 - 0.35), (0, z1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, z2), (0, z2 + 0.3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, z1), (0, z2), stroke: (paint: c.ink, thickness: 1.6pt))
  circle((0, z1), radius: 0.035, fill: c.ink, stroke: none)
  circle((0, z2), radius: 0.035, fill: c.ink, stroke: none)
  content((-0.1, z2), anchor: "east", lab(size: 8pt)[$z_2$])
  content((-0.1, z1), anchor: "east", lab(size: 8pt)[$z_1$])
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[O])
  arr((0.16, -0.68), (0.16, -0.22), color: c.orange, w: 0.9pt)
  content((0.22, -0.45), anchor: "west", lab(fill: c.orange)[$I$])
  // 小さな部分
  line((0, zp - 0.09), (0, zp + 0.09), stroke: (paint: c.orange, thickness: 3pt))
  content((-0.1, zp), anchor: "east", lab(size: 8pt, fill: c.orange)[$dif z'$])
  // 垂線と、端への線
  line((0, 0), (s, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.62, -0.06), anchor: "north", lab(size: 8pt)[$s$])
  line((s, 0), (0, z2), stroke: (paint: c.sub, thickness: 0.4pt))
  line((s, 0), (0, z1), stroke: (paint: c.sub, thickness: 0.4pt))
  arr((0.04, zp - 0.02), (s - 0.1, 0.05), color: c.blue, w: 0.8pt)
  content((0.5, 0.24), box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[$bold(r) - bold(r)'$]))
  let a2 = calc.atan(z2 / s)
  let a1 = calc.atan(z1 / s)
  arc((s, 0), start: 180deg - a2, stop: 180deg, radius: 0.62, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  arc((s, 0), start: 180deg, stop: 180deg - a1, radius: 0.48, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((s - 0.68, 0.14), anchor: "east", lab(size: 8pt)[$alpha_2$])
  content((s - 0.62, -0.16), anchor: "east", lab(size: 8pt)[$alpha_1$])
  // P と磁場（⊗）
  circle((s, 0), radius: 0.1, fill: white, stroke: (paint: c.green, thickness: 0.9pt))
  line((s - 0.065, -0.065), (s + 0.065, 0.065), stroke: (paint: c.green, thickness: 0.9pt))
  line((s - 0.065, 0.065), (s + 0.065, -0.065), stroke: (paint: c.green, thickness: 0.9pt))
  content((s + 0.15, 0), anchor: "west", lab(size: 8pt)[P])
})
// 図4.1(b)：紙面の裏から表へ流れる電流（⊙）のまわりの磁場。上から見て反時計回り。
#let fig41b = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  for r in (0.55, 1.0) {
    circle((0, 0), radius: r, stroke: (paint: c.green, thickness: 0.7pt))
    for a in (0deg, 120deg, 240deg) {
      arc((0, 0), start: a + 30deg, stop: a + 50deg, radius: r, anchor: "origin", stroke: (paint: c.green, thickness: 0.7pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
    }
  }
  circle((0, 0), radius: 0.12, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle((0, 0), radius: 0.035, fill: c.orange, stroke: none)
  content((0.18, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$I$])
  content((0.78, 0.78), anchor: "south-west", lab(fill: c.green)[$bold(B)$])
})

#opener(no: 4, title: [ビオ-サバールの法則], subtitle: [電流の小さな部分がつくる磁場を、足し合わせる])

#goals(time: [70〜90分],
  [電流の小さな部分がつくる磁場を表す#strong[ビオ-サバールの法則]を書き、磁場の向きと大きさの特徴を説明できる],
  [まっすぐな導線（線分）がつくる磁場を積分で求め、無限に長い導線では $mu_0 I \/ (2 pi s)$ になることを導ける],
  [直線電流の磁場の向きを右ねじの関係で言え、平行な2本の導線が及ぼし合う力を求められる],
)

#prereq[第1・3節（電流密度、電流にはたらく力）、第17巻第2・3節（電場の重ね合わせ、線電荷の電場）、第4巻第3節（外積）、第5巻第7節（円筒座標）、第16巻第5節（円筒座標の単位ベクトル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2・3節では、磁場があるとして、それが電荷や電流に及ぼす力を調べました。では、磁場は何がつくるのでしょうか。

電流の流れる導線のそばで方位磁針がふれることから、電流が磁場をつくることがわかります。この節では、電流の小さな部分がつくる磁場を表す法則を学び、まっすぐな導線のまわりの磁場を求めます。

静電場をクーロンの法則の重ね合わせで求めたのと同じように、次の節からの磁場の計算は、すべてこの法則から始まります。

#recall(src: [第1・3節、第17巻第2・3節、第4巻第3節、第5巻第7節、第16巻第5節])[
  - 電場の重ね合わせ（第17巻第2節）：電荷密度 $rho$ の電荷が、点 $bold(r)$ につくる電場は $bold(E)(bold(r)) = 1 \/ (4 pi epsilon_0) integral rho(bold(r)') (bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3 dif V'$ です。$bold(r)'$ は電荷の位置で、積分は電荷のある範囲で行います。
  - 外積（第4巻第3節）：$bold(a) times bold(b)$ は、$bold(a)$ と $bold(b)$ の両方に垂直です。向きは、$bold(a)$ から $bold(b)$ へ右ねじを回すとねじが進む向きで、大きさは $a b sin theta$ です。成分では
    $ bold(a) times bold(b) = (a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x) $
    です。
  - 線電荷の積分（第17巻第3節）：$z' = s tan alpha$ とおくと
    $ (dif z') / (s^2 + z'^2)^(3\/2) = (cos alpha) / s^2 dif alpha $
    です。
  - 円筒座標（第5巻第7節、第16巻第5節）：点の位置を、$z$ 軸からの距離 $s$、方位角 $phi$、高さ $z$ で表します。方位角が増える向きの単位ベクトルは、第16巻で $hat(bold(phi))$ と書いた $(-sin phi, cos phi, 0)$ です。この巻では、これを $bold(e)_phi$ と書き、$s$ が増える向き（軸から遠ざかる向き）の $hat(bold(s))$ を $bold(e)_s$ と書きます。
  - 電流の小さな部分（第1・3節）：細い導線の長さ $dif l$ の部分では、電流密度と体積の積が $bold(J) dif V = I dif bold(l)$ になります。
]

#part[ビオ-サバールの法則]

#step(1, [電流の小さな部分がつくる磁場])[
  電流が磁場をつくることは、1820年にエルステッドが、電流の流れる導線のそばで方位磁針がふれることから見つけました。

  同じ年に、ビオとサバールが、長い導線のまわりの磁場の大きさを測り、それをもとに、電流の小さな部分がつくる磁場を表す次の式がまとめられました。

  定常電流（第1節）の流れる細い導線を、小さな部分に分けます。点 $bold(r)'$ にある部分の、電流の向きを向き、長さが $dif l'$ のベクトルを $dif bold(l)'$ と書きます。

  調べる点 $bold(r)$ と区別するため、電流の側の量にはダッシュをつけます。
]

#theorem(title: [定理　ビオ-サバールの法則])[
  電流 $I$ の小さな部分 $dif bold(l)'$（位置 $bold(r)'$）は、点 $bold(r)$ に
  $ dif bold(B)(bold(r)) = mu_0 / (4 pi) (I dif bold(l)' times (bold(r) - bold(r)')) / abs(bold(r) - bold(r)')^3 $
  の磁場をつくります。導線全体の磁場は、これを導線にそって足し合わせたものです。電流が体積に広がっているときは、$I dif bold(l)'$ を $bold(J)(bold(r)') dif V'$ に置きかえて
  $ bold(B)(bold(r)) = mu_0 / (4 pi) integral (bold(J)(bold(r)') times (bold(r) - bold(r)')) / abs(bold(r) - bold(r)')^3 dif V' $
  です。これを#strong[ビオ-サバールの法則]（Biot-Savart law）と呼びます。

  $mu_0$ は#strong[真空の透磁率]（permeability of vacuum）と呼ばれる定数で、値は
  $ mu_0 = 1.257 times 10^(-6) space "N/A"^2 $
  です。
]

$mu_0 \/ (4 pi)$ は $1.000 times 10^(-7) space "N/A"^2$ にきわめて近く、計算では $mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$ としてかまいません。2019年に単位の決め方が見直されるまでは、$mu_0 = 4 pi times 10^(-7) space "N/A"^2$ がちょうど成り立つように、アンペアを決めていました（下の#study-ref("read-8")[解説例「平行な2本の導線が及ぼし合う力」]）。

#readeq[
  - #strong[意味]：小さな部分がつくる磁場は、電流の向き $dif bold(l)'$ と、その部分から調べる点へ向かう向き $bold(r) - bold(r)'$ の両方に垂直です。大きさは、2つの向きのなす角を $chi$、距離を $ell = abs(bold(r) - bold(r)')$ として $(mu_0 \/ 4 pi) I dif l' sin chi \/ ell^2$ で、電流の向きの延長線の上（$sin chi = 0$）では0です。
  - #strong[符号]：電流の向きを逆にすると、磁場も逆向きになります。
  - #strong[比べる]：電場の重ね合わせの式の $rho dif V'$ を $bold(J) dif V'$ に、ふつうの積を外積にした形です。どちらも距離の2乗に反比例し、重ね合わせが成り立ちます。
  - #strong[単位]：$"N/A"^2 times "A" times "m"\/"m"^2 = "N/(A" dot "m)" = "T"$ です。
]

#part[まっすぐな導線がつくる磁場]

#step(2, [小さな部分の磁場を書く])[
  $z$ 軸にそってまっすぐな導線を置き、$+z$ の向きに電流 $I$ を流します。導線の $z = z_1$ から $z = z_2$ までの部分（$z_1 < z_2$）がつくる磁場を、導線から距離 $s$ の点 P で求めます。

  $z$ の原点を、P から導線におろした垂線の足にとり、P を $(s, 0, 0)$ とします（図4.1(a)）。

  高さ $z'$ の小さな部分は、$bold(r)' = (0, 0, z')$、$dif bold(l)' = (0, 0, dif z')$ で、$bold(r) - bold(r)' = (s, 0, -z')$ です。外積は、成分の式から
  $ dif bold(l)' times (bold(r) - bold(r)') = (0 dot (-z') - upright(d) z' dot 0, thin dif z' dot s - 0 dot (-z'), thin 0 dot 0 - 0 dot s) = (0, s dif z', 0) $
  です。$abs(bold(r) - bold(r)')^3 = (s^2 + z'^2)^(3\/2)$ なので
  $ dif bold(B) = (mu_0 I) / (4 pi) (s dif z') / (s^2 + z'^2)^(3\/2) bold(e)_y $
  です。どの部分の磁場も、同じ $bold(e)_y$ の向きを向きます。
]

#step(3, [足し合わせる])[
  向きがそろっているので、大きさを足せば済みます。
  $ bold(B) = (mu_0 I s) / (4 pi) integral_(z_1)^(z_2) (dif z') / (s^2 + z'^2)^(3\/2) bold(e)_y $
  $z' = s tan alpha$ とおくと、$dif z' \/ (s^2 + z'^2)^(3\/2) = (cos alpha \/ s^2) dif alpha$ です。$alpha$ は、P から垂線の足 O へ向かう線と、P から導線の上の点へ向かう線のなす角で、点が O より上（$z' > 0$）なら正、下なら負です。

  両端に対応する角を $alpha_1$、$alpha_2$（$tan alpha_i = z_i \/ s$）とすると
  $ bold(B) = (mu_0 I s) / (4 pi) times 1 / s^2 integral_(alpha_1)^(alpha_2) cos alpha dif alpha thin bold(e)_y = (mu_0 I) / (4 pi s) (sin alpha_2 - sin alpha_1) bold(e)_y $
  です。$sin alpha_i = z_i \/ sqrt(s^2 + z_i^2)$ なので、角を使わずに書くと
  $ B = (mu_0 I) / (4 pi s) (z_2 / sqrt(s^2 + z_2^2) - z_1 / sqrt(s^2 + z_1^2)) $
  です。
]

#zu("4.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
    fig41a, fig41b,
    [(a) 線分がつくる磁場], [(b) 無限に長い導線のまわりの磁場],
  )
}, [(a) $z$ 軸の上の線分（$z_1$ から $z_2$）が、距離 $s$ の点 P につくる磁場。小さな部分 $dif z'$ の磁場は、$dif bold(l)'$ と $bold(r) - bold(r)'$ の両方に垂直な、紙面の表から裏への向き（$times.o$）を向く。角 $alpha$ は垂線から測り、上が正（図では $alpha_1 < 0$）。(b) 紙面の裏から表へ流れる電流（$dot.o$）のまわりの磁場は、導線を囲む円にそい、反時計回り。])

#step(4, [無限に長い導線])[
  $z_1 -> -infinity$、$z_2 -> infinity$ とすると、$alpha_1 -> -pi \/ 2$、$alpha_2 -> pi \/ 2$ で、$sin alpha_2 - sin alpha_1 -> 2$ です。P の位置は、導線を軸にして回しても、導線にそってずらしても、同じ計算になります。

  P が方位角 $phi$ の位置にあるとき、$bold(e)_y$ の役をするのは $bold(e)_phi$ なので
  $ bold(B) = (mu_0 I) / (2 pi s) bold(e)_phi $
  です。磁場は、導線を軸とする円にそって回り、大きさは導線からの距離に反比例します。向きは、右ねじを電流の向きに進めるときに、ねじを回す向きです（図4.1(b)）。

  1.0 A の電流から 1.0 cm の点では、$B = 2.0 times 10^(-7) times 1.0 \/ 0.010 = 2.0 times 10^(-5)$~T で、地磁気（およそ $5 times 10^(-5)$~T）の半分ほどです。
]

#readeq[
  - #strong[符号]：電流が $-z$ の向きなら、磁場は $-bold(e)_phi$ の向き（上から見て時計回り）です。
  - #strong[単位]：$"N/A"^2 times "A/m" = "N/(A" dot "m)" = "T"$ です。
  - #strong[確かめ]：高校で学んだ直線電流の磁場と、大きさ（距離に反比例）も向き（右ねじの法則）も一致します。
]

#example("read-8",title: [平行な2本の導線が及ぼし合う力])[
  距離 $d$ だけ離れた平行な2本の長い導線に、電流 $I_1$、$I_2$ を同じ向きに流します。導線1を $z$ 軸に、導線2を $x = d$ の位置に置くと、導線2の場所で導線1がつくる磁場は、ステップ4から $(mu_0 I_1 \/ (2 pi d)) bold(e)_y$ です。

  導線2の長さ $L$ の部分にはたらく力は、第3節の $I bold(L) times bold(B)$ から
  $ bold(F) = I_2 L bold(e)_z times (mu_0 I_1) / (2 pi d) bold(e)_y = -(mu_0 I_1 I_2 L) / (2 pi d) bold(e)_x $
  で、導線1へ向かう向きです。同じ向きの電流は引き合い、逆向きの電流は反発します。1 m 離れた導線に 1 A ずつ流すと、長さ 1 m あたりの力は $2 times 10^(-7)$~N です。

  2019年までは、この力が $2 times 10^(-7)$~N になる電流を 1 A と決めていました。
]

#misread[
  「電流の小さな部分がつくる磁場は、その部分から調べる点へ向かう向きを向く（クーロンの法則と同じ）」は誤りです。

  磁場は、電流の向きとも、調べる点へ向かう向きとも垂直です。導線の延長線の上では、$dif bold(l)'$ と $bold(r) - bold(r)'$ が平行で外積が0なので、その部分は磁場をつくりません。
]

#stuck[
  #qa(
    [ステップ2で、P を $(s, 0, 0)$ にとってよいのはなぜですか。],
    [導線は $z$ 軸にそってまっすぐなので、座標を $z$ 軸のまわりに回しても、導線は同じ位置にあります。そこで、P が $x$ 軸の正の側にくるように回せます。さらに、$z$ の原点を P の高さにとれば、P は $(s, 0, 0)$ です。このとき導線の両端の位置は、P の高さから測った $z_1$、$z_2$ で表されます。回したので、磁場の向き $bold(e)_y$ は、もとの座標では P での $bold(e)_phi$ です。],
  )
]

#summary[電流の小さな部分の磁場は、電流の向きと、調べる点への向きの両方に垂直です。\ 無限に長い直線電流の磁場は、導線を囲む向きで、大きさ $mu_0 I \/ (2 pi s)$ です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  1辺 $a$ の正方形の導線に、電流 $I$ を流します。数値には $mu_0 approx 4pi times 10^(-7)$~N/A² を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正方形の中心の磁場の大きさを求めなさい。],
    [(2)　$a = 10$~cm、$I = 1.0$~A のときの値を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z$ 軸の $z>=0$ に沿う導線に、$+z$ 向きに電流 $I$ が流れています。回路のうちこの半直線だけが点 $(s,0,0)$（$s>0$）につくる磁場の大きさと向きを求めなさい。],
    [(2)　長い導線を原点で直角に折り曲げ、$x$ 軸にそって $x = -infinity$ から原点まで、そこから $y$ 軸にそって $y = +infinity$ まで、電流 $I$ を流します。点 $(0, -a, 0)$（$a > 0$）の磁場の大きさと向きを求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  南北に水平に張った長い導線の 5.0 cm 真下に方位磁針を置き、導線に北向きに 10 A の電流を流します。

  地磁気の水平成分は北向きで $3.0 times 10^(-5)$~T とし、方位磁針の針（N極）は、そこでの磁場の水平成分の向きを指すとします。数値には $mu_0 approx 4pi times 10^(-7)$~N/A² を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電流が方位磁針の位置につくる磁場の大きさと向きを求めなさい。],
    [(2)　方位磁針の針は、北からどちらへ何度ふれますか。],
    [(3)　方位磁針を取り除き、同じ位置に、北向きに 5.0 A の電流を流す長い導線を、上の導線と平行に張ります。この導線の長さ 1.0 m の部分が、上の導線の電流から受ける力の大きさと向きを求めなさい。],
  )
]

#deepdive[
  電流の小さな部分の磁場 $dif bold(B)$ だけを取り出して測ることはできません。定常電流は閉じた道を流れるので（第1節）、ビオ-サバールの法則が実験で確かめられるのは、閉じた導線全体の磁場としてです。

  また、1つの点電荷 $q$ が速度 $bold(v)$ で動くとき、$I dif bold(l)'$ を $q bold(v)$ に置きかえた式は、$v$ が光の速さよりずっと小さいときにだけ使える近似です。

  磁場が伝わるのに時間がかかることを取り入れた式は、第28巻（遅延ポテンシャル）で扱います。2019年からは、電気素量 $e$ の値を $1.602176634 times 10^(-19)$~C とちょうど決めて、そこからアンペアを決めています。

  そのため $mu_0$ は測って決める量になりました。値が $4 pi times 10^(-7) space "N/A"^2$ にきわめて近いのは、$e$ などの値を、前の決め方とつながるように選んだからです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ビオ-サバールの法則を書き、磁場の向きと大きさの特徴を説明できる], [ステップ1、定理、式を読む、よくある誤解、確認問題4.2(2)]),
  ([線分と無限に長い導線がつくる磁場を、積分で求められる], [ステップ2〜4、図4.1、手が止まりやすいところ、確認問題4.1・4.2]),
  ([直線電流の磁場の向きを言え、平行な導線の力を求められる], [ステップ4、#study-ref("read-8")[解説例「平行な2本の導線が及ぼし合う力」]、確認問題4.3]),
)

#nextsec([第5節　磁場の計算])[
  次の節では、ビオ-サバールの法則を、円い導線（円電流）と、導線を密に巻いたコイル（ソレノイド）に使います。ソレノイドの中には、一様な磁場ができることがわかります。
]
]
