#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：点 P = (x0, y0) を中心とする、横 Δx、縦 Δy の小さな長方形（青）。反時計回りの向きと、4つの辺の名前。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.0
  let h = 2.0
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-w / 2, -h / 2), (w / 2, h / 2), stroke: (paint: c.blue, thickness: 1pt))
  arr((-0.2, -h / 2), (0.2, -h / 2), color: c.blue, w: 1pt, s: 0.6)
  arr((w / 2, -0.2), (w / 2, 0.2), color: c.blue, w: 1pt, s: 0.6)
  arr((0.2, h / 2), (-0.2, h / 2), color: c.blue, w: 1pt, s: 0.6)
  arr((-w / 2, 0.2), (-w / 2, -0.2), color: c.blue, w: 1pt, s: 0.6)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, 0.08), anchor: "south-west", lab(size: 8.5pt)[$upright(P) (x_0, y_0)$])
  content((0, -h / 2 - 0.12), anchor: "north", lab(size: 8.5pt, fill: c.blue)[下の辺：右へ])
  content((0, h / 2 + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.blue)[上の辺：左へ])
  content((w / 2 + 0.12, 0), anchor: "west", lab(size: 8.5pt, fill: c.blue)[右の辺：上へ])
  content((-w / 2 - 0.12, 0), anchor: "east", lab(size: 8.5pt, fill: c.blue)[左の辺：下へ])
  // 寸法
  line((-w / 2, -h / 2 - 0.75), (w / 2, -h / 2 - 0.75), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0, -h / 2 - 0.82), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$Delta x$])
  line((-w / 2 - 2.05, -h / 2), (-w / 2 - 2.05, h / 2), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-w / 2 - 2.12, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$Delta y$])
})

// 図2.2：流れに浮かべた小さな十字（羽根車）の向き。(a) 剛体の回転 (−y, x)、(b) 渦の場 (−y, x)/(x² + y²)。
// 十字は半径 0.62 の円の上の 45°、135°、225°、315° の4か所に、白い下地をしいて描き、赤い腕で向きを示す。
// (a) では赤い腕がいつも外を向き（十字が回る）、(b) では赤い腕がいつも右を向く（十字は回らずに円を回る）。
// 背景の矢印は 6×6 の格子点（原点を通らない）に描き、(b) は原点に近いほど長いので、さらに半分に縮める。
#let cross-at(p, b) = {
  import cetz.draw: *
  let l = 0.19
  let (cx, cy) = p
  let (u, v) = (calc.cos(b), calc.sin(b))
  circle(p, radius: 0.25, fill: white, stroke: none)
  line((cx - l * u, cy - l * v), (cx, cy), stroke: (paint: c.ink, thickness: 1.3pt))
  line((cx, cy), (cx + l * u, cy + l * v), stroke: (paint: c.red, thickness: 1.6pt))
  line((cx + l * v, cy - l * u), (cx - l * v, cy + l * u), stroke: (paint: c.ink, thickness: 1.3pt))
}
#let paddle-panel(f, spin) = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.0)
  quiver(f, r: 1.0, n: 6, scale: 0.16, color: c.orange.lighten(30%))
  circle((0, 0), radius: 0.62, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  for th in (45deg, 135deg, 225deg, 315deg) {
    let p = (0.62 * calc.cos(th), 0.62 * calc.sin(th))
    cross-at(p, if spin { th } else { 0deg })
  }
})

#opener(no: 2, title: [回転], subtitle: [小さな道の循環で、渦の強さを測る])

#goals(time: [80〜100分],
  [小さな長方形の循環を1次の近似で計算し、面積で割った極限から、#strong[回転]の成分 $partial E_y \/ partial x - partial E_x \/ partial y$ を導ける],
  [回転 $op("rot") bold(E) = nabla times bold(E)$ の3つの成分を書き、いろいろな場の回転を計算できる],
  [回転が、小さな道の面積あたりの循環と、流れに浮かべた小さな羽根車の回る角速度の2倍を表すことを説明できる],
)

#prereq[第1節（循環）、第2巻第1節（1次の近似）、第4巻第3・6節（外積、偏微分）、第7巻第3節（角速度ベクトル）、第15巻第3節（小さな箱の流束から発散を作る手順）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、回る場の円やずれの流れの正方形で、循環を道の面積で割ると、道の大きさによらない値になりました。

