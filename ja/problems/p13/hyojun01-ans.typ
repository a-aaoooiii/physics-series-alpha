#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：山といっしょに進む座標 s のエネルギー図。低い山（青の実線、U0 = 0.6 E'）と高い山（橙の破線、U0 = 1.35 E'）に、同じ E' = mu²/2 の線
#let fig-energy = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (b, e) = (1.5, 1.5)
  let hi = 1.35 * e
  let lo = 0.6 * e
  line((-3.6, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  let f(hh) = s => (s, hh * calc.pow(calc.cos(90deg * s / b), 2))
  curve(f(hi), -b, b, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(f(lo), -b, b, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-3.5, e), (3.8, e), stroke: (paint: c.purple, thickness: 0.8pt))
  content((3.85, e), anchor: "west", lab(size: 8pt, fill: c.purple)[$(1 \/ 2) m u^2$])
  // 折り返し点：hi cos²(90° s/b) = e
  let sr = b * calc.acos(calc.sqrt(e / hi)) / 90deg
  line((sr, 0), (sr, e), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((sr, e), radius: 0.06, fill: c.orange, stroke: none)
  content((sr + 0.05, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[折り返し点])
  content((0.12, hi + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[高い山])
  content((0, lo - 0.42), anchor: "center", lab(size: 8pt, fill: c.blue)[低い山])
  // 動く向き
  arr((3.4, e + 0.2), (2.4, e + 0.2), color: c.ink, w: 0.8pt)
  content((3.45, e + 0.32), anchor: "south-east", lab(size: 8pt)[来るとき：$dot(s) = -u$])
  arr((-1.9, e + 0.2), (-2.9, e + 0.2), color: c.blue, w: 0.9pt)
  content((-2.4, e + 0.32), anchor: "south", lab(size: 8pt, fill: c.blue)[こえて後ろへ])
  arr((2.0, e - 0.25), (3.0, e - 0.25), color: c.orange, w: 0.9pt)
  content((2.5, e - 0.42), anchor: "north", lab(size: 8pt, fill: c.orange)[前へもどる])
})

#solution([1], level: "hyojun", title: [進む山に押された物体], aim: [運動量もエネルギー関数も一定でない系で、2つのずらしを組にした変換から保存量を作ること。その保存量とエネルギー図で、力の細かい形を知らなくても最後の速度を決めること。], fuda: "13-2, 13-3, 7-5", back: [第2節の、時間微分の項があるときのネーターの定理、第3節のエネルギー関数、第7巻第5節のガリレイ変換])[
  #plan[
    ラグランジアンは $x$ も $t$ もじかに含むので、運動量もエネルギー関数も一定ではありません。けれども、$x$ と $t$ は $x - u t$ の組でしか現れません。時刻を $epsilon$ 進めると同時に、場所を $epsilon u$ もどせば、山と物体の位置関係は変わらないはずです。この変換から保存量を作ります。

    最後の速度は、はじめと最後で保存量を比べれば出ます。2つの候補のどちらになるかは、山が止まって見える座標 $s$ のエネルギー図で決めます。
  ]
  #solve[
    #strong[(1)]　変換を $x -> x + epsilon xi$ と書くと、$xi = dot(x) - u$、$dot(xi) = dot.double(x)$ です。$U$ をその変数で微分したものを $U'$ と書くと、$partial L \/ partial x = -U'$、$partial L \/ partial dot(x) = m dot(x)$ なので、1次の変わり方は
    $ delta L = epsilon ((partial L) / (partial x) xi + (partial L) / (partial dot(x)) dot(xi)) = epsilon (-U' (dot(x) - u) + m dot(x) dot.double(x)) $
    です。一方、$L$ の値が動きに沿って変わる割合は、$x - u t$ の時間微分が $dot(x) - u$ であることから
    $ (dif L) / (dif t) = m dot(x) dot.double(x) - U' (dot(x) - u) $
    です。2つを比べると、$delta L = epsilon dif L \/ upright(d) t$ です。ここまで運動方程式は使っていないので、どんな動きに対しても成り立ちます。

    $delta L$ が、ある量 $Lambda$ の時間微分の $epsilon$ 倍になるとき、$p xi - Lambda$ が一定です。いまは $Lambda = L$ なので
    $ p xi - L = m dot(x) (dot(x) - u) - 1 / 2 m dot(x)^2 + U = (1 / 2 m dot(x)^2 + U) - u m dot(x) $
    が一定です。エネルギー関数は $h = dot(x) p - L = (1 \/ 2) m dot(x)^2 + U$ なので、この量は $h - u p$ です。

    $h$ と $p$ は、別々には一定ではありません。$dot(p) = -U'$ は、物体が坂の上にいるあいだは0ではなく、$dot(h) = -partial L \/ partial t = -u U'$ も同じです。$dot(h) = u dot(p)$ なので、$h - u p$ の組み合わせだけが一定になります。
    #kotae[$delta L = epsilon dif L \/ upright(d) t$（$Lambda = L$）。保存量は $h - u p = (1 \/ 2) m dot(x)^2 + U - u m dot(x)$。]

    #strong[(2)]　はじめは $dot(x) = 0$ で、山の外なので $U = 0$ です。したがって $h - u p = 0$ で、この値はずっと変わりません。

    山から離れたあとも $U = 0$ です。そのときの速度を $v$ とすると
    $ 1 / 2 m v^2 - u m v = 0 quad "つまり" quad 1 / 2 m v (v - 2 u) = 0 $
    です。山の形も高さも使わずに、候補が2つにしぼれました。
    #kotae[$v = 0$ と $v = 2 u$ の2つだけ。]

    #strong[(3)]　$s = x - u t$ から $dot(s) = dot(x) - u$ です。山といっしょに進む座標系で見た運動エネルギーと、$U(s)$ の和をとると
    $ 1 / 2 m dot(s)^2 + U(s) = 1 / 2 m dot(x)^2 - u m dot(x) + 1 / 2 m u^2 + U = (h - u p) + 1 / 2 m u^2 $
    です。$h - u p = 0$ なので、この和は一定の値 $(1 \/ 2) m u^2$ です。$s$ の運動は、止まった山 $U(s)$ に向かって、速さ $u$ で右から進んでくる物体の運動と同じです。エネルギー図は図2になります。

    #zu([2], fig-energy, [山といっしょに進む座標 $s$ のエネルギー図。一定の値 $(1 \/ 2) m u^2$（紫）より低い山（青）ならこえて後ろへ抜け、高い山（橙の破線）なら折り返し点から前へもどる。])

    - $U_0 < (1 \/ 2) m u^2$ のとき：山をこえて、左へ抜けます。抜けたあとは $U = 0$ なので、$dot(s) = -u$ です。$dot(x) = dot(s) + u = 0$ で、物体は山に置いていかれて止まります。
    - $U_0 > (1 \/ 2) m u^2$ のとき：山をこえられず、折り返し点から右へもどります。山を離れると $dot(s) = +u$ で、$dot(x) = 2 u$ です。物体は、山の2倍の速さで前へはね飛ばされます。

    はね飛ばされた物体のエネルギーは、はじめの0から $(1 \/ 2) m (2 u)^2 = 2 m u^2$ に増えました。運動量の変化は $2 m u$ なので、$u$ との積はたしかに $2 m u^2$ です。

    等しくなる理由は、$h - u p$ が一定なので、$h$ の増えた分がいつも $p$ の増えた分の $u$ 倍だからです。力の言葉でも言えます。装置は物体を力 $F = dot(p)$ で押しながら、自分は速さ $u$ で進みます。装置の仕事率は $F u$ なので、与えたエネルギーは $F$ を時間で積分したもの、つまり運動量の変化の $u$ 倍です。
    #kotae[$U_0 < (1 \/ 2) m u^2$ なら最後は止まり、$U_0 > (1 \/ 2) m u^2$ なら $2 u$ ではね飛ばされる。\ 与えたエネルギーは $2 m u^2 = u times 2 m u$。$h - u p$ が一定だから。]

    #strong[(4)]　$U_0 < (1 \/ 2) m u^2$ なので、物体は山をこえ、最後は止まります。平らな頂上の上では $U = U_0$ なので、(3) の一定の和から
    $ 1 / 2 m dot(s)^2 = 1 / 2 m u^2 - 3 / 4 times 1 / 2 m u^2 = 1 / 4 times 1 / 2 m u^2 $
    です。物体は山に対して左へ動くので、$dot(s) = -u \/ 2$ です。レールに対する速度は
    $ dot(x) = dot(s) + u = 1 / 2 u $
    で、物体は、頂上に乗っているあいだだけ、山の半分の速さで前へ進みます。

    幅 $w$ の頂上を、山に対する速さ $u \/ 2$ で通りぬけるので、かかる時間は $w \/ (u \/ 2) = 2 w \/ u$ です。そのあいだに、レールの上を
    $ 1 / 2 u times (2 w) / u = w $
    だけ進みます。坂の幅は無視できるので、これが進む距離のすべてです。
    #kotae[はじめの位置から、前へちょうど $w$ だけ進んで止まる。]
  ]
  #verify(
    unit: [$u p$ は（m/s）×（kg·m/s）で kg·m²/s² = J となり、$h$ と同じ単位です。],
    limit: [山がとても低い（$U_0 -> 0$）と、頂上での速さは $dot(s) -> -u$、$dot(x) -> 0$ で、物体はほとんど動きません。$U_0$ が $(1 \/ 2) m u^2$ に近づくと、$dot(s)$ が0に近づき、物体は山の上に長くとどまって、遠くまで運ばれます。],
    number: [$m = 1$~kg、$u = 2$~m/s とすると、境目は $(1 \/ 2) m u^2 = 2$~J です。$U_0 = 1.5$~J の平らな山なら、頂上で $dot(x) = 1$~m/s、$h - u p = 0.5 + 1.5 - 2 times 1 = 0$ で、はじめの値と合います。],
  )
  #pitfall[
    #slip([エネルギー関数が一定だとして、$(1 \/ 2) m v^2 = 0$ から「最後は必ず止まる」とする], [ラグランジアンが時刻 $t$ をじかに含むので、$h$ は一定ではありません。装置が仕事をします。], [とても高い山は、進んでくる壁と同じです。壁に押された物体が、壁の後ろで止まっていることはできません。$U_0 < (1 \/ 2) m u^2$ のときは、正しい答えも $v = 0$ なので気づけません。])
    #slip([(3) で、レールから見た運動エネルギー0と $U_0$ を比べて、「どんなに低い山でも $2 u$ ではね飛ばされる」とする], [エネルギー図が使えるのは、山が止まって見える座標 $s$ です。そこでは、物体は速さ $u$ で山に向かってきます。], [$U_0 -> 0$ としても $2 u$ のままになります。山がなければ、物体は動かないはずです。])
    #slip([(4) で、頂上を通る時間を $w \/ u$ として、進む距離を $w \/ 2$ とする], [物体も前へ進むので、山に対する速さは $u$ ではなく $u \/ 2$ です。], [頂上が物体を追いこすには、山は「$w$ と、物体の進んだ距離の和」だけ進む必要があります。$w \/ u$ では $w$ しか進まず、足りません。])
  ]
  #further[
    海の波に乗るサーフボードのように、波の速さに近い速さの物体は、波の山に押されてエネルギーを受けとります。たくさんの粒子が波とエネルギーをやりとりして、波が弱まっていくしくみは、第60巻第7節「ランダウ減衰」で扱います。
  ]
]
