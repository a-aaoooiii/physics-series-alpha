#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// |Z| の計算（ω は rad/s）。最後の項 25/(1 + iX)、X = k/ω − ωm の実部と虚部から
#let absz(w) = {
  let X = 1600 / w - 0.01 * w
  let d = 1 + X * X
  let re = 5 + 25 / d
  let im = -0.0004 * w - 25 * X / d
  calc.sqrt(re * re + im * im)
}
// 図2：(a) 0〜1000 rad/s の |Z|（点は与えられた値と山の頂上）、(b) 1.0e3〜1.0e4 rad/s の |Z|（縦を広げて描く）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0052
  let sy = 0.1
  xy-axes(x0: 0, x1: 1000, y0: 0, y1: 30, sx: sx, sy: sy, xt: (200, 400, 600, 800, 1000), yt: (5, 10, 20, 30), xl: [], yl: [$abs(Z)$（$Omega$）])
  content((500 * sx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega$（rad/s）])
  line((0, 5 * sy), (1000 * sx, 5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((400 * sx, 0), (400 * sx, 30 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(absz, 4, 1000, sx: sx, sy: sy, n: 240, stroke: (paint: c.orange, thickness: 1.4pt))
  for w in (100, 300, 400, 500, 800) { circle((w * sx, absz(w) * sy), radius: 0.065, fill: c.red, stroke: none) }
  content((430 * sx, 29.5 * sy), anchor: "west", lab(size: 8.5pt)[$omega_upright(m)$ で $30 thin Omega$])
  content((500 * sx, 3.85), anchor: "south", lab(size: 8.5pt)[(a)])
  // (b)
  let ox = 7.6
  let tx = 0.0005
  let ty = 0.38
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.15, 0), (ox + 10000 * tx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.15), (ox, 8 * ty + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 8 * ty + 0.41), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(Z)$（$Omega$）])
  content((ox + 5000 * tx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega$（rad/s）])
  for (w, t) in ((2500, [$2500$]), (5000, [$5000$]), (10000, [$10000$])) {
    line((ox + w * tx, -0.06), (ox + w * tx, 0.06), stroke: st)
    content((ox + w * tx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for y in (2, 4, 6, 8) {
    line((ox - 0.06, y * ty), (ox + 0.06, y * ty), stroke: st)
    content((ox - 0.12, y * ty), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  line((ox, 5 * ty), (ox + 10000 * tx, 5 * ty), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((ox + 2500 * tx, 0), (ox + 2500 * tx, 5 * ty), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(w => (ox + w * tx, absz(w) * ty), 760, 10000, n: 240, stroke: (paint: c.orange, thickness: 1.4pt))
  circle((ox + 2500 * tx, absz(2500) * ty), radius: 0.065, fill: c.red, stroke: none)
  content((ox + 2600 * tx, 4.55 * ty), anchor: "north-west", lab(size: 8.5pt)[ほぼ $R = 5.0 thin Omega$])
  content((ox + 5000 * tx, 3.85), anchor: "south", lab(size: 8.5pt)[(b)])
})

#solution([1], level: "sogo", title: [スピーカー：電流を動きに、動きを電流に], aim: [電流が力を生み、動きが起電力を生むことを1組の式で書き、電気の回路と力学の振動を1つの回路として解くこと。力学の部分が、電源からはどんな部品に見えるかを読むこと。], fuda: "20", back: [第1節の運動起電力と、導線が受ける力、第2節の磁束、第4節のレンツの法則とブレーキ、第5節の自己誘導、第6節のコイルのエネルギー、第7節のインピーダンスと共鳴])[
  #plan[
    電流とコイルの動きは、力 $B ell I$ と起電力 $-B ell v$ の2つで結ばれています。(1)(2) でこの2つを確かめたら、あとはいつも、「動く部分の運動方程式」と「コイルの回路の式」の2つを並べて考えます。

    (3) は電源のない場合、(4) は電流が一定になった場合、(5) からは交流の場合です。交流では、運動方程式から速度を電流で表して回路の式に入れると、力学の部分がインピーダンスの1つの項になります。(6)〜(8) は、その項がいつ大きくなり、何と打ち消し合うかを読みます。
  ]
  #solve[
    #strong[(1)]　#strong[力]。軸から遠ざかる向きを $bold(e)_s$、$x$ の正の側から見て反時計回りの向きを $bold(e)_phi$ とします。$bold(e)_s$、$bold(e)_phi$、$bold(e)_x$ はこの順に右手の関係にあり、$bold(e)_s times bold(e)_phi = bold(e)_x$ です。磁場は $-B bold(e)_s$ です。

    コイルの小さな部分 $dif l$ が受ける力は
    $ I dif l thin bold(e)_phi times (-B bold(e)_s) = I B dif l thin bold(e)_s times bold(e)_phi = I B dif l thin bold(e)_x $
    で、どこでも $+x$ の向きです。導線の長さ $ell$ だけ足して、力は $+B ell I$ です。

    #strong[起電力]。コイルが $+x$ の向きに速度 $v$ で動くと、導線の中の電荷は、単位電荷あたり
    $ v bold(e)_x times (-B bold(e)_s) = -v B bold(e)_x times bold(e)_s = -v B bold(e)_phi $
    の力を受けます（$bold(e)_x times bold(e)_s = bold(e)_phi$）。電流の正の向きと逆なので、長さ $ell$ だけ足した起電力は $-B ell v$ です。

    #strong[仕事率]。力がコイルの動きにする仕事率は $B ell I v$、起電力が電流にする仕事率は $-B ell v I$ で、和は0です。磁場は仕事をしません。電流から取り去った分のエネルギーを、そのまま動きに渡しています（動きから電流へ渡すときも同じです）。

    #kotae[力は $+B ell I$、起電力は $-B ell v$。仕事率の和は0で、磁場は、電流と動きのあいだでエネルギーを受け渡すだけ。]

    #strong[(2)]　コイルの半径を $a$、巻き数を $N$ とすると、$ell = 2 pi a N$ です。輪1つを通る、$+x$ の向きの磁束を $Phi_1$ とします。電流の正の向きとは、右ねじの関係です。

    輪の位置と、そこから $dif x$ だけ右の位置に円板をとり、そのあいだの円筒を考えます。磁場の発散は0なので、閉じた面から出る流束は0です。右の円板から出る分、左の円板から入る分、側面から出る分を足します。側面では磁場が内向きなので、出る分は $-B times 2 pi a dif x$ です。
    $ Phi_1 (x + dif x) - Phi_1 (x) - 2 pi a B dif x = 0, quad "つまり" quad (dif Phi_1) / (dif x) = 2 pi a B $
    コイルが右へ動くと、側面から入る分だけ磁束が増えます。$N$ 個の輪の起電力は
    $ -N (dif Phi_1) / (dif t) = -N (dif Phi_1) / (dif x) (dif x) / (dif t) = -2 pi a N B v = -B ell v $
    で、(1) と一致します。

    #kotae[輪が $dif x$ 動くと、磁束は側面から入る $2 pi a B dif x$ だけ増える。$N$ 個の輪で起電力は $-B ell v$。]

    #strong[(3)]　#strong[電流が流れないとき]。動く部分の運動方程式は $m thin upright(d) v \/ upright(d) t = -b v - k x$ で、減衰係数 $gamma = b \/ m$、角振動数 $omega_upright(m) = sqrt(k \/ m)$ の減衰振動です。
    $ omega_upright(m) = sqrt((1.6 times 10^3) / 0.010) = 400 "rad/s", quad Q = omega_upright(m) / gamma = (m omega_upright(m)) / b = (0.010 times 400) / 1.0 = 4.0 $

    #strong[短い導線でつないだとき]。回路の起電力は $-B ell v$ だけなので、電流は $I = -B ell v \/ R$ です。コイルは力 $B ell I = -(B^2 ell^2 \/ R) v$ を受け、抵抗力の係数が $b$ から
    $ b + (B^2 ell^2) / R = 1.0 + 25 / 5.0 = 6.0 "kg/s" $
    に増えます。Q値は $4.0 \/ 6.0 approx 0.67$ です。

    コイルが動くと誘導電流が流れます。レンツの法則から、その向きは、コイルが受ける力が動きを妨げる向きです。端子を開いておくと、起電力はあっても電流が流れないので、この力ははたらきません。つなぐだけで、1往復する前に、ゆれはほとんど消えるようになります。

    #kotae[電流が流れないとき 4.0、短い導線でつなぐと 0.67。誘導電流が、速さに比例するブレーキの力 $-(B^2 ell^2 \/ R) v$ を加える。]

    #strong[(4)]　#strong[おさまったあと]。$v = 0$ なので、起電力 $-B ell v$ は0です。電流も変わらないので、自己誘導の分も0です。電流は、手で止めていたときと同じ $10 \/ 5.0 = 2.0$~A に戻ります。磁場の力とばねの力のつり合い $B ell I = k x$ から
    $ x = (B ell I) / k = (5.0 times 2.0) / (1.6 times 10^3) = 6.25 times 10^(-3) "m" $
    で、約 6.3 mm です。ばねのエネルギーは
    $ 1 / 2 k x^2 = 1 / 2 times 1.6 times 10^3 times (6.25 times 10^(-3))^2 approx 3.1 times 10^(-2) "J" $
    です。手で止めていたときのコイルのエネルギーの、約40倍です。

    #strong[どこから来たか]。電流が 2.0 A に戻るので、コイルのエネルギーも $8.0 times 10^(-4)$~J のままで、減っていません。出どころは電池です。動いているあいだ、電池は起電力 $-B ell v$ に逆らって電流を流します。その分の仕事が、(1) で見たように動く部分に渡り、ばねのエネルギーと、抵抗力 $-b v$ で出る熱になりました。

    #kotae[電流 2.0 A、ずれ 6.3 mm、ばねのエネルギー $3.1 times 10^(-2)$~J。\ コイルのエネルギーは変わらず、ばねの分は電池の仕事から来ている。]

    #strong[(5)]　電流、速度、ずれの複素振幅を $tilde(I)$、$tilde(v)$、$tilde(x)$ とします。$v = upright(d) x \/ upright(d) t$ から $tilde(v) = -ii omega tilde(x)$、つまり $tilde(x) = ii tilde(v) \/ omega$ です。運動方程式
    $ m (dif v) / (dif t) = B ell I - b v - k x $
    は $-ii omega m tilde(v) = B ell tilde(I) - b tilde(v) - ii k tilde(v) \/ omega$ になり、$tilde(v)$ について解くと
    $ tilde(v) = (B ell tilde(I)) / (b - ii omega m + ii k \/ omega) $

    回路の式は、起電力の合計が $R I$ に等しいことから
    $ cal(E) - L (dif I) / (dif t) - B ell v = R I, quad "複素振幅では" quad cal(E)_0 = (R - ii omega L) tilde(I) + B ell tilde(v) $
    です。上の $tilde(v)$ を入れて $tilde(I)$ で割ると、求める式になります。
    $ Z = cal(E)_0 / tilde(I) = R - ii omega L + (B^2 ell^2) / (b - ii omega m + ii k \/ omega) $

    #kotae[運動方程式から $tilde(v)$ を $tilde(I)$ で表し、回路の式の起電力 $-B ell v$ に入れると、動く部分が $Z$ の最後の項になる。]

    #strong[(6)]　$omega = omega_upright(m)$ では、$omega m = k \/ omega$ なので、最後の項の分母は $b$ だけになります。その値は $B^2 ell^2 \/ b = 25 thin Omega$ です。$omega L = 400 times 4.0 times 10^(-4) = 0.16 thin Omega$ は小さいので
    $ abs(Z) = abs(5.0 + 25 - 0.16 ii) approx 30 thin Omega $
    です。止めたときの $5.0 thin Omega$ の6倍です。

    電源の仕事率の平均は $abs(tilde(I))^2 op("Re") Z \/ 2$ です。このうち $R$ の分がコイルの導線の熱、最後の項の実部の分が動く部分に渡る仕事です。割合は $25 \/ (5.0 + 25) approx 0.83$ です。動く部分に渡った分の行き先は、抵抗力 $-b v$ で、多くは支えの熱に、残りが音になります。

    グラフは図2(a) です。0 rad/s では $R$ に近く、$omega_upright(m)$ で鋭い山になり、また $R$ の近くまで下がります。

    #zu([2], fig2, [$abs(Z)$ のグラフ。(a) $omega_upright(m) = 400$~rad/s に山がある。赤い点は、問題文の4つの値と、山の頂上。(b) もっと高い角振動数。縦の目盛りを広げてある。$2.5 times 10^3$~rad/s のあたりで $R$ に近い値まで下がり、そのあとは $omega L$ とともに増える。])

    #kotae[$abs(Z) = 30 thin Omega$、動く部分に渡る割合は約 83%。グラフは図2(a)。]

    #strong[(7)]　最後の項を $Z'$ とおきます。分母に3つの項があるので、逆数をとると、3つの項の和になります。
    $ 1 / Z' = b / (B^2 ell^2) - ii omega m / (B^2 ell^2) + ii / omega k / (B^2 ell^2) $

    いっぽう、抵抗 $R'$、コイル $L'$、コンデンサー $C'$ を並列につなぐと、3つの両端のポテンシャルの差は同じで、電流は3つの和です。コイルのインピーダンスは $-ii omega L'$、コンデンサーは $ii \/ (omega C')$ なので、全体のインピーダンスの逆数は
    $ 1 / R' - ii omega C' + ii / (omega L') $
    です。2つは同じ形です。項ごとに比べると、$b$ の項が抵抗、$m$ の項がコンデンサー、$k$ の項がコイルにあたります。
    $ R' &= (B^2 ell^2) / b = 25 / 1.0 = 25 thin Omega \
      C' &= m / (B^2 ell^2) = 0.010 / 25 = 4.0 times 10^(-4) "F" \
      L' &= (B^2 ell^2) / k = 25 / (1.6 times 10^3) approx 1.6 times 10^(-2) "H" $

    ばねにつけた物体と RLC回路の対応では、質量はコイルにあたりました。ここで役が入れかわるのは、$B ell$ を通すと、電流が力に、速度が起電力に対応するからです。$m thin upright(d) v \/ upright(d) t =$（力）は、コンデンサーの「静電容量 $times$ ポテンシャルの差の変わる割合 $=$ 電流」と同じ形です。

    #kotae[抵抗 $25 thin Omega$、コンデンサー $4.0 times 10^(-4)$~F、コイル $1.6 times 10^(-2)$~H の並列。質量はコンデンサーにあたる。]

    #strong[(8)]　$omega$ が $omega_upright(m)$ よりずっと大きいと、最後の項の分母では $-ii omega m$ がいちばん大きくなります。$b$ と $k \/ omega$ を無視すると
    $ Z approx R - ii omega L + (B^2 ell^2) / (-ii omega m) = R - ii (omega L - (B^2 ell^2) / (omega m)) $
    です。かっこの中が0になるとき、$abs(Z)$ は $R$ まで下がります。その角振動数は
    $ omega_upright(e) = (B ell) / sqrt(m L) = 5.0 / sqrt(0.010 times 4.0 times 10^(-4)) = 5.0 / (2.0 times 10^(-3)) = 2.5 times 10^3 "rad/s" $
    です。$omega_upright(m)$ の約6倍なので、無視してよかったことも確かめられます。

    これは、コイルの $L$ と、質量にあたるコンデンサー $C'$ が打ち消し合う共鳴です。実際に、$C' = m \/ (B^2 ell^2)$ を入れると、$omega_upright(e) = 1 \/ sqrt(L C')$ になっています。

    速度の振幅は $abs(tilde(v)) = B ell abs(tilde(I)) \/ (omega m)$ なので、$omega = omega_upright(e)$ では
    $ 1 / 2 m abs(tilde(v))^2 = (B^2 ell^2) / (2 omega_upright(e)^2 m) abs(tilde(I))^2 = 1 / 2 L abs(tilde(I))^2 $
    で、運動エネルギーの最大とコイルのエネルギーの最大が等しくなります。$tilde(v)$ と $tilde(I)$ の位相は4分の1周期ずれているので、一方が最大のとき他方は0です。エネルギーは、コイルの磁場と、動く部分の運動のあいだを行き来しています。

    #kotae[$B ell \/ sqrt(m L) = 2.5 times 10^3$~rad/s。エネルギーは、コイルの磁場と、動く部分の運動エネルギーのあいだを行き来する。]
  ]
  #verify(
    unit: [$B ell$ の単位 T·m は、力の式から N/A、起電力の式から V·s/m です。2つをかけた $B^2 ell^2$ を $b$（N·s/m）で割ると、(N/A)·(V·s/m) ÷ (N·s/m) $=$ V/A $=$ Ω になり、$R$ と足せます。],
    limit: [$omega -> 0$ では、最後の項の分母の $k \/ omega$ が限りなく大きくなり、$Z -> R$ です。止まったコイルに一定の電流が流れる (4) と合います。$m -> infinity$ や $b -> infinity$（手で止める）では最後の項が消え、抵抗とコイルだけの $Z = R - ii omega L$ に戻ります。],
    number: [500 rad/s では、最後の項の分母は $1.0 - 5.0 ii + 3.2 ii = 1.0 - 1.8 ii$ で、項の値は約 $5.9 + 10.6 ii$ です。$5.0 - 0.20 ii$ を足すと $10.9 + 10.4 ii$、大きさは 15 $Omega$ で、問題文の値と一致します。$omega_upright(e)$ では、近似せずに計算しても $abs(Z) = 5.04 thin Omega$ です。谷の底は平らで、近似せずに最小を探すと $2.8 times 10^3$~rad/s のあたりですが、$abs(Z)$ の違いは 0.1% ほどです。],
  )
  #pitfall[
    #slip([起電力も $+B ell v$ とする], [力と起電力の符号が同じだと、電流と動きの両方が仕事を受け取ることになります。], [短い導線でつないだときの抵抗力の係数が $1.0 - 5.0 = -4.0$~kg/s になり、(3) で、電源もないのにゆれが育っていきます。])
    #slip([鳴っているときの電流を、止めたときの抵抗 $5.0 thin Omega$ から求める], [動いているコイルには起電力 $-B ell v$ があり、電流を妨げます。], [$omega_upright(m)$ で振幅 10 V なら 2.0 A となりますが、本当は $10 \/ 30 approx 0.33$~A です。(6) の山がなくなることで気づけます。])
    #slip([(7) で、質量をコイルにあてはめる], [ここでは速度が起電力に対応し、$m$ の項は $1 \/ Z'$ の中で $omega$ に比例します。並列の部品でこの形になるのはコンデンサーです。], [コイルの枝なら、$1 \/ Z'$ の中の項は、$omega$ を大きくすると0に近づきます。式では反対に大きくなっていき、$Z'$ が0に近づきます。重い振動板が、速いゆれについていけないことに対応しています。])
  ]
  #further[
    同じ装置に音をあてて振動板をゆらすと、起電力 $-B ell v$ が端子に現れ、マイクになります。また、$abs(Z)$ の山の位置と高さを測ると、分解しなくても、動く部分の質量やばねのようすがわかります。知っているおもりを振動板につけて、山の動き方を見ればよいのです。
  ]
]
