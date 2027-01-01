#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1(a)：長いソレノイドを軸の向きから見た図。中の磁場は紙面の裏から表（⊙、緑）、外は0。
// ベクトルポテンシャル（青）は円にそって反時計回りに回り、中では s に比例、外では 1/s で弱まる。
#let fig91a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.8
  circle((0, 0), radius: R, fill: c.green.lighten(90%), stroke: (paint: c.orange, thickness: 1.2pt))
  // 磁場の印は、A の矢印（半径 0.5 の円の上、30°〜60° など）と重ならない位置に置く
  let marks = ((0, 0),) + (90deg, 210deg, 330deg).map(t => (0.22 * calc.cos(t), 0.22 * calc.sin(t))) + (0deg, 120deg, 240deg).map(t => (0.66 * calc.cos(t), 0.66 * calc.sin(t)))
  for (x, y) in marks {
    circle((x, y), radius: 0.07, fill: white, stroke: (paint: c.green, thickness: 0.7pt))
    circle((x, y), radius: 0.02, fill: c.green, stroke: none)
  }
  // 矢印の長さ（弧の長さ）を A_φ の大きさに比例させる：中 s/R、外 R/s（R = 0.8）
  for r in (0.5, 1.2, 1.65) {
    let amag = if r <= R { r / R } else { R / r }
    let dth = 24deg * amag * 2.0 / r
    for a in (30deg, 150deg, 270deg) {
      arc((0, 0), start: a, stop: a + dth, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    }
  }
  content((1.2 * calc.cos(64deg) + 0.05, 1.2 * calc.sin(64deg) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$bold(A)$])
  content((-1.0, -0.75), anchor: "east", lab(size: 8pt, fill: c.orange)[巻き線])
  line((-0.98, -0.72), (-0.6, -0.55), stroke: (paint: c.orange, thickness: 0.4pt))
  content((0, -1.85), anchor: "north", lab(size: 8pt)[外：$bold(B) = bold(0)$、$bold(A) != bold(0)$])
})
// 図9.1(b)：A_φ(s)（μ0 n I R/2 を1とした値）。中では s/R、外では R/s。
#let fig91b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 2.2
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1), xl: [$s \/ R$], yl: [$A_phi \/ (mu_0 n I R \/ 2)$])
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(t => t, 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(t => 1 / t, 1, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt))
})

#opener(no: 9, title: [ベクトルポテンシャル], subtitle: [磁場を回転で書き、静電場と同じ方程式にする])

#goals(time: [70〜90分],
  [ビオ-サバールの法則を回転の形に書きかえ、定常電流のベクトルポテンシャル $bold(A) = (mu_0 \/ 4 pi) integral bold(J) \/ abs(bold(r) - bold(r)') dif V'$ を導ける],
  [定常電流なら $op("div") bold(A) = 0$ となることを示し、$nabla^2 bold(A) = -mu_0 bold(J)$ を、静電ポテンシャルとの対応から導ける],
  [#strong[磁束]をベクトルポテンシャルの循環で表し、長いソレノイドの外で $bold(B) = bold(0)$ でも $bold(A) != bold(0)$ であることを説明できる],
)

#prereq[第1・4・6・7・8節（定常電流、ビオ-サバールの法則、$bold(G)$、積分の中の微分、ソレノイドの磁場）、第16巻第3・4・7節（ストークスの定理、ベクトルポテンシャル、ベクトル解析の公式）、第17巻第8・9節（ポテンシャルの重ね合わせ、ポアソン方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

静電場は、静電ポテンシャル $phi$ の勾配で $bold(E) = -nabla phi$ と書けました。ベクトル3成分の電場の代わりに、1成分の $phi$ を求めればよく、$phi$ は重ね合わせの積分やポアソン方程式で求められました（第17巻第8・9節）。

磁場は湧き出しのない場（第6節）なので、ベクトルポテンシャル $bold(A)$ の回転で $bold(B) = op("rot") bold(A)$ と書けます（第16巻第4節）。

この節では、電流から $bold(A)$ を直接つくる式を導き、$bold(A)$ の各成分が、静電ポテンシャルとまったく同じ方程式を満たすことを示します。

#recall(src: [第6・7節、第16巻第4・7節、第17巻第8・9節])[
  - $bold(G)$ と勾配（第6節）：$bold(G) = (bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3 = -nabla (1 \/ abs(bold(r) - bold(r)'))$ です。$1 \/ abs(bold(r) - bold(r)')$ は差 $bold(r) - bold(r)'$ で決まるので、$bold(r)'$ で微分（$nabla'$）すると、符号だけが変わります。
  - ベクトルポテンシャル（第16巻第4節）：$bold(B) = op("rot") bold(A)$ となる $bold(A)$ です。湧き出しのない場にはあり、勾配 $nabla chi$ を足す違いを除いて決まります。一様な磁場には $bold(A) = (1 \/ 2) bold(B) times bold(r)$ が使えました。
  - ベクトル解析の公式（第16巻第7節）：
    $ op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E), quad op("div") (f bold(E)) = f op("div") bold(E) + nabla f dot bold(E) $
    $ op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) $
  - ポアソン方程式（第17巻第8・9節）：$phi(bold(r)) = (1 \/ (4 pi epsilon_0)) integral rho(bold(r)') \/ abs(bold(r) - bold(r)') dif V'$ は、$nabla^2 phi = -rho \/ epsilon_0$ を満たします。
]

