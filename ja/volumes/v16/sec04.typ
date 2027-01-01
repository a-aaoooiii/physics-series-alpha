#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：(a) 穴のない領域（灰色）。閉じた道 C（青）は、領域から出ずに少しずつ縮めて（破線）1点にできる。
// (b) 穴（白い円板。z 軸の断面）のある領域。穴を囲む道（青）は、穴を通らずには縮められない。穴を囲まない道（緑）は縮められる。
#let blob(hole) = {
  import cetz.draw: *
  let pts = range(73).map(i => {
    let u = i * 5deg
    let r = 1.35 + 0.18 * calc.cos(3 * u) + 0.08 * calc.sin(2 * u)
    (r * calc.cos(u), 0.82 * r * calc.sin(u))
  })
  line(..pts, fill: luma(232), stroke: (paint: c.line, thickness: 0.6pt), close: true)
  if hole {
    circle((0, 0), radius: 0.2, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  }
}
#let fig41 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  // (a)
  group({
    blob(false)
    circle((0.1, 0), radius: (0.85, 0.6), stroke: (paint: c.blue, thickness: 1pt))
    arr((0.95, -0.08), (0.95, 0.08), color: c.blue, w: 1pt, s: 0.6)
    circle((0.18, 0.02), radius: (0.5, 0.35), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle((0.25, 0.04), radius: (0.2, 0.14), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle((0.28, 0.05), radius: 0.035, fill: c.blue, stroke: none)
    content((-0.75, 0.55), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$C$])
    content((0, -1.55), anchor: "north", lab(size: 9pt)[(a) 穴のない領域])
  })
  // (b)
  group({
    translate((4.2, 0))
    blob(true)
    circle((0, 0), radius: (0.85, 0.6), stroke: (paint: c.blue, thickness: 1pt))
    arr((0.85, -0.08), (0.85, 0.08), color: c.blue, w: 1pt, s: 0.6)
    circle((-0.9, -0.55), radius: (0.22, 0.16), stroke: (paint: c.green, thickness: 0.9pt))
    content((-0.15, 0.635), anchor: "south", lab(size: 8.5pt, fill: c.blue)[穴を囲む道])
    content((-1.3, -1.04), anchor: "north-east", lab(size: 8.5pt, fill: c.green)[穴を囲まない道])
    content((0, -1.55), anchor: "north", lab(size: 9pt)[(b) 穴のある領域])
  })
})

#opener(no: 4, title: [渦なしの場と湧き出しなしの場], subtitle: [回転が0の場と、発散が0の場の正体])

#goals(time: [80〜100分],
  [$op("rot") (nabla phi) = bold(0)$ と $op("div") (op("rot") bold(A)) = 0$ を成分で示し、勾配の場は渦なし、回転の形の場は湧き出しなしであることを説明できる],
  [#strong[単連結]な領域では、回転が0の場（#strong[渦なしの場]）が $bold(E) = -nabla phi$ と書けることをストークスの定理で示し、$phi$ を線積分で作れる],
  [穴のある領域では回転が0でも循環が0でない場があることを、渦の場で説明し、発散が0の場（#strong[湧き出しなしの場]）が #strong[ベクトルポテンシャル]の回転で書けることを確かめられる],
)

#prereq[第2・3節（回転、ストークスの定理）、第4巻第6・10節（偏微分の順序交換、保存力とポテンシャルエネルギー）、第10巻第6節（積分記号下の微分）、第15巻第4節（ガウスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

保存力は、ポテンシャルエネルギー $U$ を使って $bold(F) = -nabla U$ と書け、3つの成分をもつ力が、1つの関数で決まりました（第4巻第10節）。

場でも、回転が0の場は、ポテンシャルの勾配で書けそうです。発散が0の場は、何かの回転で書けそうです。

そう書ければ、3つの成分をもつ場を、1つの関数や、別のベクトル場で扱えるようになります。

ところが、「回転が0なら勾配で書ける」は、場を考える領域の形によっては成り立ちません。第1節と第2節の渦の場は、$z$ 軸の外では回転が0なのに、原点を囲む円の循環は $2 pi$ でした。

この節では、どんな領域なら成り立つのかを、ストークスの定理を使って見きわめます。

#recall(src: [第4巻第6・10節、第10巻第6節、第15巻第4節])[
  - 偏微分の順序交換（第4巻第6節）：2回の偏微分がなめらかなら、偏微分の順序を入れかえても同じです。たとえば $partial^2 phi \/ partial x partial y = partial^2 phi \/ partial y partial x$ です。
  - 保存力とポテンシャルエネルギー（第4巻第10節）：線積分が道によらなければ、基準の点 $bold(r)_0$ から $bold(r)$ への線積分で $U(bold(r)) = -integral_(bold(r)_0)^(bold(r)) bold(F) dot dif bold(r)'$ を作れて、$bold(F) = -nabla U$ でした。
  - 積分記号下の微分（第10巻第6節）：被積分関数とその偏微分がなめらかなら、$(partial \/ partial x) integral_a^b f(x, s) dif s = integral_a^b (partial f \/ partial x)(x, s) dif s$ です。
  - ガウスの定理（第15巻第4節）：閉じた面 $S$ と、その中の領域 $V$ について、$integral.surf_S (bold(E) dot hat(bold(n))) dif S = integral_V (op("div") bold(E)) dif V$ です（$hat(bold(n))$ は外向き）。
]

