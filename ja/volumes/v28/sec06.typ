#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：自然光が自由な電子（原点）に当たったときの、散乱の向きの分布(1 + cos²θ)/2（入射の向きを含む平面の断面）。
// 左から入る自然光。θ = 90° で散乱された光は、紙面に垂直な向きの直線偏光（点で示す）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.5
  let pts = range(0, 361).map(i => {
    let t = i * calc.pi / 180
    let rr = S * (1 + calc.pow(calc.cos(t), 2)) / 2
    (rr * calc.cos(t), rr * calc.sin(t))
  })
  line(..pts, close: true, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((-2.0, 0), (2.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((-3.0, 0), (-1.75, 0), color: c.orange, w: 1.3pt)
  content((-3.0, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[自然光])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.35, -0.22), anchor: "north-west", lab(size: 8pt)[電子])
  // θ の角
  let th = 40 * calc.pi / 180
  arr((0, 0), (1.77 * calc.cos(th), 1.77 * calc.sin(th)), color: c.sub, w: 0.8pt)
  arc((0.55, 0), start: 0deg, stop: 40deg, radius: 0.55, stroke: 0.5pt + c.sub)
  content((0.62 * calc.cos(th / 2) + 0.05, 0.62 * calc.sin(th / 2)), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  // θ = 90° の向きの偏光（紙面に垂直）
  for yy in (1.05, -1.05) {
    arr((0, yy * 0.75), (0, yy * 1.35), color: c.green, w: 0.9pt)
    circle((0.28, yy * 1.2), radius: 0.07, stroke: 0.7pt + c.green)
    circle((0.28, yy * 1.2), radius: 0.018, fill: c.green, stroke: none)
  }
  content((0.53, 1.45), anchor: "west", lab(size: 8pt, fill: c.green)[紙面に垂直な直線偏光])
})

// 図6.2：束縛された電子（ローレンツ模型）の散乱断面積 σ/σ_Tを、ω/ω₀ の関数として両対数で描いたもの。
// σ/σ_T = x⁴/((1 − x²)² + (γ/ω₀)² x²)、x = ω/ω₀。見やすいように γ/ω₀ = 0.1と大きめにしている。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.1
  let sy = 0.5
  let g = 0.1
  let f(u) = {
    let xx = calc.pow(10, u)
    let val = calc.pow(xx, 4) / (calc.pow(1 - xx * xx, 2) + g * g * xx * xx)
    calc.min(calc.log(val), 2.3)
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  // 可視光の帯（空気の分子：λ₀ ≈ 100 nm、λ = 400〜700 nm）
  rect((-0.85 * sx, -4.3 * sy), (-0.6 * sx, 2.4 * sy), fill: c.orange.transparentize(80%), stroke: none)
  content((-0.58 * sx, -3.0 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[可視光])
  line((-1.05 * sx, -4.3 * sy), (1.15 * sx, -4.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-1.05 * sx, -4.3 * sy), (-1.05 * sx, 2.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.17 * sx, -4.3 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega \/ omega_0$])
  content((-1.05 * sx, 2.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$sigma \/ sigma_"T"$])
  for (u, lb) in ((-1, [$0.1$]), (0, [$1$]), (1, [$10$])) {
    line((u * sx, -4.3 * sy - 0.06), (u * sx, -4.3 * sy + 0.06), stroke: st)
    content((u * sx, -4.3 * sy - 0.32), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
  for (v, lb) in ((-4, [$10^(-4)$]), (-2, [$10^(-2)$]), (0, [$1$]), (2, [$10^2$])) {
    line((-1.05 * sx - 0.06, v * sy), (-1.05 * sx + 0.06, v * sy), stroke: st)
    content((-1.05 * sx - 0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, lb))
  }
  line((-1.05 * sx, 0), (1.1 * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(u => (u * sx, f(u) * sy), -1, 1, n: 400, stroke: 1.2pt + c.blue)
  content((-0.35 * sx, -2.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$omega^4$に比例])
  content((0.1 * sx, 2.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[共鳴])
  content((0.55 * sx, 0.75 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$sigma_"T"$に近づく])
})

#opener(no: 6, title: [散乱], subtitle: [電磁波にゆすられた電子が、四方へ光を出し直す])

#goals(time: [80〜100分],
  [自由な電子が電磁波を散乱する断面積（#strong[トムソン散乱]）を導き、振動数によらないことを説明できる],
  [散乱の向きの分布を微分断面積で表し、自然光を真横に散乱した光が直線偏光になることを示せる],
  [ローレンツ模型の電子の散乱断面積から、振動数が低いと$omega^4$に比例すること（#strong[レイリー散乱]）を導き、空が青いわけを説明できる],
)

#prereq[第4節（向きの分布の積分）、第5節（ラーモアの公式、古典電子半径）、第7巻第9・10節（散乱断面積、微分断面積）、第23巻第3・4節（自然光、電磁波の強度）、第23巻第6節（ローレンツ模型）（下の「思い出そう」で確認します）。ステップ6では、第3巻第7・9・10節（複素表示、共鳴、複素表示の時間平均）も使います]

#part[なぜこれが必要？]

昼の空が明るいのは、太陽の光が空気に当たって、四方へ向きを変えるからです。光の電場が、空気の分子の中の電子をゆすり、ゆすられた電子が第5節のしくみで放射します。

これが光の#emph[散乱]です。この節では、1つの電子がどれだけの光を散乱するかを計算し、空が青く、夕日が赤いわけまでたどります。

#recall(src: [第5節、第7巻第9・10節、第23巻第3・4・6節])[
  - ラーモアの公式（第5節）：加速度$a$の電荷$q$が出す電力と、その向きの分布（$Theta$は加速度からの角）は
    $ P = (q^2 a^2) / (6 pi epsilon_0 c^3), quad (upright(d) P) / (upright(d) Omega) = (q^2 a^2) / (16 pi^2 epsilon_0 c^3) sin^2 Theta $
    です。古典電子半径は$r_e = e^2 \/ (4 pi epsilon_0 m c^2) approx 2.82 times 10^(-15)$~mです。
  - 散乱断面積と微分断面積（第7巻第9・10節）：入ってくる粒子の流れ$J$に対して、単位時間に散乱される数が$N$なら$sigma = N \/ J$、立体角$upright(d) Omega$に散乱される数が$upright(d) N$なら$upright(d) sigma \/ upright(d) Omega = upright(d) N \/ (J dif Omega)$です。
  - 電磁波の強度（第23巻第4節）：電場の振幅$E_0$の直線偏光の平面電磁波の強度は$I = c epsilon_0 E_0^2 \/ 2$です。
  - 自然光（第23巻第3・4節）：偏光の向きがでたらめに変わる光で、強度は、互いに垂直な2つの直線偏光の成分の強度の和です。
  - ローレンツ模型（第23巻第6節）：原子の中の電子の運動方程式を
    $ m dot.double(x) = -m omega_0^2 x - m gamma dot(x) - e E(t) $
    とします。$omega_0$は抵抗がないときに電子をはなしたときの角振動数、$gamma$は抵抗の係数です。
]

#part[自由な電子による散乱]

#step(1, [電子がゆすられる])[
  $z$の向きに進む直線偏光の電磁波が、原点にある自由な電子（電荷$-e$、質量$m$）に当たるとします。

  電子の位置での電場を$bold(E) = E_0 cos omega t thin bold(e)_x$とします。磁場から受ける力は電場から受ける力の$v \/ c$倍程度で、電子の速さが光よりずっと遅ければ無視できます。

  運動方程式$m dot.double(bold(r)) = -e bold(E)$から、加速度は
  $ bold(a) = -(e E_0) / m cos omega t thin bold(e)_x $
  です。
]

#block(breakable:false)[
#step(2, [散乱される電力])[
  加速する電子は、ラーモアの公式のとおり放射します。$cos^2$の時間平均$1 \/ 2$を使うと
  $ chevron.l P chevron.r = e^2 / (6 pi epsilon_0 c^3) (e^2 E_0^2) / m^2 1 / 2 = (e^4 E_0^2) / (12 pi epsilon_0 m^2 c^3) $
  です。入ってきた電磁波のエネルギーの一部が、電子によって四方へ出し直されます。
]
]

#step(3, [断面積にする])[
  第7巻の断面積では、粒子の数を数えました。電磁波では、エネルギーで数えます。入ってくる粒子の流れ$J$の代わりに強度$I$（単位面積を単位時間に通るエネルギー）を、散乱される粒子の数の代わりに散乱される電力を使って、$sigma = chevron.l P chevron.r \/ I$とします。

  $I = c epsilon_0 E_0^2 \/ 2$なので
  $ sigma = (e^4 E_0^2 \/ (12 pi epsilon_0 m^2 c^3)) / (c epsilon_0 E_0^2 \/ 2) = e^4 / (6 pi epsilon_0^2 m^2 c^4) = (8 pi) / 3 (e^2 / (4 pi epsilon_0 m c^2))^2 = (8 pi) / 3 r_e^2 $
  です。$E_0$も$omega$も消えました。
]

#definition(title: [定義　トムソン散乱])[
  自由な電子が電磁波を散乱することを、#strong[トムソン散乱]（Thomson scattering）と呼びます。その散乱断面積（トムソン断面積）は、振動数によらず次の値です。
  $ sigma_"T" = (8 pi) / 3 r_e^2 approx 6.65 times 10^(-29) space "m"^2 $
]

#readeq[
  - #strong[意味]：電磁波の強度$I$の流れのうち、面積$sigma_"T"$の部分に当たる電力を、電子が四方へ散乱するとみなせます。$sigma_"T" = pi (1.63 r_e)^2$で、半径$4.6 times 10^(-15)$~mの円です。
  - #strong[符号]：$chevron.l P chevron.r$も$I$も正なので$sigma_"T" > 0$で、電荷の正負にもよりません。
  - #strong[確かめ]：$E_0$を何倍にしても$sigma_"T"$は同じで、断面積は流れの強さによりません。
  - #strong[比べる]：断面積は質量の2乗に反比例します。陽子は電子の1836倍重いので、断面積は$1836^(-2) approx 3 times 10^(-7)$倍です。光を散乱するのは、ほとんど電子です。
  - #strong[単位]：$r_e^2$なので$"m"^2$です。
]

