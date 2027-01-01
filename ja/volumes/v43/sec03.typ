#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：1辺 L の正方形の箱で、左下の 1/4（0 < x < L/2、0 < y < L/2）だけにポテンシャル V_0 を加える（左）。
// 縮退した (1,2) と (2,1) の組み合わせ χ_± = (φ_12 ± φ_21)/√2 の確率密度（中と右。濃さは |χ|²、どちらも同じ最大値でそろえる）。
// χ_+ は左下と右上に、χ_− は左上と右下に集まるので、χ_+ のほうが V_0 の場所にいる確率が大きい。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.3
  let n = 22
  let p1(x) = calc.sin(calc.pi * x)
  let p2(x) = calc.sin(2 * calc.pi * x)
  let frame(ox, title) = {
    rect((ox, 0), (ox + S, S), stroke: 0.6pt + c.sub)
    rect((ox, 0), (ox + S / 2, S / 2), stroke: 1.1pt + c.orange)
    content((ox + S * 0.85, -0.08), anchor: "north", lab(size: 8pt)[$x$])
    content((ox - 0.08, S * 0.85), anchor: "east", lab(size: 8pt)[$y$])
    content((ox + S / 2, S + 0.08), anchor: "south", lab(size: 8pt)[#title])
  }
  rect((0.3, 0), (0.3 + S / 2, S / 2), fill: c.orange-l, stroke: none)
  content((0.3 + S / 4, S / 4), lab(size: 8pt, fill: c.orange)[$V_0$])
  frame(0.3, [摂動の場所])
  let panel(ox, sg, title) = {
    for i in range(n) {
      for j in range(n) {
        let x = (i + 0.5) / n
        let y = (j + 0.5) / n
        let v = calc.pow(p1(x) * p2(y) + sg * p2(x) * p1(y), 2) / 2 / 1.19
        rect((ox + i * S / n, j * S / n), (ox + (i + 1) * S / n, (j + 1) * S / n), fill: color.mix((c.blue, calc.min(v, 1) * 100%), (white, (1 - calc.min(v, 1)) * 100%)), stroke: none)
      }
    }
    frame(ox, title)
  }
  panel(3.3, 1, [$|chi_+|^2$])
  panel(6.3, -1, [$|chi_-|^2$])
})

// 図3.2：正方形の箱の準位が、左下の 1/4 のポテンシャル V_0 でどう変わるか（1次の摂動、E_1 = π²ℏ²/(2mL²) を単位）。
// 基底状態 2E_1 は V_0/4 だけ上がる。縮退した 5E_1 は、V_0 (1/4 ± 16/(9π²)) の2本に分かれる。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.3
  let sy = 0.52
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 7.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.2 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$V_0 slash E_1$])
  content((0, 7.25 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E slash E_1$])
  for v in (1, 2, 3) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for e in (2, 5) {
    line((-0.06, e * sy), (0.06, e * sy), stroke: st)
    content((-0.12, e * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#e$])
  }
  let d = 16 / (9 * calc.pi * calc.pi)
  line((0, 2 * sy), (3 * sx, (2 + 0.75) * sy), stroke: 1.2pt + c.blue)
  line((0, 5 * sy), (3 * sx, (5 + 3 * (0.25 + d)) * sy), stroke: 1.2pt + c.orange)
  line((0, 5 * sy), (3 * sx, (5 + 3 * (0.25 - d)) * sy), stroke: 1.2pt + c.green)
  content((3 * sx + 0.08, (2 + 0.75) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$(1, 1)$])
  content((3 * sx + 0.08, (5 + 3 * (0.25 + d)) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$chi_+$])
  content((3 * sx + 0.08, (5 + 3 * (0.25 - d)) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$chi_-$])
})

#opener(no: 3, title: [縮退のある摂動論], subtitle: [同じエネルギーの状態の中で摂動を対角化して、\ 正しい出発点を選ぶ])

