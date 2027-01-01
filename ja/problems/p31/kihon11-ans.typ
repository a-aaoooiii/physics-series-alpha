#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：光の塊の電場。S では長さ L、S′（β = 0.80、D = 1/3）では長さ 3L・振れ幅 1/3・波長 3倍。山の数はどちらも6
#let fig-k11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let wave(x0, y0, len, amp, col) = {
    line((x0 - 0.4, y0), (x0 + len + 0.5, y0), stroke: st)
    line(..range(241).map(i => {
      let s = i / 240
      (x0 + len * s, y0 + amp * calc.sin(s * 6 * 360deg))
    }), stroke: (paint: col, thickness: 1.2pt))
    for xx in (x0, x0 + len) { line((xx, y0 - 0.95), (xx, y0 + 0.95), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  }
  wave(0, 0, 3.0, 0.8, c.blue)
  wave(0, -2.6, 9.0, 0.8 / 3, c.orange)
  content((-0.55, 0), anchor: "east", lab(size: 8.5pt)[S])
  content((-0.55, -2.6), anchor: "east", lab(size: 8.5pt)[S′])
  arr((3.6, 0), (4.4, 0), color: c.purple, w: 1.3pt)
  content((4.5, 0), anchor: "west", lab(size: 8pt, fill: c.purple)[光の進む向き])
  line((0, -1.15), (3.0, -1.15), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((3.12, -1.15), anchor: "west", lab(size: 8pt, fill: c.sub)[$L = 0.30$~mm])
  line((0, -3.75), (9.0, -3.75), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((4.5, -3.82), anchor: "north", lab(size: 8pt, fill: c.sub)[$L' = 3 L = 0.90$~mm])
})

#solution([11], level: "kihon", title: [光の塊を追いかける：エネルギーと振動数], aim: [密度の変わり方と長さの変わり方を合わせて、塊全体のエネルギーが振動数と並んで変わることを導くこと。], fuda: "31-5, 31-9, 29-7", back: [第31巻第9節の電磁場のエネルギー運動量テンソル、第29巻第7節の相対論的ドップラー効果])[
  #plan[$W = u L cal(A)$ の、$u$ と $L$ の変わり方を別々に求めて、かけ合わせます。$u$ は $T^(0 0)$ なので変換の式から、$L$ は山の数と波長の積なので振動数の変わり方から求まります。]
  #solve[
    #strong[(1)]　3つの成分がどれも $u$ なので、かっこの中は $u (1 - 2 beta + beta^2) = u (1 - beta)^2$ です。$gamma^2 = 1 \/ ((1 - beta)(1 + beta))$ をかけると
    $ u' = (1 - beta)^2 / ((1 - beta)(1 + beta)) u = (1 - beta) / (1 + beta) u = D^2 u $
    です。$beta = 0.80$ では $D^2 = 0.20 \/ 1.80 = 1 \/ 9$ です。
    #kotae[$u' = D^2 u$。$beta = 0.80$ では $1 \/ 9$ 倍。]

    #strong[(2)]　塊の中の山の数は $L \/ lambda = L f \/ c$ です。これがどの系でも同じなので、$L' f' = L f$ です。$f' = D f$ から
    $ L' = f / f' L = L / D $
    です。光を追いかける系（$beta > 0$、$D < 1$）では、振動数が下がって波長がのびるので、同じ数の山を含む塊も長くなります。エネルギーは
    $ W' = u' L' cal(A) = D^2 u times L / D times cal(A) = D W $
    です。$W$ も $f$ も $D$ 倍になるので、$W' \/ f' = W \/ f$ で、比はどの系でも同じです。

    $beta = 0.80$ では $D = 1 \/ 3$ です。エネルギーは3分の1、長さと波長は3倍になります（図1）。山の数は、S では 0.30 mm を 0.60 μm で割って500、S′ では 0.90 mm を 1.8 μm で割って500で、同じです。
    #zu([1], fig-k11, [同じ光の塊の電場を、S と S′（$beta = 0.80$）で描いた。山の数は6つに減らしてある。電場の振れ幅は $D = 1 \/ 3$ 倍、エネルギー密度はその2乗の $1 \/ 9$ 倍。])
    #kotae[$L' = L \/ D$、$W' = D W$ なので、$W' \/ f' = W \/ f$。\ $beta = 0.80$ では $W' = 1.0$~mJ、$L' = 0.90$~mm、波長 1.8 μm、山の数は500のまま。]

    #strong[(3)]　光子の数を $N$ とすると、塊のエネルギーは $W = N h f$、つまり $N = W \/ (h f)$ です。(2) から $W \/ f$ はどの系でも同じで、$h$ は定数なので、$N$ もどの系でも同じ値になります。数えた個数が、見る人によって変わらないことと合います。

    (2) では、光子を使わず、電磁場の式だけから $W \/ f$ が変わらないことを出しました。もし $W$ が $D^2$ 倍に変わるのだったら、「1個のエネルギーは $h f$」と「個数は同じ」は両立しませんでした。

    最後に、4元ベクトルとしての変換を確かめます。$x$ の向きに動く系では、時間成分も空間成分も
    $ gamma (W / c - beta W / c) = gamma (1 - beta) W / c = D W / c $
    です。S′ でのエネルギーは $W' = D W$、運動量は $W' \/ c = D W \/ c$ なので、たしかに合っています。
    #kotae[$N = W \/ (h f)$ で、$W \/ f$ がどの系でも同じだから、個数も同じ。\ 変換すると2つの成分がどちらも $D W \/ c = W' \/ c$ になる。]
  ]
  #verify(
    limit: [$beta = 0$ では $D = 1$ で、何も変わりません。$beta$ が1に近いと $D$ は0に近づき、エネルギーは限りなく小さくなります。逆に、光に向かって走る系（$beta < 0$）では $D > 1$ で、塊は短く、エネルギーは大きくなります。],
    other: [塊の長さを、ローレンツ変換からも確かめます。前の端を $x = c t$、後ろの端を $x = c t - L$ とします。$x' - c t' = gamma (1 + beta)(x - c t)$ なので、後ろの端は $x' = c t' - gamma (1 + beta) L$ で、長さは $gamma (1 + beta) L = L \/ D$ です。],
  )
  #pitfall[
    #slip([塊の長さは、長さの縮みで $L \/ gamma$ になるとする], [$1 \/ gamma$ に縮むのは、止まって見える系での長さと比べたときです。光が止まって見える系はないので、この式は使えません。], [$beta = 0.80$ では $0.30 times 0.60 = 0.18$~mm となり、波長 1.8 μm で割ると、山の数が100に減ってしまいます。])
    #slip([エネルギー密度が $D^2$ 倍だから、塊のエネルギーも $D^2$ 倍とする], [塊の長さも $1 \/ D$ 倍に変わります。], [$W' = 3.0 \/ 9 approx 0.33$~mJ となり、光子の数が $W \/ (h f)$ から3分の1に減ることになります。])
  ]
  #further[塊のエネルギーと運動量が、まとめて4元ベクトルとして変わるのは、光の塊が何にも支えられず、それだけで $partial_mu T^(mu nu) = 0$ を満たすからです。コンデンサーの中の電場のように、極板に支えられた場では、場の分だけを足しても4元ベクトルになりません。極板の分も合わせる必要があります。]
]
