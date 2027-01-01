#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：電磁波の波長の目安（対数の目盛り）。横軸は波長 λ の常用対数（−12 から 3）、1けた 0.62 cm。
// 帯：γ線 [−13, −11)、X線 [−11, −8)、紫外線 [−8, −6.42)、可視光 [−6.42, −6.11)、赤外線 [−6.11, −4)、電波 [−4, 3]。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62
  let X(e) = (e + 12) * u
  let h = 0.55
  let bands = (
    (-12.6, -11, c.purple, [γ線]),
    (-11, -8, c.blue, [X線]),
    (-8, -6.42, c.purple.lighten(30%), [紫外線]),
    (-6.11, -4, c.red, [赤外線]),
    (-4, 3, c.orange, [電波]),
  )
  for (e0, e1, col, name) in bands {
    rect((X(e0), 0), (X(e1), h), fill: col.lighten(78%), stroke: (paint: col, thickness: 0.6pt))
    content(((X(e0) + X(e1)) / 2, h / 2), anchor: "center", lab(size: 8pt, fill: col.darken(10%))[#name])
  }
  // 可視光（細い帯）。左（波長が短い）が紫、右（波長が長い）が赤。位置は波長の対数（450 nm で 24%、530 nm で 46%、580 nm で 59%）。
  let vis = gradient.linear((rgb("#6b3fa0"), 0%), (rgb("#2456d6"), 24%), (rgb("#1fb3c8"), 35%), (rgb("#3fb54a"), 46%), (rgb("#f2d41f"), 59%), (rgb("#ee8a1d"), 66%), (rgb("#d62a1e"), 77%), (rgb("#a81616"), 100%))
  rect((X(-6.42), 0), (X(-6.11), h), fill: vis, stroke: (paint: c.ink, thickness: 0.4pt))
  line((X(-6.27), h), (X(-6.27), h + 0.45), stroke: (paint: c.sub, thickness: 0.5pt))
  content((X(-6.27), h + 0.5), anchor: "south", lab(size: 8pt)[可視光（380〜780 nm）])
  // 目盛り
  line((X(-12.6), 0), (X(3), 0), stroke: (paint: c.ink, thickness: 0.6pt))
  for (e, t) in ((-12, [1 pm]), (-9, [1 nm]), (-6, [1 μm]), (-3, [1 mm]), (0, [1 m]), (3, [1 km])) {
    line((X(e), 0), (X(e), -0.12), stroke: (paint: c.ink, thickness: 0.6pt))
    content((X(e), -0.18), anchor: "north", lab(size: 8pt)[#t])
  }
  for e in range(-12, 4) {
    line((X(e), 0), (X(e), -0.06), stroke: (paint: c.ink, thickness: 0.4pt))
  }
  content((X(3) + 0.12, 0), anchor: "west", lab(size: 8pt)[波長 $lambda$])
  content((X(-12.6), -0.75), anchor: "north-west", lab(size: 8pt, fill: c.sub)[←振動数が高い])
  content((X(3), -0.75), anchor: "north-east", lab(size: 8pt, fill: c.sub)[振動数が低い→])
})

#opener(no: 1, title: [電磁波の波動方程式], subtitle: [マクスウェル方程式から、光の速さで進む波の方程式を導く])

#goals(time: [70〜90分],
  [電荷も電流もない真空の中で、マクスウェル方程式の回転をもう1回とり、電場と磁場の各成分が3次元の波動方程式を満たすこと（#strong[電磁波の波動方程式]）を導ける],
  [波の速さ $1 \/ sqrt(mu_0 epsilon_0)$ が#strong[光速]であり、光が電磁波であることを説明し、電磁波の振動数と波長を行き来できる],
  [波動方程式を満たしてもマクスウェル方程式を満たさない場の例を示し、電場と磁場が互いに結びついていることを説明できる],
)

#prereq[第21巻第3節（マクスウェル方程式、$1 \/ sqrt(mu_0 epsilon_0)$）、第16巻第7節（回転の回転の公式）、第11巻第3・4・10節（ダランベールの解、正弦波、3次元の波動方程式と平面波）、第4巻第6節（偏微分の順序交換）、第20巻第7節（回路の振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第21巻第3節で、電荷も電流もない場所のマクスウェル方程式には、速さの単位をもつ定数 $1 \/ sqrt(mu_0 epsilon_0)$ だけが現れることを見ました。

その値 $3.00 times 10^8$~m/s は、光の速さと同じです。

この節では、この方程式から、電場と磁場が実際にこの速さで伝わる波の方程式を導きます。そこから、光が電場と磁場の波であることがわかります。

#recall(src: [第21巻第3節、第16巻第7節、第11巻第3・4・10節、第4巻第6節])[
  - マクスウェル方程式（第21巻第3節）：電荷も電流もない真空の中では
    $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = mu_0 epsilon_0 (partial bold(E)) / (partial t) $
    です。$1 \/ sqrt(mu_0 epsilon_0)$ は速さの単位をもち、値は $3.00 times 10^8$~m/s です。
  - 回転の回転（第16巻第7節）：$op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ です。$nabla^2 bold(E)$ は、直交座標の成分ごとのラプラシアン $(nabla^2 E_x, nabla^2 E_y, nabla^2 E_z)$ です。
  - 3次元の波動方程式と平面波（第11巻第10節）：$partial^2 u \/ partial t^2 = v^2 nabla^2 u$ を3次元の波動方程式と呼びます。平面波 $a cos(bold(k) dot bold(r) - omega t + phi)$ は、$omega = v abs(bold(k))$ のとき、この方程式を満たします。
  - 正弦波とダランベールの解（第11巻第3・4節）：1次元の波動方程式の解は $f(x - v t) + g(x + v t)$ の形です。正弦波の波数 $k = 2 pi \/ lambda$、角振動数 $omega = 2 pi f$ のあいだには、位相速度 $v_"p" = omega \/ k = f lambda$ の関係があります。
  - 偏微分の順序交換（第4巻第6節）：なめらかな関数では、時刻での微分と場所での微分の順番を入れかえてかまいません。
]

#part[波動方程式を導く]

#step(1, [ファラデーの法則の回転をとる])[
  ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$ の両辺の回転をとります。右辺は、時刻での微分と場所での微分の順番を入れかえて、アンペール-マクスウェルの法則を使うと
  $ -op("rot") (partial bold(B)) / (partial t) = -partial / (partial t) op("rot") bold(B) = -partial / (partial t) (mu_0 epsilon_0 (partial bold(E)) / (partial t)) = -mu_0 epsilon_0 (partial^2 bold(E)) / (partial t^2) $
  です。左辺は、回転の回転の公式と $op("div") bold(E) = 0$ から
  $ op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) = -nabla^2 bold(E) $
  です。両辺を等しいとおいて符号をそろえると、$nabla^2 bold(E) = mu_0 epsilon_0 partial^2 bold(E) \/ partial t^2$ です。
]

