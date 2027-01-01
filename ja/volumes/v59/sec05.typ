#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：(a) 剛体回転 v = Ω × r と (b) 点渦 v = Γ/(2πr)。流れに置いた小さな十字（流体の粒子）を、1/8 周ごとに描く。
// (a) では十字も同じ角度だけ回る。(b) では十字の向きは変わらない（渦度 0）。
#let fig51 = {
  let panel(kind) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.15
    circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
    for k in range(0, 8) {
      let ph = k * 45deg
      let cx = R * calc.cos(ph)
      let cy = R * calc.sin(ph)
      let rot = if kind == "a" { ph } else { 0deg }
      let d = 0.2
      line((cx - d * calc.cos(rot), cy - d * calc.sin(rot)), (cx + d * calc.cos(rot), cy + d * calc.sin(rot)), stroke: (paint: c.red, thickness: 1.1pt))
      line((cx + d * calc.sin(rot), cy - d * calc.cos(rot)), (cx - d * calc.sin(rot), cy + d * calc.cos(rot)), stroke: (paint: c.blue, thickness: 1.1pt))
    }
    arc((0, 0), start: 20deg, stop: 70deg, radius: 1.6, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  })
  grid(columns: (auto, auto), column-gutter: 1.2cm, row-gutter: 4pt, align: center,
    panel("a"), panel("b"),
    text(size: 9pt)[(a) 剛体回転（$bold(omega) = 2 bold(Omega)$）], text(size: 9pt)[(b) 点渦（$bold(omega) = bold(0)$）])
}

// 図5.2：ランキン渦の速さ。r < a は剛体回転 v = (Γ/(2π a²)) r、r > a は点渦 v = Γ/(2π r)。r = a でいちばん速い。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.1
  let sy = 1.8
  line((0, 0), (5.3 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.25 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.3 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r slash a$])
  content((0.1, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$v slash v_"max"$])
  for x in (1, 2, 3, 4, 5) {
    line((x * sx, 0), (x * sx, -0.07), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  line((0, sy), (-0.07, sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.1, sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[1])
  line((0, 0), (sx, sy), stroke: (paint: c.blue, thickness: 1.2pt))
  line(..range(0, 41).map(i => { let x = 1 + 4.2 * i / 40; (x * sx, sy / x) }), stroke: (paint: c.blue, thickness: 1.2pt))
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((1.3 * sx, 0.14 * sy), anchor: "west", lab(size: 8pt, fill: c.ink)[剛体回転（$v prop r$）])
  line((1.3 * sx - 0.03, 0.14 * sy + 0.03), (0.513, 0.725), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.6 * sx, sy / 2.6 + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.ink)[点渦（$v prop 1 slash r$）])
})

#opener(no: 5, title: [渦度と循環定理], subtitle: [流体とともに動く閉じた道の循環が保たれる条件を調べる])

#goals(time: [80〜100分],
  [速度の場の回転（#strong[渦度]）を計算し、剛体のように回る流れと、回っているのに渦度が0の流れのちがいを説明できる],
  [循環と渦度をストークスの定理で結び、渦の強さを循環で表せる],
  [粘りけがなく、密度が圧力だけで決まり、体積力が保存力の流れでは、流体とともに動く閉じた道の循環が変わらないこと（#strong[ケルビンの循環定理]）を導ける],
)

#prereq[#box[第3節]（オイラー方程式）、#box[第4節]（ベルヌーイの定理）、#box[第16巻第1〜3節]（循環、回転、ストークスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

台所の流しの排水口や、竜巻、タバコの煙の輪のように、流体はしばしば渦を作ります。渦は、一度できると長く保たれ、まわりの流れを大きく変えます。

この節では、流れの回り具合を表す「渦度」を導入し、粘りけのない流体では、流れとともに動く閉じた道を回る循環が保たれることを示します。

この結果は、次の節で、渦のない流れを複素関数で解く土台になります。

#recall(src: [#box[第4節]、#box[第16巻第1〜3節]])[
  - 循環（#box[第16巻第1節]）：向きを決めた閉じた曲線$C$にそったベクトル場の線積分を、循環と呼びました（#box[第16巻]では場を$bold(E)$と書きました）。速度の場では$Gamma = integral.cont_C bold(v) dot dif bold(r)$です。
  - 回転（#box[第16巻第2節]）：速度の場の回転は
    $ nabla times bold(v) = ((partial v_z) / (partial y) - (partial v_y) / (partial z), thin (partial v_x) / (partial z) - (partial v_z) / (partial x), thin (partial v_y) / (partial x) - (partial v_x) / (partial y)) $
    です。角速度$bold(Omega)$で剛体のように回る流れでは$nabla times bold(v) = 2 bold(Omega)$でした（#box[第16巻]では角速度を$bold(omega)$と書きましたが、この巻では$bold(omega)$を渦度に使います）。
  - ストークスの定理（#box[第16巻第3節]）：面$S$と、その縁を右手の関係の向きにたどる曲線$C$について、#h(1.2pt)$integral.cont_C bold(v) dot dif bold(r) = integral_S (nabla times bold(v)) dot hat(bold(n)) dif S$です。
  - ベルヌーイの定理（#box[第4節]）：縮まない完全流体の定常な流れでは、流線に沿って$p + rho v^2 slash 2 + rho g z$が一定です。
]

