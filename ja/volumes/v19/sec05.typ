#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 流線のデータは checks/fig_fieldlines.py でつくる（磁束関数 ψ = s A_φ の等高線）。
#let fl = json("fieldlines.json")

// 電流の断面の印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.08, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.08, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}

// ── 図 ─────────────────────────────────────────────
// 図5.1(a)：円電流（斜めから見た円）と軸の上の点 P。右の部分と左の部分がつくる磁場は、軸に垂直な成分が打ち消し合う。
// z 軸の正の側から見て反時計回りの電流：手前（下）で右へ、奥（上）で左へ。右の部分の磁場は (z, R) の向き（右上）。
#let fig51a = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let R = 1.1
  let zp = 1.5
  line((0, -0.6), (0, 2.45), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 2.45), anchor: "west", lab(size: 8pt)[$z$])
  circle((0, 0), radius: (R, 0.33), stroke: (paint: c.orange, thickness: 1.2pt))
  arc((0, 0), start: -102deg, stop: -78deg, radius: (R, 0.33), anchor: "origin", stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  arc((0, 0), start: 78deg, stop: 102deg, radius: (R, 0.33), anchor: "origin", stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((0.1, -0.4), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$I$])
  line((0, 0), (R, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  content((R / 2, 0.02), anchor: "south", lab(size: 8pt)[$R$])
  circle((R, 0), radius: 0.045, fill: c.orange, stroke: none)
  circle((-R, 0), radius: 0.045, fill: c.orange, stroke: none)
  line((R, 0), (0, zp), stroke: (paint: c.sub, thickness: 0.4pt))
  line((-R, 0), (0, zp), stroke: (paint: c.sub, thickness: 0.4pt))
  circle((0, zp), radius: 0.04, fill: c.ink, stroke: none)
  content((-0.1, zp - 0.05), anchor: "east", lab(size: 8pt)[P])
  let k = 0.6 / calc.sqrt(zp * zp + R * R)
  let t1 = (zp * k, zp + R * k)
  let t2 = (-zp * k, zp + R * k)
  arr((0, zp), t1, color: c.green, w: 0.7pt)
  arr((0, zp), t2, color: c.green, w: 0.7pt)
  line(t1, (0, zp + 2 * R * k), stroke: (paint: c.green, thickness: 0.4pt, dash: "dashed"))
  line(t2, (0, zp + 2 * R * k), stroke: (paint: c.green, thickness: 0.4pt, dash: "dashed"))
  arr((0, zp), (0, zp + 2 * R * k), color: c.green, w: 1.2pt)
  content((t1.at(0) + 0.05, t1.at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$dif bold(B)$])
})
// 図5.1(b)：円電流のまわりの磁場の流線（軸を含む平面）。右で電流は表から裏（⊗）、左で裏から表（⊙）。
#let fig51b = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  line((0, -2.0), (0, 2.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  for ln in fl.loop.lines {
    line(..ln, stroke: (paint: c.green, thickness: 0.6pt))
  }
  for (x, y, dx, dy) in fl.loop.arrows.filter(a => calc.abs(a.at(0)) < 0.8 or calc.abs(a.at(0)) > 1) {
    arr((x - 0.07 * dx, y - 0.07 * dy), (x + 0.07 * dx, y + 0.07 * dy), color: c.green, w: 0.6pt, s: 0.5)
  }
  line((-1, 0), (1, 0), stroke: (paint: c.orange, thickness: 0.4pt, dash: "dotted"))
  otimes((1, 0), r: 0.1)
  odot((-1, 0), r: 0.1)
})
// 図5.2(a)：ソレノイドを、軸にそって並んだ円電流とみる。z' と z' + dz' のあいだは電流 n I dz' の円電流。
#let fig52a = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let R = 0.5
  rect((-R, -0.53), (R, -0.37), fill: c.orange.lighten(65%), stroke: none)
  line((-R, -1.2), (-R, 1.2), stroke: (paint: c.sub, thickness: 0.4pt))
  line((R, -1.2), (R, 1.2), stroke: (paint: c.sub, thickness: 0.4pt))
  for k in range(8) {
    let zk = -1.05 + 0.3 * k
    odot((-R, zk), r: 0.075)
    otimes((R, zk), r: 0.075)
  }
  line((0, -1.6), (0, 1.65), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 1.62), anchor: "west", lab(size: 8pt)[$z$])
  for zz in (-1.2, 1.2) {
    line((-0.85, zz), (0.85, zz), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  content((-0.9, 1.2), anchor: "east", lab(size: 8pt)[$z_2$])
  content((-0.9, -1.2), anchor: "east", lab(size: 8pt)[$z_1$])
  content((0.65, -0.45), anchor: "west", lab(size: 8pt, fill: c.orange)[$dif z'$])
  circle((0, 0.35), radius: 0.04, fill: c.ink, stroke: none)
  content((0.07, 0.42), anchor: "south-west", box(fill: white, inset: 0.5pt, lab(size: 8pt)[P]))
})
// 図5.2(b)：ソレノイドの磁場の流線（巻き線を連続した電流の面とみなして計算）。
#let fig52b = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let R = fl.solenoid.R
  let h = fl.solenoid.half
  line((0, -2.0), (0, 2.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  for ln in fl.solenoid.lines {
    line(..ln, stroke: (paint: c.green, thickness: 0.6pt))
  }
  for (x, y, dx, dy) in fl.solenoid.arrows {
    arr((x - 0.07 * dx, y - 0.07 * dy), (x + 0.07 * dx, y + 0.07 * dy), color: c.green, w: 0.6pt, s: 0.5)
  }
  for k in range(8) {
    let zk = -h + (k + 0.5) * (2 * h / 8)
    odot((-R, zk), r: 0.075)
    otimes((R, zk), r: 0.075)
  }
})

#opener(no: 5, title: [磁場の計算], subtitle: [円電流とソレノイドの磁場を、ビオ-サバールの法則で求める])

#goals(time: [70〜90分],
  [円電流の軸の上の磁場を、打ち消し合う成分を見分けてから、ビオ-サバールの法則の積分で求められる],
  [円電流の中心の磁場 $mu_0 I \/ (2 R)$ と、遠くの軸の上で距離の3乗に反比例して弱まることを導ける],
  [ソレノイドを円電流の重ね合わせとみて軸の上の磁場を求め、長いソレノイドの中では $mu_0 n I$、端では半分になることを導ける],
)

#prereq[第4節（ビオ-サバールの法則、線分の磁場の積分）、第17巻第3節（円輪の電場）、第17巻第10節（電気双極子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

磁場を思いどおりにつくりたいとき、いちばんよく使うのは、導線を円く巻いたコイルです。小さなコイルは、電流計やモーターの部品になり、長く巻いたコイル（ソレノイド）の中には、そろった強さの磁場ができます。

病院の MRI も、大きなソレノイドの中の磁場を使っています。この節では、ビオ-サバールの法則で、円い導線（円電流）とソレノイドの軸の上の磁場を求めます。

円電流の遠くの磁場は、第10節の磁気双極子への入り口になります。

#recall(src: [第4節、第17巻第3・10節])[
  - ビオ-サバールの法則（第4節）：電流 $I$ の小さな部分 $dif bold(l)'$（位置 $bold(r)'$）が点 $bold(r)$ につくる磁場は $dif bold(B) = (mu_0 \/ 4 pi) I dif bold(l)' times (bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3$ です。
  - 円輪の電場（第17巻第3節）：一様に帯電した円輪の軸の上では、どの部分も同じ距離にあり、向かい合う2つの部分の電場は、軸に垂直な成分が打ち消し合います。
  - 線分の磁場の積分（第4節ステップ3）：
    $ integral_(u_1)^(u_2) (dif u) / (s^2 + u^2)^(3\/2) = 1 / s^2 (u_2 / sqrt(s^2 + u_2^2) - u_1 / sqrt(s^2 + u_1^2)) $
  - 電気双極子（第17巻第10節）：双極子モーメント $p$ の双極子の軸の上、遠く離れた距離 $r$ の点の電場の大きさは $2 p \/ (4 pi epsilon_0 r^3)$ です。
]

