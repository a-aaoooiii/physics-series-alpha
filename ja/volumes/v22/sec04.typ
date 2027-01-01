#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "fieldlines.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：上が真空（ε1 = ε0）、下が比誘電率 3 の誘電体（ε2）の平らな境目。上から境目に、法線と角 θ1 = 30° で入ってくる電場（青）は、
// 下では tan θ2 = 3 tan θ1 = √3 から θ2 = 60° の向きになり、大きさは sin θ1 / sin θ2 ≈ 0.58 倍になる（接線成分が等しい）。法線（灰の破線）。
#let fig41 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  rect((-2.0, -1.3), (2.0, 0), fill: c.green.lighten(85%), stroke: none)
  line((-2.0, 0), (2.0, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, -1.25), (0, 1.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((-1.95, 0.25), anchor: "west", lab(size: 8pt)[真空 $epsilon_1$])
  content((-1.95, -0.25), anchor: "west", lab(size: 8pt, fill: c.green)[誘電体 $epsilon_2$])
  let t1 = 30deg
  let t2 = calc.atan(3 * calc.tan(t1))
  let L1 = 1.15
  arr((-L1 * calc.sin(t1), L1 * calc.cos(t1)), (0, 0), color: c.blue, w: 1.1pt, s: 0.45)
  let L2 = L1 * calc.sin(t1) / calc.sin(t2)
  arr((0, 0), (L2 * calc.sin(t2), -L2 * calc.cos(t2)), color: c.blue, w: 1.1pt, s: 0.45)
  content((-L1 * calc.sin(t1) - 0.05, L1 * calc.cos(t1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(E)_1$])
  content((L2 * calc.sin(t2) + 0.06, -L2 * calc.cos(t2)), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)_2$])
  arc((0, 0), start: 90deg, stop: 90deg + t1, radius: 0.55, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.16, 0.66), anchor: "south", lab(size: 8pt)[$theta_1$])
  arc((0, 0), start: -90deg, stop: -90deg + t2, radius: 0.45, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.3, -0.52), anchor: "north-west", lab(size: 8pt)[$theta_2$])
})
// 図4.2：一様な電場（右向き）の中の、比誘電率 4 の誘電体の球（半径 0.55）。電場の流線（青）は、外では一様な場＋双極子の場、
// 中では一様な場 3E0/(εr + 2) = E0/2 をたどったもの。流線の形は D と同じだが、E の流線は表面の分極電荷で終わり、また出る。
// 遠くの高さ ±0.24、±0.66 の線は球を通り抜け（中では ±0.17、±0.48）、±0.08、±0.44 の線は左の表面（負の分極電荷）で終わり、
// 右の表面（正の分極電荷）から出直す。中を通る線は4本で、間隔は外の遠くのほぼ2倍（中の E は E0/2）。
#let fig42 = cetz.canvas(length: 1.6cm, {
  import cetz.draw: *
  let R = 0.55
  let er = 4.0
  let beta = (er - 1) / (er + 2)
  let (bx, by) = (1.5, 1.0)
  let f(x, y) = {
    let r2 = x * x + y * y
    if r2 < R * R { (3 / (er + 2), 0.0) } else {
      let r = calc.sqrt(r2)
      let k = beta * R * R * R / (r2 * r)
      (1 + k * (3 * x * x / r2 - 1), k * 3 * x * y / r2)
    }
  }
  let inside(p) = p.at(0) * p.at(0) + p.at(1) * p.at(1) < R * R
  circle((0, 0), radius: R, fill: c.green.lighten(85%), stroke: (paint: c.green, thickness: 0.8pt))
  for y0 in (-0.9, -0.66, -0.44, -0.24, -0.08, 0.08, 0.24, 0.44, 0.66, 0.9) {
    if calc.abs(y0) == 0.08 or calc.abs(y0) == 0.44 {
      fline(trace-f(f, (-bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by, stopf: inside), color: c.blue, w: 0.7pt, at: 0.3)
      fline(trace-f(f, (bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by, stopf: inside, sgn: -1).rev(), color: c.blue, w: 0.7pt, at: 0.7)
    } else {
      fline(trace-f(f, (-bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by), color: c.blue, w: 0.7pt, at: 0.2)
    }
  }
  content((0, -by - 0.06), anchor: "north", lab(size: 8pt, fill: c.green)[球は誘電体（$epsilon_upright(r) = 4$）])
})

#opener(no: 4, title: [境界条件（電場）], subtitle: [2つの物質の境目で、$bold(E)$ と $bold(D)$ のどの成分がつながるか])

#goals(time: [80〜100分],
  [境目をはさむ薄い箱とガウスの定理で、$bold(D)$ の法線成分が、自由な面電荷がなければつながることを示せる],
  [境目をはさむ細い長方形と静電場の循環0で、$bold(E)$ の接線成分がつながることを示し（#strong[電場の境界条件]）、流線の折れ曲がりの式を導ける],
  [#strong[一様電場中の誘電体球]の中と外の場を求め、比誘電率を大きくすると導体球に近づくことを確かめられる],
)

#prereq[第3節（電束密度、誘電率）、第2節（一様に分極した球）、第17巻第6・7節（電場の法線成分の跳び、電場の接線成分の連続）、第15巻第4節（ガウスの定理）、第16巻第3節（ストークスの定理）、第18巻第8節（一様電場の中の導体球）、第16巻第6節（球座標のラプラシアン）、第17巻第9節（解の一意性）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、誘電体が空間全体を満たしている場合や、コンデンサーのすき間を満たしている場合のように、対称性で $bold(D)$ の向きが決まる問題を解きました。

けれども、ガラスの玉を電場の中に置いたときのように、誘電体の形と電場の向きが合わない問題では、境目で場がどう変わるかを知らなければ、場が求まりません。

この節では、2つの物質の境目の両側で、$bold(E)$ と $bold(D)$ のどの成分がつながるかを調べます。そのうえで、一様な電場の中の誘電体の球の場を、第18巻の導体球と同じ方法で求めます。

#recall(src: [第15巻第4節、第16巻第3・6節、第17巻第6・7・9節、第18巻第8節、第2・3節])[
  - 電場の跳び（第17巻第6・7節）：面電荷密度 $sigma$ の面をはさむと、電場の法線成分は $sigma \/ epsilon_0$ だけ跳び、接線成分はつながります。法線成分は、面をはさむ薄い箱のガウスの法則から、接線成分は、面をはさむ細い長方形の循環が0であることから導きました。
  - 電束密度（第3節）：$bold(D) = epsilon_0 bold(E) + bold(P)$ は $integral.surf thin (bold(D) dot hat(bold(n))) dif S = Q_upright(f)$ を満たし、線形な誘電体では $bold(D) = epsilon bold(E)$ です。
  - 一様に分極した球（第2節）：一様な分極 $bold(P)$ の球の中の電場は、一様で $-bold(P) \/ (3 epsilon_0)$ です。
  - 一様電場の中の導体球（第18巻第8節）：球座標で、$r cos theta$ と $cos theta \/ r^2$ はどちらもラプラス方程式を満たします。半径 $R$ の導体球を一様な電場 $E_0$ に置くと、外のポテンシャルは $-E_0 (r - R^3 \/ r^2) cos theta$ で、球は双極子モーメント $4 pi epsilon_0 R^3 E_0$ をもちます。境界の条件を満たすラプラス方程式の解はただ1つです（第17巻第9節）。
]

#part[境目での条件]

#step(1, [D の法線成分])[
  2つの物質（物質1と物質2）の境目に、ごく薄い箱をとります。上と下のふたは面積 $Delta S$ で境目に平行、側面の高さは0に近づけます。

  境目の法線 $hat(bold(n))$ を物質1から物質2へ向かう向きにとり、境目の上の自由な面電荷密度を $sigma_upright(f)$ とします。

  $bold(D)$ のガウスの法則から、側面を通る電束が0に近づくので
  $ (D_(2 n) - D_(1 n)) Delta S = sigma_upright(f) Delta S $
  です（$D_n = bold(D) dot hat(bold(n))$）。自由な面電荷がなければ、$bold(D)$ の法線成分はつながります。
]