#part[渦度]

#step(1, [流れの回り具合])[
  流体の粒子は、流れに運ばれながら、自分自身も回ることがあります。流れの中に小さな十字の目印を浮かべ、その回る速さを測るのが、粒子の回り具合を見る方法です。

  #box[第16巻第2節]のとおり、剛体のように回る流れでは、速度の場の回転は角速度の2~倍で、粒子そのものの回り具合を表しています。
]

#definition(title: [定義　渦度])[
  速度の場の回転
  $ bold(omega) = nabla times bold(v) $
  を、#strong[渦度]（vorticity）と呼びます。流体の粒子のまわりの小さな輪の循環を、輪の面積でわったものが、その面の法線の向きの渦度の成分で、粒子が回る角速度の2~倍にあたります。
]

#step(2, [渦度の例])[
  3~つの流れで渦度を計算します（確認問題5.1）。
  - 剛体回転$bold(v) = (-Omega y, Omega x, 0)$：$omega_z = partial v_y slash partial x - partial v_x slash partial y = 2 Omega$で、どこでも同じ渦度です。図5.1の（a）がこの流れです。
  - ずれる流れ$bold(v) = (gamma y, 0, 0)$：流線はまっすぐですが$omega_z = -gamma$です。上ほど速いので、十字は時計まわりに回されます。
  - 点渦：軸からの距離$r$のところを、速さ$Gamma slash (2 pi r)$で軸のまわりに回る流れです。成分では$bold(v) = (Gamma slash (2 pi)) (-y, x, 0) slash (x^2 + y^2)$で、$r != 0$では$omega_z = 0$です。流れは軸のまわりを回るのに、粒子そのものは回りません。図5.1の（b）がこの流れです。
]

#zu("5.1", fig51, [流れに浮かべた小さな十字を、1~周の8#sym.wj;分の1ごとに描いたもの。（a）剛体回転では、十字も流れと同じ角度だけ回る。（b）点渦では、十字は軸のまわりを回っても、向きは変わらない。])

#step(3, [循環と渦の強さ])[
  ストークスの定理から、閉じた道$C$の循環は、$C$を縁とする面を貫く渦度の流束に等しくなります。
  $ Gamma = integral.cont_C bold(v) dot dif bold(r) = integral_S bold(omega) dot hat(bold(n)) dif S $
  点渦の流れで、軸を1~周する半径$r$の円の循環は$(Gamma slash (2 pi r)) times 2 pi r = Gamma$で、半径によりません。$r != 0$で渦度は0なので、渦度は軸の上に集まっていて、その流束（渦の強さ）が$Gamma$だと読めます。

  実際の渦の中心には、ある太さの芯があります。半径$a$の芯の中は剛体回転、外は点渦の流れとした模型（ランキン渦）では、芯の中の渦度は、芯の断面の流束が$Gamma$になるので$omega = Gamma slash (pi a^2)$で一様、速さは$r = a$で最大になります（図5.2）。
]

#zu("5.2", fig52, [ランキン渦の速さ。芯（$r < a$）の中は剛体回転で、渦度が一様。外は点渦の流れで、渦度は0。速さは芯のふちで最大になる。])

