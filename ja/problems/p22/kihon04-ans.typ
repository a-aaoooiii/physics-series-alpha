#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：流線。真空では傾き 3/4、板の中では傾き 3。面での間隔は 0.4 で、4本に1本だけが板の中へ続き（E の法線成分が 4/5 → 1/5）、
// 残りの3本は左の面の負の分極電荷で終わる。右の面の正の分極電荷から、同じ数だけ新しく出る
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (T, H, L) = (0.8, 2.2, 2.6)
  rect((0, -H), (T, H), fill: c.green.lighten(82%), stroke: none)
  for x in (0, T) { line((x, -H), (x, H), stroke: (paint: c.green, thickness: 0.9pt)) }
  let st = (paint: c.blue, thickness: 0.8pt)
  let clipl(x0, y0, x1, y1) = {
    // 高さ ±H の中だけを描く
    let m = (y1 - y0) / (x1 - x0)
    let (xa, ya, xb, yb) = (x0, y0, x1, y1)
    if ya < -H { xa = x0 + (-H - y0) / m; ya = -H }
    if yb > H { xb = x0 + (H - y0) / m; yb = H }
    line((xa, ya), (xb, yb), stroke: st)
    ((xa, ya), (xb, yb))
  }
  let tip(x, y, m) = arr((x - 0.1, y - 0.1 * m), (x + 0.1, y + 0.1 * m), color: c.blue, w: 0.8pt, s: 0.4)
  for k in range(11) {
    let y = -2.0 + 0.4 * k
    // 左側：面の上の点 (0, y) へ入る。右側：(T, y) から出る
    let yl = y - 0.75 * L
    if yl < -H { line((-(y + H) / 0.75, -H), (0, y), stroke: st) } else { line((-L, yl), (0, y), stroke: st) }
    let yr = y + 0.75 * L
    if yr > H { line((T, y), (T + (H - y) / 0.75, H), stroke: st) } else { line((T, y), (T + L, yr), stroke: st) }
    if y - 0.75 * 0.75 > -H + 0.05 { tip(-0.75, y - 0.75 * 0.75, 0.75) }
    if y + 0.75 * 0.75 < H - 0.05 { tip(T + 0.75, y + 0.75 * 0.75, 0.75) }
  }
  // 板の中（傾き3）：左の面の y = −3.2、−1.6、0、1.6 から（左の面で電荷のない所は、必ず板の中へ続く）
  line((1.0 / 3, -H), (T, -0.8), stroke: st)
  line((0, -1.6), (T, 0.8), stroke: st)
  line((0, 0), (H / 3, H), stroke: st)
  line((0, 1.6), ((H - 1.6) / 3, H), stroke: st)
  for (x, y) in ((0.55, -1.55), (0.4, -0.4), (0.4, 1.2)) {
    arr((x - 0.05, y - 0.15), (x + 0.05, y + 0.15), color: c.blue, w: 0.8pt, s: 0.4)
  }
  // 分極電荷（流線が終わる点・始まる点）
  for k in range(11) {
    let y = -2.0 + 0.4 * k
    if calc.rem(k, 4) != 1 { circle((0, y), radius: 0.09, fill: white, stroke: (paint: c.blue, thickness: 0.5pt)); line((-0.05, y), (0.05, y), stroke: (paint: c.blue, thickness: 0.9pt)) }
    if calc.rem(k, 4) != 3 { circle((T, y), radius: 0.09, fill: white, stroke: (paint: c.red, thickness: 0.5pt)); line((T - 0.05, y), (T + 0.05, y), stroke: (paint: c.red, thickness: 0.9pt)); line((T, y - 0.05), (T, y + 0.05), stroke: (paint: c.red, thickness: 0.9pt)) }
  }
  content((-1.5, H + 0.08), anchor: "south", lab[手前])
  content((T / 2, H + 0.08), anchor: "south", lab(fill: c.green)[板の中])
  content((T + 1.5, H + 0.08), anchor: "south", lab[向こう側])
})

