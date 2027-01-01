#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let fig51 = cetz.canvas(length: 2.2cm, {
  import cetz.draw: *
  // 曲面の格子：u が一定の線と v が一定の線（1目盛りが Δu、Δv）
  let surf(u, v) = (u * 1.6 + v * 0.55, v * 0.9 + 0.12 * u * u)
  for k in range(4) {
    let q = k / 3
    curve(t => surf(t, q), 0, 1, n: 30, stroke: (paint: c.line, thickness: 0.6pt))
    curve(t => surf(q, t), 0, 1, n: 30, stroke: (paint: c.line, thickness: 0.6pt))
  }
  // まん中の1目盛り（u と v が 1/3〜2/3）を、かけらにする
  let d = 1 / 3
  let o = surf(d, d)
  // r_u Δu と r_v Δv（surf を u、v で偏微分して、Δu = Δv = 1/3 をかけたもの）
  let ru = (1.6 * d, 0.24 * d * d)
  let rv = (0.55 * d, 0.9 * d)
  let pu = (o.at(0) + ru.at(0), o.at(1) + ru.at(1))
  let pv = (o.at(0) + rv.at(0), o.at(1) + rv.at(1))
  let pw = (pu.at(0) + rv.at(0), pu.at(1) + rv.at(1))
  line(o, pu, pw, pv, close: true, fill: c.orange-l, stroke: none)
  line(pu, pw, pv, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  arr(o, pu, color: c.orange, w: 1.3pt, s: 0.7)
  arr(o, pv, color: c.orange, w: 1.3pt, s: 0.7)
  circle(o, radius: 0.03, fill: c.ink, stroke: none)
  // 文字の下の格子の線は、白い地で隠す
  let bg = (frame: "rect", fill: white, stroke: none, padding: 0.03)
  content((o.at(0) - 0.05, o.at(1) - 0.05), anchor: "north-east", ..bg, lab[$bold(r)(u, v)$])
  content(((o.at(0) + pu.at(0)) / 2, (o.at(1) + pu.at(1)) / 2 - 0.07), anchor: "north", ..bg, lab(fill: c.orange)[$bold(r)_u Delta u$])
  content(((o.at(0) + pv.at(0)) / 2 - 0.1, (o.at(1) + pv.at(1)) / 2 + 0.03), anchor: "east", ..bg, lab(fill: c.orange)[$bold(r)_v Delta v$])
  // 外積（面に垂直な向き）
  let m = ((o.at(0) + pw.at(0)) / 2, (o.at(1) + pw.at(1)) / 2)
  arr(m, (m.at(0) - 0.25, m.at(1) + 0.95), color: c.blue, w: 1.2pt, s: 0.7)
  content((m.at(0) - 0.25, m.at(1) + 1.0), anchor: "south", lab(fill: c.blue)[$bold(r)_u times bold(r)_v$])
})

