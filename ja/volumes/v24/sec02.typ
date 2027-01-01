#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：s 偏光（左）と p 偏光（右）で、3つの波の電場（青）と磁場の強さ（緑）の正の向きをどうとるか。
// 横軸が z（右が物質2）、縦軸が x、y は紙面の手前（⊙）。n1 = 1、n2 = 1.5、θ1 = 45°。
// (a) s：E はどの波も +y（⊙）。H = k̂ × E / Z の向きは、入射 (sinθ1, −cosθ1)、反射 (sinθ1, cosθ1)、屈折 (sinθ2, −cosθ2)（図の (z, x)）。
// (b) p：H はどの波も +y（⊙）。E = Z H × k̂ の向きは、入射 (−sinθ1, cosθ1)、反射 (−sinθ1, −cosθ1)、屈折 (−sinθ2, cosθ2)。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th1 = 45deg
  let th2 = calc.asin(calc.sin(th1) / 1.5)
  let H = 1.75
  let W = 2.35
  let L = 1.85
  let wl(body, col, bg: white) = box(fill: bg, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  let odot(p, col) = {
    circle(p, radius: 0.1, stroke: (paint: col, thickness: 0.7pt), fill: white)
    circle(p, radius: 0.032, fill: col, stroke: none)
  }
  let panel(ox, kind) = {
    let P(x, y) = (ox + x, y)
    rect(P(0, -H), P(W, H), fill: c.blue-l, stroke: none)
    line(P(0, -H), P(0, H), stroke: (paint: c.ink, thickness: 0.9pt))
    line(P(-W, 0), P(W, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let ci = calc.cos(th1)
    let si = calc.sin(th1)
    let ct = calc.cos(th2)
    let st = calc.sin(th2)
    // 進む向き
    arr(P(-L * ci, -L * si), P(-0.3 * L * ci, -0.3 * L * si), color: c.red, w: 1.0pt, s: 0.45)
    line(P(-0.3 * L * ci, -0.3 * L * si), P(0, 0), stroke: (paint: c.red, thickness: 1.0pt))
    arr(P(0, 0), P(-L * ci, L * si), color: c.red, w: 1.0pt, s: 0.45)
    arr(P(0, 0), P(L * ct, L * st), color: c.red, w: 1.0pt, s: 0.45)
    // 場をかく点
    let d = 1.05
    let qi = P(-d * ci, -d * si)
    let qr = P(-d * ci, d * si)
    let qt = P(d * ct, d * st)
    let a = 0.55
    if kind == "s" {
      for (q, u) in ((qi, (si, -ci)), (qr, (si, ci)), (qt, (st, -ct))) {
        arr(q, (q.at(0) + a * u.at(0), q.at(1) + a * u.at(1)), color: c.green, w: 0.9pt, s: 0.4)
        odot(q, c.blue)
      }
      content((qi.at(0) - 0.14, qi.at(1) + 0.08), anchor: "south-east", wl([$bold(E)$], c.blue))
      content((qi.at(0) + a * si, qi.at(1) - a * ci - 0.06), anchor: "north", wl([$bold(H)$], c.green))
    } else {
      for (q, u) in ((qi, (-si, ci)), (qr, (-si, -ci)), (qt, (-st, ct))) {
        arr(q, (q.at(0) + a * u.at(0), q.at(1) + a * u.at(1)), color: c.blue, w: 0.9pt, s: 0.4)
        odot(q, c.green)
      }
      content((qi.at(0) + 0.16, qi.at(1) - 0.06), anchor: "north-west", wl([$bold(H)$], c.green))
      content((qi.at(0) - a * si - 0.04, qi.at(1) + a * ci), anchor: "south-east", wl([$bold(E)$], c.blue))
    }
    content(P(-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[物質1（$n_1$）])
    content(P(W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[物質2（$n_2$）])
    content(P(-W + 0.05, -H + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[入射])
    content(P(-W + 0.05, H - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[反射])
    content(P(W - 0.05, H - 0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[屈折])
  }
  panel(0, "s")
  panel(5.6, "p")
  content((0, -H - 0.12), anchor: "north", lab(size: 8.5pt)[(a)　s 偏光])
  content((5.6, -H - 0.12), anchor: "north", lab(size: 8.5pt)[(b)　p 偏光])
})

// 図2.2：空気（n1 = 1）からガラス（n2 = 1.5）へ入る光の反射率。s 偏光（青の実線）と p 偏光（橙の破線）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.065
  let sy = 3.0
  xy-axes(x0: 0, x1: 90, y0: 0, y1: 1, sx: sx, sy: sy, xt: (30, 60, 90), yt: (0.5, 1), xl: [$theta_1$], yl: [反射率])
  let n = 1.5
  let co(t) = calc.cos(t * 1deg)
  let ct(t) = calc.sqrt(1 - calc.pow(calc.sin(t * 1deg) / n, 2))
  let Rs(t) = calc.pow((co(t) - n * ct(t)) / (co(t) + n * ct(t)), 2)
  let Rp(t) = calc.pow((n * co(t) - ct(t)) / (n * co(t) + ct(t)), 2)
  fplot(Rs, 0, 90, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.0pt))
  fplot(Rp, 0, 90, sx: sx, sy: sy, n: 180, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  let tb = 56.31
  line((tb * sx, 0), (tb * sx, 0.32 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((tb * sx, 0.34 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$56.3 degree$])
  content((40 * sx, Rs(40) * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[s 偏光])
  content((80 * sx, Rp(80) * sy - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.orange)[p 偏光])
})

#opener(no: 2, title: [フレネルの式], subtitle: [境界条件から、反射と透過の振幅の比を、偏光の向きごとに求める])

#goals(time: [80〜100分],
  [平面電磁波の電場と磁場の強さの比が#strong[電磁波のインピーダンス] $Z = sqrt(mu \/ epsilon)$ になることを示し、垂直に当たる光の反射と透過を、第11巻の弦と同じ形で求められる],
  [斜めに当たる光を、電場が入射面に垂直な成分（s 偏光）と、入射面の中にある成分（p 偏光）に分け、それぞれの#strong[フレネルの式]を境界条件から導ける],
  [斜めに当たる光の反射率と透過率を計算し、その和が1になること（エネルギーの保存）を確かめられる],
)

#prereq[第1節（反射の法則とスネルの法則）、第11巻第8節（波のインピーダンス、反射率と透過率）、第23巻第3〜5節（偏光、強度、誘電体中の電磁波）、第22巻第4・8節（境界条件）、第4巻第3節（外積）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

明るい昼に窓ガラスを見ても、自分の姿はほとんど映りません。ところが、夕方の湖のように、水面をすれすれの角度で見ると、景色がまぶしく映ります。反射する光の割合は、当たる角度で大きく変わります。

第1節では、境目にそって位相がそろうことだけから、反射と屈折の向きを決めました。この節では、境界条件の中身（振幅のつながり方）まで使って、反射波と屈折波の振幅を求めます。

第11巻第8節で、弦のつなぎ目の反射を、波のインピーダンスで書いたのと同じ形になります。ただし電磁波では、電場の向き（偏光）によって答えが変わります。

#recall(src: [第1節、第11巻第8節、第23巻第3〜5節、第22巻第4・8節、第4巻第3節])[
  - 弦の反射と透過（第11巻第8節）：弦の波のインピーダンスは $Z = sqrt(rho S)$ で、進む波の、縦の力と点の速度の比です。弦1 から弦2 へ進む波の、点の速度（変位）の振幅の比は、反射で $(Z_1 - Z_2) \/ (Z_1 + Z_2)$、透過で $2 Z_1 \/ (Z_1 + Z_2)$ です。仕事率の比は
    $ R = ((Z_1 - Z_2) / (Z_1 + Z_2))^2, quad T = (4 Z_1 Z_2) / (Z_1 + Z_2)^2, quad R + T = 1 $
    で、$R$ を反射率、$T$ を透過率と呼びました。
  - 誘電体中の電磁波（第23巻第5節）：誘電率 $epsilon$、透磁率 $mu$ の物質の中の平面電磁波では $bold(B) = (n \/ c) hat(bold(k)) times bold(E)$、$n = c sqrt(epsilon mu)$ です。物質の中では $bold(H) = bold(B) \/ mu$ で、ポインティングベクトルは $bold(S) = bold(E) times bold(H)$ です。
  - 偏光と自然光（第23巻第3・4節）：どんな偏光も、互いに垂直な2つの直線偏光の重ね合わせで書けます。自然光は、偏光の向きがでたらめに変わる光で、強度は2つの直線偏光の成分の強度の和です。
  - 境界条件（第22巻第4・8節）：自由な電荷も電流もない境目では、$bold(E)$ と $bold(H)$ の接線成分、$bold(D)$ と $bold(B)$ の法線成分がつながります。
  - 第1節：入射波と反射波と屈折波は、角振動数と、波数の境目にそった成分が同じです。反射角は入射角 $theta_1$ に等しく、屈折角 $theta_2$ は $n_1 sin theta_1 = n_2 sin theta_2$ で決まります。
  - 外積（第4巻第3節）：$bold(e)_x times bold(e)_y = bold(e)_z$、$bold(e)_y times bold(e)_z = bold(e)_x$、$bold(e)_z times bold(e)_x = bold(e)_y$ で、順番を入れかえると符号が変わります。
]

#part[電磁波のインピーダンス]

#step(1, [電場と磁場の強さの比])[
  誘電率 $epsilon$、透磁率 $mu$ の物質の中の平面電磁波では、$n \/ c = sqrt(epsilon mu)$ なので $bold(B) = sqrt(epsilon mu) thin hat(bold(k)) times bold(E)$ です。$bold(H) = bold(B) \/ mu$ なので
  $ bold(H) = sqrt(epsilon mu) / mu hat(bold(k)) times bold(E) = sqrt(epsilon / mu) thin hat(bold(k)) times bold(E) $
  です。電場と磁場の強さは、互いに垂直で、同じ位相で振動し、大きさの比は $abs(bold(E)) \/ abs(bold(H)) = sqrt(mu \/ epsilon)$ です。
]

#definition(title: [定義　電磁波のインピーダンス])[
  誘電率 $epsilon$、透磁率 $mu$ の物質について
  $ Z = sqrt(mu / epsilon) $
  を、その物質の#strong[電磁波のインピーダンス]（wave impedance）と呼びます。

  物質の中の平面電磁波では $bold(H) = (1 \/ Z) hat(bold(k)) times bold(E)$ です。真空では $Z_0 = sqrt(mu_0 \/ epsilon_0) approx 377 thin Omega$ で、$mu_"r" = 1$ の物質では $Z = Z_0 \/ n$ です。
]

#readeq[
  - #strong[意味]：$Z$ が大きい物質ほど、同じ電場に対して、磁場の強さは小さくなります。あとで見るように、電場が弦の縦の力に、磁場の強さが弦の点の速度にあたります。
  - #strong[単位]：$abs(bold(E)) \/ abs(bold(H))$ の単位は (V/m)/(A/m) = V/A = Ω で、電気抵抗と同じです。
  - #strong[確かめ]：$c = 1 \/ sqrt(mu_0 epsilon_0)$ から $Z_0 = mu_0 c = 4 pi times 10^(-7) times 3.00 times 10^8 approx 377 thin Omega$ です。$mu_"r" = 1$ なら $Z = sqrt(mu_0 \/ (epsilon_"r" epsilon_0)) = Z_0 \/ sqrt(epsilon_"r") = Z_0 \/ n$ です。
  - #strong[強度]：$bold(E)$ と $bold(H)$ は同じ位相なので、強度（$bold(S)$ の時間平均）は振幅の積の半分で
    $ I = (E_0 H_0) / 2 = E_0^2 / (2 Z) = (Z H_0^2) / 2 $
    です。$mu_"r" = 1$ なら、$1 \/ Z_0 = c epsilon_0$ から $E_0^2 \/ (2 Z) = n c epsilon_0 E_0^2 \/ 2$ で、第23巻第5節の式に戻ります。
]

#block(breakable:false)[
#step(2, [垂直に当たる光])[
  まず、境目に垂直に当たる光（$theta_1 = 0$）を考えます。電場はどの波も $x$ の向きとし、入射波、反射波、屈折波の電場の複素振幅を $E_1$、$E'_1$、$E_2$ とします。

  進む向きは $bold(e)_z$、$-bold(e)_z$、$bold(e)_z$ なので、$bold(e)_z times bold(e)_x = bold(e)_y$ から、磁場の強さの $y$ 成分は
  $ E_1 / Z_1, quad -E'_1 / Z_1, quad E_2 / Z_2 $
  です。境目では、電場の $x$ 成分と磁場の強さの $y$ 成分（どちらも接線成分）がつながるので
  $ E_1 + E'_1 = E_2, quad (E_1 - E'_1) / Z_1 = E_2 / Z_2 $
  です。2つ目の式の $E_2$ に1つ目を入れると $E_1 - E'_1 = (Z_1 \/ Z_2)(E_1 + E'_1)$ で、$E'_1$ について解くと
  $ E'_1 / E_1 = (Z_2 - Z_1) / (Z_1 + Z_2), quad E_2 / E_1 = 1 + E'_1 / E_1 = (2 Z_2) / (Z_1 + Z_2) $
  です。$mu_"r" = 1$ の物質どうしでは $Z = Z_0 \/ n$ を入れて
  $ E'_1 / E_1 = (n_1 - n_2) / (n_1 + n_2), quad E_2 / E_1 = (2 n_1) / (n_1 + n_2) $
  です。

  磁場の強さの比は、反射では $-E'_1 \/ E_1 = (Z_1 - Z_2) \/ (Z_1 + Z_2)$ で、弦の点の速度の比と同じ形です。$bold(E)$ と $bold(H)$ の接線成分がつながることは、弦の力と速度がつながることにあたります。そのため、反射率と透過率も、弦とまったく同じ
  $ R = ((Z_1 - Z_2) / (Z_1 + Z_2))^2, quad T = (4 Z_1 Z_2) / (Z_1 + Z_2)^2, quad R + T = 1 $
  になります（$T = (Z_1 \/ Z_2) abs(E_2 \/ E_1)^2$ を計算すると確かめられます）。
]
]

