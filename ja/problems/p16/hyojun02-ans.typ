#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：棒の向き（青）と、十字の1本の腕の向き（橙の破線）。a = 0.50 /s、どちらも 90° から
#let fig-psi = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.55, 0.018)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (14.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -100 * sy), (0, 110 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((14.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 110 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[向き $psi$])
  for k in (2, 5, 10) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.sub)[$#k$]))
  }
  for (k, tx) in ((90, [$90 degree$]), (45, [$45 degree$]), (-90, [$-90 degree$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  let ang(t) = calc.atan2(0.5 * t, 1)
  curve(t => (t * sx, ang(t) / 1deg * sy), 0.0, 14, n: 90, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, (90 - 0.25 * t * 180 / calc.pi) * sy), 0, 12.566, n: 2, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((2 * sx, 0), (2 * sx, 45 * sy), (0, 45 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  circle((2 * sx, 45 * sy), radius: 0.055, fill: c.blue, stroke: none)
  content((8.2 * sx, 20 * sy), anchor: "south-west", lab(fill: c.blue)[棒])
  content((9.0 * sx, -66 * sy), anchor: "east", lab(fill: c.orange)[十字の1本の腕])
})

#solution([2], level: "hyojun", title: [流れに浮かべた棒と十字], aim: [1次の近似で、場の偏微分と、小さな物体が回される角速度を結びつけること。回転が「回す流れ」の分だけを取り出し、伸び縮みの分を消していることを、棒と十字のちがいから読むこと。], fuda: "16-2, 3-2", back: [第2節の剛体の回転と羽根車、第3巻第2節の変数分離])[
  #plan[
    棒の長さを $ell$ とすると、B から A への変位は $ell (cos psi, sin psi)$、棒に垂直で $psi$ が増える側の単位ベクトルは $(-sin psi, cos psi)$ です。両端の速度の差を偏微分で書き、この単位ベクトルとの内積をとって $ell$ で割れば、どんな流れでも角速度が出ます。

    十字では、もう1本の腕の式を、$psi$ を $psi + 90 degree$ に置きかえて作り、足します。(3) は $psi$ についての微分方程式で、$1 \/ tan psi$ を $t$ で微分すると、右辺が定数になります。
  ]
  #solve[
    #strong[(1)]　ずれの流れ $(a y, 0)$ の速度は、$y$ だけで決まります。A は B より $ell sin psi$ だけ $y$ が大きいので、両端の速度の差は $(a ell sin psi, 0)$ です。棒に垂直な単位ベクトル $(-sin psi, cos psi)$ との内積をとり、$ell$ で割ります。
    $ (dif psi) / (dif t) = (a ell sin psi times (-sin psi)) / ell = -a sin^2 psi $
    #kotae[速度の差 $(a ell sin psi, 0)$ の、棒に垂直な成分を $ell$ で割ると $-a sin^2 psi$。]

    #strong[(2)]　$x$ が $ell cos psi$、$y$ が $ell sin psi$ だけ増えたときの速度の変化は、1次の近似で次のとおりです（偏微分は、棒の真ん中での値です）。
    $ Delta v_x = ell ((partial v_x) / (partial x) cos psi + (partial v_x) / (partial y) sin psi), quad Delta v_y = ell ((partial v_y) / (partial x) cos psi + (partial v_y) / (partial y) sin psi) $
    棒の角速度は $(-Delta v_x sin psi + Delta v_y cos psi) \/ ell$ です。偏微分ごとにまとめると、次のようになります。
    $ (dif psi) / (dif t) = (partial v_y) / (partial x) cos^2 psi - (partial v_x) / (partial y) sin^2 psi + ((partial v_y) / (partial y) - (partial v_x) / (partial x)) sin psi cos psi $

    もう1本の腕は、角が $psi + 90 degree$ です。$cos(psi + 90 degree) = -sin psi$、$sin(psi + 90 degree) = cos psi$ なので、上の式の $cos psi$ を $-sin psi$ に、$sin psi$ を $cos psi$ に置きかえます。
    $ (partial v_y) / (partial x) sin^2 psi - (partial v_x) / (partial y) cos^2 psi - ((partial v_y) / (partial y) - (partial v_x) / (partial x)) sin psi cos psi $

    2つを足すと、最後の項どうしは打ち消し合い、$sin^2 psi + cos^2 psi = 1$ から $psi$ が消えます。平均は、足したものの半分です。
    $ 1 / 2 ((partial v_y) / (partial x) - (partial v_x) / (partial y)) $
    かっこの中は、流れの回転の $z$ 成分です。十字をどの向きに置いても、角速度は回転の半分になります。
    #kotae[直角な2本の角速度を足すと $psi$ が消え、平均は回転の $z$ 成分の半分になる。]

    #strong[(3)]　$1 \/ tan psi = cos psi \/ sin psi$ を $psi$ で微分すると、商の微分から
    $ (-sin^2 psi - cos^2 psi) / (sin^2 psi) = -1 / (sin^2 psi) $
    です。合成関数の微分で $t$ の微分に直し、(1) の式を入れます。
    $ (dif) / (dif t) (1 / (tan psi)) = -1 / (sin^2 psi) times (-a sin^2 psi) = a $
    右辺は定数なので、$1 \/ tan psi$ は1秒に $a$ ずつ増えます。はじめは $psi = 90 degree$ なので $cos psi = 0$ で、$1 \/ tan psi$ も0です。したがって
    $ 1 / (tan psi) = a t $
    です（変数分離で積分しても、同じ式になります）。$a = 0.50 space "s"^(-1)$ を入れます。
    - $psi = 45 degree$ では $1 \/ tan psi = 1$ なので、$t = 1 \/ 0.50 = 2.0$~s です。
    - $psi = 10 degree$ では $1 \/ tan psi = 5.67$ なので、$t = 5.67 \/ 0.50 approx 11$~s です。
    #kotae[$1 \/ tan psi = a t$。$45 degree$ まで 2.0 s、$10 degree$ まで約 11 s。]

    #strong[(4)]　$a t$ が限りなく大きくなると、$tan psi$ は0に近づきます。棒は、流れの向き（$psi = 0$）に近づきます。近づくほど角速度 $-a sin^2 psi$ が小さくなるので、$psi = 0$ をこえて回ることはありません。

    十字の角速度は、(2) の式に $v_x = a y$、$v_y = 0$ を入れて $-a \/ 2 = -0.25$~rad/s です。いつも同じ速さで時計回りに回り、1回転の時間は次のとおりです。
    $ (2 pi) / 0.25 = 8 pi approx 25 "s" $

    棒の角速度を、2つの流れの分に分けます。どちらも、(2) で出した棒の角速度の式を使います。回す流れ $(a \/ 2)(y, -x)$ では、$partial v_x \/ partial y = a \/ 2$、$partial v_y \/ partial x = -a \/ 2$ で、ほかの2つの偏微分は0です。
    $ -a / 2 cos^2 psi - a / 2 sin^2 psi = -a / 2 $
    伸び縮みの流れ $(a \/ 2)(y, x)$ では、$partial v_x \/ partial y$ も $partial v_y \/ partial x$ も $a \/ 2$ です。
    $ a / 2 cos^2 psi - a / 2 sin^2 psi = a / 2 cos 2 psi $

    回す流れは、棒をどの向きでも同じ速さで回します。伸び縮みの流れは、棒を、伸びる向き（$psi = 45 degree$）へそろえようとします。$psi = 90 degree$ では $-a \/ 2$ で時計回りを速め、$psi = 0$ では $+a \/ 2$ で時計回りを止めます。$psi = 0$ で2つがちょうど打ち消し合うので、棒はそこで止まるのです。

    十字の2本の腕は、角が $90 degree$ ちがうので、$2 psi$ は $180 degree$ ちがいます。伸び縮みの流れがそれぞれを回す角速度は、$(a \/ 2) cos 2 psi$ と $-(a \/ 2) cos 2 psi$ で、いつも打ち消し合います。回す流れの $-a \/ 2$ だけが残り、十字は回り続けます（図2）。

    #zu([2], fig-psi, [$a = 0.50 space "s"^(-1)$ のずれの流れでの、棒の向き（青）と、十字の1本の腕の向き（橙の破線）。どちらも $90 degree$ から始めた。])
    #kotae[棒は流れの向き（$psi = 0$）に近づく。十字は約 25 s で1回転する。\ 十字では、伸び縮みの分がいつも打ち消し合い、回す分だけが残るから。]
  ]
  #verify(
    unit: [$a$ は（m/s）÷ m で 1/s です。角速度 $a sin^2 psi$ と $a \/ 2$ は rad/s、$a t$ は単位のない数で、$1 \/ tan psi$ と合います。],
    limit: [浮かべた直後（$t -> 0$）は、$psi$ が $90 degree$ に近く、(1) から角速度は $-a$ です。「回す分」の $-a \/ 2$ と、$psi = 90 degree$ での「伸び縮みの分」$-a \/ 2$ の和と合います。],
    other: [棒のかわりに、流れに2つの点を浮かべます。真ん中から見て $(0, 1)$ の向きにある点は、$y$ が変わらず、$x$ が1秒に $a$ ずつ増えるので、時間 $t$ のあとは $(a t, 1)$ の向きにあります。この向きの角では $1 \/ tan psi = a t$ で、(3) と一致します。],
  )
  #pitfall[
    #slip([(1) で、棒に垂直な成分をとらず、速度の差の大きさをそのまま長さで割る], [棒を回すのは、垂直な成分だけです。棒にそった成分は、棒を引きのばそうとするだけです。], [角速度は $-a sin psi$ となり、$45 degree$ までの時間は 2.0 s でなく約 1.8 s になります。はじめの $psi = 90 degree$ では正しい値と同じで、$psi$ が0に近づくとどちらも0に近づくので、両端だけでは見分けられません。別の確かめの点と比べます。1.8 s 後の点は $(0.90, 1)$ の向きで、その角は約 $48 degree$、まだ $45 degree$ に届いていません。])
    #slip([(3) で、棒も回転の半分 $-a \/ 2$ の一定の角速度で回ると考える], [回転の半分になるのは、直角な2本を平均した十字だけです。1本の棒は、伸び縮みの分も受けます。], [$45 degree$ まで約 3.1 s と出ます。(1) に $psi = 90 degree$ を入れると、はじめの角速度は $-a$ で、$-a \/ 2$ の2倍です。])
  ]
  #further[
    棒の向きが、ほんの少しでも $psi = 0$ を行きすぎると、角速度 $-a sin^2 psi$ は負のままなので、棒は $psi = 0$ から離れ、半回転して、また流れにそろいます。実際の棒には太さがあり、$psi = 0$ でも少しだけ回されるので、流れにそろった向きで長く過ごしては、ときどきくるりと回ります。
  ]
]
