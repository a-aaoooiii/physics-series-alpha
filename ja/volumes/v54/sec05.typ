#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：超伝導体（x > 0、青の地）の表面のまわりの磁場 B(x)/B_0（青）と、電流密度 J(x)/J(0)（橙）。
// 外（x < 0）では B = B_0。中では、どちらも e^(−x/λ) で減る。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.8
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (5.2 * sx, 1.12 * sy), fill: c.blue-l, stroke: none)
  line((-2.2 * sx, 0), (5.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.6 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$x$])
  line((-2.0 * sx, sy), (0, sy), stroke: 1.0pt + c.blue)
  line(..range(0, 81).map(i => { let x = 5.0 * i / 80; (x * sx, calc.exp(-x) * sy) }), stroke: 1.0pt + c.blue)
  line(..range(0, 81).map(i => { let x = 5.0 * i / 80; (x * sx, calc.exp(-x) * 0.85 * sy) }), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((sx, -0.05), (sx, 0.05), stroke: st)
  content((sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[$lambda$])
  line((2 * sx, -0.05), (2 * sx, 0.05), stroke: st)
  content((2 * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[$2 lambda$])
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  content((-1.0 * sx, sy + 0.06), anchor: "south", lab(size: 7pt, fill: c.blue)[$B = B_0$])
  content((1.25 * sx, calc.exp(-1.0) * sy + 0.12), anchor: "south-west", lab(size: 7pt, fill: c.blue)[$B_0 ee^(-x slash lambda)$])
  content((2.9 * sx, 0.2 * sy), anchor: "south-west", lab(size: 7pt, fill: c.orange)[電流密度])
  content((-1.0 * sx, 0.35 * sy), anchor: "center", lab(size: 7pt, fill: c.sub)[外（真空）])
  content((3.6 * sx, 0.75 * sy), anchor: "center", lab(size: 7pt, fill: c.blue)[超伝導体])
})

// 図5.2：2流体模型による温度と侵入長。青：λ(T)/λ(0) = 1/√(1 − t⁴)。橙：n_s/n = 1 − t⁴（t = T/T_c）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6
  let sy = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$T slash T_"c"$])
  for (x, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, t))
  }
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  for y in (1, 2, 3, 4) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 7pt, fill: c.sub)[#y])
  }
  let tm = calc.pow(1 - 1 / 16, 0.25)
  line(..range(0, 101).map(i => { let t = tm * i / 100; (t * sx, 1 / calc.sqrt(1 - calc.pow(t, 4)) * sy) }), stroke: 1.0pt + c.blue)
  line(..range(0, 101).map(i => { let t = i / 100; (t * sx, (1 - calc.pow(t, 4)) * sy) }), stroke: 1.0pt + c.orange)
  line((sx, 0), (sx, 4.3 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.62 * sx, 1.35 * sy), anchor: "south-east", lab(size: 7pt, fill: c.blue)[$lambda(T) slash lambda(0)$])
  content((0.45 * sx, 0.8 * sy), anchor: "north-east", lab(size: 7pt, fill: c.orange)[$n_"s" slash n$])
})

#opener(no: 5, title: [ロンドン方程式], subtitle: [磁場を押し出す電流は、表面の薄い層を流れる])

#goals(time: [70〜90分],
  [完全導体の式から出発して、マイスナー効果を表す#strong[ロンドン方程式]を立て、それとアンペールの法則から、磁場が表面から#strong[侵入長] $lambda$の深さだけ入ることを導ける],
  [表面を流れる電流を求め、その合計が外の磁場の強さで決まることを説明できる],
  [ロンドン方程式をベクトルポテンシャルで書き、電子の波動関数が磁場で変わらないという見方と結びつけられる],
)

#prereq[#box[第4節]（完全導体、マイスナー効果）、#box[第16巻第4節]（ベクトルポテンシャル）、#box[第21巻第7節]（ゲージ変換）、#box[第41巻第9節]（最小結合）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第4節]で、超伝導の本当の特徴は、中の磁場を0にするマイスナー効果だとわかりました。けれども、抵抗0のドルーデ模型（完全導体）から出てくるのは「中の磁場が変わらない」ことだけで、マイスナー効果は出てきません。

マイスナー効果を表す方程式があれば、磁場が表面からどこまで入るのか、押し出すための電流がどこをどれだけ流れるのかを計算できます。

この節では、ロンドン兄弟（1935~年）にならって、完全導体の式を少しだけ変えて、マイスナー効果の方程式を立てます。

