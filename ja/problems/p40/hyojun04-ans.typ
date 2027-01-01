#import "/template/companion.typ": *

#solution([4], level: "hyojun", title: [縮退はどこから来るか：輪になった4つの井戸], aim: [「交換しない2つの演算子が、どちらも $hat(H)$ と交換すると縮退が出る」ことを、自分で示して使うこと。行列を対角化せずに、ずらす演算子の固有値からエネルギーを出すこと。], fuda: "40-4, 40-5, 40-7, 40-8", back: [第7節の、交換すれば固有状態を共有できること、第4節の演算子の行列表示、第5節の完全性、第8節の時間発展演算子])[
  #plan[
    (1) は、裏返して考えます。もし縮退がなければ、$hat(H)$ の固有ケットは、$hat(A)$ の固有ケットでも $hat(B)$ の固有ケットでもあります。同じ基底で両方が対角になれば、交換するはずです。

    4つの井戸では、$hat(H) = -Delta (hat(S) + hat(S)^(-1))$ と書けることに注目します。$hat(S)$ を4回かけるともとにもどるので、$hat(S)$ の固有値は4乗して1になる数だけです。4行4列の固有方程式を解かずに済みます。
  ]
  #solve[
    #strong[(1)]　縮退した準位が1つもないと仮定します。$hat(H)$ の固有ケット $|E_n chevron.r$ は正規直交基底です。$hat(A)$ が $hat(H)$ と交換するので
    $ hat(H) hat(A) |E_n chevron.r = hat(A) hat(H) |E_n chevron.r = E_n hat(A) |E_n chevron.r $
    です。$hat(A) |E_n chevron.r$ も、固有値 $E_n$ のケット（または0）です。縮退がないので、$|E_n chevron.r$ の数倍しかありません。そこで $hat(A) |E_n chevron.r = a_n |E_n chevron.r$ と書けます。同じ理由で、$hat(B) |E_n chevron.r = b_n |E_n chevron.r$ です。すると、どの $n$ でも
    $ hat(A) hat(B) |E_n chevron.r = a_n b_n |E_n chevron.r = hat(B) hat(A) |E_n chevron.r $
    です。基底のすべてのケットで $[hat(A), hat(B)] |E_n chevron.r = 0$ なので、どんな状態にかけても0で、$[hat(A), hat(B)] = 0$ です。これは $[hat(A), hat(B)] != 0$ に反します。したがって、縮退した準位があります。
    #kotae[縮退がなければ、$hat(H)$ の固有ケットが $hat(A)$ と $hat(B)$ の両方の固有ケットになり、2つは交換してしまう。]

    #strong[(2)]　演算子は、基底のケットをどこへ移すかで決まります。$|n chevron.r$ に、2通りの順番でかけて比べます。$hat(S)$ については
    $ hat(H) hat(S) |n chevron.r = -Delta (|n + 2 chevron.r + |n chevron.r) = hat(S) hat(H) |n chevron.r $
    で、交換します。$hat(M)$ については、$hat(M) |n plus.minus 1 chevron.r = lr(|-n minus.plus 1 chevron.r)$ なので
    $ hat(H) hat(M) |n chevron.r = -Delta (lr(|-n + 1 chevron.r) + lr(|-n - 1 chevron.r)) = hat(M) hat(H) |n chevron.r $
    で、これも交換します。$hat(S)$ と $hat(M)$ では
    $ hat(S) hat(M) |n chevron.r = lr(|-n + 1 chevron.r), quad hat(M) hat(S) |n chevron.r = lr(|-n - 1 chevron.r) $
    です。$n = 0$ では、順に $|1 chevron.r$ と $|3 chevron.r$ なので、2つは等しくありません。
    #kotae[$hat(H) hat(S) = hat(S) hat(H)$、$hat(H) hat(M) = hat(M) hat(H)$。\ $hat(S) hat(M) |0 chevron.r = |1 chevron.r$、$hat(M) hat(S) |0 chevron.r = |3 chevron.r$ で、$hat(S)$ と $hat(M)$ は交換しない。]

    #strong[(3)]　$hat(S)$ の固有値を $s$ とします。4回ずらすともとにもどるので、$hat(S)^4 = hat(1)$ です。固有ケットに4回かけると $s^4 = 1$ となり、$s$ は $1$、$ii$、$-1$、$-ii$ のどれかです。

    固有ケットを $|chi_s chevron.r = sum_n c_n |n chevron.r$ とします。$hat(S)$ をかけると $|n - 1 chevron.r$ が $|n chevron.r$ に移るので、$hat(S) |chi_s chevron.r$ の $|n chevron.r$ の係数は $c_(n - 1)$ です。これが $s c_n$ に等しいので、$c_n = c_(n - 1) \/ s$ です。番号が1つ進むたびに $1 \/ s$ 倍になり、4つ進むと $s^4 = 1$ からもとの値にもどるので、つじつまが合います。大きさを1にそろえると、次のようになります。
    $ |chi_s chevron.r = 1 / 2 (|0 chevron.r + s^(-1) |1 chevron.r + s^(-2) |2 chevron.r + s^(-3) |3 chevron.r) $

    $hat(S)^(-1)$ は、逆向きに1つずらす演算子です。$hat(H)$ の決め方から $hat(H) = -Delta (hat(S) + hat(S)^(-1))$ なので、$|chi_s chevron.r$ は $hat(H)$ の固有ケットで、エネルギーは $-Delta (s + 1 \/ s)$ です。
    #align(center, table(
      columns: 4, stroke: none, inset: (x: 9pt, y: 5pt), align: center,
      fill: (_, y) => if y == 0 { c.gray-l } else { none },
      [$s$], [$1$], [$ii$、$-ii$], [$-1$],
      [エネルギー], [$-2 Delta$], [$0$（縮退）], [$2 Delta$],
      [係数の並び（$2$ 倍）], [$1, 1, 1, 1$], [$1, minus.plus ii, -1, plus.minus ii$], [$1, -1, 1, -1$],
    ))

    次に、$|chi_s chevron.r$ に $hat(M)$ をかけます。$|1 chevron.r$ と $|3 chevron.r$ が入れかわるので、係数の並びの2番目と4番目が入れかわります。$s = plus.minus 1$ では並びが変わらず、$s = ii$ と $s = -ii$ では、たがいに入れかわります。
    $ hat(M) |chi_(ii) chevron.r = |chi_(-ii) chevron.r, quad hat(M) |chi_(-ii) chevron.r = |chi_(ii) chevron.r $
    $hat(M)$ は $hat(H)$ と交換するので、エネルギーを変えません。それなのに、$hat(S)$ の固有値は変えてしまいます。だから、$s = ii$ の状態があれば、同じエネルギーをもつ $s = -ii$ の状態も、必ずあります。これが、この輪で (1) の縮退が現れるしくみです。
    #kotae[$s = 1, ii, -1, -ii$ で、エネルギーは $-2 Delta$、0、$2 Delta$、0。固有ケットは $c_n = s^(-n) \/ 2$。\ $hat(M)$ が、エネルギー0の $|chi_(ii) chevron.r$ と $|chi_(-ii) chevron.r$ を入れかえる。]

    #strong[(4)]　はじめの状態を、エネルギーの固有ケットで展開します。(3) の表にある、2倍した係数の並びを、4つとも足します。$|0 chevron.r$ の係数は4になり、ほかは打ち消し合って0です。つまり $2 sum_s |chi_s chevron.r = 4 |0 chevron.r$ なので、$|0 chevron.r = (1 \/ 2) sum_s |chi_s chevron.r$ です。

    時間がたつと、それぞれに $ee^(-ii E t \/ ℏ)$ がかかります。$s = 1$ では $ee^(2 ii phi)$、$s = -1$ では $ee^(-2 ii phi)$、$s = plus.minus ii$ では1です。$|n chevron.r$ の係数は
    $ chevron.l n|psi(t) chevron.r = 1 / 4 [ee^(2 ii phi) + (-1)^n ee^(-2 ii phi) + ii^(-n) + (-ii)^(-n)] $
    です。$n$ ごとに計算します。
    - $n = 0$：最後の2項の和は2なので、$(2 cos 2 phi + 2) \/ 4 = cos^2 phi$ です。
    - $n = 2$：最後の2項の和は $-2$ なので、$(2 cos 2 phi - 2) \/ 4 = -sin^2 phi$ です。
    - $n = 1, 3$：最後の2項は打ち消し合い、$2 ii sin 2 phi \/ 4 = ii sin phi cos phi$ です。
    見つかる確率は、これらの大きさの2乗です。
    $ P_0 = cos^4 phi, quad P_2 = sin^4 phi, quad P_1 = P_3 = sin^2 phi cos^2 phi $

    井戸2に確実に見つかるのは、$sin^4 phi = 1$ のときです。最初は $phi = pi \/ 2$ なので、時刻は $pi ℏ \/ (2 Delta)$ です。井戸1を通る道と井戸3を通る道の係数は、井戸2では同じ符号で、足すと強め合います。
    #kotae[井戸0に $cos^4 phi$、井戸2に $sin^4 phi$、井戸1と3に $sin^2 phi cos^2 phi$ ずつ。\ $t = pi ℏ \/ (2 Delta)$ で、確実に井戸2。]
  ]
  #verify(
    unit: [$phi = Delta t \/ ℏ$ は J × s ÷ (J·s) で単位がなく、確率も単位のない数です。$pi ℏ \/ (2 Delta)$ は J·s ÷ J で s です。],
    limit: [$phi -> 0$ では $P_0 approx 1 - 2 phi^2$、$P_1 = P_3 approx phi^2$、$P_2 approx phi^4$ です。まず両どなりへ同じだけ移り、向かいへは、となりを経由するので、ずっと遅れて移ります。],
    number: [確率の和は $(cos^2 phi + sin^2 phi)^2 = 1$ です。$phi = pi \/ 4$ では、4つともちょうど $1 \/ 4$ になります。また、エネルギーの和 $-2 Delta + 0 + 0 + 2 Delta = 0$ は、行列の対角の和（すべて0）と合います。],
  )
  #pitfall[
    #slip([固有ケットの係数を $c_n = s^n \/ 2$ とする], [$hat(S)$ は係数の並びを1つ後ろへ送るので、係数は、番号が進むたびに $1 \/ s$ 倍になります。], [エネルギーは同じ値になるので、そこでは気づけません。$s = ii$ のケットに $hat(S)$ を1回かけると $-ii$ 倍になり、名前と合わないことで気づけます。])
    #slip([エネルギー0の固有ケットは、必ず $hat(S)$ の固有ケットだと考える], [縮退した準位では、2つのケットのどんな組み合わせも、$hat(H)$ の固有ケットです。], [$(|0 chevron.r - |2 chevron.r) \/ sqrt(2)$ に $hat(H)$ をかけると0ですが、$hat(S)$ をかけると $(|1 chevron.r - |3 chevron.r) \/ sqrt(2)$ になり、もとの数倍ではありません。])
    #slip([(4) で、固有ケットごとの確率を足して、井戸0の確率を求める], [足すのは係数です。確率（係数の2乗）を足すと、$phi$ の入った位相が消えてしまいます。], [どの時刻でも $4 times (1 \/ 4)^2 = 1 \/ 4$ となり、$t = 0$ で井戸0に確実にいることと合いません。])
  ]
  #further[
    4つの井戸を正方形の頂点に置くと、横の辺の移動と縦の辺の移動は、別々の「2つの井戸の行き来」です。だから、井戸0の確率は $cos^2 phi times cos^2 phi$ になりました。井戸の数を増やした輪も、$hat(S)$ の固有値だけで解けます。結晶の中の電子のエネルギーを求める考え方です（第53巻第4節「強束縛近似」）。
  ]
]
