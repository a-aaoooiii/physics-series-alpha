#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：縮退した固有値への射影（係数が実数の場合の模式図）。|1⟩（右）と |−1⟩（左奥、斜め）の線形結合でできる平面（灰色）と、
// それに垂直な |0⟩（上）。状態 |ψ⟩ の成分は(c1, c−1, c0) = (0.71, 0.5, 0.5)。平面への射影がP̂_{E1}|ψ⟩、上への射影がP̂_{E0}|ψ⟩。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.0
  let p(a, b, h) = (s * (a - 0.55 * b), s * (0.38 * b + 0.85 * h))
  line(p(-0.15, -0.15, 0), p(1.25, -0.15, 0), p(1.25, 1.05, 0), p(-0.15, 1.05, 0), close: true, fill: c.gray-l, stroke: 0.5pt + c.line)
  line(p(0, 0, 0), p(1.35, 0, 0), stroke: 1.0pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.45))
  line(p(0, 0, 0), p(0, 1.15, 0), stroke: 1.0pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.45))
  line(p(0, 0, 0), p(0, 0, 1.1), stroke: 1.0pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.45))
  content(p(1.37, 0, 0), anchor: "west", lab(size: 8pt)[$|1 chevron.r$])
  content(p(0, 1.17, 0), anchor: "south-east", lab(size: 8pt)[$|class("unary", -)1 chevron.r$])
  content(p(0, 0, 1.12), anchor: "south", lab(size: 8pt)[$|0 chevron.r$])
  let t = p(0.71, 0.5, 0.5)
  let sh = p(0.71, 0.5, 0)
  line(p(0, 0, 0), t, stroke: 1.5pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
  content((t.at(0) + 0.1, t.at(1)), anchor: "west", lab(size: 8pt, fill: c.blue)[$|psi chevron.r$])
  line(t, sh, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line(p(0, 0, 0), sh, stroke: 1.3pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.5))
  content(p(0.78, 0.5, 0), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$hat(P)_(E_1) |psi chevron.r$])
  line(p(0, 0, 0), p(0, 0, 0.5), stroke: 1.3pt + c.green, mark: (end: ">", fill: c.green, scale: 0.5))
  content(p(-0.04, 0, 0.52), anchor: "south-east", lab(size: 8pt, fill: c.green)[$hat(P)_(E_0) |psi chevron.r$])
  line(t, p(0, 0, 0.5), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
})

