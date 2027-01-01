#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：(a) 磁気圧：磁力線の混んだ（磁場の強い）ほうから、すいた（弱い）ほうへ押す力。
// (b) 張力：曲がった磁力線を、曲がりの中心の向きへ引いてまっすぐにしようとする力。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  for x in (0, 0.22, 0.46, 0.75, 1.12, 1.6) {
    line((x, 0), (x, 1.7), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.3))
  }
  line((0.35, 0.85), (1.45, 0.85), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((0.8, -0.12), anchor: "north", lab(size: 8pt)[(a) 磁気圧])
  content((1.36, 1.0), anchor: "south", lab(size: 8pt, fill: c.red)[力])
  // (b)
  let x0 = 3.0
  for dy in (0, 0.35, 0.7) {
    line(..range(0, 41).map(j => { let x = 2.4 * j / 40; (x0 + x, 0.3 + dy + 0.45 * calc.sin(calc.pi * x / 2.4)) }), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.3))
  }
  line((x0 + 1.2, 1.62), (x0 + 1.2, 1.17), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((x0 + 1.32, 1.62), anchor: "west", lab(size: 8pt, fill: c.red)[張力])
  content((x0 + 1.2, -0.12), anchor: "north", lab(size: 8pt)[(b) 磁力線の張力])
})

// 図5.2：アルヴェン波。z の向きの磁力線が、x の向きに正弦波の形でずれる（ξ = A sin kz）。
// 流体の速度 v_x = −Aω cos kz（右へ進む波の、ある時刻）を赤の矢印で示す。磁力線は流体とともに動く。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 0.28
  let k = 2 * calc.pi / 4.0
  for y0 in (0.0, 0.8, 1.6) {
    line(..range(0, 81).map(j => { let z = 6.0 * j / 80; (z, y0 + A * calc.sin(k * z)) }), stroke: (paint: c.blue, thickness: 0.9pt))
  }
  for z in (0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0) {
    let v = -0.45 * calc.cos(k * z)
    if calc.abs(v) > 0.05 {
      line((z, 0.8 + A * calc.sin(k * z)), (z, 0.8 + A * calc.sin(k * z) + v), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
    }
  }
  line((0, -0.65), (1.0, -0.65), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((1.05, -0.65), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(B)_0$（$z$の向き）])
  line((4.0, -0.65), (5.2, -0.65), stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((5.25, -0.65), anchor: "west", lab(size: 8pt)[伝わる向き（$v_"A"$）])
  content((6.15, 2.0), anchor: "west", lab(size: 8pt, fill: c.blue)[磁力線])
  content((6.15, 0.8), anchor: "west", lab(size: 8pt, fill: c.red)[流体の速度])
})

#opener(no: 5, title: [磁気流体力学とアルヴェン波], subtitle: [電気をよく通す流体は、磁力線と一体になって動く])