#step(2, [磁場も同じ形になる])[
  アンペール-マクスウェルの法則 $op("rot") bold(B) = mu_0 epsilon_0 partial bold(E) \/ partial t$ の両辺の回転をとり、右辺でファラデーの法則を使うと
  $ op("rot") (op("rot") bold(B)) = mu_0 epsilon_0 partial / (partial t) op("rot") bold(E) = -mu_0 epsilon_0 (partial^2 bold(B)) / (partial t^2) $
  です。左辺は $op("div") bold(B) = 0$ から $-nabla^2 bold(B)$ なので、$nabla^2 bold(B) = mu_0 epsilon_0 partial^2 bold(B) \/ partial t^2$ です。
]

#theorem(title: [定理　電磁波の波動方程式])[
  電荷も電流もない真空の中で、電場と磁場の直交座標の各成分は
  $ (partial^2 bold(E)) / (partial t^2) = c^2 nabla^2 bold(E), quad (partial^2 bold(B)) / (partial t^2) = c^2 nabla^2 bold(B), quad c = 1 / sqrt(mu_0 epsilon_0) $
  を満たします。これが速さ $c$ の3次元の#strong[電磁波の波動方程式]です。マクスウェル方程式を満たす電場と磁場の変化が空間を伝わる波を、電磁波（electromagnetic wave）と呼びます。
]

