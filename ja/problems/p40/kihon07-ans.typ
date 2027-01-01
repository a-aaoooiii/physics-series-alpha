#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x φ の端での値。左：無限井戸の x φ_2（両端で0）。右：リングの x φ_1 の実部 x cos(2πx/L)（x = 0 で 0、x = L で L）。縦の大きさは見やすくそろえた
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.3, 1.0)
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, f, col, ttl) = {
    line((ox - 0.12, 0), (ox + sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.05), (ox, 1.35), stroke: st)
    line((ox + sx, -1.05), (ox + sx, 1.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((ox + sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    line(..range(0, 121).map(i => { let s = i / 120; (ox + s * sx, f(s) * sy) }), stroke: (paint: col, thickness: 1.3pt))
    for v in (0, 1) { circle((ox + v * sx, f(v) * sy), radius: 0.07, fill: col, stroke: none) }
    content((ox - 0.1, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
    content((ox + sx + 0.08, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$L$])
    content((ox + sx / 2, 1.5), anchor: "south", lab(size: 8.5pt, ttl))
  }
  panel(0, s => 1.25 * s * calc.sin(2 * calc.pi * s), c.blue, [無限井戸の $x phi_2$：両端で0])
  panel(5.6, s => s * calc.cos(2 * calc.pi * s), c.orange, [リングの $x phi_1$（実部）：継ぎ目でとぶ])
})

#solution([7], level: "kihon", title: [位置の行列要素から、運動量の行列要素を出す], aim: [交換子をエネルギー固有ケットではさむと、行列要素どうしの関係が出ることと、その導き方がどこで使えなくなるかを、端の項で見きわめること。], fuda: "40-4, 40-7, 38-7", back: [第4節の行列要素、第7節の交換子の計算、第38巻第7節の無限井戸の固有関数])[
  #plan[$[hat(x), hat(H)] = hat(x) hat(H) - hat(H) hat(x)$ を $chevron.l j|$ と $|k chevron.r$ ではさみます。$hat(H)$ は、右の $|k chevron.r$ にかかれば $E_k$、左の $chevron.l j|$ へ移せば $E_j$ という数になります。(3) では、この「左へ移す」ところで、部分積分の端の項が消えるかどうかを調べます。]
  #solve[
    #strong[(1)]　交換子を $chevron.l j|$ と $|k chevron.r$ ではさみます。第1項では $hat(H) |k chevron.r = E_k |k chevron.r$ を使い、第2項では、エルミートな $hat(H)$ を左へ移して $chevron.l j|hat(H) = E_j chevron.l j|$ を使います。
    $ chevron.l j|(hat(x) hat(H) - hat(H) hat(x))|k chevron.r = E_k x_(j k) - E_j x_(j k) = (E_k - E_j) x_(j k) $
    一方、右辺の $ii ℏ hat(p) \/ m$ をはさむと、$(ii ℏ \/ m) p_(j k)$ です。2つを等しいとおき、$m \/ (ii ℏ) = -ii m \/ ℏ$ をかけると
    $ p_(j k) = -(ii m) / ℏ (E_k - E_j) x_(j k) = (ii m) / ℏ (E_j - E_k) x_(j k) $
    となります。$j = k = n$ とすると $E_n - E_n = 0$ なので、期待値は $p_(n n) = 0$ です。
    #kotae[交換子をはさむと $(E_k - E_j) x_(j k) = (ii ℏ \/ m) p_(j k)$。束縛状態では $chevron.l p chevron.r = 0$。]

    #strong[(2)]　$E_1 - E_2 = -3 pi^2 ℏ^2 \/ (2 m L^2)$ を入れます。
    $ p_(12) = (ii m) / ℏ (-(3 pi^2 ℏ^2) / (2 m L^2)) (-(16 L) / (9 pi^2)) = (8 ii ℏ) / (3 L) $
    次に、直接計算します。$phi'_2 = sqrt(2 \/ L) (2 pi \/ L) cos (2 pi x \/ L)$ なので、$u = pi x \/ L$ と置換すると
    $ integral_0^L phi_1 (-ii ℏ phi'_2) dif x = -ii ℏ dot 2 / L dot (2 pi) / L dot L / pi integral_0^pi sin u cos 2 u dif u = -(4 ii ℏ) / L integral_0^pi sin u cos 2 u dif u $
    です。$cos 2 u = 2 cos^2 u - 1$ とし、$cos^2 u sin u$ の原始関数が $-(cos^3 u) \/ 3$ であることを使うと
    $ integral_0^pi (2 cos^2 u sin u - sin u) dif u = 4 / 3 - 2 = -2 / 3 $
    です。$-(4 ii ℏ \/ L)(-2 \/ 3) = 8 ii ℏ \/ (3 L)$ で、一致します。
    #kotae[どちらの計算でも $p_(12) = 8 ii ℏ \/ (3 L)$。]

    #strong[(3)]　使えないのは、第2項で $hat(H)$ を左の $chevron.l j|$ へ移すところです。$hat(H)$ が右のケットの上にあるとき、相手は $g(x) = x phi_1 (x)$ です。$hat(H)$ を左へ移すには部分積分を2回して、そのたびに端の項が消えなければなりません。
    $ integral_0^L phi_1^* (-ℏ^2 / (2 m) g'') dif x = -ℏ^2 / (2 m) [phi_1^* g' - (phi_1^*)' g]_0^L + integral_0^L (-ℏ^2 / (2 m) phi''_1)^* g dif x $
    リングでは、$x = 0$ と $x = L$ は同じ点です。そこで値も傾きもつながる関数どうしなら、上端と下端の値が同じになって、端の項は消えます。ところが $g = x phi_1$ は、$x = 0$ で0、$x = L$ で $L phi_1 (L)$ なので、継ぎ目でとびます（図1の右）。

    #zu([1], fig-k07, [$hat(x)$ をかけた関数の、両端での値。縦の大きさは見やすくそろえた。])

    端の項を計算します。$q = 2 pi \/ L$ とおくと、$phi'_1 = ii q phi_1$、$g' = (1 + ii q x) phi_1$ です。$|phi_1|^2 = 1 \/ L$ から
    $ phi_1^* g' - (phi_1^*)' g = 1 / L (1 + ii q x + ii q x) = 1 / L (1 + 2 ii q x) $
    で、上端と下端の差は $2 ii q$ です。端の項は $-(ℏ^2 \/ (2 m)) dot 2 ii q = -ii ℏ p_1 \/ m$ となり、0ではありません（$ℏ q = p_1$）。

    この項を入れると、$chevron.l hat(H) hat(x) chevron.r$ は $E chevron.l x chevron.r - ii ℏ p_1 \/ m$ です（$E$ は $phi_1$ のエネルギー）。$chevron.l hat(x) hat(H) chevron.r = E chevron.l x chevron.r$ から引くと $ii ℏ p_1 \/ m$ が残り、$chevron.l p chevron.r = p_1$ と、正しい答えに戻ります。

    無限井戸では、$x phi_k$ は $x = 0$ でも $x = L$ でも0です（図1の左）。$phi_j$ も両端で0なので、端の項は、値と傾きの積のどちらも0になって消えます。直線の上の束縛状態でも、遠くで0に近づくので、同じように消えます。
    #kotae[$hat(H)$ を左へ移すところ。$x phi_1$ は継ぎ目でつながらず、端の項 $-ii ℏ p_1 \/ m$ が残る。\ 無限井戸では、$x phi_k$ も $phi_j$ も両端で0なので、端の項が消える。]
  ]
  #verify(
    unit: [右辺は $m E x \/ ℏ$ の形です。kg × J × m ÷ (J·s) = kg·m/s で、運動量の単位になります。],
    number: [調和振動子でも試します。$phi_1 = sqrt(2) (x \/ ell) phi_0$ なので $x phi_0 = ell phi_1 \/ sqrt(2)$、つまり $x_(10) = ell \/ sqrt(2)$ です。これと $E_1 - E_0 = ℏ omega$ を (1) の式に入れると、下の左の値になります。また、$phi_0$ は $ee^(-x^2 \/ (2 ell^2))$ の形で、$phi'_0 = -(x \/ ell^2) phi_0 = -phi_1 \/ (sqrt(2) ell)$ です。$-ii ℏ$ をかけて直接求めると、右の値になります。
      $ p_(10) = (ii m omega ell) / sqrt(2), quad p_(10) = (ii ℏ) / (sqrt(2) ell) $
      $ell^2 = ℏ \/ (m omega)$ なので、2つは等しくなります。],
  )
  #pitfall[
    #slip([(1) を、どんなエネルギー固有状態にも使って、「エネルギーの決まった状態では、いつも $chevron.l p chevron.r = 0$」とする], [$hat(x)$ をかけた関数が、端の条件を満たさなくなることがあります。$hat(H)$ がエルミートであることは、端の条件を満たす関数どうしでだけ言えます。], [リングを1つの向きに回る $phi_1$ で、$chevron.l p chevron.r = p_1 != 0$ とくらべれば気づけます。リングでも、値と傾きが継ぎ目でつながる関数をかけるだけなら、端の項は残りません。])
    #slip([(2) で、$E_1 - E_2$ と $E_2 - E_1$ を取りちがえて、$p_(12) = -8 ii ℏ \/ (3 L)$ とする], [交換子をはさんだ段では $(E_k - E_j) x_(j k)$ で、右のケットの番号が前です。これを $ii ℏ \/ m$ で割るとき、$1 \/ ii = -ii$ のマイナスで差の順番が入れかわり、左のブラの番号が前に来ます。], [$p_(12)$ と $p_(21)$ を取りちがえたことになります。$p_(21) = p_(12)^*$ なので、大きさだけを見ていると気づけません。(2) の直接の積分とくらべると、符号の違いが見つかります。])
  ]
  #further[(1) は、古典の $p = m upright(d) x \/ upright(d) t$ を、行列要素で書いたものです。時間がたつと、$x_(j k)$ には $ee^(ii (E_j - E_k) t \/ ℏ)$ がかかるので、時刻で微分して質量をかけると、ちょうど $(ii m \/ ℏ) (E_j - E_k)$ 倍になります。原子が光を吸うときの起こりやすさを決めるのは、この $x_(j k)$ です。第44巻第3節「光の吸収と放出」で使います。]
]