#goals(time: [90〜110分],
  [プラズマを導電性の流体とみなし、オームの法則とマクスウェル方程式から#strong[磁気流体力学]の誘導方程式を導ける],
  [ローレンツ力を#strong[磁気圧]と磁力線の張力に分け、電気伝導度が大きいとき磁力線が流体とともに動くこと（#strong[磁束の凍結]）を、ケルビンの循環定理とくらべて説明できる],
  [一様な磁場に沿って伝わる#strong[アルヴェン波]を導き、その速さを見積もれる],
)

#prereq[#box[第59巻第5・7節]（渦度とケルビンの循環定理、ナビエ-ストークス方程式）、#box[第19巻第1節]（電気伝導度とオームの法則）、#box[第20巻第1・3節]（運動起電力、ファラデーの法則の微分形）、#box[第21巻第3節]（マクスウェル方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

太陽の表面に見えるループ状の明るいガスは、磁力線に沿って並んでいます。ガスが磁場に沿って閉じこめられているのです。

電気をよく通すプラズマの中では、磁場とガスはばらばらには動けません。ガスが動けば磁力線が引きずられ、磁力線が張っていればガスが押しもどされます。

#box[第4節]では1~つの粒子の運動を見ましたが、この節では、プラズマ全体を、電気をよく通す1~つの流体として扱います。

#box[第59巻]の流体の式に、電流と磁場の力を加え、流体と磁場が一体になって動くようすと、磁力線を弦のように伝わる波を導きます。

#recall(src: [#box[第59巻第5・7節]、#box[第19巻第1節]、#box[第20巻第1・3節]、#box[第21巻第3節]])[
  - ナビエ-ストークス方程式（#box[第59巻第7節]）：密度$rho$、速度$bold(v)$、圧力$p$、粘性率$eta$が一様で縮まない流体では$rho thin upright(D) bold(v) slash upright(D) t = -nabla p + eta nabla^2 bold(v) + ("ほかの体積力")$です。
  - 渦度とケルビンの循環定理（#box[第59巻第5節]）：渦度は$bold(omega) = nabla times bold(v)$です。粘りけがなく、密度が圧力だけで決まり、体積力が保存力の流れでは、流体とともに動く閉じた道の循環$integral.cont bold(v) dot dif bold(r)$（ストークスの定理で、道が囲む面を通る渦度の流束）は時間によりません。また、$(bold(v) dot nabla) bold(v) = nabla (v^2 slash 2) - bold(v) times bold(omega)$です。
  - 電気伝導度とオームの法則（#box[第19巻第1節]）：止まった導体の中では、電流密度は$bold(J) = sigma bold(E)$で、$sigma$が電気伝導度です。
  - 運動起電力とファラデーの法則（#box[第20巻第1・3節]）：止まった磁場の中を動く閉じた導線には、起電力$integral.cont thin (bold(v) times bold(B)) dot dif bold(r) = -upright(d) Phi slash upright(d) t$が生まれます（$Phi$は導線を通る磁束で、変わるのは導線が動くため）。微分形は$nabla times bold(E) = -partial bold(B) slash partial t$です。
  - マクスウェル方程式（#box[第21巻第3節]）：$nabla dot bold(B) = 0$、#h(1.2pt)$nabla times bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) slash partial t$などです。
]

#part[磁気流体力学の式]

#step(1, [1~つの流体とみなす])[
  プラズマの質量はほとんどイオンがもつので、密度$rho$と速度$bold(v)$はイオンの流れで決まります。

  準中性で電荷密度はほとんど0なので、体積あたりにはたらく電気の力は無視でき、電流密度$bold(J)$が受ける磁場の力$bold(J) times bold(B)$が残ります。

  運動方程式は、ナビエ-ストークス方程式にこの力を加えて
  $ rho (upright(D) bold(v)) / (upright(D) t) = -nabla p + bold(J) times bold(B) + eta nabla^2 bold(v) $
  です。以下では、粘性の項は小さいとして落とします。落とした式は、縮む流れにも使えます（#box[第59巻]で縮まないことを使ったのは、粘性の項だけでした）。
]

#step(2, [動く流体の中のオームの法則])[
  流体とともに速度$bold(v)$で動く電荷は、力$q (bold(E) + bold(v) times bold(B))$を受けます。止まった導体で$bold(J) = sigma bold(E)$だったのは、電荷を押す力が$q bold(E)$だったからです。

  動く流体では、それを$q (bold(E) + bold(v) times bold(B))$にかえて
  $ bold(J) = sigma (bold(E) + bold(v) times bold(B)) $
  です。また、ゆっくり変わる現象では、マクスウェル方程式の$mu_0 epsilon_0 partial bold(E) slash partial t$の項は小さく、#h(1.2pt)$nabla times bold(B) = mu_0 bold(J)$としてよいとします（流れの速さが光速よりずっと小さいとき）。
]