#recall(src: [#box[第4節]、#box[第16巻第4節]、#box[第21巻第7節]、#box[第41巻第9節]])[
  - 完全導体（#box[第4節]）：ドルーデ模型で$tau -> infinity$とすると$partial bold(J) slash partial t = (n e^2 slash m) bold(E)$で、ファラデーの法則と合わせて$nabla times (partial bold(J) slash partial t) = -(n e^2 slash m) partial bold(B) slash partial t$でした。アンペールの法則は$nabla times bold(B) = mu_0 bold(J)$で、#h(1.2pt)$nabla dot bold(B) = 0$なので$nabla times (nabla times bold(B)) = -nabla^2 bold(B)$です（#box[第16巻第7節]の公式）。
  - マイスナー効果（#box[第4節]）：超伝導体は、それまでの操作によらず、中の磁場を$bold(B) = bold(0)$にします。
  - ベクトルポテンシャル（#box[第16巻第4節]）：湧き出しのない場$bold(B)$は、$bold(B) = nabla times bold(A)$と書けます。また、回転が0の場は、ある関数の勾配です（単連結な領域で）。
  - ゲージ変換（#box[第21巻第7節]）：$bold(A)$に勾配$nabla chi$を足しても$bold(B)$は変わりません。これを使って$nabla dot bold(A) = 0$（クーロンゲージ）にできます。
  - 最小結合（#box[第41巻第9節]）：電荷$q$の粒子のハミルトニアンは$(hat(bold(p)) - q bold(A))^2 slash (2 m)$で、速さは$bold(v) = (bold(p) - q bold(A)) slash m$です。
]

#part[ロンドン方程式を立てる]

#step(1, [完全導体の式をもう1回見る])[
  #box[第4節]の完全導体の式$nabla times (partial bold(J) slash partial t) = -(n e^2 slash m) partial bold(B) slash partial t$は、時間の微分をくくり出すと
  $ partial / (partial t) [nabla times bold(J) + (n e^2) / m bold(B)] = bold(0) $
  と書けます。完全導体で決まっているのは、かっこの中が「時間とともに変わらない」ことだけです。

  かっこの中の値は、抵抗が消えたときの状態で決まり、それがそのまま残ります。だから、磁場の中で冷やせば磁場が残ります。
]

#step(2, [かっこの中を0とおく])[
  ロンドン兄弟は、超伝導体では、かっこの中が、いつでも0だと考えました。超伝導に加わる電子の数密度を$n_"s"$（$n_"s" <= n$）、それが運ぶ電流密度を$bold(J)_"s"$として
  $ nabla times bold(J)_"s" = -(n_"s" e^2) / m bold(B) $
  とおきます。こうすると、かっこの中は、それまでの操作によらず0になります。$bold(J)_"s"$を運ぶ電子には抵抗がないので、完全導体と同じ$partial bold(J)_"s" slash partial t = (n_"s" e^2 slash m) bold(E)$も成り立つとします。
]

#definition(title: [定義　ロンドン方程式])[
  超伝導の電流密度$bold(J)_"s"$が満たす2~つの式
  $ (partial bold(J)_"s") / (partial t) = (n_"s" e^2) / m bold(E), quad nabla times bold(J)_"s" = -(n_"s" e^2) / m bold(B) $
  を、#strong[ロンドン方程式]（London equations）と呼びます。$n_"s"$は、超伝導に加わる電子の数密度です。
]

#step(3, [磁場は表面から入って、すぐに減る])[
  アンペールの法則$nabla times bold(B) = mu_0 bold(J)_"s"$の回転をとると、左辺は$nabla times (nabla times bold(B)) = -nabla^2 bold(B)$で、右辺は2~つめのロンドン方程式から$mu_0 nabla times bold(J)_"s" = -(mu_0 n_"s" e^2 slash m) bold(B)$です。よって
  $ nabla^2 bold(B) = 1 / lambda^2 bold(B), quad lambda = sqrt(m / (mu_0 n_"s" e^2)) $
  です。完全導体の式では$partial bold(B) slash partial t$が満たしていた式を、今度は$bold(B)$そのものが満たします。超伝導体が$x > 0$を占め、外の磁場$B_0$が$z$の向き（表面に平行）のとき、$bold(B) = B(x) bold(e)_z$として$dif^2 B slash upright(d) x^2 = B slash lambda^2$です。

  奥で限りなく大きくなる解を除き、表面で外の値$B_0$につながるものは
  $ B(x) = B_0 ee^(-x slash lambda) $
  です（図5.1）。表面から$lambda$の何倍も奥では、磁場は0です。これは、どの順に操作しても同じで、マイスナー効果そのものです。
]