#example("read-5",split:false,title: [竜巻の中心の圧力])[
  竜巻をランキン渦とみて、芯の半径$a = 50$~m、ふちの風の速さ$v_"max" = 50$~#box[m/s]とします。渦の強さは$Gamma = 2 pi a v_"max" approx 1.6 times 10^4 "m²/s"$、芯の中の渦度は$2 v_"max" slash a = 2.0 space "s"^(-1)$です。

  外側は渦なしで、ベルヌーイの定理がすべての流線で同じ値で使えるので（確認問題5.3）、遠くの圧力を$p_infinity$として、ふちの圧力は$p_infinity - rho v_"max"^2 slash 2$です。

  芯の中は、回る流れを支える圧力の差$dif p slash upright(d) r = rho v^2 slash r$を積分して、中心ではさらに$rho v_"max"^2 slash 2$低くなります。空気（$rho = 1.2 "kg/m³"$）では、中心の圧力は遠くより$rho v_"max"^2 = 3.0 times 10^3$~Paほど低くなります。
]

#part[ケルビンの循環定理]

#step(4, [流れとともに動く道の循環])[
  流体の粒子をつないだ閉じた道$C(t)$を考えます。道は流れとともに動き、形も変わります。その循環$Gamma(t) = integral.cont_(C(t)) bold(v) dot dif bold(r)$の変わり方を求めます。

  粒子についていくと、$bold(v)$は$upright(D) bold(v) slash upright(D) t$の割合で、線分$dif bold(r)$は両端の粒子の速度の差$dif bold(v)$の割合で変わるので
  $ (dif Gamma) / (dif t) = integral.cont_C (upright(D) bold(v)) / (upright(D) t) dot dif bold(r) + integral.cont_C bold(v) dot dif bold(v) $
  です。2~つめの積分は$integral.cont dif (v^2 slash 2) = 0$です。

  1~つめの積分に、オイラー方程式$upright(D) bold(v) slash upright(D) t = -(1 slash rho) nabla p + bold(g)$を入れます（ここでは$bold(g)$を、重力に限らない質量あたりの体積力とします）。

  体積力が保存力なら$bold(g) = -nabla Phi$と書けます（重力なら$Phi = g z$）。さらに密度が圧力だけで決まる（$rho = rho(p)$）なら、$P(p) = integral dif p slash rho(p)$とおくと$(1 slash rho) nabla p = nabla P$です。

  すると$upright(D) bold(v) slash upright(D) t = -nabla (P + Phi)$は勾配の形で、閉じた道を1~周する積分は0です。したがって$dif Gamma slash upright(d) t = 0$です。
]

#theorem(title: [定理　ケルビンの循環定理])[
  粘りけがなく、密度が圧力だけで決まり、体積力が保存力の流れでは、流体とともに動く閉じた道の循環は、時間がたっても変わりません。
]

#definition(title: [定義　ケルビンの循環定理])[
  定理の結果を、#strong[ケルビンの循環定理]（Kelvin's circulation theorem）と呼びます。
]

#readeq[
  - #strong[意味]：この定理の条件を満たす流れでは、はじめに渦度が0なら、その後も0です。流体とともに動くどんな小さな輪でも、循環が0のままだからです。
  - #strong[渦がのびると強くなる]：渦管（渦度の線を束ねた管）が流れで引きのばされて細くなると、循環$omega A$が変わらないので、渦度$omega$は大きくなります。排水口に向かう渦が速く回るのは、このためです。
  - #strong[条件]：3~つの条件のどれかがくずれると、循環は変わることがあります。粘性は渦を広げて弱め、温度のちがいで密度が圧力だけで決まらない空気では、渦が生まれます（海風や前線のまわりの渦）。
]

#stuck[
  #qa(
    [点渦の流れは、ぐるぐる回っているのに、なぜ渦度が0なのですか。],
    [渦度は、流れが中心のまわりを回ることではなく、粒子そのものが回る速さを表すからです。点渦の流れでは、流れが曲がっているので、十字の円にそった腕は反時計回りに向きを変えられます。一方、外側ほど遅く回るので、半径の向きの腕は内側の端が速く進み、時計回りに回されます。2~つの効果がちょうど打ち消し合い、図5.1（b）のように十字の向きは変わりません。],
  )
  #qa(
    [ストークスの定理で、軸を含む面を使ってよいのですか。],
    [点渦の模型では、渦度が軸の上だけに集まっていて、軸の上で速度の場がなめらかでないので、そのままでは使えません。軸のまわりに太さのある芯をもつランキン渦で考えると、芯の中の渦度の流束が$Gamma$になり、ストークスの定理がそのまま成り立ちます。点渦はその芯を細くした極限です。],
  )
]