#readeq[
  - #strong[意味]：電場の3つの成分と磁場の3つの成分が、どれも同じ速さ $c$ の波動方程式に従います。速さは波長によらないので、真空の中では、どんな波長の電磁波も同じ速さで進みます。
  - #strong[符号]：ファラデーの法則の負の符号と、アンペール-マクスウェルの法則の正の符号の組み合わせで、右辺が $+c^2 nabla^2 bold(E)$ になります。もしファラデーの法則の符号が逆なら、同じ計算で $partial^2 bold(E) \/ partial t^2 = -c^2 nabla^2 bold(E)$ となり、$E_y = ee^(k c t) sin k x$ のように、時間とともに限りなく大きくなる解が現れて、波になりません。
  - #strong[単位]：$nabla^2 bold(E)$ の単位は (V/m)/m²、$partial^2 bold(E) \/ partial t^2$ の単位は (V/m)/s² で、比 $c^2$ の単位は m²/s² です。
  - #strong[確かめ]：平面波 $a cos(bold(k) dot bold(r) - omega t)$ を成分にもつ場は、$omega = c abs(bold(k))$ のとき方程式を満たします。$x$ だけによる場なら、$f(x - c t) + g(x + c t)$ の形です。
]

#definition(title: [定義　光速])[
  真空の中の電磁波の速さ $c = 1 \/ sqrt(mu_0 epsilon_0)$ を、#strong[光速]（speed of light）と呼びます。今の単位の決め方では
  $ c = 299 thin 792 thin 458 "m/s" $
  とちょうどの値に決められていて、$mu_0 epsilon_0 c^2 = 1$ が成り立ちます。
]

#part[光は電磁波]

#step(3, [光の速さと電気の実験])[
  1849年、フィゾーは、回る歯車で光をさえぎって、光の速さを約 $3.1 times 10^8$~m/s と測りました。一方、1856年にウェーバーとコールラウシュは、電気の実験だけから、速さの単位をもつ量 $1 \/ sqrt(mu_0 epsilon_0)$ にあたる値を約 $3.1 times 10^8$~m/s と求めました。

  2つが近いことに気づいたマクスウェルは、#box[1862年]に光は電場と磁場の波だと考え、1865年の論文で、電磁場の方程式から光の速さで進む波を導きました。

  そのような波が本当にあることは、1887〜88年にヘルツが、火花の飛ぶ回路で電磁波を出し、離れた輪で受けて確かめました。

  ヘルツは、電磁波が光と同じように反射・屈折し、振動の向きに偏りをもつことも示しました。
]

#step(4, [電磁波の仲間])[
  波動方程式は、どんな波長の正弦波も解にもち（$omega = c k$）、その速さはどれも $c$ です。真空の中では $f lambda = c$ なので、振動数と波長の一方を決めると、他方も決まります。

  波長によって、電磁波は図1.1 と次の表のように呼び分けられます。目に見える光（可視光）は、その中のごく狭い範囲です。
]

#zu("1.1", fig11, [電磁波の波長の目安（1目盛りが10倍）。可視光は、波長が 380〜780 nm ほどのごく狭い範囲。名前の境目ははっきりしたものではなく、X線とγ線は出どころで呼び分けることが多い。])

#align(center, table(columns: (auto, auto, auto), align: (left, left, left), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
  [名前], [波長のおよその範囲], [例],
  [電波], [0.1 mm より長い], [ラジオ、テレビ、携帯電話、電子レンジ],
  [赤外線], [780 nm〜0.1 mm], [温かい物体が出す光、リモコン],
  [可視光], [380〜780 nm], [目に見える光（短いほうが紫、長いほうが赤）],
  [紫外線], [10〜380 nm], [日焼けを起こす光],
  [X線、γ線], [10 nm より短い], [レントゲン写真、原子核が出す光],
))

#example("read-1",split:false,title: [身のまわりの電磁波の波長と振動数])[
  真空の中では $lambda = c \/ f$ です。$c = 3.00 times 10^8$~m/s として計算します。
  - FM 放送（80 MHz）：$lambda = (3.00 times 10^8) \/ (80 times 10^6) approx 3.8$~m です。
  - 電子レンジ（2.45 GHz）：$lambda = (3.00 times 10^8) \/ (2.45 times 10^9) approx 0.122$~m、つまり約 12 cm です。
  - 緑の光（波長 530 nm）：振動数は
    $ f = c / lambda = (3.00 times 10^8) / (530 times 10^(-9)) approx 5.7 times 10^14 "Hz" $
    で、1秒に約 570 兆回振動します。角振動数は $omega = 2 pi f approx 3.6 times 10^15$~rad/s、波数は $k = 2 pi \/ lambda approx 1.2 times 10^7$~rad/m で、$omega \/ k = c$ になっています。
]