#step(3, [誘導方程式])[
  ステップ2の2~つの式から電場を求めると、$bold(E) = (nabla times bold(B)) slash (mu_0 sigma) - bold(v) times bold(B)$です。これをファラデーの法則$partial bold(B) slash partial t = -nabla times bold(E)$に入れます（$sigma$は一様とします）。

  ベクトルの公式（成分で確かめられます）と$nabla dot bold(B) = 0$から
  $ nabla times (nabla times bold(B)) = nabla (nabla dot bold(B)) - nabla^2 bold(B) = -nabla^2 bold(B) $
  なので
  $ (partial bold(B)) / (partial t) = nabla times (bold(v) times bold(B)) + 1 / (mu_0 sigma) nabla^2 bold(B) $
  です。右辺の1~つめは流れが磁場を運ぶ項、2~つめは磁場が拡散方程式のようにしみ出していく項です。

  流れの速さを$U$、長さを$L$とすると、2~つの項は$U B slash L$と$B slash (mu_0 sigma L^2)$ほどで、比は$R_"m" = mu_0 sigma U L$です。これを磁気レイノルズ数（magnetic Reynolds number）と呼びます。
]

#definition(title: [定義　磁気流体力学])[
  プラズマや液体金属を、電気をよく通す1~つの流体（$sigma$は一様）とみなし、流体の連続の式、運動方程式$rho thin upright(D) bold(v) slash upright(D) t = -nabla p + bold(J) times bold(B)$、$bold(J) = (nabla times bold(B)) slash mu_0$、誘導方程式
  $ (partial bold(B)) / (partial t) = nabla times (bold(v) times bold(B)) + 1 / (mu_0 sigma) nabla^2 bold(B) $
  と$nabla dot bold(B) = 0$、圧力と密度の関係を組み合わせて、流れと磁場を一緒に扱う理論を、#strong[磁気流体力学]（magnetohydrodynamics、MHD）と呼びます。
]

#part[磁気圧と、磁束の凍結]

#step(4, [ローレンツ力を2~つに分ける])[
  ステップ2の$nabla times bold(B) = mu_0 bold(J)$を使うと、体積あたりのローレンツ力は$(nabla times bold(B)) times bold(B) slash mu_0$と書けます。#box[第59巻]の公式$(bold(v) dot nabla) bold(v) = nabla (v^2 slash 2) - bold(v) times (nabla times bold(v))$は、どんなベクトル場でも成り立つ式です。

  $bold(v)$を$bold(B)$にかえて書きなおすと
  $ bold(J) times bold(B) = 1 / mu_0 (nabla times bold(B)) times bold(B) = -nabla (B^2 / (2 mu_0)) + 1 / mu_0 (bold(B) dot nabla) bold(B) $
  です。1~つめの項は、$B^2 slash (2 mu_0)$を圧力とみなしたときの圧力の勾配の力で、磁場の強いところから弱いところへ押します。

  2~つめの項は、磁力線が曲がっているところで、曲がりの中心の向きに引く力を与え、ぴんと張った糸の張力と同じはたらきをします（図5.1）。

  磁場の強さが磁力線に沿って変わるところでは、2~つめの項は磁力線に沿った成分ももちますが、1~つめの項の沿った成分とちょうど打ち消し合います（$bold(J) times bold(B)$は$bold(B)$に垂直です）。
]

#definition(title: [定義　磁気圧])[
  ローレンツ力の一部を圧力の勾配で表すとき、磁場$B$に対応する圧力
  $ p_B = B^2 / (2 mu_0) $
  を、#strong[磁気圧]（magnetic pressure）と呼びます。プラズマの圧力$p$と磁気圧の比$beta = p slash p_B$は、磁場がプラズマを閉じこめる力の目安で、小さいほど磁場の力がまさります（#box[第36巻]の$beta = 1 slash (k_"B" T)$とは別の量です）。
]

#zu("5.1", fig51, [ローレンツ力の2~つの部分。（a）磁力線の混んだほう（磁場が強い）から、すいたほうへ押す磁気圧の力。（b）曲がった磁力線を、曲がりの中心の向きへ引く張力。])