この値は、場がその場所でどれだけ回っているかを表しています。けれども、毎回道を決めて線積分を計算するのでは手間がかかり、場の各点での「回り方」も見えません。

第15巻では、小さな箱から出ていく流束を体積で割り、箱を1点に縮めて、湧き出しの強さを偏微分で書きました（発散）。

この節では、同じ手順を循環で行います。小さな道の循環を面積で割り、道を1点に縮めて、場の各点での渦の強さを偏微分で書きます。これが#strong[回転]です。

#recall(src: [第2巻第1節、第4巻第3・6節、第7巻第3節、第15巻第3節])[
  - 1次の近似（第2巻第1節）：$f(x_0 + h) approx f(x_0) + f'(x_0) h$ です。2つの点の差は $f(x_0 + h \/ 2) - f(x_0 - h \/ 2) approx f'(x_0) h$ です。
  - 偏微分（第4巻第6節）：ほかの変数を止めて、1つの変数で微分したものです。$E_x (x, y, z)$ の $y$ での偏微分は $partial E_x \/ partial y$ です。
  - 外積（第4巻第3節）：$bold(a) times bold(b) = \(a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x\)$ です。
  - 角速度ベクトル（第7巻第3節）：向きが回転の軸（回る向きに右ねじを回して進む向き）、大きさが角速度のベクトル $bold(omega)$ です。軸の上に原点をとると、回る物体の点の速度は $bold(v) = bold(omega) times bold(r)$ です。
  - 発散の作り方（第15巻第3節）：向かい合う面の流束の差を、1次の近似と面の真ん中の値で偏微分に書き、体積で割って箱を縮めると $op("div") bold(E)$ でした。
]

#part[小さな長方形の循環]

#step(1, [4つの辺にそった線積分])[
  $x y$ 平面の中の点 $upright(P) (x_0, y_0)$ を中心に、横 $Delta x$、縦 $Delta y$ の小さな長方形を、反時計回りにたどります（図2.1）。

  各辺の上では、場をその辺の真ん中の値で代表させます（真ん中からの1次のずれは、両側で打ち消し合います。第15巻第3節）。

  - 下の辺：右へ $Delta x$ 進むので、線積分は $E_x (x_0, y_0 - Delta y \/ 2) Delta x$ です。
  - 上の辺：左へ $Delta x$ 進むので、線積分は $-E_x (x_0, y_0 + Delta y \/ 2) Delta x$ です。
  - 右の辺：上へ $Delta y$ 進むので、線積分は $E_y (x_0 + Delta x \/ 2, y_0) Delta y$ です。
  - 左の辺：下へ $Delta y$ 進むので、線積分は $-E_y (x_0 - Delta x \/ 2, y_0) Delta y$ です。
]

#zu("2.1", fig21, [点 P を中心とする、横 $Delta x$、縦 $Delta y$ の小さな長方形（青）を、反時計回りにたどる。向かい合う辺は逆向きに進むので、2辺の線積分を足すと、場の成分の差に辺の長さをかけた値になる。])

#step(2, [向かい合う辺の差を、1次の近似で書く])[
  上下の辺の線積分を足すと、$E_x$ の値の差に $Delta x$ をかけたものです。1次の近似で
  $ E_x (x_0, y_0 - (Delta y) / 2) - E_x (x_0, y_0 + (Delta y) / 2) approx -(partial E_x) / (partial y) Delta y $
  です（$Delta y$ について1次の近似）。左右の辺も、$Delta x$ について同じように
  $ E_y (x_0 + (Delta x) / 2, y_0) - E_y (x_0 - (Delta x) / 2, y_0) approx (partial E_y) / (partial x) Delta x $
  です。偏微分は、どれも点 P での値です。4つの辺を合わせると
  $ Gamma approx ((partial E_y) / (partial x) - (partial E_x) / (partial y)) Delta x thin Delta y $
  です。
]

#step(3, [面積で割って、道を縮める])[
  長方形の面積 $Delta S = Delta x thin Delta y$ で割り、$Delta x$、$Delta y$ を0に近づけます。捨てた項は、発散のとき（第15巻第3節）と同じく、面積で割っても $Delta x$ や $Delta y$ くらいしか残らないので、極限では消えます。
  $ lim_(Delta x, Delta y -> 0) Gamma / (Delta S) = (partial E_y) / (partial x) - (partial E_x) / (partial y) $
  この値は、長方形の縦と横の比によらず、点 P と場だけで決まります。面積あたりの循環が、場の偏微分で書けました。
]

