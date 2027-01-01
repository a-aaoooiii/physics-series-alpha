#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 磁場などの向きの印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}

// ── 図 ─────────────────────────────────────────────
// 図5.1：ゆっくり動く2つの正の点電荷。電荷1は原点で x の向きに、電荷2は (0, ℓ) で y の向きに動く（速度は赤）。
// 電荷1の磁場は電荷2の位置で紙面の裏から表（⊙、緑）で、電荷2は x の向きの力（紫）を受ける。電荷2の磁場は電荷1の位置で0。
#let fig51 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let l = 1.6
  // 座標の向き（右下の小さな矢印）
  arr((2.75, -0.35), (3.2, -0.35), color: c.sub, w: 0.6pt, s: 0.35)
  arr((2.75, -0.35), (2.75, 0.1), color: c.sub, w: 0.6pt, s: 0.35)
  content((3.25, -0.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((2.75, 0.15), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  circle((0, l), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.12, -0.1), anchor: "north-east", lab(size: 8pt)[電荷1])
  content((-0.12, l + 0.1), anchor: "south-east", lab(size: 8pt)[電荷2])
  arr((0.14, 0), (0.95, 0), color: c.red, w: 1.1pt, s: 0.45)
  content((0.6, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$bold(v)_1$])
  arr((0, l + 0.14), (0, l + 0.85), color: c.red, w: 1.1pt, s: 0.45)
  content((0.08, l + 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(v)_2$])
  odot((0.42, l + 0.32), r: 0.1)
  content((0.56, l + 0.32), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)_1$])
  arr((0.14, l - 0.05), (1.05, l - 0.05), color: c.purple, w: 1.1pt, s: 0.45)
  content((1.1, l - 0.05), anchor: "west", lab(size: 8pt, fill: c.purple)[電荷2が受ける磁場の力])
  content((0.2, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.green)[電荷1の位置で $bold(B)_2 = bold(0)$])
  line((0, 0.15), (0, l - 0.15), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-0.3, 0.15), (-0.3, l - 0.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.37, l / 2), anchor: "east", lab(size: 8pt)[$ell$])
})
// 図5.2：一様な磁場（緑、右向き）の中に置いた、充電した平行板コンデンサーを横から見た図。下の極板が +Q、上が −Q で、
// 極板のあいだの電場（青）は上向き。電磁場の運動量 ε0 E×B（赤）は紙面の表から裏（⊗）。右端の抵抗のある導線で放電すると、
// 上向きの電流が磁場から受ける力（紫）も、紙面の表から裏（⊗）。
#let fig52 = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  let w = 1.6
  let h = 0.55
  line((-w, -h), (w, -h), stroke: (paint: c.ink, thickness: 2.2pt))
  line((-w, h), (w, h), stroke: (paint: c.ink, thickness: 2.2pt))
  content((-w - 0.1, -h), anchor: "east", lab(size: 8pt)[$+Q$])
  content((-w - 0.1, h), anchor: "east", lab(size: 8pt)[$-Q$])
  for xx in (-1.2, -0.6, 0.6) {
    arr((xx, -h + 0.1), (xx, h - 0.1), color: c.blue, w: 0.8pt, s: 0.35)
  }
  content((-1.15, 0.0), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  for yy in (-h - 0.45, h + 0.45) {
    arr((-1.4, yy), (-0.5, yy), color: c.green, w: 0.9pt, s: 0.45)
    arr((0.3, yy), (1.2, yy), color: c.green, w: 0.9pt, s: 0.45)
  }
  content((1.25, h + 0.45), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)$])
  otimes((0.0, 0.0), r: 0.12, col: c.red)
  content((0.0, -0.18), anchor: "north", lab(size: 8pt, fill: c.red)[$epsilon_0 bold(E) times bold(B)$])
  // 放電する導線（ジグザグ）
  let zx = 1.3
  let pts = ((zx, -h), (zx, -0.32))
  for k in range(5) {
    pts.push((zx + (if calc.rem(k, 2) == 0 { 0.1 } else { -0.1 }), -0.25 + k * 0.125))
  }
  pts.push((zx, 0.32))
  pts.push((zx, h))
  line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
  arr((zx + 0.22, -0.3), (zx + 0.22, 0.25), color: c.orange, w: 0.9pt, s: 0.4)
  content((zx + 0.27, 0.0), anchor: "west", lab(size: 8pt, fill: c.orange)[$I$])
  otimes((zx + 0.62, 0.0), r: 0.1, col: c.purple)
  content((zx + 0.62, -0.15), anchor: "north", lab(size: 8pt, fill: c.purple)[力])
})