#example("read-4",split:false,title: [ガラスの窓])[
  空気（$n_1 = 1.00$）から、ガラス（$n_2 = 1.50$）に垂直に当たる光では
  $ E'_1 / E_1 = (1.00 - 1.50) / (1.00 + 1.50) = -0.200, quad R = 0.0400, quad T = 0.960 $
  です。1つの面で反射するのは 4% だけです。窓の両面からの反射光が干渉しないとします。裏面で反射して1回だけ戻る光まで数えると、反射する割合は $0.04+0.96^2 times 0.04 approx 0.077$ で、約8%です。

  昼は外の明るい景色が通りぬけてくるので、部屋の中の反射は目立ちませんが、夜は外が暗いので、部屋の中が映って見えます。

  $E'_1 \/ E_1 < 0$ は、屈折率の大きい物質ではね返った光の電場が、入射波と逆向きになることを表します。
]

#part[斜めに当たる光と2つの偏光]

#block(breakable:false)[
#step(3, [2つの偏光に分ける])[
  斜めに当たる光では、電場の向きによって、境界条件の形が変わります。入射波の電場を、入射面（$x z$ 平面）に垂直な $y$ の向きの成分と、入射面の中の成分に分けます。

  電場が入射面に垂直なら#strong[s偏光]（s-polarization）、入射面内にあれば#strong[p偏光]（p-polarization）です。sとpはドイツ語で「垂直」と「平行」を表す語の頭文字です。どんな偏光もこの2つの重ね合わせで表せます。

  s 偏光の波は $E_y$ と、入射面の中の $bold(H)$（$H_x$、$H_z$）をもち、p 偏光の波は $H_y$ と、入射面の中の $bold(E)$（$E_x$、$E_z$）をもちます。

  境目の接線成分の条件は、$E_y$ と $H_x$ の組（s だけが入る）と、$E_x$ と $H_y$ の組（p だけが入る）に分かれます。

  s 偏光の入射波に対して、p の組の条件には入射波が入らないので、p 偏光の反射波と屈折波は0です（ステップ5 で $H_1 = 0$ の場合です）。2つの偏光は混ざらず、別々に解けます。
]
]