#step(4, [ほかの2つの向きの面])[
  同じ計算を、$y z$ 平面に平行な小さな長方形（$y$ から $z$ へ回す向き）と、$z x$ 平面に平行な小さな長方形（$z$ から $x$ へ回す向き）で行います。

  ステップ2の式の $x -> y -> z -> x$ と文字を順に入れかえるだけで
  $ (partial E_z) / (partial y) - (partial E_y) / (partial z), quad (partial E_x) / (partial z) - (partial E_z) / (partial x) $
  が得られます。どちらの向きも、道の向きと面に垂直な座標軸（$x$ 軸、$y$ 軸）の正の向きが、右手の関係になっています。
]

#definition(title: [定義　回転])[
  なめらかなベクトル場 $bold(E)$ の#strong[回転]（rotation。英語では curl）を
  $ op("rot") bold(E) = ((partial E_z) / (partial y) - (partial E_y) / (partial z), thin (partial E_x) / (partial z) - (partial E_z) / (partial x), thin (partial E_y) / (partial x) - (partial E_x) / (partial y)) $
  と定義します。外積の成分の式で、$bold(a)$ の代わりに $nabla = (partial \/ partial x, partial \/ partial y, partial \/ partial z)$ を置いた形なので、$nabla times bold(E)$ とも書きます。
]

回転の各成分は、その成分の軸に垂直な小さな道の、面積あたりの循環です。向きが座標軸にそろっていない小さな平らな道でも、道の向きと右手の関係にある単位法線ベクトルを $hat(bold(n))$、面積を $Delta S$ とすると
$ Gamma approx (op("rot") bold(E)) dot hat(bold(n)) thin Delta S $
が成り立ちます（理由は、下の「手が止まりやすいところ」で示します）。

#readeq[
  - #strong[意味]：$(op("rot") bold(E))_z$ は、$z$ 軸に垂直な小さな道の、面積あたりの循環です。
  - #strong[符号]：$(op("rot") bold(E))_z > 0$ なら、$z$ 軸の正の側から見て、その点のまわりの小さな道を反時計回りにたどる循環が正です。
  - #strong[単位]：場の単位を m で割ったものです。$bold(E)$ が V/m なら V/m²、速度（m/s）なら 1/s です。
  - #strong[確かめ]：一様な場では、どの偏微分も0なので、回転は0です。第1節の回る場 $a (-y, x, 0)$ では、$(op("rot") bold(E))_z = a - (-a) = 2 a$ で、第1節ステップ5 の面積あたりの循環 $2 a$ と一致します。
]

#part[回転を計算する]

#step(5, [ずれの流れと勾配の場])[
  第1節の#study-ref("read-1")[解説例「流線がまっすぐでも、循環がある」]のずれの流れ $bold(E) = (a y, 0, 0)$ では、0でない偏微分は $partial E_x \/ partial y = a$ だけなので
  $ op("rot") bold(E) = (0, 0, -a) $
  です。第1節の正方形の結果 $Gamma \/ L^2 = -a$ と一致します。

  勾配の場 $bold(E) = -nabla phi$ では、$z$ 成分は
  $ (partial E_y) / (partial x) - (partial E_x) / (partial y) = -(partial^2 phi) / (partial x partial y) + (partial^2 phi) / (partial y partial x) = 0 $
  です。$phi$ がなめらかなら、偏微分の順序を入れかえても同じだからです（第4巻第6節）。ほかの成分も同じで、勾配の場の回転は0です。
]