#opener(no: 5, title: [電磁場の運動量], subtitle: [電荷が受ける力をたどると、場も運動量をもつことがわかる])

#goals(time: [80〜100分],
  [動く2つの電荷のあいだの磁場の力が、作用反作用の法則を満たさない例を示し、電荷の運動量だけでは保存しないことを説明できる],
  [電荷が受ける力の密度をマクスウェル方程式で書きかえ、#strong[電磁場の運動量]の密度 $epsilon_0 bold(E) times bold(B)$ が現れることと、遠くで場が十分速く弱まるとき、電荷と場の運動量の和が保存することを示せる],
  [磁場の中で放電するコンデンサーで、はじめに極板のあいだの場がもっていた運動量が、放電の力積として物体に移ることを計算できる],
)

#prereq[第3節（マクスウェル方程式と力の密度）、第4節（ポインティングベクトル）、第5巻第1節（運動量保存則）、第1巻第7節（作用反作用の法則）、第19巻第3・4節（電流の小さな部分と電荷の運動、ビオ-サバールの法則）、第15巻第4節（ガウスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物体どうしが及ぼし合う力が、作用反作用の法則に従っていれば、外から力を受けない物体の集まりの運動量の和は変わりません。

ところが、動く電荷のあいだの磁場の力は、この法則に従わないことがあります。そのとき、電荷の運動量の和は保存しません。

運動量の保存を手放すのでしょうか。この節では、そうではなく、電場と磁場そのものが運動量をもっていて、電荷と場の運動量を合わせたものが保存することを、マクスウェル方程式から示します。

第4節で、場がエネルギーを運ぶことを見たのと同じ考え方です。

#recall(src: [第1巻第7節、第5巻第1節、第15巻第4節、第19巻第3・4節、第3・4節])[
  - 作用反作用の法則と運動量保存則（第1巻第7節、第5巻第1節）：2つの物体が及ぼし合う力は、大きさが等しく向きが逆です。そのため、外から力を受けない物体の集まりでは、運動量の和は時間とともに変わりません。
  - 力の密度（第3節）：単位体積の中の電荷と電流が受ける力は $bold(f) = rho bold(E) + bold(J) times bold(B)$ です。空間全体で積分すると、すべての電荷が受ける力の合計で、外からの力がほかになければ、それは電荷の運動量の和が増える割合です。
  - ビオ-サバールの法則（第19巻第3・4節）：電流の小さな部分 $I dif bold(l)$ が、そこから $bold(r)$ の点につくる磁場は $(mu_0 \/ 4 pi) I dif bold(l) times hat(bold(r)) \/ r^2$ です。$I dif bold(l)$ は、その部分の中で動く電荷の $q bold(v)$ の和です。
  - ポインティングベクトル（第4節）：$bold(S) = bold(E) times bold(B) \/ mu_0$ は、エネルギーの流れの密度です。
  - ガウスの定理（第15巻第4節）：ベクトル場の発散の体積積分は、表面を通る流束に等しくなります。
]

#part[作用反作用が成り立たない例]

#step(1, [直角に動く2つの電荷])[
  正の電荷 $q_1$、$q_2$ が、光の速さよりずっとゆっくり動いています。ある瞬間に、電荷1は原点にあって $x$ の向きに速さ $v_1$ で、電荷2は $(0, ell, 0)$ にあって $y$ の向きに速さ $v_2$ で動いているとします（図5.1）。

  ゆっくり動く点電荷がつくる磁場は、ビオ-サバールの法則の $I dif bold(l)$ を $q bold(v)$ に置きかえたもので近似できます。

  電荷1が電荷2の位置につくる磁場は、$bold(e)_x times bold(e)_y = bold(e)_z$ から $z$ の向きで、大きさは $(mu_0 \/ 4 pi) q_1 v_1 \/ ell^2$ です。電荷2が受ける磁場の力は
  $ q_2 v_2 bold(e)_y times (mu_0 q_1 v_1) / (4 pi ell^2) bold(e)_z = (mu_0 q_1 q_2 v_1 v_2) / (4 pi ell^2) bold(e)_x $
  です。いっぽう、電荷2が電荷1の位置につくる磁場は、電荷2の速度 $bold(e)_y$ と、電荷2から電荷1への向き $-bold(e)_y$ が平行なので、0です。電荷1は磁場の力を受けません。
]

