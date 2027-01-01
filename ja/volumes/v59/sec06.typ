#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 流線のデータは checks/fig_potflow.py でつくる（流れ関数 ψ の等高線と、よどみ点から出る流線）。
// 長さの単位は円柱の半径 a（平らな翼では弦の 1/4）。
#let pf = json("potflow.json")

// ── 図 ─────────────────────────────────────────────
// 図6.1：円柱のまわりの流線。(a) 循環なし Φ = U(z + a²/z)。(b) 時計回りの循環 Γ = 2πaU を加えた流れ。
// (b) では、よどみ点が θ = −30°、−150° に移り、多くの流線が円柱の上を通る。
#let fig61 = {
  let panel(d, circ) = cetz.canvas(length: 0.92cm, {
    import cetz.draw: *
    let sl = (paint: c.blue, thickness: 0.75pt)
    for l in d.lines { line(..l, stroke: sl) }
    for l in d.dividing { line(..l, stroke: sl) }
    for a in d.arrows { arr((a.at(0), a.at(1)), (a.at(2), a.at(3)), color: c.blue, w: 0.75pt, s: 0.42) }
    circle((0, 0), radius: 1, fill: luma(232), stroke: (paint: c.ink, thickness: 0.8pt))
    for s in d.stag { circle((s.at(0), s.at(1)), radius: 0.065, fill: c.red, stroke: none) }
    if circ {
      arc((0, 0), start: 150deg, stop: 30deg, radius: 0.55, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
      content((0, -0.08), lab(size: 8pt, fill: c.orange)[$Gamma$])
    }
  })
  grid(columns: (auto, auto), column-gutter: 0.8cm, row-gutter: 4pt, align: center,
    panel(pf.cyl0, false), panel(pf.cyl1, true),
    text(size: 9pt)[(a) 循環なし], text(size: 9pt)[(b) 時計回りの循環$Gamma = 2 pi a U$])
}

// 図6.2：迎え角 α = 10° の平らな翼（弦 c = 4a）のまわりの流線。循環はクッタの条件 Γ = π c U sin α。
// 流れが右向きになるよう、全体を −α 回して描く。前のよどみ点は下の面（板の座標で x = −2a cos 2α）。
#let fig62 = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let d = pf.plate
  let sl = (paint: c.blue, thickness: 0.75pt)
  for l in d.lines { line(..l, stroke: sl) }
  for l in d.dividing { line(..l, stroke: sl) }
  for a in d.arrows { arr((a.at(0), a.at(1)), (a.at(2), a.at(3)), color: c.blue, w: 0.75pt, s: 0.42) }
  line(d.lead, d.trail, stroke: (paint: c.ink, thickness: 2.2pt))
  circle(d.front, radius: 0.065, fill: c.red, stroke: none)
})

#opener(no: 6, title: [ポテンシャル流], subtitle: [渦も湧き出しもない平面の流れを正則関数で表す])

