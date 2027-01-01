#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1(a)：導線を囲む閉じた道 C と、C を縁とする面 S。法線 n̂ は電流の向き（上）、C は上から見て反時計回り（手前で右へ）。
#let fig71a = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let zc = 0.2
  line((0, -1.0), (0, zc), stroke: (paint: c.orange, thickness: 1.6pt))
  circle((0, zc), radius: (1.05, 0.32), fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 1.0pt))
  line((0, zc), (0, 1.45), stroke: (paint: c.orange, thickness: 1.6pt))
  arr((0.12, 0.85), (0.12, 1.3), color: c.orange, w: 0.9pt)
  content((0.18, 1.1), anchor: "west", lab(fill: c.orange)[$I$])
  arc((0, zc), start: -100deg, stop: -76deg, radius: (1.05, 0.32), anchor: "origin", stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  arc((0, zc), start: 80deg, stop: 104deg, radius: (1.05, 0.32), anchor: "origin", stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((1.1, zc), anchor: "west", lab(size: 8pt, fill: c.blue)[$C$])
  content((-0.55, zc + 0.02), lab(size: 8pt, fill: c.blue)[$S$])
  arr((0.5, zc), (0.5, zc + 0.6), color: c.sub, w: 0.7pt)
  content((0.56, zc + 0.5), anchor: "west", lab(size: 8pt)[$hat(bold(n))$])
})
// 図7.1(b)：上から見た図。紙面の裏から表へ流れる電流（⊙）のまわりの磁場（緑）と、導線を囲む道 C1・囲まない道 C2（青）。
#let fig71b = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  for r in (0.45, 1.25) {
    circle((0, 0), radius: r, stroke: (paint: c.green, thickness: 0.5pt))
    for a in (45deg, 165deg, 285deg) {
      arc((0, 0), start: a, stop: a + 16deg, radius: r, anchor: "origin", stroke: (paint: c.green, thickness: 0.5pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    }
  }
  circle((0, 0), radius: 0.85, stroke: (paint: c.blue, thickness: 1.0pt))
  arc((0, 0), start: 100deg, stop: 125deg, radius: 0.85, anchor: "origin", stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((0.62, 0.62), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$C_1$])
  let c2 = (1.75, -0.55)
  circle(c2, radius: 0.32, stroke: (paint: c.blue, thickness: 1.0pt))
  arc(c2, start: 100deg, stop: 130deg, radius: 0.32, anchor: "origin", stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((c2.at(0) + 0.36, c2.at(1) - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$C_2$])
  circle((0, 0), radius: 0.11, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle((0, 0), radius: 0.032, fill: c.orange, stroke: none)
  content((0.14, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$I$])
})

#opener(no: 7, title: [アンペールの法則], subtitle: [磁場の渦の源は電流])

#goals(time: [80〜100分],
  [ビオ-サバールの法則から、#strong[アンペールの法則] $op("rot") bold(B) = mu_0 bold(J)$ を導き、どこで定常電流の条件を使うかを説明できる],
  [ストークスの定理で積分形 $integral.cont_C bold(B) dot dif bold(r) = mu_0 I$ を導き、右辺の電流を、道を縁とする面で数えられる],
  [導線の外で回転が0なのに、導線を囲む循環が0でない理由を、単連結でない領域として説明できる],
)

#prereq[第1・4・6節（定常電流、ビオ-サバールの法則、$bold(G)$）、第15巻第7節（逆2乗の場）、第16巻第3・4節（ストークスの定理、単連結）、第10巻第6節（積分記号下の微分）、第5巻第7節（球座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節で、磁場には湧き出しがないことを示しました。遠くで十分速く0になるベクトル場は、湧き出し（発散）と渦（回転）で決まるのでした（第16巻第7節）。

残るのは、磁場の渦です。静電場には渦がありませんでした（$op("rot") bold(E) = bold(0)$）。磁場は、直線電流のまわりを回っていて、いかにも渦がありそうです。

この節では、ビオ-サバールの法則から、磁場の回転が電流密度に比例すること（アンペールの法則）を導きます。

対称性のよい電流の磁場は、この法則を使うと、積分をせずに求められます（第8節）。

#recall(src: [第1節、第15巻第7節、第16巻第3・4節、第10巻第6節、第5巻第7節])[
  - 定常電流（第1節）：どこでも $op("div") bold(J) = 0$ で、閉じた面から出る電流は0です。
  - 逆2乗の場（第15巻第7節）：$bold(G)(bold(u)) = bold(u) \/ abs(bold(u))^3 = hat(bold(u)) \/ u^2$ は、原点から放射状に外を向く場です。
  - 球座標（第5巻第7節）：原点からの距離 $u$ と、向き（角 $theta$、$phi$）で点を表します。体積要素は $u^2 sin theta dif u dif theta dif phi$ です。向きについての積分 $integral sin theta dif theta dif phi$ は、全部の向きで $4 pi$ です。
  - 積分記号下の微分（第10巻第6節）：被積分関数の微分が、微分する変数によらず積分が有限な関数でおさえられれば、微分を積分の中に入れられます。
  - ストークスの定理（第16巻第3節）：面 $S$ とその縁 $C$ について
    $ integral.cont_C bold(E) dot dif bold(r) = integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S $
    です。縁の向きは、法線 $hat(bold(n))$ と右手の関係にとります（親指を $hat(bold(n))$ に向けたとき、ほかの指が曲がる向き）。
  - 単連結（第16巻第4節）：どんな閉じた道も、領域から出ずに1点まで縮められる領域です。$z$ 軸を除いた空間は単連結ではなく、渦の場 $(-y, x, 0) \/ (x^2 + y^2)$ は、そこで回転が0なのに、$z$ 軸を囲む円の循環が $2 pi$ でした。
]

