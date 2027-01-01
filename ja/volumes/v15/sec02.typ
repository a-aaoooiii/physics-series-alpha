#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let fig21 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let th = 35deg
  let L = 1.05
  let p1 = (-calc.sin(th) * L, calc.cos(th) * L)
  let p2 = (calc.sin(th) * L, -calc.cos(th) * L)
  for y in (-1.05, -0.63, -0.21, 0.21, 0.63, 1.05) {
    arr((-3.0, y), (-2.05, y), color: c.orange, w: 1pt)
  }
  content((-2.55, 1.3), anchor: "south", lab[流れ $bold(v)$（一様）])
  // 面に映した影（流れに垂直な線）
  line(p1, (-1.45, p1.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(p2, (-1.45, p2.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((-1.45, p1.at(1)), (-1.45, p2.at(1)), stroke: (paint: c.green, thickness: 1.6pt))
  content((-1.55, 0), anchor: "east", lab(fill: c.green)[$S cos theta$])
  // 影の線に平行な線（面の真ん中を通る）と、面とのなす角
  line((0, -0.7), (0, 1.0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arc((0, 0), start: 90deg, stop: 90deg + th, radius: 0.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((calc.cos(90deg + th / 2) * 0.68, calc.sin(90deg + th / 2) * 0.68), lab[$theta$])
  // 傾けた面
  line(p1, p2, stroke: (paint: c.blue, thickness: 2.4pt))
  content((p1.at(0) - 0.08, p1.at(1) + 0.05), anchor: "south-east", lab(fill: c.blue)[面（面積 $S$）])
  // 法線ベクトルと角度
  line((0, 0), (1.05, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arc((0, 0), start: 0deg, stop: th, radius: 0.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((0.62, 0.17), anchor: "west", lab[$theta$])
  arr((0, 0), (calc.cos(th) * 1.0, calc.sin(th) * 1.0), color: c.blue, w: 1.2pt, s: 0.7)
  content((calc.cos(th) * 1.05 + 0.05, calc.sin(th) * 1.05), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
})

#let fig22 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let a = 1.0
  let P(x, y, z) = (x + 0.45 * y, z + 0.32 * y)
  let edge = (paint: c.sub, thickness: 0.9pt)
  let hidden = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line(P(0, a, 0), P(a, a, 0), stroke: hidden)
  line(P(0, a, 0), P(0, 0, 0), stroke: hidden)
  line(P(0, a, 0), P(0, a, a), stroke: hidden)
  line(P(0, 0, 0), P(a, 0, 0), P(a, 0, a), P(0, 0, a), close: true, stroke: edge)
  line(P(0, 0, a), P(0, a, a), P(a, a, a), P(a, 0, a), stroke: edge)
  line(P(a, 0, 0), P(a, a, 0), P(a, a, a), stroke: edge)
  // 外向きの法線（見えている3つの面）
  arr(P(a, a / 2, a / 2), P(a + 0.7, a / 2, a / 2), color: c.blue, w: 1.1pt, s: 0.7)
  arr(P(a / 2, a / 2, a), P(a / 2, a / 2, a + 0.7), color: c.blue, w: 1.1pt, s: 0.7)
  // 手前の面（y = 0）の法線は、面の輪郭の外まで伸ばして、手前へ出ていく向きを見せる
  arr(P(a / 2, 0, a / 2), P(a / 2, -1.7, a / 2), color: c.blue, w: 1.1pt, s: 0.7)
  content(P(a + 0.75, a / 2, a / 2), anchor: "west", lab(fill: c.blue)[$hat(bold(n)) = bold(e)_x$])
  content(P(a / 2, a / 2, a + 0.75), anchor: "south", lab(fill: c.blue)[$hat(bold(n)) = bold(e)_z$])
  content(P(a / 2, -1.8, a / 2), anchor: "north-east", lab(fill: c.blue)[$hat(bold(n)) = -bold(e)_y$])
  // 座標の向き（右下に置く）
  let o = (2.15, -0.55)
  let ax = (paint: c.sub, thickness: 0.6pt)
  line(o, (o.at(0) + 0.5, o.at(1)), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(o, (o.at(0), o.at(1) + 0.5), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(o, (o.at(0) + 0.27, o.at(1) + 0.19), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((o.at(0) + 0.55, o.at(1)), anchor: "west", lab(fill: c.sub, size: 8pt)[$x$])
  content((o.at(0), o.at(1) + 0.55), anchor: "south", lab(fill: c.sub, size: 8pt)[$z$])
  content((o.at(0) + 0.3, o.at(1) + 0.22), anchor: "south-west", lab(fill: c.sub, size: 8pt)[$y$])
})

#opener(no: 2, title: [流束], subtitle: [面を通り抜ける量を数える])

#goals(time: [60〜90分],
  [一様な場が平らな面を通り抜ける#strong[流束]を法線ベクトルとの内積で計算し、場所によって変わる場では重積分で計算できる],
  [面の向き（法線の選び方）によって、流束の符号が変わることを説明できる],
  [閉じた面から外へ出ていく正味の流束を、面ごとの流束の和として求められる],
)

#prereq[第1節「ベクトル場」、第4巻第1節「基本ベクトル」、第4巻第2節「内積」、第5巻第6節「重積分」（4つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、場を矢印と流線で「見る」方法を学びました。この節では、場を数で「測る」方法に進みます。

川の流れの中に、針金で作った四角い枠を立てたとしましょう。1秒間に枠の内側を通り抜ける水の量は、何で決まるでしょうか。

流れが速いほど多く、枠が大きいほど多くなります。それだけではありません。枠を流れに正面から向ければいちばん多く、流れと平行に寝かせれば、水は枠をかすめるだけで、内側を通り抜けません。

高校物理では、電場の強さを電気力線の密度で表し、面を貫く電気力線の本数を数えました。ガウスの法則は「閉じた面を貫いて出ていく電気力線の本数は、中にある電荷に比例する」という形でした。

この「面を通り抜ける量」を、どんなベクトル場についても計算できる形にしたものが、この節で学ぶ流束です。

#recall(src: [第1節・第4巻第1節・第4巻第2節・第5巻第6節])[
  - ベクトル場：空間の各点に1本のベクトル $bold(A)(x, y, z)$ が決まっている量です。場所によらないものを一様な場と呼びました。
  - 内積：$bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta = A_x B_x + A_y B_y + A_z B_z$（$theta$ は $bold(A)$ と $bold(B)$ のなす角）。$bold(B)$ が大きさ1のベクトル（単位ベクトル）なら、$bold(A) dot bold(B)$ は「$bold(A)$ の $bold(B)$ 方向の成分」です。
  - 基本ベクトル：$bold(e)_x$、$bold(e)_y$、$bold(e)_z$ は、$x$、$y$、$z$ 軸の正の向きの単位ベクトルです。基本ベクトルとの内積をとると、$bold(A) dot bold(e)_x = A_x$ のように成分が取り出せます。
  - 重積分：$integral.double f dif x dif y$ は、長方形を小さな長方形に分けて「$f$ の値 $times$ 小さな面積」を足した和の極限です。$x$ と $y$ について順に積分して計算できます。
]

#part[平らな面を通り抜ける量]

#step(1, [流れに垂直に面を置く])[
  速さ $v$ の一様な流れの中に、面積 $S$ の平らな面を、流れに垂直に置きます。時間 $Delta t$ のあいだに面を通り抜ける水は、面を底にして、流れの向きに長さ $v Delta t$ だけ伸びた柱になります。

  その体積は $S v Delta t$ です。1秒あたりにすると、面を通り抜ける水の体積は $v S$ で、単位は (m/s) $times$ m² = m³/s です。
]

#step(2, [面の向きを法線ベクトルで表す])[
  面を傾けると、通り抜ける量は減ります。どれだけ減るかを式にするために、面の向きを、面に垂直な大きさ1のベクトル $hat(bold(n))$ で表します。

  これを#strong[法線ベクトル]（normal vector）と呼びます。以下、短く法線とも呼びます。

  面に垂直な向きは2つありますが、ここでは流れの下流側を向くほうを $hat(bold(n))$ に選びます。$hat(bold(n))$ が向いている側を面の「表」、反対側を「裏」と呼ぶことにします。

  もう一方を選んだらどうなるかは、あとの「面の向きと閉じた面」で考えます。流れの速度を、向きも含めたベクトル $bold(v)$ で表し（大きさが速さ $v$ です）、$bold(v)$ と $hat(bold(n))$ のなす角を $theta$ とします（図2.1）。
]

#zu("2.1", fig21, [一様な流れの中で傾けた面（横から見た図）。流れから見た面の大きさは、流れに垂直な線に面を映した影の長さ（緑）で、面積でいえば $S cos theta$ になる。面の真ん中を通る縦の点線は影の線に平行で、面とのなす角も $theta$。])

#step(3, [影の面積を求める])[
  ステップ2で $hat(bold(n))$ を下流に向けたので、$theta$ は $90 degree$ 以下です。流れに垂直な平面に、流れの向きから面を映した影を考えます（図2.1の緑の線）。

  図2.1で、面は $hat(bold(n))$ に垂直で、影の線は $bold(v)$ に垂直です。どちらも、$hat(bold(n))$ と $bold(v)$ をそれぞれ同じ向きに $90 degree$ 回した向きなので、面と影の線のなす角も $theta$ です（影の線に平行な点線と、面のあいだの $theta$）。

  だから、横から見た影の長さは、面の長さの $cos theta$ 倍です。紙面に垂直な向きには面は傾いていないので、その向きの幅は影でも変わりません。

  よって、影の面積は $S cos theta$ です。面が長方形でなくても、紙面に平行な細い帯に分ければ、どの帯も長さだけが $cos theta$ 倍になるので、同じです。
]

#step(4, [影の面積で数える])[
  水はまっすぐ流れているので、影を通る水は、そのまま面を通り抜けます。そのため、どれだけの水が通り抜けるかは、流れの向きから見た面の大きさ、つまり影の面積で決まります。

  影は流れに垂直なので、ステップ1の $v S$ で $S$ を $S cos theta$ に置きかえて、1秒あたりに通り抜ける量は $v S cos theta$ です。

  速さ $v$ は $bold(v)$ の大きさ $|bold(v)|$ で、$hat(bold(n))$ の大きさは1なので、内積の式を使って次のように書けます。
  $ v S cos theta = (|bold(v)| |hat(bold(n))| cos theta) S = (bold(v) dot hat(bold(n))) S $
]

ステップ3・4では $theta$ が $90 degree$ 以下でしたが、この式は、$theta$ が $90 degree$ を超えるとき（たとえば $hat(bold(n))$ を上流側に選んだとき）にも、そのまま使うことにします。

そのとき $cos theta < 0$ なので、値は負になります。負になる意味は、このあとの「手が止まりやすいところ」で考えます。

同じ形の式は、流れでない場にも、そのまま使います。たとえば電場 $bold(E)$ なら、$(bold(E) dot hat(bold(n))) S$ は、高校で数えた「面を貫く電気力線の本数」に当たります。

高校では、電場の大きさが $|bold(E)|$ の場所で、電場に垂直な面 1 m² あたり $|bold(E)|$ 本の割合で電気力線を引く、と約束しました。

だから、傾いた面を貫く本数は、影の面積 $S cos theta$ を使って次のようになります。
$ |bold(E)| S cos theta = (bold(E) dot hat(bold(n))) S $

#definition(title: [定義　流束（一様な場と平らな面）])[
  一様なベクトル場 $bold(A)$ が、面積 $S$、法線ベクトル $hat(bold(n))$ の平らな面を通り抜ける#strong[流束]（flux）を、次で定義します。
  $ Phi = (bold(A) dot hat(bold(n))) S $
  $bold(A)$ と $hat(bold(n))$ のなす角を $theta$ とすると、$bold(A) dot hat(bold(n)) = |bold(A)| cos theta$ です（$|bold(A)|$ は $bold(A)$ の大きさ）。これは、$bold(A)$ の「面に垂直な成分」です。
]

#readeq[
  - #strong[意味]：流束は「場の、面に垂直な成分 $times$ 面積」です。面に平行な成分は、面を通り抜けないので数えません。
  - #strong[符号]：$theta < 90 degree$ なら正、$theta > 90 degree$ なら負です。
  - #strong[単位]：水の速度 $bold(v)$ なら m³/s（1秒に通る体積）、電場 $bold(E)$（V/m）なら V·m です。
  - #strong[確かめ]：$theta = 0$（面が場に正面を向く）で $Phi = |bold(A)| S$ と最大、$theta = 90 degree$（面が場と平行）で $Phi = 0$ です。最初の川の枠の話と合っています。
]

#stuck[
  #qa(
    [$theta$ が $90 degree$ を超えると $cos theta < 0$ で、流束が負になります。負の量が通り抜けるとは、どういうことですか。],
    [流束は、$hat(bold(n))$ の向き（面の「裏」から「表」へ）に通り抜ける量を正、逆向き（「表」から「裏」へ）に通り抜ける量を負として数えています。$Phi < 0$ は、$hat(bold(n))$ と逆向きに $|Phi|$ だけ通り抜けている、という意味です。],
  )
]

#analogy[
  真上から降る雨の中で傘を傾けると、傘に当たる雨の量は減ります。傘の軸を鉛直から $theta$ だけ傾けたときの減り方が、ちょうど $cos theta$ 倍です。

  ただし、雨は実際に落ちてくる粒ですが、電場の流束は、何かが流れている量ではありません。また、雨はいつも傘の上から当たりますが、流束では、場が面を逆向き（「表」から「裏」へ）に通り抜けることもあり、それを負として数えます。

  このたとえが正しいのは「傾けると $cos theta$ 倍になる」ところまでです。
]

