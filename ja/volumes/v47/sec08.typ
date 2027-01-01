#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.2：半径 a の球面（断面の円）と、点 P で接する直線。P からの距離 s が同じ点を、接する直線の上（青）と、
// 面に沿った長さ（橙）で 0.62 ごとにとり、点線で結ぶ。P の近くでは、ずれは s²/(2a) の大きさで小さい。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.2
  arc((0, 0), start: 15deg, stop: 165deg, radius: a, anchor: "origin", stroke: 1pt + c.ink)
  line((-2.6, a), (2.6, a), stroke: 0.9pt + c.blue)
  for k in (-3, -2, -1, 1, 2, 3) {
    let s = k * 0.62
    let T = (s, a)
    let S = (a * calc.sin(s / a * 1rad), a * calc.cos(s / a * 1rad))
    line(T, S, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle(T, radius: 0.05, fill: c.blue, stroke: none)
    circle(S, radius: 0.05, fill: c.orange, stroke: none)
  }
  circle((0, a), radius: 0.06, fill: c.ink, stroke: none)
  content((0, a + 0.12), anchor: "south", lab(size: 8pt)[P])
  content((2.65, a), anchor: "west", lab(size: 7.5pt, fill: c.blue)[接する直線の上の目盛り])
  content((2.05, 1.05), anchor: "west", lab(size: 7.5pt, fill: c.orange)[面に沿った長さの目盛り])
  content((0, 1.0), anchor: "center", lab(size: 7.5pt, fill: c.sub)[ずれは$s^2 slash (2 a)$の大きさ])
  content((-2.3, 0.75), anchor: "east", lab(size: 7.5pt)[球面（半径$a$）])
})

