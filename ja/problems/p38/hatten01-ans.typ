#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ヘリウム原子の数値での確率密度（まん中の山を1とする）。包絡線 exp(−x²/(2Σ²))（Σ = 0.159 mm）× cos²(πx/Δ)（Δ = 0.100 mm）。横は mm。下の帯は δ = 1/16 のときの、0〜3 本目の山の位置の範囲 nΔ/(1 ± δ)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 13.5
  let sy = 2.7
  let Sg = 0.159
  let De = 0.100
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.37 * sx, 0), (0.38 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.38 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（mm）])
  for k in range(-3, 4) {
    line((k * De * sx, 0), (k * De * sx, -0.07), stroke: st)
    content((k * De * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, if k == 0 { [$0$] } else if k > 0 { [$0.#k$] } else { [$-0.#(-k)$] }))
  }
  fplot(x => calc.exp(-x * x / (2 * Sg * Sg)), -0.36, 0.36, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(x => calc.exp(-x * x / (2 * Sg * Sg)) * calc.pow(calc.cos(calc.pi * x / De), 2), -0.36, 0.36, sx: sx, sy: sy, n: 480, stroke: (paint: c.blue, thickness: 1.3pt))
  content((-0.17 * sx, 0.62 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[包絡線])
  // 包絡線の標準偏差
  let ys = calc.exp(-0.5)
  line((0, ys * sy), (Sg * sx, ys * sy), stroke: (paint: c.green, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.4))
  content((Sg * sx + 0.12, ys * sy + 0.02), anchor: "west", lab(size: 8pt, fill: c.green)[標準偏差 0.16 mm])
  // ぼやける範囲
  let yb = -0.72
  for k in range(0, 4) {
    let a = k * De / (1 + 1 / 16)
    let b = k * De / (1 - 1 / 16)
    if k == 0 {
      circle((0, yb), radius: 0.05, fill: c.orange, stroke: none)
    } else {
      line((a * sx, yb), (b * sx, yb), stroke: (paint: c.orange, thickness: 3pt))
    }
  }
  content((-0.03 * sx, yb), anchor: "east", lab(size: 8pt, fill: c.orange)[$delta = 1 \/ 16$ での、山の位置の範囲])
})

#solution([1], level: "hatten", title: [2スリットの縞は、どこで決まるか], aim: [平面波の重ね合わせの位相を平方完成し、残る波数を1つにしぼって、遠くの分布が運動量の分布そのものになることを導くこと。近似が使える条件を、2つの幅をくらべて自分で見つけること。], fuda: "38-2, 38-3, 38-10, 24-5", back: [第10節の運動量表示と自由な粒子の時間発展、第3節の分散関係と群速度、第2節の干渉の縞、第24巻のフラウンホーファー回折])[
  #plan[
    力を受けない粒子では、それぞれの波数の成分は、大きさが変わらず、位相だけが回ります。そこで、時刻 $t$ の波動関数を平面波の重ね合わせで書き、位相を $k$ の2次式として平方完成します。

    時間がたつほど、位相は $k$ のわずかな違いで大きく変わり、となりどうしの成分が打ち消し合います。残るのは、位相の変わり方が止まる波数のまわりだけです。その狭い範囲で $tilde(psi)$ が一定とみなせるかどうかが、「十分」の条件です。(2) では $tilde(psi)$ を求めて (1) に入れ、(3) では縞の位置が速さで変わることを使います。
  ]
  #solve[
    #strong[(1)]　#strong[平面波の重ね合わせ]　力を受けない粒子では、波数 $k$ の成分の角振動数は $ℏ k^2 \/ (2 m)$ です。初めの波動関数を平面波に分け、それぞれの位相を進めて足すと
    $ psi(x, t) = integral_(-infinity)^infinity tilde(psi)(k) ee^(ii (k x - ℏ k^2 t \/ (2 m))) (dif k) / (2 pi) $
    です。$alpha = ℏ t \/ (2 m)$ とおいて、位相を平方完成します。
    $ k x - alpha k^2 = -alpha (k - x / (2 alpha))^2 + x^2 / (4 alpha) = -alpha (k - k^*)^2 + (m x^2) / (2 ℏ t), quad k^* = x / (2 alpha) = (m x) / (ℏ t) $
    第2項は $k$ によらないので、積分の外に出せます。
    $ psi(x, t) = ee^(ii m x^2 \/ (2 ℏ t)) integral_(-infinity)^infinity tilde(psi)(k) ee^(-ii alpha (k - k^*)^2) (dif k) / (2 pi) $

    #strong[積分に残るのは $k^*$ のまわりだけ]　$k$ が $k^*$ から $1 \/ sqrt(alpha)$ より遠く離れると、位相 $alpha (k - k^*)^2$ は、$k$ が少し変わるだけで何回も回ります。となりどうしの成分は打ち消し合い、積分するとほとんど残りません。積分の値をほぼ決めるのは、$k^*$ のまわりの、幅が
    $ 1 / sqrt(alpha) = sqrt((2 m) / (ℏ t)) $
    くらいの範囲です。この範囲は、時間がたつほど狭くなります。

    #strong[「十分」の条件]　この狭い範囲で $tilde(psi)(k)$ がほとんど変わらなければ、$tilde(psi)(k^*)$ として積分の外に出せます。そこで、$tilde(psi)$ がどれくらいの幅で変わるかを調べます。波数を $kappa$ だけずらすと
    $ tilde(psi)(k + kappa) = integral psi(x, 0) ee^(-ii k x) ee^(-ii kappa x) dif x $
    です。$psi(x, 0)$ が0でないのは $abs(x) <= a$ だけなので、$abs(kappa) a$ が1よりずっと小さければ、$ee^(-ii kappa x) approx 1$ で、$tilde(psi)$ は変わりません。つまり、$tilde(psi)$ は、$1 \/ a$ よりずっと狭い範囲では一定とみなせます。求める条件は
    $ sqrt((2 m) / (ℏ t)) << 1 / a quad "つまり" quad t >> (m a^2) / ℏ $
    です（2乗して $t$ について解きました。目安なので、2倍のちがいは気にしません）。

    #strong[積分する]　$u = k - k^*$ とおきます。残る積分は、与えられた公式の両辺の共役をとったものです。
    $ integral_(-infinity)^infinity ee^(-ii alpha u^2) dif u = sqrt(pi / alpha) ee^(-ii pi \/ 4) = sqrt((2 pi m) / (ℏ t)) ee^(-ii pi \/ 4) $
    したがって、時刻 $t$ の波動関数は次のようになります。
    $ psi(x, t) approx ee^(ii m x^2 \/ (2 ℏ t)) tilde(psi)(k^*) 1 / (2 pi) sqrt((2 pi m) / (ℏ t)) ee^(-ii pi \/ 4) $
    絶対値の2乗をとると、位相の因子は1になり、求める関係が出ます。
    $ abs(psi(x, t))^2 approx 1 / (4 pi^2) (2 pi m) / (ℏ t) abs(tilde(psi)(k^*))^2 = m / (2 pi ℏ t) abs(tilde(psi)((m x) / (ℏ t)))^2 $

    #strong[式を読む]　$x = ℏ k t \/ m$ から、$dif x = (ℏ t \/ m) dif k$ です。これを使うと、上の式は、次の短い形に書けます。
    $ abs(psi(x, t))^2 dif x approx abs(tilde(psi)(k))^2 (dif k) / (2 pi) quad (x = (ℏ k t) / m) $
    運動量が $ℏ k$ のあたりに見つかる確率が、そのまま、速さ $ℏ k \/ m$ で時間 $t$ だけ進んだ場所のあたりに見つかる確率になっています。

    #kotae[$abs(psi(x, t))^2 approx (m \/ (2 pi ℏ t)) abs(tilde(psi)(m x \/ (ℏ t)))^2$。\ 条件は $t >> m a^2 \/ ℏ$。]

    #strong[(2)]　#strong[運動量の分布]　ガウス関数 $ee^(-x^2 \/ (4 s^2))$ のフーリエ変換は $2 sqrt(pi) s ee^(-s^2 k^2)$ です（$ee^(-a x^2)$ の変換 $sqrt(pi \/ a) ee^(-k^2 \/ (4 a))$ で、$a = 1 \/ (4 s^2)$ としたもの）。関数を $d \/ 2$ だけ右へずらすと、変換には $ee^(-ii k d \/ 2)$ がかかります。左へずらせば $ee^(ii k d \/ 2)$ です。2つを足すと
    $ tilde(psi)(k) = 2 sqrt(pi) s N ee^(-s^2 k^2) (ee^(-ii k d \/ 2) + ee^(ii k d \/ 2)) = 4 sqrt(pi) s N ee^(-s^2 k^2) cos (k d) / 2 $
    で、運動量の分布は
    $ abs(tilde(psi)(k))^2 prop ee^(-2 s^2 k^2) cos^2 (k d) / 2 $
    です。運動量の分布が、もう縞の形をしています。

    #strong[位置の分布]　(1) の結果に $k = m x \/ (ℏ t)$ を入れます。
    $ abs(psi(x, t))^2 prop ee^(-x^2 \/ (2 Sigma^2)) cos^2 (m d x) / (2 ℏ t), quad Sigma = (ℏ t) / (2 m s) $
    指数は、$2 s^2 k^2 = 2 s^2 m^2 x^2 \/ (ℏ t)^2$ を $x^2 \/ (2 Sigma^2)$ とおいて $Sigma$ を決めました。$Sigma$ が包絡線の標準偏差です。

    $cos^2$ の山は、かっこの中が $pi$ の整数倍のところにあります。となりの山との間隔 $Delta$ は、$m d Delta \/ (2 ℏ t) = pi$ から
    $ Delta = (2 pi ℏ t) / (m d) $
    です。$plus.minus 1$ 標準偏差の範囲の幅は $2 Sigma$ なので、そこに見える縞の数は
    $ (2 Sigma) / Delta = (ℏ t) / (m s) dot (m d) / (2 pi ℏ t) = d / (2 pi s) $
    です。質量にも時刻にもよらず、スリットの形だけで決まります。

    #strong[スクリーンの上の縞]　距離 $D$ を速さ $v$ で進む時間は $t = D \/ v$ です。$2 pi ℏ = h$ と $lambda = h \/ (m v)$ を使うと
    $ Delta = (h D) / (m v d) = (lambda D) / d, quad Sigma = (ℏ D) / (2 m v s) = (lambda D) / (4 pi s) $
    です。縞の間隔は、光の2つのスリットの $lambda D \/ d$ と同じ式です。光でも、遠くの縞の振幅は、すき間の形のフーリエ変換でした。どちらも、出口での波の形のフーリエ変換を、遠くで見ているのです。

    #strong[数値]　$lambda = 6.63 times 10^(-34) \/ (6.64 times 10^(-27) times 1.0 times 10^3) approx 1.0 times 10^(-10)$~m、$t = 1.0 times 10^(-3)$~s です。
    $ Delta &= (1.0 times 10^(-10) times 1.0) / (1.0 times 10^(-6)) = 1.0 times 10^(-4) "m" \
      Sigma &= (1.055 times 10^(-34) times 1.0 times 10^(-3)) / (2 times 6.64 times 10^(-27) times 5.0 times 10^(-8)) approx 1.6 times 10^(-4) "m" $
    縞の間隔は 0.10 mm、包絡線の標準偏差は 0.16 mm で、縞の数は $1.0 \/ (2 pi times 0.050) approx 3.2$ 本です（図1）。

    「十分」の条件では、$a$ は初めの波動関数全体の広がりなので、$s$ ではなく $d$ を目安にします。
    $ (m d^2) / ℏ = (6.64 times 10^(-27) times (1.0 times 10^(-6))^2) / (1.055 times 10^(-34)) approx 6.3 times 10^(-5) "s" $
    $t = 1.0 times 10^(-3)$~s は、この約16倍なので、条件を満たしています。

    #zu([1], fig1, [スクリーンの上の確率密度（青）と包絡線（灰色の破線）。山の高さは、まん中を1とした。下の橙の帯は、(3) で $delta = 1 \/ 16$ のとき、右側の1〜3本目の山が動く範囲。まん中の山（点）は動かない。])

    #kotae[間隔 $2 pi ℏ t \/ (m d) = lambda D \/ d$（光と同じ式）、包絡線の標準偏差 $ℏ t \/ (2 m s)$、縞の数 $d \/ (2 pi s)$。\ ヘリウム原子では 0.10 mm、0.16 mm、約 3.2 本。$m d^2 \/ ℏ approx 6.3 times 10^(-5)$~s $<< t$。]

    #strong[(3)]　#strong[ぼやけ方]　まん中を0本目として、$n$ 本目の山の位置は
    $ x_n = n (lambda D) / d = (n h D) / (m d v) $
    で、速さ $v$ に反比例します。速さが $1 plus.minus delta$ 倍になると、$1 \/ (1 plus.minus delta) approx 1 minus.plus delta$ なので、山は $minus.plus n delta Delta$ だけ動きます。

    まん中の山（$n = 0$）は、どんな速さの原子でも $x = 0$ にできるので、ぼやけません。外の山ほど、速さによる位置のちがいが $n$ に比例して大きくなり、ぼやけます。$n$ 本目は、2つのスリットからの道のりの差が $n$ 波長になる場所なので、波長のちがいも $n$ 倍になって現れるのです。

    #strong[$delta$ の上限]　2本目の山が動く範囲の全体の幅は $2 times 2 delta Delta = 4 delta Delta$ です。これが $Delta \/ 4$ 以下なので
    $ 4 delta <= 1 / 4, quad delta <= 1 / 16 approx 0.06 $
    です。速さのばらつきを、約 6% 以下にそろえます。2本目の山（$x = 0.20$~mm）では、包絡線の指数が $-x^2 \/ (2 Sigma^2) approx -0.79$ なので、高さはまん中の約 0.45 倍です。まだ十分に見えます。

    #strong[説明を直す]　飛んでいるあいだ、原子に力ははたらきません。$tilde(psi)(k)$ の位相は回りますが、$abs(tilde(psi)(k))^2$ は変わりません。運動量の分布は、スリットを出た瞬間からずっと同じです。

    縞は、その分布に初めからあります。$cos(k d \/ 2) = 0$ となる運動量 $ℏ k$ は、2つのスリットからの波が打ち消し合うので、スリットを出た瞬間から、見つかる確率が0です。飛んでいるあいだに起こるのは、初め重なっていた成分が、それぞれの速さ $ℏ k \/ m$ で別々の場所へ分かれることだけです。

    #kotae[縞の位置が $1 \/ v$ に比例するので、まん中はぼやけず、$n$ 本目は $plus.minus n delta$ 本分ぼやける。2本目を $1 \/ 4$ 本分以下にするには $delta <= 1 \/ 16$、約 6% 以下。\ 縞は、スリットを出た瞬間の運動量の分布にもうあり、飛んでいるあいだに、それが位置の分布に写されるだけ。]
  ]
  #verify(
    unit: [$m a^2 \/ ℏ$ は kg·m² ÷ (J·s) $=$ s です。$psi$ の単位は $"m"^(-1 \/ 2)$ なので、$abs(tilde(psi))^2$ は m です。$m \/ (ℏ t)$ は 1/m² で、積の $abs(psi(x, t))^2$ は 1/m になります。],
    limit: [$d -> 0$ とすると、縞の間隔が限りなく広がって、包絡線だけが残ります。その標準偏差 $ℏ t \/ (2 m s)$ は、1つのガウス型の広がりの式 $s sqrt(1 + (ℏ t \/ (2 m s^2))^2)$ で $t$ を大きくした値と同じです。],
    number: [(1) の右辺を $x$ で積分し、$k = m x \/ (ℏ t)$ とおきかえると、$integral abs(tilde(psi)(k))^2 dif k \/ (2 pi) = 1$ です。全体の確率は、近似のあとでも1です。],
  )
  #pitfall[
    #slip([「十分」の条件の $a$ に、1つの山の幅 $s$ を使う], [$tilde(psi)$ の細かい縞 $cos(k d \/ 2)$ は、2つの山の間隔 $d$ で決まります。], [条件が $t >> m s^2 \/ ℏ approx 1.6 times 10^(-7)$~s になります。この10倍の時刻に (1) の式を使うと、包絡線は、原点を中心に標準偏差 0.25 μm の1つの山です。ところが、2つの山の中心は、まだ $plus.minus 0.50$~μm にあります。初めの配置とくらべると気づけます。])
    #slip([$psi$ の指数を $-x^2 \/ (2 s^2)$ として計算する], [標準偏差 $s$ は、$abs(psi)^2$ についての約束です。$psi$ の指数は、その半分の $-x^2 \/ (4 s^2)$ です。], [包絡線の標準偏差が $sqrt(2)$ 倍の 0.22 mm、縞の数が約 4.5 本になります。縞の間隔は $s$ によらないので、間隔だけを見ていると気づけません。確かめの「極限」のように、1つのガウス型の広がりの式とくらべると気づけます。])
    #slip([(3) で、ぼやけの幅を片側だけで数える], [速い原子は内側へ、遅い原子は外側へずれるので、全体の幅は片側の2倍です。], [$delta <= 1 \/ 8$、約 13% となります。図1の帯のように、速さが $1 - delta$ 倍と $1 + delta$ 倍の山を両方かくと、2本目の幅が縞の半分になっていて、気づけます。])
  ]
  #further[
    片方のスリットを通る波だけに位相 $alpha$ をつけると、運動量の分布は $cos^2 ((k d - alpha) \/ 2)$ の形になり、包絡線は動かずに、縞だけが $alpha \/ (2 pi)$ 本分動きます。1つの状態を位置でも運動量でも書ける、という見方は、第40巻第6節「位置表示と運動量表示」で一般の形にまとめます。
  ]
]