#part[勾配の回転、回転の発散]

#step(1, [勾配の場は、回転が0])[
  なめらかな関数 $phi$ の勾配 $nabla phi$ の回転の $z$ 成分は、第2節ステップ5と同じく
  $ (partial) / (partial x) (partial phi) / (partial y) - (partial) / (partial y) (partial phi) / (partial x) = 0 $
  です。偏微分の順序を入れかえても同じだからです。ほかの成分も同じで、どんな $phi$ でも
  $ op("rot") (nabla phi) = bold(0) $
  です。
]

#step(2, [回転の場は、発散が0])[
  なめらかなベクトル場 $bold(A)$ の回転の発散を計算すると
  $ op("div") (op("rot") bold(A)) = (partial) / (partial x) ((partial A_z) / (partial y) - (partial A_y) / (partial z)) + (partial) / (partial y) ((partial A_x) / (partial z) - (partial A_z) / (partial x)) + (partial) / (partial z) ((partial A_y) / (partial x) - (partial A_x) / (partial y)) $
  です。$A_z$ を含む項は $partial^2 A_z \/ partial x partial y - partial^2 A_z \/ partial y partial x = 0$ で消え、$A_x$、$A_y$ を含む項も同じように消えます。どんな $bold(A)$ でも
  $ op("div") (op("rot") bold(A)) = 0 $
  です。第3節で見た「同じ縁の2つの面で、回転の面積分が同じ」は、この式とガウスの定理から出ます。

  2つの面を合わせた閉じた面での $op("rot") bold(A)$ の流束は、中の $op("div") (op("rot") bold(A)) = 0$ の体積積分なので、0だからです。
]

#definition(title: [定義　渦なしの場と湧き出しなしの場])[
  ある領域のどこでも $op("rot") bold(E) = bold(0)$ となる場を、その領域の#strong[渦なしの場]（irrotational field）と呼びます。

  どこでも $op("div") bold(B) = 0$ となる場を、#strong[湧き出しなしの場]（solenoidal field）と呼びます。
]

ステップ1と2から、勾配の場は渦なしで、回転の形の場は湧き出しなしです。では逆に、渦なしの場はいつも勾配で書け、湧き出しなしの場はいつも回転で書けるでしょうか。

#part[渦なしの場とポテンシャル]

#step(3, [道を縮められる領域では、循環が0])[
  渦なしの場 $bold(E)$ と、領域の中の閉じた道 $C$ を考えます。$C$ を領域から出ずに少しずつ縮めて1点にできるなら、縮めていくあいだに道が通った跡が、$C$ を縁とする面 $S$ になり、その面は領域の中にあります（図4.1(a)）。ストークスの定理から
  $ integral.cont_C bold(E) dot dif bold(r) = integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S = 0 $
  です。面の上のどこでも $op("rot") bold(E) = bold(0)$ だからです。
]