#zu("5.1", fig51, [ゆっくり動く2つの正の電荷。電荷1の磁場は、電荷2の位置で紙面の裏から表の向きで、電荷2は $x$ の向きの力を受ける。電荷2の磁場は、電荷1の位置で0。])

#step(2, [電荷の運動量は保存しない])[
  2つの電荷のあいだのクーロン力は、大きさが等しく向きが逆です。磁場の力は、電荷2だけが $x$ の向きに受けるので、2つの電荷が受ける力の和は0ではありません。

  外から力を受けていないのに、電荷の運動量の和が変わっていきます。磁場の力はクーロン力の $v_1 v_2 \/ c^2$ 倍ほどの小さな力ですが、0ではありません。

  運動量の保存を救うには、電荷が失ったり得たりした運動量を、どこかがもっていなければなりません。
]

#part[場の運動量を見つける]

#step(3, [力の密度を場で書きかえる])[
  ガウスの法則とアンペール-マクスウェルの法則から
  $ rho = epsilon_0 op("div") bold(E), quad bold(J) = 1 / mu_0 op("rot") bold(B) - epsilon_0 (partial bold(E)) / (partial t) $
  です。これを力の密度 $bold(f) = rho bold(E) + bold(J) times bold(B)$ に代入すると
  $ bold(f) = epsilon_0 (op("div") bold(E)) bold(E) + 1 / mu_0 (op("rot") bold(B)) times bold(B) - epsilon_0 (partial bold(E)) / (partial t) times bold(B) $
  です。最後の項は、積の微分とファラデーの法則 $partial bold(B) \/ partial t = -op("rot") bold(E)$ を使って
  $ (partial bold(E)) / (partial t) times bold(B) = (partial) / (partial t) (bold(E) times bold(B)) - bold(E) times (partial bold(B)) / (partial t) = (partial) / (partial t) (bold(E) times bold(B)) + bold(E) times op("rot") bold(E) $
  と書けます。$bold(E) times op("rot") bold(E) = -(op("rot") bold(E)) times bold(E)$ に注意し、0である $(1 \/ mu_0)(op("div") bold(B)) bold(B)$ を足して形をそろえると
  $ bold(f) + epsilon_0 (partial) / (partial t) (bold(E) times bold(B)) = epsilon_0 ((op("div") bold(E)) bold(E) + (op("rot") bold(E)) times bold(E)) + 1 / mu_0 ((op("div") bold(B)) bold(B) + (op("rot") bold(B)) times bold(B)) $
  です。
]

#step(4, [右辺は発散の形])[
  どんなベクトル場 $bold(F)$ でも、$(op("div") bold(F)) bold(F) + (op("rot") bold(F)) times bold(F)$ の $x$ 成分は
  $ (op("div") bold(F)) F_x + (op("rot") bold(F))_y F_z - (op("rot") bold(F))_z F_y $
  $ = F_x ((partial F_x) / (partial x) + (partial F_y) / (partial y) + (partial F_z) / (partial z)) + F_z ((partial F_x) / (partial z) - (partial F_z) / (partial x)) - F_y ((partial F_y) / (partial x) - (partial F_x) / (partial y)) $
  です。いっぽう、ベクトル場 $F_x bold(F) - (F^2 \/ 2) bold(e)_x$ の発散を、積の微分で計算すると
  $ (partial) / (partial x) (F_x^2 - F^2 / 2) + (partial) / (partial y) (F_x F_y) + (partial) / (partial z) (F_x F_z) $
  $ = 2 F_x (partial F_x) / (partial x) - (F_x (partial F_x) / (partial x) + F_y (partial F_y) / (partial x) + F_z (partial F_z) / (partial x)) + F_y (partial F_x) / (partial y) + F_x (partial F_y) / (partial y) + F_z (partial F_x) / (partial z) + F_x (partial F_z) / (partial z) $
  で、項を1つずつ比べると、2つは等しくなります。$y$、$z$ 成分も同じです。したがって、ステップ3の右辺の $x$ 成分は、ベクトル場
  $ bold(T)_x = epsilon_0 (E_x bold(E) - E^2 / 2 bold(e)_x) + 1 / mu_0 (B_x bold(B) - B^2 / 2 bold(e)_x) $
  の発散 $op("div") bold(T)_x$ で、$y$、$z$ 成分も、同じように作った $bold(T)_y$、$bold(T)_z$ の発散です。
]