#let fig52 = {
  let sphere = cetz.canvas(length: 1.3cm, {
    import cetz.draw: *
    let R = 1.5
    let al = 23deg
    // 球座標 (θ, φ) の点を、少し上から見た図の平面へ移す（右が x の向き、上がおよそ z の向き）
    let P(th, ph) = (
      R * calc.sin(th) * calc.cos(ph),
      R * (calc.sin(th) * calc.sin(ph) * calc.sin(al) + calc.cos(th) * calc.cos(al)),
    )
    let th0 = 45deg
    let th1 = 63deg
    let ph0 = -150deg
    let ph1 = -115deg
    // 球の輪郭と z 軸
    circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.9pt))
    line((0, -R - 0.15), (0, R + 0.4), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
    content((0, R + 0.45), anchor: "south", lab(fill: c.sub, size: 8pt)[$z$])
    // 経線2本（見えている部分）
    for ph in (ph0, ph1) {
      curve(t => P(t, ph), 0deg, 148deg, n: 60, stroke: (paint: c.sub, thickness: 0.5pt))
    }
    // 緯線2本：手前は実線。θ の緯線だけ、奥の半分も破線で描いて円だとわかるようにする
    for th in (th0, th1) {
      let b = calc.asin(calc.cos(th) / calc.sin(th) * calc.tan(al))
      if th == th0 {
        curve(t => P(th, t), b, 180deg - b, n: 60, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
      }
      curve(t => P(th, t), 180deg - b, 360deg + b, n: 90, stroke: (paint: c.blue, thickness: 1pt))
    }
    // かけら（緯線2本と経線2本で囲まれた部分）
    let edge(a, b, f) = range(13).map(i => f(a + (b - a) * i / 12))
    let patch = (edge(ph0, ph1, t => P(th0, t)) + edge(th0, th1, t => P(t, ph1))
      + edge(ph1, ph0, t => P(th1, t)) + edge(th1, th0, t => P(t, ph0)))
    line(..patch, close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
    // 中心からの半径2本と、角 θ・dθ（φ = 0 の経線の上）
    let a0 = P(th0, 0deg)
    let a1 = P(th1, 0deg)
    line((0, 0), a0, stroke: (paint: c.ink, thickness: 0.8pt))
    line((0, 0), a1, stroke: (paint: c.ink, thickness: 0.8pt))
    let b0 = calc.atan2(a0.at(0), a0.at(1))
    let b1 = calc.atan2(a1.at(0), a1.at(1))
    arc((0, 0), start: 90deg, stop: b0, radius: 0.38, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    arc((0, 0), start: b0, stop: b1, radius: 0.85, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    let bm = (90deg + b0) / 2
    content((0.56 * calc.cos(bm), 0.56 * calc.sin(bm)), anchor: "center", lab[$theta$])
    let bn = (b0 + b1) / 2
    content((1.12 * calc.cos(bn), 1.12 * calc.sin(bn)), anchor: "center", lab[$dif theta$])
    content((0.6 * a0.at(0) - 0.1, 0.6 * a0.at(1) + 0.11), anchor: "south-east", lab[$R$])
    // 緯線の半径 R sin θ
    line((0, a0.at(1)), a0, stroke: (paint: c.green, thickness: 1.4pt))
    content((a0.at(0) / 2, a0.at(1) + 0.05), anchor: "south", lab(fill: c.green)[$R sin theta$])
  })
  let zoom = cetz.canvas(length: 1.0cm, {
    import cetz.draw: *
    // 経線は北極の向き（上）へ集まるので、かけらは、中心 C の同心円の弧2本と半径2本で囲まれた形になる
    let C = (0, 4.6)
    let r0 = 4.0
    let r1 = 5.1
    let s0 = -102deg
    let s1 = -78deg
    let Q(r, s) = (C.at(0) + r * calc.cos(s), C.at(1) + r * calc.sin(s))
    for r in (r0, r1) {
      curve(s => Q(r, s), s0 - 8deg, s1 + 8deg, n: 40, stroke: (paint: c.blue, thickness: 1pt))
    }
    for s in (s0, s1) {
      line(Q(r0 - 0.35, s), Q(r1 + 0.35, s), stroke: (paint: c.sub, thickness: 0.5pt))
    }
    let pts = range(13).map(i => Q(r0, s0 + (s1 - s0) * i / 12)) + range(13).map(i => Q(r1, s1 - (s1 - s0) * i / 12))
    line(..pts, close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
    // 直角の印（左上の角）
    let k = Q(r0, s0)
    let e = 0.2
    let t = (-calc.sin(s0) * e, calc.cos(s0) * e)
    let n = (calc.cos(s0) * e, calc.sin(s0) * e)
    line((k.at(0) + t.at(0), k.at(1) + t.at(1)), (k.at(0) + t.at(0) + n.at(0), k.at(1) + t.at(1) + n.at(1)), (k.at(0) + n.at(0), k.at(1) + n.at(1)), stroke: (paint: c.ink, thickness: 0.6pt))
    // 辺の長さ
    let top = Q(r0, -90deg)
    content((top.at(0), top.at(1) + 0.2), anchor: "south", lab(fill: c.orange)[$R sin theta dif phi$])
    let left = Q((r0 + r1) / 2, s0)
    content((left.at(0) - 0.12, left.at(1)), anchor: "east", lab(fill: c.orange)[$R dif theta$])
    content(Q(r0, s1 + 8deg), anchor: "west", padding: 0.08, lab(fill: c.sub, size: 8pt)[緯線])
    content(Q(r1 + 0.35, s1), anchor: "north", padding: 0.06, lab(fill: c.sub, size: 8pt)[経線])
  })
  grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + horizon,
    sphere, zoom,
    text(size: 9pt)[(a) 球面の上のかけら], text(size: 9pt)[(b) かけらを拡大したもの])
}

#opener(no: 5, title: [曲がった面の面積分], subtitle: [面を小さな平行四辺形に分ける])

#goals(time: [70〜90分],
  [曲がった面を2つのパラメータで表し、#strong[面要素]と法線ベクトルを外積から求められる],
  [球面と円筒の側面の面要素 $R^2 sin theta dif theta dif phi$、$a dif phi dif z$ を導ける],
  [曲がった面を通る流束を、パラメータについての重積分で計算し、ガウスの定理で検算できる],
)

#prereq[第2節「流束」、第4節「ガウスの定理」、第4巻第3節「外積」、第4巻第7節「多変数の1次の近似」、第4巻第9節「パラメータ表示」、第5巻第6節「重積分」、第5巻第7節「球座標」「円筒座標」（どれも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節では、川の流れの中に平らな枠を立てて、枠を通り抜ける水の量（流束）を数えました。今度は、お椀の形をした網（半球の面）を流れに沈めてみます。

網の場所ごとに流れと網の面のなす角が変わるので、第2節の「面に垂直な成分 $times$ 面積」を、網全体に一度には使えません（この網を通る流束は、確認問題5.3で求めます）。

場が場所ごとに変わるときも同じです。第4節の#study-ref("read-6")[解説例「球で確かめる」]では、球面の上で $bold(A) dot hat(bold(n))$ が一定だったので、表面積 $4 pi R^2$ をかけるだけで流束が求まりました。

けれども、たとえば $bold(A) = (0, 0, z)$ では、$bold(A) dot hat(bold(n))$ が北極と南極では $R$、赤道では0と変わるので、表面積をかけるだけでは済みません。

曲がった面の上で量を足し合わせる方法が、#strong[面積分]（surface integral）です。

曲線を1つのパラメータで表して線積分を計算したように（第4巻第9節）、曲面を2つのパラメータで表すところから始めます。

#recall(src: [第2節・第4節・第4巻第3節・第4巻第7節・第4巻第9節・第5巻第6節・第5巻第7節])[
  - 流束とガウスの定理：平らな面を通る流束は、重積分 $integral.double thin (bold(A) dot hat(bold(n))) dif x dif y$ で求めました。閉じた面 $S$ で囲まれた立体 $V$ の中で場がなめらかなら、$S$ から外へ出ていく正味の流束 $Phi_S$ は、中の発散の体積積分に等しくなります（$hat(bold(n))$ は外向き）。
    $ Phi_S = integral_V (op("div") bold(A)) dif V $
  - 外積：$bold(a) times bold(b)$ は $bold(a)$ にも $bold(b)$ にも垂直で、$bold(a)$ から $bold(b)$ へ右ねじを回して進む向きを向きます。大きさは $bold(a)$、$bold(b)$ を2辺とする平行四辺形の面積で、成分は次のとおりです。
    $ bold(a) times bold(b) = (a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x) $
  - 多変数の1次の近似：$f(u, v)$ の $u$、$v$ を $Delta u$、$Delta v$ 動かすと（$Delta u$、$Delta v$ について1次）
    $ f(u + Delta u, v + Delta v) approx f(u, v) + (partial f)/(partial u) Delta u + (partial f)/(partial v) Delta v $
  - パラメータ表示：曲線 $bold(r)(t)$ の $dif bold(r) \/ upright(d) t$ は、曲線の接線の向きを向くベクトルでした。
  - 球座標：$(x, y, z) = (r sin theta cos phi, r sin theta sin phi, r cos theta)$。$theta$ は $z$ 軸から測った角（$0$ から $pi$）、$phi$ は $x$ 軸から測った方位角（$0$ から $2 pi$）です。
  - 円筒座標：$(x, y, z) = (s cos phi, s sin phi, z)$。$s$ は $z$ 軸からの距離です。
]

#part[曲面を小さな平行四辺形に分ける]

曲線は1つのパラメータで表せましたが、曲面には「縦」と「横」の2つの広がりがあるので、2つのパラメータ $u$、$v$ を使って $bold(r)(u, v)$ と表します。例を挙げます。

- $x y$ 平面：$bold(r)(u, v) = (u, v, 0)$。
- 原点を中心とする半径 $R$ の球面：球座標で $r = R$ と固定したものです。
  $ bold(r)(theta, phi) = (R sin theta cos phi, R sin theta sin phi, R cos theta) $
- $z$ 軸を中心とする半径 $a$ の円筒の側面：円筒座標で $s = a$ と固定したものです。
  $ bold(r)(phi, z) = (a cos phi, a sin phi, z) $

球面で $phi$ を固定して $theta$ だけを動かすと、北極から南極へ向かう経線をたどります。$theta$ を固定して $phi$ だけを動かすと、緯線（$z$ 軸のまわりの円）をたどります。

#step(1, [パラメータを1つずつ少し動かす])[
  まず記号を決めます。$bold(r)$ の各成分を $u$ で偏微分したベクトルを $bold(r)_u = partial bold(r) \/ partial u$ と書きます（$bold(r)_v$ も同じ）。

  添字の $u$ は成分ではなく「$u$ で偏微分した」という印で、$A_x$ のような成分の添字とは意味が違います。

  $v$ を止めて $u$ だけを動かすと点は面の上に曲線を描き、$bold(r)_u$ はその接線の向きを向きます（「思い出そう」のパラメータ表示）。

  $u$ だけを $Delta u$ 変えると、各成分に1次の近似を使って、次のようになります（$Delta u$ について1次の近似）。
  $ bold(r)(u + Delta u, v) - bold(r)(u, v) approx bold(r)_u Delta u $
  つまり、面の上の点はおよそ $bold(r)_u Delta u$ だけ動きます。$v$ だけを $Delta v$ 変えると、同じように、およそ $bold(r)_v Delta v$ だけ動きます。
]

