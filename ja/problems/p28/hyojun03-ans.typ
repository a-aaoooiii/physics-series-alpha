#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：時刻 t の電気力線（左）と、殻の1か所の拡大（右）。ct = 2.25 cm、v/c = 1/3、cΔt = 0.35 cm（見やすいように大きくした）
#let fig-kink = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (r2, r1, rout) = (2.25, 1.9, 3.0)
  let z0 = 0.75
  // 殻
  circle((0, 0), radius: r2, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: r1, fill: white, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((0, -3.1), (0, 3.25), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0, 3.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for i in range(0, 12) {
    let th = i * 30deg
    let n = (calc.sin(th), calc.cos(th))
    // 今の位置 (0, z0) から向き n へ、半径 r1 の球面に当たるまで
    let pn = z0 * n.at(1)
    let l = -pn + calc.sqrt(pn * pn + r1 * r1 - z0 * z0)
    let a = (l * n.at(0), z0 + l * n.at(1))
    let b = (r2 * n.at(0), r2 * n.at(1))
    let d = (rout * n.at(0), rout * n.at(1))
    line((0, z0), a, b, d, stroke: (paint: c.blue, thickness: 0.9pt))
    let e = (0.80 * d.at(0) + 0.20 * b.at(0), 0.80 * d.at(1) + 0.20 * b.at(1))
    arr(b, e, color: c.blue, w: 0.9pt, s: 0.4)
  }
  circle((0, 0), radius: 0.055, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, z0), radius: 0.085, fill: c.red, stroke: none)
  content((0.14, -0.12), anchor: "north-west", lab(size: 8pt)[O])
  content((-0.72, -0.05), anchor: "east", lab(size: 8pt, fill: c.red)[$v t$])
  line((-0.62, 0), (-0.62, z0), stroke: (paint: c.red, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.3))
  content((-1.75, -2.5), anchor: "east", lab(size: 8pt, fill: c.orange)[殻（厚さ $c Delta t$）])
  // 右：拡大図。θ = 60° の力線
  let o = (6.9, -0.6)
  let th = 60deg
  let n = (calc.sin(th), calc.cos(th))
  let u = (calc.cos(th), -calc.sin(th))
  let at(rr, s) = (o.at(0) + rr * n.at(0) + s * u.at(0), o.at(1) + rr * n.at(1) + s * u.at(1))
  // 殻の2つの面（拡大すると、ほぼ平ら）
  let (w, h) = (1.0, 1.9)
  line(at(0, -1.1), at(0, 2.0), at(w, 2.0), at(w, -1.1), close: true, fill: c.orange-l, stroke: none)
  line(at(0, -1.1), at(0, 2.0), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  line(at(w, -1.1), at(w, 2.0), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  let s1 = 1.4
  line(at(-1.5, 0), at(0, 0), at(w, s1), at(w + 1.3, s1), stroke: (paint: c.blue, thickness: 1.2pt))
  arr(at(0.35, s1 * 0.35), at(0.68, s1 * 0.68), color: c.blue, w: 1.2pt, s: 0.5)
  line(at(0, 0), at(w, 0), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dotted"))
  line(at(w, 0), at(w, s1), stroke: (paint: c.red, thickness: 1.0pt))
  content(at(0.5, -0.1), anchor: "south-east", lab(size: 8pt)[$c Delta t$])
  content(at(w + 0.12, s1 / 2), anchor: "south-west", lab(size: 8pt, fill: c.red)[$v t sin theta$])
  arr(at(-1.75, 1.1), at(-1.15, 1.1), color: c.sub, w: 0.7pt, s: 0.4)
  content(at(-1.08, 1.1), anchor: "west", lab(size: 8pt, fill: c.sub)[$hat(bold(r))$])
  arr(at(-1.75, 1.1), at(-1.75, 1.7), color: c.sub, w: 0.7pt, s: 0.4)
  content(at(-1.75, 1.78), anchor: "north", lab(size: 8pt, fill: c.sub)[$hat(bold(theta))$])
  content((o.at(0) + 0.5, 2.55), lab(size: 8pt, fill: c.sub)[殻の1か所の拡大])
})

#solution([3], level: "hyojun", title: [折れた電気力線から、放射場を出す], aim: [知らせが速さ $c$ で広がることから電気力線の折れ目を描き、折れ方の比とガウスの法則だけで、放射場とラーモアの公式を出すこと。], fuda: "28-3, 28-5, 17-4", back: [第3節の放射場、第5節のラーモアの公式、第17巻第4節のガウスの法則])[
  #plan[
    「知らせがどこまで届いたか」で、空間を3つに分けます。外側は加速の前、内側は加速の後の電場で、どちらもまっすぐな力線です。2つをつなぐ殻の中で、力線は折れます。折れ目の傾きは、そこでの $E_theta$ と $E_r$ の比です。$E_r$ はガウスの法則で決まるので、比をかければ $E_theta$ がわかります。
  ]
  #solve[
    #strong[(1)]　力線を、3つの領域に分けて描きます（図1の左）。
    - $r > c t$：動き出したという知らせが、まだ届いていません。電荷が原点に静止していたときのままで、力線は原点からまっすぐ出ています。
    - $r < c (t - Delta t)$：加速が終わったあとの知らせが届いています。力線は、電荷の今の位置 $z = v t$ からまっすぐ出ています（加速のあいだに動いた距離は、$v t$ に比べてわずかです）。
    - あいだの殻（厚さ $c Delta t$）：電荷がないので力線は途切れず、内側と外側の力線をつなぎます。

    どの力線どうしがつながるかを、ガウスの法則で決めます。1本の力線を $z$ 軸のまわりに1回転させると、管のような面ができます。その両端を、内側では今の位置を中心とする球面で、外側では原点を中心とする球面でふさぎます。この閉じた面の中に電荷はないので、出ていく電場の流束の合計は0です。

    管の側面では、電場が面にそっているので、流束は0です。残りの2つのふたで、入る流束と出る流束が等しくなります。クーロンの電場では、電荷から見て軸のまわり角 $theta$ までのふたを貫く流束は $(q \/ epsilon_0) (1 - cos theta) \/ 2$ で、球の半径によりません。2つの流束が等しいので、角 $theta$ も等しくなります。
    #zu([1], fig-kink, [左：時刻 $t$ の電気力線。外側は原点 O から、内側は今の位置（赤い点）から出て、うすい殻で折れてつながる。見やすいように、$v$ と $Delta t$ は大きく描いた。右：$theta = 60 degree$ の力線の折れ目。殻は、ごく一部を見るとほぼ平らで、内側と外側の力線は平行。])
    #kotae[図1。軸のまわり角 $theta$ の中を通る流束が、内側でも外側でも $(q \/ epsilon_0) (1 - cos theta) \/ 2$ なので、同じ角の力線がつながる。]

    #strong[(2)]　つながる2本の力線は、どちらも角 $theta$ の向きなので平行です。1本は原点から、もう1本は $z = v t$ から出ているので、2本の間隔は $v t sin theta$ です。力線は、殻の中で、外向き（$hat(bold(r))$ の向き）に $c Delta t$ だけ進み、横へ $v t sin theta$ だけずれます（図1の右）。内側の力線のほうが $+z$ の側にあるので、外へ出るときのずれは、$theta$ が増える向き、つまり $hat(bold(theta))$ の向きです。

    力線は電場の向きをつないだ線なので、成分の比は、進んだ長さの比に等しくなります。
    $ E_theta / E_r = (v t sin theta) / (c Delta t) $
    $v = a Delta t$ を入れると $Delta t$ が消えます。殻のある場所は $r approx c t$ なので、$t = r \/ c$ も入れます。
    $ E_theta / E_r = (a t sin theta) / c = (a r sin theta) / c^2 $
    #kotae[$E_theta \/ E_r = v t sin theta \/ (c Delta t) = a r sin theta \/ c^2$。]

    #strong[(3)]　殻の中でも、(1) と同じ管を、半径 $r$ の球面のふたで切れます。力線の角のずれは、殻の端から端まででも $v t sin theta \/ r approx (v \/ c) sin theta$ で、わずかです。そのため、外向きの成分 $E_r$ は、クーロンの電場 $q \/ (4 pi epsilon_0 r^2)$ とみてかまいません。(2) の比をかけると
    $ E_theta = q / (4 pi epsilon_0 r^2) (a r sin theta) / c^2 = (q a sin theta) / (4 pi epsilon_0 c^2 r) = (mu_0 q a sin theta) / (4 pi r) $
    です（$1 \/ (epsilon_0 c^2) = mu_0$）。$dot.double(p) = q a$ とした双極子放射の電場と同じです。この $a$ は、殻の光が電荷を出た時刻、つまり $t - r \/ c$ の加速度です。

    殻の厚さ $c Delta t$ は、広がっても変わりません。一方、横のずれ $v t sin theta$ は、時間とともに、つまり $r$ に比例して大きくなります。遠くの殻ほど、力線は急に折れて横を向くのです。$E_r$ は $1 \/ r^2$ で小さくなりますが、折れ方が $r$ に比例して急になるので、$E_theta$ は $1 \/ r$ でしか小さくなりません。
    #kotae[$E_theta = mu_0 q a sin theta \/ (4 pi r)$ で、双極子放射の電場と同じ。横のずれが $r$ に比例して増え、殻の厚さが変わらないので、折れ方が急になる。]

    #strong[(4)]　$E_theta$ のエネルギー密度は $epsilon_0 E_theta^2 \/ 2$ で、磁場の分を合わせると $epsilon_0 E_theta^2$ です。殻の、立体角 $dif Omega$ の部分の体積は $c Delta t thin r^2 dif Omega$ なので
    $ U = integral epsilon_0 ((q a sin theta) / (4 pi epsilon_0 c^2 r))^2 c Delta t thin r^2 dif Omega = (q^2 a^2 Delta t) / (16 pi^2 epsilon_0 c^3) (8 pi) / 3 = (q^2 a^2 Delta t) / (6 pi epsilon_0 c^3) $
    です。$r$ が消えたので、殻は広がっても同じエネルギーを運び続けます。$Delta t$ で割ると
    $ U / (Delta t) = (q^2 a^2) / (6 pi epsilon_0 c^3) $
    で、加速しているあいだに電荷が出した電力、つまりラーモアの公式と同じです。
    #kotae[$U \/ Delta t = q^2 a^2 \/ (6 pi epsilon_0 c^3)$。ラーモアの公式に一致する。]
  ]
  #verify(
    unit: [$a r \/ c^2$ は、m/s² に m をかけて m²/s² で割るので、単位がありません。電場の成分の比として合っています。],
    limit: [$theta = 0$ と $theta = 180 degree$ の力線は折れず、$E_theta = 0$ です。加速度の向きには放射が出ないことと合います。$a = 0$ なら、どの力線も折れません。],
    number: [$v = 0.010 c$、$t = 1000 Delta t$ とすると、$theta = 90 degree$ で $E_theta \/ E_r = 0.010 times 1000 = 10$ です。電荷は遅くても、少し待てば、折れ目の力線はほとんど真横を向き、遠くでは放射場が主になります。],
  )
  #pitfall[
    #slip([(2) の比を上下逆に読み、$E_theta \/ E_r = c Delta t \/ (v t sin theta)$ とする], [力線は、横へ $E_theta$、外へ $E_r$ の割合で進みます。横のずれが分子です。], [$theta -> 0$ で比が限りなく大きくなります。軸の上の力線は、折れないはずです。])
    #slip([$E_theta = E_r v t sin theta \/ (c Delta t)$ のまま、「$1 \/ r^2$ で小さくなる」と読む], [殻は速さ $c$ で広がるので、$t$ と $r$ は別々には変わりません。$t = r \/ c$ を入れてから、$r$ による変わり方を読みます。], [そう読むと、(4) のエネルギーが $1 \/ r^2$ で減っていき、殻のエネルギーがどこかへ消えることになります。])
    #slip([(4) で、電場のエネルギーだけを数える], [放射場には、電場と同じだけのエネルギーをもつ磁場が、必ず伴います。], [ラーモアの公式の半分、$q^2 a^2 \/ (12 pi epsilon_0 c^3)$ になります。])
  ]
  #further[
    速さが光に近い電荷では、内側の力線は、どの向きにも同じように出るのではなく、動く向きに垂直な面の近くに集まります（第31巻第6節「動く点電荷の場」）。それでも、「知らせが届いたところと届いていないところを、うすい殻がつなぐ」という見方は、そのまま使えます。
  ]
]
