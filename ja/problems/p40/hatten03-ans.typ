#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：相空間の楕円。横は X/σ、縦は P/σ_p（σ_p = ℏ/2σ）。τ = t/t0 = 1.5。
// (a) t = 0：円 (cosφ, sinφ)。(b) 時刻 t：(cosφ + τ sinφ, sinφ)。(c) 力の直後（K = 2σxp/σx²）：(cosφ − τ sinφ, sinφ)。面積はどれも π。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.8
  let tau = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let panel(ox, s, col, name) = {
    line((ox - 2.05 * u, 0), (ox + 2.1 * u, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.4 * u), (ox, 1.5 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.12 * u, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$X$])
    content((ox, 1.52 * u), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$])
    let w = calc.sqrt(1 + s * s)
    rect((ox - w * u, -u), (ox + w * u, u), stroke: dot)
    line(..range(0, 121).map(i => { let f = i * 3deg; (ox + (calc.cos(f) + s * calc.sin(f)) * u, calc.sin(f) * u) }), close: true, stroke: 1.3pt + col, fill: col.transparentize(85%))
    content((ox, -1.55 * u), anchor: "north", lab(size: 8pt, name))
  }
  panel(0, 0, c.blue, [(a) はじめ])
  panel(4.2, tau, c.orange, [(b) 時刻 $t$])
  panel(8.4, -tau, c.green, [(c) 一瞬の力の直後])
})