#definition(title: [定義　単連結])[
  ひとつながりの領域で、その中のどんな閉じた曲線も、領域から出ずに1点まで縮められるとき、その領域は#strong[単連結]（simply connected）だといいます。平面なら「穴のない領域」です。
]

空間全体や、球や直方体の中は単連結です。空間から $z$ 軸を除いた領域は、$z$ 軸を囲む道を縮めると軸を通ってしまうので、単連結ではありません（図4.1(b)）。

#zu("4.1", fig41, [(a) 穴のない領域では、閉じた道 $C$（青）を、領域から出ずに少しずつ縮めて（破線）1点にできる。(b) 穴（白。$z$ 軸の断面）のある領域では、穴を囲む道（青）は縮められないが、穴を囲まない道（緑）は縮められる。])

#step(4, [ポテンシャルを線積分で作る])[
  単連結な領域の渦なしの場では、ステップ3から、どんな閉じた道の循環も0です。第4巻第10節と同じ議論で、2点を結ぶ線積分は道によりません。そこで、基準の点 $bold(r)_0$ を決めて
  $ phi(bold(r)) = -integral_(bold(r)_0)^(bold(r)) bold(E) dot dif bold(r)' $
  と決めると、$phi$ は位置だけの関数になり、第4巻第10節と同じ計算で $bold(E) = -nabla phi$ です。
]

#theorem(title: [定理　渦なしの場とポテンシャル])[
  単連結な領域の渦なしの場 $bold(E)$（$op("rot") bold(E) = bold(0)$）は、どんな閉じた道の循環も0で、$bold(E) = -nabla phi$ となる関数 $phi$ があります。

  $phi$ は、定数を足す違いを除いて1つに決まります。
]

#readeq[
  - #strong[意味]：基準の点から $bold(r)$ まで進むあいだの $-bold(E) dot dif bold(r)'$ の合計です。
  - #strong[符号]：$bold(E)$ の向きに進むと、$phi$ は減ります。
  - #strong[単位]：$bold(E)$ の単位に m をかけたもの（$bold(E)$ が V/m なら V）です。
  - #strong[確かめ]：一様な場 $(E_0, 0, 0)$ では $phi = -E_0 x$ で、$-nabla phi$ が $bold(E)$ に戻ります。
]

#example("read-7",title: [ポテンシャルを、座標軸にそった道で求める])[
  $bold(E) = (2 x y, x^2 + z, y)$ を考えます。回転は
  $ (op("rot") bold(E))_z = (partial (x^2 + z)) / (partial x) - (partial (2 x y)) / (partial y) = 2 x - 2 x = 0 $
  です。同じように、$x$ 成分と $y$ 成分も0なので、空間全体（単連結）で渦なしです。原点から $(x, 0, 0)$、$(x, y, 0)$ を通って $(x, y, z)$ へ、座標軸に平行な3本の線分をたどって線積分します。
  - 1本目（$x$ の向き）：$E_x (s, 0, 0) = 0$ なので0です。
  - 2本目（$y$ の向き）：$integral_0^y E_y (x, s, 0) dif s = integral_0^y x^2 dif s = x^2 y$ です。
  - 3本目（$z$ の向き）：$integral_0^z E_z (x, y, s) dif s = y z$ です。

  したがって $phi = -(x^2 y + y z)$ で、$-nabla phi = (2 x y, x^2 + z, y) = bold(E)$ と確かめられます。
]

#part[穴のある領域と、湧き出しなしの場]