#step(5, [空間全体で足す])[
  ステップ3・4の式の $x$ 成分を、大きな球の中で体積積分し、右辺にガウスの定理を使うと
  $ integral f_x dif V + (upright(d)) / (upright(d) t) integral epsilon_0 (bold(E) times bold(B))_x dif V = integral.surf thin (bold(T)_x dot hat(bold(n))) dif S $
  です。電荷が有限の範囲にあり、遠くでは電場も磁場も、距離の2乗に反比例するか、それより速く弱まるとします。

  $bold(T)_x$ は場の2乗の大きさなので、半径 $r$ の球面の上で $1 \/ r^4$ かそれより速く小さくなり、球面の面積は $r^2$ に比例するので、球を大きくしていくと右辺は0に近づきます。

  左辺の第1項は、外からの力がほかになければ、電荷の運動量の和 $bold(P)_upright(e)$ の $x$ 成分が増える割合です。
]

#theorem(title: [定理　電荷と場の運動量の保存])[
  電荷が有限の範囲にあり、外から力を受けず、遠くで場が十分速く弱まるとき
  $ (upright(d)) / (upright(d) t) (bold(P)_upright(e) + integral epsilon_0 bold(E) times bold(B) dif V) = bold(0) $
  が成り立ちます。$bold(P)_upright(e)$ は電荷（をもつ物体）の運動量の和で、積分は空間全体でとります。
]

#definition(title: [定義　電磁場の運動量])[
  $epsilon_0 bold(E) times bold(B)$ を、#strong[電磁場の運動量]（momentum of the electromagnetic field）の密度と呼びます。

  空間の各点の場は、単位体積あたりこれだけの運動量をもちます。
]

#readeq[
  - #strong[意味]：電荷が受ける力の合計が0でなくても、その分の運動量は場がもっていて、合わせたものは保存します。ステップ1の2つの電荷では、電荷の運動量の和が変わる分を、まわりの場の運動量が逆に変えています。
  - #strong[符号]：電荷の運動量の和が増えた分だけ、場の運動量の和が減ります。場の運動量の向きは、ポインティングベクトルと同じく、エネルギーが流れる向きです。
  - #strong[比べる]：$mu_0 epsilon_0 = 1 \/ c^2$ なので、$epsilon_0 bold(E) times bold(B) = bold(S) \/ c^2$ です。運動量の密度は、エネルギーの流れの密度を $c^2$ で割ったものです。
  - #strong[単位]：$epsilon_0 E B$ の単位は $"C"^2 "/(N·m"^2")" times "N/C" times "N·s/(C·m)" = "N·s/m"^3$ で、単位体積あたりの運動量（kg·m/s を m³ で割ったもの）です。
  - #strong[確かめ]：止まった電荷だけなら $bold(B) = bold(0)$ で場の運動量は0なので、電荷が受ける力の和は0です。クーロン力が作用反作用を満たすことと合います。
  - #strong[注意]：遠くの面の積分を0としてよいのは、遠くで場が十分速く弱まる場合です。光のように遠くまで広がっていく場では、遠くの面の積分は0にならず、運動量は無限遠へ運ばれていきます。
]

#part[場の運動量が物体に移る例]