#step(5, [磁束の凍結])[
  電気伝導度がとても大きい（$sigma -> infinity$）と、有限の電流$bold(J) = sigma (bold(E) + bold(v) times bold(B))$を保つために、$bold(E) + bold(v) times bold(B) = bold(0)$でなければなりません。このとき、流体とともに動く閉じた曲線$C$を通る磁束$Phi$の変化を考えます。

  $Phi$が変わる原因は2~つあります。1~つは、曲線が止まっていても磁場が時間とともに変わることで、ファラデーの法則からその分は$-integral.cont bold(E) dot dif bold(r)$です。

  もう1~つは、曲線が速度$bold(v)$で動き、形も変わることで、運動起電力の式（形の変わる導線でも成り立ちました）からその分は$-integral.cont thin (bold(v) times bold(B)) dot dif bold(r)$です。あわせると
  $ (dif Phi) / (dif t) = -integral.cont_C (bold(E) + bold(v) times bold(B)) dot dif bold(r) = 0 $
  です。流体とともに動くどんな曲線を通る磁束も変わらないので、磁力線は流体にはりついて、流体と一緒に動きます。
]

#definition(title: [定義　磁束の凍結])[
  電気伝導度が十分大きい（$R_"m" >> 1$）流体の中で、流体とともに動くどんな閉じた曲線を通る磁束も変わらず、磁力線が流体とともに動くことを、#strong[磁束の凍結]（frozen-in flux）と呼びます。
]

#readeq[
  - #strong[意味]　誘導方程式で拡散の項を無視すると$partial bold(B) slash partial t = nabla times (bold(v) times bold(B))$となり、磁力線は流体とともに動きます。
  - #strong[符号]：流体が磁力線をまたいで流れようとすると、$bold(E) + bold(v) times bold(B)$が0からずれ、その向きに電流が流れて、$bold(J) times bold(B)$がその流れを止める向きにはたらきます。
  - #strong[単位]：$R_"m" = mu_0 sigma U L$は$("H/m") dot ("S/m") dot ("m/s") dot "m"$で、$"H" dot "S" med = "s"$なので次元がありません。
  - #strong[確かめ]：ケルビンの循環定理とくらべます。粘りけがなく、密度が圧力だけで決まり、体積力が保存力の流体の渦度は、同じ形の式$partial bold(omega) slash partial t = nabla times (bold(v) times bold(omega))$に従い（確認問題5.2）、流体とともに動く曲線の渦度の流束（循環）が保たれました。磁場$bold(B)$は、渦度$bold(omega)$と同じように流体に運ばれます。
]

#part[アルヴェン波]

#step(6, [磁力線に沿って伝わる波])[
  密度$rho_0$の一様なプラズマに、一様な磁場$bold(B)_0 = B_0 bold(e)_z$がかかっているとします。$sigma -> infinity$とし、流体が$x$の向きに小さな速度$v_x (z, t)$で動き、磁場に$x$#sym.wj;成分$b_x (z, t)$が加わったとします。

  電流は$bold(J) = (nabla times bold(B)) slash mu_0 = (1 slash mu_0) (partial b_x slash partial z) bold(e)_y$で、小さい量の積を落とすと、力は$bold(J) times bold(B)_0 = (B_0 slash mu_0) (partial b_x slash partial z) bold(e)_x$です（流れ$v_x (z, t) bold(e)_x$は$nabla dot bold(v) = 0$で密度を変えないので、ガスの圧力は変わりません。磁気圧$(B_0^2 + b_x^2) slash (2 mu_0)$の変化は2#sym.wj;次の小ささなので、1#sym.wj;次では圧力の勾配は生まれません）。運動方程式の$x$#sym.wj;成分は
  $ rho_0 (partial v_x) / (partial t) = B_0 / mu_0 (partial b_x) / (partial z) $
  です。誘導方程式では、$bold(v) times bold(B)_0 = -v_x B_0 bold(e)_y$の回転から
  $ (partial b_x) / (partial t) = B_0 (partial v_x) / (partial z) $
  です。1~つめの式を$t$で微分して2~つめを入れると
  $ (partial^2 v_x) / (partial t^2) = B_0^2 / (mu_0 rho_0) (partial^2 v_x) / (partial z^2) $
  で、速さ$B_0 slash sqrt(mu_0 rho_0)$で$z$の向きに伝わる波の式です（図5.2）。
]