#step(2, [E の接線成分])[
  境目をはさんで、境目に平行な長さ $ell$ の2辺と、ごく短い2辺をもつ細い長方形をとります。静電場の循環は0なので、短い辺に沿う線積分が0に近づくと、2つの長い辺に沿う線積分が打ち消し合います。

  境目に平行な向きの単位ベクトルを $hat(bold(t))$ とすると
  $ (bold(E)_2 dot hat(bold(t)) - bold(E)_1 dot hat(bold(t))) ell = 0 $
  で、$bold(E)$ の接線成分はつながります。どの接線の向きでも成り立ちます。
]

#theorem(title: [境界条件（電場）])[
  2つの物質の境目で、法線 $hat(bold(n))$ を物質1から物質2へ向かう向きにとると
  $ D_(2 n) - D_(1 n) = sigma_upright(f), quad bold(E)_(2 t) = bold(E)_(1 t) $
  が成り立ちます（$sigma_upright(f)$ は境目の自由な面電荷密度、添字 $t$ は接線成分）。これを#strong[境界条件（電場）]と呼びます。
]

#readeq[
  - #strong[意味]：$bold(D)$ の法線成分の跳びは自由な電荷だけで決まり、$bold(E)$ の接線成分は、どんな電荷があってもつながります。
  - #strong[比べる]：$bold(E)$ の法線成分は、自由な電荷がなくても跳びます。境目に分極電荷 $sigma_upright(b)$ があり、$epsilon_0 (E_(2 n) - E_(1 n)) = sigma_upright(f) + sigma_upright(b)$ だからです。
  - #strong[確かめ]：真空どうし（$bold(P) = bold(0)$）なら、第17巻の「法線成分は $sigma \/ epsilon_0$ 跳び、接線成分はつながる」に戻ります。
]