#solution([4], level: "kihon", title: [板を斜めに通り抜ける電場], aim: [境界条件を2つの境目で続けて使うこと。法線成分と接線成分では、誘電体の中での変わり方がまったく違うことを、数と図でつかむこと。], fuda: "22-3, 22-4", back: [第4節の境界条件（電場）と流線の折れ曲がり、第3節の $bold(D) = epsilon bold(E)$])[
  #plan[電場を、法線成分と接線成分に分けて考えます。境目でつながるのは、法線成分では $bold(D)$、接線成分では $bold(E)$ です。板の中の成分が2つともわかれば、大きさも角も出ます。(2) では、同じ条件を2つめの面でもう一度使います。(3) は、どちらの成分に $epsilon_upright(r)$ が入っているかを見ます。]
  #solve[
    #strong[(1)]　面に自由な電荷がないので、$bold(D)$ の法線成分がつながります。板の中の電場の法線成分を $E_n$ とすると、板の中では $D_n = 4 epsilon_0 E_n$ なので
    $ 4 epsilon_0 E_n = epsilon_0 times 4 / 5 E_0, quad E_n = 1 / 5 E_0 $
    です。接線成分は、$bold(E)$ がそのままつながるので、$(3 \/ 5) E_0$ のまま変わりません。大きさは
    $ E = sqrt((1 / 5)^2 + (3 / 5)^2) E_0 = sqrt(10) / 5 E_0 approx 0.63 E_0 $
    です。法線となす角の正接は、接線成分を法線成分で割ったものなので、次のようになります。
    $ "手前" : (3 \/ 5) / (4 \/ 5) = 3 / 4, quad "板の中" : (3 \/ 5) / (1 \/ 5) = 3 $
    #kotae[法線成分 $(1 \/ 5) E_0$、接線成分 $(3 \/ 5) E_0$、大きさ $(sqrt(10) \/ 5) E_0$。\ $tan$ は、手前で $3 \/ 4$、板の中で 3。]

    #strong[(2)]　板の中の分極は $bold(P) = epsilon_0 (epsilon_upright(r) - 1) bold(E) = 3 epsilon_0 bold(E)$ なので、法線成分は、右向きに $(3 \/ 5) epsilon_0 E_0$ です。分極電荷の面密度は $bold(P) dot hat(bold(n))$ です。板から外へ向かう法線は、左の面では左向き、右の面では右向きなので、左の面は $-(3 \/ 5) epsilon_0 E_0$、右の面は $+(3 \/ 5) epsilon_0 E_0$ です。

    #strong[境界条件を使う方法]　右の面でも、同じ2つの条件が成り立ちます。向こう側の電場の法線成分を $E'_n$ とすると
    $ epsilon_0 E'_n = 4 epsilon_0 times 1 / 5 E_0, quad E'_n = 4 / 5 E_0 $
    です。接線成分は $(3 \/ 5) E_0$ のままです。左の面で $1 \/ 4$ になった法線成分が、右の面で4倍になってもどります。

    #strong[分極電荷の電場を考える方法]　板があることの影響は、2つの面の分極電荷がつくる電場だけです。面密度の大きさが等しく符号が逆の、2枚の広い平面なので、電場は2枚のあいだにだけあり、外側では0です。だから、手前の電場も向こう側の電場も、板がないときの一様な電場のままで、互いに等しくなります。

    流線は、図2のようになります。
    #zu([2], fig-k04a, [板を通り抜ける電場の流線。丸の中の $-$ と $+$ は分極電荷。左の面では、4本のうち3本が負の分極電荷で終わる。右の面では、正の分極電荷から、同じ数の流線が新しく出る。])
    #kotae[左の面 $-(3 \/ 5) epsilon_0 E_0$、右の面 $+(3 \/ 5) epsilon_0 E_0$。流線は図2。\ 右の面で法線成分が4倍にもどるから。または、2つの面の分極電荷は、板の外に電場をつくらないから。]

    #strong[(3)]　比誘電率が $epsilon_upright(r)$ のとき、板の中の法線成分は $4 E_0 \/ (5 epsilon_upright(r))$ で、$epsilon_upright(r)$ を大きくすると0に近づきます。接線成分には $epsilon_upright(r)$ が入らないので、$(3 \/ 5) E_0$ のままです。

    大きさの限られた導体の板では、電荷が板にそって動き、板の端に集まります。端の電荷が、板にそう向きの電場も打ち消すので、中の電場は0になります。

    誘電体の板も、板にそう向きに分極しているので、本当は、板の端の面に分極電荷が現れます。ここでは、板が限りなく広く、端が遠いとして、その電荷の電場を無視しました。だから、接線成分を打ち消すものが残っていません。
    #kotae[板にそう向きの $(3 \/ 5) E_0$ に近づく。\ 端にたまる電荷の電場を、導体の板では数え、広い誘電体の板では無視しているから。]
  ]
  #verify(
    limit: [$epsilon_upright(r) = 1$（真空）では、法線成分は $(4 \/ 5) E_0$ のままで、流線は折れません。],
    number: [(1) の2つの $tan$ の比は $3 \/ (3 \/ 4) = 4$ で、比誘電率の比と一致します。],
    other: [(1) の法線成分を、(2) の分極電荷から求め直します。2枚の平面のあいだの電場は、面電荷密度を $epsilon_0$ で割った $(3 \/ 5) E_0$ で、正の面から負の面へ、つまり左を向きます。外からの $(4 \/ 5) E_0$ と合わせると $(4 \/ 5 - 3 \/ 5) E_0 = (1 \/ 5) E_0$ で、(1) と同じです。],
  )
  #pitfall[
    #slip([「電場は $1 \/ epsilon_upright(r)$ 倍になる」と覚えて、中の電場を $E_0 \/ 4$ とする], [$1 \/ epsilon_upright(r)$ 倍になるのは、法線成分だけです。接線成分は変わりません。], [2つの成分がどちらも $1 \/ 4$ 倍なら、向きは変わりません。流線がまっすぐ通り抜けることになり、「誘電率の大きい側で、法線から離れる向きに折れる」ことと合わないので、気づけます。])
    #slip([角を、法線からではなく板の面から測って、$tan$ を4倍する], [$tan theta_2 \/ tan theta_1 = epsilon_2 \/ epsilon_1$ の角は、どちらも法線から測ります。], [板の中の法線成分が、接線成分 $(3 \/ 5) E_0$ の $16 \/ 3$ 倍、つまり $3.2 E_0$ になります。誘電体の中の電場が、外よりずっと強くなるので、気づけます。])
  ]
  #further[端を無視できるのは、どんな板でしょうか。厚さ $t$、板にそう電場の向きの幅 $L$ の細長い板で、端の分極電荷が真ん中につくる電場を見積もると、接線成分の $(2 \/ pi)(epsilon_upright(r) - 1) t \/ L$ 倍ほどです。$t \/ L = 1 \/ 100$ なら、$epsilon_upright(r) = 4$ では約2%で無視できます。$epsilon_upright(r) = 1000$ では1倍をこえるので、もう無視できません。]
]