#part[波動方程式だけでは足りない]

#step(5, [失われた条件])[
  ステップ1・2では、マクスウェル方程式をもう1回微分して、電場だけ、磁場だけの方程式を作りました。

  そのため、マクスウェル方程式の解は必ず波動方程式を満たしますが、その逆は成り立ちません。波動方程式からは、次の2つが抜け落ちています。

  - 発散の条件：$op("div") bold(E) = 0$、$op("div") bold(B) = 0$。
  - 電場と磁場の結びつき：ファラデーの法則とアンペール-マクスウェルの法則そのもの。電場を決めると、磁場は（時間によらない部分を除いて）決まります。

  たとえば、$bold(E) = E_0 cos(k x - omega t) bold(e)_x$（$omega = c k$）は波動方程式を満たします。しかし $op("div") bold(E) = -k E_0 sin(k x - omega t)$ は0でないので、マクスウェル方程式の解ではありません。

  電場が進む向きにそって振動する平面波は、真空の中にはありえません。
]

#example("read-2",split:false,title: [マクスウェル方程式を満たす波])[
  $bold(E) = E_0 cos(k x - omega t) bold(e)_y$（$E_0$、$k$、$omega$ は正）が、マクスウェル方程式の解になる条件と、そのときの磁場を求めます。

  #strong[発散]　$E_y$ は $y$ によらないので、$op("div") bold(E) = 0$ です。

  #strong[ファラデーの法則]　$op("rot") bold(E)$ は $z$ 成分だけで、$(op("rot") bold(E))_z = partial E_y \/ partial x$ です。ファラデーの法則の $z$ 成分は
  $ (partial B_z) / (partial t) = -(partial E_y) / (partial x) = k E_0 sin(k x - omega t) $
  です。時刻で積分し、時間によらない部分を0とすると、$B_z = (k \/ omega) E_0 cos(k x - omega t)$ で、ほかの成分は0です。$B_z$ は $z$ によらないので、$op("div") bold(B) = 0$ です。

  #strong[アンペール-マクスウェルの法則]　$op("rot") bold(B)$ は $y$ 成分だけです。法則の $y$ 成分の左辺と右辺は
  $ -(partial B_z) / (partial x) = k^2 / omega E_0 sin(k x - omega t), quad mu_0 epsilon_0 (partial E_y) / (partial t) = omega / c^2 E_0 sin(k x - omega t) $
  なので、$k^2 \/ omega = omega \/ c^2$、つまり $omega = c k$ のとき成り立ちます。

  このとき $B_z = (E_0 \/ c) cos(k x - omega t)$ です。電場は $y$ の向き、磁場は $z$ の向きに、同じ位相で振動しながら、$x$ の向きに速さ $c$ で進みます。
]

#misread[
  「電磁波は、空間を満たす何か（媒質）が揺れて伝わる波である」は誤りです。19世紀には、光を伝える媒質（エーテル）があると考えられていました。

  静止したエーテルの中を地球が動くと考えると、光の往復にかかる時間は光路の向きによって変わるはずですが、予想した差は見つかりませんでした。

  揺れているのは電場と磁場そのもので、変わる電場が磁場をつくり、変わる磁場が電場をつくることで、波が進みます。
]

#stuck[
  #qa(
    [波動方程式を導くのに、なぜ回転をもう1回とるのですか。],
    [マクスウェル方程式は、電場と磁場を1階の微分で結んでいます。電場だけの式を作るには、磁場を消さなければなりません。ファラデーの法則の回転をとると $op("rot") bold(B)$ が現れるので、そこへアンペール-マクスウェルの法則を入れれば、磁場が消えます。第20巻第7節の回路の振動で、電流と電荷の2つの1階の式から、電荷だけの2階の式（単振動の式）を作ったのと同じ考え方です。],
  )
]