#step(5, [穴があると、渦なしでも循環が残る])[
  渦の場 $bold(E) = (-y, x, 0) \/ (x^2 + y^2)$ は、$z$ 軸を除いた領域で渦なしでした（第2節の#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]）。単連結でないので定理は使えず、実際、$z$ 軸を囲む円の循環は $2 pi$ です。

  この場は、極座標の角（第5巻第6節の $phi$。この節ではポテンシャルの $phi$ と区別して $alpha$ と書きます）を使うと、$bold(E) = nabla alpha$ と書けます（確認問題4.1）。

  ところが、角 $alpha$ は $z$ 軸のまわりを1周すると $2 pi$ だけ増えてしまい、位置だけで1つに決まる関数ではありません。

  そのため、$z$ 軸を囲む道の循環が、$alpha$ の増えた分 $2 pi$ として残ります。穴を囲まない道（図4.1(b) の緑）なら、その道の上では $alpha$ を1つに決められるので、循環は0です（第2節確認問題2.3）。
]

#step(6, [湧き出しなしの場は、回転で書ける])[
  一様な場 $bold(B)$ は、発散が0の湧き出しなしの場です。第2節ステップ6の式 $op("rot") (bold(omega) times bold(r)) = 2 bold(omega)$ で、$bold(omega) = bold(B) \/ 2$ とおくと
  $ bold(A) = 1 / 2 bold(B) times bold(r), quad op("rot") bold(A) = bold(B) $
  です。このように $bold(B) = op("rot") bold(A)$ となる $bold(A)$ を、$bold(B)$ の#strong[ベクトルポテンシャル]（vector potential）と呼びます。

  $bold(A)$ は1つには決まりません。どんな関数 $chi$ の勾配を足しても、ステップ1から $op("rot") (bold(A) + nabla chi) = op("rot") bold(A)$ だからです。

  たとえば $bold(B) = (0, 0, B)$ には、$bold(A) = (B \/ 2)(-y, x, 0)$ のほかに、$bold(A)' = (0, B x, 0)$（′ は微分の印ではありません）も使えます（確認問題4.3）。
]

#step(7, [ベクトルポテンシャルを作る])[
  空間全体（または各辺が座標軸に平行な直方体の中）で $op("div") bold(B) = 0$ のとき、ベクトルポテンシャルを実際に作れます。領域内の1点の座標から $x_0$、$z_0$ を選び、$A_z = 0$ として
  $ A_x = integral_(z_0)^z B_y (x, y, s) dif s $
  $ A_y = -integral_(z_0)^z B_x (x, y, s) dif s + integral_(x_0)^x B_z (s, y, z_0) dif s $
  とおきます。積分する2本の線分は $z$ 軸と $x$ 軸に平行なので、直方体の中なら、はみ出しません。$A_z = 0$ と微積分の基本定理から
  $ (op("rot") bold(A))_x = -(partial A_y) / (partial z) = B_x, quad (op("rot") bold(A))_y = (partial A_x) / (partial z) = B_y $
  です。$z$ 成分は、積分記号下の微分、微積分の基本定理と $op("div") bold(B) = 0$ を使って
  $ (partial A_y) / (partial x) - (partial A_x) / (partial y) & = -integral_(z_0)^z ((partial B_x) / (partial x) + (partial B_y) / (partial y)) dif s + B_z (x, y, z_0) \
  & = integral_(z_0)^z (partial B_z) / (partial s) dif s + B_z (x, y, z_0) = B_z (x, y, z) $
  です。2つ目の等号で、$op("div") bold(B) = 0$ から $partial B_x \/ partial x + partial B_y \/ partial y = -partial B_z \/ partial z$ を使いました。
]

#theorem(title: [定理　ベクトルポテンシャルの存在])[
  空間全体（または直方体の中）の湧き出しなしの場 $bold(B)$（$op("div") bold(B) = 0$）には、$bold(B) = op("rot") bold(A)$ となるベクトル場 $bold(A)$ があります。

  $bold(A)$ は、勾配 $nabla chi$ を足す違いを除いて決まります（2つの $bold(A)$ の差は渦なしなので勾配です）。
]

#misread[
  「回転が0なら、いつでも $bold(E) = -nabla phi$ と書ける」は誤りです。単連結な領域でだけ正しく、穴があると、回転が0でも穴を囲む循環が残ります（ステップ5）。

  「ベクトルポテンシャルは1つに決まる」も誤りで、勾配を足す自由があります。
]