// 図8.1：トーラス（中心の円の半径 c = 2b、管の半径 b）を、軸を含む平面で切った断面。
// 外側の半分（青）は K > 0、内側の半分（橙）は K < 0、上と下（緑の点）で K = 0。値は K b² = cos v/(2 + cos v)。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.8
  let cc = 1.6
  line((0, -1.25), (0, 1.25), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dash-dotted"))
  content((0, 1.3), anchor: "south", lab(size: 7.5pt, fill: c.sub)[軸])
  for sgn in (1, -1) {
    let x0 = sgn * cc
    arc((x0, 0), start: -90deg, stop: 90deg, radius: b, anchor: "origin", stroke: 1.6pt + (if sgn == 1 { c.blue } else { c.orange }))
    arc((x0, 0), start: 90deg, stop: 270deg, radius: b, anchor: "origin", stroke: 1.6pt + (if sgn == 1 { c.orange } else { c.blue }))
    circle((x0, b), radius: 0.06, fill: c.green, stroke: none)
    circle((x0, -b), radius: 0.06, fill: c.green, stroke: none)
    circle((x0, 0), radius: 0.03, fill: c.sub, stroke: none)
  }
  line((cc, 0), (cc + b * calc.cos(35deg), b * calc.sin(35deg)), stroke: 0.5pt + c.sub)
  line((cc, 0), (cc + b, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((cc, 0), start: 0deg, stop: 35deg, radius: 0.32, anchor: "origin", stroke: 0.4pt + c.sub)
  content((cc + 0.46, 0.16), anchor: "west", lab(size: 7.5pt)[$v$])
  content((cc + 0.5 * b * calc.cos(35deg) - 0.05, 0.5 * b * calc.sin(35deg) + 0.07), anchor: "south-east", lab(size: 7.5pt)[$b$])
  line((0, -0.95), (cc, -0.95), stroke: 0.5pt + c.sub, mark: (start: ">", end: ">", fill: c.sub, scale: 0.4))
  content((cc / 2, -1.0), anchor: "north", lab(size: 7.5pt)[$c$])
  content((cc + b + 0.12, 0.3), anchor: "west", lab(size: 7.5pt, fill: c.blue)[外側$K > 0$（$K b^2 = 1 slash 3$）])
  content((cc + b + 0.12, -0.3), anchor: "west", lab(size: 7.5pt, fill: c.orange)[内側$K < 0$（$K b^2 = -1$）])
  content((cc + 0.1, b + 0.1), anchor: "south-west", lab(size: 7.5pt, fill: c.green)[$K = 0$])
})

#opener(no: 8, title: [リッチテンソル], subtitle: [曲率を縮約し、保存則の形を見つける])

#goals(time: [90〜110~分],
  [曲率テンソルを縮約して#strong[リッチテンソル]と#strong[スカラー曲率]を作り、球面とトーラスで計算できる],
  [#strong[局所的に平らな座標]を作り、曲率テンソルの対称性を導ける],
  [#strong[ビアンキの恒等式]を導き、縮約して、共変発散が0になるテンソルを作れる],
)

#prereq[#box[第4節]（共変微分、クリストッフェル記号と計量）、#box[第5節]（共変発散）、#box[第7節]（リーマン曲率テンソル、ガウス曲率）、#box[第13巻]#sym.wj;#box[第4節]（多変数のテイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第7節]の曲率テンソル$R^i""_(j k l)$は4~つの添字をもち、成分がたくさんあります（4~次元では独立なものが20~個。#box[第7節]の深追い注意）。

上の添字と下の添字を1~組そろえて足す（縮約する）と、2~つの添字のテンソルと、1~つの数ができ、扱いやすくなります。

また、曲率テンソルの共変微分には、どんな計量でもいつも成り立つ関係があります。それを縮約すると、共変発散が0のテンソルができます。

発散が0の形は、#box[第5節]で見たように、何かが湧き出しも消えもしない保存則の形です。

#recall(src: [#box[第13巻]#sym.wj;#box[第4節]、#box[第4・5・7節]])[
  - 多変数のテイラー展開（#box[第13巻]#sym.wj;#box[第4節]）：点$x^k = 0$のまわりで、次のように展開できます。
    $ f(x) = f(0) + x^k partial_k f(0) + 1 / 2 x^k x^l partial_k partial_l f(0) + dots.c $
  - クリストッフェル記号と計量（#box[第4節]）：$Gamma^l_(i j) = (1 slash 2) g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j))$です。最初の添字を下げた$Gamma_(l k i) = g_(l m) Gamma^m_(k i)$で、#h(1.2pt)$partial_k g_(i j) = Gamma_(j k i) + Gamma_(i k j)$です。
  - 共変発散（#box[第5節]）：$nabla_i V^i = (1 slash sqrt(abs(g))) partial_i (sqrt(abs(g)) V^i)$です。発散が0なら、閉じた面を通って出ていく量は0です。
  - 曲率（#box[第7節]）：$R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j)$です。$R_(i j k l) = g_(i m) R^m""_(j k l)$は、$k$、$l$の入れかえでも、$i$、$j$の入れかえでも符号が変わります。2~次元のガウス曲率は$K = R_(1 2 1 2) slash g$です。球面では$R^theta""_(phi theta phi) = sin^2 theta$、$R^phi""_(theta phi theta) = 1$です。
]

#part[曲率を縮約する]

#step(1, [球面で縮約する])[
  $R^i""_(j k l)$の上の添字$i$と、3~つめの添字$k$をそろえて足すと、2~つの添字の量$R^i""_(j i l)$ができます。

  球面で計算します。$R^theta""_(theta theta theta)$は後ろの2~つが同じなので0で
  $ R^i""_(theta i theta) = R^theta""_(theta theta theta) + R^phi""_(theta phi theta) = 0 + 1 = 1, quad R^i""_(phi i phi) = R^theta""_(phi theta phi) + R^phi""_(phi phi phi) = sin^2 theta $
  です。$R^theta""_(theta theta phi) = g^(theta theta) R_(theta theta theta phi)$は前の2~つが同じなので0、$R^phi""_(theta phi phi)$は後ろの2~つが同じなので0で、$R^i""_(theta i phi) = 0$です。$g_(theta theta) = a^2$、$g_(phi phi) = a^2 sin^2 theta$とくらべると、どの成分も計量の$1 slash a^2$~倍です。
]

#definition(title: [定義　リッチテンソルとスカラー曲率])[
  曲率テンソルを縮約した
  $ R_(j l) = R^i""_(j i l) $
  を#strong[リッチテンソル]（Ricci tensor）、さらに計量で縮約した数$R = g^(j l) R_(j l)$を#strong[スカラー曲率]（scalar curvature）と呼びます。

  半径$a$の球面では、$R_(j l) = g_(j l) slash a^2$、$R = 2 slash a^2$です。
]