#definition(title: [定義　侵入長])[
  超伝導体の中で、磁場が表面から$ee^(-x slash lambda)$のように減るときの長さ
  $ lambda = sqrt(m / (mu_0 n_"s" e^2)) $
  を、#strong[侵入長]（penetration depth。ロンドンの侵入長とも呼びます）と呼びます。
]

#zu("5.1", fig51, [超伝導体（$x > 0$）の表面のまわりの磁場（青）と電流密度（橙の破線）。外では$B = B_0$で、中では、どちらも$ee^(-x slash lambda)$で減る。])

#readeq[
  - #strong[単位]：$m slash (mu_0 n_"s" e^2)$の単位は$"kg" slash ("H/m" med times "m"^(-3) med times "C"^2)$で、$"H" med = "kg·m"^2"/C"^2$を使うと$"m"^2$になり、$lambda$は長さです。$lambda$は、#box[第4節]の完全導体の長さと同じ形で、$c slash omega_"p"$にあたります。
  - #strong[大きさ]：鉛の伝導電子すべてが超伝導に加わる（$n_"s" = 1.32 times 10^29 space "m"^(-3)$）とすると、#box[第4節]と同じく約15~nmです。測った鉛の侵入長は30〜50~nmほどで、2〜3~倍ほど長くなります。理由の1つは、結晶中の電子の有効質量が自由電子の質量と異なることです。
  - #strong[$n_"s"$が小さいと]：$lambda$は長くなり、磁場が深くまで入ります。$n_"s" -> 0$では、磁場は奥まで入り、常伝導につながります。
]

#part[表面の電流と、ベクトルポテンシャル]

#step(4, [磁場を押し出す電流は、表面を流れる])[
  アンペールの法則から電流を求めます。$bold(B) = B(x) bold(e)_z$では$(nabla times bold(B))_y = -upright(d) B slash upright(d) x$なので
  $ J_y (x) = -1 / mu_0 (dif B) / (dif x) = B_0 / (mu_0 lambda) ee^(-x slash lambda) $
  です（図5.1）。電流は、表面の厚さ$lambda$ほどの層だけを、表面に平行（磁場に垂直）に流れます。表面の長さあたりの電流の合計は
  $ integral_0^infinity J_y dif x = B_0 / (mu_0 lambda) times lambda = B_0 / mu_0 = H_0 $
  で、$lambda$によりません。中の磁場を0にするには、外の磁場を打ち消す磁場をつくる電流が要り、その合計は外の磁場の強さ$H_0$だけで決まるからです。

  $lambda$は、その電流がどれだけの厚さに広がるかを決めます。
]

#example("read-7",split:false,title: [鉛の表面を流れる電流])[
  侵入長$lambda = 37$~nmの鉛に、表面に平行な磁場$B_0 = 0.040$~T（臨界磁場の半分）をかけます。表面での電流密度は
  $ J_y (0) = B_0 / (mu_0 lambda) = 0.040 / (4 pi times 10^(-7) times 3.7 times 10^(-8)) space "A/m"^2 med approx 8.6 times 10^11 space "A/m"^2 $
  です。家庭の銅線に流す電流密度（1~mm²あたり数A、つまり$10^6 space "A/m"^2$ほど）の、約100万倍です。

  長さあたりの合計は$B_0 slash mu_0 approx 3.2 times 10^4$~#box[A/m]です。
]

#step(5, [ベクトルポテンシャルで書く])[
  $bold(B) = nabla times bold(A)$を2~つめのロンドン方程式に入れると
  $ nabla times [bold(J)_"s" + (n_"s" e^2) / m bold(A)] = bold(0) $
  です。回転が0なので、かっこの中は、ある関数$u$の勾配$nabla u$と書けます。$bold(A)$を$bold(A) - (m slash (n_"s" e^2)) nabla u$に選び直しても$bold(B)$は変わらず（ゲージ変換）、かっこの中は0になります。

  電荷が保存し、電流が変わらないときは$nabla dot bold(J)_"s" = 0$なので、そのとき$nabla dot bold(A) = 0$（クーロンゲージ）です。こうして
  $ bold(J)_"s" = -(n_"s" e^2) / m bold(A) $
  と書けます。この形には、わかりやすい見方があります。最小結合では、電子（$q = -e$）の速さは$bold(v) = (bold(p) + e bold(A)) slash m$です。

  超伝導の電子の波動関数が「かたく」て、磁場をかけても変わらず、運動量の平均が$chevron.l bold(p) chevron.r = bold(0)$のままだとすると、$bold(v) = e bold(A) slash m$で
  $ bold(J)_"s" = -n_"s" e bold(v) = -(n_"s" e^2) / m bold(A) $
  となり、ロンドン方程式が出てきます。磁場で変わらない、たくさんの電子に共通の波動関数という考えは、#box[第6節]で、ギンツブルグ-ランダウ理論の秩序変数になります。
]