#part[磁場の回転]

#step(1, [積分の変数を取りかえる])[
  磁場の回転を求めるには、ビオ-サバールの積分を、調べる点 $bold(r)$ で微分します。第6節の $bold(G)$ は差 $bold(r) - bold(r)'$ だけで決まるので、$bold(G)(bold(u)) = bold(u) \/ abs(bold(u))^3$ と書くと、被積分関数は $bold(J)(bold(r)') times bold(G)(bold(r) - bold(r)')$ です。

  これを $bold(r)$ で微分すると、$bold(r) = bold(r)'$ の近くで $1 \/ abs(bold(r) - bold(r)')^3$ ほどの大きさになり、積分が有限かどうかもあやしくなります。

  そこで、積分の変数を、電流の位置 $bold(r)'$ から、電流の位置から調べる点へ向かうベクトル $bold(u) = bold(r) - bold(r)'$ に取りかえます。

  $bold(r)$ を決めておくと、$bold(r)'$ が空間全体を動くとき、$bold(u)$ も空間全体を動きます。$bold(u)$ の各成分は、$bold(r)'$ の成分に $-1$ をかけてずらしたものなので、小さな箱の体積は変わりません。

  $bold(u)$ についての体積要素を $dif V_u$ と書くと
  $ bold(B)(bold(r)) = mu_0 / (4 pi) integral bold(J)(bold(r) - bold(u)) times bold(G)(bold(u)) dif V_u $
  です。今度は、$bold(r)$ は $bold(J)$ の中にしかありません。$bold(J)$ はなめらかで、$bold(G)$ の大きさ $1 \/ u^2$ は原点の近くでも積分が有限（半径 $epsilon$ の球の中で $integral_0^epsilon (1 \/ u^2) 4 pi u^2 dif u = 4 pi epsilon$）なので、$bold(r)$ での微分を積分の中に入れてかまいません。微分は $bold(J)$ だけにかかります。
]