#step(6, [剛体の回転では、角速度の2倍])[
  角速度ベクトル $bold(omega)$（一定）で回る剛体の点の速度は $bold(v) = bold(omega) times bold(r)$ で、成分では
  $ bold(v) = (omega_y z - omega_z y, thin omega_z x - omega_x z, thin omega_x y - omega_y x) $
  で、回転の $x$ 成分は
  $ (partial v_z) / (partial y) - (partial v_y) / (partial z) = omega_x - (-omega_x) = 2 omega_x $
  です。ほかの成分も同じで、$op("rot") bold(v) = 2 bold(omega)$ です。

  流れに、長さの等しい2本の腕を直角に組んだ小さな羽根車（十字）を浮かべます。軸が $z$ 軸に平行なら、$x$ 向きの腕は両端の $v_y$ の差で $partial v_y \/ partial x$ の角速度で、$y$ 向きの腕は両端の $v_x$ の差で $-partial v_x \/ partial y$ の角速度で回されます（反時計回りが正）。

  2本は同じように流れに引かれるので、十字はその平均 $(1 \/ 2)(op("rot") bold(v))_z$ で回ります。軸がほかの向きでも、角速度は軸の向きの $(1 \/ 2) op("rot") bold(v)$ の成分です。

  剛体の回転では $bold(omega)$ そのもので、流れ全体と同じ速さで回ります（図2.2(a)）。ずれの流れでは $y$ 向きの腕だけが回され、十字は $(1 \/ 2)(-a)$ で時計回りに回ります。
]

#example("read-3",title: [円を描く流れでも、回転は0])[
  第1節確認問題1.3の渦の場 $bold(E) = (-y, x, 0) \/ \(x^2 + y^2\)$ の回転を、$z$ 軸の外で計算します。$E_z = 0$ で、$E_x$、$E_y$ は $z$ によらないので、$x$ 成分と $y$ 成分は0です。

  $z$ 成分は、$z$ 軸からの距離 $s = sqrt(x^2 + y^2)$ を使い、商の微分で
  $ (partial E_y) / (partial x) = (s^2 - 2 x^2) / s^4, quad (partial E_x) / (partial y) = -(s^2 - 2 y^2) / s^4 $
  なので
  $ (op("rot") bold(E))_z = (s^2 - 2 x^2 + s^2 - 2 y^2) / s^4 = (2 s^2 - 2 s^2) / s^4 = 0 $
  です。流線は原点を中心とする円なのに、$z$ 軸の外では、どこでも回転が0です。この流れに浮かべた羽根車は、円を描いて運ばれますが、向きを変えません（図2.2(b)）。

  流線が曲がっているので円にそった腕は反時計回りに、外ほど流れが遅いので外へ向かう腕は時計回りに、同じ速さで回され、平均が0になるからです。

  それでも、原点を囲む円の循環は $2 pi$ でした（第1節確認問題1.3）。この場の渦は、すべて $z$ 軸の上に集まっています。
]

#zu("2.2", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center,
    paddle-panel((x, y) => (-y, x), true), paddle-panel((x, y) => { let r2 = x * x + y * y; if r2 < 1e-9 { (0, 0) } else { (-y / r2 * 0.5, x / r2 * 0.5) } }, false),
    [(a) 剛体の回転 $(-y, x, 0)$], [(b) 渦の場 $(-y, x, 0) \/ \(x^2 + y^2\)$],
  )
}, [流れに浮かべた小さな十字（羽根車）が、破線の円を1周するあいだの向き。赤い腕で向きを示す。(a) では十字がいっしょに回り（回転は $2 bold(e)_z$）、(b) では十字は向きを変えずに運ばれる（$z$ 軸の外で回転は0）。(b) の矢印は、原点に近いものほど長いので、半分に縮めて描いた。])

#misread[
  「流れが円を描いていれば、回転は0でない」は誤りです。#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]の渦の場は、流線が円なのに、$z$ 軸の外では回転が0です。

  逆に、ずれの流れは、流線がまっすぐなのに回転が0ではありません。回転は、流線の形ではなく、すぐ隣どうしの流れの違い（偏微分）で決まります。
]