#block(breakable:false)[
#step(4, [s 偏光])[
  3つの波の電場を、どれも $+y$ の向きを正として、複素振幅 $E_1$、$E'_1$、$E_2$ で表します。磁場の強さは $bold(H) = (1 \/ Z) hat(bold(k)) times bold(E)$ です。

  入射波の向き $hat(bold(k)) = (sin theta_1, thin 0, thin cos theta_1)$ では $hat(bold(k)) times bold(e)_y = (-cos theta_1, thin 0, thin sin theta_1)$ なので、$H_x = -(E_1 \/ Z_1) cos theta_1$ です。反射波は $hat(bold(k))$ の $z$ 成分の符号が逆なので $H_x = +(E'_1 \/ Z_1) cos theta_1$、屈折波は $H_x = -(E_2 \/ Z_2) cos theta_2$ です（図2.1(a)）。$E_y$ と $H_x$ がつながる条件は
  $ E_1 + E'_1 = E_2, quad (E_1 - E'_1) / Z_1 cos theta_1 = E_2 / Z_2 cos theta_2 $
  で、ステップ2 の $1 \/ Z$ が $cos theta \/ Z$ に変わっただけです。同じように解いて、$Z = Z_0 \/ n$ を入れると
  $ r_"s" = E'_1 / E_1 = (n_1 cos theta_1 - n_2 cos theta_2) / (n_1 cos theta_1 + n_2 cos theta_2), quad t_"s" = E_2 / E_1 = (2 n_1 cos theta_1) / (n_1 cos theta_1 + n_2 cos theta_2) $
  です。
]
]