#step(2, [2~次元の面では、ガウス曲率で決まる])[
  2~次元では、0でない成分は$R_(1 2 1 2) = K g$とその符号違いだけでした。式
  $ R_(i j k l) = K (g_(i k) g_(j l) - g_(i l) g_(j k)) $
  は、前の2~つの添字を入れかえても、後ろの2~つを入れかえても符号が変わります。$R_(1 2 1 2) = K (g_(1 1) g_(2 2) - g_(1 2)^2) = K g$なので、すべての成分を正しく表します。

  縮約すると、$g^(i m) g_(m i) = 2$、$g^(i m) g_(m l) = delta^i_l$なので
  $ R_(j l) = g^(i m) R_(m j i l) = K (g^(i m) g_(m i) g_(j l) - g^(i m) g_(m l) g_(j i)) = K (2 g_(j l) - g_(j l)) = K g_(j l) $
  です。さらに$R = g^(j l) K g_(j l) = 2 K$です。2~次元では、リッチテンソルもスカラー曲率も、ガウス曲率1~つで決まります。
]

#example("read-8",split:false,title: [トーラスの曲率])[
  中心の円の半径が$c$、管の半径が$b$（$c > b$）のトーラスは、軸のまわりの角$u$と管のまわりの角$v$で$dif s^2 = (c + b cos v)^2 dif u^2 + b^2 dif v^2$と書けます（#box[第3節]の確認問題3.3(1)の$R$を$c$と書いたもの。図8.1）。#box[第4節]の定理の式で、0でないクリストッフェル記号は
  $ Gamma^u_(u v) = Gamma^u_(v u) = -(b sin v) / (c + b cos v), quad Gamma^v_(u u) = ((c + b cos v) sin v) / b $
  です。定義で$i = u$、$j = v$、$k = u$、$l = v$とおくと、第1~項と第3~項は0（$Gamma^u_(v v) = 0$、$Gamma^m_(v v) = 0$）で
  $ R^u""_(v u v) = -partial_v Gamma^u_(u v) - Gamma^u_(v u) Gamma^u_(u v) = (b (c cos v + b)) / (c + b cos v)^2 - (b^2 sin^2 v) / (c + b cos v)^2 = (b cos v) / (c + b cos v) $
  です（分子は$b c cos v + b^2 cos^2 v$）。$R_(u v u v) = g_(u u) R^u""_(v u v)$、$g = b^2 (c + b cos v)^2$なので
  $ K = (cos v) / (b (c + b cos v)), quad R_(j l) = K g_(j l), quad R = 2 K $
  です。外側（$v = 0$）では正、内側（$v = pi$）では負、上と下（$v = plus.minus pi slash 2$）では0です。$c = 2 b$なら、外側で$K = 1 slash (3 b^2)$、内側で$K = -1 slash b^2$です。
]

#zu("8.1", fig81, [トーラス（$c = 2 b$）を、軸を含む平面で切った断面。外側の半分（青）はガウス曲率が正で球面のように曲がり、内側の半分（橙）は負で、くらのように曲がる。上と下（緑の点）では0。])

#part[局所的に平らな座標]

#step(3, [クリストッフェル記号を、1~点で0にする])[
  点Pを$x^i = 0$とし、新しい座標を
  $ x'^i = x^i + 1 / 2 Gamma^i_(j k) x^j x^k $
  で決めます（$Gamma$はPでの値）。逆に解くと、2~次までで$x^i = x'^i - (1 slash 2) Gamma^i_(j k) x'^j x'^k$です。新しい計量は$g'_(a b) = (partial x^i slash partial x'^a)(partial x^j slash partial x'^b) g_(i j)$で、Pの近くでは、#h(1.2pt)$partial x^i slash partial x'^a = delta^i_a - Gamma^i_(a k) x'^k$、$g_(i j) (x) = g_(i j) + x'^k partial_k g_(i j)$を入れて、1~次まで
  $ g'_(a b) = g_(a b) + x'^k (partial_k g_(a b) - g_(i b) Gamma^i_(a k) - g_(a j) Gamma^j_(b k)) $
  です。かっこの中は、$Gamma$の対称性から$partial_k g_(a b) - Gamma_(b k a) - Gamma_(a k b)$で、思い出そうの式から0です。新しい座標では、計量の1~階微分がPで0なので、#box[第4節]の定理から、Pでの$Gamma'$はすべて0です。

  さらに座標を1~次式で取りかえれば、1~階微分を0のまま、Pで$g'_(a b) = delta_(a b)$にもできます。
]