// 図5.2：リングの状態 |ψ⟩ = (|0⟩ + √2|1⟩ + i|−1⟩)/2でエネルギーを測り、E1が出たときの重みの変化。
// 測る前 |c_n|² = n = 0、1、−1に1/4、1/2、1/4。測ったあと0、2/3、1/3（比2 : 1はそのまま）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 2.7
  let bw = 0.5
  let panel(ox, ws, ttl) = {
    line((ox - 0.25, 0), (ox + 2.3, 0), stroke: 0.6pt + c.sub)
    for (i, (lbl, v, vt)) in ws.enumerate() {
      let x = ox + i * 0.8
      if v > 0 { rect((x, 0), (x + bw, v * sy), fill: c.blue-l, stroke: 0.8pt + c.blue) }
      content((x + bw / 2, -0.08), anchor: "north", lab(size: 8pt)[$#lbl$])
      content((x + bw / 2, v * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[#vt])
    }
    content((ox + 2.35, 0), anchor: "west", lab(size: 8pt)[$n$])
    content((ox + 1.0, 2.25), anchor: "south", lab(size: 8pt)[#ttl])
  }
  panel(0, (([$0$], 0.25, [$1 slash 4$]), ([$1$], 0.5, [$1 slash 2$]), ([$-1$], 0.25, [$1 slash 4$])), [測る前の$|c_n|^2$])
  panel(5.0, (([$0$], 0.0, [$0$]), ([$1$], 2 / 3, [$2 slash 3$]), ([$-1$], 1 / 3, [$1 slash 3$])), [$E_1$が出たあとの$|c_n|^2$])
  line((2.55, 0.95), (4.6, 0.95), stroke: 0.9pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.58, 1.03), anchor: "south", lab(size: 8pt)[$hat(P)_(E_1)$をかけて])
  content((3.58, 0.87), anchor: "north", lab(size: 8pt)[規格化する])
})

#opener(no: 5, title: [スペクトル分解], subtitle: [観測量を、固有値と射影の和に分けて書く])

#goals(time: [70〜90分],
  [#strong[射影演算子]$hat(P)_n = |n chevron.r chevron.l n|$の性質を示し、完全性$sum_n |n chevron.r chevron.l n| = hat(1)$を使える],
  [観測量を#strong[スペクトル分解]$hat(A) = sum_n a_n |n chevron.r chevron.l n|$で書き、関数$f(hat(A))$を計算できる],
  [測定の公理を射影演算子で書き直し、縮退した固有値の確率と、測ったあとの状態を求められる],
)

#prereq[第2節（測定の公理）、第3節（ディラック記法）、第4節（演算子の行列表示）、第9巻第4節（エルミート行列）、第27巻第8節（固有関数の完全性）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第9巻第4節では、エルミート行列$H$を、固有ベクトルを並べたユニタリ行列$U$で$U^dagger H U = D$と対角化しました。

両辺の左から$U$、右から$U^dagger$をかけると$H = U D U^dagger$で、これを列ごとに書くと、$H$は「固有ベクトルの向きの成分を取り出して、固有値倍する」操作の和になります。

量子力学では、この分け方がよく役に立ちます。第2節の測定の公理は「固有値$a$の成分を取り出す」ことで、第8節では、ハミルトニアンの指数関数で時間発展を書きます。

この節では、成分を取り出す演算子（射影演算子）を作り、観測量をその和で書きます。

#recall(src: [第2節、第3節、第4節、第9巻第4節、第27巻第8節])[
  - 測定の公理（第2節）：値$a$の確率は、固有値が$a$の項の$|c_n|^2$の和で、直後の状態は、その項を取り出して規格化したものです。
  - ディラック記法と行列表示（第3節、第4節）：$|psi chevron.r = sum_n |n chevron.r chevron.l n|psi chevron.r$、$A_(m n) = chevron.l m|hat(A)|n chevron.r$で、$hat(A) |psi chevron.r$のブラは$chevron.l psi|hat(A)^dagger$です。
  - エルミート行列（第9巻第4節）：縮退していても、正規直交な固有ベクトルを並べたユニタリ行列$U$で、$U^dagger H U = D$（固有値の並ぶ対角行列）と対角化できます。
  - 固有関数の完全性（第27巻第8節）：完全な組ではどんな関数も$sum c_n phi_n$と展開でき、規格化した固有関数で$sum_n phi_n (x) phi_n (x')^* = delta(x - x')$です。
]

#part[射影演算子]

#step(1, [ケットとブラを、逆の順に並べる])[
  これまでは、ブラとケットを$chevron.l n|psi chevron.r$の順に並べて、数を作りました。逆の順に並べた$|n chevron.r chevron.l n|$を、ケット$|psi chevron.r$にかけると
  $ (|n chevron.r chevron.l n|) |psi chevron.r = |n chevron.r chevron.l n|psi chevron.r = c_n |n chevron.r $
  です。$|n chevron.r chevron.l n|$は、状態から$|n chevron.r$の向きの成分だけを取り出す演算子です。第3節の図3.2で、矢印から片方の軸への影を作る操作にあたります。
]

#definition(title: [定義　射影演算子])[
  正規直交なケット$|n chevron.r$について、$hat(P)_n = |n chevron.r chevron.l n|$を、$|n chevron.r$への#strong[射影演算子]（projection operator）と呼びます。

  いくつかの正規直交なケット$|k chevron.r$について、$sum_k |k chevron.r chevron.l k|$を、それらの線形結合でできる状態全体への射影演算子と呼びます。
]

#step(2, [射影演算子の性質])[
  $hat(P)_n$を2~回かけると、$chevron.l n|n chevron.r = 1$なので
  $ hat(P)_n^2 = |n chevron.r chevron.l n|n chevron.r chevron.l n| = |n chevron.r chevron.l n| = hat(P)_n $
  です。影の影は、影のままです。$m != n$なら、$chevron.l m|n chevron.r = 0$から$hat(P)_m hat(P)_n = 0$です。また、$chevron.l phi|hat(P)_n|psi chevron.r = chevron.l phi|n chevron.r chevron.l n|psi chevron.r$は、$chevron.l psi|hat(P)_n|phi chevron.r^*$と等しいので、$hat(P)_n$はエルミートです。

  基底$|m chevron.r$での行列は、$(n, n)$成分だけが1で、ほかは0です。
]

#step(3, [射影を全部足すと、何もしない演算子])[
  どの状態も$|psi chevron.r = sum_n |n chevron.r chevron.l n|psi chevron.r$と展開できるので
  $ (sum_n |n chevron.r chevron.l n|) |psi chevron.r = |psi chevron.r $
  がすべての$|psi chevron.r$で成り立ちます。したがって
  $ sum_n |n chevron.r chevron.l n| = hat(1) $
  です（$hat(1)$は何もしない演算子）。第27巻第8節と同じく、これを完全性の関係と呼びます。ブラとケットのあいだのどこにでも、この$hat(1)$をはさめます。

  第3節ステップ4の$chevron.l chi|psi chevron.r = sum_n chevron.l chi|n chevron.r chevron.l n|psi chevron.r$も、第4節ステップ2の行列の積も、$hat(1)$をはさんだ式です。
]