#goals(time: [100〜120分],
  [渦がなく縮まない流れが、速度ポテンシャルのラプラス方程式で決まること（#strong[ポテンシャル流]）を説明し、平面の流れを複素ポテンシャルで書ける],
  [円柱のまわりの流れの表面の圧力をベルヌーイの定理で求め、流れの向きの力が0になること（ダランベールのパラドックス）を示せる],
  [循環のある物体にはたらく#strong[揚力] $rho U Gamma$を導き、ジューコフスキーの変換とクッタの条件で、平らな翼の揚力を見積もれる],
)

#prereq[#box[第4節]（ベルヌーイの定理）、#box[第5節]（ケルビンの循環定理）、#box[第16巻第4節]（渦なしの場）、#box[第25巻第4・13節]（複素ポテンシャル、等角写像）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

オイラー方程式は速度の2#sym.wj;次の項$(bold(v) dot nabla) bold(v)$を含み、一般には解くのが大変です。ところが、静かな空気の中を物体が進むときのように、はじめに渦のない流れは、粘りけがなければ渦のないままです（#box[第5節]）。

渦がなければ、速度は1~つの関数の勾配で書け、その関数は線形なラプラス方程式を満たします。平面の流れなら#box[第25巻]の複素関数がそのまま使え、円柱や翼のまわりの流れと、翼が浮く力が計算できます。

#recall(src: [#box[第5節]、#box[第16巻第4節]、#box[第25巻第4・13節]])[
  - ケルビンの循環定理（#box[第5節]）：粘りけがなく、密度が圧力だけで決まり、体積力が保存力なら、渦のない流れは渦のないままです。密度が一定で定常なら$p slash rho + v^2 slash 2 + g z$がどの流線でも同じです（確認問題5.3）。
  - 渦なしの場（#box[第16巻第4節]）：単連結な領域（どの閉じた道も、領域から出ずに1#sym.wj;点まで縮められる領域。平面なら穴のない領域）では、回転が0の場は勾配で書けます。
  - 複素ポテンシャル（#box[第25巻第4節]）：湧き出しも渦もない平面の場$bold(F) = nabla phi$と流れ関数$psi$から作った$Phi = phi + upright(i) psi$は正則で、$dif Phi slash upright(d) z = F_x - upright(i) F_y$、$psi$が一定の線が流線です。渦$-upright(i) (Gamma slash 2 pi) log z$は反時計回りに回る場で、$phi$は1~周で$Gamma$増えます。
  - 等角写像（#box[第25巻第13節]）：正則な写像$w = f(z)$は$f' != 0$の点で角を保ち、複素ポテンシャル$Phi(w)$から複素ポテンシャル$Phi(f(z))$が作れます。
]

#part[ポテンシャル流]

#step(1, [渦のない流れは、1~つの関数で決まる])[
  渦のない流れ（#h(1.2pt)$nabla times bold(v) = bold(0)$）は、単連結な領域では、#box[第16巻第4節]の定理から、ある関数の勾配で書けます。流体では、マイナスをつけずに
  $ bold(v) = nabla phi $
  と書く習慣です。流体が縮まないなら$nabla dot bold(v) = 0$なので、$phi$は
  $ nabla^2 phi = (partial^2 phi) / (partial x^2) + (partial^2 phi) / (partial y^2) + (partial^2 phi) / (partial z^2) = 0 $
  を満たします（ラプラス方程式）。3~つの成分をもつ速度が、1~つの関数で決まります。

  境界の条件は2~つです。止まっている物体の表面では、流体が面を通り抜けないので、面の法線の向きの速度が0です（$hat(bold(n)) dot nabla phi = 0$）。

  粘りけのない流体は面に沿って滑ってよいので、面に沿った速度は0でなくてかまいません。遠くでは、速度が一様な流れに近づきます。
]

#definition(title: [定義　ポテンシャル流])[
  速度が、ある関数$phi$の勾配で$bold(v) = nabla phi$と書ける流れを、#strong[ポテンシャル流]（potential flow）と呼びます。

  $phi$を#strong[速度ポテンシャル]（velocity potential）と呼びます。

  ポテンシャル流には渦がなく、流体が縮まないなら、$phi$はラプラス方程式$nabla^2 phi = 0$を満たします。
]

#readeq[
  - #strong[意味]：オイラー方程式の2#sym.wj;次の項に悩まずに、線形なラプラス方程式を解けば速度がわかり、解を足し合わせて複雑な流れも作れます。圧力は、そのあとでベルヌーイの定理から求めます。渦がないので、その値は流線によらず同じです。
  - #strong[単位]：$phi$を長さ（m）で微分すると速度（#box[m/s]）になるので、$phi$は$"m²/s"$です。
  - #strong[使える範囲]：水や空気の速い流れでは、粘りけを無視できないのは、物体の表面のごく近くの薄い層と、物体の後ろの渦の多い領域です（#box[第9節]・#box[第10節]）。それ以外では、よい近似になります。
]