#definition(title: [定義　局所的に平らな座標])[
  点Pで、計量が$g_(i j) = delta_(i j)$（時空では$eta_(mu nu)$）、その1~階微分がすべて0、したがってクリストッフェル記号がすべて0になる座標を、Pの#strong[局所的に平らな座標]（locally flat coordinates）と呼びます。

  どの点でも、ステップ3の方法で作れます。計量の2~階微分は、一般には0にできません。
]

#zu("8.2", fig82, [球面（断面）と、点Pで接する直線。Pからの距離$s$が同じ点を、接する直線の上（青）と、面に沿った長さ（橙）でとる。Pの近くでは、ずれは距離の2~乗の大きさしかない。局所的に平らな座標は、Pで接する平面の直交座標のようなもの。])

#step(4, [曲率テンソルの対称性])[
  Pの局所的に平らな座標では$Gamma = 0$なので、曲率テンソルは微分の項だけになります。思い出そうの式を微分すると、計量の1~階微分も0なので$g^(i m)$の微分の項は消え、#h(1.2pt)$partial_k Gamma^i_(l j) = (1 slash 2) g^(i m) (partial_k partial_l g_(j m) + partial_k partial_j g_(l m) - partial_k partial_m g_(l j))$です。

  $l$と$k$を入れかえたものを引き、上の添字を計量で下げると、#h(1.2pt)$partial_k partial_l g_(j i)$の項は消えて
  $ R_(i j k l) = 1 / 2 (partial_j partial_k g_(i l) + partial_i partial_l g_(j k) - partial_i partial_k g_(j l) - partial_j partial_l g_(i k)) $
  です。この形を見ると、$i$、$j$を入れかえても、$k$、$l$を入れかえても符号が変わり、組$(i, j)$と組$(k, l)$を入れかえても同じです。

  $j$、$k$、$l$を順に回した3~つの和$R_(i j k l) + R_(i k l j) + R_(i l j k)$は、12~個の項が2~つずつ打ち消して0です。どれもテンソルの式なので、Pの座標で成り立てば、どの座標でも成り立ちます。組の入れかえを使うと、リッチテンソルは対称です。
  $ R_(l j) = g^(i m) R_(m l i j) = g^(i m) R_(i j m l) = R_(j l) $
  （2~つめの等号は組の入れかえ、3~つめは和の文字$i$と$m$の名前の取りかえと$g^(i m) = g^(m i)$）
]

#theorem(title: [定理　曲率テンソルの対称性])[
  $ R_(i j k l) = -R_(j i k l) = -R_(i j l k) = R_(k l i j), quad R_(i j k l) + R_(i k l j) + R_(i l j k) = 0 $
  リッチテンソルは対称（$R_(j l) = R_(l j)$）です。
]

#part[ビアンキの恒等式]

#step(5, [共変微分を回して足す])[
  Pの局所的に平らな座標では$Gamma = 0$なので、共変微分はふつうの微分で、#h(1.2pt)$partial_m (Gamma Gamma)$の項もPでは0です。したがって
  $ nabla_m R^i""_(j k l) = partial_m partial_k Gamma^i_(l j) - partial_m partial_l Gamma^i_(k j) $
  です。添字$m$、$k$、$l$を順に回した3~つを足すと
  $ (partial_m partial_k Gamma^i_(l j) - partial_m partial_l Gamma^i_(k j)) + (partial_k partial_l Gamma^i_(m j) - partial_k partial_m Gamma^i_(l j)) + (partial_l partial_m Gamma^i_(k j) - partial_l partial_k Gamma^i_(m j)) = 0 $
  で、偏微分の順番は入れかえられるので、6~つの項は2~つずつ打ち消します。テンソルの式なので、どの座標でも成り立ちます。
]