#step(2, [4つの点が平行四辺形を作る])[
  $(u, v)$、$(u + Delta u, v)$、$(u, v + Delta v)$、$(u + Delta u, v + Delta v)$ に対応する4つの点を考えます。2つ目と3つ目の点は、ステップ1のとおり、$bold(r)(u, v)$ から $bold(r)_u Delta u$、$bold(r)_v Delta v$ だけずれた位置にあります。

  4つ目の点では $u$ と $v$ の両方を動かすので、多変数の1次の近似を使います。
  $ bold(r)(u + Delta u, v + Delta v) approx bold(r)(u, v) + bold(r)_u Delta u + bold(r)_v Delta v $
  だから4つの点は、2辺が $bold(r)_u Delta u$ と $bold(r)_v Delta v$ の小さな平行四辺形を、ほぼ作ります（図5.1）。
]

#zu("5.1", fig51, [曲面のかけらを、2辺 $bold(r)_u Delta u$、$bold(r)_v Delta v$ の平行四辺形（橙）で近似する。灰色の線は $u$ または $v$ が一定の線（1目盛りが $Delta u$、$Delta v$）。外積 $bold(r)_u times bold(r)_v$ は面に垂直で、大きさは平行四辺形の面積（$Delta u Delta v$ あたり）。])