#solution([3], level: "hatten", title: [広がる波束の不確かさは、増えたのか], aim: [2つのずれの内積から、共分散まで入れた不確定性関係を作り、運動しても変わらない量を見つけて、波束の広がりを相空間の形の変化として読むこと。], fuda: "40-3, 40-7, 40-8, 14-6", back: [第3節の内積（確認問題3.2 のコーシー-シュワルツの不等式）、第7節の平均からのずれの演算子と交換子、第8節のハイゼンベルクの運動方程式と自由な波束の広がり、第14巻第6節の相空間の面積])[
  #plan[
    $sigma_x^2$ と $sigma_p^2$ は、ケット $hat(x)' |psi chevron.r$ と $hat(p)' |psi chevron.r$ の大きさの2乗です。この2つのケットの内積には、$sigma_(x p)$ と交換子の両方が入ります。そこで、コーシー-シュワルツの不等式を使います。

    (2) は、ハイゼンベルクの運動方程式から $sigma_x^2$、$sigma_p^2$、$sigma_(x p)$ の変わり方を求め、$G$ の微分に入れます。(3) では、この3つの量で波束の形を追います。戻すための $K$ は、幅の条件が $K$ の2次方程式になることから、2つとも求めます。
  ]
  #solve[
    #strong[(1)]　#strong[2つのケット]　$|u chevron.r = hat(x)' |psi chevron.r$、$|v chevron.r = hat(p)' |psi chevron.r$ とおきます。$hat(x)'$ と $hat(p)'$ はエルミートなので
    $ chevron.l u|u chevron.r = chevron.l hat(x)'^2 chevron.r = sigma_x^2, quad chevron.l v|v chevron.r = chevron.l hat(p)'^2 chevron.r = sigma_p^2, quad chevron.l u|v chevron.r = chevron.l hat(x)' hat(p)' chevron.r $
    です。最後の積を、順番の平均と、順番の違いの半分に分けます。
    $ hat(x)' hat(p)' = 1 / 2 (hat(x)' hat(p)' + hat(p)' hat(x)') + 1 / 2 [hat(x)', hat(p)'] $
    数を引いても交換子は変わらないので、$[hat(x)', hat(p)'] = [hat(x), hat(p)] = ii ℏ$ です。したがって
    $ chevron.l u|v chevron.r = sigma_(x p) + (ii ℏ) / 2 $
    です。$hat(x)' hat(p)' + hat(p)' hat(x)'$ はエルミートなので、$sigma_(x p)$ は実数です。右辺は、実部と虚部に分かれています。

    #strong[不等式]　コーシー-シュワルツの不等式 $abs(chevron.l u|v chevron.r)^2 <= chevron.l u|u chevron.r chevron.l v|v chevron.r$ に入れます。
    $ sigma_(x p)^2 + ℏ^2 / 4 <= sigma_x^2 sigma_p^2 quad "より" quad G >= ℏ^2 / 4 $
    ガウス型の波束 $ee^(-x^2 \/ (4 sigma^2))$ では、$sigma_x sigma_p = ℏ \/ 2$、$sigma_(x p) = 0$ で、ちょうど $G = ℏ^2 \/ 4$ になります。だから、これがいちばん小さい値です。

    #strong[強い理由]　$sigma_x^2 sigma_p^2 = G + sigma_(x p)^2 >= ℏ^2 \/ 4 + sigma_(x p)^2$ と書けます。$sigma_(x p)^2$ を捨てると $sigma_x sigma_p >= ℏ \/ 2$ に戻ります。$sigma_(x p)$ が0でない状態では、$sigma_x sigma_p$ は $ℏ \/ 2$ まで小さくなれないことまで言っています。

    #kotae[いちばん小さい値は $G = ℏ^2 \/ 4$。\ $sigma_x^2 sigma_p^2 >= ℏ^2 \/ 4 + sigma_(x p)^2$ なので、$sigma_(x p) != 0$ の分だけ $sigma_x sigma_p >= ℏ \/ 2$ より強い。]

    #strong[(2)]　ハイゼンベルク描像の演算子で考えます（添字の H は省いて書きます）。運動方程式は、$V' (x) = k x - F$ から次のとおりです。
    $ (dif hat(x)) / (dif t) = hat(p) / m, quad (dif hat(p)) / (dif t) = -k hat(x) + F $
    両辺から、それぞれの期待値の式を引きます。定数の $F$ は消えます。
    $ (dif hat(x)') / (dif t) = hat(p)' / m, quad (dif hat(p)') / (dif t) = -k hat(x)' $

    #strong[3つの量の変わり方]　積の微分を、順番を守って計算します。
    $ (dif sigma_x^2) / (dif t) = 1 / m chevron.l hat(p)' hat(x)' + hat(x)' hat(p)' chevron.r = (2 sigma_(x p)) / m, quad (dif sigma_p^2) / (dif t) = -k chevron.l hat(x)' hat(p)' + hat(p)' hat(x)' chevron.r = -2 k sigma_(x p) $
    $sigma_(x p)$ では、$hat(x)'$ を微分した項から $hat(p)'^2 \/ m$ が、$hat(p)'$ を微分した項から $-k hat(x)'^2$ が、2つずつ出ます。前の $1 \/ 2$ と合わせると、次のとおりです。
    $ (dif sigma_(x p)) / (dif t) = sigma_p^2 / m - k sigma_x^2 $

    #strong[$G$ の微分]　積の微分に、3つの式を入れます。
    $ (dif G) / (dif t) &= (dif sigma_x^2) / (dif t) sigma_p^2 + sigma_x^2 (dif sigma_p^2) / (dif t) - 2 sigma_(x p) (dif sigma_(x p)) / (dif t) \
      &= (2 sigma_(x p) sigma_p^2) / m - 2 k sigma_x^2 sigma_(x p) - 2 sigma_(x p) (sigma_p^2 / m - k sigma_x^2) = 0 $
    $k$ の符号は使っていないので、$k$ が0でも負でも成り立ちます。

    #kotae[$upright(d) sigma_x^2 \/ upright(d) t = 2 sigma_(x p) \/ m$、$upright(d) sigma_p^2 \/ upright(d) t = -2 k sigma_(x p)$、$upright(d) sigma_(x p) \/ upright(d) t = sigma_p^2 \/ m - k sigma_x^2$ を入れると、$upright(d) G \/ upright(d) t = 0$。]

    #strong[(3)]　#strong[時刻 $t$ の3つの量]　$k = 0$ なので、$sigma_p^2 = ℏ^2 \/ (4 sigma^2)$ は変わりません。$tau = t \/ t_0$ とおきます。$t_0 = 2 m sigma^2 \/ ℏ$ から $sigma_p = ℏ \/ (2 sigma) = m sigma \/ t_0$ と書けるので、(2) の式を順に積分すると、次のようになります。
    $ sigma_(x p) = sigma_p^2 / m t = ℏ / 2 tau, quad sigma_x^2 = sigma^2 + sigma_p^2 / m^2 t^2 = sigma^2 (1 + tau^2) $
    したがって、積と $G$ は
    $ sigma_x sigma_p = ℏ / 2 sqrt(1 + tau^2), quad G = ℏ^2 / 4 (1 + tau^2) - ℏ^2 / 4 tau^2 = ℏ^2 / 4 $
    で、積は大きくなり続けるのに、$G$ は $ℏ^2 \/ 4$ のままです。

    #zu([1], fig1, [相空間の楕円（$t = 1.5 t_0$ の場合。横は $sigma$、縦は $ℏ \/ (2 sigma)$ を単位にした）。点線の四角は、横が $plus.minus sigma_x$、縦が $plus.minus sigma_p$ の範囲。(b) で四角は大きくなるが、楕円の面積はどれも $pi ℏ \/ 2$。(c) は、2つ目の $K$ の力をかけた直後。])

    #strong[言い方のどこが正しくないか]　はじめの楕円は、軸がまっすぐです。時間がたつと、運動量の大きい（$P > 0$ の）部分ほど右へ進むので、楕円は斜めに引きのばされます（図1の (b)）。位置だけを見れば、たしかに広がっています。$sigma_x sigma_p$ は、楕円を囲む四角の大きさなので、これも大きくなります。

    しかし、楕円の面積 $pi sqrt(G) = pi ℏ \/ 2$ は変わりません。楕円が斜めなのは、「右にあるほど運動量が大きい」という関係ができたからです。この関係まで合わせて見れば、状態がぼやけたわけではありません。古典の相空間で、点の集まりが形を変えても面積を変えないことと、同じ形の結果です。

    #strong[力の直後]　$hat(p)' -> hat(p)' - K hat(x)'$ と変えると、$sigma_x$ はそのままで、残りの2つは次のように変わります。
    $ sigma_(x p) -> sigma_(x p) - K sigma_x^2, quad sigma_p^2 -> sigma_p^2 - 2 K sigma_(x p) + K^2 sigma_x^2 $
    そのあと時間 $t$ がたったときの位置は、$hat(x)' + (hat(p)' - K hat(x)') t \/ m = (1 - K t \/ m) hat(x)' + (t \/ m) hat(p)'$ です（右辺の $hat(x)'$、$hat(p)'$ は力の直前のもの）。$q = K t \/ m$ とおいて、2乗の期待値をとります。
    $ (1 - q)^2 sigma_x^2 + 2 (1 - q) t / m sigma_(x p) + t^2 / m^2 sigma_p^2 = sigma^2 ((1 - q)^2 (1 + tau^2) + 2 (1 - q) tau^2 + tau^2) $
    ここで $(t \/ m) sigma_(x p) = sigma^2 tau^2$ と $(t \/ m)^2 sigma_p^2 = sigma^2 tau^2$ を使いました。これが $sigma^2$ に等しいという条件は、$s = 1 - q$ とおくと、因数分解できます。
    $ (1 + tau^2) s^2 + 2 tau^2 s + tau^2 - 1 = (s + 1) ((1 + tau^2) s + tau^2 - 1) = 0 $
    解は $s = -1$ と $s = (1 - tau^2) \/ (1 + tau^2)$ です。$K = m (1 - s) \/ t$ に戻します。
    $ K_1 = (2 m) / t, quad K_2 = (2 m) / t (t \/ t_0)^2 / (1 + (t \/ t_0)^2) $

    #strong[$K_1$ のとき]　$s = -1$ なので、最後の位置は $-hat(x)' + (t \/ m) hat(p)'$ です。力の直前の $hat(x)'$ は、はじめの $hat(x)'_0 + (t \/ m) hat(p)'$ だったので、最後の位置は $-hat(x)'_0$ になります。はじめの左右を裏返した形が、そのまま現れます。波束の形によらず、$ℏ$ も入りません。しかし、最後の運動量は $hat(p)' - K_1 hat(x)' = -hat(p)' - (2 m \/ t) hat(x)'_0$ なので、$sigma_p^2$ は $4 m^2 sigma^2 \/ t^2$ だけ大きくなっています。楕円は、もとの形に戻りません。

    #strong[$K_2$ のとき]　$K_2 = 2 sigma_(x p) \/ sigma_x^2$ と書けます。力の直後の $sigma_(x p)$ は $sigma_(x p) - K_2 sigma_x^2 = -sigma_(x p)$ で、符号だけが変わります。$sigma_p^2$ の変化は $-2 K_2 sigma_(x p) + K_2^2 sigma_x^2 = 0$ です。楕円は左右を裏返した形になり（図1の (c)）、運動量の大きい部分が左にあるので、同じ時間でちょうどもとのまっすぐな楕円に戻ります。

    $t >> t_0$ では $K_2$ も $2 m \/ t$ に近づきます。はじめの幅 $sigma$ が、広がった幅にくらべて無視でき、粒子が1点から散らばったのと同じになるからです。

    #kotae[$sigma_x sigma_p = (ℏ \/ 2) sqrt(1 + (t \/ t_0)^2)$、$G = ℏ^2 \/ 4$。位置の広がりは増えるが、楕円は斜めに引きのばされただけで、面積 $pi ℏ \/ 2$ は同じ。\ $K = 2 m \/ t$ と $K = (2 m \/ t) (t \/ t_0)^2 \/ (1 + (t \/ t_0)^2)$。楕円も戻るのは、後のほう。]
  ]
  #verify(
    unit: [$sigma_(x p)$ は m·kg·m/s = J·s で $ℏ$ と同じ単位、$G$ は $ℏ^2$ と同じ単位です。$K = 2 m \/ t$ は kg/s で、$K hat(x)$ は運動量の単位になります。],
    limit: [$t -> 0$ では $sigma_x sigma_p -> ℏ \/ 2$ で、$K_2$ は $2 m t \/ t_0^2$ と0に近づきます。広がっていなければ、戻す力も要りません。$k > 0$ のばねでは、$k sigma_x^2 = sigma_p^2 \/ m$、$sigma_(x p) = 0$ なら3つの量がどれも変わらず、基底状態の $sigma_x^2 = ℏ \/ (2 m omega)$、$sigma_p^2 = m ℏ omega \/ 2$（$k = m omega^2$）と合います。],
    number: [$t = t_0$ では $sigma_x = sqrt(2) sigma$、$sigma_(x p) = ℏ \/ 2$ で、$sigma_x^2 sigma_p^2 - sigma_(x p)^2 = ℏ^2 \/ 2 - ℏ^2 \/ 4 = ℏ^2 \/ 4$ です。$K_2 = m \/ t_0$ をかけると $q = 1$、つまり $s = 0$ です。最後の位置は $(t \/ m) hat(p)'$ だけで、広がりは $sigma_p t_0 \/ m = sigma$ です。],
  )
  #pitfall[
    #slip([(1) で、内積 $chevron.l u|v chevron.r$ の虚部だけを見て、$sigma_x^2 sigma_p^2 >= ℏ^2 \/ 4$ で終える], [$abs(chevron.l u|v chevron.r)^2$ は、実部の2乗と虚部の2乗の和です。実部の $sigma_(x p)^2$ を捨てています。], [正しい不等式ですが、(3) の波束で $t = t_0$ とすると、左辺は $ℏ^2 \/ 2$ で、等号になりません。])
    #slip([(3) で、$K$ をかけたあとも $sigma_p$ は変わらないと決めて計算する], [$sigma_p^2$ は $-2 K sigma_(x p) + K^2 sigma_x^2$ だけ変わります。変わらないのは $K_2$ のときだけです。], [2つの $K$ が見つからず、1つしか出ません。$K_1$ では、$t = t_0$ で $sigma_p$ が $sqrt(5)$ 倍になっています。])
    #slip([幅が戻ったのだから、$K_1$ でも状態はもとに戻ったとする], [$sigma_x$ は、楕円の横幅だけを見ています。], [$t = t_0$ のとき、幅が戻ってから、さらに同じ時間だけ待ってみます。$K_2$ なら幅は、はじめと同じように $sqrt(2) sigma$ になりますが、$K_1$ では $sqrt(10) sigma$ になります。$sigma_p$ と $sigma_(x p)$ も比べて確かめます。])
  ]
  #further[
    $V(x)$ に $x^3$ のような項があると、$hat(p)'$ の運動方程式に $hat(x)'^2$ が入り、3つの量だけでは閉じません。$G$ も一定でなくなり、楕円は曲がった形に変わります。
  ]
]