#step(4, [向きの分布])[
  向きごとの放射は$upright(d) P \/ upright(d) Omega prop sin^2 Theta$で、$Theta$は加速度、つまり入ってくる光の電場の向き（$x$の向き）からの角です。

  微分断面積も、粒子の数の代わりに電力で数えて$upright(d) sigma \/ upright(d) Omega = (upright(d) chevron.l P chevron.r \/ upright(d) Omega) \/ I$とします。ステップ2・3と同じ計算で
  $ (upright(d) sigma) / (upright(d) Omega) = (e^4 E_0^2 sin^2 Theta \/ (32 pi^2 epsilon_0 m^2 c^3)) / (c epsilon_0 E_0^2 \/ 2) = r_e^2 sin^2 Theta $
  です。全立体角で積分すると、第4節の$integral sin^2 Theta dif Omega = 8 pi \/ 3$から、$sigma_"T"$に戻ります。
]

#step(5, [自然光の散乱と偏光])[
  自然光は、$x$の向きと$y$の向きの直線偏光が、同じ強度で混ざったものとみなせます。自然光にはとくべつな偏光の向きがないので、$x$軸は、散乱の向きが$x z$平面に入るように選べます。

  散乱の向きを、入ってくる向き（$z$）から角$theta$（散乱角）だけ傾いた$hat(bold(n)) = (sin theta, 0, cos theta)$とし、この$x z$平面を散乱の面と呼びます。

  - $x$の向きの偏光：$cos Theta = hat(bold(n)) dot bold(e)_x = sin theta$なので、$sin^2 Theta = 1 - sin^2 theta = cos^2 theta$です。
  - $y$の向きの偏光：$hat(bold(n)) dot bold(e)_y = 0$なので、$sin^2 Theta = 1$です。

  それぞれ強度は半分ずつなので、自然光の微分断面積は2つの平均で
  $ (upright(d) sigma) / (upright(d) Omega) = r_e^2 (1 + cos^2 theta) / 2 $
  です（図6.1）。とくに真横（$theta = 90 degree$）では、$x$の向きの偏光からの散乱が0になり、$y$の向きの偏光からの散乱だけが残ります。

  真横に散乱された光は、散乱の面に垂直な、直線偏光です。
]