#summary[真空の電場と磁場の各成分は、速さ $c = 1 \/ sqrt(mu_0 epsilon_0)$ の波動方程式に従います。\ マクスウェル方程式の解には、発散が0で $bold(E)$ と $bold(B)$ が結びつくことも要ります。]

#exercise("E1-0", [2つ目の波の速さ],kind:[例題])[
電荷も電流もない真空で、$+x$ 向きに進む2つの波を重ねた電場の候補が
$ E_y = A cos(k x - c k t) + A cos(2 k x - c k t) $
です。ほかの成分は0です。$A>0$ は振幅、$k>0$ は波数、$c$ は光速です。波動方程式を満たしますか。第2項の角振動数だけを変えて条件を満たすには、いくらにすればよいですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  電荷も電流もない真空の中の電場 $bold(E) = E_0 cos(k y - omega t) bold(e)_z$（$E_0$、$k$、$omega$ は正）について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("div") bold(E) = 0$ を確かめ、波動方程式を満たす条件を求めなさい。],
    [(2)　ファラデーの法則から磁場を求めなさい（時間によらない部分は0とします）。],
    [(3)　アンペール-マクスウェルの法則も満たすことを確かめなさい。電場の向き、磁場の向き、波の進む向きの関係を答えなさい。],
    [(4)　向きを $bold(e)_y$ に変えた電場 $E_0 cos(k y - omega t) bold(e)_y$ は、マクスウェル方程式の解ですか。],
  )
]

#exercise("s1.2", [1.2])[
  真空の中の電磁波について、$c = 3.00 times 10^8$~m/s として答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動数 $2.0$~GHz の携帯電話の電波の波長はいくらですか。],
    [(2)　波長 633 nm の赤いレーザー光の、振動数と角振動数を求めなさい。],
    [(3)　波長 $0.10$~nm の X 線の振動数は、(2) の光の何倍ですか。],
  )
]

#exercise("s1.3", [1.3])[
  電荷密度 $rho$ と電流密度 $bold(J)$ がある場所では、$op("div") bold(E) = rho \/ epsilon_0$、$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ です（第21巻第3節）。ステップ1・2と同じ計算をします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla^2 bold(E) - (1 \/ c^2) partial^2 bold(E) \/ partial t^2 = nabla rho \/ epsilon_0 + mu_0 partial bold(J) \/ partial t$ を導きなさい。],
    [(2)　磁場について、$nabla^2 bold(B) - (1 \/ c^2) partial^2 bold(B) \/ partial t^2 = -mu_0 op("rot") bold(J)$ を導きなさい。],
    [(3)　場が時間とともに変わらないとき、(1) と (2) が、静電場のポアソン方程式と、静磁場の $nabla^2 bold(A) = -mu_0 bold(J)$ に合うことを確かめなさい。],
  )
]

#deepdive[
  電磁波の速さ $c$ は、どの慣性系から見ても同じであることが、実験で確かめられています。速さの足し算（ガリレイ変換）と合わないこの事実から、時間と空間の見方を変える特殊相対論が生まれます（第29巻第1節「光速不変の原理」）。

  また、電荷や電流が電磁波を出すしくみは、第28巻第2節「振動する電気双極子」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([マクスウェル方程式の回転をもう1回とって、電磁波の波動方程式を導ける], [ステップ1・2、定理、式を読む、手が止まりやすいところ、確認問題1.3]),
  ([光速と、光が電磁波であることを説明し、振動数と波長を行き来できる], [定義、ステップ3・4、図1.1、#study-ref("read-1")[解説例「身のまわりの電磁波の波長と振動数」]、確認問題1.2]),
  ([波動方程式を満たしてもマクスウェル方程式を満たさない場の例を示し、電場と磁場の結びつきを説明できる], [ステップ5、#study-ref("read-2")[解説例「マクスウェル方程式を満たす波」]、よくある誤解、確認問題1.1]),
)

#nextsec([第2節　平面電磁波])[
  #study-ref("read-2")[解説例「マクスウェル方程式を満たす波」]では、電場と磁場が、進む向きに垂直な向きに、同じ位相で振動していました。次の節では、平らな波面で進む電磁波（平面電磁波）について、これがいつも成り立つことを示します。
]
]