#part[場所によって変わる場]

場が面の上で場所によって変わるときは、定義の式をそのまま使うことはできません。そこで、面を小さな長方形に分けます。

ここでは、面が $x y$ 平面に平行な平らな面の場合を考えます。小さな長方形の辺の長さを $Delta x$、$Delta y$ とし、長方形に番号 $i = 1, 2, dots$ をつけます。

小さな長方形の上では、場はほとんど一様なので、定義の式が使えます。長方形 $i$ の中の1点での $bold(A) dot hat(bold(n))$ の値を $(bold(A) dot hat(bold(n)))_i$ と書くと、長方形 $i$ を通る流束はおよそ $(bold(A) dot hat(bold(n)))_i Delta x Delta y$ です。

これを全部の長方形について足すと、次のようになります。
$ Phi approx sum_i (bold(A) dot hat(bold(n)))_i Delta x Delta y $
長方形を小さくした極限で、この和は重積分になります（「思い出そう」の重積分）。
$ Phi = integral.double_S (bold(A) dot hat(bold(n))) dif x dif y $
$integral.double$ の下の $S$ は、積分する面（ここでは $x y$ 平面に平行な平らな面）を表します。面積の $S$ と同じ文字ですが、ここでは面そのものの名前です。

面が $y z$ 平面に平行なら $dif y dif z$ で、$z x$ 平面に平行なら $dif z dif x$ で積分します。

