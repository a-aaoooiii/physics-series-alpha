#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：枠が z = 0 にある半球の網（断面）。矢印は網の上の点での流れ v = c(x, −2z)（長さ 0.42 倍）。R = 1
#let fig-k06a = cetz.canvas(length: 2.1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.75, 0), (1.85, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.9, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.78), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  let t0 = calc.acos(1 / calc.sqrt(3))
  let pt(a) = (calc.sin(a), calc.cos(a))
  let seg(a, b, col) = line(..range(31).map(i => pt(a + (b - a) * i / 30)), stroke: (paint: col, thickness: 1.7pt))
  seg(-t0, t0, c.blue); seg(t0, 90deg, c.red); seg(-90deg, -t0, c.red)
  for a in (t0, -t0) { let p = pt(a); line((0, 0), p, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
  // 流れ：入るところは矢印の先を網の上に、出るところは矢印の根元を網の上に置く
  let k = 0.36
  for a in (-40deg, -20deg, 0deg, 20deg, 40deg) { let (x, z) = pt(a); arr((x - k * x, z + 2 * k * z), (x, z), color: c.orange, w: 1.1pt) }
  for a in (-80deg, -67deg, 67deg, 80deg) { let (x, z) = pt(a); arr((x, z), (x + k * x, z - 2 * k * z), color: c.orange, w: 1.1pt) }
  arc((0, 0), start: 90deg, stop: 90deg - t0, radius: 0.32, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.13, 0.32), anchor: "south-west", lab(size: 8pt)[54.7°])
  content((-0.42, 0.62), lab(size: 8pt, fill: c.blue)[上から入る])
  content((-0.62, 0.12), lab(size: 8pt, fill: c.red)[横へ出る])
  for x in (-1, 1) { circle((x, 0), radius: 0.035, fill: c.ink, stroke: none) }
  content((1, -0.07), anchor: "north", lab(size: 8pt)[枠])
  content((-1, -0.07), anchor: "north", lab(size: 8pt)[枠])
})