#part[電流からベクトルポテンシャルをつくる]

#step(1, [ビオ-サバールの式を、回転の形に書く])[
  回転の公式 $op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E)$ を、$f = 1 \/ abs(bold(r) - bold(r)')$、$bold(E) = bold(J)(bold(r)')$ として、$bold(r)$ について使います。$bold(J)(bold(r)')$ は $bold(r)$ によらない定数のベクトルなので、回転は $bold(0)$ です。$nabla f = -bold(G)$ なので
  $ op("rot") (bold(J)(bold(r)')) / abs(bold(r) - bold(r)') = nabla 1 / abs(bold(r) - bold(r)') times bold(J)(bold(r)') = -bold(G) times bold(J) = bold(J) times bold(G) $
  です。これはビオ-サバールの式 $bold(B) = (mu_0 \/ 4 pi) integral bold(J)(bold(r)') times bold(G) dif V'$（第4・6節）の被積分関数です。回転を積分の外に出すと
  $ bold(B) = op("rot") bold(A), quad bold(A)(bold(r)) = mu_0 / (4 pi) integral (bold(J)(bold(r)')) / abs(bold(r) - bold(r)') dif V' $
  です。$1 \/ abs(bold(r) - bold(r)')$ を微分すると、距離の2乗に反比例する大きさになりますが、第7節ステップ1で見たように、この程度なら積分は有限なので、微分と積分の順番を入れかえてかまいません。
]

#step(2, [発散は0])[
  発散の公式を同じように使うと、$op("div") (bold(J)(bold(r)') \/ abs(bold(r) - bold(r)')) = bold(J)(bold(r)') dot nabla (1 \/ abs(bold(r) - bold(r)'))$ です。$nabla$ を $-nabla'$ に置きかえ、$bold(r)'$ についての発散の公式 $op("div")' (f bold(J)) = f op("div")' bold(J) + nabla' f dot bold(J)$ を使うと、$ell = abs(bold(r) - bold(r)')$ として
  $ bold(J) dot nabla 1 / ell = -bold(J) dot nabla' 1 / ell = -op("div")' (bold(J) / ell) + (op("div")' bold(J)) / ell $
  です。定常電流では $op("div")' bold(J) = 0$（第1節）なので
  $ op("div") bold(A) = -mu_0 / (4 pi) integral op("div")' (bold(J) / ell) dif V' $
  です。電流のある範囲を囲む閉じた面をとり、ガウスの定理を使うと、面の上では $bold(J) = bold(0)$ なので、積分は0です（$ell = 0$ の点は、小さな球を除いて考えます。半径 $epsilon$ の球面の上では $bold(J) \/ ell$ の大きさは $1 \/ epsilon$ ほど、面積は $4 pi epsilon^2$ なので、流束は $epsilon -> 0$ で0です）。

  したがって $op("div") bold(A) = 0$ です。
]

#step(3, [ポアソン方程式])[
  $bold(A)$ の $x$ 成分
  $ A_x (bold(r)) = mu_0 / (4 pi) integral (J_x (bold(r)')) / abs(bold(r) - bold(r)') dif V' $
  は、静電ポテンシャル $phi$ の式の $1 \/ epsilon_0$ を $mu_0$ に、$rho$ を $J_x$ に置きかえたものです。第17巻第9節で $nabla^2 phi = -rho \/ epsilon_0$ を導いた計算は、$rho$ が電荷であることを使わないので、$J_x$ にもそのまま使えて、$nabla^2 A_x = -mu_0 J_x$ です。

  $y$、$z$ 成分も同じです。下の定理の $nabla^2 bold(A)$ は、直交座標の成分ごとのラプラシアンです（第16巻第7節。向きが場所で変わる基本ベクトルの成分ごとではありません）。
]

#theorem(title: [定理　定常電流のベクトルポテンシャル])[
  限られた範囲を流れる定常電流のベクトルポテンシャル
  $ bold(A)(bold(r)) = mu_0 / (4 pi) integral (bold(J)(bold(r)')) / abs(bold(r) - bold(r)') dif V' $
  は、$op("rot") bold(A) = bold(B)$、$op("div") bold(A) = 0$ を満たし、直交座標の成分ごとにポアソン方程式
  $ nabla^2 bold(A) = -mu_0 bold(J) $
  を満たします。
]

#readeq[
  - #strong[比べる]：静電場では $phi = (1 \/ 4 pi epsilon_0) integral rho \/ ell dif V'$、$nabla^2 phi = -rho \/ epsilon_0$、$bold(E) = -nabla phi$ でした。$rho \/ epsilon_0$ が $mu_0 bold(J)$ に、勾配が回転に置きかわっています。$bold(A)$ の $x$ 成分は、電流の $x$ 成分だけで決まります（$y$、$z$ も同じ）。
  - #strong[単位]：$mu_0 J \/ ell times dif V'$ は $"N/A"^2 times "A/m"^2 times "m"^2 = "N/A"$ で、$"T" = "N/(A" dot "m)"$ なので T·m です。長さで微分すると T になります。
  - #strong[確かめ]：回転の回転の公式から、$op("rot") bold(B) = op("rot") (op("rot") bold(A)) = nabla (op("div") bold(A)) - nabla^2 bold(A) = bold(0) + mu_0 bold(J)$ で、アンペールの法則（第7節）がもう1回出てきます。
]

#part[磁束とベクトルポテンシャル]

#step(4, [磁束は、ベクトルポテンシャルの循環])[
  面 $S$ を通る磁場の流束 $Phi = integral_S (bold(B) dot hat(bold(n))) dif S$ を#strong[磁束]（magnetic flux）と呼びます。

  単位は T·m² です。$bold(B) = op("rot") bold(A)$ にストークスの定理（第16巻第3節）を使うと、$S$ の縁を、法線 $hat(bold(n))$ と右手の関係の向きにたどる道を $C$ として
  $ Phi = integral_S (op("rot") bold(A)) dot hat(bold(n)) dif S = integral.cont_C bold(A) dot dif bold(r) $
  です。磁束は、縁にそった $bold(A)$ の循環で決まります。勾配 $nabla chi$ を足しても、閉じた道を1周する $nabla chi$ の線積分は0なので、右辺は変わりません。
]