#theorem(title: [定理　ロンドン方程式とマイスナー効果])[
  ロンドン方程式に従う、侵入長$lambda$よりずっと厚い超伝導体の中では、磁場は$nabla^2 bold(B) = bold(B) slash lambda^2$を満たし、表面から$lambda$ほどの深さで減ります。

  磁場を打ち消す電流は、表面の厚さ$lambda$ほどの層を流れ、その長さあたりの合計は、表面に平行な外の磁場の強さに等しくなります。
]

#part[抵抗0と、温度]

#step(6, [変わらない電流には電場が要らない])[
  1~つめのロンドン方程式で、電流が時間とともに変わらなければ$partial bold(J)_"s" slash partial t = bold(0)$で、$bold(E) = bold(0)$です。電場がなくても電流が流れ続けるので、電圧は0、つまり抵抗は0です。

  超伝導に加わらない残りの電子（数密度$n - n_"s"$）は、ふつうの金属と同じく$bold(J)_"n" = sigma_"n" bold(E)$に従うので、$bold(E) = bold(0)$では電流を運びません。

  電流が振動するときは$bold(E) != bold(0)$で、残りの電子がわずかにエネルギーを失います。
]

#step(7, [温度とともに長くなる侵入長])[
  超伝導に加わる電子の数密度$n_"s"$は、0~Kでは$n$に近く、$T_"c"$に近づくと0に近づきます。実験の温度による変化は、おおよそ
  $ (n_"s" (T)) / n = 1 - (T / T_"c")^4 $
  で表せます（ゴルターとカシミールの2流体模型、1934~年。超伝導の電子と残りの電子の2~つが混ざっていると考える模型です）。

  $lambda prop n_"s"^(-1 slash 2)$なので
  $ lambda(T) = lambda(0) / sqrt(1 - (T slash T_"c")^4) $
  です（図5.2）。$T_"c"$に近づくと$lambda$は限りなく長くなり、磁場は奥まで入って、常伝導の状態になめらかにつながります。
]

#zu("5.2", fig52, [2流体模型での、温度と侵入長。青は$lambda(T) slash lambda(0) = 1 slash sqrt(1 - (T slash T_"c")^4)$、橙は超伝導に加わる電子の割合$n_"s" slash n = 1 - (T slash T_"c")^4$。])

#stuck[
  #qa(
    [ロンドン方程式は、導いたのですか、仮定したのですか。],
    [仮定です。完全導体の式で「時間とともに変わらない」とされた量を、「いつでも0」とおきました（ステップ2）。マイスナー効果に合うように選んだ式です。なぜ0になるのかは、#box[第6・7節]で、電子の対がつくる巨視的な波動関数から理解します。],
  )
  #qa(
    [表面の電流の合計は、なぜ侵入長によらないのですか。],
    [中の磁場を0にするには、外の磁場をちょうど打ち消す磁場をつくる電流が要ります。長いソレノイドの磁場が長さあたりの電流で決まるのと同じで、必要な電流の合計は外の磁場の強さ$H_0$で決まります。侵入長は、その電流が広がる厚さだけを決めます（ステップ4）。],
  )
]

#misread[
  「超伝導体の中では、表面のすぐ内側から、磁場がちょうど0になる」というのは誤りです。表面から侵入長$lambda$（数十nm）ほどの層には磁場が入っていて、そこを磁場を打ち消す電流が流れています。

  磁場が0になるのは、$lambda$よりずっと奥です。
]

#summary[ロンドン方程式$nabla times bold(J)_"s" = -(n_"s" e^2 slash m) bold(B)$から、表面に平行な磁場は深さ$lambda$で表面の$1 slash ee$に減ります。\ $lambda = sqrt(m slash (mu_0 n_"s" e^2))$は数十nmで、$T_"c"$に近づくと長くなります。]