#zu("6.1", fig61, [自然光を自由な電子が散乱するときの向きの分布$(1 + cos^2 theta) \/ 2$（入ってくる向きを含む面の断面）。前と後ろは真横の2倍。真横（$theta = 90 degree$）に散乱された光は、紙面に垂直な向きの直線偏光になる。])

#part[束縛された電子による散乱]

#step(6, [ばねにつながれた電子])[
  空気の分子の中の電子は、自由ではなく、ローレンツ模型のばねにつながれています。$E(t) = op("Re")[E_0 dot ee^(-ii omega t)]$とし、$x = op("Re")[tilde(x) dot ee^(-ii omega t)]$を運動方程式に入れると、$(-omega^2 + omega_0^2 - ii gamma omega) tilde(x) = -e E_0 \/ m$なので
  $ tilde(x) = -(e E_0 \/ m) / (omega_0^2 - omega^2 - ii gamma omega) $
  です。加速度の複素振幅は$tilde(a) = -omega^2 tilde(x)$です。ラーモアの公式に入る時間平均は$chevron.l a^2 chevron.r = abs(tilde(a))^2 \/ 2$で、自由な電子では$abs(tilde(a))^2 = (e E_0 \/ m)^2$だったので、断面積はその比をかけて
  $ sigma(omega) = sigma_"T" omega^4 / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
  です（図6.2）。
]