#step(3, [面積は外積の大きさ])[
  平行四辺形の面積は、2辺の外積の大きさです。外積の中の数 $Delta u$、$Delta v$ は外へくくり出せて、どちらも正の数なので、大きさの記号 $|dots|$ の外にも出せます。
  $ Delta S approx |bold(r)_u Delta u times bold(r)_v Delta v| = |bold(r)_u times bold(r)_v| thin Delta u thin Delta v $
]

#step(4, [向きは外積の向き])[
  外積 $bold(r)_u times bold(r)_v$ は、2辺の両方に垂直です。2辺はどちらも面に接しているので、外積は面に垂直です。大きさ1にしたものが法線ベクトルです。
  $ hat(bold(n)) = (bold(r)_u times bold(r)_v) / (|bold(r)_u times bold(r)_v|) $
  この式は、$bold(r)_u times bold(r)_v$ が0でない点で使えます。$hat(bold(n))$ が求めたい向き（閉じた面なら外向き）と逆を向いていたら、$u$ と $v$ の順を入れかえるか、マイナスをつけます。
]

曲面を、このような小さなかけらに分けます。かけらごとに「その点での値 $times$ かけらの面積 $Delta S$」を足し合わせ、$Delta u$ と $Delta v$ を小さくした極限をとったものが、面積分です。