#readeq[
  - #strong[意味]：小さな長方形ごとの「面に垂直な成分 $times$ 面積」を、面全体で足したものです。
  - #strong[符号]：$bold(A) dot hat(bold(n))$ は点ごとに正にも負にもなり、正のところと負のところは打ち消し合います。
  - #strong[単位]：$dif x dif y$ の単位は m² なので、一様な場のときと同じです（電場なら V·m）。
  - #strong[確かめ]：$bold(A)$ が一様なら、$bold(A) dot hat(bold(n))$ は定数なので、積分の外に出ます。残る $integral.double_S dif x dif y$ は面の面積 $S$ なので、$Phi = (bold(A) dot hat(bold(n))) S$ と、定義の式に戻ります。
]

#example("read-3",title: [場所によって変わる場の流束])[
  場 $bold(A) = (0, 0, c x)$（$c$ は定数）が、$x y$ 平面の正方形 $0 <= x <= a$、$0 <= y <= a$ を、上向き（$hat(bold(n)) = bold(e)_z$）に通り抜ける流束を求めます。

  面の上では $bold(A) dot hat(bold(n)) = A_z = c x$ なので
  $ Phi = integral_0^a integral_0^a c x dif x dif y = c dot (a^2)/2 dot a = (c a^3)/2 $
  です。この $Phi$ を正方形の面積 $a^2$ で割ると $c a \/ 2$ で、これは正方形の真ん中 $x = a \/ 2$ での $A_z$ の値です。

  $c x$ は $x$ に比例して増えるので、真ん中から右へ $s$ だけ離れた点では $c a \/ 2$ より $c s$ だけ大きく、左へ $s$ だけ離れた点では $c s$ だけ小さくなります。

  この多い分と少ない分が打ち消し合うので、$Phi$ は、一様な場 $(0, 0, c a \/ 2)$ が同じ正方形を通り抜ける流束と等しくなっています。
]