#readeq[
  - #strong[意味]：状態を、たがいに直交する向きの成分に分けて、全部足し直すと、元に戻ります。これが基底の完全性です。
  - #strong[行列では]：$|n chevron.r$の成分の縦ベクトルを$bold(u)_n$とすると、$|n chevron.r chevron.l n|$は縦ベクトルと横ベクトルの積$bold(u)_n bold(u)_n^dagger$（正方行列）です。$sum_n bold(u)_n bold(u)_n^dagger = U U^dagger = I$です。
  - #strong[関数では]：第27巻第8節の$sum_n phi_n (x) phi_n (x')^* = delta(x - x')$は、同じ関係を位置の成分で書いたものです（第6節）。
  - #strong[確かめ]：$chevron.l psi|psi chevron.r = sum_n chevron.l psi|n chevron.r chevron.l n|psi chevron.r = sum_n |c_n|^2$で、第1節の結果と同じです。
]

#part[スペクトル分解]

#step(4, [観測量を、射影で分ける])[
  観測量$hat(A)$の固有ケット$|n chevron.r$（$hat(A) |n chevron.r = a_n |n chevron.r$）は、正規直交基底にとれます。$hat(A)$の右に完全性の関係をはさむと
  $ hat(A) = hat(A) sum_n |n chevron.r chevron.l n| = sum_n hat(A) |n chevron.r chevron.l n| = sum_n a_n |n chevron.r chevron.l n| $
  です。$hat(A)$は、それぞれの固有ケットの向きの成分を取り出して、固有値倍したものの和です。行列で書くと、$sum_n a_n bold(u)_n bold(u)_n^dagger = U D U^dagger$で、第9巻第4節の対角化そのものです。
]

#definition(title: [定義　スペクトル分解])[
  観測量$hat(A)$を、固有値$a_n$と固有ケットへの射影演算子で
  $ hat(A) = sum_n a_n |n chevron.r chevron.l n| $
  と書くことを、$hat(A)$の#strong[スペクトル分解]（spectral decomposition）と呼びます。

  同じ固有値$a$の項をまとめると、$hat(A) = sum_a a thin hat(P)_a$で、$hat(P)_a$は固有値$a$の固有ケットすべてへの射影演算子です。
]

#step(5, [演算子の関数を作る])[
  スペクトル分解を2~回かけると、$hat(P)_m hat(P)_n$が$m = n$のときだけ残るので
  $ hat(A)^2 = sum_m sum_n a_m a_n |m chevron.r chevron.l m|n chevron.r chevron.l n| = sum_n a_n^2 |n chevron.r chevron.l n| $
  です。くり返すと$hat(A)^k = sum_n a_n^k |n chevron.r chevron.l n|$です。べき級数$f(a) = sum_k f_k a^k$で決まる関数では、各べきを足して
  $ f(hat(A)) = sum_n f(a_n) |n chevron.r chevron.l n| $
  です。演算子の関数は、固有ケットごとに、固有値を関数に入れたものをかけるだけです。第9巻第6節で、対角化した行列の指数関数を、対角の数の指数関数で求めたことと同じです。
]