#zu("2.1", fig21, [青が電場、緑が磁場の強さの正の向きです。右が $+z$、上が $+x$、紙面の手前が $+y$ です。手前向きを $dot.o$ で表します。(a) s偏光では電場の正の向きをどれも $+y$ にとります。(b) p偏光では磁場の正の向きをどれも $+y$ にとり、電場の向きを $bold(E)=Z bold(H) times hat(bold(k))$ で決めます。])

#block(breakable:false)[
#step(5, [p 偏光])[
  p 偏光では、3つの波の磁場の強さを、どれも $+y$ の向きを正として、複素振幅 $H_1$、$H'_1$、$H_2$ で表します。

  電場は、$bold(H) = (1 \/ Z) hat(bold(k)) times bold(E)$ を逆に解いた $bold(E) = Z bold(H) times hat(bold(k))$ です。$bold(e)_y times (sin theta, thin 0, thin cos theta) = (cos theta, thin 0, thin -sin theta)$ なので、電場の $x$ 成分は、入射波で $Z_1 H_1 cos theta_1$、反射波で $-Z_1 H'_1 cos theta_1$、屈折波で $Z_2 H_2 cos theta_2$ です（図2.1(b)）。$H_y$ と $E_x$ がつながる条件は
  $ H_1 + H'_1 = H_2, quad Z_1 (H_1 - H'_1) cos theta_1 = Z_2 H_2 cos theta_2 $
  で、s 偏光の式の $E$ を $H$ に、$1 \/ Z$ を $Z$ に置きかえた形です。同じように解いて
  $ r_"p" = H'_1 / H_1 = (n_2 cos theta_1 - n_1 cos theta_2) / (n_2 cos theta_1 + n_1 cos theta_2), quad t_"p" = H_2 / H_1 = (2 n_2 cos theta_1) / (n_2 cos theta_1 + n_1 cos theta_2) $
  です。各波で $bold(e)_y times hat(bold(k))$ を電場の正方向にとったときの反射の比が $r_"p"$ です。固定した $+x$ 方向で比べると、反射波の電場の正方向は $x$ 成分が負なので、比は $-r_"p"$ です。
]
]