#definition(title: [定義　アルヴェン波])[
  磁場$bold(B)_0$のかかった電気をよく通す流体の中を、磁力線に沿って、流体と磁力線が横にゆれながら伝わる波を、#strong[アルヴェン波]（Alfvén wave）と呼びます。その速さ
  $ v_"A" = B_0 / sqrt(mu_0 rho_0) $
  をアルヴェン速度と呼びます。
]

#zu("5.2", fig52, [アルヴェン波。磁力線（青）が弦のように横にずれ、流体（赤の矢印）と一緒にゆれながら、磁場に沿って伝わる。])

#stuck[
  - Q：なぜ「弦のように」なのですか。
  - A：ぴんと張った弦を伝わる波の速さは、#h(1.2pt)$sqrt("張力" slash "単位長さあたりの質量")$でした。ステップ4の2~つめの項は、強さ$B_0$の磁力線が半径$R$で曲がっていると、曲がりの中心の向きに大きさ$B_0^2 slash (mu_0 R)$で、張力$T$の糸が長さあたり$T slash R$で引くのと同じ形です。つまり、磁力線には断面の単位面積あたり$B_0^2 slash mu_0$の張力があり、磁力線にはりついた流体が、単位体積あたり$rho_0$の質量を与えます。2~つの比の平方根が$sqrt(B_0^2 slash (mu_0 rho_0)) = v_"A"$で、張った弦と同じ形です。
]

#example("read-5",split:false,title: [太陽のコロナのアルヴェン速度])[
  コロナで、磁場を$B_0 = 1.0 times 10^(-3)$~T、陽子の数の密度を$1.0 times 10^15 space "m"^(-3)$とします。$rho_0 = 1.0 times 10^15 times 1.673 times 10^(-27) space "kg/m"^3 med approx 1.67 times 10^(-12) space "kg/m"^3$なので
  $ v_"A" = (1.0 times 10^(-3)) / sqrt(4 pi times 10^(-7) times 1.67 times 10^(-12)) "m/s" med approx 6.9 times 10^5 "m/s" $
  です。長さ$1.0 times 10^8$~mのループを、約145~s（2分半ほど）で伝わります。
]

#misread[
  「磁束の凍結では、磁場が流体を止めてしまうので、流体は動けない」というのは誤りです。磁力線に沿った向きには、流体は自由に流れられます。

  凍結が決めるのは、磁力線をまたぐ向きの動きで、流体がその向きに動くときは、磁力線も一緒に運ばれます。

  磁力線を曲げたり押し縮めたりするには、張力や磁気圧に逆らう仕事が必要です。
]

#summary[ローレンツ力は、磁気圧$B^2 slash (2 mu_0)$と磁力線の張力に分かれます。\ $R_"m" >> 1$では磁力線は流体に凍結し、アルヴェン波が$v_"A"$で伝わります。]