#part[面の向きと閉じた面]

ステップ2では、$hat(bold(n))$ を流れの下流側に選びました。けれども、面に垂直な大きさ1のベクトルは $hat(bold(n))$ と $-hat(bold(n))$ の2つあり、どちらを法線に選んでもかまいません。

どちらを選ぶかは自分で決めてよいのですが、計算の途中で変えないことが大切です。逆に選ぶと、$hat(bold(n))$ が $-hat(bold(n))$ に変わるので、流束は次のようになります。
$ (bold(A) dot (-hat(bold(n)))) S = -(bold(A) dot hat(bold(n))) S $
大きさは同じで、符号だけが反転します。法線を逆にすると、面の「表」と「裏」も入れかわり、同じ場が「裏から表へ」ではなく「表から裏へ」通り抜けることになるからです。

立体をすきまなく囲み、内側と外側を分ける面を#strong[閉じた面]（closed surface）と呼びます。

箱の表面や球面がその例です。閉じた面では、#strong[法線をいつも外向きにとる]と約束します。

こうすると、流束は、中から外へ出ていく量を正、外から中へ入ってくる量を負として数えることになります。

立方体 $0 <= x <= a$、$0 <= y <= a$、$0 <= z <= a$ の表面（6枚の正方形）を考えます。外向きの法線は、たとえば $x = a$ の面では $bold(e)_x$、$x = 0$ の面では $-bold(e)_x$ です（図2.2）。