#step(2, [平面の流れと複素ポテンシャル])[
  ここからは、長い翼の断面のまわりのように、奥行き（紙面に垂直な向き）にどこでも同じ平面の流れを考え、複素数$z = x + upright(i) y$で点を表します（この先の$z$は高さではありません）。

  水面の変形を考えないときは、圧力から静水圧を引いて重力の項を消せます。渦も湧き出しもない平面の流れを複素ポテンシャル$Phi = phi + upright(i) psi$で表すと、速度は
  $ (dif Phi) / (dif z) = v_x - upright(i) v_y $
  です。物体の表面は流体が通り抜けないので流線で、その上で$psi$は一定です。問題は「表面で$psi$が一定で、遠くで一様な流れになる正則関数$Phi$を見つける」ことになります。
]

#part[円柱のまわりの流れ]

#step(3, [円柱の表面の速さと圧力])[
  半径$a$の円柱を、右向きの一様な流れに置きます。遠方の速さを$U$とすると、#box[複素ポテンシャル]は
  $ Phi = U (z + a^2 / z) quad (|z| >= a) $
  です。#h(1.2pt)$|z|$が大きいと$a^2 slash z$は小さく、$Phi approx U z$の一様な流れです。円の上の点を$z = a upright(e)^(upright(i) theta)$と書くと$a^2 slash z = a upright(e)^(-upright(i) theta)$なので、$Phi = 2 U a cos theta$は実数で、$psi = 0$です。円は流線です。

  表面の速度は、$z = a upright(e)^(upright(i) theta)$を入れて、$upright(e)^(upright(i) theta) - upright(e)^(-upright(i) theta) = 2 upright(i) sin theta$を使うと
  $ (dif Phi) / (dif z) = U (1 - a^2 / z^2) = U (1 - upright(e)^(-2 upright(i) theta)) = 2 upright(i) U sin theta thin upright(e)^(-upright(i) theta) $
  です。共役$v_x + upright(i) v_y = -2 upright(i) U sin theta thin upright(e)^(upright(i) theta)$は、半径の向き$upright(e)^(upright(i) theta)$を$90 degree$~回した向きなので、表面の速度は円の接線の向きで、大きさは$2 U |sin theta|$です。

  前と後ろの点（$theta = pi$と$0$）では流れが止まり（よどみ点）、真上と真下では、遠くの流れの2~倍の速さ$2 U$になります。図6.1の（a）で確かめられます。

  遠くの圧力を$p_infinity$とすると、ベルヌーイの定理から、表面の圧力は
  $ p = p_infinity + 1/2 rho U^2 - 1/2 rho (2 U sin theta)^2 = p_infinity + 1/2 rho U^2 (1 - 4 sin^2 theta) $
  です。前と後ろのよどみ点でいちばん高く（$p_infinity + rho U^2 slash 2$）、真上と真下でいちばん低く（$p_infinity - 3 rho U^2 slash 2$）なります。
]

#zu("6.1", fig61, [円柱のまわりの流線（遠くの流れは右向き、赤い点はよどみ点）。（a）循環のない流れは、上下にも前後にも対称。（b）時計回りの循環$Gamma = 2 pi a U$を加えると、上を通る流れが速くなり、よどみ点は円の下側（$theta = -30 degree$と$-150 degree$）に移る。])