#step(3, [流線の折れ曲がり])[
  自由な面電荷のない境目で、2つの線形な誘電体（誘電率 $epsilon_1$、$epsilon_2$）の電場が、法線となす角をそれぞれ $theta_1$、$theta_2$ とします（図4.1）。

  接線成分がつながることから $E_1 sin theta_1 = E_2 sin theta_2$、$bold(D)$ の法線成分がつながることから $epsilon_1 E_1 cos theta_1 = epsilon_2 E_2 cos theta_2$ です。辺々割ると
  $ (tan theta_1) / epsilon_1 = (tan theta_2) / epsilon_2, quad "つまり" quad (tan theta_2) / (tan theta_1) = epsilon_2 / epsilon_1 $
  です。誘電率の大きい物質に入ると、電場は法線から離れる向きに折れ、大きさは小さくなります。
]

#zu("4.1", fig41, [真空から比誘電率3の誘電体へ入る電場。法線（灰の破線）となす角は $theta_1 = 30 degree$ から、$tan theta_2 = 3 tan theta_1$ の $theta_2 = 60 degree$ に変わり、大きさ（矢印の長さ）は $sin theta_1 \/ sin theta_2 approx 0.58$ 倍になる。])

#part[一様電場中の誘電体球]

#step(4, [解の形を決める])[
  比誘電率 $epsilon_upright(r)$、半径 $R$ の誘電体の球を、真空の中の一様な電場 $E_0$（$z$ の向き）に置きます。球の中にも外にも自由な電荷はなく、中では $op("div") bold(D) = epsilon op("div") bold(E) = 0$ なので、ポテンシャルは中でも外でもラプラス方程式を満たします。

  第18巻の導体球にならって、$r cos theta$ と $cos theta \/ r^2$ を使い
  $ phi_upright(i n) = -C r cos theta quad (r < R), quad phi_upright(o u t) = -E_0 r cos theta + K (cos theta) / r^2 quad (r > R) $
  とおきます（$C$、$K$ は定数）。中に $cos theta \/ r^2$ を入れないのは、中心で無限大になるからです。外の第1項は、遠くで一様な電場 $E_0$ に近づくための項です。
]

#step(5, [境目の条件で定数を決める])[
  球面（$r = R$）の上で、2つの条件を使います。接線成分がつながることは、球面にそってポテンシャルの変わり方が同じことなので、$phi_upright(i n) = phi_upright(o u t)$ とできて
  $ -C R = -E_0 R + K / R^2 $
  です。$bold(D)$ の法線成分（$r$ の向き）がつながることは、$-epsilon_upright(r) epsilon_0 partial phi_upright(i n) \/ partial r = -epsilon_0 partial phi_upright(o u t) \/ partial r$ なので
  $ epsilon_upright(r) C = E_0 + (2 K) / R^3 $
  です。1つめの式から $K = (E_0 - C) R^3$ で、2つめの式に代入すると $epsilon_upright(r) C = 3 E_0 - 2 C$ なので
  $ C = (3 E_0) / (epsilon_upright(r) + 2), quad K = (epsilon_upright(r) - 1) / (epsilon_upright(r) + 2) E_0 R^3 $
  です。中と外で誘電率が違っても、解はただ1つです。2つの解の差を $u$ とすると、$u$ は中でも外でもラプラス方程式を満たし、球面の上で $u_upright(i n) = u_upright(o u t)$、$epsilon_upright(r) partial u_upright(i n) \/ partial r = partial u_upright(o u t) \/ partial r$ で、遠くで0に近づきます。

  第17巻第9節のグリーンの恒等式で $v = u$ とおいた
  $ integral.surf_S u (nabla u dot hat(bold(n))) dif S = integral_V (|nabla u|^2 + u nabla^2 u) dif V $
  を、球の中では $epsilon_upright(r)$ 倍して、球の外（遠くの大きな球面まで）の式と足します。球面の上の2つの項は、球面での2つの条件から打ち消し合い、遠くの球面の項は0に近づくので、$|nabla u|^2$ の体積積分（中では $epsilon_upright(r)$ 倍）の和が0になります。

  したがって $nabla u = bold(0)$ で、遠くで0なので $u = 0$ です。見つけた解が答えです。
]