#goals(time: [70〜90分],
  [縮退した準位では、#box[第1節]の式がそのままでは使えない理由を説明できる],
  [縮退した状態の中で摂動の行列を作って対角化し、1~次の補正と出発点の状態を求められる（#strong[縮退のある摂動論]）],
  [摂動と交換する演算子を使って、対角化しなくてよい基底を選べる],
)

#prereq[#box[第1節]（1~次の摂動）、#box[第9巻]#box[第2〜4節]（対角化、固有値の縮退、エルミート行列）、#box[第41巻]#box[第1節]（3~次元の箱）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水素原子の$n = 2$の準位には4~つの状態があり、正方形の箱や対称な振動子でも、同じエネルギーの状態がいくつも重なります（縮退）。

こうした準位に電場などの摂動を加えると、重なっていた準位が分かれることがよくあります。ところが、#box[第1節]の状態の補正の式には、エネルギーの差$E_n^((0)) - E_m^((0))$で割る項があり、縮退した状態どうしでは0で割ることになってしまいます。この節では、この困った点を解決します。

#recall(src: [#box[第1節]、#box[第9巻]#box[第2〜4節]、#box[第41巻]#box[第1節]])[
  - 1~次の摂動（#box[第1節]）：$E_n^((1)) = chevron.l n|hat(H)'|n chevron.r$です。状態の補正では、$|m chevron.r$の係数が$chevron.l m|hat(H)'|n chevron.r slash (E_n^((0)) - E_m^((0)))$でした。1~次の式は$(hat(H)_0 - E_n^((0))) |psi_n^((1)) chevron.r = (E_n^((1)) - hat(H)') |n chevron.r$でした。
  - 固有値の縮退と対角化（#box[第9巻]#box[第2〜4節]）：同じ固有値の固有ベクトルの線形結合も、その固有値の固有ベクトルです。エルミート行列は、正規直交な固有ベクトルの基底で対角化でき、固有値は$det(A - lambda I) = 0$の解です。
  - 2~次元の箱（#box[第41巻]#box[第1節]の確認問題1.3）：1辺$L$の正方形の箱では、固有関数は$phi_(n_x n_y) = phi_(n_x) (x) phi_(n_y) (y)$（$phi_n (x) = sqrt(2 slash L) sin (n pi x slash L)$）、エネルギーは$(n_x^2 + n_y^2) E_1$（$E_1 = pi^2 ℏ^2 slash (2 m L^2)$）です。
]

#part[どの組み合わせから出発するか]

#step(1, [縮退した状態])[
  $hat(H)_0$の準位$E^((0))$に、$g$~個の正規直交な状態$|a chevron.r$（$a = 1, dots, g$）が縮退しているとします。それらのどんな線形結合$|chi chevron.r = sum_a c_a |a chevron.r$も、同じエネルギーの固有状態です。

  摂動を加えて$lambda$を0に近づけたとき、$hat(H)$の固有状態がどの$|chi chevron.r$に近づくかは、まだわかりません。これを決めるのが、この節の課題です。
]

#step(2, [1~次の式に$chevron.l b|$をかける])[
  固有状態を$|chi chevron.r + lambda |psi^((1)) chevron.r + dots$とおくと、$lambda$の1~次の式は#box[第1節]と同じ形の
  $ (hat(H)_0 - E^((0))) |psi^((1)) chevron.r = (E^((1)) - hat(H)') |chi chevron.r $
  です。左から、縮退した状態のうちの1~つのブラ$chevron.l b|$をかけると、$chevron.l b|hat(H)_0 = E^((0)) chevron.l b|$なので左辺は0です。右辺は$E^((1)) c_b - sum_a chevron.l b|hat(H)'|a chevron.r c_a$なので
  $ sum_a W_(b a) c_a = E^((1)) c_b, quad W_(b a) = chevron.l b|hat(H)'|a chevron.r $
  です。$(c_a)$は、$g$行$g$列の行列$W$の固有ベクトルでなければなりません。
]

#definition(title: [定義　縮退のある摂動論])[
  $g$~個の状態が縮退した準位では、その状態の中だけで摂動の行列$W_(b a) = chevron.l b|hat(H)'|a chevron.r$を作って対角化し、固有値を1~次のエネルギーの補正、固有ベクトルを摂動を加えたときの出発点の状態とします。

  この方法を、#strong[縮退のある摂動論]（degenerate perturbation theory）と呼びます。
]

#readeq[
  - #strong[準位の分裂]：$W$の固有値が違えば、縮退していた準位は、最大$g$本に分かれます。固有値が重なれば、その分の縮退は1~次では残ります。
  - #strong[0で割らない]：出発点に$W$の固有ベクトルを選ぶと、縮退した状態どうしの非対角成分は0になり、#box[第1節]の和の中で0で割る項は分子も0なので、和から除けます（縮退した状態の成分は、次の次数で決まります）。
  - #strong[ふつうの場合との関係]：$g = 1$なら$W$は1~つの数$chevron.l n|hat(H)'|n chevron.r$で、#box[第1節]の式に戻ります。
]

#part[正方形の箱]

