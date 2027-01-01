#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：分極電荷。(a) 球形の空洞。外の表面は右が +、左が −。空洞の表面は右の壁が −、左の壁が +。印は P cos θ が小さいところを省く
// (b) 円板の空洞。左の壁に +、右の壁に − が一様に並ぶ。中の電場は右向き
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pm(p, s) = content(p, anchor: "center", text(size: 8pt, weight: "bold", fill: if s > 0 { c.red } else { c.blue }, if s > 0 [$+$] else [$-$]))
  let b = 1.6
  // (a)
  let (hx, hy, a) = (0.45, 0.35, 0.65)
  circle((0, 0), radius: b, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((hx, hy), radius: a, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  for k in range(16) {
    let th = k * 22.5deg
    let cs = calc.cos(th)
    if calc.abs(cs) > 0.2 { pm(((b + 0.16) * cs, (b + 0.16) * calc.sin(th)), if cs > 0 { 1 } else { -1 }) }
  }
  for k in range(8) {
    let th = k * 45deg
    let cs = calc.cos(th)
    if calc.abs(cs) > 0.2 { pm((hx + (a - 0.16) * cs, hy + (a - 0.16) * calc.sin(th)), if cs > 0 { -1 } else { 1 }) }
  }
  arr((-0.65, -0.85), (0.15, -0.85), color: c.purple, w: 1.2pt)
  content((0.22, -0.85), anchor: "west", lab(fill: c.purple)[$bold(P)$])
  content((0, -b - 0.45), anchor: "north", lab[(a) 球形の空洞])
  // (b)
  let ox = 5.6
  circle((ox, 0), radius: b, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  rect((ox - 0.17, -0.85), (ox + 0.17, 0.85), fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  for k in range(16) {
    let th = k * 22.5deg
    let cs = calc.cos(th)
    if calc.abs(cs) > 0.2 { pm((ox + (b + 0.16) * cs, (b + 0.16) * calc.sin(th)), if cs > 0 { 1 } else { -1 }) }
  }
  for yy in (-0.66, -0.33, 0, 0.33, 0.66) {
    pm((ox - 0.33, yy), 1)
    pm((ox + 0.33, yy), -1)
  }
  arr((ox - 0.4, -1.15), (ox + 0.4, -1.15), color: c.purple, w: 1.2pt)
  content((ox + 0.47, -1.15), anchor: "west", lab(fill: c.purple)[$bold(P)$])
  content((ox, -b - 0.45), anchor: "north", lab[(b) うすい円板の空洞])
  line((ox + 0.05, 0.7), (ox + 1.95, 1.35), stroke: (paint: c.sub, thickness: 0.5pt))
  content((ox + 2.0, 1.35), anchor: "west", lab(fill: c.blue)[中の電場は右向き])
})

#solution([2], level: "kihon", title: [穴のあいた球：分極した物質の空洞に電場はあるか], aim: [空洞の表面にも分極電荷が現れることと、空洞を「逆向きの分極を重ねたもの」と見れば、知っている結果の足し算で場が求まることを使うこと。], fuda: "22-2", back: [第2節の分極電荷 $sigma_upright(b) = bold(P) dot hat(bold(n))$、一様に分極した球、確認問題2.1の板])[
  #plan[空洞のある球の形を、はじめから積分する必要はありません。空洞は、$bold(P)$ と $-bold(P)$ が重なって分極が0になった場所とみなせます。すると、答えのわかっている2つの場（穴のない球と、逆向きの小さな球や円板）を足すだけになります。その前に、(1) で分極電荷がどこにあるかを図でつかんでおきます。]
  #solve[
    #strong[(1)]　分極は一様なので、物質の内部に分極電荷はありません（$rho_upright(b) = -op("div") bold(P) = 0$）。電荷は表面にだけ現れ、その面密度は $sigma_upright(b) = bold(P) dot hat(bold(n))$ です。$hat(bold(n))$ は、#strong[物質から外へ]向かう法線です。

    外の表面の右側では、$hat(bold(n))$ が右を向くので、$sigma_upright(b)$ は正です。空洞の右側の壁では、物質は壁の右にあるので、物質から外へ向かう $hat(bold(n))$ は、空洞の中へ、つまり左を向きます。$bold(P)$ と逆向きなので、$sigma_upright(b)$ は負です。左側の面では、どちらも符号が入れかわります。
    #kotae[図2の (a)。外の表面は右側が $+$、左側が $-$。空洞の表面は右側が $-$、左側が $+$。\ 空洞の壁では、物質から外へ向かう法線が、空洞の中を向くから。]
    #zu([2], fig-k02a, [分極電荷のある場所。(a) 球形の空洞の壁では、外の表面と符号が逆になる。(b) 円板の空洞では、向かい合った2つの壁に、一様な $+$ と $-$ が並ぶ。])

    #strong[(2)]　穴のない球の中の、空洞にあたる場所に、分極 $-bold(P)$ の小さな球を重ねます。そこでは分極の和が $bold(P) + (-bold(P)) = bold(0)$ になり、何もないのと同じです。残りの場所の分極は $bold(P)$ のままなので、空洞のある球とまったく同じ分極の分布になります。電場は重ね合わせができるので、2つの電場の和が答えです。

    空洞の中の点は、大きな球の中でも、小さな球の中でもあります。穴のない球の電場は $-bold(P) \/ (3 epsilon_0)$、小さな球の電場は、$bold(P)$ を $-bold(P)$ に置きかえた $+bold(P) \/ (3 epsilon_0)$ です。
    $ bold(E) = -bold(P) / (3 epsilon_0) + bold(P) / (3 epsilon_0) = bold(0) $
    どちらの電場も、球の中のどこでも同じ値です。だから、空洞の中心がずれていても、空洞の中のどの点でも0になります。
    #kotae[分極の和が、空洞では $bold(0)$、残りでは $bold(P)$ になるから。空洞の中の電場は、どこでも $bold(0)$。]

    #strong[(3)]　遠くから見ると、穴のない球は $(4 pi b^3 \/ 3) bold(P)$、小さな球は $-(4 pi a^3 \/ 3) bold(P)$ の双極子です。球の大きさよりずっと遠い点からは、2つの双極子の位置の違いは問題にならないので、そのまま足せます。
    $ bold(p) = (4 pi) / 3 (b^3 - a^3) bold(P) $
    これは、$bold(P)$ に、残っている物質の体積をかけたものです。
    #kotae[$bold(p) = (4 pi \/ 3)(b^3 - a^3) bold(P)$。]

    #strong[(4)]　同じように、穴のない球に、分極 $-bold(P)$ のうすい円板を重ねます。円板の中の、ふちから離れた点では、うすくて広い板の結果が使えます。$bold(P)$ を $-bold(P)$ に置きかえると、円板の電場は $+bold(P) \/ epsilon_0$ です。
    $ bold(E) = -bold(P) / (3 epsilon_0) + bold(P) / epsilon_0 = (2 bold(P)) / (3 epsilon_0) $

    球形の空洞では、壁の分極電荷は大きさ $P cos theta$ で広がり（$theta$ は $bold(P)$ の向きから測った角）、外の表面の電荷がつくる電場を、ちょうど打ち消します。円板の空洞では、向かい合った2つの壁に、大きさ $P$ の電荷がすべて並びます（図2の (b)）。球形のときより強い右向きの電場をつくるので、打ち消したうえに、右向きの電場が残ります。
    #kotae[$bold(E) = 2 bold(P) \/ (3 epsilon_0)$（$bold(P)$ と同じ向き）。\ 円板では、分極電荷が、向かい合う2つの壁に面密度 $plus.minus P$ で集まるから。]
  ]
  #verify(
    limit: [2つの球の中心をそろえて $a$ を $b$ に近づけると、物質がなくなり、(3) は0になります。$a$ を0に近づけると、(3) は穴のない球の値に戻ります。],
    other: [円板の左の壁を、電場の法線成分の跳びで確かめます。左の壁の分極電荷は $+P$ なので、左から右へ越えると、右向きの電場は $P \/ epsilon_0$ だけ増えるはずです。物質の中は $-P \/ (3 epsilon_0)$、円板の中は $2 P \/ (3 epsilon_0)$ で、差はちょうど $P \/ epsilon_0$ です。右の壁の分極電荷は $-P$ なので、越えると $P \/ epsilon_0$ だけ減り、物質の中の $-P \/ (3 epsilon_0)$ にもどります。],
  )
  #pitfall[
    #slip([空洞には電荷がないので、電場は0だとする], [電場は、その場所に電荷がなくても、まわりの電荷がつくります。(2) が0になるのは、外の表面と空洞の壁の電荷の電場が、ちょうど打ち消し合うからです。], [球形の空洞の (2) では、答えが同じになるので気づけません。(4) の円板の空洞にも電荷はありませんが、電場は0ではないので、そこで気づけます。])
    #slip([空洞の壁の符号を、外の表面と同じにする], [法線を、空洞の中心から外向きにとっています。正しくは、物質から外へ向かう向きです。], [空洞の中が $-2 bold(P) \/ (3 epsilon_0)$、双極子モーメントが $(4 pi \/ 3)(b^3 + a^3) bold(P)$ になります。物質を取りのぞいたのに双極子モーメントが増えるので、おかしいと気づけます。])
  ]
  #further[分極が電場に比例する誘電体に空洞をあけると、まわりの分極も空洞に合わせて変わるので、この重ね合わせは使えません。広い誘電体の中の一様な電場 $bold(E)_0$ に球形の空洞をあけると、中の電場は0ではなく、$3 epsilon_upright(r) bold(E)_0 \/ (2 epsilon_upright(r) + 1)$ です。比誘電率4なら $4 \/ 3$ 倍で、もとの電場より強くなります。]
]