#part[円電流の磁場]

#step(1, [小さな部分の磁場を書く])[
  半径 $R$ の円い導線を $x y$ 平面に置き、中心を原点とします。$z$ 軸の正の側から見て反時計回りに電流 $I$ を流し、軸の上の点 P $= (0, 0, z)$ の磁場を求めます。方位角 $phi'$ の位置の小さな部分は
  $ bold(r)' = (R cos phi', R sin phi', 0), quad dif bold(l)' = (-R sin phi', R cos phi', 0) dif phi' $
  で、その部分から P へ向かうベクトルは
  $ bold(r) - bold(r)' = (-R cos phi', -R sin phi', z) $
  です。どの部分も、P から同じ距離 $sqrt(R^2 + z^2)$ にあります。外積 $dif bold(l)' times (bold(r) - bold(r)')$ は、$R dif phi'$ をくくり出すと、$(-sin phi', cos phi', 0)$ と $bold(r) - bold(r)'$ の外積です。その成分は
  $ x "成分" : & quad cos phi' dot z - 0 dot (-R sin phi') = z cos phi' \
  y "成分" : & quad 0 dot (-R cos phi') - (-sin phi') dot z = z sin phi' \
  z "成分" : & quad (-sin phi')(-R sin phi') - cos phi' dot (-R cos phi') = R $
  なので
  $ dif bold(B) = (mu_0 I) / (4 pi) (R (z cos phi', z sin phi', R)) / (R^2 + z^2)^(3\/2) dif phi' $
  です。
]

