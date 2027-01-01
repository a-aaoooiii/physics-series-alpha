#import "/template/companion.typ": *

#solution([4], level: "kihon", title: [行列の符号は、いつ消せるか], aim: [行列の成分のうち、基底のケットの位相の選び方で変わるものと、測れる量を決めるものを見分けること。], fuda: "40-4, 9-1", back: [第4節の行列要素 $chevron.l m|hat(A)|n chevron.r$ と2つの井戸、第9巻第1節の固有値])[
  #plan[行列要素は $chevron.l m|hat(H)|n chevron.r$ なので、右のケットにかけた位相はそのまま、左のブラにかけた位相は共役になって出ます。2つがどう打ち消し合うかを追います。(3) の $+Delta$ の輪は、固有値のわかっている $-Delta$ の輪とくらべると、固有方程式を解かずに求まります。]
  #solve[
    #strong[(1)]　対角成分は $chevron.l "R"'|hat(H)|"R"' chevron.r = (-1)(-1) E_0 = E_0$ で、変わりません。対角でない成分は $chevron.l "L"|hat(H)|"R"' chevron.r = -(-Delta) = Delta$ なので
    $ H' = mat(E_0, Delta; Delta, E_0) $
    です。固有方程式は $(E_0 - E)^2 - Delta^2 = 0$ で、$Delta$ は2乗でしか入らないので、固有値は同じ $E_0 minus.plus Delta$ です。

    低いほうの $E_0 - Delta$ の固有ベクトルを、$H'$ の成分で確かめます。
    $ H' vec(1, -1) = vec(E_0 - Delta, Delta - E_0) = (E_0 - Delta) vec(1, -1) $
    この成分 $(1, -1)$ をケットに戻すと、$|"L" chevron.r - |"R"' chevron.r = |"L" chevron.r + |"R" chevron.r$ です。規格化すると $(|"L" chevron.r + |"R" chevron.r) \/ sqrt(2)$ で、もとの基底で求めた状態と同じものです。符号が変わったのは成分の書き方だけで、状態は変わっていません。
    #kotae[対角は $E_0$、対角でない成分は $+Delta$。固有値は $E_0 minus.plus Delta$ のまま。\ いちばん低い状態は $(|"L" chevron.r - |"R"' chevron.r) \/ sqrt(2) = (|"L" chevron.r + |"R" chevron.r) \/ sqrt(2)$ で同じ。]

    #strong[(2)]　$|m' chevron.r = ee^(ii chi_m) |m chevron.r$ のブラは $chevron.l m'| = ee^(-ii chi_m) chevron.l m|$ です。ブラとケットの数を外に出すと
    $ H'_(m n) = ee^(-ii chi_m) ee^(ii chi_n) chevron.l m|hat(H)|n chevron.r = ee^(ii (chi_n - chi_m)) H_(m n) $
    です。対角成分では $m = n$ なので、指数は0で、$H'_(n n) = H_(n n)$ です。3つの積では、指数を足すと
    $ (chi_2 - chi_1) + (chi_3 - chi_2) + (chi_1 - chi_3) = 0 $
    となり、$H'_(12) H'_(23) H'_(31) = H_(12) H_(23) H_(31)$ です。どの $chi_n$ も、「入る」ときと「出る」ときに1回ずつ、反対の符号で現れるので、輪を1周すると打ち消し合います。
    #kotae[$H'_(m n) = ee^(ii (chi_n - chi_m)) H_(m n)$。対角成分と1周の積では、位相が打ち消し合う。]

    #strong[(3)]　#strong[輪で、すべて $+Delta$ のとき。]行列全体が $-Delta$ の輪の $-1$ 倍なので、固有ベクトルは同じで、固有値の符号だけが変わります。$2 Delta$ が1つ、$-Delta$ が2つです。

    直接にも確かめられます。$hat(H)$ をかけると、各成分は「ほかの2つの成分の和の $Delta$ 倍」になります。$(1, 1, 1)$ では、どの成分も $2 Delta$ 倍です。成分の和が0のベクトル $(v_1, v_2, v_3)$ では、ほかの2つの和が自分の $-1$ 倍（たとえば $v_2 + v_3 = -v_1$）なので、$-Delta$ 倍です。そのようなベクトルは、独立なものが $(1, -1, 0)$ と $(0, 1, -1)$ の2つあります。いちばん低い準位は、$-Delta$ の輪では縮退がなく、$+Delta$ の輪では2重に縮退します。

    #strong[1列のとき。]成分を $plus.minus Delta$ として固有方程式を立てると、成分の符号は2乗でしか入らず
    $ mat(delim: "|", -E, plus.minus Delta, 0; plus.minus Delta, -E, plus.minus Delta; 0, plus.minus Delta, -E) = -E^3 + 2 Delta^2 E = 0 quad "より" quad E = 0, quad plus.minus sqrt(2) Delta $
    です。どちらの符号でも同じ3つになります。理由は (2) からわかります。まんなかのケットだけを $|2' chevron.r = -|2 chevron.r$ に取りかえると、$H_(12)$ と $H_(23)$ の符号がどちらも変わり、$+Delta$ の1列と $-Delta$ の1列は、同じ $hat(H)$ を違う基底で書いたものになるからです。

    輪では、この方法ではすべての符号を反転できません。1つのケットの符号を変えると、そこにつながる2本の成分の符号が変わるので、1周の積の符号は変わらないからです。$-Delta$ の輪の積は $-Delta^3$、$+Delta$ の輪の積は $+Delta^3$ なので、ケットの位相をどう選び直しても、2つは移り合いません。固有値の組も違うので、2つは別のハミルトニアンです。
    #kotae[輪：$-Delta$ なら $-2 Delta$、$Delta$、$Delta$ で、いちばん下は1つ。$+Delta$ なら $-Delta$、$-Delta$、$2 Delta$ で2つ。\ 1列：どちらも $0$、$plus.minus sqrt(2) Delta$。まんなかのケットの符号を変えれば移り合うから。\ 1つ1つの成分の符号は選び方で変わる。測れるのは、輪を1周した積の符号。]
  ]
  #verify(
    number: [#set par(justify: false);固有値の和は、対角成分の和（トレース）に等しいはずです。輪では $-2 Delta + Delta + Delta = 0$、$2 Delta - Delta - Delta = 0$、1列では $0 + sqrt(2) Delta - sqrt(2) Delta = 0$ で、どれも合います。],
    other: [輪の3つの固有値の積は、行列式に等しく、対角が0の行列では $2 H_(12) H_(23) H_(31)$ です（成分は実数とします）。$-Delta$ の輪では $-2 Delta^3$、$+Delta$ の輪では $2 Delta^3$ で、(3) の固有値の積と一致します。固有値は、たしかに1周の積の符号で変わります。],
  )
  #pitfall[
    #slip([(1) で、成分が $+Delta$ になったので、いちばん低い状態は $(|"L" chevron.r - |"R" chevron.r) \/ sqrt(2)$ に変わったと考える], [成分 $(1, -1)$ は、$|"R" chevron.r$ ではなく $|"R"' chevron.r$ を使った書き方です。], [$(|"L" chevron.r - |"R" chevron.r) \/ sqrt(2)$ にもとの行列をかけると、エネルギーは $E_0 + Delta$ で、高いほうになります。])
    #slip([(2) で、ブラの位相を共役にせず、$H'_(m n) = ee^(ii (chi_m + chi_n)) H_(m n)$ とする], [ケット $ee^(ii chi_m) |m chevron.r$ に対応するブラは、$ee^(-ii chi_m) chevron.l m|$ です。], [対角成分が $ee^(2 ii chi_n) H_(n n)$ となり、エルミート行列なのに、対角が実数でなくなります。(1) のように符号だけを変えるとき（$chi_n = 0$ か $pi$）は同じ答えになり、気づけません。])
  ]
  #further[4つの井戸の輪なら、1つおきにケットの符号を変えると、すべての成分の符号が変わります。1周の積が $(plus.minus Delta)^4 = Delta^4$ で、符号によらないからです。すべての成分が同じ符号の輪で、その符号が意味をもつのは、井戸が奇数個のときです。]
]
