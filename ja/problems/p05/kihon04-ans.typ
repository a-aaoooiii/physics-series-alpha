#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：おもりにはたらく2つの力と、うでの長さ。左は O のまわり（重力のうで ℓ sinθ。張力の作用線は O を通る）、
// 右は A のまわり（張力のうで ℓ sinθ）。どちらも同じ振り子（ℓ = 3.2 cm、θ = 35°）
#let fig-k04b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 3.2
  let th = 35deg
  let (sn, cs) = (calc.sin(th), calc.cos(th))
  let P = (l * sn, -l * cs)
  let base(x0) = {
    let sh(p) = (p.at(0) + x0, p.at(1))
    line(sh((-0.5, 0)), sh((0.5, 0)), stroke: (paint: c.ink, thickness: 1.2pt))
    line(sh((0, 0)), sh((0, -l)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    line(sh((0, 0)), sh(P), stroke: (paint: c.ink, thickness: 0.8pt))
    circle(sh(P), radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
    circle(sh((0, 0)), radius: 0.05, fill: c.ink, stroke: none)
    circle(sh((0, -l)), radius: 0.05, fill: c.ink, stroke: none)
    content(sh((-0.12, -0.08)), anchor: "north-east", lab[O])
    content(sh((-0.12, -l)), anchor: "east", lab[A])
  }
  // 左：O のまわり
  base(0)
  arr(P, (P.at(0), P.at(1) - 1.15), color: c.red, w: 1.2pt)
  content((P.at(0) + 0.18, P.at(1) - 0.8), anchor: "west", lab(fill: c.red)[重力 $m g$])
  arr(P, (P.at(0) - 1.35 * sn, P.at(1) + 1.35 * cs), color: c.green, w: 1.2pt)
  content((P.at(0) - 0.55 * sn - 0.2, P.at(1) + 0.4 * cs), anchor: "east", lab(fill: c.green)[張力 $T$])
  line((P.at(0), 0.0), P, stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  line((0, -0.0), (P.at(0), -0.0), stroke: (paint: c.red, thickness: 1.2pt))
  content((P.at(0) / 2 + 0.25, 0.1), anchor: "south", lab(fill: c.red)[うで $ell sin theta$])
  content((0.7, -l - 1.1), anchor: "north", lab[O のまわり])
  // 右：A のまわり
  let x0 = 6.6
  base(x0)
  arr((x0 + P.at(0), P.at(1)), (x0 + P.at(0) - 1.35 * sn, P.at(1) + 1.35 * cs), color: c.green, w: 1.2pt)
  content((x0 + P.at(0) - 0.7 * sn + 0.15, P.at(1) + 0.75 * cs), anchor: "west", lab(fill: c.green)[張力 $T$])
  // A から糸に下ろした垂線の足：O から糸に沿って ℓ cosθ
  let F = (x0 + l * cs * sn, -l * cs * cs)
  line((x0, -l), F, stroke: (paint: c.green, thickness: 1.2pt))
  content((x0 + 0.62 * l * cs * sn, -l + 0.4 * l * sn * sn - 0.2), anchor: "north-west", lab(fill: c.green)[うで $ell sin theta$])
  // 直角の印
  let u = (-sn, cs)
  let w = (-cs, -sn)
  let q = 0.17
  line((F.at(0) + q * u.at(0), F.at(1) + q * u.at(1)), (F.at(0) + q * (u.at(0) + w.at(0)), F.at(1) + q * (u.at(1) + w.at(1))), (F.at(0) + q * w.at(0), F.at(1) + q * w.at(1)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((x0 + 0.7, -l - 1.1), anchor: "north", lab[A のまわり（張力だけ）])
})

#solution([4], level: "kihon", title: [振り子の式を、トルクから導き直す], aim: [$dif bold(L) \/ upright(d) t = bold(N)$ を、知らない運動の式を導く道具として使うこと。基準の点の選び方で、わからない力を消すこと。], fuda: "5-4", back: [第4節の角運動量とトルク、うでの長さ、点 O の選び方。第2巻第8節の小角近似])[
  #plan[わからない力は糸の張力です。張力の作用線は、いつも支点 O を通ります。そこで O のまわりで考えると、張力のトルクは0になり、重力のトルクだけで角運動量の変わり方が決まります。トルクの大きさは「力 $times$ うでの長さ（基準の点から作用線までの距離）」で求めます。]
  #solve[
    #strong[(1)]　おもりは、O を中心とする半径 $ell$ の円の上を動きます。円に沿った位置は $ell theta$ なので、円に沿った速度は $ell (dif theta \/ upright(d) t)$ です（反時計回りが正）。位置ベクトルと速度は直交するので、角運動量は、半径と運動量の積で、次のとおりです。
    $ L = ell times m ell (dif theta) / (dif t) = m ell^2 (dif theta) / (dif t) $

    重力の作用線は、おもりを通る鉛直な線です。O からこの線までの距離（うでの長さ）は $ell sin theta$ です（図2の左）。$theta > 0$ のとき、重力は時計回りに回そうとするので、符号は負で、トルクは $-m g ell sin theta$ です。$theta < 0$ のときは $sin theta < 0$ なので、この式のまま正（反時計回り）になり、向きも合います。張力は、作用線が O を通るので、うでの長さが0で、トルクも0です。
    #kotae[$L = m ell^2 (dif theta \/ upright(d) t)$。重力のトルクは $-m g ell sin theta$、張力のトルクは0。]

    #strong[(2)]　O は動かない点なので、$dif L \/ upright(d) t$ はトルクの和に等しくなります。$m ell^2$ は一定なので
    $ m ell^2 (dif^2 theta) / (dif t^2) = -m g ell sin theta $
    です。両辺を $m ell^2$ で割ると、$dif^2 theta \/ upright(d) t^2 = -(g \/ ell) sin theta$ です。

    揺れが小さいときは、右辺が $-(g \/ ell) theta$ になります。これは $omega^2 = g \/ ell$ とした形なので、周期は次のとおりです。
    $ (2 pi) / omega = 2 pi sqrt(ell / g) = 2 pi times 2 / 7 approx 1.8 "s" $
    #kotae[$dif^2 theta \/ upright(d) t^2 = -(g \/ ell) sin theta$。$ell = 0.80$~m で揺れが小さいとき、周期は約 1.8 s。]

    #strong[(3)]　円に沿った位置を $s = ell theta$ とします。$ell$ は一定なので、円に沿った向きの加速度は $ell (dif^2 theta \/ upright(d) t^2)$ です。重力のうち、円に沿った向きの成分は $-m g sin theta$ です（最下点 A に戻す向き）。張力は糸に沿っていて、円の接線と垂直なので、この向きの成分はありません。したがって
    $ m ell (dif^2 theta) / (dif t^2) = -m g sin theta $
    で、両辺を $m ell$ で割ると (2) と同じ式になります。

    張力の消え方は、2つの道で違います。(2) では、張力の作用線が基準の点 O を通り、うでの長さが0だから消えました。(3) では、張力の向きが円の接線と垂直で、見ている向きの成分がないから消えました。(2) は「どの点のまわりで見るか」、(3) は「力のどの成分を見るか」を選んで、わからない力を式から外しています。
    #kotae[$m ell (dif^2 theta \/ upright(d) t^2) = -m g sin theta$ から同じ式になる。\ 張力は、(2) では作用線が O を通るから、(3) では接線と垂直だから消えた。]

    #strong[(4)]　A から、糸を通る直線（張力の作用線）に垂線を下ろします（図2の右）。O と A の距離は $ell$、直線 OA と糸のなす角は $theta$ なので、垂線の長さ（うでの長さ）は $ell sin theta$ です。$theta > 0$ のとき、張力はおもりを左上に引き、A のまわりに反時計回りに回そうとするので、トルクは $+T ell sin theta$ です。

    A も動かない点なので、A のまわりでも、角運動量の変わる速さはトルクの和に等しくなります。けれども、$sin theta = 0$ の瞬間を除いて、張力のトルクが残ります。$T$ は揺れているあいだに変わる、大きさのわからない量です。$theta$ を求めるには、$T$ を決める別の式（糸に沿った向きの運動方程式）がもう1つ要り、O のまわりのように1つの式では済みません。
    #kotae[張力のトルクは $T ell sin theta$。値のわからない張力が式に残るので、$theta$ の式が1つの式だけからは出てこない。]
  ]
  #zu([2], fig-k04b, [左：O のまわり。重力（赤）のうでの長さは $ell sin theta$、張力（緑）の作用線は O を通る。右：A のまわり。張力の作用線は A を通らず、うでの長さは $ell sin theta$。])
  #verify(
    unit: [$m g ell sin theta$ の単位は $"N" dot "m"$、$m ell^2 (dif^2 theta \/ upright(d) t^2)$ の単位は $"kg" dot "m"^2 "/s"^2 = "N" dot "m"$ で、そろいます。],
    limit: [重力がなければ（$g = 0$）、$dif^2 theta \/ upright(d) t^2 = 0$ で、おもりは一定の角速度で円を回り続けます。力が O に向かう張力だけになり、角運動量が保存されることと合います。],
  )
  #pitfall[
    - 重力のトルクを $+m g ell sin theta$ と書く→$theta > 0$ のとき、重力は $theta$ を減らす向きに回そうとします。→$dif^2 theta \/ upright(d) t^2 = +(g \/ ell) sin theta$ となり、右に傾いたおもりが、ますます右へ速くなってしまいます。(3) の式とも符号が合いません。
    - 重力のうでの長さを $ell cos theta$ とする→これは O からおもりまでの鉛直の距離です。うでの長さは、作用線までの水平の距離 $ell sin theta$ です。→最下点（$theta = 0$）でもトルクの大きさが $m g ell$ になり、まっすぐつるしたおもりが、ひとりでに動き始めることになります。
  ]
  #further[おもりが質点ではなく、板や棒のような広がった物体でも、支点のまわりのトルクで考える (2) の道は、そのまま使えます。円に沿った運動方程式の道は、部分ごとに動く速さが違うので使いにくくなります。揺れる板や棒の周期は、第7巻第4節「実体振り子とこま」で、この道を使って求めます。]
]