#definition(title: [定義　面要素と面積分])[
  曲面 $S$ を $bold(r)(u, v)$ と表すとき、#strong[面要素]（surface element）を $dif S = |bold(r)_u times bold(r)_v| dif u dif v$ とします。

  スカラー場 $f$ の#strong[面積分]と、ベクトル場 $bold(A)$ の流束は、次のとおりです。
  $ integral_S f dif S = integral.double f(bold(r)(u, v)) thin |bold(r)_u times bold(r)_v| dif u dif v $
  $ integral_S (bold(A) dot hat(bold(n))) dif S = integral.double bold(A)(bold(r)(u, v)) dot (bold(r)_u times bold(r)_v) dif u dif v $
  左辺の $integral_S$ は「面 $S$ の上で足し合わせる」記号です。$S$ が閉じた面のときは、丸をつけて $integral.surf_S$ と書きます。

  閉じた面で $hat(bold(n))$ を外向きにとった流束 $integral.surf_S (bold(A) dot hat(bold(n))) dif S$ は、第4節の $Phi_S$ そのものです。右辺は、$S$ 全体に対応する $(u, v)$ の範囲で積分します（球面全体なら $0 <= theta <= pi$、$0 <= phi <= 2 pi$）。

  流束の式は、$hat(bold(n))$ が $bold(r)_u times bold(r)_v$ と同じ向きのときの形です。
]

流束の式が右辺の形になるのは、$hat(bold(n))$ の分母の $|bold(r)_u times bold(r)_v|$ と、$dif S$ にかかる $|bold(r)_u times bold(r)_v|$ が打ち消し合うからです。
$ (bold(A) dot hat(bold(n))) dif S = bold(A) dot (bold(r)_u times bold(r)_v) / (|bold(r)_u times bold(r)_v|) thin |bold(r)_u times bold(r)_v| dif u dif v = bold(A) dot (bold(r)_u times bold(r)_v) dif u dif v $
だから、外積の大きさ（成分の2乗の和の平方根）を計算しなくて済みます。

