#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：P(ω)。γ = 0.2ω0（青の実線）と γ = ω0（橙の破線）。縦は F0²/(2mω0) を単位に、P = γω²ω0/((ω0² − ω²)² + γ²ω²)（ω0 = 1）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.1
  let sy = 0.52
  let st = (paint: c.sub, thickness: 0.5pt)
  let dots = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (2.95 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 5.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.95 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  content((0, 5.7 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$P(omega)$])
  let p(w, g) = g * w * w / (calc.pow(1 - w * w, 2) + g * g * w * w)
  fplot(w => p(w, 1.0), 0, 2.8, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(w => p(w, 0.2), 0, 2.8, sx: sx, sy: sy, n: 280, stroke: (paint: c.blue, thickness: 1.3pt))
  for (y, t) in ((5, [$5 F_0^2 \/ (2 m omega_0)$]), (1, [$F_0^2 \/ (2 m omega_0)$])) {
    line((0, y * sy), (sx, y * sy), stroke: dots)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((sx, -0.06), (sx, 0.06), stroke: st)
  content((sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_0$])
  content((1.2 * sx, 4.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$gamma = 0.2 omega_0$：高くて細い])
  content((1.72 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$gamma = omega_0$：低くて広い])
})

// 図3：積分路。極はどちらも下半分。上の大きな半円だけが答えを決める
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.55
  line((-2.1, 0), (2.15, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75), (0, 1.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.2, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") omega$])
  content((0, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") omega$])
  line((-R, 0), (R, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((0.55, 0), (0.95, 0), color: c.blue, w: 1.4pt, s: 0.55)
  arc((R, 0), start: 0deg, stop: 180deg, radius: R, stroke: (paint: c.orange, thickness: 1.3pt))
  arr((R * calc.cos(48deg), R * calc.sin(48deg)), (R * calc.cos(54deg), R * calc.sin(54deg)), color: c.orange, w: 1.3pt, s: 0.6)
  let q = 0.08
  for x in (0.75, -0.75) {
    line((x - q, -0.36 - q), (x + q, -0.36 + q), stroke: (paint: c.red, thickness: 1.4pt))
    line((x - q, -0.36 + q), (x + q, -0.36 - q), stroke: (paint: c.red, thickness: 1.4pt))
  }
  content((0.92, -0.42), anchor: "west", lab(size: 8pt, fill: c.red)[極は2つとも下])
  content((1.2, 1.2), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$omega chi approx -1 \/ (m omega)$])
})

#solution([4], level: "hatten", title: [吸収の総量は、ばねにも摩擦にもよらない], aim: [0にならない大きな半円の積分を使って、応答関数の細かい形によらない量を取り出すこと。その量を、吸収の測定から電子の数を数える道具として読むこと。], fuda: "25-7, 25-11, 25-12, 23-6", back: [第12節の応答関数の極と因果律、第7節のコーシーの積分定理、第11節の半円の見積もり、第23巻第6節のローレンツ模型、第3巻第10節の仕事率の平均と共鳴の幅])[
  #plan[
    (1) では、定常な振動のあいだ、力がした仕事が、抵抗の奪うエネルギーと等しいことを使います。抵抗が奪う分は、抵抗の強さと、速度の大きさの2乗で決まります。

    (2) では、$chi$ の極が2つとも下半分にあることを使います。上で閉じると、1周の積分は0です。だから、実軸の積分は、半円の積分の符号を変えたものに等しくなります。いつもは半円を消しますが、ここでは半円だけが残るのです。

    (3) は、電子1個が (1) の物体と同じであることに気づけば、(1) と (2) を足し合わせるだけです。
  ]
  #solve[
    #strong[(1)]　#strong[グラフ]　$chi$ の分母と分子に、分母のかっこの複素共役をかけて、虚部を取り出します。
    $ op("Im") chi = 1 / m dot (gamma omega) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2), quad P(omega) = F_0^2 / (2 m) dot (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
    山の高さは $F_0^2 \/ (2 m gamma)$、幅は $gamma$ なので、$gamma$ が5倍になると、高さは5分の1に、幅は5倍になります（図2）。

    #zu([2], fig2, [仕事率の平均。$gamma$ を大きくすると、山は低くなり、その分だけ広がる。(2) で見るように、2つの曲線の下の面積は同じ。])

    #strong[抵抗が奪う分で見る]　定常な振動では、力がした仕事は、平均すると、抵抗が奪うエネルギーに等しくなります。抵抗力の大きさは $m gamma abs(dot(x))$ なので、速度の振幅を $v_0$ とすると、次の式になります。
    $ P = 1 / 2 m gamma v_0^2, quad v_0 = omega abs(chi) F_0 = (omega F_0) / (m sqrt((omega_0^2 - omega^2)^2 + gamma^2 omega^2)) $
    $P$ の変わり方は、$gamma$ と $v_0^2$ のかけ算で決まります。

    #strong[$omega = omega_0$ のとき]　根号の中は $gamma^2 omega^2$ だけになり、$v_0 = F_0 \/ (m gamma)$ です。加速に要る力を、ばねの力がちょうど受け持つので、加えた力は抵抗力だけと釣り合います。$gamma$ が5倍なら $v_0$ は5分の1で、$P$ は $5 times (1 \/ 5)^2 = 1 \/ 5$ 倍です。

    #strong[遠く離れたとき]　$abs(omega_0^2 - omega^2)$ が $gamma omega$ よりずっと大きいと、$v_0 approx omega F_0 \/ (m abs(omega_0^2 - omega^2))$ です。速度の大きさは、ばねと質量で決まり、$gamma$ によりません。だから、$P$ は $gamma$ に比例し、約5倍になります。

    #kotae[グラフは図2。$omega_0$ では、速度が抵抗で決まる（$v_0 = F_0 \/ (m gamma)$）ので、$P$ は5分の1。遠く離れると、速度はばねと質量で決まり、$P$ は $gamma$ に比例して約5倍。]

    #strong[(2)]　#strong[1周の積分は0]　$chi$ の極は、$omega^2 + ii gamma omega - omega_0^2 = 0$ の2つの解です。解の公式から、$gamma < 2 omega_0$ なら虚部はどちらも $-gamma \/ 2$ です。$gamma >= 2 omega_0$ なら、解はどちらも純虚数で、虚部は $(-gamma plus.minus sqrt(gamma^2 - 4 omega_0^2)) \/ 2 < 0$ です。どの $gamma > 0$ でも、極は下半分にあります。

    だから $omega chi(omega)$ は、実軸の上と上半分で正則です。図3の道にそった1周の積分は、コーシーの積分定理から0です。半径 $R$ の半円を $C_R$ とします。
    $ integral_(-R)^R omega chi dif omega + integral_(C_R) omega chi dif omega = 0 $

    #zu([3], fig3, [実軸の区間と大きな半円をつないだ道。内側に極がないので、1周の積分は0になる。])

    #strong[半円の積分]　$abs(omega)$ が大きいと、分母では $-omega^2$ が主役で、$omega chi approx -1 \/ (m omega)$ です。ずれの大きさを確かめます。
    $ omega chi + 1 / (m omega) = 1 / m dot (omega^2 + (omega_0^2 - omega^2 - ii gamma omega)) / (omega (omega_0^2 - omega^2 - ii gamma omega)) = 1 / m dot (omega_0^2 - ii gamma omega) / (omega (omega_0^2 - omega^2 - ii gamma omega)) $
    半円の上では、この大きさは $(omega_0^2 + gamma R) \/ [m R (R^2 - gamma R - omega_0^2)]$ 以下です。半円の長さ $pi R$ をかけても、$R -> infinity$ で0に近づきます。だから、半円の積分は $-1 \/ (m omega)$ の積分に近づきます。

    $omega = R ee^(ii theta)$ とおくと $dif omega \/ omega = ii dif theta$ なので、$R$ によらない値になります。
    $ integral_(C_R) (-1 / (m omega)) dif omega = -1 / m integral_0^pi ii dif theta = -(ii pi) / m $

    #strong[2つを合わせる]　$R -> infinity$ で実軸の積分は $+ii pi \/ m$ に近づきます。両辺の虚部をとると、$omega$ は実軸の上で実数なので、求める積分になります。
    $ S = integral_(-infinity)^infinity omega op("Im") chi dif omega = pi / m $
    $omega op("Im") chi$ は、遠くで $1 \/ omega^2$ のように小さくなるので、両端をそろえずに動かしても同じ値です。実部の $omega op("Re") chi$ は奇関数で、両端をそろえた積分は0です。これも、右辺が純虚数であることと合っています。

    #strong[使った性質]　使ったのは、次の2つだけです。

    - $chi$ が、実軸と上半分で正則なこと。力を加える前に動き出さない、という因果律の表れです。
    - $abs(omega)$ が大きいところで、$chi approx -1 \/ (m omega^2)$ となること。

    2つ目が、$S$ の値を決めます。力がとても速く振動すると、物体は少ししか動かないうちに力の向きが変わります。変位が小さいので、ばねの力は小さく、速度も小さいので、抵抗も小さくなります。残るのは $m dot.double(x) = F$ だけで、束縛のない物体と同じ動きです。だから、答えに残るのは質量 $m$ だけです。

    #kotae[$S = pi \/ m$。決め手は、$chi$ が実軸と上半分で正則なことと、$abs(omega)$ が大きいと $chi approx -1 \/ (m omega^2)$ となること。速い力には、ばねも抵抗も間に合わず、慣性項だけが残る。]

    #strong[(3)]　電子1個が受ける力の大きさは $e E_0 cos omega t$ です（向きの符号は、仕事の平均に関係しません）。種類 $j$ の電子の応答関数を $chi_j$ とすると、(1) から、電子1個が1秒あたりに受けとるエネルギーの平均は $(1 \/ 2) e^2 E_0^2 omega op("Im") chi_j$ です。まばらな気体なので、電子の数だけ足します。
    $ A(omega) = (e^2 E_0^2) / 2 (N_1 omega op("Im") chi_1 + N_2 omega op("Im") chi_2) $

    #strong[2つの山]　山が離れていて細いので、それぞれの山の近くでは、もう一方は無視できます。(1) から、山 $j$ の高さは $h_j = N_j e^2 E_0^2 \/ (2 m gamma_j)$、幅は $g_j = gamma_j$ です。かけると $gamma_j$ が消えます。
    $ h_j g_j = (e^2 E_0^2) / (2 m) N_j $
    高さと幅の積が、電子の数に比例します。
    $ N_1 : N_2 = h_1 g_1 : h_2 g_2 = (1 times 6) : (3 times 1) = 2 : 1 $
    低くても幅の広い山1のほうに、電子が多くあります。

    #strong[電子の総数]　$omega op("Im") chi_j$ は偶関数なので、0から $infinity$ までの積分は、(2) の値の半分の $pi \/ (2 m)$ です。$omega_j$ や $gamma_j$ がどんな値でも同じなので、足すと電子の数だけが残ります。
    $ integral_0^infinity A(omega) dif omega = (e^2 E_0^2) / 2 dot pi / (2 m) (N_1 + N_2) = (pi e^2 E_0^2) / (4 m) (N_1 + N_2) $
    $N_1 + N_2$ について解けば、右辺は測れる量と、電子の質量と電荷だけになります。山が重なっていても、幅が広くても、使えます。種類が3つ以上でも同じです。

    #kotae[$N_1 : N_2 = 2 : 1$。電子の総数は $N_1 + N_2 = (4 m \/ (pi e^2 E_0^2)) integral_0^infinity A(omega) dif omega$ で、$omega_j$ にも $gamma_j$ にもよらない。]
  ]
  #verify(
    unit: [$chi$ は変位 ÷ 力なので、単位は m/N です。$omega op("Im") chi dif omega$ は m/(N·s²) で、N = kg·m/s² を使うと 1/kg となり、$pi \/ m$ とそろいます。],
    limit: [ばねがない場合（$omega_0 = 0$）は、$omega op("Im") chi = gamma \/ [m (omega^2 + gamma^2)]$ です。$omega = gamma tan u$ とおけば直接積分でき、$integral_(-infinity)^infinity gamma dif omega \/ (omega^2 + gamma^2) = pi$ から、同じ $pi \/ m$ になります。],
    number: [細い山1つの面積を、高さと幅から見積もります。山の近くでは、次のように近似できます。
      $ omega op("Im") chi approx (1 \/ m gamma) / (1 + [2 (omega - omega_0) \/ gamma]^2) $
      この形の山の面積は、（高さ）×（幅）× $pi \/ 2$ で、$(1 \/ m gamma) times gamma times pi \/ 2 = pi \/ (2 m)$ です。$-omega_0$ にも同じ山があり、合わせて $pi \/ m$ です。],
  )
  #pitfall[
    #slip([上の半円に沿う積分を、いつものように0とする], [$omega chi$ は $1 \/ abs(omega)$ でしか小さくならず、半円の長さ $pi R$ をかけると、一定の大きさが残ります。], [$S = 0$ になります。ところが $omega op("Im") chi$ は、$omega = 0$ のほかではいつも正なので、積分が0になるはずがありません。])
    #slip([電子の数の比を、山の高さだけで比べる], [高さは、電子の数だけでなく、抵抗にもよります（$N_j \/ gamma_j$ に比例します）。], [$1 : 3$ となり、多いほうが入れかわります。電子の数が同じでも、$gamma$ が大きいと山は低くなることを、図2で確かめると気づけます。])
    #slip([(3) の積分に、(2) の $pi \/ m$ をそのまま使う], [測定は $omega > 0$ だけです。(2) の積分は、負の $omega$ も含んでいます。], [電子の総数が、正しい値の半分になります。確かめの「数値」のように、細い山1つの面積を高さと幅から見積もると気づけます。])
  ]
  #further[
    電子の数を変えないかぎり、面積は変わりません。だから、ある振動数での吸収を弱めると、その分だけ、別の振動数での吸収が必ず強くなります。物質を透明にする工夫は、吸収を、見たい振動数の外へ移しているのです。
  ]
]