#example("read-10",title: [磁場の中で放電するコンデンサー])[
  面積 $A$、間隔 $d$ の平行板コンデンサーに $plus.minus Q$ の電荷をため、極板に平行な一様な磁場 $B$ の中に置きます（図5.2）。

  下の極板を $+Q$ とし、上向きを $z$、磁場の向きを $x$ にとります。極板のあいだの電場は上向きに $Q \/ (epsilon_0 A)$ なので、場の運動量は
  $ epsilon_0 bold(E) times bold(B) times A d = epsilon_0 Q / (epsilon_0 A) B (bold(e)_z times bold(e)_x) A d = Q B d thin bold(e)_y $
  です（$bold(e)_z times bold(e)_x = bold(e)_y$）。これは極板のあいだの分です。外の弱い電場による分は、磁場をつくる磁石の形で変わるので（深追い注意）、ここでは考えません。

  極板のあいだに、抵抗のある導線を $z$ の向きにつなぐと、電流 $I(t)$ が下から上へ流れ、コンデンサーは放電します。長さ $d$ の導線が磁場から受ける力は
  $ I d thin bold(e)_z times B bold(e)_x = I d B thin bold(e)_y $
  です。放電が終わるまでに力を時間で積分した値（力積）は、$integral I dif t = Q$ から
  $ integral I d B thin bold(e)_y dif t = Q B d thin bold(e)_y $
  で、はじめに極板のあいだの場がもっていた運動量と、ちょうど同じです。放電によってこの運動量が0になり、その分がコンデンサーと導線に移りました。
]

#zu("5.2", fig52, [一様な磁場（緑）の中の、充電したコンデンサー。極板のあいだの場の運動量密度 $epsilon_0 bold(E) times bold(B)$（赤）は紙面の表から裏の向き。右の導線で放電すると、上向きの電流が受ける力（紫）も同じ向きで、その力積が、はじめの極板のあいだの場の運動量に等しい。])

#misread[
  「運動量をもつのは、質量をもつ物体だけ」は誤りです。電場と磁場が同じ場所にあり、$bold(E) times bold(B)$ が0でないところでは、場が運動量をもちます。

  その運動量は、#study-ref("read-10")[解説例「磁場の中で放電するコンデンサー」]のように、電荷を通して物体に移せます。光が当たった物体が押されること（放射圧）も、光が運動量をもつことの表れです。
]

#stuck[
  #qa(
    [ステップ5で、遠くの面の積分を0にしてよい理由がわかりません。],
    [止まった電荷の集まりの電場は、遠くで少なくとも $1 \/ r^2$ のように弱まり、電流の集まりの磁場も同じように弱まります（全体の電荷が0なら、もっと速く弱まります）。$bold(T)_x$ は電場の2乗と磁場の2乗の大きさなので、$1 \/ r^4$ のように小さくなり、面積 $4 pi r^2$ をかけても $1 \/ r^2$ のように0に近づきます。場が光のように $1 \/ r$ で弱まりながら遠くへ広がるときは、$bold(T)_x$ が $1 \/ r^2$ になり、面積をかけると0になりません。そのときは、運動量が遠くへ運び去られていて、それも勘定に入れる必要があります。],
  )
]

#summary[力の密度を場で書きかえると、運動量の密度 $epsilon_0 bold(E) times bold(B)$ が現れます。\ 電荷と場の運動量の和は保存し、場の運動量は物体に移せます。]

#exercise("E5-0", [電場が逆向きの2つのすき間],kind:[例題])[
真空中に、体積が $V$ と $2V$ の2つの領域があります。電場はそれぞれ $E bold(e)_z$、$-E bold(e)_z$、磁場はどちらも $B bold(e)_x$ です（$E,B>0$）。

この2つの領域にある場の運動量の和を求めてください。2つ目の磁場だけを逆向きにした場合も比べましょう。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  電荷1は原点を $+x$ 向きに、電荷2は点 $(0,ell,0)$ を $+y$ 向きに、それぞれ一定の速さで同時に通過します。この瞬間を考えます。$q_1 = q_2 = 1.0 times 10^(-6)$~C、$v_1 = v_2 = 1.0 times 10^3$~m/s、$ell = 0.10$~m とします。$1 \/ (4 pi epsilon_0) approx 8.99 times 10^9$~N·m²/C²、$mu_0 approx 4 pi times 10^(-7)$~T·m/A、$c approx 3.00 times 10^8$~m/s とし、どちらの電荷も光に比べて十分に遅いとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの電荷のあいだのクーロン力の大きさを求めなさい。],
    [(2)　電荷2が受ける磁場の力の大きさを求め、(1) との比が $v_1 v_2 \/ c^2$ になることを確かめなさい。電荷1が受ける磁場の力はいくらですか。],
  )
]