#stuck[
  #qa(
    [空間から1点（原点）だけを取り除いた領域は、単連結ですか。],
    [単連結です。3次元では、原点を囲むように見える閉じた道も、原点をよけて縮められるので、渦なしの場は勾配で書けます。ところが、原点を囲む閉じた面（球面）は縮められません。逆2乗の場 $bold(r) \/ r^3$ は原点の外で $op("div") (bold(r) \/ r^3) = 0$ ですが、回転の形には書けません。回転の形なら閉じた面の流束は0のはずなのに（第3節）、球面の流束は $4 pi$ だからです（第15巻第7節）。],
  )
]

#summary[勾配の回転と回転の発散は、いつも0です。\ 単連結なら渦なしの場は $-nabla phi$、空間全体なら湧き出しなしの場は $op("rot") bold(A)$ です。]

#exercise("E4-0", [2つの測定値は両立するか],kind:[例題])[
全空間の場 $bold(E)=(2x+y,b x+3y,0)$ を $-nabla phi$ と書けるといいます。定数 $b$ を決め、$phi(0,0,0)=5$ を満たす $phi$ を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = (y z, x z + 2 y, x y)$ が渦なしであることを確かめ、$bold(E) = -nabla phi$ となる $phi$ を求めなさい。],
    [(2)　(1) の場の、原点から点 $(1, 1, 1)$ への線積分を、$phi$ を使って求めなさい。],
    [(3)　$x > 0$ では、極座標の角は $alpha = arctan(y \/ x)$ です。$nabla alpha = (-y, x, 0) \/ (x^2 + y^2)$ を確かめ、$z$ 軸を囲む円の循環が0でない理由を $alpha$ で説明しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) = (y^2, z^2, x^2)$ について、$op("rot") bold(A)$ と、$op("div") (op("rot") bold(A))$ を計算しなさい。],
    [(2)　$phi = x^2 y + sin z$ について、$op("rot") (nabla phi)$ を計算しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  一様な場 $bold(B) = (0, 0, B)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) = (B \/ 2)(-y, x, 0)$ と $bold(A)' = (0, B x, 0)$ の回転が、どちらも $bold(B)$ になることを確かめなさい。],
    [(2)　$bold(A) - bold(A)' = nabla chi$ となる $chi$ を求めなさい。],
    [(3)　$x y$ 平面の上の、原点を中心とする半径 $R$ の円（反時計回り）にそった $bold(A)$ の循環を、ストークスの定理で求めなさい。$bold(A)'$ では、どうなりますか。],
  )
]

#deepdive[
  まっすぐな導線を流れる電流がつくる磁場は、導線の外では渦の場と同じ形で、回転が0です。それでも導線を囲む道の循環は、電流に比例して0になりません（第19巻第7節「アンペールの法則」）。

  ベクトルポテンシャルに勾配を足す自由は、電磁気学でゲージの自由と呼ばれます（第21巻第7節「ゲージ変換」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([勾配の回転と回転の発散が0であることを、成分で示せる], [ステップ1・2、渦なしの場と湧き出しなしの場の定義、確認問題4.2]),
  ([単連結な領域で、渦なしの場のポテンシャルを線積分で作れる], [ステップ3・4、単連結の定義、図4.1、定理、#study-ref("read-7")[解説例「ポテンシャルを、座標軸にそった道で求める」]、確認問題4.1]),
  ([穴のある領域の渦の場を説明し、ベクトルポテンシャルを確かめられる], [ステップ5〜7、定理、よくある誤解、手が止まりやすいところ、確認問題4.1・4.3]),
)

#nextsec([第5節　曲線座標の勾配と発散])[
  ここまでは、直交座標 $(x, y, z)$ で書きました。球や円柱の形の問題では、球座標や円筒座標のほうが楽です。次の節では、勾配と発散を曲線座標で書き直します。
]
]
