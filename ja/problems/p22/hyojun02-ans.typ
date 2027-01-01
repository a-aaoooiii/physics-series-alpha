#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：電場の大きさ E/E_m（どちらも、耐えられる限界の電荷をのせたとき）。一様な材料は a/s、誘電率を変えた材料は1。曲線の下の面積が V1、V2（a = 2 mm、b = 8 mm）
#let fig-cable = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.95, 2.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  let pts = range(61).map(i => { let s = 2 + 6 * i / 60; (s * sx, 2 / s * sy) })
  line((2 * sx, 0), ..pts, (8 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((-0.15, 0), (9.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.2 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$（mm）])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[電場の大きさ $\/ E_upright(m)$])
  line(..pts, stroke: (paint: c.blue, thickness: 1.5pt))
  line((2 * sx, sy), (8 * sx, sy), stroke: (paint: c.orange, thickness: 1.5pt, dash: "dashed"))
  line((2 * sx, 0), (2 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((8 * sx, 0), (8 * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for k in (2, 4, 6, 8) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (k, tx) in ((0.25, [$0.25$]), (0.5, [$0.5$]), (1, [$1$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  content((5 * sx, sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[(2) 誘電率を変えた材料])
  content((5.0 * sx, 0.46 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[(1) 一様な材料])
})

#solution([2], level: "hyojun", title: [ケーブルの絶縁を、場所で変えて強くする], aim: [自由な電荷から電束密度を先に決め、誘電率で割って電場を設計すること。誘電率が場所で変わるときに現れる分極電荷を、$-op("div") bold(P)$ から求めて読むこと。], fuda: "22-2, 22-3, 17-7", back: [第3節の電束密度のガウスの法則、第2節の分極電荷、第17巻第7節のポテンシャルの差])[
  #plan[
    自由な電荷がわかっていて、形が円筒対称なので、電束密度 $D$ は誘電率と関係なく決まります。電場は $E = D \/ epsilon$ なので、$epsilon$ の選び方で形を変えられます。(1) と (2) では、「材料のどこかで電場が $E_upright(m)$ に届くとき」のポテンシャルの差を、電場の積分で求めます。

    (3) では、$bold(P) = bold(D) - epsilon_0 bold(E)$ から分極電荷を出します。円筒形の薄い層で数えると、$-op("div") bold(P)$ を公式なしで計算できます。
  ]
  #solve[
    #strong[(1)]　対称性から、電束密度は軸から外向きで、大きさは $s$ だけで決まります。半径 $s$（$a < s < b$）、長さ1の円筒面に電束密度のガウスの法則を使うと、$D times 2 pi s = lambda$ なので
    $ D = lambda / (2 pi s), quad E = D / epsilon = lambda / (2 pi epsilon s) $
    です。電場は $1 \/ s$ に比例するので、いちばん強いのは内側の導体の表面 $s = a$ です。

    $s = a$ での電場を $E(a)$ と書くと、電場は $E(s) = E(a) a \/ s$ と表せます。ポテンシャルの差は、これを $a$ から $b$ まで積分したものです。
    $ V = integral_a^b E(a) a / s dif s = E(a) a ln b / a $
    材料が傷まないのは $E(a) <= E_upright(m)$ のときなので、最大値は $V_1 = E_upright(m) a ln (b \/ a)$ です。

    $epsilon$ によらないのは、電場の形（$1 \/ s$ に比例）が $epsilon$ によらず、その高さの上限も $E_upright(m)$ で決まっているからです。$epsilon$ を大きくすると、のせられる電荷 $lambda$ は増えますが、そのときの電場の分布は同じです。
    #kotae[$E(s) = lambda \/ (2 pi epsilon s)$。$V_1 = E_upright(m) a ln (b \/ a)$。電場の形も、その高さの上限も、$epsilon$ によらないから。]

    #strong[(2)]　誘電率が $s$ で変わっても、$D times 2 pi s = lambda$ はそのまま成り立ちます。自由な電荷だけで決まる式だからです。電場の大きさがどこでも同じ $E$ になるには
    $ epsilon(s) = D / E = lambda / (2 pi E s) $
    であればよく、誘電率は $1 \/ s$ に比例します。$s = a$ での値と比べると、$epsilon(s) = epsilon(a) a \/ s$ です。

    ポテンシャルの差は $V = E (b - a)$ です。$E$ を $E_upright(m)$ まで上げられるので、$V_2 = E_upright(m) (b - a)$ です。数を入れます。$b \/ a = 4$ なので
    $ V_1 = 1.0 times 10^7 times 2.0 times 10^(-3) times 1.39 approx 2.8 times 10^4 "V" $
    $ V_2 = 1.0 times 10^7 times (8.0 - 2.0) times 10^(-3) = 6.0 times 10^4 "V" $
    で、約2.2倍です。図1の2本の線の下の面積が、$V_1$ と $V_2$ にあたります。比誘電率は、$s = a$ で8なら、$s = b$ では $8 times a \/ b = 2$ です。
    #kotae[$epsilon(s) = epsilon(a) a \/ s$、$V_2 = E_upright(m) (b - a)$。$V_1 approx 2.8 times 10^4$~V、$V_2 = 6.0 times 10^4$~V。$s = b$ での比誘電率は2。]

    #zu([1], fig-cable, [限界まで電荷をのせたときの、材料の中の電場（$a = 2.0$~mm、$b = 8.0$~mm）。一様な材料（青）では、内側の表面だけが限界で、外側には余裕がある。誘電率を $1 \/ s$ に比例させた材料（橙の破線）では、どこも同時に限界になる。線の下の面積がポテンシャルの差。])

    #strong[(3)]　分極は、外向きに
    $ P(s) = D - epsilon_0 E = epsilon(s) E - epsilon_0 E = ((epsilon(a) a) / s - epsilon_0) E $
    です。内部の分極電荷 $rho_upright(b) = -op("div") bold(P)$ を、半径 $s$ と $s + dif s$ の円筒面にはさまれた、長さ1の薄い層で求めます。層の体積は $2 pi s dif s$ です。層から出ていく $bold(P)$ の流束は、$2 pi s P(s)$ という量の、外側の面と内側の面での差なので
    $ rho_upright(b) times 2 pi s dif s = -upright(d) (2 pi s P), quad "つまり" quad rho_upright(b) = -1 / s (dif (s P)) / (dif s) $
    です。$s P = epsilon(a) a E - epsilon_0 s E$ で、第1項は定数、第2項の微分は $-epsilon_0 E$ です。したがって
    $ rho_upright(b) = (epsilon_0 E) / s $
    となり、正の分極電荷が、内側ほど濃く現れます。

    材料の表面の分極電荷は $bold(P) dot hat(bold(n))$ です（$hat(bold(n))$ は材料から外へ向かう法線）。内側の面では法線が軸のほうを向くので $-P(a)$、外側の面では $+P(b)$ です。長さあたりの量にするため、それぞれに $2 pi a$ と $2 pi b$ をかけます。
    $ s = a: quad -2 pi a P(a) = -2 pi (epsilon(a) - epsilon_0) a E $
    $ s = b: quad 2 pi b P(b) = 2 pi (epsilon(a) a - epsilon_0 b) E $
    内部の分は、$rho_upright(b)$ を体積で積分します。
    $ integral_a^b (epsilon_0 E) / s 2 pi s dif s = 2 pi epsilon_0 (b - a) E $
    3つを足します。$epsilon(a) a E$ の項は、内側の面と外側の面で打ち消し合います。残りは $2 pi epsilon_0 E$ をくくり出すと $a - b + (b - a) = 0$ で、合計は0です。
    #kotae[$rho_upright(b) = epsilon_0 E \/ s$。内側の面 $-2 pi (epsilon(a) - epsilon_0) a E$、外側の面 $2 pi (epsilon(a) a - epsilon_0 b) E$。\ 内部の合計 $2 pi epsilon_0 (b - a) E$ と合わせて0。]

    #strong[(4)]　材料の内部では $op("div") bold(D) = 0$ です。(1) のように誘電率が一様なら、$bold(P) = (1 - epsilon_0 \/ epsilon) bold(D)$ は $bold(D)$ に決まった数をかけたものなので、$op("div") bold(P)$ も0で、内部に分極電荷は現れません。

    (2) では、$bold(D)$ のうち $bold(P)$ が占める割合 $1 - epsilon_0 \/ epsilon(s)$ が、外側ほど小さくなります。1つの薄い層で見ると、内側の面を通って層へずれこむ正の電荷より、外側の面から層の外へずれ出る正の電荷のほうが少なくなります。その差の分だけ、正の電荷が層に残ります。

    次に、半径 $s$ の円筒の内側にある電荷を、長さあたりで数えます。まず、内側の導体の自由な電荷 $lambda = 2 pi epsilon(a) a E$ と、材料の内側の面の分極電荷を足すと
    $ 2 pi epsilon(a) a E - 2 pi (epsilon(a) - epsilon_0) a E = 2 pi epsilon_0 a E $
    です。半径 $s$ までの内部の分極電荷は、(3) の積分を $s$ で止めた $2 pi epsilon_0 (s - a) E$ です。すべて合わせると
    $ 2 pi epsilon_0 a E + 2 pi epsilon_0 (s - a) E = 2 pi epsilon_0 s E $
    で、ちょうど $s$ に比例して増えます。電場は、内側にあるすべての電荷を $2 pi epsilon_0 s$ で割ったものなので、$s$ が打ち消し合って一定になります。外へ行くほど、内部の分極電荷が足されて、$1 \/ s$ で弱まる分をちょうど補っているのです。
    #kotae[誘電率が変わると $bold(P)$ が $bold(D)$ に比例しなくなり、$op("div") bold(D) = 0$ でも $op("div") bold(P)$ が0にならないから。\ 半径 $s$ の内側の電荷が $2 pi epsilon_0 s E$ と $s$ に比例して増え、$1 \/ s$ を打ち消すから。]
  ]
  #verify(
    unit: [$rho_upright(b) = epsilon_0 E \/ s$ は、C/m² を m で割るので C/m³ です。$2 pi epsilon_0 s E$ は C/m² に m をかけるので、長さあたりの電荷 C/m です。],
    limit: [絶縁の層をうすくして、$b$ を $a$ に近づけます。$x = (b - a) \/ a$ とおくと、$ln (b \/ a) = ln (1 + x) approx x$ なので、$V_1 approx E_upright(m) a x = E_upright(m) (b - a) = V_2$ です。うすい層では平行板とほとんど同じで、誘電率を変える得はなくなります。],
    number: [比誘電率が $s = a$ で8の場合に、長さあたりの電荷を $2 pi epsilon_0 a E$ を1として数えます。自由な電荷は $8$、分極電荷は内側の面が $-7$、内部が $+3$、外側の面が $+4$ です。分極電荷の合計は $-7 + 3 + 4 = 0$ です。外側の面のすぐ内側までの合計は $8 - 7 + 3 = 4$ で、$b \/ a = 4$ と合います。],
  )
  #pitfall[
    #slip([(1) で「誘電率の大きい材料ほど電場が弱まるので、高いポテンシャルの差に耐える」とする], [電場が $1 \/ epsilon_upright(r)$ になるのは、同じ電荷をのせたときです。同じポテンシャルの差で比べると、電場は変わりません。], [$E(a) = V \/ (a ln (b \/ a))$ と書くと、$epsilon$ が入っていないことに気づけます。])
    #slip([(3) で、$rho_upright(b) = -upright(d) P \/ upright(d) s$ とする], [外側の層ほど面が広いことを忘れています。円筒形では、流束 $2 pi s P$ の変わり方を見なければなりません。], [上の「数値」と同じ数え方で、内部の合計が $8 ln 4 approx 11$ になり、分極電荷の合計が0になりません。])
    #slip([(3) で「自由な電荷がないから、内部の分極電荷も0」とする], [これは誘電率が一様なところで成り立つことです。誘電率が場所で変わると、成り立ちません。], [内部を0とすると、2つの面の分の和が $-7 + 4 = -3$ となり、合計が0になりません。])
  ]
  #further[
    誘電率をなめらかに変えるのは難しいので、実際には、層を重ねて近づけます。$2.0$〜$4.0$~mm の層の誘電率を、$4.0$〜$8.0$~mm の層の2倍にするだけでも、2つの層の内側の面が同時に $E_upright(m)$ になります。耐えられるポテンシャルの差は $E_upright(m) (2.0 "mm" times ln 2 + 4.0 "mm" times ln 2) approx 4.2 times 10^4$~V で、一様な材料の1.5倍です。
  ]
]