#theorem(title: [定理　フレネルの式])[
  屈折率 $n_1$ の物質から屈折率 $n_2$ の物質（どちらも $mu_"r" = 1$）へ、入射角 $theta_1$ で当たる光の、反射と透過の振幅の比は
  $ r_"s" = (n_1 cos theta_1 - n_2 cos theta_2) / (n_1 cos theta_1 + n_2 cos theta_2), quad t_"s" = (2 n_1 cos theta_1) / (n_1 cos theta_1 + n_2 cos theta_2) $
  $ r_"p" = (n_2 cos theta_1 - n_1 cos theta_2) / (n_2 cos theta_1 + n_1 cos theta_2), quad t_"p" = (2 n_2 cos theta_1) / (n_2 cos theta_1 + n_1 cos theta_2) $
  です。これを#strong[フレネルの式]（Fresnel equations）と呼びます。図2.1の向きで、s偏光は電場、p偏光は磁場の強さの比をとります。p偏光の透過電場の比は $Z_2 H_2 \/ (Z_1 H_1)=(n_1 \/ n_2)t_"p"$ です。
]

#readeq[
  - #strong[意味]：$r_"s"$ は、ステップ2 の電場の比 $(n_1 - n_2) \/ (n_1 + n_2)$ の $n$ を $n cos theta$ に、$r_"p"$ は、ステップ2 の磁場の強さの比 $(n_2 - n_1) \/ (n_1 + n_2)$ の $n$ を $n \/ cos theta$ に置きかえた形です。斜めに当たると、場の接線成分だけが条件に入るので、角によって境目での「つながり方」が変わります。
  - #strong[符号]：$theta_1 = 0$ では $r_"p" = (n_2 - n_1) \/ (n_1 + n_2) = -r_"s"$ です。垂直に当たるときは s と p の区別がないのに符号が違うのは、図2.1(b) のとり方では、反射波の電場の正の向きが入射波と逆になる（$theta_1 = 0$ で入射波は $+x$、反射波は $-x$）からです。電場の向きで比べれば、同じ結果です。
  - #strong[単位]：どれも同じ量の比なので、単位をもちません。
  - #strong[確かめ]：$n_1 = n_2$ なら $theta_2 = theta_1$ で、$r_"s" = r_"p" = 0$、$t_"s" = t_"p" = 1$ です。境目がないので、反射せず、そのまま通ります。
]