#misread[
  「渦度が0なら、流れはどこも回っていない」は誤りです。点渦の流れのように、流れは軸のまわりを回っていても、軸の外では渦度が0のことがあります（軸を囲む道の循環は0ではありません）。

  逆に、流線がまっすぐなずれる流れのように、回って見えない流れにも渦度があります。
]

#summary[渦度$bold(omega) = nabla times bold(v)$は粒子の回り具合で、循環は渦度の流束です。\ 粘性がなく$rho = rho(p)$で体積力が保存力なら、循環は流れとともに保たれます。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  次の流れの渦度を計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　剛体回転$bold(v) = (-Omega y, Omega x, 0)$と、ずれる流れ$bold(v) = (gamma y, 0, 0)$の渦度を求めなさい。],
    [(2)　剛体回転と点渦を重ねた流れ$bold(v) = (A + B slash r^2) (-y, x, 0)$（$r^2 = x^2 + y^2$、$A$、$B$は定数）の渦度を、原点以外で求めなさい。],
    [(3)　（2）の流れで、原点を中心とする半径$r$の円と、原点を囲まない閉じた道の循環をそれぞれ求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ランキン渦（芯の半径$a$、渦の強さ$Gamma$）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　芯の中の速さ$v = Gamma r slash (2 pi a^2)$から、芯の中の渦度を求めなさい。また、芯の断面の渦度の流束が$Gamma$になることを確かめなさい。],
    [(2)　$dif p slash upright(d) r = rho v^2 slash r$を積分して、中心の圧力が遠くより$rho v_"max"^2$低いことを示しなさい（$v_"max" = Gamma slash (2 pi a)$）。],
    [(3)　浴槽の排水口の渦で、半径5.0~cmのところの水の速さが0.20~#box[m/s]でした。外側が点渦の流れなら、半径1.0~cmのところの速さはいくらですか。],
  )
]

#exercise("s5.3", [5.3])[
  オイラー方程式を使います。（1）〜（3）は密度が一様で一定な、定常な流れです。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$(bold(v) dot nabla) bold(v) = nabla (v^2 slash 2) - bold(v) times bold(omega)$を、$x$#sym.wj;成分を書いて確かめなさい。],
    [(2)　（1）とオイラー方程式から、$B = p slash rho + v^2 slash 2 + g z$が$nabla B = bold(v) times bold(omega)$を満たすことを示しなさい。],
    [(3)　渦のない流れ（$bold(omega) = bold(0)$）では、$B$が空間全体で一定になることを説明しなさい。],
    [(4)　粘りけがなく体積力が保存力でも、密度が圧力だけで決まらない流体では、$dif Gamma slash upright(d) t$はどうなりますか。ステップ4の導きをたどり、線積分で表しなさい。],
  )
]

#deepdive[
  渦の運動の法則は、1858~年にヘルムホルツが粘りけのない流体で示し（渦度の線は流体とともに動き、渦管の強さは管に沿って一定）、ケルビン（トムソン）が1869~年に循環の形にまとめました。

  ケルビンは、原子が「エーテルの中の結び目のある渦の輪」ではないかと考えたこともあります。翼が動きはじめるときに流れ去る渦（出発渦）と揚力の関係は、#box[第6節]で見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([渦度を計算し、剛体回転と、回っているのに渦度が0の流れのちがいを説明できる], [ステップ1・2、定義（渦度）、図5.1、手が止まりやすいところ（1~つめ）、よくある誤解、確認問題5.1]),
  ([循環と渦度をストークスの定理で結び、渦の強さを循環で表せる], [ステップ3、図5.2、#study-ref("read-5")[解説例「竜巻の中心の圧力」]、手が止まりやすいところ（2~つめ）、確認問題5.1（3）・5.2]),
  ([ケルビンの循環定理を導ける], [ステップ4、定理、定義（ケルビンの循環定理）、式を読む、確認問題5.3（4）]),
)

#nextsec([第6節　ポテンシャル流])[
  渦のない、縮まない流れは、ラプラス方程式を満たすポテンシャルで書けます。2~次元では複素関数を使って、円柱や翼のまわりの流れと、揚力を求めます。
]
]