閉じた面のすべての部分の流束を足し合わせたものを、#strong[正味の流束]（net flux）と呼びます。

立方体なら6枚の面の流束の和で、出ていく量から入ってくる量を引いたものになります。

#zu("2.2", fig22, [立方体の表面と、見えている3つの面の外向きの法線。見えていない3つの面（$x = 0$、$y = a$、$z = 0$）の法線は、それぞれ $-bold(e)_x$、$bold(e)_y$、$-bold(e)_z$。])

2つの場で、正味の流束を比べてみます。

- #strong[一様な場 $bold(A) = (A_0, 0, 0)$]（$A_0$ は正の定数）：$x = a$ の面では、$bold(A) dot hat(bold(n)) = A_0$ なので、流束は $A_0 a^2$ です。$x = 0$ の面では、法線が $-bold(e)_x$ なので $bold(A) dot hat(bold(n)) = -A_0$ となり、流束は $-A_0 a^2$ です。残り4枚の面では $bold(A)$ が面に平行で、流束は0です。正味は0になります。入った分が、そのまま出ていくからです。
- #strong[場所で変わる場 $bold(A) = (c x, 0, 0)$]（$c$ は正の定数）：$x = a$ の面では $A_x = c a$ なので、流束は $c a dot a^2 = c a^3$ です。$x = 0$ の面では $A_x = 0$ なので流束は0、残り4枚も0です。正味は $c a^3$ で、出ていく量のほうが多くなっています。

2つ目の場 $bold(A) = (c x, 0, 0)$ では、正味の流束 $c a^3$ を体積 $a^3$ で割ると $c$ になり、立方体の大きさによりません。

出ていく量が入る量より多いのは、箱の中のどこでも同じ割合で「何かが湧き出している」からだ、と読めます。