#stuck[
  #qa(
    [境界条件は4つ（$bold(E)$、$bold(H)$ の接線成分と、$bold(D)$、$bold(B)$ の法線成分）あるのに、接線成分の2つしか使わないのはなぜですか。],
    [平面波では、法線成分の条件は、接線成分の条件から自動的に成り立つからです。ファラデーの法則から $omega bold(B) = bold(k) times bold(E)$ で、その $z$ 成分は $omega B_z = k_x E_y - k_y E_x = k_x E_y$ です（$k_y = 0$）。$k_x$ は両側で同じ（第1節）なので、$E_y$ がつながれば $B_z$ もつながります。$D_z$ も、アンペール-マクスウェルの法則 $op("rot") bold(H) = partial bold(D) \/ partial t$ で $op("rot")$ を $ii bold(k) times$ に、$partial \/ partial t$ を $-ii omega$ に置きかえた $omega bold(D) = -bold(k) times bold(H)$ から、$H_y$ がつながればつながります。],
  )
]

#block(breakable:false)[
#step(6, [反射率と透過率])[
  境目で反射波と屈折波に分かれるエネルギーの割合を調べます。ここでは両側とも透明で、屈折波が伝わる場合を考えます。断面積 $A$ の光の束が角 $theta$ で境目に当たると、境目の上の面積 $A \/ cos theta$ を照らします。

  そのため、強度 $I$ の光が、境目の単位面積あたりに運ぶ仕事率は $I cos theta$ です。反射率と透過率を、境目の単位面積あたりの仕事率の比として
  $ R = (I'_1 cos theta_1) / (I_1 cos theta_1) = abs(r)^2, quad T = (I_2 cos theta_2) / (I_1 cos theta_1) $
  と決めます（$I_1$、$I'_1$、$I_2$ は入射波、反射波、屈折波の強度）。強度は、s 偏光では $I = E_0^2 \/ (2 Z) prop n E_0^2$、p 偏光では $I = Z H_0^2 \/ 2 prop H_0^2 \/ n$ なので
  $ T_"s" = (n_2 cos theta_2) / (n_1 cos theta_1) abs(t_"s")^2, quad T_"p" = (n_1 cos theta_2) / (n_2 cos theta_1) abs(t_"p")^2 $
  です。p偏光でも電場の比を使えば $T_"p"=(n_2 cos theta_2) \/ (n_1 cos theta_1) abs(E_2 \/ E_1)^2$ です。s 偏光で $a = n_1 cos theta_1$、$b = n_2 cos theta_2$ とおくと、$R_"s" = ((a - b) \/ (a + b))^2$、$T_"s" = (b \/ a)(2 a \/ (a + b))^2 = 4 a b \/ (a + b)^2$ で
  $ R_"s" + T_"s" = ((a - b)^2 + 4 a b) / (a + b)^2 = (a + b)^2 / (a + b)^2 = 1 $
  です。弦の $Z_1$、$Z_2$ を $a$、$b$ に置きかえた形で、入ってきたエネルギーは、反射と透過にちょうど分かれます。p 偏光でも同じです（確認問題2.2）。
]
]