#readeq[
  - #strong[意味]：$hat(A)$の関数は、$hat(A)$と同じ固有ケットをもち、固有値が$f(a_n)$に変わった演算子です。
  - #strong[逆演算子]：0の固有値がなければ、$f(a) = 1 slash a$として$hat(A)^(-1) = sum_n a_n^(-1) |n chevron.r chevron.l n|$です。$hat(A) hat(A)^(-1) = sum_n |n chevron.r chevron.l n| = hat(1)$で確かめられます。
  - #strong[確かめ]：$f(a) = 1$なら$f(hat(A)) = sum_n |n chevron.r chevron.l n| = hat(1)$で、完全性の関係に戻ります。
]

#part[測定を射影で書く]

#step(6, [確率と、測ったあとの状態])[
  値$a$への射影演算子$hat(P)_a$を使うと、第2節の測定の公理は、縮退によらず同じ形に書けます。$hat(P)_a |psi chevron.r$は、$|psi chevron.r$から固有値$a$の項だけを取り出したケットです。

  その大きさの2乗は、$hat(P)_a$がエルミートで、ステップ2と同じ計算で$hat(P)_a^2 = hat(P)_a$なので
  $ p(a) = chevron.l psi|hat(P)_a^dagger hat(P)_a|psi chevron.r = chevron.l psi|hat(P)_a|psi chevron.r $
  で、これが値$a$の出る確率です（固有値$a$の項の$|c_n|^2$の和になります）。$a$が出た直後の状態は
  $ |psi chevron.r -> (hat(P)_a |psi chevron.r) / sqrt(p(a)) $
  です。取り出した部分を、大きさ1にそろえたものです。
]

#example("read-5",split:false,title: [縮退したエネルギーを測る])[
  第1節のリングで、$|n chevron.r$を運動量$p_n$の固有状態とし、$|psi chevron.r = (|0 chevron.r + sqrt(2) |1 chevron.r + ii |class("unary", -)1 chevron.r) slash 2$を考えます。エネルギー$p_n^2 slash (2 m)$は、$n = 1$と$n = -1$で等しい値$E_1$です（$n = 0$は$E_0 = 0$）。

  $E_1$への射影演算子は$hat(P)_(E_1) = |1 chevron.r chevron.l 1| + |class("unary", -)1 chevron.r chevron.l -1|$で
  $ hat(P)_(E_1) |psi chevron.r = 1 / 2 (sqrt(2) |1 chevron.r + ii |class("unary", -)1 chevron.r), quad p(E_1) = 2 / 4 + 1 / 4 = 3 / 4 $
  です（図5.1）。$E_1$が出た直後の状態は、これを$sqrt(3 slash 4)$で割った$(sqrt(2) |1 chevron.r + ii |class("unary", -)1 chevron.r) slash sqrt(3)$です。$|1 chevron.r$と$|class("unary", -)1 chevron.r$の重みの比$2 : 1$と、位相因子の比$ii$は、測る前のまま残ります（図5.2）。

  このあと運動量を測ると、$p_1$が確率$2 slash 3$、$-p_1$が確率$1 slash 3$で出ます。
]

#zu("5.1", fig51, [縮退した固有値への射影（係数が実数の場合の模式図）。$|1 chevron.r$と$|class("unary", -)1 chevron.r$の線形結合でできる平面への影が$hat(P)_(E_1) |psi chevron.r$、残りの向きへの影が$hat(P)_(E_0) |psi chevron.r$で、2~つを足すと$|psi chevron.r$に戻る。])

#zu("5.2", fig52, [#study-ref("read-5")[解説例「縮退したエネルギーを測る」]の状態でエネルギーを測り、$E_1$が出たときの重みの変化。$n = 0$の重みは0になり、$n = plus.minus 1$の重みの比$2 : 1$は残る。])

#stuck[
  #qa(
    [縮退があるとき、測ったあとの状態を、$|1 chevron.r$と$|class("unary", -)1 chevron.r$のどちらか一方にしてはいけないのですか。],
    [いけません。エネルギーを測っただけでは、$n = 1$と$n = -1$のどちらなのかはわかりません。測定で決まるのは「エネルギーが$E_1$」ということだけなので、その条件に合う部分を、比も位相も保ったまま取り出します。どちらか一方にするのは、運動量まで測ったときです。],
  )
]

#misread[
  「$|n chevron.r chevron.l n|$と$chevron.l n|n chevron.r$は、同じものを逆に書いただけ」は誤りです。$chevron.l n|n chevron.r = 1$は数ですが、$|n chevron.r chevron.l n|$は、ケットを別のケットに変える演算子です。

  成分で書くと、横ベクトルと縦ベクトルの積は1~つの数、縦ベクトルと横ベクトルの積は行列です。
]

