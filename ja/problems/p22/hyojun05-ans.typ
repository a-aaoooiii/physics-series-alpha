#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：E1 = (V/4d)(1 + e^{-t/τ})、E2 = (V/4d)(3 − e^{-t/τ})（縦軸は V/d を1とする）
#let fig-e12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 3.4)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (4.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 0.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t \/ tau$])
  content((0, 0.95 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[電場 $\/ (V \/ d)$])
  for (y, tx) in ((0.25, [$1 \/ 4$]), (0.5, [$1 \/ 2$]), (0.75, [$3 \/ 4$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for y in (0.25, 0.75) {
    line((0, y * sy), (4.1 * sx, y * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  }
  for k in (1, 2, 3, 4) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(t => (t * sx, 0.25 * (1 + calc.exp(-t)) * sy), 0, 4.1, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(t => (t * sx, 0.25 * (3 - calc.exp(-t)) * sy), 0, 4.1, stroke: (paint: c.orange, thickness: 1.5pt))
  circle((0, 0.5 * sy), radius: 0.055, fill: c.ink, stroke: none)
  content((1.55 * sx, 0.345 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$E_1$（電気を通しやすい層1）])
  content((1.55 * sx, 0.66 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$E_2$（電気を通しにくい層2）])
})

#solution([5], level: "hyojun", title: [もれのある2層のコンデンサー：はじめは誘電体、あとは導体], aim: [境目の条件を、自由な電荷のたまり方まで入れて使うこと。はじめと終わりの状態を先に決めてから、途中を1階の微分方程式でつなぐこと。], fuda: "22-3, 22-4, 22-8, 3-4", back: [第4節の境界条件（電場）、第3節の電束密度、第8節の自由な電流と $partial bold(D) \/ partial t$、第3巻第4節の1階線形微分方程式])[
  #plan[
    未知の量は $E_1$ と $E_2$ の2つで、式の1つはいつでも $E_1 d_1 + E_2 d_2 = V$ です。もう1つは、境目の条件です。境目の自由な電荷を $sigma$ とすると $epsilon_2 E_2 - epsilon_1 E_1 = sigma$ で、$sigma$ は、境目に入る電流と出る電流の差で増えていきます。

    直後は $sigma = 0$、長い時間のあとは $sigma$ が変わらない、という2つの端を先に解きます。途中は、$sigma$ の増え方の式を $E_1$ の微分方程式に直します。
  ]
  #solve[
    #strong[(1)]　極板のポテンシャルの差は、2つの層の分の和です。どの時刻でも
    $ E_1 d_1 + E_2 d_2 = V $
    が成り立ちます。

    #strong[直後]　層を流れる電流の大きさには限りがあるので、一瞬では、境目に電荷はたまりません。境目に自由な電荷がないので、電束密度の法線成分がつながり、$epsilon_1 E_1 = epsilon_2 E_2$ です。$E_2 = epsilon_1 E_1 \/ epsilon_2$ を上の式に入れて、両辺に $epsilon_2$ をかけると、$E_1 (epsilon_2 d_1 + epsilon_1 d_2) = epsilon_2 V$ となります。したがって、直後の電場は次のとおりです。
    $ E_1 = (epsilon_2 V) / (epsilon_1 d_2 + epsilon_2 d_1), quad E_2 = (epsilon_1 V) / (epsilon_1 d_2 + epsilon_2 d_1) $

    #strong[長い時間のあと]　場はもう変わらないので、境目の電荷も変わりません。境目に入る電流と、境目から出る電流が等しいので、電流密度がつながり、$g_1 E_1 = g_2 E_2$ です。直後の条件の $epsilon$ を $g$ に置きかえた形なので、答えも置きかえで求まります。
    $ E_1 = (g_2 V) / (g_1 d_2 + g_2 d_1), quad E_2 = (g_1 V) / (g_1 d_2 + g_2 d_1) $
    #kotae[直後は $D$ が等しく、$E_1 = epsilon_2 V \/ (epsilon_1 d_2 + epsilon_2 d_1)$、$E_2 = epsilon_1 V \/ (epsilon_1 d_2 + epsilon_2 d_1)$。\ 長い時間のあとは $J$ が等しく、$E_1 = g_2 V \/ (g_1 d_2 + g_2 d_1)$、$E_2 = g_1 V \/ (g_1 d_2 + g_2 d_1)$。]

    #strong[(2)]　境目の法線を層1から層2へ向けると、電束密度の跳びが自由な面電荷密度です。長い時間のあとの電場を入れて
    $ sigma = epsilon_2 E_2 - epsilon_1 E_1 = ((epsilon_2 g_1 - epsilon_1 g_2) V) / (g_1 d_2 + g_2 d_1) $
    です。$sigma = 0$ となるのは $epsilon_2 g_1 = epsilon_1 g_2$ のとき、両辺を $g_1 g_2$ で割って $epsilon_1 \/ g_1 = epsilon_2 \/ g_2$ のときです。

    $epsilon \/ g$ は、その物質の中で電荷が減っていく時間の目安です。2つの層でこの時間が等しいとき、$epsilon_1 : epsilon_2$ と $g_1 : g_2$ は同じ比です。すると、直後の電場は、$epsilon_1 E_1 = epsilon_2 E_2$ と同時に $g_1 E_1 = g_2 E_2$ も満たします。境目に入る電流と出る電流が、はじめからつり合っているので、電荷がたまりません。

    時間が違うと、短いほうの層が、電束密度のわりに大きな電流を流します。そのため、境目で電荷が余ったり（層1のほうが短いとき）、足りなくなったり（層2のほうが短いとき）します。
    #kotae[$sigma = (epsilon_2 g_1 - epsilon_1 g_2) V \/ (g_1 d_2 + g_2 d_1)$。\ たまらない条件は $epsilon_1 \/ g_1 = epsilon_2 \/ g_2$ で、2つの層の「電荷が減る時間の目安」が等しいこと。]

    #strong[(3)]　境目の電荷は、面積あたり、層1から $g_1 E_1$ の割合で入り、層2へ $g_2 E_2$ の割合で出ていきます。$sigma = epsilon_2 E_2 - epsilon_1 E_1$ を時間で微分したものが、その差に等しいので
    $ epsilon_2 (dif E_2) / (dif t) - epsilon_1 (dif E_1) / (dif t) = g_1 E_1 - g_2 E_2 $
    です。層1の量を左辺に、層2の量を右辺に集めます。
    $ g_1 E_1 + epsilon_1 (dif E_1) / (dif t) = g_2 E_2 + epsilon_2 (dif E_2) / (dif t) $
    自由な電流と $partial bold(D) \/ partial t$ の和が、境目でいつもつながる、という式になりました。

    $E_2 = (V - E_1 d_1) \/ d_2$ を入れます。$V$ は一定なので、$dif E_2 \/ upright(d) t = -(d_1 \/ d_2) dif E_1 \/ upright(d) t$ です。両辺に $d_2$ をかけて、$E_1$ の項を左辺に集めると
    $ (epsilon_1 d_2 + epsilon_2 d_1) (dif E_1) / (dif t) + (g_1 d_2 + g_2 d_1) E_1 = g_2 V $
    です。両辺を $epsilon_1 d_2 + epsilon_2 d_1$ で割り
    $ tau = (epsilon_1 d_2 + epsilon_2 d_1) / (g_1 d_2 + g_2 d_1) $
    とおきます。$E_1$ の係数は $1 \/ tau$ です。右辺は、長い時間のあとの値を $E_1^infinity$ と書くと、$E_1^infinity \/ tau$ になります（$E_1^infinity = g_2 V \/ (g_1 d_2 + g_2 d_1)$ を $tau$ で割って確かめられます）。したがって
    $ (dif E_1) / (dif t) + E_1 / tau = E_1^infinity / tau $
    です。右辺が定数の1階線形微分方程式で、解は $E_1 = E_1^infinity + C ee^(-t \/ tau)$ です。$t = 0$ で直後の値 $E_1^0 = epsilon_2 V \/ (epsilon_1 d_2 + epsilon_2 d_1)$ になるように、$C = E_1^0 - E_1^infinity$ と決めます。
    $ E_1 (t) = E_1^infinity + (E_1^0 - E_1^infinity) ee^(-t \/ tau) $
    #kotae[$E_1 (t) = E_1^infinity + (E_1^0 - E_1^infinity) ee^(-t \/ tau)$、$tau = (epsilon_1 d_2 + epsilon_2 d_1) \/ (g_1 d_2 + g_2 d_1)$。\ $E_1^0$ は (1) の直後の値、$E_1^infinity$ は長い時間のあとの値。]

    #strong[(4)]　条件を入れると
    $ E_1^0 = (epsilon V) / (2 epsilon d) = V / (2 d), quad E_1^infinity = (g_2 V) / (3 g_2 d + g_2 d) = V / (4 d), quad tau = (2 epsilon d) / (4 g_2 d) = epsilon / (2 g_2) $
    です。したがって
    $ E_1 (t) = V / (4 d) (1 + ee^(-t \/ tau)), quad E_2 (t) = V / d - E_1 (t) = V / (4 d) (3 - ee^(-t \/ tau)) $
    です。グラフは図2です。どちらも $V \/ (2 d)$ から始まり、$E_1$ は $V \/ (4 d)$ へ下がり、$E_2$ は $3 V \/ (4 d)$ へ上がります。

    電場は、電気を通しにくい層2に集まります。直後は2つの層の電場が等しいので、電流密度は層1のほうが3倍大きく、境目に正の電荷がたまっていきます。たまった正の電荷は、層1では極板からの電場と逆向きの、層2では同じ向きの電場をつくります。そのため層1の電場は弱まり、層2の電場は強まって、2つの層の電流密度が等しくなったところで落ち着きます。
    #kotae[$E_1 = (V \/ 4 d)(1 + ee^(-t \/ tau))$、$E_2 = (V \/ 4 d)(3 - ee^(-t \/ tau))$、$tau = epsilon \/ (2 g_2)$。グラフは図2。\ 電気を通しにくい層2に集まる。境目に正の電荷がたまり、層1の電場を弱め、層2の電場を強めるから。]
  ]
  #zu([2], fig-e12, [2つの層の電場。はじめは等しく（誘電率が等しいので）、時定数 $tau = epsilon \/ (2 g_2)$ で離れていく。長い時間のあとの比は、電気伝導度の比の逆の $1 : 3$ になる。])
  #verify(
    unit: [$epsilon$ の単位は C/(V·m)、$g$ の単位は S/m = A/(V·m) なので、$epsilon \/ g$ は C/A = s です。$tau$ は、$epsilon times ("長さ")$ を $g times ("長さ")$ で割ったものなので、やはり s です。],
    limit: [層2がまったく電気を通さない（$g_2 -> 0$）とき、長い時間のあとの電場は $E_1 -> 0$、$E_2 -> V \/ d_2$ です。層1は、静電平衡の導体のように、中の電場が0になります。],
    number: [(4) の直後の、境目の電荷の増え方を2通りで計算します。電流の差からは $g_1 E_1 - g_2 E_2 = 2 g_2 V \/ (2 d) = g_2 V \/ d$ です。$sigma = epsilon (E_2 - E_1) = (epsilon V \/ 2 d)(1 - ee^(-t \/ tau))$ を微分すると、$t = 0$ で $(epsilon V \/ 2 d) \/ tau = g_2 V \/ d$ となり、一致します。],
  )
  #pitfall[
    #slip([(1) の長い時間のあとでも、$epsilon_1 E_1 = epsilon_2 E_2$ を使う], [電束密度の法線成分がつながるのは、境目に自由な電荷がないときです。もれる電流があると、電荷がたまります。], [(4) の条件では、$E_1 = E_2$ のままになります。層1の電流密度が層2の3倍のままなので、境目に電荷がたまり続けることになり、「変わらない」ことと合いません。])
    #slip([(3) の時定数を、層1だけの $epsilon_1 \/ g_1$ とする], [2つの層の電場は $E_1 d_1 + E_2 d_2 = V$ で結ばれていて、別々には変われません。], [(4) の条件では、$epsilon \/ (3 g_2)$ となります。正しい $tau = epsilon \/ (2 g_2)$ は、2つの層の $epsilon \/ g$、つまり $epsilon \/ (3 g_2)$ と $epsilon \/ g_2$ のあいだにあります。])
    #slip([(3) で $dif sigma \/ upright(d) t = g_2 E_2 - g_1 E_1$ と、符号を逆にする], [正の電荷は層1を通って境目に入り、層2へ出ていきます。], [解が $ee^(+t \/ tau)$ の形になり、電場が限りなく大きくなってしまいます。])
  ]
  #further[
    長い時間のあとで、極板どうしを導線で一瞬だけつなぎ、すぐに外すとします。極板のポテンシャルの差は0になりますが、境目の電荷は残っていて、2つの層には、大きさの等しい逆向きの電場があります（(4) の条件のとき）。そのあと、層1の電場のほうが速く消えるので、極板のあいだに、ポテンシャルの差がまた現れます。使い終わった大きなコンデンサーの極板を、導線でつないだままにしておくことがあるのは、このためです。
  ]
]