#zu("2.2", fig22, [屈折率1の空気から屈折率1.5のガラスへ入る光の反射率です。横軸は入射角を度で表します。垂直に当たるときはどちらも0.04です。p偏光の反射率は $56.3 degree$ で0になります。入射角が $90 degree$ に近づくと、どちらも1に近づきます。])

#example("read-5",split:false,title: [ガラスに $45 degree$ で当たる光])[
  空気からガラス（$n_2 = 1.50$）へ、入射角 $45 degree$ で光が当たります。スネルの法則と $cos theta = sqrt(1 - sin^2 theta)$ から
  $ sin theta_2 = 0.707 / 1.50 approx 0.471, quad cos theta_2 approx 0.882, quad cos theta_1 approx 0.707 $
  です。フレネルの式に入れると
  $ r_"s" = (0.707 - 1.50 times 0.882) / (0.707 + 1.50 times 0.882) approx (-0.616) / 2.030 approx -0.303 $
  $ r_"p" = (1.50 times 0.707 - 0.882) / (1.50 times 0.707 + 0.882) approx 0.179 / 1.943 approx 0.092 $
  なので、$R_"s" approx 0.092$、$R_"p" approx 0.0085$ です。s 偏光は p 偏光の10倍ほど反射します。自然光は s と p の成分を同じ強さで含むので、反射率はその平均の約 0.050 です。

  垂直に当たるとき（0.040）より、少し大きくなります（図2.2）。
]

#misread[
  「反射率が $abs(r)^2$ なら、透過率は $abs(t)^2$ で、$abs(r)^2 + abs(t)^2 = 1$」は誤りです。垂直に当たる光でガラス（$n = 1.50$）なら $r = -0.200$、$t = 0.800$ で、$abs(r)^2 + abs(t)^2 = 0.68$ です。

  強度は振幅の2乗だけでなく、インピーダンス $Z$ にもよります（$I = E_0^2 \/ (2 Z)$）。ガラスの中では $Z$ が $1 \/ 1.50$ 倍なので、同じ振幅でも強度は 1.50 倍で、$T = 1.50 times 0.64 = 0.96$ です。

  斜めのときは、照らす面積の比 $cos theta_2 \/ cos theta_1$ もかかります。
]