#misread[
  「閉じた面の正味の流束が0なら、その面のところには場がない」は誤りです。一様な場の例では、$x = 0$ の面から $A_0 a^2$ が入り、$x = a$ の面から同じだけ出ていきます。

  場は面をたくさん通り抜けていますが、出入りが打ち消し合って、正味が0になっているだけです。
]

#summary[流束は「場の、面に垂直な成分 $times$ 面積」を、面全体で足し合わせた量です。\ 閉じた面では法線を外向きにとり、すべての面の流束を足して正味を数えます。]

#exercise("E2-0", [両向きに通る窓],kind:[例題])[
$z=0$ の長方形 $-1<=x<=2$、$0<=y<=1$ で、場は $bold(A)=(3,0,x)$ です。上向きを正とした流束と、上下を別々に数えて大きさを足した量を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  一様な場 $bold(A) = (2, 0, 1)$ と、1辺の長さ 3 の正方形の面を考えます（長さと場の単位は書かずに、数だけで計算します）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　面が $y z$ 平面に平行で、$hat(bold(n)) = bold(e)_x$ のときの流束を求めなさい。],
    [(2)　面が $x y$ 平面に平行で、$hat(bold(n)) = bold(e)_z$ のときの流束を求めなさい。],
    [(3)　面の法線が $hat(bold(n)) = (1, 0, 1) \/ sqrt(2)$ のときの流束を求めなさい。],
    [(4)　流束が0になる法線 $hat(bold(n))$ を1つ挙げ、そのとき面と $bold(A)$ がどういう位置関係にあるかを答えなさい。],
    [(5)　(1) の面で、法線を逆向きの $hat(bold(n)) = -bold(e)_x$ にとると、流束はいくらになりますか。(1) と比べて、符号が変わる理由を内積の式で説明しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  場 $bold(A) = (0, 0, A_0 + b z)$（$A_0$ と $b$ は正の定数）と、立方体 $0 <= x, y, z <= a$ の表面を考えます。6枚の面それぞれの流束（法線は外向き）と、正味の流束を求めなさい。

  また、正味の流束を立方体の体積で割った値を答えなさい。
]

#exercise("s2.3", [2.3])[
  場 $bold(A) = (c y, 0, 0)$（$c$ は正の定数）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面 $x = 0$ の上の正方形 $0 <= y <= a$、$0 <= z <= a$ を、$hat(bold(n)) = bold(e)_x$ の向きに通り抜ける流束を求めなさい。],
    [(2)　立方体 $0 <= x, y, z <= a$ の表面について、正味の流束を求めなさい。また、なぜその値になるのかを、$x = 0$ の面と $x = a$ の面の出入りを比べて、言葉で説明しなさい。],
  )
]

#deepdive[
  斜めに傾けた平らな面や、曲がった面の上で場が場所によって変わるときは、面を2つのパラメータで表して積分します。

  この計算は、第5節「曲がった面の面積分」で扱います。この節で場所によって変わる場を扱うのは、座標平面に平行な面だけです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  // 戻る場所は、語の途中で折り返さないように、いつも次の行に置く
  ([一様な場と平らな面の流束を、$Phi = (bold(A) dot hat(bold(n))) S$ で計算できる#linebreak()], [ステップ1〜4と定義、確認問題2.1(1)〜(4)]),
  ([法線の選び方で、流束の符号が反転する理由を説明できる#linebreak()], [「面の向きと閉じた面」の最初の段落、確認問題2.1(5)]),
  ([場所によって変わる場が平らな面を通る流束を、重積分で計算できる#linebreak()], [#study-ref("read-3")[解説例「場所によって変わる場の流束」]、確認問題2.3(1)]),
  ([閉じた面の正味の流束を、面ごとの流束の和として求められる#linebreak()], [「面の向きと閉じた面」の立方体、確認問題2.2・2.3(2)]),
)

#nextsec([第3節　発散])[
  「面の向きと閉じた面」で見た場 $bold(A) = (c x, 0, 0)$ では、立方体から出ていく正味の流束を体積で割ると $c$ になり、立方体の大きさによりませんでした。

  次の節では、この「正味の流束 $div$ 体積」を、箱を小さくした極限で、空間の各点ごとの量として定義します。それが発散です。
]
]
