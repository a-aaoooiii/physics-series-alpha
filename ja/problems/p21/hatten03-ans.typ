#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：z 軸の正の側から見た断面。左（はじめ）：E は外向き、B は ⊙、ε0E×B は時計回り。
// 右（縮むとき）：電荷の速度は軸に向かい、磁場の力は反時計回り
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let odot(p, r: 0.1, col: c.green) = {
    circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
    circle(p, radius: r * 0.28, fill: col, stroke: none)
  }
  let b = 2.05
  let a1 = 0.85
  // 左
  circle((0, 0), radius: b, stroke: (paint: c.ink, thickness: 1.8pt))
  circle((0, 0), radius: a1, stroke: (paint: c.orange, thickness: 1.8pt))
  for k in range(4) {
    let th = k * 90deg + 45deg
    arr((calc.cos(th) * (a1 + 0.08), calc.sin(th) * (a1 + 0.08)), (calc.cos(th) * (a1 + 0.92), calc.sin(th) * (a1 + 0.92)), color: c.blue, w: 1pt, s: 0.45)
  }
  content((1.02, 1.36), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  for k in range(4) {
    let th = k * 90deg + 14deg
    arc((0, 0), start: th + 11deg, stop: th - 27deg, radius: 1.45, anchor: "origin", stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  }
  for th in (0deg, 90deg, 180deg, 270deg) {
    odot((1.77 * calc.cos(th), 1.77 * calc.sin(th)))
  }
  odot((0, 0))
  content((0.14, 0), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  line((1.45 * calc.cos(-8deg), 1.45 * calc.sin(-8deg)), (2.35, -0.42), stroke: (paint: c.red, thickness: 0.4pt))
  content((2.38, -0.44), anchor: "west", lab(size: 8.5pt, fill: c.red)[$epsilon_0 bold(E) times bold(B)$])
  content((-a1 * 0.72 - 0.02, 0.0), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$+lambda$])
  content((b * calc.cos(125deg) - 0.08, b * calc.sin(125deg) + 0.05), anchor: "south-east", lab(size: 8.5pt)[$-lambda$])
  content((0, -b - 0.2), anchor: "north", lab(size: 8.5pt)[はじめ])
  // 右
  let ox = 7.2
  circle((ox, 0), radius: b, stroke: (paint: c.ink, thickness: 1.8pt))
  circle((ox, 0), radius: 1.35, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  circle((ox, 0), radius: 0.95, stroke: (paint: c.orange, thickness: 1.8pt))
  for k in range(4) {
    let th = k * 90deg
    let px = ox + 0.95 * calc.cos(th)
    let py = 0.95 * calc.sin(th)
    arr((px, py), (px - 0.5 * calc.cos(th), py - 0.5 * calc.sin(th)), color: c.ink, w: 1pt, s: 0.45)
    arr((px, py), (px - 0.75 * calc.sin(th), py + 0.75 * calc.cos(th)), color: c.purple, w: 1.2pt, s: 0.5)
  }
  content((ox + 0.7, -0.08), anchor: "north", lab(size: 8.5pt)[$bold(v)$])
  content((ox + 1.38, 0.5), anchor: "west", lab(size: 8.5pt, fill: c.purple)[力])
  odot((ox + 1.7 * calc.cos(68deg), 1.7 * calc.sin(68deg)))
  odot((ox + 1.7 * calc.cos(248deg), 1.7 * calc.sin(248deg)))
  odot((ox, 0))
  content((ox, -b - 0.2), anchor: "north", lab(size: 8.5pt)[縮むあいだ])
})

#solution([3], level: "hatten", title: [縮む帯電円筒は、なぜ回りだすのか], aim: [電荷が動くときの磁場の力と、磁場が変わるときの電場の力を、どちらも「場にあった角運動量の受けわたし」として1つに見ること。], fuda: "21-3, 21-5, 5-4", back: [第5節の電磁場の運動量の密度、第3節のローレンツ力とファラデーの法則の積分の形、第5巻第4節の角運動量とトルク])[
  #plan[
    電場は2つの円筒のあいだだけにあるので、場の角運動量は、そこで（軸からの距離）×（運動量の密度の、軸を囲む向きの成分）を足せば求まります。

    内側の円筒を回す力は、2つあります。縮むときは、電荷が磁場の中を動くので、磁場の力がはたらきます。磁場を弱めるときは、電荷の場所に、軸を囲む向きの電場ができます。どちらも、トルクを時間で積分して、角運動量の変化にします。最後に、2つのトルクを合わせると1つの量の時間微分になることを見つけると、順番によらない理由が言えます。
  ]
  #solve[
    #strong[(1)]　軸から離れる向きの単位ベクトルを $bold(e)_s$、軸を囲む向き（磁場と右手の関係）の単位ベクトルを $bold(e)_phi$ とします。ガウスの法則と対称性から、電場は $a_1 < s < b$ だけにあり、内側の円筒の電荷で決まります。内側の円筒の中では、囲む電荷が0なので0、外側の円筒の外でも、合計の電荷が0なので0です。
    $ bold(E) = lambda / (2 pi epsilon_0 s) bold(e)_s quad (a_1 < s < b) $

    $bold(e)_s times bold(e)_z = -bold(e)_phi$ なので、運動量の密度は
    $ epsilon_0 bold(E) times bold(B) = epsilon_0 lambda / (2 pi epsilon_0 s) B (bold(e)_s times bold(e)_z) = -(lambda B) / (2 pi s) bold(e)_phi $
    で、軸を、磁場と左手の関係に囲みます（図1の左）。

    $bold(e)_s times bold(e)_phi = bold(e)_z$ なので、角運動量の密度の $z$ 成分は、これに $s$ をかけた $-lambda B \/ (2 pi)$ で、場所によらず一定です。長さあたりの場の角運動量を $L_"f"$ と書くと、2つの円筒のあいだの断面積 $pi (b^2 - a_1^2)$ をかけて、次の値になります。
    $ L_"f" = -(lambda B) / (2 pi) times pi (b^2 - a_1^2) = -(lambda B (b^2 - a_1^2)) / 2 $

    #zu([1], fig1, [$z$ 軸の正の側から見た断面。左：はじめの場。電場（青）は外向き、磁場（緑）は手前向き、運動量の密度（赤）は時計回り。右：内側の円筒が縮むあいだ。軸に向かう速度 $bold(v)$ の正の電荷が受ける磁場の力（紫）は、反時計回り。])

    #kotae[$L_"f" = -lambda B (b^2 - a_1^2) \/ 2$。図は図1の左。]

    #strong[(2)]　縮む途中の半径を $R(t)$ とします。内側の円筒の電荷は、$bold(e)_s$ の向きの速度成分 $upright(d) R \/ upright(d) t$（負）で、軸へ向かって動きます。円筒が回りはじめると、$bold(e)_phi$ の向きの速度もつきます。

    磁場の力 $lambda bold(v) times bold(B)$ を、2つの成分に分けて考えます。$bold(e)_phi times bold(e)_z = bold(e)_s$ なので、回る速度による力は $bold(e)_s$ の向きで、軸のまわりのトルクになりません。仕掛けの力も、2つの円筒の電荷の電場の力も、$bold(e)_s$ の向きなので、トルクは0です。トルクになるのは、縮む速度による力だけです。
    $ lambda (upright(d) R) / (upright(d) t) bold(e)_s times B bold(e)_z = -lambda B (upright(d) R) / (upright(d) t) bold(e)_phi $
    $upright(d) R \/ upright(d) t < 0$ なので、力は $+bold(e)_phi$ の向きです（図1の右）。

    長さあたりのトルクは、この力に腕の長さ $R$ をかけたものです。これは、$R^2$ の時間微分でまとめられます。
    $ -lambda B R (upright(d) R) / (upright(d) t) = -(upright(d)) / (upright(d) t) ((lambda B R^2) / 2) $
    角運動量の変化は、トルクを時間で積分したものなので、内側の円筒が得る角運動量 $L_"in"$ は
    $ L_"in" = -(lambda B) / 2 (a_2^2 - a_1^2) = (lambda B (a_1^2 - a_2^2)) / 2 $
    で、正です。円筒は、磁場と右手の関係に回りだします。縮む速さの変わり方には、よりません。

    いっぽう、縮んだあとの場の角運動量は、(1) の $a_1$ を $a_2$ に替えたものなので、変化は
    $ -(lambda B (b^2 - a_2^2)) / 2 + (lambda B (b^2 - a_1^2)) / 2 = -(lambda B (a_1^2 - a_2^2)) / 2 $
    です。場の角運動量は、円筒が得たのとちょうど同じだけ減っています。電場のある場所が $a_2 < s < a_1$ にも広がり、そこに、負の（時計回りの）角運動量をもつ場が新しくできたからです。

    外側の円筒の場所の電場は、内側の電荷の合計だけで決まり、縮んでも変わりません。外側の円筒は、軸のまわりのトルクを受けません。

    #kotae[内側の円筒は $+lambda B (a_1^2 - a_2^2) \/ 2$ を得る。場の角運動量は、ちょうど同じだけ減る。]

    #strong[(3)]　磁場を、一様なまま $B(t)$ と弱めます。磁場は軸のまわりに対称なので、半径 $s <= b$ の円でファラデーの法則を使うと
    $ 2 pi s E_phi = -pi s^2 (upright(d) B) / (upright(d) t) quad "より" quad E_phi = -s / 2 (upright(d) B) / (upright(d) t) $
    です。電荷 $lambda$ が半径 $R$ にある円筒が受ける、長さあたりのトルクは
    $ R times lambda E_phi (R) = -(lambda R^2) / 2 (upright(d) B) / (upright(d) t) $
    で、磁場が $B$ から0になるまで積分すると、$+lambda R^2 B \/ 2$ です。

    内側の円筒は $R = a_2$ なので $+lambda B a_2^2 \/ 2$ を得ます。(2) の分と合わせて、最後の角運動量は
    $ (lambda B (a_1^2 - a_2^2)) / 2 + (lambda B a_2^2) / 2 = (lambda B a_1^2) / 2 $
    で、$a_2$ が消えます。外側の円筒は、電荷が $-lambda$、半径が $b$ なので、最後の角運動量は $-lambda B b^2 \/ 2$ です。2つの和は
    $ (lambda B a_1^2) / 2 - (lambda B b^2) / 2 = -(lambda B (b^2 - a_1^2)) / 2 $
    で、はじめの場の角運動量 $L_"f"$ に等しくなります。磁場が0になると場の角運動量は0なので、はじめに場にあった角運動量が、すべて2つの円筒に移りました。

    #strong[順番を変えたとき]　半径 $R(t)$ と磁場 $B(t)$ が同時に変わるとします。内側の円筒が受けるトルクは、縮む速度による磁場の力の分と、誘導電場の分の和です。積の微分を逆に使うと、1つにまとまります。
    $ -lambda B R (upright(d) R) / (upright(d) t) - (lambda R^2) / 2 (upright(d) B) / (upright(d) t) = -(upright(d)) / (upright(d) t) ((lambda B R^2) / 2) $

    つまり、内側の円筒の角運動量と $lambda B R^2 \/ 2$ の和は、$R$ と $B$ をどう変えても、いつも一定です。はじめは $0 + lambda B a_1^2 \/ 2$、最後は磁場が0なので、円筒の角運動量だけになります。だから、最後の角運動量は、縮めるのと磁場を弱めるのを、どんな順番で行っても $lambda B a_1^2 \/ 2$ です。

    たとえば、先に磁場を0にすると、半径 $a_1$ のままで $lambda B a_1^2 \/ 2$ を受けとります。そのあと縮めても、磁場がないのでトルクはなく、角運動量は変わりません（半径が小さくなるので、回る速さは大きくなります）。外側の円筒は、半径が $b$ のままなので、どの順番でも $-lambda B b^2 \/ 2$ です。

    #kotae[内側 $+lambda B a_1^2 \/ 2$、外側 $-lambda B b^2 \/ 2$ で、和は (1) の $L_"f"$。\ 順番を変えても同じ。（内側の角運動量）$+ lambda B R^2 \/ 2$ が、いつも一定だから。]
  ]
  #verify(
    unit: [$lambda B a_1^2$ は $("C/m") times ("N·s/(C·m)") times "m"^2 = "N·s"$ です。長さあたりの角運動量の単位は （N·s·m）÷ m $=$ N·s なので、合っています。],
    limit: [$b -> a_1$ とすると $L_"f" -> 0$ です。このとき、最後の角運動量は内側と外側で大きさが等しく逆向きになり、和が0になることと合います。$a_2 -> a_1$（縮まない）では、(2) の角運動量は0です。],
    number: [$lambda = 1.0 times 10^(-6)$~C/m、$B = 1.0$~T、$a_1 = 10$~cm、$b = 20$~cm、$a_2 = 5.0$~cm とします。はじめの場は $-1.5 times 10^(-8)$~N·s です。内側の円筒は、縮むときに $3.75 times 10^(-9)$~N·s、磁場を切るときに $1.25 times 10^(-9)$~N·s を得て、合計 $5.0 times 10^(-9)$~N·s です。外側は $-2.0 times 10^(-8)$~N·s で、和は $-1.5 times 10^(-8)$~N·s になり、はじめの値と一致します。],
  )
  #pitfall[
    - 仕掛けの力が軸に向かうだけだから、(2) で円筒は回らないとする誤り：動く電荷には、速度に垂直な磁場の力がはたらきます。場の角運動量は $lambda B (a_1^2 - a_2^2) \/ 2$（上の数値で $3.75 times 10^(-9)$~N·s）だけ減るのに、受けとる相手がいなくなることで気づけます。
    - 場の角運動量を、軸から $b$ まで足して $-lambda B b^2 \/ 2$ とする誤り：内側の円筒の中には電場がありません。この値だと、縮んでも場の角運動量が変わらず、(2) の円筒の角運動量と合わないことで気づけます。
    - (3) で、内側の円筒の最後の角運動量を、磁場を切ったときの分 $lambda B a_2^2 \/ 2$ だけにする誤り：(2) で得た分が抜けています。外側との和が、$L_"f"$ に合わないことで気づけます（縮めない $a_2 = a_1$ のときだけは、(2) の分が0なので合います）。
  ]
  #further[
    一様な磁場のベクトルポテンシャルは、軸を囲む向きに $A_phi = B s \/ 2$ なので、一定の量は、（円筒の角運動量）$+ lambda R A_phi (R)$ と書けます。軸のまわりに対称な磁場の中では、1個の電荷でも、（角運動量）$+ q s A_phi$ が変わりません。その理由は、第31巻第7節「荷電粒子のラグランジアン」でわかります。
  ]
]