#example("read-15",title: [長いソレノイドのベクトルポテンシャル])[
  半径 $R$、長さあたり $n$ 回の長いソレノイドに、$z$ 軸の正の側から見て反時計回りに電流 $I$ を流すと、中の磁場は一様な $mu_0 n I bold(e)_z$、外は $bold(0)$ です（第8節）。

  軸を中心とする半径 $s$ の円を、方位角が増える向きにたどると、ステップ4から、$bold(A)$ の循環は、円を通る磁束に等しく
  $ integral.cont bold(A) dot dif bold(r) = mu_0 n I pi s^2 quad (s <= R), quad integral.cont bold(A) dot dif bold(r) = mu_0 n I pi R^2 quad (s >= R) $
  です。外の円の循環は0ではないので、どんな $bold(A)$ をとっても、外のいたるところで $bold(A) = bold(0)$ にはなりません。

  円の向き $bold(e)_phi$ を向き、大きさが $s$ だけで決まる $bold(A) = A_phi (s) bold(e)_phi$ を探すと（添字の $phi$ は方位角の印で、静電ポテンシャルの $phi$ とは別のものです）、循環は $2 pi s A_phi$ なので
  $ A_phi = (mu_0 n I s) / 2 quad (s <= R), quad A_phi = (mu_0 n I R^2) / (2 s) quad (s >= R) $
  です（図9.1）。中では一様な磁場の $(1 \/ 2) bold(B) times bold(r)$ と同じです。外では、第16巻第4節の渦の場 $(-y, x, 0) \/ (x^2 + y^2)$ の $mu_0 n I R^2 \/ 2$ 倍で、回転は0（$bold(B) = bold(0)$）なのに、ソレノイドを囲む循環が残ります。

  この $bold(A)$ が $op("rot") bold(A) = bold(B)$、$op("div") bold(A) = 0$ を満たすことは、確認問題9.2で確かめます。
]

