#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：T/2（左、図1 を左右に裏返した形）と T（右、図1 と同じ形）の確率密度。灰の破線は時刻0
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.68, 2.1)
  let ga(y, m, s) = 0.5 * calc.exp(-calc.pow((y - m) / s, 2) / 2) / (s * calc.sqrt(2 * calc.pi))
  let P(y) = ga(y, -2.2, 0.3) + ga(y, 1.4, 0.8)
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, sg, col, ttl, ticks) = {
    line((ox - 4.0 * sx, 0), (ox + 4.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.08), (ox, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.2 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    if sg < 0 {
      line(..range(0, 241).map(i => { let y = -4 + 8 * i / 240; (ox + y * sx, P(y) * sy) }), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    }
    line(..range(0, 241).map(i => { let y = -4 + 8 * i / 240; (ox + y * sx, P(sg * y) * sy) }), stroke: (paint: col, thickness: 1.3pt))
    for (v, t) in ticks {
      line((ox + v * sx, -0.06), (ox + v * sx, 0.06), stroke: st)
      content((ox + v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    content((ox, 1.82), anchor: "south", lab(size: 8.5pt, fill: col, ttl))
  }
  panel(0, -1, c.orange, [$t = T \/ 2$], ((-1.4, [$-a$]), (0, [$0$]), (2.2, [$b$])))
  panel(6.7, 1, c.blue, [$t = T$], ((-2.2, [$-b$]), (0, [$0$]), (1.4, [$a$])))
})

#solution([9], level: "kihon", title: [半周期あとの波の形], aim: [準位の間隔がそろっていることから、半周期の時間発展が「左右を入れかえる操作」そのものになることを示し、どんな波にも使うこと。], fuda: "40-8, 40-9, 39-4", back: [第8節の時間発展演算子、第9節の生成消滅演算子、第39巻第4節のパリティ])[
  #plan[$hat(a)$ は $hat(x)$ と $hat(p)$ の1次式なので、$hat(P)$ ではさむと、まるごと符号が変わります。$|n chevron.r$ は $|0 chevron.r$ に $hat(a)^dagger$ を $n$ 回かけたものなので、符号が $n$ 回変わります。(2) は、2つの演算子が、すべての $|n chevron.r$ で同じはたらきをすることを示します。$|n chevron.r$ は完全な組なので、それで演算子として等しいと言えます。]
  #solve[
    #strong[(1)]　消滅演算子は $hat(a) = (hat(x) \/ ell + ii ell hat(p) \/ ℏ) \/ sqrt(2)$ です。$hat(P)$ ではさむと、2つの項の符号がどちらも変わるので、$hat(P) hat(a) hat(P) = -hat(a)$ です。両辺のエルミート共役をとると、$hat(P)$ はエルミートで、積の順番が逆になっても同じ形なので、$hat(P) hat(a)^dagger hat(P) = -hat(a)^dagger$ です。

    $|n chevron.r = (hat(a)^dagger)^n |0 chevron.r \/ sqrt(n!)$ に $hat(P)$ をかけます。$hat(a)^dagger$ のあいだと、いちばん右に、$hat(P) hat(P) = hat(1)$ をはさむと
    $ hat(P) (hat(a)^dagger)^n |0 chevron.r = (hat(P) hat(a)^dagger hat(P))^n hat(P) |0 chevron.r = (-1)^n (hat(a)^dagger)^n |0 chevron.r $
    です。両辺を $sqrt(n!)$ で割ると、$hat(P) |n chevron.r = (-1)^n |n chevron.r$ です。
    #kotae[$hat(a)$ は $hat(x)$、$hat(p)$ の1次式なので符号が変わる。\ $hat(a)^dagger$ を1回かけるたびに $-1$ が1つ出て、$hat(P) |n chevron.r = (-1)^n |n chevron.r$。]

    #strong[(2)]　$|n chevron.r$ のエネルギーは $(n + 1 \/ 2) ℏ omega$ なので、$hat(U)(t) |n chevron.r = ee^(-ii (n + 1 \/ 2) omega t) |n chevron.r$ です。$t = T \/ 2$ では $omega t = pi$ なので
    $ hat(U)(T / 2) |n chevron.r = ee^(-ii pi \/ 2) (ee^(-ii pi))^n |n chevron.r = -ii (-1)^n |n chevron.r = -ii hat(P) |n chevron.r $
    です。すべての $n$ で成り立ち、どんな状態も $|n chevron.r$ の重ね合わせなので、$hat(U)(T \/ 2) = -ii hat(P)$ です。

    $T$ だけの時間発展は、$T \/ 2$ を2回つないだものなので、$hat(U)(T) = (-ii hat(P))^2 = -hat(P)^2 = -hat(1)$ です。
    #kotae[$omega t = pi$ では $|n chevron.r$ の係数が $-ii (-1)^n$ 倍になるので、$hat(U)(T \/ 2) = -ii hat(P)$。\ 2回つないで $hat(U)(T) = -hat(1)$。]

    #strong[(3)]　(2) から $psi(x, T \/ 2) = -ii psi(-x, 0)$、$psi(x, T) = -psi(x, 0)$ です。$|-ii|^2 = |-1|^2 = 1$ なので
    $ |psi(x, T \/ 2)|^2 = |psi(-x, 0)|^2, quad |psi(x, T)|^2 = |psi(x, 0)|^2 $
    です。$T \/ 2$ では図1を左右に裏返した形、$T$ では図1と同じ形になります。
    #zu([2], fig-k09a, [左：$T \/ 2$ のあと。高くて細い山が右の $x = b$ に、低くて広い山が左の $x = -a$ に来る（灰色の破線は時刻0）。右：$T$ のあと。はじめと同じ形。])
    #kotae[図2。$T \/ 2$ では左右を裏返した形、$T$ でははじめと同じ形。]

    #strong[(4)]　準位が $ℏ omega$ ずつ、等しい間隔で並んでいるおかげです。となりの準位との位相の差は、どの段でも $omega t$ で、$t = T \/ 2$ にはちょうど $pi$ になります。だから、どんな重ね合わせでも、奇数の $n$ の項の符号だけが、偶数の $n$ の項に対していっせいに変わります。これは、波の奇関数の部分だけの符号を変えること、つまり左右を裏返すことと同じです。重ね合わせの係数、つまり波の形は、どこにも使っていません。

    古典的なおもりは、$x = x_0 cos omega t + (p_0 \/ (m omega)) sin omega t$ と動くので、半周期あとには、はじめの位置や速さによらず $-x_0$ に来ます。波の各部分が、それぞれ反対側へ移ることは、これとそろっています。

    $ℏ$ が入らないのは、位相が $E_n t \/ ℏ$ で進むからです。間隔 $ℏ omega$ を $ℏ$ で割るので、$ℏ$ は打ち消し合い、位相の差は $omega t$ だけで決まります。
    #kotae[準位の間隔がすべて等しいから。古典のおもりも、半周期で $-x_0$ に来る。\ 位相は $E t \/ ℏ$ で進み、間隔 $ℏ omega$ の $ℏ$ が消えるので、$T$ に $ℏ$ は入らない。]
  ]
  #verify(
    limit: [はじめの状態が $|n chevron.r$ 1つだけなら、確率密度は時間がたっても変わらないはずです。(3) の答えは、裏返した形になると言っていますが、$phi_n$ は偶関数か奇関数なので、$|phi_n|^2$ は裏返しても同じで、合っています。],
    other: [期待値でも確かめます。$hat(U)(T \/ 2)^dagger hat(x) hat(U)(T \/ 2) = (ii hat(P)) hat(x) (-ii hat(P)) = hat(P) hat(x) hat(P) = -hat(x)$ です。ハイゼンベルク描像の $hat(x)_"H" (t) = hat(x) cos omega t + (hat(p) \/ (m omega)) sin omega t$ に $omega t = pi$ を入れたものと一致します。],
  )
  #pitfall[
    #slip([$T \/ 2$ の図で、高い山が左、低い山が右のまま、位置だけを入れかえる], [それぞれの山が、高さと幅をもったまま反対側へ移ります。左にあった高い山は、右に来ます。], [$|psi(x, T \/ 2)|^2 = |psi(-x, 0)|^2$ に $x = b$ を入れます。右辺は、時刻0の $x = -b$ での値、つまり高い山の高さです。$x = b$ に低い山を描くと、これに合いません。])
    #slip([零点エネルギーを忘れて、$hat(U)(T \/ 2) = hat(P)$、$hat(U)(T) = hat(1)$ とする], [どの項にも共通の $ee^(-ii omega t \/ 2)$ が落ちています。$T \/ 2$ で $-ii$、$T$ で $-1$ になる因子です。], [全体の位相なので、(3) の図では気づけません。$|0 chevron.r$ にかけて、$ee^(-ii (omega \/ 2) (T \/ 2)) = -ii$ となることとくらべると、わかります。])
  ]
  #further[幅 $L$ の無限井戸でも、$E_n = n^2 E_1$ がすべて $E_1$ の整数倍なので、どんな波も時間 $2 pi ℏ \/ E_1 = 4 m L^2 \/ (pi ℏ)$ で元の形にもどります。ただし、この時間には $ℏ$ が残り、古典的な往復の時間とは別のものです。1.0 g のおもりと 1.0 cm の井戸なら約 $1.2 times 10^27$~s で、実際に見ることはできません。]
]