#theorem(title: [一様電場中の誘電体球])[
  一様な電場 $bold(E)_0$ の中に置いた、比誘電率 $epsilon_upright(r)$、半径 $R$ の誘電体の球の中の電場は、一様で
  $ bold(E)_upright(i n) = 3 / (epsilon_upright(r) + 2) bold(E)_0 $
  です。外の電場は、$bold(E)_0$ と、球の中心にある双極子モーメント
  $ bold(p) = 4 pi epsilon_0 R^3 (epsilon_upright(r) - 1) / (epsilon_upright(r) + 2) bold(E)_0 $
  の双極子の電場の和です。ステップ5の外のポテンシャルの $K cos theta \/ r^2$ の項が、この双極子のポテンシャル $p cos theta \/ (4 pi epsilon_0 r^2)$ にあたります。
]

#zu("4.2", fig42, [一様な電場（右向き）の中の、比誘電率4の誘電体の球。外から来た電場の流線の一部は、左側の表面の負の分極電荷で終わり、右側の表面の正の分極電荷から新しく出る。中を通る流線は少なく、中の電場は一様で、外の遠くの電場の半分。外の流線は、双極子の電場が加わって球のほうへ寄る。])

#readeq[
  - #strong[意味]：球の中の電場は、外の電場より弱く（$epsilon_upright(r) > 1$ なら $3 \/ (epsilon_upright(r) + 2) < 1$）、一様です。球の表面の分極電荷が、中の電場を弱めています（図4.2）。
  - #strong[確かめ（極限）]：$epsilon_upright(r) = 1$（真空）なら、中の電場は $E_0$、双極子は0で、何もないのと同じです。$epsilon_upright(r) -> infinity$ では、中の電場は0、双極子は $4 pi epsilon_0 R^3 E_0$ で、第18巻の導体球に戻ります。
  - #strong[確かめ（第2節）]：中の分極 $bold(P) = epsilon_0 (epsilon_upright(r) - 1) bold(E)_upright(i n)$ は一様です。一様に分極した球は中に $-bold(P) \/ (3 epsilon_0)$ の電場をつくるので
    $ bold(E)_upright(i n) = bold(E)_0 - bold(P) / (3 epsilon_0) = bold(E)_0 - (epsilon_upright(r) - 1) / 3 bold(E)_upright(i n) $
    です。$bold(E)_upright(i n)$ について解くと $3 bold(E)_0 \/ (epsilon_upright(r) + 2)$ が出て、合っています。双極子モーメントも、分極に体積をかけた $(4 pi R^3 \/ 3) bold(P)$ に等しくなります。
]

#misread[
  「境目では、電場 $bold(E)$ がそのままつながる」は誤りです。つながるのは $bold(E)$ の接線成分だけで、法線成分は、自由な電荷がなくても、分極電荷のために跳びます。

  自由な電荷がないときに法線成分がつながるのは、$bold(D)$ のほうです。
]

#stuck[
  #qa(
    [ステップ5で、接線成分がつながる条件を、ポテンシャルが等しいという条件に置きかえてよいのはなぜですか。],
    [球面の上の2点を球面にそって結ぶと、ポテンシャルの差は、電場の接線成分の線積分です。接線成分が球面の内側と外側で等しければ、どの2点のあいだのポテンシャルの差も、内側と外側で等しくなります。したがって、$phi_upright(i n) - phi_upright(o u t)$ は球面の上で一定です。さらに、電場は境目でも有限なので、境目をまたぐごく短い道にそった線積分は0に近づき、ポテンシャルは境目でつながります。その一定の値は0です。],
  )
]