#stuck[
  #qa(
    [回転は「面積あたりの循環」なのに、なぜ向きをもつベクトルなのですか。],
    [傾いた小さな道でも、循環が $(op("rot") bold(E)) dot hat(bold(n)) thin Delta S$ という内積の形に書けるからです。点 P を中心に、小さなベクトル $bold(a)$、$bold(b)$ を2辺とする平行四辺形を、$bold(a)$、$bold(b)$、$-bold(a)$、$-bold(b)$ の順にたどります。$bold(a)$ にそった2辺は、真ん中が P から $-bold(b) \/ 2$ と $bold(b) \/ 2$ だけずれています。ステップ2と同じく、向かい合う辺の線積分の和を1次の近似（ずれ $bold(h)$ による $f$ の変化は $nabla f dot bold(h)$。第4巻第7・8節）で書くと、$Gamma approx nabla (bold(E) dot bold(b)) dot bold(a) - nabla (bold(E) dot bold(a)) dot bold(b)$ です。成分で書き出すと、$a_x b_x$ のような同じ成分どうしの項は打ち消し、$a_y b_z$ と $a_z b_y$ の項は $(a_y b_z - a_z b_y)(partial E_z \/ partial y - partial E_y \/ partial z)$ にまとまります（ほかの2組も同じ）。右辺は $(op("rot") bold(E)) dot (bold(a) times bold(b))$ で、$bold(a) times bold(b) = hat(bold(n)) Delta S$（第4巻第3節）なので、本文の式が出ます。$hat(bold(n))$ を $op("rot") bold(E)$ と同じ向きにとると、面積あたりの循環がいちばん大きくなり、その値が $|op("rot") bold(E)|$ です。],
  )
]

#summary[回転 $op("rot") bold(E) = nabla times bold(E)$ は、小さな道の面積あたりの循環の3成分です。\ 剛体の回転では角速度の2倍で、渦の場では $z$ 軸の外で0です。]

#exercise("E2-0", [斜めに傾けた小さな輪],kind:[例題])[
場 $bold(E)=(0,x,2y)$ の中に小さな平らな輪を置きます。正の向きにたどったときの法線を $(1,0,-1)\/sqrt(2)$ とします。輪を縮めたとき、面積あたりの循環は何に近づきますか。向きを逆にしたらどうなりますか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  次の場の回転を計算しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = \(x^2, y^2, z^2\)$],
    [(2)　$bold(E) = (-y z, x z, 0)$],
    [(3)　$bold(E) = (y z, z x, x y)$。また、$bold(E) = nabla f$ となる $f$ を1つ見つけ、結果と結びつけなさい。],
  )
]

#exercise("s2.2", [2.2])[
  角速度ベクトル $bold(omega) = \(omega_x, omega_y, omega_z\)$（一定）の剛体の回転 $bold(v) = bold(omega) times bold(r)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(v)$ の $y$ 成分と $z$ 成分を計算し、$op("rot") bold(v) = 2 bold(omega)$ を確かめなさい。],
    [(2)　$x y$ 平面の点 $(x_0, y_0, 0)$ を中心とする横 $Delta x$、縦 $Delta y$ の長方形で、各辺の線積分から反時計回りの循環を求め、$Gamma \/ (Delta x thin Delta y) = 2 omega_z$ を確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  渦の場 $bold(E) = (-y, x, 0) \/ \(x^2 + y^2\)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z$ 軸の外の点では、場の大きさが $z$ 軸からの距離 $s = sqrt(x^2 + y^2)$ に反比例し、向きが $z$ 軸を中心とする円にそうことを示しなさい。],
    [(2)　$x y$ 平面の上で、原点からの距離が1と2のあいだにあり、$x$ 軸の正の側から $y$ 軸の正の側までの扇形を考えます。そのふちを反時計回りに1周する循環を求めなさい。],
    [(3)　(2) の結果と、原点を囲む円の循環 $2 pi$（第1節確認問題1.3）の違いを、回転と結びつけて説明しなさい。],
  )
]

#deepdive[
  流体力学では、流れの速度の回転を#strong[渦度]（vorticity）と呼び、渦の強さを表す量として使います（第59巻第5節「渦度と循環定理」）。

  浴槽の栓を抜いたときにできる渦は、#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]の渦の場に近く、中心の細い芯の外では、渦度がほぼ0です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([小さな長方形の循環から、回転の成分を導ける], [ステップ1〜4、図2.1、回転の定義、確認問題2.2(2)]),
  ([いろいろな場の回転を計算できる], [ステップ5、式を読む、#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]、確認問題2.1・2.3]),
  ([回転が面積あたりの循環と、羽根車の角速度の2倍を表すことを説明できる], [ステップ6、図2.2、よくある誤解、手が止まりやすいところ、確認問題2.2]),
)

#nextsec([第3節　ストークスの定理])[
  回転は、小さな道の面積あたりの循環でした。大きな道でも、その道を縁とする面を小さな道に分けて足し合わせると、循環は面の上の回転の和になります。次の節では、これをストークスの定理として示します。
]
]