#step(4, [流れの向きの力は0になる])[
  円柱が流体から受ける力を、表面の圧力から求めます。表面の小さな部分（幅$a dif theta$、奥行き1）は、外向きの単位法線$(cos theta, sin theta)$と逆向きに、$p a dif theta$の力で押されます。奥行きの単位長さあたりの力は
  $ F_x = -integral_0^(2 pi) p cos theta thin a dif theta, quad F_y = -integral_0^(2 pi) p sin theta thin a dif theta $
  です。$p$は$sin^2 theta$だけで決まるので、前後（$theta$と$pi - theta$）でも上下（$theta$と$-theta$）でも同じ値です。

  $cos theta$は前後で、$sin theta$は上下で符号が逆なので、どちらの積分も打ち消し合って0です。

  円柱は、流れの向きの力（抵抗）を受けません。平面の流れでは、粘りけがなく渦のない流れの中を一定の速度で進む物体は、形によらず抵抗を受けません（手が止まりやすいところの2~つめ）。

  これをダランベールのパラドックスと呼びます。現実の抵抗は、粘りけから生まれます。
]

#part[揚力]

#definition(title: [定義　揚力])[
  流れの中の物体が流体から受ける力のうち、遠くの流れの向きに垂直な成分を、#strong[揚力]（lift）と呼びます。

  流れの向きの成分は抗力（drag）と呼び、ステップ4で0になった抵抗のことです。
]

#step(5, [循環のある円柱])[
  円柱に、思い出そうの渦の符号を変えた、時計回りの渦を重ねます。
  $ Phi = U (z + a^2 / z) + upright(i) Gamma / (2 pi) log z quad (Gamma > 0) $
  渦の部分は、原点のまわりを時計回りに速さ$Gamma slash (2 pi r)$で回る流れです。この$Gamma$を時計回りの循環と呼びます（反時計回りを正とする#box[第16巻]の向きでは$-Gamma$）。

  渦の流れ関数$(Gamma slash 2 pi) ln r$は円の上で一定なので、円は流線のままです。

  表面の速度は、ステップ3の計算に渦の分$upright(i) Gamma slash (2 pi a upright(e)^(upright(i) theta))$を足して
  $ v_x - upright(i) v_y = upright(i) (2 U sin theta + Gamma / (2 pi a)) upright(e)^(-upright(i) theta) $
  です。$upright(i) upright(e)^(-upright(i) theta)$の共役$-upright(i) upright(e)^(upright(i) theta)$は時計回りの接線の向きの単位ベクトルなので、表面の流れは時計回りの向きに速度
  $ V(theta) = 2 U sin theta + Gamma / (2 pi a) $
  で流れます。真上で速く、真下で遅くなり、よどみ点（$V = 0$、$sin theta = -Gamma slash (4 pi a U)$）は円の下側に移ります。図6.1の（b）で確かめられます。
]

#step(6, [圧力から揚力を求める])[
  ベルヌーイの定理から、表面の圧力は$p = p_infinity + rho U^2 slash 2 - rho V^2 slash 2$で、
  $ V^2 = 4 U^2 sin^2 theta + (2 U Gamma) / (pi a) sin theta + Gamma^2 / (4 pi^2 a^2) $
  です。$p$は$sin theta$だけで決まるので、$F_x$はステップ4と同じく前後で打ち消し合って0です。$F_y$では、$p$の中の定数の項と$sin^2 theta$の項は上下で打ち消し合い、$sin theta$に比例する項$-rho U Gamma sin theta slash (pi a)$だけが残ります。

  $integral_0^(2 pi) sin^2 theta dif theta = pi$なので
  $ F_y = integral_0^(2 pi) (rho U Gamma) / (pi a) sin^2 theta thin a dif theta = rho U Gamma $
  です。円柱は、流れに垂直な上向きに、単位長さあたり$rho U Gamma$の力を受けます。
]

#theorem(title: [定理　クッタ-ジューコフスキーの定理])[
  密度$rho$の縮まない完全流体が、遠くで右向きに速さ$U$で流れる、渦のない定常な平面の流れの中に、物体を置きます。

  物体のまわりに時計回りの循環$Gamma$があると、物体は奥行きの単位長さあたり、上向き（流れに垂直）に大きさ
  $ L = rho U Gamma $
  の揚力を受けます。抗力は0です。
]

