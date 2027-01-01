#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ω = ω0 のときの複素振幅の3本の矢印（長さは見やすく選んだもの。向きだけを比べる）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.7, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6), (0, 2.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, 2.56), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  line((0, -0.09), (1.5, -0.09), stroke: (paint: c.blue, thickness: 1.5pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line((0, 0.09), (3.2, 0.09), stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.5))
  line((0, 0), (0, 2.0), stroke: (paint: c.orange, thickness: 1.5pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((0.9, -0.2), anchor: "north", lab(size: 8pt, fill: c.blue)[水面の高さ $h$])
  content((2.0, 0.2), anchor: "south-west", lab(size: 8pt, fill: c.green)[速度 $-ii omega_0 A$])
  content((0.12, 1.6), anchor: "west", lab(size: 8pt, fill: c.orange)[変位 $A$])
})

// 図3：波の周期と、取り出せる P（h = 0.10 m）。β = b（実線）と β = 3b（破線）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let sx = 2.6
  let sy = 0.0095
  let x(t) = (t - 2.8) * sx
  let pw(t, be) = {
    let w = 2 * calc.pi / t
    let d = 9800 - 4000 * w * w
    0.5 * be * calc.pow(w * 980, 2) / (d * d + calc.pow((400 + be) * w, 2))
  }
  line((-0.2, 0), (x(6.0) + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 330 * sy + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x(6.0) + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[波の周期（s）])
  content((0, 330 * sy + 0.26), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$（W）])
  for t in (3, 4, 5, 6) {
    line((x(t), -0.06), (x(t), 0.06), stroke: st)
    content((x(t), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
  }
  for (p, l) in ((150, [$150$]), (225, [$225$]), (300, [$300$])) {
    line((-0.06, p * sy), (0.06, p * sy), stroke: st)
    content((-0.12, p * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  curve(t => (x(t), pw(t, 400) * sy), 2.8, 6.0, n: 260, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (x(t), pw(t, 1200) * sy), 2.8, 6.0, n: 260, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  line((x(3.766), 150 * sy), (x(4.279), 150 * sy), stroke: (paint: c.blue, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  line((x(3.534), 112.5 * sy), (x(4.560), 112.5 * sy), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((x(4.13), 285 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$beta = b$])
  content((x(4.5), 140 * sy), anchor: "south-west", lab(size: 8pt, fill: c.red)[$beta = 3 b$])
})

#solution([2], level: "sogo", title: [波で揺れるブイから、電力を取り出す], aim: [平衡点の安定性から共鳴の幅までを1つの装置で通し、「取り出す力」も抵抗力と同じ形ではたらくことから、取り出せる仕事率・振れ幅・幅の引きかえを読むこと。], fuda: "3", back: [第11節の水に浮かぶ板と平衡点の安定性、第8節の減衰振動、第9節の強制振動の複素振幅、第10節の時間平均と共鳴の幅])[
  #plan[
    ブイは、水面の高さとのずれに比例する力で引き戻されるので、ばねにつながれた物体と同じ式になります。波は水面の高さを変えるので、ばねの反対側の端を揺らすことにあたり、押す力 $F_0 cos omega t$ と同じはたらきをします。

    発電機の力 $-beta x'$ は、式の上では水の抵抗力 $-b x'$ と見分けがつきません。$b$ を $b + beta$ に替えれば、強制振動の結果がそのまま使えます。違うのは、$beta$ の側が受け取ったエネルギーは捨てずに使えることです。$beta$ を強くすると、受け取る割合は増えますが、揺れは小さくなります。このかね合いを調べます。
  ]
  #solve[
    #strong[(1)]　ブイが押しのけた水の重さ（浮力）は、つり合いの位置では重さ $m g$ と等しくなっています。ブイが $x$ だけ上がると、水面を横切っている部分の太さは一定なので、水の中の体積が $S x$ だけ減り、浮力が $rho S g x$ だけ減ります。合力は
    $ F = (m g - rho S g x) - m g = -rho S g x $
    です（$x < 0$ なら浮力が増え、同じ式になります）。この力のポテンシャルエネルギーは
    $ U(x) = 1 / 2 rho S g x^2 $
    で、$U'(0) = 0$、$U''(0) = rho S g > 0$ なので、$x = 0$ は安定な平衡点です。運動方程式は $m x'' = -rho S g x$ なので、角振動数は
    $ omega_0 = sqrt((rho S g) / m) = sqrt(9800 / 4000) = sqrt(2.45) approx 1.57 "rad/s" $
    で、周期は $2 pi \/ omega_0 approx 4.0$~s です。

    合力は、つり合いからの浮力の#strong[変わり方]で決まります。ブイが上下しても、ふくらんだ部分はずっと水の中にあり、押しのける水の量は変わりません。変わるのは水面を横切る部分だけなので、断面積 $S$ だけが式に入ります。ふくらんだ部分は、質量 $m$ を通して影響するだけです。

    #kotae[合力 $-rho S g x$、$U = (1 \/ 2) rho S g x^2$、$U''(0) > 0$ で安定。$omega_0 approx 1.57$~rad/s、周期は約 4.0 s。\
    上下しても、水面を横切る部分の体積しか変わらないので、水の中の形は出てこない。]

    #strong[(2)]　振れ幅は $upright(e)^(-gamma t \/ 2)$ に比例して減り、13.9 s で半分になるので
    $ gamma / 2 = 0.693 / 13.9 approx 0.050 "1/s", quad gamma approx 0.10 "1/s" $
    です。$b = m gamma = 4.0 times 10^3 times 0.10 = 4.0 times 10^2$~kg/s、$Q = omega_0 \/ gamma approx 1.57 \/ 0.10 approx 16$ です。

    #kotae[$gamma approx 0.10$~1/s、$b approx 4.0 times 10^2$~kg/s、$Q approx 16$。]

    #strong[(3)]　水面が $h cos omega t$ だけ上がると、つり合いの位置も同じだけ上がります。浮力の変化を決めるのは、水面から見たブイのずれ $x - h cos omega t$ なので、運動方程式は
    $ m x'' = -rho S g (x - h cos omega t) - b x' - beta x' $
    です。$m$ で割り、$rho S g \/ m = omega_0^2$ と $Gamma = (b + beta) \/ m$ を使って整理すると
    $ x'' + Gamma x' + omega_0^2 x = omega_0^2 h cos omega t $
    です。$x = op("Re") [A upright(e)^(-ii omega t)]$ とおくと、微分は $-ii omega$ をかけることなので、求める $A$ が決まります。
    $ (-omega^2 - ii Gamma omega + omega_0^2) A = omega_0^2 h quad "より" quad A = (omega_0^2 h) / (omega_0^2 - omega^2 - ii Gamma omega) $

    #kotae[$x'' + Gamma x' + omega_0^2 x = omega_0^2 h cos omega t$ に $x = op("Re") [A upright(e)^(-ii omega t)]$ を入れて、示せた。]

    #strong[(4)]　$omega = omega_0$ では、分母の $omega_0^2 - omega^2$ が消えて $A = ii omega_0 h \/ Gamma$ です。速度の振幅は
    $ omega_0 abs(A) = (omega_0^2 h) / Gamma = (rho S g h) / (b + beta) = F_0 / (b + beta) $
    です。$cos^2$ の1周期の平均は $1 \/ 2$ なので、$chevron.l x'^2 chevron.r$ は速度の振幅の2乗の半分です。したがって、次の式になります。
    $ P = beta chevron.l x'^2 chevron.r = (beta F_0^2) / (2 (b + beta)^2) $

    $beta$ で微分して、最大を探します。
    $ (dif) / (dif beta) beta / (b + beta)^2 = ((b + beta) - 2 beta) / (b + beta)^3 = (b - beta) / (b + beta)^3 $
    $beta < b$ で増え、$beta > b$ で減るので、$beta = b$ のとき最大で、$P = F_0^2 \/ (8 b)$ です。$h = 0.10$~m では $F_0 = 9800 times 0.10 = 980$~N なので
    $ P = 980^2 / (8 times 400) approx 3.0 times 10^2 "W" $
    です。振れ幅は、速度の振幅を $omega_0$ で割って $980 \/ (800 times 1.565) approx 0.78$~m です。波の高さ $h$ の約8倍も揺れます。

    #kotae[$beta = b$ のとき最大で $F_0^2 \/ (8 b)$。$h = 0.10$~m では約 $3.0 times 10^2$~W、振れ幅は約 0.78 m。]

    #strong[(5)]　(3) の運動方程式の両辺に $x'$ をかけると、左辺と引き戻す力の項は、力学的エネルギー $E = (1 \/ 2) m x'^2 + (1 \/ 2) rho S g x^2$ の時間微分にまとまります。
    $ (dif E) / (dif t) = F_0 cos omega t dot x' - (b + beta) x'^2 $
    右辺の1つ目が、波の力が1秒あたりにする仕事（仕事率）です。強制振動では、$E$ は1周期でもとの値に戻るので、左辺の1周期の平均は0です。したがって
    $ chevron.l F_0 cos omega t dot x' chevron.r = b chevron.l x'^2 chevron.r + beta chevron.l x'^2 chevron.r $
    です。波がした仕事は、水の抵抗力と発電機に $b : beta$ の割合で分かれます。$omega$ には関係なく、発電機が受け取る割合は $beta \/ (b + beta)$ です。

    (4) の $beta = b$ では、この割合はちょうど半分です。残りの半分は、水の抵抗で失われます。

    #kotae[1周期の平均では、波の力の仕事が $b chevron.l x'^2 chevron.r$ と $beta chevron.l x'^2 chevron.r$ に分かれるので、割合は $beta \/ (b + beta)$。]

    #strong[(6)]　水面の高さの複素振幅は $h$（正の実数）、変位は $A = ii omega_0 h \/ Gamma$、速度は $-ii omega_0 A = omega_0^2 h \/ Gamma$ です。矢印の向きは、変位が虚軸の正の向き、速度が水面と同じ実軸の正の向きになります（図2）。

    #zu([2], fig2, [$omega = omega_0$ のときの複素振幅。変位（橙）は水面（青）より $90 degree$ 遅れ、速度（緑の破線）は水面と同じ向き。長さの単位は量ごとに違うので、向きだけを比べる。])

    複素表示では偏角が大きいほど遅れるので、変位は水面より $pi \/ 2$ 遅れています。水面がいちばん高い瞬間に、ブイはまだつり合いの位置 $x = 0$ にいて、いちばん速く上へ動いています。

    波が押す力 $F_0 cos omega t$ は、水面と同じ位相です。速度も同じ位相なので、上へ押されるときはいつも上へ、下へ押されるときはいつも下へ動いています。波の力はいつもブイの動く向きにはたらき、仕事がどの瞬間にも負になりません。だから、いちばん効率よくエネルギーを受け取れます。

    #kotae[矢印は図2。水面がいちばん高い瞬間、ブイは $x = 0$ を上向きにいちばん速く通る。\
    波の力と速度の向きがいつもそろうので、波の仕事が負にならない。]

    #strong[(7)]　(5) から、$P$ は、波の力がする仕事率の平均の $beta \/ (b + beta)$ 倍です。割合は $omega$ によらないので、$P$ の山は、減衰係数が $Gamma$ の共鳴の山と同じ形です。最大の半分になるのは $abs(omega_0^2 - omega^2) = Gamma omega$ のときで、この2次方程式の正の解は $sqrt(omega_0^2 + Gamma^2 \/ 4) plus.minus Gamma \/ 2$、幅は $Gamma$ です。

    $beta = b$ では $Gamma = 800 \/ 4000 = 0.20$~1/s です。$omega_0^2 + Gamma^2 \/ 4 = 2.45 + 0.01 = 2.46$ なので、2つの角振動数は
    $ 1.568 plus.minus 0.10 quad "つまり" quad 1.468 "rad/s と" 1.668 "rad/s" $
    です。周期 $2 pi \/ omega$ に直すと、約 4.3 s と 3.8 s です。

    $beta = 3 b$ にすると、最大の $P$ は $beta \/ (b + beta)^2$ に比例するので、$(3 \/ 16) div (1 \/ 4) = 3 \/ 4$ 倍の約 225 W に下がります。いっぽう、幅 $Gamma = (b + beta) \/ m$ は、$2 b$ から $4 b$ になるので2倍です（図3）。

    #zu([3], fig3, [波の周期と、取り出せる $P$（$h = 0.10$~m）。$beta = 3 b$（破線）は、$beta = b$（実線）より山は低いが、半分以上取り出せる周期の範囲（矢印）が広い。])

    波の周期が日によってばらつくなら、山の高さだけでなく幅も大事です。山の高さと幅の積は
    $ (beta F_0^2) / (2 (b + beta)^2) times (b + beta) / m = F_0^2 / (2 m) dot beta / (b + beta) $
    で、$beta = b$ では $beta \/ (b + beta) = 1 \/ 2$、$beta = 3 b$ では $3 \/ 4$ です。いろいろな周期の波が来る海では、最大をねらった $beta = b$ より、少し強めの $beta = 3 b$ のほうが、ならすと多く取り出せる見込みがあります。

    #kotae[$beta = b$ では、周期が約 3.8 s から 4.3 s まで。$beta = 3 b$ では、最大の $P$ は $3 \/ 4$ 倍、幅は2倍。\
    高さと幅の積は $beta \/ (b + beta)$ に比例するので、周期がばらつく海では $beta = 3 b$ のほうがよい。]

    #strong[(8)]　$F_0 = 9800 times 0.30 = 2940$~N なので、$beta = b$ のままだと、(4) と同じ計算で振れ幅は $2940 \/ (800 times 1.565) approx 2.3$~m になります。(3) の式は、水面を横切る部分の太さが一定、つまり水面とのずれが 1.5 m 以内という前提で作りました。2.3 m ではこの前提が破れ、浮力の変化が $rho S g$ とずれの積で書けなくなります。

    振れ幅を 1.0 m にするには、$F_0 \/ ((b + beta) omega_0) = 1.0$~m から
    $ b + beta = 2940 / (1.565 times 1.0) approx 1.88 times 10^3 "kg/s", quad beta approx 1.88 times 10^3 - 400 approx 1.5 times 10^3 "kg/s" $
    です。速度の振幅は $omega_0 times 1.0$~m なので、取り出せる仕事率は
    $ P = 1 / 2 beta omega_0^2 times 1.0^2 = 1 / 2 times 1.48 times 10^3 times 2.45 approx 1.8 times 10^3 "W" $
    です。水面とのずれの振幅は、$90 degree$ ずれた2つの振動の差なので $sqrt(1.0^2 + 0.30^2) approx 1.04$~m で、1.5 m に収まっています。

    #kotae[$beta = b$ では振れ幅が約 2.3 m になり、太さが一定の範囲（1.5 m）をこえて、式の前提が破れる。\
    $beta approx 1.5 times 10^3$~kg/s にすれば 1.0 m に収まり、$P approx 1.8 times 10^3$~W。]
  ]
  #verify(
    unit: [$rho S g$ は (kg/m³)·m²·(m/s²) $=$ kg/s² $=$ N/m で、ばね定数と同じです。$F_0^2 \/ (8 b)$ は $"N"^2 \/ ("kg/s") = "N" dot "m/s" = "W"$ です。],
    limit: [ゆっくりした波（$omega -> 0$）では $A -> h$ で、ブイは水面といっしょに上下します。$beta -> 0$ では発電機が何も受け取らず、$beta -> infinity$ ではブイが動かなくなるので、どちらも $P -> 0$ です。だから、そのあいだに最大があります。],
    number: [$beta = b$、$h = 0.10$~m のとき、波の力がする仕事率の平均は、力の振幅と速度の振幅の積の半分で、$(1 \/ 2) times 980 times (980 \/ 800) approx 600$~W です。取り出せる 300 W のちょうど2倍で、(5) の割合 $1 \/ 2$ と合います。],
  )
  #pitfall[
    - (1) で、太さが一定の板の式 $omega = sqrt(g \/ d)$ に、ブイが沈んでいる深さを入れる誤り：たとえば深さ 2.5 m とすると、周期が約 3.2 s になります。この式は $m = rho S d$、つまり下まで同じ太さのときのものです。ここでは $rho S times 2.5 "m" = 2500$~kg で、質量の 4000 kg と合わないことで気づけます。
    - (4) で、「抵抗が小さいほど大きく揺れるので、$beta$ は小さいほどよい」と考える誤り：$beta$ を0に近づけると、よく揺れても発電機は何も受け取りません。$P$ の式に $beta = 0$ を入れると気づけます。
    - (8) で、$P$ は $h^2$ に比例するからと、$beta = b$ のまま $9 times 300 = 2700$~W とする誤り：式の前提が破れるところまで式を使っています。先に振れ幅を計算して、1.5 m と比べると気づけます。
  ]
  #further[
    電池に抵抗をつないだときも、外の抵抗を電池の中の抵抗とそろえると、取り出せる電力が最大になります。電力が $beta \/ (b + beta)^2$ と同じ形になるからです。コイルとコンデンサーを加えた回路は、このブイと同じ共鳴の方程式にしたがいます。第20巻第7節「回路の振動」で扱います。
  ]
]