#theorem(title: [定理　ビアンキの恒等式])[
  どんな計量でも、曲率テンソルは次の式を満たします。これを#strong[ビアンキの恒等式]（Bianchi identity）と呼びます。
  $ nabla_m R^i""_(j k l) + nabla_k R^i""_(j l m) + nabla_l R^i""_(j m k) = 0 $
]

#step(6, [2~回縮約する])[
  ビアンキの恒等式で$k = i$として足します。$R^i""_(j i l) = R_(j l)$、$R^i""_(j m i) = -R^i""_(j i m) = -R_(j m)$なので
  $ nabla_m R_(j l) + nabla_i R^i""_(j l m) - nabla_l R_(j m) = 0 $
  です。$g^(j l)$をかけて$j$、$l$について足します。$g^(j l)$は共変微分を通りぬけます（$g^(i j) g_(j k) = delta^i_k$を共変微分すると、$delta^i_k$の共変微分も、#box[第4節]の$g_(j k)$の共変微分も0なので$(nabla_m g^(i j)) g_(j k) = 0$で、#h(1.2pt)$nabla_m g^(i j) = 0$です）。

  $g^(j l) R_(j l) = R$、$g^(j l) R_(j m) = R^l""_m$で、まんなかの項は、定理（曲率テンソルの対称性）から$g^(j l) R^i""_(j l m) = -R^i""_m$になります（確認問題8.3(1)）。
  $ nabla_m R - nabla_i R^i""_m - nabla_l R^l""_m = nabla_m R - 2 nabla_i R^i""_m = 0 $
  です。#h(1.2pt)$nabla_m R = nabla_i (delta^i_m R)$と書いて2で割り、$g^(m j)$をかけて添字を上げると、次の定理になります。
]

#theorem(title: [定理　縮約したビアンキの恒等式])[
  $ nabla_i (R^(i j) - 1 / 2 g^(i j) R) = 0 $
  どんな計量でも、テンソル$R^(i j) - (1 slash 2) g^(i j) R$の共変発散は0です。
]

#readeq[
  - #strong[保存則の形]：ベクトルの場なら、共変発散が0の式は、#box[第5節]のガウスの定理で、閉じた面を通って出ていく量が0という形に書けます。2~つの添字のテンソルでは$Gamma$の項が残り、そのままでは面の積分の形になりませんが、各点の局所的に平らな座標では、ふつうの発散が0の式になります。
  - #strong[2~次元では0]：$R^(i j) = K g^(i j)$、$R = 2 K$なので、$R^(i j) - (1 slash 2) g^(i j) R = 0$で、何も言っていません。3~次元以上で中身のある式になります。
  - #strong[定数の足し算]：$nabla g = 0$なので、定数$Lambda$について$Lambda g^(i j)$を足しても、発散は0のままです（確認問題8.3(3)）。
]

#stuck[
  #qa(
    [Pでクリストッフェル記号を0にできるのに、なぜ曲率テンソルは0にできないのですか。],
    [ステップ3でそろえたのは、計量の1~階微分までです。曲率テンソルは計量の2~階微分からできるテンソルなので、ある座標で0でなければ、どの座標でも0になりません。球面のPのまわりの円周が$2 pi rho$より短いことは、座標をどう選んでも変わりません。],
  )
]

#misread[
  「リッチテンソルが0なら、空間は平ら（曲率テンソルも0）」は、いつも正しいわけではありません。

  2~次元では$R_(j l) = K g_(j l)$なので正しいのですが、4~次元では、曲率テンソルの独立な成分が20~個、リッチテンソルが10~個で、リッチテンソルが0でも、曲率テンソルが0とは限りません。
]

#summary[曲率を縮約したリッチテンソルとスカラー曲率は、2~次元では$K g_(j l)$と$2 K$です。\ 局所的に平らな座標から、曲率の対称性と、発散が0のテンソルが導けます。]