#step(3, [左下の$1 slash 4$にポテンシャルを加える])[
  1辺$L$の正方形の箱の左下$0 < x < L slash 2$、$0 < y < L slash 2$だけに、ポテンシャル$V_0$を加えます（図3.1左）。$(n_x, n_y) = (1, 2)$と$(2, 1)$は、どちらもエネルギー$5 E_1$で縮退しています。

  $W$の対角成分は、左下にいる確率に$V_0$をかけたもので、$x$と$y$のそれぞれで半分ずつ（#box[第1節]の確認問題1.1(1)）なので$V_0 slash 4$です。

  $phi_(1 2)$と$phi_(2 1)$をつなぐ非対角成分は
  $ W_(12) = V_0 integral_0^(L slash 2) phi_1 phi_2 dif x integral_0^(L slash 2) phi_2 phi_1 dif y = V_0 (4 / (3 pi))^2 = (16 V_0) / (9 pi^2) $
  です（$integral_0^(L slash 2) phi_1 phi_2 dif x = 4 slash (3 pi)$、確認問題3.1）。
]

#step(4, [対角化する])[
  $W$は1~行目$(1 slash 4, d)$、2~行目$(d, 1 slash 4)$に$V_0$をかけた行列（$d = 16 slash (9 pi^2) approx 0.180$）です。固有値は$V_0 (1 slash 4 plus.minus d)$で、固有ベクトルは$(1, 1) slash sqrt(2)$と$(1, -1) slash sqrt(2)$です。出発点の状態は
  $ chi_plus.minus = 1 / sqrt(2) (phi_(1 2) plus.minus phi_(2 1)), quad E^((1)) = V_0 (1 / 4 plus.minus 16 / (9 pi^2)) approx 0.43 V_0, quad 0.07 V_0 $
  です。$chi_+$は左下と右上に、$chi_-$は左上と右下に集まるので、$chi_+$のほうが$V_0$の場所にいる確率が大きく、エネルギーも上がります（図3.1）。縮退は解け、準位は2~本に分かれます（図3.2）。
]

#zu("3.1", fig31, [正方形の箱の左下の$1 slash 4$だけにポテンシャル$V_0$を加える（左）。縮退した$(1, 2)$と$(2, 1)$の組み合わせ$chi_plus.minus$の確率密度（中、右）。オレンジの枠が$V_0$の場所。])

#zu("3.2", fig32, [正方形の箱の準位の、1~次の摂動による変化（$E_1 = pi^2 ℏ^2 slash (2 m L^2)$）。基底状態は$V_0 slash 4$だけ上がり、縮退した$5 E_1$は$chi_+$と$chi_-$の2~本に分かれる。])

#part[対角化しなくてよい基底]

#theorem(title: [交換する演算子と縮退のある摂動論])[
  エルミート演算子$hat(A)$が$hat(H)_0$とも$hat(H)'$とも交換し、縮退した状態$|a chevron.r$が$hat(A)$の固有状態で、固有値がすべて違うとします。そのとき$W$は、この基底で対角行列です。
]

#step(5, [証明と使い方])[
  $hat(A) |a chevron.r = alpha_a |a chevron.r$とすると、$[hat(A), hat(H)'] = 0$から
  $ 0 = chevron.l b|(hat(A) hat(H)' - hat(H)' hat(A))|a chevron.r = (alpha_b - alpha_a) chevron.l b|hat(H)'|a chevron.r $
  です。$alpha_b != alpha_a$なら$W_(b a) = 0$です。実際の問題では、摂動が保つ対称性（回転、鏡に映す操作など）の演算子を$hat(A)$に選び、その固有状態を出発点にすれば、対角化せずに#box[第1節]の式が使えます。

  正方形の箱の例では、対角線$y = x$について折り返す操作が$hat(H)'$を変えないので、その固有状態の$chi_+$（変わらない）と$chi_-$（符号が変わる）が、はじめから正しい出発点です。
]

#stuck[
  #qa(
    [$phi_(1 2)$と$phi_(2 1)$を出発点にして、#box[第1節]の式で計算してはいけないのですか。],
    [いけません。対角成分を足すだけだと、どちらも$V_0 slash 4$で、分かれ方が出てきません。しかも状態の補正では、$W_(12) != 0$の項が0で割る形になります。摂動を加えると、固有状態は$phi_(1 2)$や$phi_(2 1)$ではなく、それらを半分ずつ混ぜた$chi_plus.minus$に近づくからです。],
  )
]