#step(2, [外積の回転を計算する])[
  $bold(G)(bold(u))$ は、$bold(r)$ で微分するときには定数のベクトルです。定数のベクトル $bold(G)$ と場 $bold(F)$ の外積の回転を、成分で計算します。$x$ 成分は
  $ (op("rot") (bold(F) times bold(G)))_x & = (partial) / (partial y) (F_x G_y - F_y G_x) - (partial) / (partial z) (F_z G_x - F_x G_z) \
  & = G_y (partial F_x) / (partial y) + G_z (partial F_x) / (partial z) - G_x ((partial F_y) / (partial y) + (partial F_z) / (partial z)) $
  です。$G_x partial F_x \/ partial x$ を足して引くと、$(bold(G) dot nabla) F_x - G_x op("div") bold(F)$ にまとまります。ここで $bold(G) dot nabla = G_x partial \/ partial x + G_y partial \/ partial y + G_z partial \/ partial z$ です。ほかの成分も同じなので
  $ op("rot") (bold(F) times bold(G)) = (bold(G) dot nabla) bold(F) - bold(G) op("div") bold(F) $
  です。$bold(F) = bold(J)(bold(r) - bold(u))$ とします。定常電流では、どこでも $op("div") bold(J) = 0$ なので、2つめの項は消えて
  $ op("rot") bold(B)(bold(r)) = mu_0 / (4 pi) integral (bold(G)(bold(u)) dot nabla) bold(J)(bold(r) - bold(u)) dif V_u $
  です。
]

#step(3, [球座標で積分する])[
  $bold(J)(bold(r) - bold(u))$ は $bold(u)$ だけの関数とみて、$bold(u)$ の原点を中心とする球座標で考えます。$bold(J)(bold(r) - bold(u))$ を $bold(r)$ で微分しても、$bold(u)$ で微分しても、符号が違うだけです（たとえば $partial \/ partial x$ と $-partial \/ partial u_x$）。

  $bold(G) = hat(bold(u)) \/ u^2$ なので、$(bold(G) dot nabla_bold(u))$ は「$u$ が増える向きの微分」を $u^2$ で割ったものです（$nabla_bold(u)$ は $bold(u)$ での微分）。したがって、成分 $J_i$ について
  $ (bold(G) dot nabla) J_i (bold(r) - bold(u)) = -1 / u^2 (partial) / (partial u) J_i (bold(r) - bold(u)) $
  です。体積要素 $u^2 sin theta dif u dif theta dif phi$ の $u^2$ が、ちょうど $1 \/ u^2$ と打ち消し合って
  $ integral (bold(G) dot nabla) J_i dif V_u = -integral sin theta dif theta dif phi integral_0^infinity (partial J_i) / (partial u) dif u $
  です。$u$ についての積分は、どの向きでも、微積分の基本定理から「遠くの値 $-$ 原点の値」で、遠くには電流がないので $0 - J_i (bold(r))$ です。

  向きについての積分は $4 pi$ なので、右辺は $4 pi J_i (bold(r))$ です。したがって
  $ op("rot") bold(B)(bold(r)) = mu_0 / (4 pi) times 4 pi bold(J)(bold(r)) = mu_0 bold(J)(bold(r)) $
  です。
]

#theorem(title: [定理　アンペールの法則])[
  定常電流がつくる磁場は、どの点でも
  $ op("rot") bold(B) = mu_0 bold(J) $
  を満たします。閉じた道 $C$ と、$C$ を縁とする面 $S$ について、積分の形では
  $ integral.cont_C bold(B) dot dif bold(r) = mu_0 I $
  です。$I$ は $S$ を通る電流で、$C$ の向きと右手の関係にある法線 $hat(bold(n))$ の向きに流れる電流を正とします。

  これを#strong[アンペールの法則]（Ampère#"'"s law）と呼びます。
]

#readeq[
  - #strong[意味]：磁場の渦の源は電流です。電流のないところでは、磁場の回転は0です。
  - #strong[比べる]：静電場は $op("div") bold(E) = rho \/ epsilon_0$、$op("rot") bold(E) = bold(0)$ で、電荷を湧き出し口とする渦のない場でした。静磁場は $op("div") bold(B) = 0$、$op("rot") bold(B) = mu_0 bold(J)$ で、電流を渦の源とする湧き出しのない場です。
  - #strong[単位]：$mu_0 J$ は $"N/A"^2 times "A/m"^2 = "N/(A" dot "m)" \/ "m" = "T/m"$ で、$op("rot") bold(B)$（磁場を長さで微分したもの）と同じです。
  - #strong[符号]：$C$ を逆向きにたどると、左辺の循環の符号が変わります。右手の関係にある法線も逆向きになるので、右辺の $I$ の符号も変わり、等式はそのまま成り立ちます。
  - #strong[$4 pi$ の出どころ]：ステップ3の $4 pi$ は、全部の向きについての積分です。ガウスの法則で、点電荷を囲む面の流束に $4 pi$ が現れたのと同じ理由です。
]