#exercise("s5.2", [5.2])[
  面積 $A=1.0 times 10^(-2)$~m²、間隔 $d=1.0$~mm の平行板コンデンサーに $plus.minus Q$（$Q=1.0 times 10^(-7)$~C）の電荷をためます。極板のあいだは真空で、極板に平行な一様な磁場 $B=1.0$~T があります。縁の効果は無視し、$epsilon_0 approx 8.85 times 10^(-12)$~F/m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極板のあいだの電場の大きさと、そこの場の運動量の大きさを求めなさい。],
    [(2)　極板に垂直な導線で2枚の極板をつなぎ、放電させます。初めに静止していたコンデンサーと導線（合計 10 g）が、極板間の場の運動量をすべて受け取るとしたら、放電後の速さはいくらですか。],
  )
]

#exercise("s5.3", [5.3])[
  同軸ケーブルの軸から内側の導体の表面までの距離が $a$、外側の導体の内面までの距離が $b$ です（$0<a<b$）。あいだは真空で、内側の電位が外側より $V>0$ 高く、一定の電流 $I>0$ が内側を負荷へ向かい、外側を戻ります。導体の抵抗は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　導体のあいだの場の運動量を、ケーブルの長さ $ell$ の部分について求め、$V I ell \/ c^2$ になることを示しなさい。],
    [(2)　$V = 1.0 times 10^2$~V、$I = 2.0$~A のとき、長さ $ell=1.0$~m の部分の場の運動量を求めなさい。$c approx 3.0 times 10^8$~m/s とします。],
  )
]

#deepdive[
  ステップ4のベクトル場 $bold(T)_x$、$bold(T)_y$、$bold(T)_z$ は、単位時間に単位面積を通って流れる運動量（の符号を変えたもの）を表すと読めます。

  9つの成分をまとめたものを、マクスウェルの応力テンソルと呼びます。運動量は向きをもつ量なので、その流れは「どの向きの運動量が、どの向きの面を通るか」の2つの向きをもち、ベクトルでなくテンソルになります。

  第31巻第9節「電磁場のラグランジアン」で、エネルギーの流れや運動量の密度と合わせて、相対論の形にまとめます。

  光の運動量と放射圧は第23巻第4節「エネルギーと運動量の輸送」で、遠くへ運ばれていく放射の場は第28巻第3節「双極子放射の場」で扱います。

  また、止まった電荷を磁石のそばに置いたときのように、何も動いていないのに $integral epsilon_0 bold(E) times bold(B) dif V$ が0でない配置もあります。

  このときは、磁石の中を回る電流が、相対論で説明される運動量（隠れた運動量と呼ばれます）をもち、合計は0になっています。

  #study-ref("read-10")[解説例「磁場の中で放電するコンデンサー」]のはじめの状態もその1つで、磁石の電流が隠れた運動量をもちます。放電が終わると、場の運動量も隠れた運動量も0になり、磁石は、導線が受けた力積と同じ大きさで逆向きの運動量をもって動きます。

  極板の外の弱い電場による場の運動量も磁石の形で変わり、長いソレノイドの中なら、場の運動量の合計は極板のあいだの分の半分です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([動く2つの電荷で、磁場の力が作用反作用の法則を満たさないことを示せる], [ステップ1・2、図5.1、確認問題5.1]),
  ([力の密度を書きかえて場の運動量の密度を導き、電荷と場の運動量の和の保存を説明できる], [ステップ3〜5、定理、定義、式を読む、手が止まりやすいところ、確認問題5.3]),
  ([磁場の中で放電するコンデンサーで、場の運動量が力積として物体に移ることを計算できる], [#study-ref("read-10")[解説例「磁場の中で放電するコンデンサー」]、図5.2、よくある誤解、確認問題5.2]),
)

#nextsec([第6節　ポテンシャルで書く])[
  第4・5節では、マクスウェル方程式から、場のエネルギーの流れと、場の運動量を読み取りました。

  次の節では、方程式の半分を自動的に満たすポテンシャル $phi$ と $bold(A)$ を使って、残りの半分を書きかえます。
]
]