#step(2, [足し合わせる])[
  $x$ 成分と $y$ 成分は、$integral_0^(2 pi) cos phi' dif phi' = integral_0^(2 pi) sin phi' dif phi' = 0$ なので、足し合わせると0です。向かい合う部分（$phi'$ と $phi' + pi$）の磁場の、軸に垂直な成分が打ち消し合うからです（図5.1(a)）。

  $z$ 成分は、どの部分でも同じ大きさなので、$integral_0^(2 pi) dif phi' = 2 pi$ をかけて
  $ B_z = (mu_0 I) / (4 pi) (R^2) / (R^2 + z^2)^(3\/2) times 2 pi = (mu_0 I R^2) / (2 (R^2 + z^2)^(3\/2)) $
  です。
]

#theorem(title: [定理　円電流の軸の上の磁場])[
  半径 $R$ の円電流 $I$ は、軸の上の、中心から距離 $z$ の点に
  $ bold(B) = (mu_0 I R^2) / (2 (R^2 + z^2)^(3\/2)) bold(e)_z $
  の磁場をつくります。$bold(e)_z$ は、右手の指を電流の向きに曲げたときに、親指が向く向きです。
]

#readeq[
  - #strong[意味]：軸の上では、磁場は軸の向きを向きます。式は $z$ を $-z$ に変えても変わらず、円の両側で同じ $+z$ の向きです。円輪の電場が、中心の両側で逆向き（円輪から遠ざかる向き）なのとは違います。流線が円の内側をくぐり抜け、外側を回って戻ってくるからです（図5.1(b)）。
  - #strong[単位]：$mu_0 I R^2 \/ R^3 = mu_0 I \/ R$ と同じ単位で、第4節の直線電流の磁場 $mu_0 I \/ (2 pi s)$ と同じく T です。
  - #strong[確かめ]：$phi' = 0$ の部分の磁場の向き $(z, 0, R)$ は、その部分から P へ向かう向き $(-R, 0, z)$ と垂直です（内積 $-z R + R z = 0$）。ビオ-サバールの法則のとおりです。
]