#zu("9.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig91a, fig91b,
    [(a) 軸の向きから見た図], [(b) $A_phi$ の大きさ],
  )
}, [(a) 長いソレノイドの中の磁場（緑、紙面の裏から表）と、ベクトルポテンシャル（青。矢印の長さは大きさに比例）。$bold(A)$ は円にそって回り、外にも残る。(b) $A_phi$ は中では $s$ に比例し、外では $1 \/ s$ で弱まる。])

#misread[
  「磁場が0のところでは、ベクトルポテンシャルも0」は誤りです。長いソレノイドの外では $bold(B) = bold(0)$ ですが、ソレノイドを囲む道の $bold(A)$ の循環は、中の磁束 $mu_0 n I pi R^2$ に等しく、0ではありません。

  $bold(B) = bold(0)$ からわかるのは、$bold(A)$ の回転が0ということだけです。
]

#stuck[
  #qa(
    [第16巻第4節では、$bold(A)$ は勾配を足す違いを除いてしか決まらない、と学びました。この節の $bold(A)$ は、そのうちのどれですか。],
    [勾配 $nabla chi$ を足しても $bold(B)$ は変わりません。この節の積分の式は、その中から、発散が0で、電流から遠いところで0になるものを選んでいます。ほかの $bold(A)$ を使ってもかまいませんが、$op("rot") (op("rot") bold(A)) = nabla (op("div") bold(A)) - nabla^2 bold(A)$ なので、ポアソン方程式 $nabla^2 bold(A) = -mu_0 bold(J)$ がそのままの形で成り立つのは、$op("div") bold(A) = 0$ のものです。],
  )
]

#summary[定常電流のベクトルポテンシャルは $bold(A) = (mu_0 \/ 4 pi) integral bold(J) \/ abs(bold(r) - bold(r)') dif V'$ で、$op("rot") bold(A) = bold(B)$ です。\ 発散は0で、各成分はポアソン方程式を満たし、磁束は $bold(A)$ の循環です。]

#exercise("E9-0", [同じ磁場を表す2つの式],kind:[例題])[
定数 $b>0$ に対して、全空間で $bold(A)_1=(0,b x,0)$、$bold(A)_2=(-b y,0,0)$ とします。どちらも同じ磁場を表すことを確かめ、$bold(A)_2-bold(A)_1=nabla chi$ となる関数 $chi$ を1つ求めてください。