#step(4, [積分の形にする])[
  面 $S$ と、その縁の閉じた道 $C$ について、ストークスの定理を使うと
  $ integral.cont_C bold(B) dot dif bold(r) = integral_S (op("rot") bold(B)) dot hat(bold(n)) dif S = mu_0 integral_S (bold(J) dot hat(bold(n))) dif S = mu_0 I $
  です（図7.1(a)）。同じ縁 $C$ をもつ別の面 $S'$ をとっても、$I$ は変わりません。$S$ と $S'$ を合わせると閉じた面になり、右手の関係にとった2つの法線は、片方が外向き、もう片方が内向きです（第16巻第3節）。

  定常電流では、閉じた面から出ていく電流は0なので、片方の面を法線の向きに通って入った電流は、もう片方の面を法線の向きに通って出ていきます。
]

#zu("7.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig71a, fig71b,
    [(a) 道 $C$ と、$C$ を縁とする面 $S$], [(b) 上から見た図],
  )
}, [(a) 電流が面 $S$ を法線 $hat(bold(n))$ の向きに通るとき、$C$ を右手の関係の向き（上から見て反時計回り）にたどった循環が $mu_0 I$。(b) 紙面の裏から表へ流れる電流（$dot.o$）のまわりの磁場（緑）。導線を囲む道 $C_1$ の循環は $mu_0 I$、囲まない道 $C_2$ の循環は0。])

#example("read-12",title: [直線電流の磁場で確かめる])[
  第4節で、ビオ-サバールの法則から、無限に長い直線電流の磁場 $bold(B) = (mu_0 I \/ (2 pi s)) bold(e)_phi$ を求めました。導線を中心とする半径 $s$ の円 $C_1$ を、方位角が増える向きにたどると、$bold(B)$ は道の向きを向き、大きさは一定なので
  $ integral.cont_(C_1) bold(B) dot dif bold(r) = (mu_0 I) / (2 pi s) times 2 pi s = mu_0 I $
  です。円の半径によらず、アンペールの法則のとおりです。導線を囲まない道 $C_2$ では、$C_2$ を縁とする面を導線と交わらないようにとれるので、通る電流は0で、循環は0です（図7.1(b)）。
]

#part[導線のまわりの、回転が0の場]

#step(5, [回転は0なのに、循環が残る])[
  導線の外では $bold(J) = bold(0)$ なので、$op("rot") bold(B) = bold(0)$ です。それなのに、導線を囲む道 $C_1$ の循環は $mu_0 I$ で、0ではありません。

  矛盾ではありません。導線を除いた領域は、$z$ 軸を除いた空間と同じく単連結ではなく、導線を囲む道は、この領域の中では1点に縮められません。

  ストークスの定理を使うには、道を縁とする面が要り、その面はどうしても導線を通ってしまいます。

  導線の中では $op("rot") bold(B) = mu_0 bold(J) != bold(0)$ で、循環はそこから来ています。

  実際、直線電流の磁場は、成分で書くと
  $ bold(B) = (mu_0 I) / (2 pi s) bold(e)_phi = (mu_0 I) / (2 pi (x^2 + y^2)) (-y, x, 0) $
  で、第16巻第4節の渦の場の $mu_0 I \/ (2 pi)$ 倍です。そこで見た「回転が0なのに、軸を囲む循環が $2 pi$」の、物理での実例です。
]

#misread[
  「アンペールの法則 $integral.cont_C bold(B) dot dif bold(r) = mu_0 I$ から、道 $C$ の上の磁場は、$C$ が囲む電流だけでつくられる」は誤りです。

  道の上の磁場は、囲まれていない電流もふくめた、すべての電流がつくります。囲まれていない電流の磁場は、道を1周すると循環が打ち消し合い、0になるだけです（図7.1(b) の $C_2$）。
]