#solution([6], level: "kihon", title: [ふくらんだ網を通る、水の量], aim: [湧き出しなしの流れを「回転の形」に書いて、網を通る水の量を、網の形を使わずに枠の1周だけで求めること。], fuda: "16-4", back: [第4節の湧き出しなしの場とベクトルポテンシャル])[
  #plan[$Q$ は、上向きの法線についての $bold(v)$ の流束です。$bold(v) = op("rot") bold(A)$ と書けるので、ストークスの定理から、流束は枠にそった $bold(A)$ の循環に直せます。枠の上では $bold(A)$ が簡単な形なので、線積分はすぐに終わります。(3) は、網の場所ごとに $bold(v) dot hat(bold(n))$ の符号を見ます。]
  #solve[
    #strong[(1)]　発散は、3つの成分をそれぞれ微分して足すと
    $ op("div") bold(v) = c (partial x) / (partial x) + c (partial y) / (partial y) - 2 c (partial z) / (partial z) = c + c - 2 c = 0 $
    です。横へ広がる分を、上から降りてくる分がちょうどおぎなっています。次に、$A_x = c alpha y z$、$A_y = c beta x z$、$A_z = 0$ として、回転を成分ごとに計算します。
    $ (op("rot") bold(A))_x & = (partial A_z) / (partial y) - (partial A_y) / (partial z) = -c beta x \
    (op("rot") bold(A))_y & = (partial A_x) / (partial z) - (partial A_z) / (partial x) = c alpha y \
    (op("rot") bold(A))_z & = (partial A_y) / (partial x) - (partial A_x) / (partial y) = c (beta - alpha) z $
    これを $bold(v) = c (x, y, -2 z)$ と比べると、$x$ 成分から $beta = -1$、$y$ 成分から $alpha = 1$ です。このとき $z$ 成分は $-2 c z$ で、これも合います（回転の形の場も $bold(v)$ も発散が0なので、2つの成分が合えば、残りの係数も合います）。
    #kotae[$op("div") bold(v) = 0$。$alpha = 1$、$beta = -1$ で、$bold(A) = c (y z, -x z, 0)$。]

    #strong[(2)]　下側から上側へ通り抜ける量を正とするので、網の法線 $hat(bold(n))$ は上側を向けます。右手の関係から、枠は、上から見て反時計回りにたどります。枠の点を $bold(r)(t) = (R cos t, R sin t, h)$ と表すと
    $ bold(A) = c h (R sin t, -R cos t, 0), quad bold(r)'(t) = (-R sin t, R cos t, 0) $
    で、内積は $-c h R^2 (sin^2 t + cos^2 t) = -c h R^2$ です。$t$ で0から $2 pi$ まで積分すると、ストークスの定理から、$Q$ が求まります。
    $ Q = integral_S (op("rot") bold(A)) dot hat(bold(n)) dif S = integral.cont_C bold(A) dot dif bold(r) = -2 pi c R^2 h $

    $bold(A)$ はどこでもなめらかなので、この計算は、同じ枠に張ったどんな網にも使えます。右辺には枠の半径と高さしか出てこないので、$Q$ は網の形によりません。

    数を入れると、$2 pi times 0.10 times 0.50^2 times 1.0 = 0.157$ です。$Q$ は負なので、水は上側から下側へ通り抜けています。
    #kotae[$Q = -2 pi c R^2 h$。枠の循環だけで決まるので、網の形によらない。水は毎秒約 $0.16 space "m"^3$、下向きに通り抜ける。]

    #strong[(3)]　枠が $z = 0$ にあると、枠の上のどこでも $bold(A) = c (y z, -x z, 0) = bold(0)$ です。循環が0なので、どんな網でも $Q = 0$ です。

    半球の網では、外側（上側）を向く法線は $hat(bold(n)) = (x, y, z) \/ R$ です。網の上では $z = R cos theta$、$x^2 + y^2 = R^2 sin^2 theta$ なので
    $ bold(v) dot hat(bold(n)) = c / R (x^2 + y^2 - 2 z^2) = c R (sin^2 theta - 2 cos^2 theta) = c R (1 - 3 cos^2 theta) $
    です。負なら外側から内側へ入り、正なら内側から外側へ出ます。符号が変わるのは $cos theta = 1 \/ sqrt(3)$、つまり $theta = 54.7 degree$ です。てっぺんに近い側では降りてきた水が入り、枠に近い側では横へ広がる水が出ていきます（図2）。
    #zu([2], fig-k06a, [半球の網の断面。青のところ（$theta < 54.7 degree$）では水が外側から入り、赤のところ（$theta > 54.7 degree$）では内側から出る。橙の矢印は、網の上の点での流れ。])

    半球の面要素は $R^2 sin theta dif theta dif phi$ です。$phi$ の積分は $2 pi$ になり、$cos^2 theta sin theta$ の原始関数は $-(1 \/ 3) cos^3 theta$ なので
    $ Q = 2 pi c R^3 integral_0^(pi \/ 2) (1 - 3 cos^2 theta) sin theta dif theta = 2 pi c R^3 [-cos theta + cos^3 theta]_0^(pi \/ 2) = 0 $
    です。上端では $0 + 0$、下端では $-1 + 1$ で、どちらも0だからです。
    #kotae[枠の上で $bold(A) = bold(0)$ なので、どんな網でも $Q = 0$。半球の網では、$0 <= theta < 54.7 degree$ で入り、$54.7 degree < theta <= 90 degree$ で出る。]
  ]
  #verify(
    unit: [$c$ は 1/s、$R^2 h$ は m³ なので、$Q$ の単位は m³/s で、毎秒の体積と合います。],
    number: [(2) を、平らな網で直接計算します。$v_z$ は網の上のどこでも $-2 c h = -0.20 "m/s"$ で、網の面積は $pi R^2 = 0.785 space "m"^2$ です。2つをかけると $-0.157 space "m"^3\/"s"$ で、一致します。],
  )
  #pitfall[
    - (3) で「$Q = 0$ だから、網を水が通らない」とする→0なのは、網全体での差し引きです。→てっぺんでは $bold(v) dot hat(bold(n)) = -2 c R$ で、$c = 0.10 space "s"^(-1)$、$R = 0.50$~m なら毎秒 10 cm の速さで水が入っています。
    - 半球の面積分で $sin theta$ を落とす→面要素は、てっぺんの近くほど小さくなります。→$integral_0^(pi \/ 2) (1 - 3 cos^2 theta) dif theta = -pi \/ 4$ となり、$Q = 0$ と合わないので気づけます。
  ]
  #further[この流れは、回転も0です。$bold(v) = nabla (c (x^2 + y^2 - 2 z^2) \/ 2)$ と、勾配の形にも書けます。湧き出しも渦もない流れの調べ方は、第59巻第6節「ポテンシャル流」で扱います。]
]