#readeq[
  - #strong[意味]：揚力は、物体の形によらず、流体の密度と流れの速さと循環だけで決まります（手が止まりやすいところ）。
  - #strong[向き]：流れの向きを、循環と逆の向きに$90 degree$~回した向きです。右向きの流れと時計回りの循環なら、上向きです。
  - #strong[単位]：$"kg/m³" med times "m/s" med times "m²/s" med = "N/m"$で、単位長さあたりの力です。
]

#part[翼の揚力]

#step(7, [ジューコフスキーの変換で、円を板に写す])[
  $zeta$平面の円$|zeta| = a$のまわりの流れを、等角写像
  $ z = zeta + a^2 / zeta $
  （ジューコフスキーの変換）で写します。円の上の点$zeta = a upright(e)^(upright(i) theta)$は$z = 2 a cos theta$に写るので、円は実軸の$-2 a <= x <= 2 a$、つまり長さ$4 a$の平らな板に写ります。

  円の上半分は板の上の面に、下半分は下の面に写ります。#h(1.2pt)$|zeta|$が大きいところでは$z approx zeta$で、遠くの流れは変わりません。

  板の両端（$zeta = plus.minus a$）では$dif z slash upright(d) zeta = 1 - a^2 slash zeta^2 = 0$なので角が保たれず、流れは板の縁を回りこみます。
]

#step(8, [迎え角とクッタの条件])[
  $zeta$平面で、実軸と角$alpha$をなす向きに速さ$U$で流れる一様な流れに、時計回りの循環$Gamma$を重ねます。
  $ Phi = U (zeta upright(e)^(-upright(i) alpha) + (a^2 upright(e)^(upright(i) alpha)) / zeta) + upright(i) Gamma / (2 pi) log zeta $
  円の上の点$zeta = a upright(e)^(upright(i) theta)$では、かっこの中が$2 a cos(theta - alpha)$と実数になるので、円は流線です。遠くでは$dif Phi slash upright(d) zeta$が$U upright(e)^(-upright(i) alpha)$に近づき、速度は$U (cos alpha, sin alpha)$です。

  $z$平面では、板に斜め下から角$alpha$で流れが当たります。流れを水平に見れば、板が前を$alpha$だけ上げて傾いていて、この$alpha$を迎え角と呼びます。
]

#step(9, [クッタの条件で循環を決める])[
  $z$平面の速度は、連鎖律から
  $ (dif Phi) / (dif z) = (dif Phi slash upright(d) zeta) / (dif z slash upright(d) zeta) $
  です。後ろの縁$z = 2 a$（$zeta = a$）では分母が0なので、分子が0でなければ、速さが無限大になります。現実の流体では、とがった後ろの縁を流れが回りこむことはなく、流れは後ろの縁からなめらかに離れていきます。

  これをクッタの条件と呼びます。分子が$zeta = a$で0になる条件は
  $ U (upright(e)^(-upright(i) alpha) - upright(e)^(upright(i) alpha)) + upright(i) Gamma / (2 pi a) = -2 upright(i) U sin alpha + upright(i) Gamma / (2 pi a) = 0 $
  で、板の長さ（翼の弦の長さ）を$c = 4 a$とすると
  $ Gamma = 4 pi a U sin alpha = pi c U sin alpha $
  です。クッタ-ジューコフスキーの定理から、翼の単位長さあたりの揚力は
  $ L = rho U Gamma = pi rho U^2 c sin alpha $
  です。$rho U^2 c slash 2$で割った$C_L = 2 pi sin alpha approx 2 pi alpha$を揚力係数と呼び、小さな迎え角では、揚力は迎え角に比例します。
]

#zu("6.2", fig62, [迎え角$alpha = 10 degree$の平らな翼（板）のまわりの流線。循環は、クッタの条件で決めた$Gamma = pi c U sin alpha$。流れは後ろの縁（右）からなめらかに離れていく。前のよどみ点（赤い点）は、下の面の、前の縁の少し後ろにある。])