#step(3, [中心の磁場と、遠くの磁場])[
  中心（$z = 0$）では
  $ B = (mu_0 I) / (2 R) $
  です。半径 10 cm の円電流 1.0 A では $B = 4 pi times 10^(-7) times 1.0 \/ 0.20 = 6.3 times 10^(-6)$~T です。

  中心から遠く（$abs(z) >> R$）では、分母の $R^2 + z^2$ を $z^2$ とみなせて
  $ B approx (mu_0 I R^2) / (2 abs(z)^3) $
  です。距離の3乗に反比例して弱まり、直線電流（$1 \/ s$）よりずっと速く弱まります。円の面積 $pi R^2$ と電流の積を $m = I pi R^2$ と書くと、$B approx (mu_0 \/ 4 pi) times 2 m \/ abs(z)^3$ です。

  電気双極子の軸の上の電場 $(1 \/ 4 pi epsilon_0) times 2 p \/ r^3$ と同じ形で、$1 \/ epsilon_0$ が $mu_0$ に、$p$ が $m$ に置きかわっています。

  この似かたは偶然ではなく、第10節で、小さな円電流を「磁気双極子」として調べます。
]

#zu("5.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
    fig51a, fig51b,
    [(a) 軸の上の点 P の磁場], [(b) 円電流のまわりの磁場の流線],
  )
}, [(a) 右の部分がつくる磁場（右上向き）と、向かい合う左の部分がつくる磁場（左上向き）は、軸に垂直な成分が打ち消し合い、軸の向きの成分（太い矢印）だけが残る。(b) 軸を含む平面での流線。左右の印は、円い導線がこの平面を横切るところで、電流は右で紙面の表から裏（$times.o$）、左で裏から表（$dot.o$）。流線は導線を囲んで閉じ、円の内側では上向き。])

#part[ソレノイドの磁場]

#step(4, [円電流を並べる])[
  導線を、半径 $R$ の円筒に、らせんの形に密に巻いたものを#strong[ソレノイド]（solenoid）と呼びます。

  $z = z_1$ から $z_2$ まで、長さあたり $n$ 回の割合で巻き、電流 $I$ を流します。密に巻いてあれば、ソレノイドは、軸にそって並んだ円電流の集まりとみなせます。

  $z'$ と $z' + dif z'$ のあいだには $n dif z'$ 回の巻き線があり、まとめて電流 $n I dif z'$ の円電流です（図5.2(a)）。

  軸の上の点 P $= (0, 0, z)$ に、この円電流がつくる磁場は、定理で $I$ を $n I dif z'$ に、P までの軸の向きの距離を $z - z'$ に置きかえて
  $ dif B_z = (mu_0 n I R^2 dif z') / (2 (R^2 + (z' - z)^2)^(3\/2)) $
  です。
]

#step(5, [足し合わせる])[
  どの円電流の磁場も $+z$ の向きなので、大きさを足し合わせます。$u = z' - z$ とおくと $dif u = upright(d) z'$ で、$u$ は $z_1 - z$ から $z_2 - z$ まで動きます。

  第4節ステップ3の積分（$s$ を $R$ とする）を使って
  $ B_z = (mu_0 n I R^2) / 2 integral_(z_1 - z)^(z_2 - z) (dif u) / (R^2 + u^2)^(3\/2) = (mu_0 n I) / 2 ((z_2 - z) / sqrt(R^2 + (z_2 - z)^2) - (z_1 - z) / sqrt(R^2 + (z_1 - z)^2)) $
  です。
]