#summary[電磁波のインピーダンス $Z = sqrt(mu \/ epsilon)$ を使うと、反射と透過は弦と同じ形で書けます。斜めに当たる光は s と p の偏光に分けて解き、反射率と透過率の和は1です。]

#exercise("E2-0", [電場が大きくなる透過波],kind:[例題])[
屈折率1.50のガラスから真空へ、平らな境目に垂直に光が当たります。吸収はなく、比透磁率は1です。

境目を $z=0$、入射方向を $+z$ とし、どの波も電場の正の向きを $+x$ とします。入射波の電場の振幅が5.0~V/mなら、反射波と透過波の振幅はそれぞれいくらですか。透過率は1をこえますか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  空気（$n = 1.00$）の中から、境目に垂直に光が当たります。各物質は透明で比透磁率は1です。どの波も電場の正方向を面に沿って同じ向きにとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水（$n = 1.33$）とダイヤモンド（$n = 2.42$）の反射率を求めなさい。],
    [(2)　ダイヤモンドの中から空気との境目に垂直に当たる光の、電場の反射の振幅の比と反射率を求めなさい。(1) と比べて、何が同じで、何が違いますか。],
  )
]

#exercise("s2.2", [2.2])[
  屈折率 $n_1,n_2$ の透明な物質の境目を $z=0$ とします。どちらも比透磁率は1です。p偏光が物質1から物質2へ進みます。入射面は $x z$ 平面、入射角は $theta_1$、屈折角は $theta_2$ です。各波の磁場の正方向を $+y$、電場の正方向を $bold(e)_y times hat(bold(k))$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　3つの波の電場の振幅を、この向きに沿って順に $E_1$、$E'_1$、$E_2$ とします。電場の $x$ 成分と磁場の強さの $y$ 成分がつながる条件を書き、$E_2 \/ E_1$ を求めなさい。],
    [(2)　$R_"p" + T_"p" = 1$ を示しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  屈折率 $n_1$ の物質から $n_2$ の物質へ、入射角 $theta_1$（$0 < theta_1 < 90 degree$）で光が当たり、屈折角が $theta_2$ です（$n_1 != n_2$）。両側は透明で比透磁率は1です。入射面に垂直な同じ向きを、s偏光の電場とp偏光の磁場の正方向とします。$theta_2<90 degree$ とし、正接が定義できない角では極限をとります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　スネルの法則を使って $n_1$、$n_2$ を消し、次の式を示しなさい（$sin A plus.minus sin B$ を積に直す公式を使います）。
    $ r_"s" = -sin(theta_1 - theta_2) / sin(theta_1 + theta_2), quad r_"p" = tan(theta_1 - theta_2) / tan(theta_1 + theta_2) $],
    [(2)　$theta_1 = 45 degree$ のとき、$r_"p" = r_"s"^2$ が成り立つことを示しなさい。$n_1=1.00$、$n_2=1.50$ の場合も数値で確かめなさい。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電磁波のインピーダンス $Z = sqrt(mu \/ epsilon)$ を導き、垂直に当たる光の反射と透過を、弦との対応で説明できる], [ステップ1・2、定義、式を読む、#study-ref("read-4")[解説例「ガラスの窓」]、確認問題2.1]),
  ([s 偏光と p 偏光に分けて、フレネルの式を境界条件から導ける], [ステップ3〜5、図2.1、定理、手が止まりやすいところ、確認問題2.2・2.3]),
  ([斜めに当たる光の反射率と透過率を計算し、和が1になることを確かめられる], [ステップ6、図2.2、#study-ref("read-5")[解説例「ガラスに $45 degree$ で当たる光」]、よくある誤解、確認問題2.2]),
)

#nextsec([第3節　ブルースター角と全反射])[
  図2.2 では、p 偏光の反射率が、ある角でちょうど0になりました。次の節では、この角と、屈折率の小さい物質へ出る光がすべて反射する場合を調べます。
]
]