#exercise("E5-0", [電流の半分が流れる深さ],kind:[例題])[
超伝導体が$x>0$を占め、表面に平行な電流の密度が$J(x)=J_0 ee^(-x slash lambda)$です。$J_0>0$、侵入長は$lambda=60$~nmです。表面からどの深さまでに全電流の半分が流れますか。その深さで電流密度は表面の何倍ですか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  十分に厚い鉛の表面を$x=0$とし、内部に向かって$x$軸を取ります。表面に平行な磁場は、内部で$B(x)=B_0 ee^(-x slash lambda)$と減ります。$B_0$は表面の磁場、$lambda$は侵入長です。電流が流れる層の厚さとエネルギーを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　鉛の侵入長を測ると約37~nmで、伝導電子すべてが自由電子として加わるとした値15~nmより長くなります。$n_"s" e^2 slash m$の実際の値は、自由電子とした値の何倍ですか。],
    [(2)　侵入長37~nmの鉛の表面に平行な磁場0.040~Tをかけます。表面での電子の平均の速さを、$n_"s" = 1.32 times 10^29 space "m"^(-3)$として求めなさい。],
    [(3)　表面の電流の運動エネルギー$(1 slash 2) n_"s" m v^2$を、表面の面積あたり、$x$について積分しなさい。それが$(B_0^2 slash (2 mu_0)) times lambda slash 2$になることを示し、中に入った磁場のエネルギー（面積あたり）と比べなさい。],
  )
]

#pagebreak(weak:true)
#exercise("s5.2", [5.2])[
  厚さ$d$の超伝導体の板（$0 < x < d$）の両側に、表面に平行な磁場$B_0$をかけます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　板の中の$bold(A) = A(x) bold(e)_y$（まん中で$A = 0$）を、$bold(J)_"s" = -(n_"s" e^2 slash m) bold(A)$とアンペールの法則から求め、磁場$B(x)$と平均の磁場$overline(B)$を求めなさい。],
    [(2)　$d << lambda$のとき、板の平均の磁化が$M approx -H_0 d^2 slash (12 lambda^2)$になることを示しなさい。$overline(B) = mu_0 (H_0 + M)$とします。],
    [(3)　(2)の板では、ギブスの自由エネルギーが$-mu_0 integral_0^(H_0) M dif H$だけ上がります。これが凝縮エネルギー$mu_0 H_"c"^2 slash 2$に等しくなる$H_0$は、$d = lambda slash 5$で$H_"c"$の何倍ですか。],
  )
]

#exercise("s5.3", [5.3])[
  温度と、超伝導の電流の慣性を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2流体模型で、$T = 0.5 T_"c"$、$0.9 T_"c"$、$0.99 T_"c"$の侵入長は、$lambda(0)$の何倍ですか。],
    [(2)　長さ$ell$、断面積$A$の細い超伝導の線（太さは$lambda$よりずっと小さく、電流は断面で一様）に電流$I$を流します。電子の運動エネルギーを$(1 slash 2) L_"k" I^2$と書くとき、$L_"k" = mu_0 lambda^2 ell slash A$であることを示しなさい。],
    [(3)　$lambda = 100$~nm、$ell = 1$~mm、断面が20~nm × 20~nmのとき、$L_"k"$を求めなさい。],
  )
]

#deepdive[
  ロンドン方程式は、フリッツ・ロンドンとハインツ・ロンドンの兄弟が1935~年に提案しました。ステップ5の「かたい波動関数」の考えを進めたフリッツ・ロンドンは、超伝導の輪を通る磁束が、とびとびの値しかとれないことも予言しました（#box[第7節]）。

  ロンドン方程式は、磁場のエネルギーと電流の運動エネルギーの和$integral [B^2 + lambda^2 (nabla times bold(B))^2] slash (2 mu_0) dif V$を、いちばん小さくする条件としても導けます。

  のちにピパードは、超伝導の電子が、ある長さ（コヒーレンス長）にわたって一緒にふるまうことを、侵入長の測定から見つけました。

  この長さは、#box[第7節]のクーパー対の大きさにあたり、#box[第6節]のコヒーレンス長とは別のものです。確認問題5.3の運動インダクタンスは、光子1~つを数える超伝導の検出器などで使われています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([完全導体の式からロンドン方程式を立て、内部の磁場が指数関数的に減ることを示せる], [ステップ1〜3・7、定義（ロンドン方程式・侵入長）、図5.1・5.2、式を読む、手が止まりやすいところ、よくある誤解、確認問題5.2・5.3(1)]),
  ([表面の電流を求め、その合計が外の磁場で決まることを説明できる], [ステップ4、#study-ref("read-7")[解説例「鉛の表面を流れる電流」]、定理、確認問題5.1]),
  ([ベクトルポテンシャルで書き、かたい波動関数の見方と結びつけられる], [ステップ5・6、確認問題5.2(1)・5.3(2)(3)]),
)

#nextsec([第6節　ギンツブルグ-ランダウ理論])[
  電荷$-2 e$の対を表す巨視的な波動関数を秩序変数に選びます。相転移の理論から侵入長とコヒーレンス長を導きます。
]
]