#summary[射影演算子$|n chevron.r chevron.l n|$を全部足すと$hat(1)$で、観測量は$hat(A) = sum_n a_n |n chevron.r chevron.l n|$と分けられます。\ 値$a$の確率は$chevron.l psi|hat(P)_a|psi chevron.r$、測ったあとの状態は$hat(P)_a |psi chevron.r$を規格化したものです。]

#exercise("E5-0", [同じ2乗をもつ値をまとめる],kind:[例題])[
無次元の観測量$hat(A)$には固有値$-2,0,2$があり、対応する正規直交基底を順に$|u chevron.r, |v chevron.r, |w chevron.r$とします。状態$(|u chevron.r+2 |v chevron.r-ii |w chevron.r) slash sqrt(6)$で$hat(A)^2$だけを理想的に測ります。

4が出る確率と直後の状態を求め、続けて$hat(A)$を測ると何が出るか答えてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  正規直交基底$|1 chevron.r$、$|2 chevron.r$で、$|chi_plus.minus chevron.r = (|1 chevron.r plus.minus |2 chevron.r) slash sqrt(2)$とし、$hat(P)_plus.minus = |chi_plus.minus chevron.r chevron.l chi_plus.minus|$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(P)_+$、$hat(P)_-$の行列を書き、$hat(P)_+ + hat(P)_- = hat(1)$、$hat(P)_+ hat(P)_- = 0$を確かめなさい。],
    [(2)　$hat(B) = b (hat(P)_+ - hat(P)_-)$（$b$は正の実数）の行列を書き、固有値を答えなさい。],
    [(3)　状態$|1 chevron.r$で$hat(B)$を測ったとき、出る値と確率、出た直後の状態を求めなさい。],
  )
]

#exercise("s5.2", [5.2])[
  正規直交基底$|"L" chevron.r$、$|"R" chevron.r$で、ハミルトニアンの対角成分は$E_0$、非対角成分は$-Delta$です。$Delta>0$とし、$lr(|plus.minus chevron.r)=(|"L" chevron.r plus.minus |"R" chevron.r) slash sqrt(2)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　スペクトル分解$hat(H) = (E_0 - Delta) |class("unary", +) chevron.r chevron.l +| + (E_0 + Delta) |class("unary", -) chevron.r chevron.l -|$を、行列で確かめなさい。],
    [(2)　$hat(H)^2$を、スペクトル分解と行列の積の2~通りで求めなさい。],
    [(3)　$(hat(H) - E_0)^2 = Delta^2 hat(1)$を示し、その理由を固有値から説明しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  リングの上の状態$|psi chevron.r = (|0 chevron.r + |1 chevron.r + |class("unary", -)1 chevron.r + |2 chevron.r) slash 2$を考えます。周長は$L$、質量は$m$です。$chevron.l x|n chevron.r=ee^(2 pi ii n x slash L) slash sqrt(L)$、$E_n=p_n^2 slash (2 m)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギーを測ったとき、出る値とその確率を求めなさい。],
    [(2)　$E_1$（$n = plus.minus 1$のエネルギー）が出た直後の状態を求め、波動関数で書きなさい。],
    [(3)　続けてパリティを測ると、何がどんな確率で出ますか。理由も答えなさい。],
  )
]

#deepdive[
  同じ固有値をもつ状態の間で基底を取り直しても、その固有値への射影は変わりません。2つの基底の和と差を規格化して新しい基底にし、確かめてみましょう。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([射影演算子の性質を示し、完全性の関係を使える], [ステップ1〜3、定義（射影演算子）、式を読む、よくある誤解、確認問題5.1]),
  ([スペクトル分解を書き、演算子の関数を計算できる], [ステップ4・5、定義（スペクトル分解）、式を読む、確認問題5.2]),
  ([測定の公理を射影演算子で書き、縮退した固有値の確率と測ったあとの状態を求められる], [ステップ6、#study-ref("read-5")[解説例「縮退したエネルギーを測る」]、図5.1・5.2、手が止まりやすいところ、確認問題5.1・5.3]),
)

#nextsec([第6節　位置表示と運動量表示])[
  固有値が連続な位置と運動量の固有状態を、デルタ関数で規格化し、波動関数を$chevron.l x|psi chevron.r$と書き直します。
]
]