#summary[境目で $bold(E)$ の接線成分と、$bold(D)$ の法線成分（自由な面電荷がないとき）がつながります。\ 一様な電場の中の誘電体の球の中は、一様な電場 $3 bold(E)_0 \/ (epsilon_upright(r) + 2)$ です。]

#exercise("E4-0", [境目の電荷を電場から測る],kind:[例題])[
平らな境目 $z=0$ の下側は真空、上側は比誘電率3の線形で等方な誘電体です。境目のすぐ下とすぐ上で、静電場の $(E_x,E_y,E_z)$ はそれぞれ $(4,0,6)$、$(4,0,1)$ でした。

単位は V/m です。接線成分は境界条件を満たしますか。境目の自由な電荷の面密度を、符号も含めて求めましょう。

$epsilon_0 approx 8.85 times 10^(-12)$~F/m とします。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  空気（$epsilon_upright(r) = 1$）から水（$epsilon_upright(r) = 80$）へ、法線と $10 degree$ の角で電場が入ります。境目に自由な電荷はありません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水の中の電場が法線となす角を求めなさい。],
    [(2)　水の中の電場の大きさは、空気の中の何倍ですか。],
  )
]

#exercise("s4.2", [4.2])[
  比誘電率 $epsilon_upright(r) = 4$ の誘電体の球を、一様な電場 $E_0$ の中に置きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球の中の電場と分極を求めなさい。],
    [(2)　球の表面の分極電荷を、$bold(E)_0$ と法線のなす角 $theta$ の関数として求めなさい。],
    [(3)　球の表面のすぐ外の電場の法線成分を、$theta = 0$ の点で求め、ステップ1の条件を満たしていることを確かめなさい。],
    [(4)　比誘電率が $epsilon_upright(r)$ のときの表面の分極電荷を求め、$epsilon_upright(r) -> infinity$ で第18巻の導体球の表面電荷 $3 epsilon_0 E_0 cos theta$ に近づくことを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  広い誘電体（比誘電率 $epsilon_upright(r)$）の中に、一様な電場 $bold(E)_0$ があります。その中に、電場に垂直な面をもつ薄い円板の形のすき間（真空）をあけます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　すき間の中の電場を求めなさい（すき間の端の効果は無視します）。],
    [(2)　すき間を、電場に平行な細い針の形にしたら、中の電場はいくらですか。],
  )
]

#deepdive[
  確認問題4.3 のように、誘電体の中にあけたすき間の電場は、すき間の形で変わります。物質の中の1個の分子が感じる電場（局所電場）も、平均の電場 $bold(E)$ とは違います。

  分子のまわりの小さな球から中の分子だけを取り除き、球の外の分極は一様な $bold(P)$ のまま変わらないとすると、第2節の球の電場を差し引いて、球の中心の電場は $bold(E) + bold(P) \/ (3 epsilon_0)$ です。

  球の中のほかの分子の電場が打ち消し合う（分子がばらばらに、または立方格子に並ぶ）なら、これが局所電場で、分子の分極率と比誘電率を結ぶクラウジウス-モソッティの式 $(epsilon_upright(r) - 1) \/ (epsilon_upright(r) + 2) = N alpha \/ (3 epsilon_0)$ が導かれます。

  気体では左辺が $(epsilon_upright(r) - 1) \/ 3$ に近づき、第1節の $P = N alpha E$ に戻ります。本物の球のすき間では、まわりの分極もすき間に合わせて変わるので、中の電場は $bold(E) + bold(P) \/ (3 epsilon_0)$ になりません。

  また、水のような極性分子の液体では、この式は成り立ちません。局所電場は、このシリーズでは、これ以上は扱いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$bold(D)$ の法線成分がつながることを示せる], [ステップ1、定理、式を読む、よくある誤解]),
  ([$bold(E)$ の接線成分がつながることを示し、流線の折れ曲がりの式を導ける], [ステップ2・3、図4.1、確認問題4.1・4.3]),
  ([一様電場中の誘電体球の場を求め、導体球の極限を確かめられる], [ステップ4・5、定理、図4.2、式を読む、手が止まりやすいところ、確認問題4.2]),
)

#nextsec([第5節　誘電体とエネルギー])[
  コンデンサーに誘電体を入れると、同じ電荷でたくわえられるエネルギーが変わります。次の節では、誘電体があるときの静電エネルギーを、自由な電荷を運ぶ仕事から求めます。
]
]