#example("read-6",split:false,title: [小型飛行機の翼])[
  弦の長さ$c = 1.5$~m、翼の幅（左右の端から端まで）11~mの翼が、迎え角$alpha = 4 degree$、速さ$U = 50$~#box[m/s]（時速180~km）で、空気（$rho = 1.2 "kg/m³"$）の中を進みます。#box[循環は]
  $ Gamma = pi c U sin alpha = pi times 1.5 times 50 times sin 4 degree approx 16.4 "m²/s" $
  で、単位長さあたりの揚力は$L = rho U Gamma approx 9.8 times 10^2$~#box[N/m]です。翼の幅をかけると約$1.1 times 10^4$~Nで、質量$1.1 times 10^3$~kg（4人乗りの小型飛行機ほど）の重さを支えられます。

  実際の翼では、翼の両端で空気が下の面から上の面へ回りこむため、揚力はこの2~次元の見積もりより小さくなります。
]

#stuck[
  #qa(
    [#box[第5節]では循環が保たれると学びました。翼のまわりの循環はどこから来るのですか。],
    [翼のまわりの領域には翼という「穴」があるので、渦のない流れでも、翼を囲む道の循環は0でなくてかまいません。翼が動きはじめると、後ろの縁を回りこむ速い流れが、縁の近くの薄い層の粘りけで反時計回りの渦（出発渦）になって流れ去ります。翼と出発渦をいっしょに囲む道の循環は、ケルビンの循環定理のとおり0のままで、翼だけを囲む道に、時計回りの循環$Gamma$が残ります。],
  )
  #qa(
    [円柱で導いた$rho U Gamma$が、翼のような別の形でも成り立つのはなぜですか。],
    [物体が受ける力は、物体を囲む大きな円の上の圧力と、円を通って出入りする運動量からも求められます。円を大きくすると、一様な流れ$U$と、$1 slash r$で小さくなる渦の部分だけが残り、物体の形で決まる部分（$1 slash r^2$以上に速く小さくなる）は無視できます。だから力は$U$と$Gamma$だけで決まり、円柱と同じ$rho U Gamma$です。],
  )
]

#misread[
  「循環がある」と聞いて、空気が翼のまわりをぐるぐる回っていると考えるのは誤りです。図6.2のとおり、空気は翼の上と下を前から後ろへ流れていくだけで、翼を1~周する粒子はありません。

  循環は、一様な流れに重ねた渦の成分のことで、翼の上の流れが速く、下が遅いという速さのちがいを表しています。翼のまわりの流れに、渦度はありません。
]

#summary[渦のない縮まない流れは$nabla^2 phi = 0$で決まり、平面では複素関数で書けます。\ 揚力は循環$Gamma$に比例して$rho U Gamma$、抗力は0で、翼の$Gamma$はクッタの条件で決まります。]

#exercise("E6-0", [よどみ点が1つになるとき],kind:[例題])[
半径$a$の円柱に右向きの一様な流れを当てます。遠くの速さを$U$に保ち、時計回りの循環$Gamma$を0から増やします。

表面の2つのよどみ点が重なる位置と、そのときの単位長さあたりの揚力を求めてください。流体の密度は$rho$です。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  半径$a$の円柱のまわりの流れ$Phi = U (z + a^2 slash z)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Phi$の実部$phi$がラプラス方程式を満たし、渦がなく縮まない流れの速度ポテンシャルになっていることを、$Phi$が正則であることから説明しなさい。],
    [(2)　表面の圧力を$p = p_infinity + (rho U^2 slash 2) C_p$と書くとき、$C_p$を$theta$で表し、$p = p_infinity$となる点の$theta$をすべて求めなさい。],
    [(3)　速さ10~#box[m/s]の風（$rho = 1.2 "kg/m³"$）の中の円柱で、前のよどみ点と真上の点の圧力の差はいくらですか。],
  )
]

