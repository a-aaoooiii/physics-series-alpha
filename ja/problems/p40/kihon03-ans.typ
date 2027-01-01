#import "/template/companion.typ": *

#solution([3], level: "kihon", title: [確率から、状態を読みもどす], aim: [基底を変えて測ると、別の情報が得られることを使い、確率の組から状態を1つに決めること。], fuda: "40-3", back: [第3節のブラとケットの内積、確率 $|chevron.l n|psi chevron.r|^2$])[
  #plan[$|1 chevron.r$ が出る確率は $cos^2 theta$ なので、$theta$ がわかります。$lr(|+ chevron.r)$ の確率からは $cos delta$ がわかりますが、余弦だけでは $delta$ の符号が決まりません。(2) では、ブラを作るときに係数を共役にすることに気をつけて、$sin delta$ をふくむ確率を作ります。]
  #solve[
    #strong[(1)]　$|1 chevron.r$ の確率から $cos^2 theta = 1 \/ 4$ です。$0 <= theta <= pi \/ 2$ なので $cos theta = 1 \/ 2$、$theta = 60 degree$ です。このとき $sin theta cos theta = sqrt(3) \/ 4$ なので、$lr(|+ chevron.r)$ の確率の式は
    $ 1 / 2 + sqrt(3) / 4 cos delta = 7 / 8 quad "より" quad cos delta = 3 / 8 dot 4 / sqrt(3) = sqrt(3) / 2 $
    です。$-pi < delta <= pi$ で余弦が $sqrt(3) \/ 2$ になるのは、$delta = 30 degree$ と $delta = -30 degree$ の2つです。
    #kotae[$theta = 60 degree$、$delta = plus.minus 30 degree$。]

    #strong[(2)]　ブラでは、数が共役になります。
    $ chevron.l chi_+| = 1 / sqrt(2) (chevron.l 1| - ii chevron.l 2|), quad chevron.l chi_+|psi chevron.r = 1 / sqrt(2) (cos theta - ii ee^(ii delta) sin theta) $
    確率は、この絶対値の2乗です。$|a + b|^2 = |a|^2 + |b|^2 + 2 op("Re") (a^* b)$ を使うと
    $ |chevron.l chi_+|psi chevron.r|^2 = 1 / 2 (cos^2 theta + sin^2 theta + 2 cos theta sin theta op("Re") (-ii ee^(ii delta))) $
    です。$-ii ee^(ii delta) = -ii cos delta + sin delta$ の実部は $sin delta$ なので、次のようになります。
    $ |chevron.l chi_+|psi chevron.r|^2 = 1 / 2 + sin theta cos theta sin delta $
    $sin theta cos theta = sqrt(3) \/ 4$、$sin (plus.minus 30 degree) = plus.minus 1 \/ 2$ を入れると、$delta = 30 degree$ なら $1 \/ 2 + sqrt(3) \/ 8 approx 0.717$、$delta = -30 degree$ なら $1 \/ 2 - sqrt(3) \/ 8 approx 0.283$ です。2つははっきり違うので、この測定で $delta$ が1つに決まります。

    #align(center, table(
      columns: 3, stroke: none, inset: (x: 10pt, y: 4.5pt), align: (left, center, center),
      fill: (_, y) => if y == 0 { c.gray-l } else { none },
      [出る状態], [$delta = 30 degree$], [$delta = -30 degree$],
      [$|1 chevron.r$], [$1 \/ 4$], [$1 \/ 4$],
      [$lr(|+ chevron.r)$], [$7 \/ 8$], [$7 \/ 8$],
      [$|chi_+ chevron.r$], [$0.717$], [$0.283$],
    ))
    #kotae[$1 \/ 2 + sin theta cos theta sin delta$。$delta = 30 degree$ なら $1 \/ 2 + sqrt(3) \/ 8 approx 0.717$、\ $delta = -30 degree$ なら $1 \/ 2 - sqrt(3) \/ 8 approx 0.283$。]

    #strong[(3)]　測ると、状態は出た結果の状態に変わります。たとえば、(1) の1つめの測定をした粒子は、$|1 chevron.r$ か $|2 chevron.r$ になっていて、$theta$ も $delta$ も残っていません。その粒子を $lr(|plus.minus chevron.r)$ で測っても、$lr(|+ chevron.r)$ の確率は、どちらの場合も $1 \/ 2$ です。もとの状態のことを知るには、まだ測っていない粒子を使わなければなりません。

    決められないのは、全体にかかる位相です。$|psi chevron.r$ を $ee^(ii gamma) |psi chevron.r$（$gamma$ は実数）に変えても、どんな基底のケット $|n chevron.r$ でも $|chevron.l n|ee^(ii gamma) psi chevron.r|^2 = |chevron.l n|psi chevron.r|^2$ で、どの確率も変わらないからです。そこで、$|1 chevron.r$ の係数が0以上の実数になるように、全体の位相を選んでおきます。この選び方で失われる情報はなく、残る数は $theta$ と $delta$ の2つだけです。
    #kotae[測った粒子は、出た結果の状態に変わり、$theta$ と $delta$ の情報が消えるから。\ 決められないのは全体の位相。どの確率にも現れないので、$|1 chevron.r$ の係数を0以上の実数にそろえてよい。]
  ]
  #verify(
    limit: [$theta = 0$ では、状態は $|1 chevron.r$ です。式の確率は、どちらも $delta$ によらず $1 \/ 2$ になります。$|2 chevron.r$ の成分がなければ、$delta$ は意味をもたないので、これで合っています。],
    number: [3つの確率を2倍して1を引いた数は、順に $cos 2 theta$、$sin 2 theta cos delta$、$sin 2 theta sin delta$ です。だから、この3つの数の2乗の和は、必ず1になります。求めた値では $-1 \/ 2$、$3 \/ 4$、$plus.minus sqrt(3) \/ 4$ で、$1 \/ 4 + 9 \/ 16 + 3 \/ 16 = 1$ と合います。],
  )
  #pitfall[
    #slip([ブラ $chevron.l chi_+|$ を $(chevron.l 1| + ii chevron.l 2|) \/ sqrt(2)$ とする], [ケットの数は、ブラでは共役になります。$ii$ は $-ii$ に変わります。], [確率が $1 \/ 2 - sin theta cos theta sin delta$ となり、2つの候補を逆に選んでしまいます。$|psi chevron.r = |chi_+ chevron.r$（$theta = 45 degree$、$delta = 90 degree$）を入れると、1になるはずの確率が0になるので、気づけます。])
    #slip([(1) の1つめの測定をしたあとの粒子を、$lr(|plus.minus chevron.r)$ の測定に使い回す], [1回測った粒子は、もう $|psi chevron.r$ ではありません。], [$lr(|+ chevron.r)$ の確率が $1 \/ 2$ になって $delta = plus.minus 90 degree$ と出ます。すると (2) の確率は $1 \/ 2 plus.minus sqrt(3) \/ 4$ のはずですが、使い回した粒子では (2) も $1 \/ 2$ になり、つじつまが合いません。])
  ]
  #further[確かめに出てきた3つの数は、2乗の和が1なので、半径1の球面の上の1点を表します。2つの状態の重ね合わせを、球面の上の点として扱うと、測定や時間発展が図で見えるようになります。この見方は第62巻第1節「量子ビット」で使います。]
]