#readeq[
  - #strong[意味]：P から、上の端の円のふちへ向かう向きが $+z$ となす角を $beta_2$、下の端では $beta_1$ とします。ふちまでの、軸の向きの距離は $z_i - z$、軸に垂直な距離は $R$ なので、かっこの中の2つの項は $cos beta_2$ と $cos beta_1$ で
    $ B_z = (mu_0 n I) / 2 (cos beta_2 - cos beta_1) $
    と書けます。両端が P から遠いほど、$cos beta_2 -> 1$、$cos beta_1 -> -1$ に近づきます。
  - #strong[単位]：$n$ は 1/m なので、$mu_0 n I$ は $mu_0 I \/ R$ と同じ単位（T）です。
]

#step(6, [長いソレノイド])[
  P から両端までが、半径よりずっと遠い（$z_1 -> -infinity$、$z_2 -> infinity$）と、かっこの中は $1 - (-1) = 2$ になり
  $ B = mu_0 n I $
  です。ソレノイドの半径にも、P の位置にもよりません。P が長いソレノイドの端（$z = z_2$、$z_1 -> -infinity$）にあるときは、かっこの中は $0 - (-1) = 1$ で、$B = mu_0 n I \/ 2$ と中の半分です。

  ここでは軸の上だけを計算しました。図5.2(b) の流線を見ると、ソレノイドの中では、軸から離れたところでも流線がほぼ平行に並び、磁場の向きがほぼそろっていることがわかります。

  第8節で、長いソレノイドの中の磁場は、どこでも $mu_0 n I$ で、外では0であることを、アンペールの法則で示します。
]

#zu("5.2", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
    fig52a, fig52b,
    [(a) 円電流の集まりとみる], [(b) ソレノイドの磁場の流線],
  )
}, [(a) 軸を含む平面で切ったソレノイド。左右の印は巻き線の断面（右で紙面の表から裏、左で裏から表）。$z'$ と $z' + dif z'$ のあいだの巻き線（橙）は、電流 $n I dif z'$ の円電流とみなせる。(b) 巻き線を連続した電流の面とみなして計算した流線。中ではほぼ一様で上向き、両端で広がり、外では弱い。])

#example("read-9",title: [実験室のソレノイドと MRI])[
  長さ 50 cm に 1000 回巻いたソレノイド（$n = 2000$ /m）に 2.0 A を流すと、中の磁場は
  $ B = mu_0 n I = 4 pi times 10^(-7) times 2000 times 2.0 approx 5.0 times 10^(-3) "T" $
  で、地磁気の100倍ほどです。病院の MRI で使う 1.5 T をつくるには
  $ n I = B / mu_0 = 1.5 / (4 pi times 10^(-7)) approx 1.2 times 10^6 "A/m" $
  が必要です。1 m あたり 1000 回巻いても、1200 A の電流が要ります。ふつうの銅線では熱が出すぎるので、電気抵抗が0になる超伝導の導線が使われています。
]

#misread[
  「長いソレノイドの端の磁場も、中と同じ $mu_0 n I$」は誤りです。端では、片側の巻き線しかないので、軸の上の磁場は中の半分の $mu_0 n I \/ 2$ です。

  同じ半分のソレノイドを端どうしでつなぐと長いソレノイドになり、つないだところの磁場 $mu_0 n I$ は、2つのソレノイドがそれぞれ作る磁場の和です。対称性から、この2つの磁場は大きさも向きも同じです。

  だから、それぞれの半分が端に作る磁場は $mu_0 n I \/ 2$ です。
]

#stuck[
  #qa(
    [巻き線はらせんなのに、円電流を並べたものとみてよいのはなぜですか。],
    [らせんの巻き線は、1周するごとに、軸の向きに $1 \/ n$ だけ進みます。電流の流れを、円にそう成分と、軸にそう成分に分けると、円にそう成分が、ステップ4の円電流の集まりです。軸にそう成分は、ソレノイドの全長にわたって、電流 $I$ が軸の向きに1本ぶん流れるのと同じです。その磁場は、ソレノイドの外では、軸から距離 $s$ の点でまっすぐな導線の $mu_0 I \/ (2 pi s)$ ほどで、中の $mu_0 n I$ の $1 \/ (2 pi n s)$ 倍です。密に巻くほど（$n$ が大きいほど）、この効果は小さくなります。],
  )
]

