#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：深さごとの熱（J0²/(2σ) を1とした値）。青が e^{−2z/δ}、橙が厚さ δ の一様な層（高さ 1/2）。どちらも面積は 1/2（× δ）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 2.3
  rect((0, 0), (sx, 0.5 * sy), fill: c.orange-l, stroke: none)
  xy-axes(x0: 0, x1: 2.6, y0: 0, y1: 1, sx: sx, sy: sy, xt: (1, 2), yt: (1,), xl: [$z \/ delta$], yl: [1 m³ あたりの熱])
  content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  line((0, 0.5 * sy), (sx, 0.5 * sy), (sx, 0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(u => calc.exp(-2 * u), 0, 2.6, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  content((0.17 * sx + 0.15, 0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[実際の熱 $ee^(-2 z \/ delta)$])
  content((sx + 0.12, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[厚さ $delta$ の層に一様に流したとき])
})

#solution([9], level: "kihon", title: [厚さ $delta$ の層と同じ抵抗], aim: [深さごとに位相もずれる電流を複素振幅のまま合計し、「深さ $delta$ までを流れる」を、同じ熱を出す層として正しく読むこと。], fuda: "24-7, 19-1", back: [第24巻第7節の表皮の深さとインピーダンス、第19巻第1節の、電流の出す熱])[
  #plan[電流は、奥へ行くほど弱くなるだけでなく、位相も遅れます。(1) では、位相のずれを含んだ複素振幅のまま積分します。熱は電流密度の2乗で決まるので、(2) では、先に各深さの時間平均 $abs(tilde(J))^2 \/ (2 sigma)$ を作ってから、深さで積分します。]
  #solve[
    #strong[(1)]　指数関数の係数は $-(1 - ii) \/ delta$ で、実部が負なので、$z -> infinity$ で0になります。
    $ tilde(K) = J_0 integral_0^infinity ee^(-(1 - ii) z \/ delta) dif z = J_0 [-delta / (1 - ii) ee^(-(1 - ii) z \/ delta)]_0^infinity = (J_0 delta) / (1 - ii) $
    分子と分母に $1 + ii$ をかけます。$(1 - ii)(1 + ii) = 2$、$1 + ii = sqrt(2) ee^(ii pi \/ 4)$ なので
    $ tilde(K) = (J_0 delta (1 + ii)) / 2 = (J_0 delta) / sqrt(2) ee^(ii pi \/ 4) $
    です。$ee^(-ii omega t)$ をかけて実部をとると、実際の電流は
    $ op("Re")[tilde(K) ee^(-ii omega t)] = (J_0 delta) / sqrt(2) cos(omega t - pi / 4) $
    です。表面の電流密度 $J_0 cos omega t$ より $45 degree$ 遅れて最大になります。
    #kotae[$tilde(K) = J_0 delta \/ (1 - ii)$。振幅は $J_0 delta$ の $1 \/ sqrt(2)$ 倍で、表面の電流密度より $45 degree$（$pi \/ 4$）遅れる。]

    #strong[(2)]　$J_x = op("Re")[tilde(J) ee^(-ii omega t)]$ の2乗の時間平均は $abs(tilde(J))^2 \/ 2$ です。$abs(ee^(ii z \/ delta)) = 1$ なので、$abs(tilde(J)) = J_0 ee^(-z \/ delta)$ です。1 m³ あたりの熱の時間平均 $abs(tilde(J))^2 \/ (2 sigma)$ を、深さで積分すると
    $ P = J_0^2 / (2 sigma) integral_0^infinity ee^(-2 z \/ delta) dif z = J_0^2 / (2 sigma) dot delta / 2 = (J_0^2 delta) / (4 sigma) $
    です。(1) から $abs(tilde(K))^2 = J_0^2 delta^2 \/ 2$、つまり $J_0^2 = 2 abs(tilde(K))^2 \/ delta^2$ です。これを入れると、次のようになります。
    $ P = delta / (4 sigma) dot (2 abs(tilde(K))^2) / delta^2 = abs(tilde(K))^2 / (2 sigma delta) $
    #kotae[$P = J_0^2 delta \/ (4 sigma) = abs(tilde(K))^2 \/ (2 sigma delta)$。]

    #strong[(3)]　厚さ $delta$ の層に一様に流れるなら、電流密度の複素振幅は $tilde(K) \/ delta$ です。1 m³ あたりの熱の時間平均は $abs(tilde(K))^2 \/ (2 sigma delta^2)$ で、表面 1 m² の下の層の体積は $delta$（m³）なので、熱は
    $ abs(tilde(K))^2 / (2 sigma delta^2) times delta = abs(tilde(K))^2 / (2 sigma delta) $
    となり、(2) と等しくなります（図1）。

    実際の電流は、深さ $delta$ で急に止まるわけではありません。$z = delta$ でも、電流密度の振幅は表面の $1 \/ ee approx 0.37$ 倍あり、その奥にも流れています。
    #kotae[一様な層の熱も $abs(tilde(K))^2 \/ (2 sigma delta)$ で等しい。\ 正しい意味：電流は $delta$ より奥にも流れるが、出る熱（抵抗）は、同じ電流が厚さ $delta$ の層に一様に流れるときと同じになる。]

    #zu([1], fig-k09, [深さごとの熱（表面での値を1とする）。青い曲線の下の面積と、橙の長方形の面積は等しい。])

    #strong[(4)]　$delta^2 = 2 \/ (mu sigma omega)$ から $mu omega = 2 \/ (sigma delta^2)$ です。これを入れると
    $ op("Re") Z = (mu omega delta) / 2 = 2 / (sigma delta^2) dot delta / 2 = 1 / (sigma delta) $
    です。(2) は $P = (1 \/ 2) op("Re") Z abs(tilde(K))^2$ と書けて、抵抗 $R$ に振幅 $I_0$ の電流が流れるときの熱 $(1 \/ 2) R I_0^2$ と同じ形です。

    銅の線の半径を $a = 1.0$~mm とします。高い振動数では、まわりの長さが $2 pi a$、厚さが $delta$ の層を電流が流れるとみてよいので、電流の通る面積は $2 pi a delta$ です。直流では、断面全体の $pi a^2$ です。抵抗は面積に反比例するので、比は次のようになります。
    $ (pi a^2) / (2 pi a delta) = a / (2 delta) = (1.0 times 10^(-3)) / (2 times 65 times 10^(-6)) approx 7.7 $
    #kotae[$mu omega = 2 \/ (sigma delta^2)$ から $op("Re") Z = 1 \/ (sigma delta)$。銅の線の抵抗は、直流のときの約 7.7 倍。]
  ]
  #verify(
    unit: [$tilde(K)$ は、電流密度（A/m²）に長さをかけたもので、幅 1 m あたりの電流 A/m です。$1 \/ (sigma delta)$ の単位は、$sigma$ が S/m なので、S の逆数の Ω で、抵抗と同じです。],
    limit: [振動数を4倍にすると、$delta$ は半分になり、抵抗は2倍になります。振動数を低くして $delta$ が半径 $a$ に近づくと、$a \/ (2 delta)$ は1より小さくなってしまいます。この式は $a >> delta$ のときだけのもので、低い振動数では、電流は断面全体に流れて、比は1に戻ります。],
  )
  #pitfall[
    #slip([位相を忘れて、$abs(tilde(K)) = integral_0^infinity abs(tilde(J)) dif z = J_0 delta$ とする], [奥の電流は遅れて流れるので、同じ時刻に足すと、一部が打ち消し合います。], [小問 (3) の一様な層の熱が $J_0^2 delta \/ (2 sigma)$ となり、(2) の $J_0^2 delta \/ (4 sigma)$ の2倍で、合いません。])
    #slip([熱も $ee^(-z \/ delta)$ で減るとして積分する], [熱は電流密度の2乗に比例するので、$ee^(-2 z \/ delta)$ で減ります。], [$P$ が2倍の $J_0^2 delta \/ (2 sigma)$ になります。上の誤りと重なると、(3) は合ってしまいます。(1) の $1 - ii$ を落としていないかも、あわせて確認します。])
  ]
  #further[同じ量の銅を使うなら、表面の広い形のほうが、高い振動数での抵抗は小さくなります。直径 2.0 mm の線と同じ断面積の銅で、直径 6.0 mm のうすい管を作ると、壁の厚さは約 0.17 mm です。これでも $delta$ の2倍より厚いので、電流は外側の層を流れ、抵抗は約 $1 \/ 3$ になります。]
]