#exercise("s6.2", [6.2])[
  時計回りの循環のある円柱$Phi = U (z + a^2 slash z) + upright(i) (Gamma slash 2 pi) log z$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$Gamma = 2 pi a U$と$Gamma = 4 pi a U$のそれぞれで、表面のよどみ点の位置（$theta$）を求めなさい。],
    [(2)　ステップ6の積分$F_y = -integral_0^(2 pi) p sin theta thin a dif theta$を、$V^2$の3~つの項ごとに計算して、$F_y = rho U Gamma$を確かめなさい。流れの向きの力$F_x = -integral_0^(2 pi) p cos theta thin a dif theta$も項ごとに計算して、0になることを示しなさい。],
    [(3)　長さ2.0~mの回転する円柱を、速さ5.0~#box[m/s]の風（$rho = 1.2 "kg/m³"$）の中に置きました。まわりの流れの時計回りの循環が$Gamma = 3.0 "m²/s"$のとき、円柱全体が受ける揚力はいくらですか。],
  )
]

#exercise("s6.3", [6.3])[
  ジューコフスキーの変換$z = zeta + a^2 slash zeta$と、平らな翼の揚力を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$zeta = (a + h) upright(e)^(upright(i) theta)$（$h$は小さな正の数、$0 < theta < pi$）の像の虚部が正になることを示し、円の上半分のすぐ外が板の上の面に写ることを確かめなさい。],
    [(2)　ステップ8の$Phi$で、前の縁（$zeta = -a$）での$dif Phi slash upright(d) zeta$を求め、クッタの条件の循環$Gamma = 4 pi a U sin alpha$では、前の縁の速さが無限大のままであることを確かめなさい（$alpha != 0$）。],
    [(3)　弦の長さ1.0~m、翼の幅15~mのグライダーが、速さ25~#box[m/s]で、質量300~kgの機体を支えて水平に飛んでいます。2~次元の結果$L = pi rho U^2 c sin alpha$を翼の幅全体で使って、必要な迎え角を見積もりなさい（$rho = 1.2 "kg/m³"$）。],
  )
]

#deepdive[
  円柱が抵抗を受けないという結論は、1752~年にダランベールが示し、長く謎とされました。1904~年にプラントルは、粘りけを無視できないのは表面のごく近くの薄い層（境界層）だけで、その層が表面からはがれると、後ろに渦の多い領域ができて抵抗が生まれることを示しました（#box[第9節]・#box[第10節]）。

  揚力の理論は、1902~年にクッタが、1906~年にジューコフスキーが独立に作りました。写す円を、$zeta = a$を通したまま中心を左上へ少しずらすと、前の縁が丸く、後ろの縁がとがった、反りのある翼の形（ジューコフスキー翼）が得られ、前の縁で速さが無限大になる問題も避けられます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([渦がなく縮まない流れが速度ポテンシャルのラプラス方程式で決まることを説明し、平面の流れを複素ポテンシャルで書ける], [ステップ1・2、定義（ポテンシャル流）、式を読む（1~つめ）、確認問題6.1（1）]),
  ([円柱のまわりの流れの表面の圧力を求め、流れの向きの力が0になることを示せる], [ステップ3・4、図6.1（a）、確認問題6.1・6.2（2）]),
  ([揚力$rho U Gamma$を導き、平らな翼の揚力を見積もれる], [ステップ5〜9、定義（揚力）、定理、式を読む（2~つめ）、図6.1（b）・図6.2、#study-ref("read-6")[解説例「小型飛行機の翼」]、手が止まりやすいところ、よくある誤解、確認問題6.2・6.3]),
)

#nextsec([第7節　ナビエ-ストークス方程式])[
  ここまでは、粘りけを無視してきました。次の節では、流体の中の摩擦（粘性）を応力テンソルに入れて、粘りけのある流体の運動方程式を導きます。

  板の縁のように、粘りけがなければ速さが無限大になるところで何が起きるかも、粘性から考えます。
]
]