#misread[
  「縮退した準位に摂動を加えると、かならず分かれる」は誤りです。$W$の固有値が重なれば、1~次では分かれません（確認問題3.3。この例は2~次で分かれます）。

  一方、$90 degree$~回しても変わらない実スカラーのポテンシャルを加えたこの正方形の井戸では、$phi_(1 2)$と$phi_(2 1)$から出た2~つの準位は、どんな次数でも分かれません（固有状態を$90 degree$~回すと、それに直交する、同じエネルギーの固有状態になるからです）。
]

#summary[縮退した準位では、その中の摂動の行列$W$の固有値が1~次の補正です。\ 摂動と交換し、固有値で状態を見分ける演算子を選べば、$W$は対角です。]

#exercise("E3-0", [縮退した3つの状態],kind:[例題])[
孤立した3~重の縮退準位で、正規直交基底を$a,b,c$とします。この空間での摂動の行列は
$ v mat(0,1,1;1,0,0;1,0,0) $
です。$v>0$はほかの準位との間隔に比べて小さいとします。1~次の補正と、対応する規格化した出発点の状態を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  1辺$L$の正方形の無限井戸で、左下の4分の1だけに$V_0$を加えます。$phi_n (x)=sqrt(2 slash L) sin(n pi x slash L)$、$E_1=pi^2 ℏ^2 slash (2m L^2)$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_0^(L slash 2) phi_1 phi_2 dif x = 4 slash (3 pi)$を示しなさい。],
    [(2)　2~行2~列のエルミート行列の固有値が$(W_(11) + W_(22)) slash 2 plus.minus sqrt((W_(11) - W_(22))^2 slash 4 + |W_(12)|^2)$であることを示しなさい。],
    [(3)　基底状態$(1, 1)$の1~次の補正が$V_0 slash 4$であることを確かめ、$V_0 = 0.5 E_1$のとき、基底状態と、$(1,2)$と$(2,1)$から分かれた2準位について、1~次までのエネルギーを$E_1$で表しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  角振動数$omega$、質量$m$の2~次元の等方的な振動子（$x$、$y$の向きの振動子の和）に、$hat(H)' = kappa x y$を加えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　縮退した$(n_x, n_y) = (1, 0)$と$(0, 1)$の中の$W$を、生成消滅演算子で求めなさい。],
    [(2)　1~次の補正と出発点の状態を求めなさい。また、$(1, 0)$の状態から出発して#box[第1節]の状態の補正の式を使うと、どこで困るかを答えなさい。],
    [(3)　$u = (x + y) slash sqrt(2)$、$v = (x - y) slash sqrt(2)$に変数を変えると、厳密に2~つの振動子に分かれます。2~つの準位の差を$kappa$の1~次まで求め、(2)と比べなさい。],
  )
]

#exercise("s3.3", [3.3])[
  摂動と交換する演算子を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正方形の箱の左半分$0 < x < L slash 2$だけに$V_0$を加えます。$(1, 2)$と$(2, 1)$の中の$W$を求めなさい。],
    [(2)　(1)で$W$が対角になる理由を、$y -> L - y$と折り返す操作を使って説明しなさい。],
    [(3)　(1)の摂動で、$5 E_1$の準位は1~次で分かれますか。分かれない場合は、何が同じになっているからか答えなさい。],
  )
]

#deepdive[
  $W$の固有値が重なって1~次で縮退が残るときは、2~次の摂動の中で同じように行列を作って対角化します。

  また、縮退していなくても、エネルギーの近い準位どうしがあると、#box[第1節]の式の分母が小さくなって混ざり方が大きくなります。

  そのときは、近い準位どうしをまとめて、この節と同じように対角化するほうが正確です。結晶の中の電子では、この方法でエネルギーの帯のすき間を求めます（#box[第53巻]#box[第3節]「バンドギャップ」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([縮退した準位では、#box[第1節]の式がそのままでは使えない理由を説明できる], [ステップ1、式を読む（0で割らない）、手が止まりやすいところ、確認問題3.2]),
  ([縮退した状態の中で摂動の行列を作って対角化し、1~次の補正と出発点の状態を求められる], [ステップ2〜4、定義、図3.1・3.2、確認問題3.1・3.2]),
  ([摂動と交換する演算子を使って、対角化しなくてよい基底を選べる], [定理、ステップ5、よくある誤解、確認問題3.3]),
)

#nextsec([第4節　シュタルク効果])[
  水素原子に一様な電場をかけたときの準位の変化を計算します。縮退していない基底状態は1~次では変わらず、縮退した$n = 2$の準位は1~次で3~本に分かれることを、この節の方法で示します。
]
]