#summary[円電流の軸の上の磁場は、中心で $mu_0 I \/ (2 R)$、遠くでは距離の3乗に反比例します。\ 長いソレノイドの中の磁場は $mu_0 n I$ で、端では半分です。]

#exercise("E5-0", [中心で打ち消し合う2つの輪],kind:[例題])[
半径 $a$ と $2a$ の細い円形の導線を、同じ中心で $x y$ 平面に置きます。$z$ 軸の正の側から見て内側は反時計回りに $I>0$、外側は時計回りに $I'>0$ の電流を流します。

中心で磁場が消える $I'$ を求め、$z=a>0$ で軸上の磁場がどちらを向くか確かめてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  半径 $R$ の円い導線2つを、同じ軸の上に距離 $d$ だけ離して平行に置き、同じ向きに電流 $I$ を流します。2つの中心を結ぶ線分の中点を原点にとり、軸を $z$ 軸とします。電流は $z$ 軸の正の側から見て反時計回りです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　軸の上の点 $z$ の磁場 $B(z)$ を書きなさい。$abs(z)$ が $R$ や $d$ よりずっと大きいとき、$B(z)$ は $abs(z)$ の何乗に反比例しますか。],
    [(2)　原点で $upright(d) B \/ upright(d) z = 0$ となることを示しなさい。また、原点で $upright(d)^2 B \/ upright(d) z^2 = 0$ にもなる $d$ を求めなさい。],
    [(3)　(2) の $d$ のとき、原点の磁場を求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　回路の一部が半径 $a>0$、中心角 $0<theta_0<2pi$ の円弧になっています。電流の大きさは $I$ です。この円弧だけが円の中心につくる磁場の大きさを求めなさい。角度はラジアンで表します。],
    [(2)　同じ中心、同じ中心角 $theta_0$ の、半径 $a$ と $b$（$a < b$）の2つの円弧と、それらの端を結ぶ2本の線分（半径の向き）からなる導線に、電流 $I$ を流します。中心の磁場の大きさを求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  半径 2.0 cm、長さ 20 cm のソレノイドに、1 cm あたり 10 回の割合で導線を巻き、0.50 A の電流を流します。数値には $mu_0 approx 4pi times 10^(-7)$~N/A² を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ソレノイドが無限に長いとみなしたときの、中の磁場を求めなさい。],
    [(2)　ソレノイドの中央の、軸の上の磁場を求めなさい。],
    [(3)　ソレノイドの端の、軸の上の磁場を求めなさい。],
  )
]

#deepdive[
  軸から離れた点の、円電流の磁場は、楕円積分と呼ばれる、手では計算しにくい関数で表されます。図5.1(b) と図5.2(b) の流線は、数値計算で描きました。

  巻き線を連続した電流の面とみなすと、壁の近くを通る流線は、端に着く前に面を横切って外へ出ます（壁に近い線ほど、中央に近いところで横切ります）。

  実際の巻き線では、そのような流線は導線のすきまを通ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([円電流の軸の上の磁場を、積分で求められる], [ステップ1・2、図5.1(a)、定理、式を読む、確認問題5.2]),
  ([円電流の中心の磁場と、遠くの磁場を導ける], [ステップ3、確認問題5.1・5.2]),
  ([ソレノイドの軸の上の磁場を求め、長いソレノイドの中と端の値を言える], [ステップ4〜6、図5.2、#study-ref("read-9")[解説例「実験室のソレノイドと MRI」]、よくある誤解、手が止まりやすいところ、確認問題5.3]),
)

#nextsec([第6節　磁場の発散])[
  ここまでは、ビオ-サバールの法則で、具体的な電流の磁場を計算しました。次の節からは、静電場で「湧き出し」と「渦」を調べたのと同じように、磁場の発散と回転を調べます。

  まず、磁場には湧き出しがない（発散が0）ことを示します。
]
]