#definition(title: [定義　レイリー散乱])[
  束縛された電子が、$omega_0$よりずっと低い角振動数の電磁波を散乱することを、#strong[レイリー散乱]（Rayleigh scattering）と呼びます。

  $omega << omega_0$（$gamma << omega_0$とします）では
  $ sigma approx sigma_"T" (omega / omega_0)^4 $
  で、振動数の4乗に比例します。
]

#readeq[
  - #strong[意味]：振動数が低いと、電子のずれはばねで決まり、$abs(tilde(x)) approx e E_0 \/ (m omega_0^2)$で振動数によりません。加速度は$omega^2$倍なので、電力は$omega^4$に比例します。
  - #strong[符号]：分母はいつも正なので、$omega$が$omega_0$の上でも下でも$sigma > 0$です。
  - #strong[確かめ]：$omega >> omega_0$では$sigma -> sigma_"T"$です。振動数が高すぎると、ばねの力が追いつかず、電子は自由な電子と同じように動きます。$omega approx omega_0$では、分母が小さくなり、散乱がとても強くなります（共鳴）。
  - #strong[単位]：$omega^4 \/ (omega_0^2)^2$は次元がないので、$sigma$は$sigma_"T"$と同じ$"m"^2$です。
]

#zu("6.2", fig62, [ローレンツ模型の電子の散乱断面積$sigma \/ sigma_"T"$（両対数）。低い振動数では$omega^4$に比例し（レイリー散乱）、$omega_0$で共鳴し、高い振動数では$sigma_"T"$に近づく（トムソン散乱）。見やすいように$gamma \/ omega_0 = 0.1$と大きめにした。色の帯は、空気の分子（$2 pi c \/ omega_0 approx 100$~nm）に対する可視光。])

#example("read-10",split:false,title: [空が青く、夕日が赤いわけ])[
  空気の分子（窒素や酸素）の電子の共鳴は、波長100~nmほどの紫外線の領域にあります。可視光（波長400〜700~nm）は$omega << omega_0$なので、レイリー散乱です。

  波長$lambda$では$omega = 2 pi c \/ lambda$なので、$sigma prop lambda^(-4)$です。青い光（450~nm）と赤い光（700~nm）を比べると
  $ sigma_"青" / sigma_"赤" = (700 / 450)^4 approx 5.9 $
  で、青い光はおよそ6倍強く散乱されます。昼の空を見ると、太陽の光のうち、散乱されやすい青い光が四方から目に届くので、空は青く見えます。

  夕方、太陽の光が厚い空気を斜めに通ってくると、青い光は途中で横へ散乱されて減り、まっすぐ届く光には赤い光が多く残ります。これが夕日の赤さです。
]

#stuck[
  #qa(
    [自由な電子では振動数によらないのに、なぜ束縛された電子では$omega^4$になるのですか。],
    [自由な電子では、加速度が電場だけで$e E_0 \/ m$と決まり、振動数によりません。ばねにつながれた電子では、低い振動数のとき、ずれの大きさが振動数によらず決まります。同じずれで速くゆれるほど加速度が大きく（$omega^2$倍）、電力はその2乗の$omega^4$に比例します。],
  )
  #qa(
    [青より紫のほうが波長が短いのに、空はなぜ紫に見えないのですか。],
    [散乱そのものは紫のほうが強いです。ただ、太陽の光に含まれる紫の光が青より少ないことと、人の目が紫に敏感でないことから、全体として青く見えます。],
  )
]

