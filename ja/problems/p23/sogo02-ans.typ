#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：電場が電子に正の仕事をしている瞬間（v は E と逆向き）。x を上、z を右にとると、y は紙面の裏から表（⊙）を向く。
// 左：E が +x のとき B は +y（⊙）、v は −x。右：半周期あと、E が −x、B が −y（⊗）、v は +x。どちらも −e v×B は +z（右）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, sgn, title) = {
    // 座標軸
    line((ox - 1.9, -1.35), (ox - 1.9, -0.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox - 1.9, -1.35), (ox - 1.2, -1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox - 1.9, -0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox - 1.14, -1.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
    // 電場（左よりに描く）
    arr((ox - 0.7, -0.6 * sgn), (ox - 0.7, 0.75 * sgn), color: c.orange, w: 1.2pt, s: 0.5)
    content((ox - 0.82, 0.5 * sgn), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(E)$])
    // 磁場 ⊙／⊗
    let b = (ox + 0.95, 0.75)
    circle(b, radius: 0.13, stroke: 0.9pt + c.green, fill: white)
    if sgn > 0 { circle(b, radius: 0.04, fill: c.green, stroke: none) } else {
      line((b.at(0) - 0.09, b.at(1) - 0.09), (b.at(0) + 0.09, b.at(1) + 0.09), stroke: 0.9pt + c.green)
      line((b.at(0) - 0.09, b.at(1) + 0.09), (b.at(0) + 0.09, b.at(1) - 0.09), stroke: 0.9pt + c.green)
    }
    content((b.at(0) + 0.2, b.at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)$])
    // 電子・速度・力
    arr((ox, 0), (ox, -0.95 * sgn), color: c.blue, w: 1.2pt, s: 0.5)
    content((ox + 0.1, -0.8 * sgn), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(v)$])
    arr((ox, 0), (ox + 1.25, 0), color: c.purple, w: 1.5pt, s: 0.55)
    content((ox + 1.3, 0), anchor: "west", lab(size: 8pt, fill: c.purple)[磁場の力])
    circle((ox, 0), radius: 0.09, fill: c.blue, stroke: none)
    content((ox + 0.2, -1.6), anchor: "north", lab(size: 8pt)[#title])
  }
  panel(0, 1, [ある時刻])
  panel(5.6, -1, [半周期あと])
})