#readeq[
  - #strong[意味]：$bold(A) dot (bold(r)_u times bold(r)_v) dif u dif v$ は、かけら1つを通り抜ける流束 $(bold(A) dot hat(bold(n))) dif S$ です。
  - #strong[符号]：$u$ と $v$ の順を入れかえると、$bold(r)_v times bold(r)_u = -bold(r)_u times bold(r)_v$ なので、流束の符号が反転します（第2節で法線を逆に選んだときと同じ）。
  - #strong[単位]：$u$ が長さなら $bold(r)_u$ は単位なし、角度なら m の単位をもちます。どちらでも $|bold(r)_u times bold(r)_v| dif u dif v$ は m² です。
  - #strong[確かめ]：平らな面 $bold(r)(u, v) = (u, v, 0)$ では $bold(r)_u times bold(r)_v = (1, 0, 0) times (0, 1, 0) = (0, 0, 1)$、$dif S = upright(d) u dif v$ で、第2節の $integral.double thin (bold(A) dot hat(bold(n))) dif x dif y$（$hat(bold(n)) = bold(e)_z$）に戻ります。
]

#part[球面と円筒の面要素]

#example("read-8",title: [球面の面要素と法線])[
  $bold(r)(theta, phi) = (R sin theta cos phi, R sin theta sin phi, R cos theta)$ を、$theta$ と $phi$ で偏微分します。
  $ bold(r)_theta &= (R cos theta cos phi, R cos theta sin phi, -R sin theta) \
    bold(r)_phi &= (-R sin theta sin phi, R sin theta cos phi, 0) $
  外積を、「思い出そう」の成分の式で計算します。
  - $x$ 成分：$(R cos theta sin phi)(0) - (-R sin theta)(R sin theta cos phi) = R^2 sin^2 theta cos phi$
  - $y$ 成分：$(-R sin theta)(-R sin theta sin phi) - (R cos theta cos phi)(0) = R^2 sin^2 theta sin phi$
  - $z$ 成分：$(R cos theta cos phi)(R sin theta cos phi) - (R cos theta sin phi)(-R sin theta sin phi) = R^2 sin theta cos theta$
  $z$ 成分では $cos^2 phi + sin^2 phi = 1$ を使いました。3つをまとめると
  $ bold(r)_theta times bold(r)_phi = R^2 sin theta thin (sin theta cos phi, sin theta sin phi, cos theta) = R^2 sin theta thin hat(bold(r)) $
  です。かっこの中のベクトルは $bold(r)(theta, phi) \/ R$ で、球面の上では $r = R$ なので、原点からその点へ向かう向きの単位ベクトル $hat(bold(r)) = bold(r) \/ r$（第1節）です。

  $hat(bold(r))$ は外向きの単位ベクトルなので、法線は $hat(bold(n)) = hat(bold(r))$（外向き）です。外積の大きさは $|R^2 sin theta thin hat(bold(r))| = R^2 |sin theta|$ で、$0 <= theta <= pi$ では $sin theta >= 0$ なので、面要素は次のとおりです。
  $ dif S = R^2 sin theta dif theta dif phi $
]

この結果は、図5.2でも確かめられます。かけらの縦の辺は、半径 $R$ の円である経線に沿うので、長さ $R dif theta$ です。

横の辺は、半径 $R sin theta$ の緯線に沿うので、長さ $R sin theta dif phi$ です。経線と緯線は直角に交わる（$bold(r)_theta dot bold(r)_phi = 0$ で確かめられます）ので、かけらはほぼ長方形で、面積は縦 $times$ 横の $R^2 sin theta dif theta dif phi$ です。

#zu("5.2", fig52, [(a) かけら（橙）は、緯線2本（青）と経線2本（灰）で囲まれた部分。角 $theta$ の緯線は、半径 $R sin theta$ の円。(b) 拡大すると、縦の辺が $R dif theta$、横の辺が $R sin theta dif phi$ で、2辺が直角に交わる、ほぼ長方形。])

