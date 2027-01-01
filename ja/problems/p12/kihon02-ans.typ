#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：線分の端を壁に沿って h だけ上げる。もとの端 P から新しい線分に下ろした垂線の足 R から先が、のびた長さ h sinψ
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 5.0
  let y1 = 2.2
  let h = 1.1
  let ps = calc.atan(y1 / b)
  let y2 = y1 + h
  let l2 = calc.sqrt(b * b + y2 * y2)
  let e = (b / l2, y2 / l2)
  let proj = b * e.at(0) + y1 * e.at(1)
  let r = (proj * e.at(0), proj * e.at(1))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.4, 0), (b + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((b + 0.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -0.3), (0, 3.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 3.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 壁
  line((b, -0.3), (b, 4.0), stroke: (paint: c.sub.darken(30%), thickness: 1.6pt))
  content((b + 0.1, 3.95), anchor: "north-west", lab(size: 8pt, fill: c.sub)[壁 $x = b$])
  line((0, 0), (b, y1), stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, 0), (b, y2), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line(r, (b, y2), stroke: (paint: c.red, thickness: 2.2pt))
  line((b, y1), r, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  // 直角の印
  let s = 0.16
  let n = (e.at(1), -e.at(0))
  line((r.at(0) + s * e.at(0), r.at(1) + s * e.at(1)), (r.at(0) + s * (e.at(0) + n.at(0)), r.at(1) + s * (e.at(1) + n.at(1))), (r.at(0) + s * n.at(0), r.at(1) + s * n.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  arc((0, 0), start: 0deg, stop: ps, radius: 1.3, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt))
  content((1.4, 0.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$psi$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  circle((b, y1), radius: 0.08, fill: c.blue, stroke: none)
  circle((b, y2), radius: 0.08, fill: c.orange, stroke: none)
  circle(r, radius: 0.05, fill: c.red, stroke: none)
  content((-0.1, -0.08), anchor: "north-east", lab[A])
  content((b + 0.14, y1 - 0.04), anchor: "north-west", lab(fill: c.blue)[P])
  content((b + 0.14, y2 + 0.05), anchor: "west", lab(fill: c.orange)[P′])
  content((r.at(0) - 0.1, r.at(1) + 0.1), anchor: "south-east", lab(fill: c.red)[R])
  line((b + 0.35, y1), (b + 0.35, y2 - 0.18), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((b + 0.45, y1 + 0.42), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$h$])
  content((b - 0.55, y2 + 0.08), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[のび $approx h sin psi$])
})

#solution([2], level: "kihon", title: [端が動けるときの、いちばん短い道], aim: [変分を計算するとき、端で $eta$ を0にしないと「端の項」が残り、それが新しい条件になることを見ること。], fuda: "12-2, 12-3", back: [第2節の、両端を止めた変分の計算と停留、第3節の線分の求め方])[
  #plan[$sqrt(1 + y'^2)$ の1次の近似から $delta J$ を書き、線分では傾きが一定なので積分の外に出します。残る $eta'$ の積分は、端の値だけで決まります。(3) では、使うずらし方を2段に分けます。まず $eta(b) = 0$ のずらし方だけで曲線を線分にしぼり、そのあとで $eta(b) != 0$ のずらし方を使って、傾きを決めます。]
  #solve[
    #strong[(1)]　線分 $y = c x$ の傾きは $c$ で、ずらしたあとの傾きは $c + epsilon eta'$ です。$sqrt(1 + u^2)$ を $u$ で微分すると $u \/ sqrt(1 + u^2)$ なので、$u = c$ のまわりの1次の近似は
    $ sqrt(1 + (c + epsilon eta')^2) approx sqrt(1 + c^2) + c / sqrt(1 + c^2) epsilon eta' $
    です。0から $b$ まで積分すると、第1項はもとの長さなので、$epsilon$ の1次の変わり方は第2項の積分です。$c \/ sqrt(1 + c^2)$ は定数なので外に出し、微積分の基本定理を使います。
    $ delta J = epsilon c / sqrt(1 + c^2) integral_0^b eta' dif x = epsilon c / sqrt(1 + c^2) (eta(b) - eta(0)) $
    $eta(0) = 0$ なので、示したい式になります。
    #kotae[傾き $c$ が一定なので、$delta J$ は端の値だけで決まり、$delta J = epsilon c \/ sqrt(1 + c^2) dot eta(b)$。]

    #strong[(2)]　もとの端を P、新しい端を P′ とし、P から新しい線分 AP′ に垂線 PR を下ろします（図1）。

    #zu([1], fig-k02, [端を P から P′ へ $h$ だけ上げる（見やすいように、$h$ を大きく描いた）。AR はもとの長さ AP とほぼ同じなので、のびは赤い部分 RP′ の長さになる。])

    $h$ が小さいと、AP と AP′ のなす角は小さく、$h$ に比例します。直角三角形 APR で、AR は AP にその小さな角の $cos$ をかけた長さなので、AP との違いは角の2乗、つまり $h$ の2次の大きさです。1次の近似では AR と AP は等しく、のびは RP′ の長さです。

    直角三角形 P′RP で、斜辺は P′P $= h$ です。P′P は鉛直で、AP′ は水平とほぼ角 $psi$ をなすので、P′P と AP′ のなす角はほぼ $90 degree - psi$ です。したがって
    $ "RP′" approx h cos(90 degree - psi) = h sin psi $
    です。$tan psi = c$ のとき、底辺が1、高さが $c$ の直角三角形の斜辺は $sqrt(1 + c^2)$ なので、$sin psi = c \/ sqrt(1 + c^2)$ です。$h = epsilon eta(b)$ を入れると、(1) の式と同じになります。

    (1) の $y + epsilon eta$ は、一般には線分ではありません。それでも同じになるのは、途中の形の違いが、長さを $epsilon$ の1次では変えないからです。1次の項に現れるのは、端がどれだけ上がったかだけです。
    #kotae[のびは、上げた $h$ の、線分に沿った成分 $h sin psi$。\ $sin psi = c \/ sqrt(1 + c^2)$、$h = epsilon eta(b)$ なので、(1) と同じ。]

    #strong[(3)]　どんな $eta$ でも $delta J = 0$ なら、その中の $eta(b) = 0$ のずらし方だけに限っても、$delta J = 0$ です。両端を止めたずらし方で長さが停留する曲線は線分だけなので、曲線は A を通る線分 $y = c x$ のどれかです。

    次に、$eta(b) != 0$ のずらし方（たとえば $eta = x$）を使います。(1) から $delta J = epsilon c \/ sqrt(1 + c^2) dot eta(b)$ で、これが0になるには $c = 0$ でなければなりません。残るのは水平な線分 $y = 0$ で、壁に#strong[垂直]に着きます。長さは $b$ です。

    両端を止めたときは、$eta(b) = 0$ なので、$c$ がどんな値でも (1) の式の右辺は0でした。$eta(b) = 0$ は、端から来る項を消していたのです。そのとき、傾き $c$ は「決められた点 B を通る」という条件で決まります。端を自由にすると、B を通る条件がなくなるかわりに、端の項が0になるという条件が1つ増えて、$c$ が決まります。
    #kotae[水平な線分 $y = 0$ で、壁に垂直に着く。\ $eta(b) = 0$ は端の項を消し、どんな傾きの線分も停留させていた。]
  ]
  #verify(
    limit: [$c$ を限りなく大きくすると $c \/ sqrt(1 + c^2)$ は1に近づき、ほぼ鉛直な線分では、端を上げた分がそのまま長さになります。$c = 0$ では0で、壁に垂直な線分は、端を少し上げても1次では長さが変わりません。],
    number: [$b = 4.0$~m、端の高さ 3.0 m では、長さは 5.0 m で $sin psi = 0.60$ です。端を 0.10 m 上げると、近似ののびは 0.060 m です。正しい長さは $sqrt(4.0^2 + 3.1^2) approx 5.061$~m で、のびは 0.061 m です。],
    other: [端の高さを $Y$ とすると、線分の長さは $sqrt(b^2 + Y^2)$ です。$Y$ で微分すると $Y \/ sqrt(b^2 + Y^2) = sin psi$ で、(2) と同じです。これが0になるのは $Y = 0$ のときです。],
  )
  #pitfall[
    - のびを $h cos psi$ とする→$cos psi$ は水平な向きの成分を出すときの係数で、端は鉛直に動いています。→$psi = 0$（水平な線分）で $h$ になってしまい、壁に垂直な線分がのびることになります。上の数値の例でも 0.080 m となり、正しい 0.061 m と合いません。
    - 「線分なら変分は0」と覚えて、どの線分も答えにする→変分が0になったのは、両端を止めていたからです。→壁の高さ 3.0 m に着く線分は 5.0 m、水平な線分は 4.0 m なので、長さを比べると気づけます。
  ]
  #further[壁が斜めにまっすぐ立っていても、答えは「壁に垂直に着く線分」です。端は壁に沿って動くので、のびは「壁に沿った動きの、線分に沿った成分」になり、これが0になるのは、線分と壁が垂直なときだからです。]
]