#exercise("E8-0", [スカラー曲率が消える点],kind:[例題])[
3~次元の空間のある点で計量は単位行列です。$R_(1 2 1 2)=2,R_(1 3 1 3)=-3,R_(2 3 2 3)=1$とします。リッチテンソルの対角成分とスカラー曲率を求め、この点の曲率テンソルが0かどうか答えてください。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  2~次元の面の、リッチテンソルとスカラー曲率を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$R_(i j k l) = K (g_(i k) g_(j l) - g_(i l) g_(j k))$で、$R_(2 1 1 2) = -K g$を確かめなさい。],
    [(2)　上半平面$y>0$の計量$g_(i j)=delta_(i j) slash y^2$と$K=-1$を使って、$R_(j l)$と$R$を求めなさい。],
    [(3)　トーラス$dif s^2=(c+b cos v)^2 dif u^2+b^2 dif v^2$で、$c>b>0$、両角の周期は$2 pi$、$K=cos v slash (b(c+b cos v))$です。面積要素$sqrt(g) thin dif u dif v$を使い、トーラス全体の$integral K dif A$が0になることを示しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  局所的に平らな座標を作ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面の極座標の点$(r, phi) = (r_0, 0)$で、$x^1 = r - r_0$、$x^2 = phi$として、この点での$Gamma$を使い$x'^i=x^i+Gamma^i_(j k) x^j x^k slash 2$で定めた座標$x'^1$、$x'^2$を求め、$X = r cos phi - r_0$、$Y = r sin phi$と2~次までくらべなさい。],
    [(2)　半径$a$の球面の赤道の点$(theta, phi) = (pi slash 2, 0)$では、$theta$、$phi$のままでクリストッフェル記号がすべて0になることを確かめなさい。],
    [(3)　(2)の点で、計量の2~階微分から$R_(theta phi theta phi)$を求め、球面の$K=1 slash a^2$から求めた値と一致することを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  ビアンキの恒等式の縮約を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R^i""_m = g^(i j) R_(j m)$とします。定理（曲率テンソルの対称性）を使って、$g^(j l) R^i""_(j l m) = -R^i""_m$を示しなさい。],
    [(2)　半径$a$の3~次元の球面の$R_(i j k l) = (g_(i k) g_(j l) - g_(i l) g_(j k)) slash a^2$から、$R_(j l)$、$R$、$R^(i j) - (1 slash 2) g^(i j) R$を求め、発散が0になることを確かめなさい。],
    [(3)　定数$Lambda$について、#h(1.2pt)$nabla_i (R^(i j) - (1 slash 2) g^(i j) R + Lambda g^(i j)) = 0$を示しなさい。],
  )
]

#deepdive[
  局所的に平らな座標は、時空では局所慣性系にあたります（#box[第48巻]#sym.wj;#box[第1節]「等価原理」）。$R^(i j) - (1 slash 2) g^(i j) R$は、#box[第49巻]#sym.wj;#box[第2節]「アインシュタイン方程式」で、物質のエネルギー運動量テンソルと結びつけられます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([リッチテンソルとスカラー曲率を作り、球面とトーラスで計算できる], [ステップ1・2、定義（リッチテンソルとスカラー曲率）、#study-ref("read-8")[解説例「トーラスの曲率」]、図8.1、よくある誤解、確認問題8.1]),
  ([局所的に平らな座標を作り、曲率テンソルの対称性を導ける], [ステップ3・4、定義（局所的に平らな座標）、図8.2、定理（曲率テンソルの対称性）、手が止まりやすいところ、確認問題8.2]),
  ([ビアンキの恒等式を導き、縮約して、共変発散が0のテンソルを作れる], [ステップ5・6、定理（ビアンキの恒等式）、定理（縮約したビアンキの恒等式）、式を読む、確認問題8.3]),
)

#nextsec([第48巻　一般相対論Ⅰ])[
  「十分に狭い範囲では、重力は加速度と区別できない」という等価原理から、重力を時空の曲がりとして捉え直します。

  この巻の計量・測地線・曲率を、4~次元の時空で使い、自由落下する物体の世界線が時空の測地線になることを導きます。
]
]