#readeq[
  - #strong[意味]：$R^2 sin theta dif theta dif phi$ は、角度を $dif theta$、$dif phi$ だけ動かしたときに球面の上にできる、小さなかけらの面積です。
  - #strong[符号]：$0 <= theta <= pi$ では $sin theta >= 0$ なので、面要素はいつも0以上です。
  - #strong[単位]：$theta$ と $phi$ は単位のない角度なので、単位は $R^2$ の m² だけから来ます。面積の単位として正しい形です。
  - #strong[確かめ]：全体を積分すると $integral_0^(2 pi) integral_0^pi R^2 sin theta dif theta dif phi = R^2 dot 2 dot 2 pi = 4 pi R^2$ で、球の表面積になります。
]

#stuck[
  #qa(
    [北極（$theta = 0$）や南極（$theta = pi$）では $sin theta = 0$ で、面要素が0になります。極のところで面積がなくなるのですか。],
    [極に近い緯線ほど円が小さいので、かけらは細長い三角形のようにつぶれ、面積が小さくなります。極そのものは1点なので、面積はもともと0です。座標の目盛りが極に集まっているだけで、球面はどこもなめらかです。また、極では $bold(r)_phi = bold(0)$ なので、ステップ4の式からは法線が決まりません。けれども、流束の式 $bold(A) dot (bold(r)_theta times bold(r)_phi) dif theta dif phi$ は外積の大きさで割らないので、極でもそのまま使えます（値は0）。],
  )
]

#misread[
  「球面の面要素は $dif theta dif phi$」は誤りです。$theta$ と $phi$ は長さではなく角度なので、$dif theta dif phi$ のままでは面積になりません。

  $dif theta$ と $dif phi$ のそれぞれに半径 $R$ をかけて長さに直し（ここで $R^2$ がつきます）、さらに緯線が極に近いほど短いことを表す $sin theta$ をかけて、はじめて面積になります。
]

円筒の側面も、同じように計算できます。$bold(r)(phi, z) = (a cos phi, a sin phi, z)$ を $phi$ と $z$ で偏微分すると、次のようになります。
$ bold(r)_phi = (-a sin phi, a cos phi, 0), quad bold(r)_z = (0, 0, 1) $
$bold(r)_z$ は $bold(r)$ の $z$ 成分ではなく、$z$ で偏微分したベクトルです。外積を成分の式で計算すると、$bold(r)_phi times bold(r)_z = (a cos phi, a sin phi, 0)$ です。

これは $z$ 軸から外へ向かう向きで、大きさは $a$ なので、面要素は $dif S = a dif phi dif z$ です。高さ $h$ の側面の面積は、$a$ を $phi$ について $0$ から $2 pi$、$z$ について $0$ から $h$ まで積分して $2 pi a h$ になり、知っている値と一致します。

#part[曲がった面の流束を計算する]

#example("read-9",title: [$bold(A) = (0, 0, z)$ が球面から出ていく流束])[
  球面の上では $z = R cos theta$ です。$bold(A)$ は $z$ 成分しかもちません。$bold(r)_theta times bold(r)_phi$ の $z$ 成分は、$R^2 sin theta cos theta$ だったので
  $ bold(A) dot (bold(r)_theta times bold(r)_phi) = R cos theta dot R^2 sin theta cos theta = R^3 sin theta cos^2 theta $
  です。これを積分します。$theta$ の積分は、$cos theta$ をひとかたまりと見ると、$sin theta cos^2 theta$ は $-cos^3 theta \/ 3$ の微分なので
  $ integral_0^(2 pi) integral_0^pi R^3 sin theta cos^2 theta dif theta dif phi = 2 pi R^3 [-(cos^3 theta)/3]_0^pi = 2 pi R^3 (1/3 + 1/3) = (4 pi R^3)/3 $
  となります。ガウスの定理で検算します。$bold(A)$ は球の中のどこでもなめらかで、$op("div") bold(A) = 1$ なので、体積積分は球の体積 $4 pi R^3 \/ 3$ です。面積分の結果と一致します。
]

