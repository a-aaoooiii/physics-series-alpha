#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第8節（ステップ1・2、確認問題8.1）は、反作用の力を1周期のエネルギーの釣り合いから決め、「電荷そのものがつくる場から計算しても同じ形になることが知られている」とだけ書く。ここは、その計算を、遅延ポテンシャルを源の近くで展開して最後までやる。確認問題1.3 は、電荷の保存がローレンツゲージの条件を支えること。ここでは、保存のために遅れの1次の項が消える。

// 図1：源（大きさ a くらい）の中の点 r′ と、調べる点 r（どちらも源の中）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let P = (1.35, 0.55)
  let S = (-0.75, 0.72)
  hobby((-1.75, 0.1), (-1.05, 1.1), (0.35, 1.0), (1.75, 1.12), (2.15, 0.0), (1.05, -0.85), (-0.7, -0.75), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  arr(O, S, color: c.sub, w: 0.8pt, s: 0.4)
  arr(O, P, color: c.ink, w: 0.8pt, s: 0.4)
  line(S, P, stroke: (paint: c.blue, thickness: 0.9pt))
  circle(O, radius: 0.045, fill: c.ink, stroke: none)
  circle(S, radius: 0.055, fill: c.orange, stroke: none)
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  content((0.02, -0.12), anchor: "north", lab(size: 8pt)[O])
  content((-0.52, 0.28), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$bold(r)'$])
  content((0.82, 0.2), anchor: "north-west", lab(size: 8pt)[$bold(r)$])
  content((0.25, 0.74), anchor: "south", lab(size: 8pt, fill: c.blue)[$R$])
  content((2.35, 0.75), anchor: "west", lab(size: 8pt, fill: c.orange)[源（$rho$、$bold(J)$ のある範囲）])
  content((2.35, 0.3), anchor: "west", lab(size: 8pt)[$bold(r)'$：場をつくる側の点])
  content((2.35, -0.1), anchor: "west", lab(size: 8pt)[$bold(r)$：場を調べる点])
})

#problem([1], level: "hatten", title: [自分の出した光に、引きもどされる], fuda: "28-1, 28-2, 28-8", time: [80分], types: ([長い計算], [説明]))[
  原点 O のまわりの、大きさ $a$ くらいの範囲に、電荷密度 $rho(bold(r), t)$ と電流密度 $bold(J)(bold(r), t)$ があり、範囲の外ではどちらも0です。電荷は保存し、全電荷 $Q$ は時刻によりません。$rho$ と $bold(J)$ は角振動数 $omega$ くらいの速さで変わり、$a$ は波長 $2 pi c \/ omega$ よりずっと小さいとします。双極子モーメントを $bold(p)(t) = integral bold(r)' rho(bold(r)', t) dif V'$ とします。

  この源が、#emph[源の中とすぐまわり]（O からの距離が $a$ くらいまで）につくる場を、ローレンツゲージの遅延ポテンシャルから調べます。源の点 $bold(r)'$ から調べる点 $bold(r)$ までの距離を $R$ とします（図1）。遅れ $R \/ c$ は、源が変わるのにかかる時間よりずっと短いので、遅れた時刻の $rho$ と $bold(J)$ を $R \/ c$ についてテイラー展開できます。展開の、$(R \/ c)^n$ をふくむ項を「$n$ 次の項」と呼びます。

  #zu([1], fig1, [源の中の2点 $bold(r)'$、$bold(r)$ と、あいだの距離 $R = abs(bold(r) - bold(r)')$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi$ の1次の項が、どの点でも0になることを示し、その理由を言葉でも説明しなさい。],
    [(2)　$integral bold(J) dif V'$ を $bold(p)$ で表しなさい。それを使って、$phi$ と $bold(A)$ の奇数次の項だけがつくる電場 $bold(E)_"奇"$ を、$1 \/ c$ について最も低い次数まで求めなさい。$bold(E)_"奇"$ は、源の中の場所によってどう変わりますか。また、それと同じ次数で、奇数次の項がつくる磁場はどうなりますか。],
    [(3)　源が周期運動をするとき、偶数次の項の電場が源の電流にする仕事は、1周期で合わせて0になります（使ってよい）。$bold(E)_"奇"$ が源の電流にする仕事率の、1周期の平均を求め、遠くへ出ていく放射電力の平均と比べなさい。次に、源が質量 $m$、電荷 $q$ の1つの粒子のとき、粒子が $bold(E)_"奇"$ から受ける力を求めなさい。最後に、エネルギーの釣り合いだけから反作用の力を決める方法ではわからず、この方法でわかることを説明しなさい。],
  )
]