#exercise("E5-0", [磁束を保って断面を絞る],kind:[例題])[
理想磁気流体の一部を、磁場に沿った円柱として追います。長さと質量を保ったまま、半径を一様に半分にしました。磁場は軸に平行で一様です。磁気圧とアルヴェン速度はそれぞれ何倍になりますか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  磁気圧の大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1.0~Tの磁場の磁気圧を求め、1気圧（$1.013 times 10^5$~Pa）とくらべなさい。],
    [(2)　核融合の装置のプラズマで、電子とイオンの数の密度がどちらも$1.0 times 10^20 space "m"^(-3)$、温度がどちらも$1.0 times 10^8$~Kです。プラズマの圧力$p = 2 n k_"B" T$と、磁場5.0~Tの磁気圧の比$beta$を求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  渦度の式と、誘導方程式の2~つの項を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　密度が一定で、重力だけを受ける粘りけのない流体の運動方程式は
    $ (partial bold(v)) / (partial t) + (bold(v) dot nabla) bold(v) = -nabla (p / rho + g z) $
    です。$(bold(v) dot nabla) bold(v) = nabla (v^2 slash 2) - bold(v) times bold(omega)$を使って回転をとり、#h(1.2pt)$partial bold(omega) slash partial t = nabla times (bold(v) times bold(omega))$を示しなさい（勾配の回転は0です）。],
    [(2)　液体ナトリウムの実験（$sigma = 1.0 times 10^7$~#box[S/m]、$L = 1.0$~m、$U = 1.0$~#box[m/s]）と、太陽のコロナ（$sigma = 1.0 times 10^6$~#box[S/m]、$L = 1.0 times 10^7$~m、$U = 1.0 times 10^4$~#box[m/s]）の磁気レイノルズ数を求め、磁束の凍結がよく成り立つのはどちらか答えなさい。],
    [(3)　流体が止まっていて（$bold(v) = bold(0)$）、磁場が$bold(B) = B_y (x, t) bold(e)_y$のとき、ステップ2の2~つの式とファラデーの法則から$partial B_y slash partial t = (1 slash (mu_0 sigma)) partial^2 B_y slash partial x^2$を、成分を書いて導きなさい（$sigma$は一様とします）。],
  )
]

#exercise("s5.3", [5.3])[
  アルヴェン波を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　地球の近くの太陽風（陽子の数の密度$5.0 times 10^6 space "m"^(-3)$、磁場$5.0 times 10^(-9)$~T）のアルヴェン速度を求めなさい。],
    [(2)　$z$の正の向きに進む波$v_x = V cos(k z - omega t)$では、$b_x = -(B_0 slash v_"A") v_x$となることを、ステップ6の2~つの式から示しなさい（$omega = v_"A" k$）。],
    [(3)　流体の$x$の向きのずれを$xi_x$（#h(1.2pt)$partial xi_x slash partial t = v_x$）とすると、磁力線の傾き$b_x slash B_0$が$partial xi_x slash partial z$に等しいことを示し、磁力線が流体と一緒に動いていることを確かめなさい。],
  )
]

#deepdive[
  磁気流体力学には、アルヴェン波のほかに、磁気圧とガスの圧力の両方がもどす力になる、押し縮める波もあります。

  $R_"m" >> 1$でも、逆向きの磁力線が押しつけられたごく薄い層では、磁場の変化が急なので拡散の項を無視できません。そこでは磁力線がつなぎ替わり、磁場のエネルギーが一気に流れのエネルギーや熱に変わります。この現象を磁気リコネクションと呼びます。

  太陽フレアは、その例と考えられています。流れが磁場をつくり保つしくみ（ダイナモ）とあわせて、このシリーズでは扱いません。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動方程式・オームの法則・マクスウェル方程式を組み合わせて、誘導方程式を導き、磁気レイノルズ数を見積もれる], [ステップ1〜3、定義（磁気流体力学）、確認問題5.2]),
  ([ローレンツ力を磁気圧と張力に分け、磁束の凍結をケルビンの循環定理とくらべて説明できる], [ステップ4・5、定義（磁気圧、磁束の凍結）、図5.1、式を読む、よくある誤解、確認問題5.1・5.2]),
  ([アルヴェン波を導き、その速さを見積もれる], [ステップ6、定義（アルヴェン波）、図5.2、手が止まりやすいところ、#study-ref("read-5")[解説例「太陽のコロナのアルヴェン速度」]、確認問題5.3]),
)

#nextsec([第6節　ブラソフ方程式])[
  流体の見方では、各点の粒子の平均の速度だけを扱いました。次の節では、粒子の速度のばらつきまでふくめて、位置と速度の空間での粒子の分布が従う方程式を立てます。
]
]