2つのベクトルポテンシャルの循環は、閉じた道で違いが出ますか。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  第17巻第8節で、無限に長い直線にそった線電荷 $lambda$ のポテンシャルは、基準の距離 $s_0>0$ を決めて、直線からの距離 $s>0$ で $phi = -(lambda \/ (2 pi epsilon_0)) ln(s \/ s_0)$ と書けました。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3のポアソン方程式の対応から、$z$ 軸にそった直線電流 $I$（$+z$ の向き）のベクトルポテンシャルを書きなさい。],
    [(2)　(1) の回転を計算して、第4節の直線電流の磁場になることを確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  $z$ 軸を中心とする半径 $R$ の無限に長いソレノイドに、長さあたり $n$ 回の割合で導線を巻き、電流 $I$ を流します。内部の磁場は $+z$ 向きです。$s=sqrt(x^2+y^2)$ とします。ベクトルポテンシャルを、直交座標で書くと、中（$s <= R$）では $bold(A) = (mu_0 n I \/ 2)(-y, x, 0)$、外（$s >= R$）では $bold(A) = (mu_0 n I R^2 \/ 2)(-y, x, 0) \/ (x^2 + y^2)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　巻き線のある $s=R$ を除き、中と外で、それぞれ $op("rot") bold(A)$ と $op("div") bold(A)$ を計算しなさい。],
    [(2)　$s = R$ で、中と外の式がつながることを確かめなさい。],
    [(3)　中と外で、直交座標の成分 $A_x$、$A_y$ のラプラシアンを計算し、ポアソン方程式 $nabla^2 bold(A) = -mu_0 bold(J)$ と合うことを確かめなさい（巻き線の上は除きます）。],
  )
]

#exercise("s9.3", [9.3])[
  $z$ 軸を中心とする半径 $R$ の無限に長いソレノイドに、長さあたり $n$ 回の割合で導線を巻き、電流 $I$ を流します。内部の磁場は $+z$ 向きです。$s=sqrt(x^2+y^2)$ とします。外側 $s>R$ のベクトルポテンシャル $bold(A) = (mu_0 n I R^2 \/ (2 s)) bold(e)_phi$ について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　方位角 $alpha$ が連続に決まる範囲で、$chi = (mu_0 n I R^2 \/ 2) alpha$ とおくと、$bold(A) = nabla chi$ であることを示しなさい（$nabla alpha = bold(e)_phi \/ s$ を使ってかまいません）。],
    [(2)　(1) の $chi$ は、位置だけで1つに決まる関数ではありません。正の $z$ 軸の側から見て反時計回りに軸のまわりを1周すると $chi$ がどれだけ増えるかを求めなさい。また、位置だけで決まる関数 $chi'$（′ は微分の印ではありません）の勾配をどう足しても、外のいたるところで $bold(A) + nabla chi' = bold(0)$ にはできない理由を、ソレノイドを囲む円の循環から説明しなさい。],
  )
]

#deepdive[
  $bold(A)$ に勾配を足す自由はゲージの自由と呼ばれ、第21巻第7節「ゲージ変換」で扱います。時間とともに変わる場では、電場は $bold(E) = -nabla phi - partial bold(A) \/ partial t$ となり、$phi$ と $bold(A)$ が組になって、電場と磁場の両方を表します（第21巻第6節「ポテンシャルで書く」）。

  量子力学では、電荷をもつ粒子の運動を表す式に、$bold(B)$ ではなく $bold(A)$ が直接現れます（第41巻第9節「磁場中の荷電粒子」）。

  第8節の深追い注意のアハラノフ-ボーム効果は、#study-ref("read-15")[解説例「長いソレノイドのベクトルポテンシャル」]の「外で $bold(B) = bold(0)$ でも、ソレノイドを囲む $bold(A)$ の循環が残る」ことの現れです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ビオ-サバールの式から、ベクトルポテンシャルの積分の式を導ける], [ステップ1、定理、確認問題9.1]),
  ([$op("div") bold(A) = 0$ と、ポアソン方程式 $nabla^2 bold(A) = -mu_0 bold(J)$ を導ける], [ステップ2・3、式を読む、手が止まりやすいところ、確認問題9.2]),
  ([磁束を $bold(A)$ の循環で表し、ソレノイドの外の $bold(A)$ を説明できる], [ステップ4、#study-ref("read-15")[解説例「長いソレノイドのベクトルポテンシャル」]、図9.1、よくある誤解、確認問題9.3]),
)

#nextsec([第10節　磁気双極子])[
  最後の節では、小さな円電流を遠くから見たときのベクトルポテンシャルと磁場を求めます。電気双極子と同じ形の磁場になり、磁石のふるまいを、小さな円電流の集まりとして理解できるようになります。
]
]