#misread[
  「空が青いのは、空気が赤い光を吸収するから」は誤りです。レイリー散乱は吸収ではなく、光の向きを変えるだけで、エネルギーは失われません。

  青い光が減って夕日が赤くなるのも、青い光が横へ向きを変えて、まっすぐの道からいなくなるからです。
]

#summary[自由な電子の散乱断面積は$sigma_"T" = (8 pi \/ 3) r_e^2$で、振動数によりません（トムソン散乱）。\ 束縛された電子では、低い振動数で$sigma approx sigma_"T" (omega \/ omega_0)^4$です（レイリー散乱）。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  トムソン散乱について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$r_e = 2.82 times 10^(-15)$~mから$sigma_"T"$を求めなさい。],
    [(2)　太陽の内部の電子の数密度を平均して$n = 7 times 10^29 space "m"^(-3)$とします。光が平均して1回散乱されるまでに進む長さは、薄い層で散乱される割合$n sigma_"T" L$（第7巻第9節）が1になる$L$で見積もれます。この$L$を求めなさい。],
    [(3)　電子の数密度$1 times 10^20 space "m"^(-3)$のプラズマに、長さ1~mだけ光を通すとき、散乱される割合を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  自然光のトムソン散乱について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$upright(d) sigma \/ upright(d) Omega = r_e^2 (1 + cos^2 theta) \/ 2$を全立体角で積分し、$sigma_"T"$になることを確かめなさい。],
    [(2)　散乱角$theta$の向きに散乱された光のうち、散乱の面に垂直な偏光の強度を$I_perp$、散乱の面の中の偏光の強度を$I_parallel$とします。$I_parallel \/ I_perp$を求め、$theta = 0$と$theta = 90 degree$の場合を説明しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  ローレンツ模型の散乱断面積$sigma(omega)$について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega_0$を波長100~nmに当たる角振動数とします。波長500~nmの光では、$sigma$は$sigma_"T"$の何倍ですか（$gamma$は無視しなさい）。],
    [(2)　$omega = omega_0$のとき、$sigma = sigma_"T" (omega_0 \/ gamma)^2$を示しなさい。],
    [(3)　ナトリウムの黄色い光（$omega_0 = 3.2 times 10^15$~rad/s）で$gamma = 1.0 times 10^8 space "s"^(-1)$のとき、(2)の$sigma$を求め、原子の大きさの程度の面積$10^(-20) space "m"^2$と比べなさい。],
  )
]

#deepdive[
  空気が散乱する光の量は、分子の数を足し合わせて求められます。空気の分子は場所がでたらめなので、散乱された波の位相がばらばらで、強度がそのまま足し合わされます。

  結晶やガラスのように分子がすき間なく詰まった物質では、場所ごとの分子の数のゆらぎが気体よりずっと小さいので、散乱された波が前の向き以外で打ち消し合い、横への散乱はとても弱くなります。

  その代わり、前の向きの波が重なって、光が遅く進むように見えます。これは、第23巻第5・6節で分極から求めた屈折率の、もう1つの見方です（この見方の計算は、このシリーズでは扱いません）。

  また、光子1つのエネルギーが大きいX線やガンマ線の散乱では、電子がはね飛ばされて振動数が変わります（第30巻第6節「光子とコンプトン散乱」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([自由な電子の散乱断面積$sigma_"T" = (8 pi \/ 3) r_e^2$を導ける], [ステップ1〜3、定義（トムソン散乱）、式を読む、確認問題6.1]),
  ([微分断面積を求め、真横に散乱された光が直線偏光になることを示せる], [ステップ4・5、図6.1、確認問題6.2]),
  ([ローレンツ模型から$omega^4$に比例する散乱を導き、空の色を説明できる], [ステップ6、定義（レイリー散乱）、図6.2、#study-ref("read-10")[解説例「空が青く、夕日が赤いわけ」]、手が止まりやすいところ、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　磁気双極子放射とアンテナ])[
  電流の輪が振動すると、電場と磁場の役割を入れかえたような放射が出ます。アンテナが電力を出す能力を、抵抗のように表します。
]
]
