#import "/template/companion.typ": *

#solution([4], level: "hyojun", title: [ドーナツの表面積と体積を、皮だけから], aim: [新しい曲面の面要素を、外積から自分で導くこと。発散が1の場を選んで、体積を面積分に直すこと。], fuda: "15-4, 15-5", back: [第4節のガウスの定理、第5節の面要素と面積分])[
  #plan[
    面のかけらの面積と向きは、2つの偏微分ベクトルの外積1つで決まります。体積のほうは、ガウスの定理を逆向きに使います。発散が1の場なら、発散の体積積分が体積そのものになるので、面の上の流束を計算すれば、中をのぞかずに体積が出ます。場は、計算が短く済む $(0, 0, z)$ を選びます。
  ]
  #solve[
    #strong[(1)]　式を短くするために、面の上の点の $z$ 軸からの距離を $w = a + b cos theta$ とおきます。$a > b$ なので、いつも $w > 0$ です。$phi$、$theta$ で偏微分します（$partial w \/ partial theta = -b sin theta$）。
    $ bold(r)_phi &= (-w sin phi, w cos phi, 0) \
      bold(r)_theta &= (-b sin theta cos phi, -b sin theta sin phi, b cos theta) $
    外積を成分ごとに計算します。
    - $x$ 成分：$(w cos phi)(b cos theta) - 0 = b w cos theta cos phi$
    - $y$ 成分：$0 - (-w sin phi)(b cos theta) = b w cos theta sin phi$
    - $z$ 成分：$(-w sin phi)(-b sin theta sin phi) - (w cos phi)(-b sin theta cos phi) = b w sin theta$
    $z$ 成分では $sin^2 phi + cos^2 phi = 1$ を使いました。まとめると
    $ bold(r)_phi times bold(r)_theta = b w thin (cos theta cos phi, cos theta sin phi, sin theta) $
    です。かっこの中のベクトルの大きさは、$cos^2 theta + sin^2 theta = 1$ から1です。向きは、断面の円の中心から面の上の点へ向かう向きなので、外向きです。これが $hat(bold(n))$ で、面要素は $b w$ に $dif theta dif phi$ をかけたものです。

    表面積は、面要素を足し合わせて求めます。$cos theta$ を1周で積分すると0です。
    $ S = integral_0^(2 pi) integral_0^(2 pi) b (a + b cos theta) dif theta dif phi = 2 pi b dot 2 pi a = 4 pi^2 a b $
    #kotae[$dif S = b (a + b cos theta) dif theta dif phi$、$hat(bold(n)) = (cos theta cos phi, cos theta sin phi, sin theta)$。\ 表面積は $4 pi^2 a b$。]

    #strong[(2)]　$bold(A) = (0, 0, z)$ を選びます。$op("div") bold(A) = 1$ で、どこでもなめらかなので、ガウスの定理から、体積 $V$ は、ドーナツの面を外向きに通る流束に等しくなります。
    $ V = integral_V 1 dif V = integral.surf_S (bold(A) dot hat(bold(n))) dif S $

    面の上では $z = b sin theta$ です。$bold(A)$ は $z$ 成分しかもたないので、$bold(A) dot (bold(r)_phi times bold(r)_theta)$ は、$z$ 成分どうしの積です。
    $ b sin theta dot b w sin theta = b^2 (a + b cos theta) sin^2 theta = a b^2 sin^2 theta + b^3 sin^2 theta cos theta $
    $theta$ で1周ぶん積分します。$sin^2 theta = (1 - cos 2 theta) \/ 2$ なので、1つ目の項の積分は $a b^2 pi$ です。2つ目は、$sin^2 theta cos theta$ が $sin^3 theta \/ 3$ の微分なので、1周では0です。最後に $phi$ の積分で $2 pi$ をかけます。
    $ V = 2 pi dot pi a b^2 = 2 pi^2 a b^2 $
    #kotae[$bold(A) = (0, 0, z)$ を選ぶと、$V = 2 pi^2 a b^2$。]

    ほかの場でも、発散が1なら同じ値になります。たとえば $bold(A) = bold(r) \/ 3$ でもかまいませんが、3つの成分が残るので、計算は少し長くなります。

    #strong[(3)]　高さ $z$（$-b <= z <= b$）の平面で切ると、断面の円の中心から左右に $sqrt(b^2 - z^2)$ ずつのところが端になります。だから切り口は、内側の半径 $a - sqrt(b^2 - z^2)$、外側の半径 $a + sqrt(b^2 - z^2)$ の輪です。$k = sqrt(b^2 - z^2)$ とおくと、面積は
    $ pi (a + k)^2 - pi (a - k)^2 = 4 pi a k = 4 pi a sqrt(b^2 - z^2) $
    です。これに厚さ $dif z$ をかけて足します。$integral_(-b)^b sqrt(b^2 - z^2) dif z$ は、半径 $b$ の半円の面積 $pi b^2 \/ 2$ です。
    $ V = 4 pi a integral_(-b)^b sqrt(b^2 - z^2) dif z = 4 pi a dot (pi b^2) / 2 = 2 pi^2 a b^2 $
    #kotae[切り口は面積 $4 pi a sqrt(b^2 - z^2)$ の輪。足すと $2 pi^2 a b^2$ で、(2) と一致する。]

    #strong[(4)]　(1) の面要素を、$theta$ の範囲を分けて積分します。外側の半分は $-pi \/ 2 < theta < pi \/ 2$ です。
    $ S_"外" = 2 pi integral_(-pi \/ 2)^(pi \/ 2) b (a + b cos theta) dif theta = 2 pi b (pi a + 2 b) $
    内側の半分は、$cos theta$ の積分が $-2$ になります。
    $ S_"内" = 2 pi integral_(pi \/ 2)^(3 pi \/ 2) b (a + b cos theta) dif theta = 2 pi b (pi a - 2 b) $
    $a = 2 b$ では、どちらも $4 pi b^2$ でくくれます。
    $ S_"外" / S_"内" = (2 pi b + 2 b) / (2 pi b - 2 b) = (pi + 1) / (pi - 1) approx 1.93 $

    全体の表面積は $4 pi^2 a b = 2 pi b times 2 pi a$ です。円周 $2 pi b$ の円を、長さ $2 pi a$ だけまっすぐ動かした筒の側面積と同じです。$2 pi a$ は、断面の円の中心が1周でたどる長さです。

    理由は、面を細い輪に分けるとわかります。角 $theta$ のところの幅 $b dif theta$ の輪は、長さが $2 pi (a + b cos theta)$ です。円の反対側、$theta + pi$ のところの輪は、長さが $2 pi (a - b cos theta)$ です。中心のたどる長さ $2 pi a$ と比べて、一方が長い分だけ、もう一方が短くなっています。2本ずつ組にすると、平均の長さは、いつも $2 pi a$ です。
    #kotae[外側 $2 pi b (pi a + 2 b)$、内側 $2 pi b (pi a - 2 b)$、$a = 2 b$ で約 1.93 倍。\ 全体は長さ $2 pi a$ の筒と同じ。円の反対側の輪どうしで、長い分と短い分が打ち消し合う。]
  ]
  #verify(
    unit: [$a$、$b$ は長さなので、$a b$ は m²、$a b^2$ は m³ です。],
    limit: [$b$ が $a$ よりずっと小さいと、細い棒を曲げて輪にした形になります。長さ $2 pi a$、断面積 $pi b^2$ の棒の体積は $2 pi^2 a b^2$、側面積は $2 pi b times 2 pi a$ で、どちらも合います。],
    number: [$a = 2 b$ のドーナツは、外側の半径 $3 b$、内側の半径 $b$、高さ $2 b$ の、角ばった輪の中にちょうど収まります。その体積は $pi (9 b^2 - b^2) times 2 b approx 50 b^3$ です。ドーナツは $4 pi^2 b^3 approx 39 b^3$ で、それより小さく、もっともらしい大きさです。],
  )
  #pitfall[
    #slip([$dif S = a b dif theta dif phi$ とする（輪の長さを、どこでも $2 pi a$ とする）], [$phi$ を動かしたときに点が進む長さは、中心ではなく、その点の $z$ 軸からの距離 $a + b cos theta$ に比例します。], [表面積は同じ $4 pi^2 a b$ になるので、(1) では気づけません。(4) で、外側と内側の面積が等しくなってしまいます。])
    #slip([球座標のつもりで、$theta$ を0から $pi$ までにする], [ここでの $theta$ は断面の円を1周する角です。0から $pi$ では、上半分しか足していません。], [表面積も体積も、半分になります。細い棒を輪にした形（$b$ が小さいとき）と比べると、合わないことがわかります。])
    #slip([外積の順を逆にして、$bold(r)_theta times bold(r)_phi$ で (2) を計算する], [法線が内側を向くので、流束は「入ってくる量」になります。], [体積が $-2 pi^2 a b^2$ と負になります。])
  ]
  #further[
    断面が円でなくても、軸を横切らない図形を1周させた立体の体積は、（断面積）×（断面の重心がたどる長さ）になります。軸からの距離 $s$ のところの細い輪の体積 $2 pi s dif S$ を断面で足すと、$2 pi$ ×（$s$ の平均）×（断面積）になり、$s$ の平均が、軸から重心までの距離だからです。
  ]
]