#summary[曲面を $bold(r)(u, v)$ と表すと、かけらの面積は $|bold(r)_u times bold(r)_v| Delta u Delta v$、向きは $bold(r)_u times bold(r)_v$。\ 流束は、$bold(A) dot (bold(r)_u times bold(r)_v)$ を $u$ と $v$ で重積分して求めます。]

#exercise("E5-0", [屋根を上向きに通る流束],kind:[例題])[
$z=x+2y$ のうち $0<=x,y<=1$ の部分を屋根とします。場 $bold(A)=(1,0,3)$ が屋根を上向きに通り抜ける流束を求めてください。上向きとは法線の $z$ 成分が正になる向きです。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $x y$ 平面の点を、$z$ 軸からの距離 $s$ と方位角 $phi$（円筒座標で $z = 0$ としたもの）を使って、$bold(r)(s, phi) = (s cos phi, s sin phi, 0)$ と表します（$s >= 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(r)_s times bold(r)_phi$ を計算して面要素 $dif S$ を求め、それを使って半径 $a$ の円の面積を求めなさい。],
    [(2)　$s > 0$ の点で、外積から法線 $hat(bold(n))$ を求め、上向きか下向きかを答えなさい。また、順を入れかえて $bold(r)_phi times bold(r)_s$ にすると、法線はどちらを向きますか。],
  )
]

#exercise("s5.2", [5.2])[
  $z$ 軸を中心とする半径 $a$、高さ $h$（$0 <= z <= h$）の円筒を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　側面を $bold(r)(phi, z) = (a cos phi, a sin phi, z)$ と表して、$bold(r)_phi times bold(r)_z$ を成分ごとに計算しなさい。それが外向きであることと、面要素が $a dif phi dif z$ になることを確かめなさい。],
    [(2)　$bold(A) = (x, y, 0)$ が側面を通って外へ出ていく流束を、面積分で求めなさい。],
    [(3)　上下のふたも含めた閉じた面について、(2) の結果をガウスの定理で検算しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  一様な場 $bold(A) = (0, 0, A_0)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点を中心とする半径 $R$ の球面の上半分（$z >= 0$）を、外向きに通り抜ける流束を、面積分で求めなさい。],
    [(2)　原点を中心とする半径 $R$ の円板（$x y$ 平面にのっていて、球面の上半分と同じ縁をもつ。法線は上向き）を通る流束が、(1) と等しくなる理由を、ガウスの定理を使って説明しなさい。],
  )
]

#deepdive[
  曲がった面の面積分は、第17巻第5節「ガウスの法則の使い方」で、電荷を囲む球面や円筒面を通る電場の流束を数えるときに使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([曲面をパラメータで表し、$bold(r)_u times bold(r)_v$ から面要素と法線を求められる#linebreak()], [ステップ1〜4と定義、確認問題5.1]),
  ([球面と円筒の側面の面要素を、自分で導ける#linebreak()], [#study-ref("read-8")[解説例「球面の面要素と法線」]、円筒の側面の段落、確認問題5.2]),
  ([曲がった面を通る流束を、パラメータの重積分で計算できる#linebreak()], [#study-ref("read-9")[解説例「$bold(A) = (0, 0, z)$ が球面から出ていく流束」]、確認問題5.2・5.3]),
  ([求めた流束を、ガウスの定理で検算できる#linebreak()], [確認問題5.2・5.3]),
)

#nextsec([第6節　対称な場の発散])[
  球面の上では法線が $hat(bold(r))$ なので、$f(r) hat(bold(r))$ の形をした場（球対称な場）の流束は、$f(R) dot 4 pi R^2$ と、とても簡単に求まります。

  次の節では、この簡単さを使って、球対称な場の発散を、箱の代わりに薄い球の殻の出入りから求めます。
]
]
