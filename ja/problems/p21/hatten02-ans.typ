#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：軸の正の側から見た断面。ソレノイド（半径 a）の中の磁場は ⊙。電荷 q は (s0, 0)。
// 中の電場は、電荷から遠ざかる向き（青）。ε0 E×B（赤）は、電場を時計回りに 90° 回した向きで、合計は +y（電荷の場所の e_φ）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let odot(p, r: 0.09, col: c.green) = {
    circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
    circle(p, radius: r * 0.28, fill: col, stroke: none)
  }
  let a = 1.5
  let q = (4.4, 0)
  line((0, 0), (5.4, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((0, 0), radius: a, fill: c.green-l, stroke: (paint: c.orange, thickness: 1.8pt))
  // 電場と運動量の密度（E ∝ 1/ρ、ε0E×B は E を −90° 回した向き）
  for p in ((-0.75, 0.62), (0.55, 0.78), (-0.75, -0.72), (0.55, -0.72)) {
    let (x, y) = p
    let dx = x - q.at(0)
    let dy = y - q.at(1)
    let d2 = dx * dx + dy * dy
    let k = 2.5
    arr((x, y), (x + k * dx / d2, y + k * dy / d2), color: c.blue, w: 1pt, s: 0.45)
    arr((x, y), (x + k * dy / d2, y - k * dx / d2), color: c.red, w: 1pt, s: 0.45)
  }
  odot((0, 0))
  content((0.13, -0.02), anchor: "north-west", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  content((-1.0, 0.72), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  content((0.66, 1.52), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$epsilon_0 bold(E) times bold(B)$])
  circle(q, radius: 0.09, fill: c.ink, stroke: none)
  content((q.at(0), -0.15), anchor: "north", lab(size: 8.5pt)[$q$])
  arr(q, (q.at(0), 0.95), color: c.purple, w: 1.2pt, s: 0.5)
  content((q.at(0) + 0.1, 0.72), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$bold(A)$（$bold(e)_phi$ の向き）])
  // 寸法
  line((0, -1.85), (q.at(0), -1.85), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((0, -0.12), (0, -1.95), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((q.at(0), -0.5), (q.at(0), -1.95), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((q.at(0) / 2 + 0.4, -1.8), anchor: "south", lab(size: 8.5pt)[$s_0$])
  line((-0.09, 0), (-a, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.8, 0.03), anchor: "south", lab(size: 8.5pt)[$a$])
})

#solution([2], level: "hatten", title: [止まった電荷とソレノイドの、場の運動量], display: [止まった電荷とソレノイドの、\ 場の運動量], aim: [場の運動量を、場のある空間での和から、電荷のある場所での和へ書きかえること。その結果を、磁場を切ったときの力積と結んで、ベクトルポテンシャルの意味を読むこと。], fuda: "21-5, 21-6, 21-7, 19-9", back: [第5節の電磁場の運動量の密度、第6節のポテンシャルで書いた電場、第7節のクーロンゲージ、第19巻第9節のベクトルポテンシャルの積分の式])[
  #plan[
    静電場は $bold(E) = -nabla phi$ なので、$bold(E) times bold(B)$ には $nabla phi times bold(B)$ が出ます。これを、積の微分で「回転の形」と「$phi op("rot") bold(B)$」に分けると、回転の形は遠くの面の積分になって消え、$phi bold(J)$ が残ります。2つめの等号は、$phi$ と $bold(A)$ を、電荷と電流についての積分の式で書けば、足す順番を入れかえるだけです。

    (2) の直接の計算は、軸の向きに先に足すと、点電荷の電場が線電荷の電場に変わります。断面での和は、一様に帯電した円柱の電場から、作用反作用の法則で読みとります。（(1) の2つめの等号は、グリーンの恒等式でも示せます。）
  ]
  #solve[
    #strong[(1)]　#strong[1つめの等号]　止まった電荷の電場は $bold(E) = -nabla phi$ です。まず、$op("rot") (phi bold(B))$ を計算します。その $x$ 成分は、積の微分から
    $ (partial (phi B_z)) / (partial y) - (partial (phi B_y)) / (partial z) = phi ((partial B_z) / (partial y) - (partial B_y) / (partial z)) + ((partial phi) / (partial y) B_z - (partial phi) / (partial z) B_y) $
    で、右辺は $phi op("rot") bold(B)$ と $nabla phi times bold(B)$ の $x$ 成分の和です。ほかの成分も同じなので
    $ op("rot") (phi bold(B)) = phi op("rot") bold(B) + nabla phi times bold(B) $
    が成り立ちます。

    場は時間によらないので、$op("rot") bold(B) = mu_0 bold(J)$ です。上の式を $nabla phi times bold(B)$ について解くと
    $ bold(E) times bold(B) = -nabla phi times bold(B) = mu_0 phi bold(J) - op("rot") (phi bold(B)) $
    となります。これに $epsilon_0$ をかけて、空間全体で足します。最後の項の積分が0なら、$mu_0 epsilon_0 = 1 \/ c^2$ から、1つめの等号が出ます。

    最後の項を調べます。$bold(F) = phi bold(B)$ とおくと、$op("rot") bold(F)$ の $x$ 成分は、ベクトル場 $(0, F_z, -F_y)$ の発散です。
    $ (op("rot") bold(F))_x = (partial F_z) / (partial y) - (partial F_y) / (partial z) = op("div") (0, F_z, -F_y) $
    大きな球の中で体積積分すると、ガウスの定理から、球面の上の $(0, F_z, -F_y)$ の流束になります。その大きさは、（球面の上の $abs(phi bold(B))$ の最大値）×（球面の面積）以下です。

    電荷も電流も有限の範囲にあるので、遠くで $phi$ は $1 \/ r$、$abs(bold(B))$ は $1 \/ r^2$ か、それより速く小さくなります。$abs(phi bold(B))$ は $1 \/ r^3$ かそれより速く小さくなり、面積 $4 pi r^2$ をかけても $1 \/ r$ のように0に近づきます。$y$、$z$ 成分も同じなので、最後の項の積分は0です。これで、1つめの等号が示せました。
    $ integral epsilon_0 bold(E) times bold(B) dif V = mu_0 epsilon_0 integral phi bold(J) dif V = 1 / c^2 integral phi bold(J) dif V $

    #strong[2つめの等号]　遠くで0に近づく静電ポテンシャルと、クーロンゲージで遠くで0に近づくベクトルポテンシャルは、次の式で書けます。
    $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral (rho(bold(r)')) / abs(bold(r) - bold(r)') dif V', quad bold(A)(bold(r)') = mu_0 / (4 pi) integral (bold(J)(bold(r))) / abs(bold(r)' - bold(r)) dif V $
    1つめの式を $integral phi bold(J) dif V$ に入れます。$1 \/ (c^2 epsilon_0) = mu_0$ なので
    $ 1 / c^2 integral phi bold(J) dif V = mu_0 / (4 pi) integral integral (rho(bold(r)') bold(J)(bold(r))) / abs(bold(r) - bold(r)') dif V' dif V $
    です。足す順番を入れかえて、$bold(r)$ について先に足すと、$rho(bold(r)')$ にかかる部分は、ちょうど $bold(A)(bold(r)')$ の式です。
    $ 1 / c^2 integral phi bold(J) dif V = integral rho(bold(r)') (mu_0 / (4 pi) integral (bold(J)(bold(r))) / abs(bold(r)' - bold(r)) dif V) dif V' = integral rho bold(A) dif V' $

    #kotae[$bold(E) times bold(B) = mu_0 phi bold(J) - op("rot") (phi bold(B))$ で、回転の項は遠くの面の積分になって消える。\ 2つめの等号は、$phi$ と $bold(A)$ の積分の式で、足す順番を入れかえたもの。]

    #strong[(2)]　磁場の向きを $z$ とし、$bold(e)_phi$ を、軸を囲む向き（磁場と右手の関係）の単位ベクトルとします。

    #strong[(1) から求める]　ソレノイドは、長さが有限で、$a$ や $s_0$ よりずっと長いものと考えます。電流は有限の範囲にあるので、(1) がそのまま使えます。両端から遠いところの $bold(A)$ は、対称性から $bold(e)_phi$ の向きで、大きさは軸からの距離 $s$ だけで決まります（この形なら $op("div") bold(A) = 0$ です）。半径 $s > a$ の円を1周する $bold(A)$ の線積分は、円を通る磁束 $Phi$ に等しいので
    $ 2 pi s A_phi = Phi quad "より" quad A_phi = Phi / (2 pi s) $
    で、遠くで0に近づきます。電荷は $s_0$ の1点にあるので、$integral rho bold(A) dif V = q bold(A)(s_0)$ です。場の運動量 $bold(P)$ は
    $ bold(P) = (q Phi) / (2 pi s_0) bold(e)_phi $
    になります。$bold(e)_phi$ は、電荷のある点での、軸を囲む向きです。

    #strong[直接足す]　電荷を $x$ 軸の上の $(s_0, 0, 0)$ に置きます。電荷のある点では $bold(e)_phi = bold(e)_y$ です。磁場は半径 $a$ の円柱の中だけにあり、$bold(B) = B bold(e)_z$、$Phi = pi a^2 B$ です。$bold(E) times bold(B)$ に残るのは、電場の、$z$ 軸に垂直な成分だけです。

    先に、$z$ の向きに足します。両端は遠いので、$z$ は $-infinity$ から $infinity$ まで足してかまいません。断面の中の点 P を通り、$z$ 軸に平行な直線を考え、その直線と、電荷を通る平行な直線との距離を $ell$ とします。直線の上の、高さ $z$ の点での電場の垂直な成分は、P の側へ、電荷から遠ざかる向きに $q ell \/ (4 pi epsilon_0 (ell^2 + z^2)^(3 \/ 2))$ です。$z = ell tan beta$ とおくと
    $ integral_(-infinity)^infinity (ell dif z) / (ell^2 + z^2)^(3 \/ 2) = 1 / ell integral_(-pi \/ 2)^(pi \/ 2) cos beta dif beta = 2 / ell $
    なので、$z$ の向きに足した電場は $q \/ (2 pi epsilon_0 ell)$ です。これは、電荷のところに、線密度 $q$ の長い線電荷を置いたときの電場と同じ形です。

    次に、断面（半径 $a$ の円板）で足します。向きは、どの点でも「電荷の線から P へ」です。ここで、逆向きの見方をします。円柱の中に一様な電荷密度 $rho_0$ があるとき、断面の面積 $dif x dif y$ の細い柱は、電荷の場所に $rho_0 dif x dif y \/ (2 pi epsilon_0 ell)$ の電場を「P から電荷へ」の向きにつくります。これを全部足すと、対称性とガウスの法則から、円柱の外の電場になります。
    $ integral (rho_0 dif x dif y) / (2 pi epsilon_0 ell) ("P から電荷への向き") = (rho_0 pi a^2) / (2 pi epsilon_0 s_0) bold(e)_x $
    いま足したい量は、$rho_0$ を $q$ に替え、向きを逆にしたものです（2つの線電荷が及ぼし合う力が、作用反作用の法則を満たすのと同じことです）。したがって
    $ integral bold(E)_perp dif V = -(q pi a^2) / (2 pi epsilon_0 s_0) bold(e)_x $
    です。$bold(E)_perp$ は電場の垂直な成分で、積分はソレノイドの中でとりました。

    $bold(e)_x times bold(e)_z = -bold(e)_y$ なので、$epsilon_0$ と $B bold(e)_z$ をかけて
    $ bold(P) = epsilon_0 (-(q pi a^2) / (2 pi epsilon_0 s_0) bold(e)_x) times B bold(e)_z = (q pi a^2 B) / (2 pi s_0) bold(e)_y = (q Phi) / (2 pi s_0) bold(e)_phi $
    となり、(1) から求めたものと一致します（図1）。

    #zu([1], fig1, [ソレノイドを $z$ 軸の正の側から見た断面。中の電場（青）は電荷 $q$ から遠ざかる向き。$epsilon_0 bold(E) times bold(B)$（赤）は、足し合わせると、電荷の場所の $bold(A)$（紫）と同じ向きになる。])

    #kotae[大きさ $q Phi \/ (2 pi s_0)$、向きは電荷の場所での $bold(e)_phi$（軸を、磁場と右手の関係に囲む向き）。直接足しても同じ。]

    #strong[(3)]　電流を弱めるあいだの磁束を $Phi(t)$ とします。半径 $s_0$ の円でファラデーの法則を使うと、対称性から
    $ 2 pi s_0 E_phi = -(upright(d) Phi) / (upright(d) t) quad "より" quad E_phi = -1 / (2 pi s_0) (upright(d) Phi) / (upright(d) t) $
    です。電荷は止まっているので磁場の力は受けません。ソレノイドは帯電していないので、受けるのはこの電場の力だけです。磁束が $Phi$ から0になるまでの力積は
    $ integral q E_phi dif t = -q / (2 pi s_0) (0 - Phi) = (q Phi) / (2 pi s_0) $
    で、向きは $+bold(e)_phi$ です。(2) の、はじめの場の運動量と、大きさも向きも同じです。

    同じことは、$bold(E) = -nabla phi - partial bold(A) \/ partial t$ からも読めます。ソレノイドの分の $phi$ は0のままなので、電荷の場所の電場は $-partial bold(A) \/ partial t$ で、力積は、はじめの $q bold(A)$ になります。電流の弱め方が違っても、ゆっくりでありさえすれば、結果は同じです。

    電荷を置く前は、電荷の場所に電場も磁場もありません。それでも、そこに電荷 $q$ を置くと、離れたソレノイドの中の場が $q bold(A)$ の運動量をもち、磁場を消すと、同じだけの力積を電荷が受けます。クーロンゲージの $bold(A)$ は、「その場所に置いた電荷 1 C あたり、場がどれだけの運動量をもつか」を表しています。

    #kotae[力積は $+bold(e)_phi$ の向きに $q Phi \/ (2 pi s_0) = q A_phi$ で、はじめの場の運動量に等しい。\ $bold(A)$ は、そこに置いた電荷 1 C あたりの、場の運動量を表す。]
  ]
  #verify(
    unit: [$Phi$ は $"T·m"^2$、$1 "T" = 1 "N·s/(C·m)"$ なので、$q Phi \/ s_0$ は $"C" times "N·s/(C·m)" times "m" = "N·s"$ で、運動量と力積の単位です。],
    limit: [$s_0 -> infinity$ で0になります。$s_0 -> a$ では $q Phi \/ (2 pi a) = q a B \/ 2$ で、中の一様な磁場のベクトルポテンシャル $A_phi = B s \/ 2$ を $s = a$ で使った値につながります。],
    number: [半径 $a = 2.0$~cm、中の磁場 $B = 1.0$~T のソレノイドの軸から $s_0 = 5.0$~cm のところに、1.0 μC の電荷を置くとします。ベクトルポテンシャルの大きさは $a^2 B \/ (2 s_0) = 4.0 times 10^(-3)$~T·m で、場の運動量は $4.0 times 10^(-9)$~N·s です。質量 1.0 g の物体が、速さ $4.0 times 10^(-6)$~m/s で動くときの運動量にあたります。],
  )
  #pitfall[
    - 電荷の場所の磁場が0だから、場の運動量も0とする誤り：運動量をもつのは、電荷のそばの場ではなく、電荷の電場と磁場が重なるソレノイドの中です。(3) の力積はファラデーの法則だけで決まり、0にならないことで気づけます。
    - ソレノイドの外にある電荷の場所にも、中の式 $B s \/ 2$ を使う誤り：上の数値では、運動量が $2.5 times 10^(-8)$~N·s となり、正しい値の約6倍です。$2 pi s_0 A_phi = pi s_0^2 B$ が、円を通る磁束 $pi a^2 B$ をこえていることで気づけます。
    - $bold(A)$ に一定のベクトル $bold(A)_0$ を足したものも、同じ磁場を表し $op("div") bold(A) = 0$ だからと、(1) に使う誤り：$integral rho bold(A) dif V$ が $q bold(A)_0$ だけずれます。電荷を遠くへ離しても運動量が0に近づかないことで気づけます。ここで「遠くで0に近づく」という条件を使いました。
  ]
  #further[
    はじめの状態では何も動いていないのに、場には運動量があります。このとき、ソレノイドの側が、相対論で説明される逆向きの運動量をもち、全体では0です。磁場を切ると、ソレノイドは電荷と逆向きの運動量を受けとります。また、$q bold(A)$ を電荷の運動量 $m bold(v)$ に足した量は、第31巻第7節「荷電粒子のラグランジアン」で、もう一度出てきます。
  ]
]
