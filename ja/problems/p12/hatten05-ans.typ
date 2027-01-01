#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：μ = 0.010、ℓ = 1.0 m のときの θ₁/θs（上）と θ₂/θs（下）。破線は振れ幅
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.43
  let w0 = calc.sqrt(9.8)
  let q = calc.sqrt(0.010)
  let w1 = w0 / calc.sqrt(1 + q)
  let w2 = w0 / calc.sqrt(1 - q)
  let de = (w2 - w1) / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  let env = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  let panel(oy, h, top, ylab, f, e, col) = {
    line((-0.15, oy), (21.4 * sx + 0.3, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, oy - h - 0.15), (0, oy + h + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((21.4 * sx + 0.36, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
    content((0, oy + h + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub, ylab))
    for sg in (1, -1) {
      line((-0.06, oy + sg * h), (0.06, oy + sg * h), stroke: st)
      content((-0.12, oy + sg * h), anchor: "east", lab(size: 8pt, fill: c.sub)[$#(sg * top)$])
      curve(t => (t * sx, oy + sg * h * e(t)), 0, 21, n: 120, stroke: env)
    }
    curve(t => (t * sx, oy + h * f(t)), 0, 21, n: 700, stroke: (paint: col, thickness: 1.1pt))
    for t in (5, 10, 15, 20) {
      line((t * sx, oy - 0.06), (t * sx, oy + 0.06), stroke: st)
      content((t * sx, oy - h - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#t$])
    }
  }
  panel(0, 0.85, 1, [$theta_1 \/ theta_"s"$], t => (calc.cos(w1 * t) + calc.cos(w2 * t)) / 2, t => calc.cos(de * t), c.blue)
  panel(-3.1, 0.85, 10, [$theta_2 \/ theta_"s"$], t => (calc.cos(w1 * t) - calc.cos(w2 * t)) / 2, t => calc.sin(de * t), c.orange)
})

#solution([5], level: "hatten", title: [軽いおもりに、動きが乗り移る], aim: [質量比を文字のまま残して基準振動を解き、軽い極限で何が起こるかを読むこと。小さな量を落としてよいかを、相手の大きさまで見て判断すること。], fuda: "12-6, 12-10, 9-7", back: [第6節のラグランジュ方程式、第10節の小さな振れと基準振動、第9巻第7節の基準振動の重ね合わせとうなり])[
  #plan[
    小さな振れなので、ラグランジアンを角と角速度の2次まで残し、2本の運動方程式を出します。$m_1 + m_2$ で割ると、質量は $mu$ だけに入ります。基準振動の条件は、2乗の差の形になって、因数分解できます。

    (2) は、2つの基準振動の重ね合わせを、はじめの条件に合わせます。$mu$ が小さいと、2つの角振動数が近くなるので、和と差の公式で「速い振動×ゆっくり変わる振れ幅」の形に直します。
  ]
  #solve[
    #strong[(1)]　小さな振れでは、2つのおもりの速度はほとんど水平です。上のおもりの速度は $ell dot(theta)_1$、下のおもりの速度は $ell (dot(theta)_1 + dot(theta)_2)$ なので
    $ T approx 1 / 2 m_1 ell^2 dot(theta)_1^2 + 1 / 2 m_2 ell^2 (dot(theta)_1 + dot(theta)_2)^2 $
    です。高さは、上の棒が $theta_1$ 傾くと2つのおもりが $ell (1 - cos theta_1)$ ずつ、下の棒が $theta_2$ 傾くと下のおもりだけがさらに $ell (1 - cos theta_2)$ 上がります。$1 - cos theta approx theta^2 \/ 2$ を使うと、ポテンシャルエネルギーは次のとおりです。
    $ U approx "定数" + 1 / 2 (m_1 + m_2) g ell theta_1^2 + 1 / 2 m_2 g ell theta_2^2 $

    $L = T - U$ から、$theta_1$ と $theta_2$ のラグランジュ方程式を出します。
    $ (m_1 + m_2) ell^2 dot.double(theta)_1 + m_2 ell^2 dot.double(theta)_2 + (m_1 + m_2) g ell theta_1 = 0 $
    $ m_2 ell^2 (dot.double(theta)_1 + dot.double(theta)_2) + m_2 g ell theta_2 = 0 $
    1本目を $(m_1 + m_2) ell^2$ で、2本目を $m_2 ell^2$ で割ると、質量は $mu$ だけに入ります。
    $ dot.double(theta)_1 + mu dot.double(theta)_2 + omega_0^2 theta_1 = 0, quad dot.double(theta)_1 + dot.double(theta)_2 + omega_0^2 theta_2 = 0 $

    基準振動 $theta_1 = a_1 cos (omega t - alpha)$、$theta_2 = a_2 cos (omega t - alpha)$ を入れると、2階微分は $-omega^2$ 倍なので
    $ (omega_0^2 - omega^2) a_1 - mu omega^2 a_2 = 0, quad -omega^2 a_1 + (omega_0^2 - omega^2) a_2 = 0 $
    です。$a_1 = a_2 = 0$ 以外の解があるのは、係数の行列式が0のときです。
    $ (omega_0^2 - omega^2)^2 - mu omega^4 = 0, quad "つまり" quad omega_0^2 - omega^2 = plus.minus sqrt(mu) omega^2 $
    $omega^2$ について解くと、角振動数は次の2つです。$0 < mu < 1$ なので、どちらも正の値になります。
    $ omega_1 = omega_0 / sqrt(1 + sqrt(mu)), quad omega_2 = omega_0 / sqrt(1 - sqrt(mu)) $

    形は、2本目の式から $a_2 \/ a_1 = omega^2 \/ (omega_0^2 - omega^2)$ です。分母に $plus.minus sqrt(mu) omega^2$ を入れると、$omega^2$ が約されて $plus.minus 1 \/ sqrt(mu)$ です。

    #kotae[ゆっくりの振動：$omega_1 = omega_0 \/ sqrt(1 + sqrt(mu))$ で、下の角は同じ向きに $1 \/ sqrt(mu)$ 倍。\ 速い振動：$omega_2 = omega_0 \/ sqrt(1 - sqrt(mu))$ で、下の角は逆向きに $1 \/ sqrt(mu)$ 倍。]

    #strong[(2)]　小さな振れは、2つの基準振動の重ね合わせです。静かにはなすので、はじめの速度はどちらも0で、$sin$ の項はありません。$C_1$、$C_2$ を定数として
    $ theta_1 = C_1 cos omega_1 t + C_2 cos omega_2 t, quad theta_2 = 1 / sqrt(mu) (C_1 cos omega_1 t - C_2 cos omega_2 t) $
    と書けます。$t = 0$ で $theta_1 = theta_"s"$、$theta_2 = 0$ なので、$C_1 + C_2 = theta_"s"$、$C_1 - C_2 = 0$ です。したがって $C_1 = C_2 = theta_"s" \/ 2$ で
    $ theta_1 = theta_"s" / 2 (cos omega_1 t + cos omega_2 t), quad theta_2 = theta_"s" / (2 sqrt(mu)) (cos omega_1 t - cos omega_2 t) $
    となります。

    #strong[$mu$ が小さいとき]を調べます。$omega_1$ と $omega_2$ が近い値になるので、平均 $overline(omega) = (omega_1 + omega_2) \/ 2$ と、差の半分 $delta = (omega_2 - omega_1) \/ 2$ を使います。$omega_1 = overline(omega) - delta$、$omega_2 = overline(omega) + delta$ を加法定理で開いて足し引きすると、次の形になります。
    $ theta_1 = theta_"s" cos delta t cos overline(omega) t, quad theta_2 = theta_"s" / sqrt(mu) sin delta t sin overline(omega) t $
    どちらも、角振動数 $overline(omega)$ の振動の振れ幅が、$delta$ でゆっくり変わる「うなり」です。

    $sqrt(mu)$ が小さいとき、$(1 plus.minus sqrt(mu))^(-1 \/ 2) approx 1 minus.plus sqrt(mu) \/ 2$ なので
    $ omega_1 approx omega_0 (1 - sqrt(mu) / 2), quad omega_2 approx omega_0 (1 + sqrt(mu) / 2), quad delta approx (sqrt(mu) omega_0) / 2 $
    です。上のおもりの振れ幅 $theta_"s" abs(cos delta t)$ がはじめて0になるのは、$delta t = pi \/ 2$ のときです。この時刻を $t^*$ とすると
    $ t^* = pi / (2 delta) approx pi / (sqrt(mu) omega_0) $
    です。このとき $sin delta t = 1$ なので、下の棒の振れ幅はいちばん大きく、$theta_"s" \/ sqrt(mu)$ です。$delta$ は $overline(omega)$ よりずっと小さいので、$t^*$ の前後の1往復ほどのあいだ、上のおもりはほとんど動きません。

    #kotae[$theta_1 = (theta_"s" \/ 2)(cos omega_1 t + cos omega_2 t)$、$theta_2 = (theta_"s" \/ (2 sqrt(mu)))(cos omega_1 t - cos omega_2 t)$。\ $mu$ が小さいとき、上のおもりの振れ幅は $t^* approx pi \/ (sqrt(mu) omega_0)$ でほとんど0になり、下の振れ幅は $theta_"s" \/ sqrt(mu)$。]

    #strong[(3)]　$mu = 0.010 \/ 1.00 = 0.010$、$sqrt(mu) = 0.10$、$omega_0 = sqrt(9.8) approx 3.13$~rad/s です。
    $ t^* approx 3.14 / (0.10 times 3.13) approx 10 "s", quad 1 / sqrt(mu) = 10 $
    1本の振り子の周期 $2 pi \/ omega_0 approx 2.0$~s の、約5往復ぶんの時間で、動きが下へ乗り移ります（図2）。

    #zu([2], fig2, [$m_1 = 0.99$~kg、$m_2 = 0.010$~kg、$ell = 1.0$~m のときの2つの角（$theta_"s"$ で割った値）。破線は振れ幅。縦の目盛りは、下の図が上の図の10倍。約 10 s で上が止まり、約 20 s で上に戻る。])

    #strong[エネルギー]で説明します。はじめは、2つのおもりがどちらも止まっていて、いちばん低い位置より $ell theta_"s"^2 \/ 2$ だけ高いところにあります。力学的エネルギーは、この高さの分の $(1 \/ 2)(m_1 + m_2) g ell theta_"s"^2$ です。

    $t^*$ のころは、上のおもりが真下でほとんど止まっているので、エネルギーはすべて下のおもりにあります。下の棒の振れ幅を $B$ とします。振れきったときの高さは $ell B^2 \/ 2$ で、エネルギーは $(1 \/ 2) m_2 g ell B^2$ です。力学的エネルギーは保存されるので、2つは等しくなります。
    $ 1 / 2 (m_1 + m_2) g ell theta_"s"^2 = 1 / 2 m_2 g ell B^2, quad B = sqrt((m_1 + m_2) / m_2) theta_"s" = theta_"s" / sqrt(mu) $
    全体の $1 \/ 100$ の質量しかないおもりが、全体のエネルギーを受けもつので、振れ幅は $sqrt(100) = 10$ 倍になります。

    #strong[使える範囲]は、下の棒の大きな振れで決まります。$theta_"s" \/ sqrt(mu)$ も1より十分に小さくなければならないので、条件は $theta_"s"$ が $sqrt(mu) = 0.10$~rad よりずっと小さいことです。たとえば $theta_"s" = 0.020$~rad（約 1.1°）なら、下の棒は 0.20 rad（約 11°）まで振れます。

    #kotae[約 10 s で、10倍。\ 全体のエネルギーを、$1 \/ 100$ の質量で受けもつので $sqrt(100)$ 倍。\ $theta_"s"$ は $sqrt(mu) = 0.10$~rad よりずっと小さいこと（たとえば 0.020 rad）。]
  ]
  #verify(
    unit: [$mu$ は質量の比で単位がなく、$pi \/ (sqrt(mu) omega_0)$ の単位は $1 \/ ("rad/s")$、つまり s です。$theta_"s" \/ sqrt(mu)$ は角のままです。],
    limit: [$m_1 = m_2$（$mu = 1 \/ 2$）では、分母を有理化して $omega^2 = (2 minus.plus sqrt(2)) omega_0^2$、形は $plus.minus sqrt(2)$ で、質量の等しい2重振り子の値に戻ります。$m_1 -> 0$（$mu -> 1$）では、ゆっくりの振動が $omega_1 -> omega_0 \/ sqrt(2)$、形が1になります。2本の棒がまっすぐのまま、長さ $2 ell$ の1本の振り子として振れる動きです。],
    number: [近似しない $omega_1$、$omega_2$ から出した時間は $pi \/ (omega_2 - omega_1) approx 9.97$~s で、10 s とよく合います。小さな振れの近似をしない運動方程式を、$theta_"s" = 0.020$~rad から小さな時間の刻みで追っても、10 s のころ、下の振れは 0.20 rad、上の振れは 0.001 rad 以下です。],
  )
  #pitfall[
    #slip([$mu$ が小さいからと、1本目の式の $mu dot.double(theta)_2$ を落とす], [$theta_2$ は $theta_1$ の $1 \/ sqrt(mu)$ 倍まで大きくなるので、$mu dot.double(theta)_2$ は $dot.double(theta)_1$ の $sqrt(mu)$ 倍くらいあります。1往復での影響は小さくても、$1 \/ sqrt(mu)$ 往復くらい続くと、影響が積み重なります。], [上のおもりがいつまでも $theta_"s" cos omega_0 t$ で振れ、下の振れ幅は $theta_"s" omega_0 t \/ 2$ と限りなく増えます。$t^*$ には約16倍になり、下のおもりのエネルギーが、はじめの全体のエネルギーの約2.5倍になることで気づけます。])
    #slip([乗り移る時間を $2 pi \/ (omega_2 - omega_1)$ とする], [これは、上のおもりの振れ幅がもとに戻るまでの時間です。], [数値は約 20 s です。このとき $theta_2$ の振れ幅は0で、動きは上のおもりに戻っています。])
    #slip([形の符号を取りちがえ、ゆっくりの振動を逆向き、速い振動を同じ向きとする], [ゆっくりの振動では $omega^2 < omega_0^2$ なので、$omega^2 \/ (omega_0^2 - omega^2)$ は正です。], [$theta_1$ は正しいままですが、$theta_2$ の符号が逆になります。はなした直後の $theta_2$ の2階微分は、2本目の式から $-dot.double(theta)_1 > 0$ で、下の棒は、はじめ $theta_"s"$ と同じ側へ傾くことで気づけます。])
  ]
  #further[
    高い建物の揺れをおさえるのに、同じしくみが使われています。建物と同じ周期で揺れるおもりを上のほうにつけると、建物の揺れがおもりに乗り移ります。戻ってくる前に、おもりの側の摩擦で熱に変えてしまえば、建物の揺れは小さくなります。いくつもの部分がつながった振動を、行列でまとめて解く方法は、第13巻第4節「微小振動の一般論」で学びます。
  ]
]