#stuck[
  #qa(
    [ステップ1で、変数を取りかえないと、何が困るのですか。],
    [$bold(r)$ で微分すると、$bold(G)(bold(r) - bold(r)')$ を微分することになります。$bold(G)$ の偏微分は、$bold(r) = bold(r)'$ の近くで距離の3乗に反比例する大きさになり、半径 $epsilon$ の小さな球の中の積分は $integral (1 \/ u^3) 4 pi u^2 dif u$ の形で、対数のように発散します。それでは、微分を積分の中に入れてよいかどうかが、わかりません。変数を取りかえると、微分はなめらかな $bold(J)$ にだけかかり、$bold(G)$ の $1 \/ u^2$ は積分できるので、この心配がなくなります。],
  )
]

#summary[ビオ-サバールの法則から、定常電流では $op("rot") bold(B) = mu_0 bold(J)$ です。\ 積分の形では、閉じた道の循環は、道を縁とする面を通る電流の $mu_0$ 倍です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  $z$ 軸にそった無限に長い直線電流 $I$（$+z$ の向き）の磁場 $bold(B) = (mu_0 I \/ (2 pi)) (-y, x, 0) \/ (x^2 + y^2)$ について、次の閉じた道の循環を、線積分で計算しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x y$ 平面の上の、原点を中心とする1辺 $2 a$ の正方形（$z$ 軸の正の側から見て反時計回り）],
    [(2)　$x y$ 平面の上の、中心 $(2 a, 0, 0)$、半径 $a$ の円（$z$ 軸の正の側から見て反時計回り）。$bold(B) = (mu_0 I \/ (2 pi)) nabla alpha$（$alpha$ は極座標の角）を使ってかまいません。],
    [(3)　(1) の道の上では $op("rot") bold(B) = bold(0)$ なのに、循環が0でない理由を、$alpha$ で説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  $z$ 軸を軸とする半径 $a$ の太い導線に、一様な電流密度 $bold(J) = J bold(e)_z$ の電流が流れていて、導線の中の磁場が $bold(B) = (mu_0 J \/ 2) (-y, x, 0)$ だとします（第8節で導きます）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(B)$ を計算して、アンペールの法則を満たすことを確かめなさい。],
    [(2)　$z$ 軸に垂直な面で、軸を中心とする半径 $s$（$0<s<=a$）の円を $+z$ 側から見て反時計回りにたどります。循環を計算し、積分の形を確かめなさい。],
  )
]

#exercise("s7.3", [7.3])[
  平行板コンデンサーを、長い導線を通して充電していて、導線には電流 $I$ が流れています。導線を囲む円 $C$ を縁とする面として、導線が通り抜ける平らな面 $S_1$ と、極板のあいだを通り、導線とは交わらない袋のような面 $S_2$ をとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$S_1$ を通る電流と、$S_2$ を通る電流を答えなさい。],
    [(2)　(1) の結果は、アンペールの法則とどう食い違いますか。この節の導き方のどこが成り立たなくなっているかを説明しなさい。],
  )
]

#deepdive[
  確認問題7.3の食い違いは、時間とともに変わる電場が、電流と同じように磁場の渦の源になると考えると解消します。

  マクスウェルは、アンペールの法則を $op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ に直しました。右辺の2つめの項を変位電流と呼びます（第21巻第2節「変位電流」）。

  直した式から、電磁波の存在が導かれます（第23巻第1節「電磁波の波動方程式」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ビオ-サバールの法則から $op("rot") bold(B) = mu_0 bold(J)$ を導き、定常電流の条件を使う場所を言える], [ステップ1〜3、定理、式を読む、手が止まりやすいところ、確認問題7.2・7.3]),
  ([積分の形を導き、右辺の電流を面で数えられる], [ステップ4、図7.1(a)、#study-ref("read-12")[解説例「直線電流の磁場で確かめる」]、確認問題7.1]),
  ([導線の外で回転が0なのに、循環が0でない理由を説明できる], [ステップ5、図7.1(b)、よくある誤解、確認問題7.1(3)]),
)

#nextsec([第8節　アンペールの法則の使い方])[
  次の節では、対称性から磁場の向きと大きさの決まり方を見きわめ、アンペールの法則で、太い導線、同軸ケーブル、ソレノイド、面に広がった電流の磁場を、積分なしで求めます。
]
]