#solution([2], level: "sogo", title: [光は、原子の気体をどう押すか：1個の電子から気体の層まで], display: [光は、原子の気体をどう押すか：\ 1個の電子から気体の層まで], aim: [1個の電子が光から受けとるエネルギーと運動量から始めて、気体の吸収、層が受ける力、運動量の保存、遅いパルスまでを、1つの模型でつなぐこと。], fuda: "23", back: [第2節の平面電磁波の磁場、第3・4節の円偏光・強度・放射圧、第5・6節のローレンツ模型と複素屈折率、第7節の群屈折率])[
  #plan[
    出発点は、電場が電子にする仕事率 $P$ です。(1) で電子の速度を、(2) で仕事率の時間平均を求め、(3) で、光が電子を押す力が、いつでも $P \/ c$ であることを見ます。光から受けとるエネルギーと運動量の比は、光が運ぶ両者の比と同じ $c$ なのです。

    仕事率を強度で割ると、原子がさえぎる面積 $sigma$ になります。気体では、この面積の分だけ光が減り、減った運動量が原子を押します。(8) は同じ模型の、共鳴から少し外れたところです。吸収は小さくても、屈折率が急に変わるので、群屈折率が大きくなります。
  ]
  #solve[
    #strong[(1)]　原子のある場所を $z = 0$ とすると、電場は $op("Re")[E_0 ee^(-ii omega t)]$ です。電子の運動方程式 $dot.double(x) + gamma dot(x) + omega_0^2 x = -(e \/ m) E_x$ を複素表示で解くと、ずれと速度の複素振幅は、次のとおりです。
    $ tilde(x) = (-(e \/ m) E_0) / (omega_0^2 - omega^2 - ii gamma omega), quad tilde(v) = -ii omega tilde(x) = (ii omega (e \/ m) E_0) / (omega_0^2 - omega^2 - ii gamma omega) $

    共鳴では $omega_0^2 - omega^2 = 0$ なので、分母に残るのは $-ii gamma omega$ だけです。速度の複素振幅は
    $ tilde(v) = (ii omega (e \/ m) E_0) / (-ii gamma omega) = -(e E_0) / (m gamma) $
    で、負の実数です。$E_0$ は正なので、電子の速度 $v_x = -(e E_0 \/ (m gamma)) cos omega t$ は、いつも電場と逆の向きです。電場の力 $-e E_x$ も電場と逆の向きなので、共鳴では、力と速度の向きがいつもそろっています。

    #kotae[速度の複素振幅は $ii omega (e \/ m) E_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$。共鳴では $-e E_0 \/ (m gamma)$ で、いつも電場と逆の向き。]

    #strong[(2)]　電場が電子にする仕事率は $P = -e E_x v_x$ です。積の時間平均は、一方の共役をとってかけた積の実部の半分なので（$E_0$ は実数）
    $ chevron.l P chevron.r = 1 / 2 op("Re")[-e E_0 tilde(v)] = -(e^2 E_0^2) / (2 m) op("Re")[(ii omega) / (omega_0^2 - omega^2 - ii gamma omega)] $
    です。分母を実数にすると
    $ (ii omega) / (omega_0^2 - omega^2 - ii gamma omega) = (ii omega (omega_0^2 - omega^2) - gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
    で、実部は $-gamma omega^2$ をこの分母で割ったものです。これを入れると、示す式になります。

    共鳴 $omega = omega_0$ では、分母が $gamma^2 omega_0^2$、分子が $gamma omega_0^2$ なので、$chevron.l P chevron.r = e^2 E_0^2 \/ (2 m gamma)$ です。これは、力の振幅 $e E_0$ と、(1) の速度の振幅 $e E_0 \/ (m gamma)$ の積の半分です。

    #kotae[速度の複素振幅から、示す式になる。共鳴では $chevron.l P chevron.r = e^2 E_0^2 \/ (2 m gamma)$。]

    #strong[(3)]　電子の速度は $x$ の向きなので、磁場から受ける力は
    $ -e (v_x bold(e)_x) times (B_y bold(e)_y) = -e v_x B_y bold(e)_z $
    です。$B_y = E_x \/ c$ を入れると
    $ F_z = -e v_x E_x / c = P / c $
    で、どの時刻でも、仕事率の $1 \/ c$ 倍です。

    #strong[平均が0にならない理由]　電場の向きが逆になると、磁場の向きも同時に逆になります。電場にゆさぶられた電子の速度も、半周期ごとに逆になります。$F_z$ は $v_x$ と $B_y$ の積なので、両方の符号が逆になっても変わりません（図1）。

    #zu([1], fig1, [電場が電子に仕事をしている瞬間（速度 $bold(v)$ が $bold(E)$ と逆向き）の、電子が磁場から受ける力。$y$ の向きは、紙面の裏から表。半周期あとには $bold(E)$、$bold(B)$、$bold(v)$ がすべて逆になるが、力は同じ $+z$ の向き。])

    共鳴から外れていると、1周期の中に、$P$ も $F_z$ も負になる時刻があります。それでも、抵抗がエネルギーを奪い続けるので、平均すれば、電場は電子に正の仕事をし、磁場は電子を $+z$ へ押します。

    #kotae[$F_z = -e v_x E_x \/ c = P \/ c$。半周期ごとに磁場も速度も逆になるので、半周期前の力と打ち消し合わない。平均は $chevron.l P chevron.r \/ c$ で、抵抗があるので正。]

    #strong[(4)]　円偏光の強度は $c epsilon_0 (a^2 + a^2) \/ 2 = c epsilon_0 a^2$ です。直線偏光の $c epsilon_0 E_0^2 \/ 2$ と等しいので、$a^2 = E_0^2 \/ 2$ です。

    電場は、大きさが $a$ で一定のまま、角速度 $omega$ で回ります。$x$、$y$ の向きの運動方程式は同じ形なので、速度の複素振幅も、電場と同じ $(1, ii, 0)$ に比例します。電子の速度も、大きさが一定で、同じ角速度で回るベクトルです。2つのベクトルは同じ速さで回るので、なす角は変わりません。したがって、仕事率 $-e bold(E) dot bold(v)$ は時間によらず一定です。

    一定なら、その値は時間平均と同じです。時間平均は、$x$ 成分の分と $y$ 成分の分の和で、それぞれ、(2) の式の $E_0$ を $a$ に替えたものです。$2 a^2 = E_0^2$ なので、和は (2) の $chevron.l P chevron.r$ と同じです。

    #kotae[$bold(E)$ と $bold(v)$ は、なす角を一定に保って回るので、仕事率は一定。$x$、$y$ の2成分の和は、$2 a^2 = E_0^2$ から (2) の $chevron.l P chevron.r$ と同じ。]

    #strong[(5)]　(2) の共鳴の値を、強度で割ります。
    $ sigma_0 = (e^2 E_0^2) / (2 m gamma) div (c epsilon_0 E_0^2) / 2 = e^2 / (epsilon_0 m c gamma) $
    数値を入れると
    $ sigma_0 = (1.60 times 10^(-19))^2 / (8.85 times 10^(-12) times 9.11 times 10^(-31) times 3.00 times 10^8 times 6.2 times 10^7) approx 1.7 times 10^(-13) space "m"^2 $
    です。原子の断面積の目安 $10^(-20) space "m"^2$ の、約 $1.7 times 10^7$ 倍です。共鳴の光に対して、原子は、自分の大きさよりずっと広い範囲から光のエネルギーを受けとります。

    #kotae[$sigma_0 approx 1.7 times 10^(-13) space "m"^2$ で、原子の断面積の目安の約 $1.7 times 10^7$ 倍。]

    #strong[(6)]　面積 1 m²、厚さ $dif z$ の薄い層には、$N dif z$ 個の原子があります。1個が1秒に受けとるエネルギーは $chevron.l P chevron.r = sigma I$ なので、層で減る強度は $N sigma I dif z$ です。
    $ (upright(d) I) / (upright(d) z) = -N sigma I, quad "これを解いて" quad I(z) = I(0) ee^(-N sigma z) $

    #strong[複素屈折率と比べる]　薄い気体では $kappa approx op("Im") chi_upright(e) \/ 2$ で、電気感受率は
    $ chi_upright(e) = omega_upright(p)^2 / (omega_0^2 - omega^2 - ii gamma omega), quad omega_upright(p)^2 = (N e^2) / (epsilon_0 m) $
    です。その虚部を使うと、次のようになります。
    $ 2 kappa k_0 = omega / c op("Im") chi_upright(e) = (N e^2) / (epsilon_0 m c) dot (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
    一方、$sigma = chevron.l P chevron.r \/ I$ に (2) を入れると
    $ sigma = e^2 / (epsilon_0 m c) dot (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
    なので、$2 kappa k_0 = N sigma$ で、2つの減り方は一致します。

    #strong[層が受ける力]　電子を $+z$ へ押す力は、電子をつなぐばねを通して、原子全体に渡ります。(3) から、原子1個が受ける力の平均は $chevron.l P chevron.r \/ c = sigma I \/ c$ です。層の厚さを $ell$ として、面積 1 m² の中の原子が受ける力を足すと、次のようになります。
    $ integral_0^ell N (sigma I(z)) / c dif z = -1 / c integral_0^ell (upright(d) I) / (upright(d) z) dif z = (I_"入" - I_"出") / c $

    平面電磁波は、1秒に 1 m² あたり、運動量 $I \/ c$ を運びます。層に入る光は $I_"入" \/ c$ を持ちこみ、出る光は $I_"出" \/ c$ を持ち去ります。差が原子に渡り、それが力になっています。電子1個にはたらくローレンツ力を足し上げた結果が、光の運動量の保存とぴったり合うのです。

    #kotae[$upright(d) I \/ upright(d) z = -N sigma I$ から $ee^(-N sigma z)$ で減り、$2 kappa k_0 = N sigma$。\
    力の合計は $(I_"入" - I_"出") \/ c$ で、光が失った運動量に等しい。]

    #strong[(7)]　力の平均は $sigma_0 I \/ c$ なので
    $ F = (1.71 times 10^(-13) times 10) / (3.00 times 10^8) approx 5.7 times 10^(-21) "N" $
    です。加速度は
    $ (5.7 times 10^(-21)) / (3.8 times 10^(-26)) approx 1.5 times 10^5 space "m/s"^2 $
    で、重力加速度の約 $1.5 times 10^4$ 倍です。とても小さな力ですが、原子の質量がもっと小さいので、大きな加速度になります。

    #kotae[力は $5.7 times 10^(-21)$~N、加速度は $1.5 times 10^5 space "m/s"^2$ で、重力加速度の約 $1.5 times 10^4$ 倍。]

    #strong[(8)]　$Delta = omega_0 - omega = 1.0 times 10^9$~rad/s とおきます。$Delta$ は、$gamma$ よりずっと大きく、$omega_0$ よりずっと小さい値です。$omega_0^2 - omega^2 approx 2 omega_0 Delta$ とでき、屈折率では $gamma$ を無視できるので
    $ n - 1 approx 1 / 2 dot omega_upright(p)^2 / (2 omega_0 Delta) = omega_upright(p)^2 / (4 omega_0 Delta) $
    です。$omega_upright(p)^2 = N e^2 \/ (epsilon_0 m) approx 3.18 times 10^20 space "s"^(-2)$ を入れると
    $ n - 1 approx (3.18 times 10^20) / (4 times 3.2 times 10^15 times 1.0 times 10^9) approx 2.5 times 10^(-5) $
    で、$n$ は1とほとんど同じです。

    群屈折率には、$omega upright(d) n \/ upright(d) omega$ が加わります。$1 \/ Delta = 1 \/ (omega_0 - omega)$ を $omega$ で微分すると $1 \/ Delta^2$ なので、$omega approx omega_0$ として
    $ omega (upright(d) n) / (upright(d) omega) approx omega_0 dot omega_upright(p)^2 / (4 omega_0 Delta^2) = omega_upright(p)^2 / (4 Delta^2) = (3.18 times 10^20) / (4 times (1.0 times 10^9)^2) approx 79 $
    です。したがって $n_"g" = n + omega upright(d) n \/ upright(d) omega approx 80$ です。パルスは $c \/ n_"g" approx 3.7 times 10^6$~m/s で進みます。

    厚さ $ell = 1.0$~cm を通るとき、真空と比べた遅れは、次のとおりです。
    $ ((n_"g" - 1) ell) / c = (79 times 1.0 times 10^(-2)) / (3.00 times 10^8) approx 2.6 times 10^(-9) "s" = 2.6 "ns" $

    #strong[強度]　$sigma$ の式で、$omega_0^2 - omega^2 approx 2 omega_0 Delta$ とし、分母の $gamma^2 omega^2$ を無視すると、$sigma approx sigma_0 gamma^2 \/ (4 Delta^2)$ です。
    $ N sigma ell approx 1.0 times 10^17 times 1.71 times 10^(-13) times (6.2 times 10^7)^2 / (4 times (1.0 times 10^9)^2) times 1.0 times 10^(-2) approx 0.16 $
    強度は $ee^(-0.16) approx 0.85$ 倍です。

    #strong[なぜこれほど遅いのか]　位相速度を決めるのは $n$ の値、群速度を決めるのは $n$ の変わり方です。共鳴のすぐそばでは、$n$ と1の差は小さくても、$omega$ をほんの少し変えるだけで、その差が大きく変わります。

    パルスは、$omega$ の少しずつ違う成分の重ね合わせです。山がそろう場所が、パルスのある場所です。気体を通ると、成分ごとに位相の遅れ方がわずかに違うので、山がそろう場所が大きく後ろへずれます。成分のどれもがほぼ $c$ で進むのに、かたまりは $c \/ 80$ で進むのです。

    #kotae[$n - 1 approx 2.5 times 10^(-5)$、$n_"g" approx 80$。遅れは 2.6 ns、強度は 0.85 倍。\
    位相速度は $n$ の値、群速度は $n$ の変わる急さで決まり、共鳴の近くでは $n$ が急に変わる。]
  ]
  #verify(
    unit: [$sigma_0 = e^2 \/ (epsilon_0 m c gamma)$ は、$e^2 \/ epsilon_0$ が N·m²、$m c gamma$ が kg·(m/s)·(1/s) = N なので、m² になります。$N sigma z$ は (1/m³) × m² × m で単位がありません。],
    limit: [$gamma -> 0$ で $omega != omega_0$ なら、$chevron.l P chevron.r -> 0$ で、光は弱まらず、原子を押す力の平均も0です。厚い層で光がすべて吸収されると $I_"出" = 0$ で、力は $I_"入" \/ c$ となり、すべて吸収する面の放射圧に戻ります。],
    number: [$omega_0 = 3.2 times 10^15$~rad/s の光の波長は約 590 nm です。面積 $sigma_0$ の円の半径は約 $2.3 times 10^(-7)$~m で、直径は 470 nm ほどです。原子がさえぎる範囲は、原子の大きさではなく、光の波長に近い大きさになっています。(8) では、$gamma$ × 遅れ $= 6.2 times 10^7 times 2.6 times 10^(-9) approx 0.16$ で、$N sigma ell$ と同じ値です。],
  )
  #pitfall[
    #slip([(5) で、仕事率の時間平均でなく、最大値 $e^2 E_0^2 \/ (m gamma)$ を使う], [強度 $I$ は時間平均なので、割られるほうも時間平均でそろえます。], [$sigma_0$ が2倍の $3.4 times 10^(-13) space "m"^2$ になります。(6) で $2 kappa k_0$ と比べると、$N sigma$ がちょうど2倍になって合わないことで気づけます。])
    #slip([(7) で、鏡の放射圧と同じように、力を $2 sigma_0 I \/ c$ とする], [2倍になるのは、光が決まった逆向きへはね返るときです。受けとったエネルギーが熱になっても、あらゆる向きへ同じように出る光になっても、持ち去られる運動量の平均は0です。], [力が $1.1 times 10^(-20)$~N になります。(6) の層の力と比べると、光が失った運動量の2倍になってしまいます。])
    #slip([(8) で、遅れを $(n - 1) ell \/ c$ と計算する], [それは位相の遅れで、パルスの山は群速度で進みます。], [遅れは $8 times 10^(-16)$~s にしかならず、1周期（約 $2 times 10^(-15)$~s）より短くなります。$n_"g" approx 80$ のパルスの遅れとしては、小さすぎます。])
  ]
  #further[
    向かい合う2本の光で原子を両側から押すと、動いている原子を遅くして冷やせます（第55巻第10節「レーザー冷却」）。共鳴が保たれるとすれば、(7) の加速度では、速さ 600 m/s の原子が 4 ms ほどで止まる計算です。
  ]
]
