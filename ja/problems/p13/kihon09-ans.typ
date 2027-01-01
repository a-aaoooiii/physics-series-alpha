#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：はじめ（長い軸のまわり）と、落ち着いたあと（長い軸に垂直な軸のまわり）。L は同じ
#let fig-k09b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.3
  let H = 1.05
  let e = 0.1
  // はじめ
  let up(y, a0, a1) = range(0, 37).map(i => { let t = a0 + (a1 - a0) * i / 36; (r * calc.cos(t), y + e * calc.sin(t)) })
  line(..up(-H, 180deg, 360deg), ..up(H, 0deg, 180deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line(..up(H, 0deg, 360deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  arr((0, H + 0.1), (0, H + 1.0), color: c.green, w: 1.3pt)
  content((0.12, H + 0.8), anchor: "west", lab(fill: c.green)[$bold(L)$])
  line(..range(0, 25).map(i => { let t = 200deg + 250deg * i / 24; (0.62 * calc.cos(t), -0.1 + 0.16 * calc.sin(t)) }), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((0.75, -0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[速い回転])
  content((0, -1.6), lab(size: 8.5pt)[はじめ])
  // 落ち着いたあと：胴は水平
  let ox = 5.6
  let sd(x, a0, a1) = range(0, 37).map(i => { let t = a0 + (a1 - a0) * i / 36; (ox + x + e * calc.cos(t), r * calc.sin(t)) })
  line(..sd(H, -90deg, 90deg), ..sd(-H, 90deg, 270deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line(..sd(H, 0deg, 360deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  arr((ox, r + 0.05), (ox, H + 1.0), color: c.green, w: 1.3pt)
  content((ox + 0.12, H + 0.8), anchor: "west", lab(fill: c.green)[$bold(L)$（はじめと同じ）])
  line(..range(0, 31).map(i => { let t = 200deg + 140deg * i / 30; (ox + 1.45 * calc.cos(t), -0.15 + 0.62 * calc.sin(t)) }), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content((ox + 1.45, -0.5), anchor: "west", lab(size: 8pt, fill: c.orange)[ゆっくりの回転])
  content((ox, -1.6), lab(size: 8.5pt)[落ち着いたあと])
  arr((2.4, 0.2), (3.6, 0.2), color: c.ink, w: 0.9pt)
  content((3.0, 0.3), anchor: "south", lab(size: 8pt)[熱が出る])
})

#solution([9], level: "kihon", title: [細長い人工衛星が、横倒しに回るまで], aim: [角運動量を保ったまま運動エネルギーだけが減ると、慣性モーメントが最大の軸のまわりの回転に落ち着くことを、式と数で確かめること。], fuda: "13-7, 13-8", back: [第7節の主慣性モーメントで書いた運動エネルギー、第8節の自由回転の安定性])[
  #plan[$T$ を、変わらない量である角運動量の成分 $L_i = I_i omega_i$ で書き直します。$T$ の中の $I_i$ をすべて $I_"max"$ に置きかえると、$|bold(L)|^2$ にまとまり、下からの限界が出ます。

  (2) では、落ち着いたあとの回転も同じ $|bold(L)|$ をもつことから、角速度の比と運動エネルギーの比が、どちらも慣性モーメントの比で決まります。]
  #solve[
    #strong[(1)]　$omega_i = L_i \/ I_i$ なので、$I_i omega_i^2 = L_i^2 \/ I_i$ です。どの $I_i$ も $I_"max"$ 以下なので、$1 \/ I_i >= 1 \/ I_"max"$ です。
    $ T = 1 / 2 (L_1^2 / I_1 + L_2^2 / I_2 + L_3^2 / I_3) >= (L_1^2 + L_2^2 + L_3^2) / (2 I_"max") = (|bold(L)|^2) / (2 I_"max") $
    等しくなるのは、$I_i$ が $I_"max"$ より小さい軸の成分 $L_i$ が、すべて0のときです。つまり、$bold(L)$ が、慣性モーメントが最大の主軸の向きを向いている回転です（最大の軸が2本以上あるときは、そのどれか、またはそれらをふくむ平面の中の向きです）。
    #kotae[$T >= |bold(L)|^2 \/ (2 I_"max")$。等しくなるのは、慣性モーメントが最大の主軸のまわりの回転。]

    #strong[(2)]　$b$ が $a$ よりずっと長いので、最大なのは、長い軸に垂直な軸のまわりの $I_1$ です。はじめの角速度を $omega$、落ち着いたあとの角速度を $omega'$ とすると、$|bold(L)| = I_3 omega = I_1 omega'$ なので
    $ omega' / omega = I_3 / I_1 = (a^2 \/ 2) / (a^2 \/ 4 + b^2 \/ 12) = (6 a^2) / (3 a^2 + b^2) $
    です（分子と分母に12をかけました）。数値を入れると
    $ (6 times 0.10^2) / (3 times 0.10^2 + 2.0^2) = 0.06 / 4.03 = 6 / 403 approx 0.0149 $
    で、角速度は毎分 $600 times 0.0149 approx 8.9$ 回転です。

    運動エネルギーは $|bold(L)|^2 \/ (2 I)$ なので、$|bold(L)|$ が同じなら $I$ に反比例します。残る割合も $I_3 \/ I_1 approx 0.0149$ で、熱になる割合は $1 - 0.0149 = 0.9851$ です。
    #kotae[毎分およそ $8.9$ 回転。はじめの運動エネルギーのおよそ 98.5% が熱になった。]

    #strong[(3)]　角運動量は、向きも大きさも変わりません。はじめは、人工衛星の長い軸が $bold(L)$ と同じ向きでした。落ち着いたあとは、慣性モーメントが最大の軸、つまり長い軸に垂直な軸が $bold(L)$ の向きにそろいます。人工衛星は、長い軸を $bold(L)$ に垂直に寝かせて、プロペラのように回ります（図2）。

    #zu([2], fig-k09b, [はじめの回転と、落ち着いたあとの回転。角運動量 $bold(L)$（緑）は変わらず、変わるのは、人工衛星の向きのほう。])

    長い軸のまわりの回転が続くのは、その軸の慣性モーメントが最大のときです。
    $ 1 / 2 a^2 > 1 / 4 a^2 + 1 / 12 b^2 quad "より" quad 3 a^2 > b^2 $
    なので、$b < sqrt(3) a$ です。長さが半径の $1.7$ 倍より短い、平たい形です。このとき、運動エネルギーははじめから最小で、これ以上減れません。
    #kotae[$bold(L)$ の向きは変わらず、長い軸は $bold(L)$ の向きから、$bold(L)$ に垂直な向きへ変わる。\ 軸のまわりの回転が続くのは $b < sqrt(3) a$ のとき。]
  ]
  #verify(
    unit: [$6 a^2 \/ (3 a^2 + b^2)$ は、長さの2乗どうしの比なので、単位のない数です。],
    limit: [$b = sqrt(3) a$ とすると、比 $6 a^2 \/ (3 a^2 + b^2)$ は1です。2つの慣性モーメントが等しくなり、どの向きの軸のまわりに回っても、運動エネルギーは同じです。(3) の境目と合っています。],
    number: [$I_1 \/ I_3$ は $403 \/ 6 approx 67$ で、垂直な軸のまわりは、およそ67倍も回りにくいことになります。同じ角運動量なら、67分の1の角速度で足ります。],
  )
  #pitfall[
    - 「エネルギーが減るのだから、角運動量も減って、やがて止まる」と考える→熱を出す力は人工衛星の中の力なので、角運動量を変えません。→$|bold(L)| != 0$ なら、(1) の式から $T$ は $|bold(L)|^2 \/ (2 I_"max")$ より小さくなれず、止まれないことがわかります。
    - 「長い軸のまわりは、慣性モーメントが最小で安定な軸だから、いつまでも続く」と答える→その安定は、形の変わらない剛体で、運動エネルギーも一定のときの話です。→熱が出ると、運動エネルギーの保存のほうがくずれるので、(1) の最小の状態へ向かいます。
    - $T = (1 \/ 2) I omega^2$ の $omega$ が 0.0149 倍になるので、残る割合を $0.0149^2$ とする→$I$ も変わっています。→$67 times 0.0149^2 approx 0.0149$ と、$I$ の変化も入れて計算すると、$|bold(L)|^2 \/ (2 I)$ の結果と合います。
  ]
  #further[途中の傾きも調べられます。長い軸と $bold(L)$ のなす角を $beta$ とすると、運動エネルギーは次の式です。
  $ T = (|bold(L)|^2) / 2 ((cos^2 beta) / I_3 + (sin^2 beta) / I_1) $
  $I_3 < I_1$ なら、$beta$ が0から $90 degree$ へ増えるにつれて $T$ は減り続けるので、熱が出るあいだ、人工衛星は途中で止まらずに倒れていきます。]
]
