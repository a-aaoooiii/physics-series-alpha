#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：2つの準位（E_1 = 0、E_2 = Δ）を、大きさ v の行列要素でつないだときのエネルギー（Δ を単位）。
// 厳密な値 1/2 ± √(1/4 + v²)（青）と、2次の摂動 −v²、1 + v²（オレンジの破線）。下の準位は下がり、上の準位は上がる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.0 * sx - 0.2, 0), (1.0 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75 * sy), (0, 1.85 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.0 * sx + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$v slash Delta$])
  content((0, 1.88 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E slash Delta$])
  for (v, t) in ((-1, [$-1$]), (-0.5, [$-0.5$]), (0.5, [$0.5$]), (1, [$1$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    // 横軸の下は下の曲線が通るので、札は横軸の上に置く
    content((v * sx, 0.16), anchor: "south", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((-0.06, 1 * sy), (0.06, 1 * sy), stroke: st)
  // 上の曲線は v = 0 でちょうど 1 を通るので、札は目盛りの左下に置く
  content((-0.1, 1 * sy - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  curve(v => (v * sx, (0.5 + calc.sqrt(0.25 + v * v)) * sy), -1, 1, n: 100, stroke: 1.2pt + c.blue)
  curve(v => (v * sx, (0.5 - calc.sqrt(0.25 + v * v)) * sy), -1, 1, n: 100, stroke: 1.2pt + c.blue)
  curve(v => (v * sx, (1 + v * v) * sy), -0.85, 0.85, n: 80, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  curve(v => (v * sx, -v * v * sy), -0.85, 0.85, n: 80, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((1.02 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[厳密な値])
  content((0.72 * sx, 1.72 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[2次の摂動])
})

// 図2.2：x⁴ の項 βx⁴ を加えた振動子の基底状態のエネルギー（ℏω を単位、g = βℓ⁴/(ℏω)）。
// 数値で対角化した値（青、120 個の基底）と、1次 1/2 + 3g/4（オレンジの破線）、2次 1/2 + 3g/4 − 21g²/8（緑の破線）。
#let fig22-data = ((0.0, 0.5), (0.01, 0.50726), (0.02, 0.51409), (0.03, 0.52056), (0.04, 0.52673), (0.05, 0.53264), (0.06, 0.53832), (0.07, 0.54379), (0.08, 0.54907), (0.09, 0.55419), (0.1, 0.55915), (0.11, 0.56396), (0.12, 0.56865), (0.13, 0.57322), (0.14, 0.57767), (0.15, 0.58202), (0.16, 0.58627), (0.17, 0.59043), (0.18, 0.5945), (0.19, 0.59849), (0.2, 0.60241))
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 24.0
  let sy = 18.0
  let y0 = 0.48
  let st = (paint: c.sub, thickness: 0.5pt)
  let P(g, e) = (g * sx, (e - y0) * sy)
  line(P(0, y0), P(0.21, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, y0), P(0, 0.665), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.21 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$g$])
  content(P(0, 0.668), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_0 slash (ℏ omega)$])
  for g in (0.05, 0.1, 0.15, 0.2) {
    line((g * sx, -0.06), (g * sx, 0.06), stroke: st)
    content((g * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#str(g)$])
  }
  for e in (0.5, 0.55, 0.6, 0.65) {
    line((-0.06, (e - y0) * sy), (0.06, (e - y0) * sy), stroke: st)
    content((-0.12, (e - y0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#str(e)$])
  }
  line(..fig22-data.map(((g, e)) => P(g, e)), stroke: 1.3pt + c.blue)
  curve(g => P(g, 0.5 + 0.75 * g), 0, 0.2, n: 20, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  curve(g => P(g, 0.5 + 0.75 * g - 2.625 * g * g), 0, 0.2, n: 60, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  content(P(0.203, 0.65), anchor: "west", lab(size: 8pt, fill: c.orange)[1次])
  content(P(0.203, 0.6024), anchor: "west", lab(size: 8pt, fill: c.blue)[数値計算])
  content(P(0.203, 0.545), anchor: "west", lab(size: 8pt, fill: c.green)[2次まで])
})

#opener(no: 2, title: [2次の摂動], subtitle: [1次では見えない効果を拾い、非調和振動子のエネルギーを求める])

#goals(time: [70〜90分],
  [#strong[2~次の摂動]のエネルギーの補正$sum_(m != n) |chevron.l m|hat(H)'|n chevron.r|^2 slash (E_n^((0)) - E_m^((0)))$を導ける],
  [基底状態の2~次の補正がいつも0以下になることと、準位が押し合うことを説明できる],
  [$x^3$や$x^4$の項を加えた振動子のエネルギーを、生成消滅演算子で計算できる（#strong[非調和振動子の摂動]）],
)

#prereq[#box[第1節]（摂動論、1~次の摂動）、#box[第40巻]#box[第9節]（生成消滅演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

前の節の#study-ref("read-1")[解説例「底を傾けた無限井戸」]や、一様な力を加えた振動子では、エネルギーの1~次の補正が0でした。それでも状態は形を変えるので、エネルギーも変わるはずです。

また、分子の振動はばねの力が正確には変位に比例しないので、エネルギーの間隔が少しずつずれます。

この節では、補正を$lambda^2$まで求め、こうした効果を計算します。

#recall(src: [#box[第1節]、#box[第40巻]#box[第9節]])[
  - 1~次の摂動（#box[第1節]）：$hat(H) = hat(H)_0 + lambda hat(H)'$で、$E_n^((1)) = chevron.l n|hat(H)'|n chevron.r$です。状態の補正$|psi_n^((1)) chevron.r$は、$|m chevron.r$（$m != n$）の係数が$chevron.l m|hat(H)'|n chevron.r slash (E_n^((0)) - E_m^((0)))$で、$chevron.l n|psi_n^((1)) chevron.r = 0$と選びました。
  - 次数ごとの式（#box[第1節]）：$lambda$の同じ次数の項を両辺で比べました。1~次の式は$(hat(H)_0 - E_n^((0))) |psi_n^((1)) chevron.r = (E_n^((1)) - hat(H)') |n chevron.r$でした。
  - 生成消滅演算子（#box[第40巻]#box[第9節]）：$ell = sqrt(ℏ slash (m omega))$として$hat(x) = ell (hat(a) + hat(a)^dagger) slash sqrt(2)$、$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$、$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$、$E_n = (n + 1 slash 2) ℏ omega$です。
]

#part[2~次の補正]

#step(1, [$lambda^2$の項を比べる])[
  固有値の式で$lambda^2$の項を集めると
  $ (hat(H)_0 - E_n^((0))) |psi_n^((2)) chevron.r = (E_n^((1)) - hat(H)') |psi_n^((1)) chevron.r + E_n^((2)) |n chevron.r $
  です。左から$chevron.l n|$をかけると、左辺は#box[第1節]と同じ理由で0です。$chevron.l n|psi_n^((1)) chevron.r = 0$なので、$0 = -chevron.l n|hat(H)'|psi_n^((1)) chevron.r + E_n^((2))$で、$E_n^((2)) = chevron.l n|hat(H)'|psi_n^((1)) chevron.r$です。
]

#step(2, [状態の補正を入れる])[
  1~次の状態の補正を代入し、$chevron.l n|hat(H)'|m chevron.r = chevron.l m|hat(H)'|n chevron.r^*$（$hat(H)'$はエルミート）を使うと
  $ E_n^((2)) = sum_(m != n) (chevron.l n|hat(H)'|m chevron.r chevron.l m|hat(H)'|n chevron.r) / (E_n^((0)) - E_m^((0))) = sum_(m != n) abs(chevron.l m|hat(H)'|n chevron.r)^2 / (E_n^((0)) - E_m^((0))) $
  です。
]

#definition(title: [定義　2~次の摂動])[
  摂動論で$lambda^2$までをとる近似を、#strong[2次の摂動]（second-order perturbation）と呼びます。$lambda = 1$として、エネルギーは
  $ E_n approx E_n^((0)) + chevron.l n|hat(H)'|n chevron.r + sum_(m != n) abs(chevron.l m|hat(H)'|n chevron.r)^2 / (E_n^((0)) - E_m^((0))) $
  です。
]

#readeq[
  - #strong[基底状態]：いちばん低い準位では、分母$E_0^((0)) - E_m^((0))$がどれも負なので、2~次の補正はいつも0以下です。基底状態は、2~次で上がることはありません。
  - #strong[準位の押し合い]：2~つの準位$n$、$m$をつなぐ項は、下の準位では負、上の準位では正です。この項だけを見ると、2~つの準位はたがいに遠ざかります（図2.1）。
  - #strong[計算の手間]：2~次の補正には、1~次の状態の補正しか使いません。$|psi_n^((2)) chevron.r$を求めなくても、エネルギーは$lambda^2$まで出せます。
]

#zu("2.1", fig21, [2~つの準位（差$Delta$）を、大きさ$v$の行列要素でつないだときのエネルギー。厳密な値と、2~次の摂動$-v^2 slash Delta$、$Delta + v^2 slash Delta$。下の準位は下がり、上の準位は上がる。])

#step(3, [一様な力を加えた振動子])[
  一様な力のポテンシャル$hat(H)' = F hat(x)$（#box[第1節]の確認問題1.2）では、$hat(x) |n chevron.r$は$|n plus.minus 1 chevron.r$だけを含み、行列要素は
  $ chevron.l n + 1|hat(x)|n chevron.r = ell sqrt((n + 1) / 2), quad chevron.l n - 1|hat(x)|n chevron.r = ell sqrt(n / 2) $
  です。分母はそれぞれ$-ℏ omega$、$+ℏ omega$なので
  $ E_n^((2)) = (F^2 ell^2) / 2 ((n + 1) / (-ℏ omega) + n / (ℏ omega)) = -(F^2 ell^2) / (2 ℏ omega) = -F^2 / (2 m omega^2) $
  です。ポテンシャル$m omega^2 x^2 slash 2 + F x$を平方完成すると、底の高さがちょうど$F^2 slash (2 m omega^2)$下がるので、厳密な値と一致します。
]

#part[非調和振動子]

#definition(title: [定義　非調和振動子の摂動])[
  調和振動子に$alpha x^3$や$beta x^4$などの項を加えた振動子を非調和振動子と呼びます。加えた項を摂動として、生成消滅演算子でエネルギーの補正を求めることを、#strong[非調和振動子の摂動]（perturbation of the anharmonic oscillator）と呼びます。
]

#step(4, [行列要素の数え方])[
  $hat(x)^k = (ell slash sqrt(2))^k (hat(a) + hat(a)^dagger)^k$を$|n chevron.r$にほどこすと、$k$~回の「1~つ上げる」と「1~つ下げる」の並べ方ごとに、係数$sqrt(dots)$の積がつきます。

  $chevron.l m|hat(x)^k|n chevron.r$が0でないのは、$m - n$が$k$と同じ偶奇で、$abs(m - n) <= k$のときだけです。たとえば
  $ chevron.l 0|(hat(a) + hat(a)^dagger)^4|0 chevron.r = 3, quad chevron.l 2|(hat(a) + hat(a)^dagger)^4|0 chevron.r = 6 sqrt(2), quad chevron.l 4|(hat(a) + hat(a)^dagger)^4|0 chevron.r = 2 sqrt(6) $
  です（上げ下げの並べ方を数えます。確認問題2.3）。
]

#step(5, [$x^4$の項])[
  $hat(H)' = beta hat(x)^4$の場合を考え、$g = beta ell^4 slash (ℏ omega)$と書きます。$hat(x)^4 = (ell^4 slash 4)(hat(a) + hat(a)^dagger)^4$なので、基底状態の1~次の補正は$3 beta ell^4 slash 4 = 3 g ℏ omega slash 4$です。2~次の補正には、$|2 chevron.r$と$|4 chevron.r$への行列要素$(6 sqrt(2) slash 4) beta ell^4$と$(2 sqrt(6) slash 4) beta ell^4$を使います。

  係数を確かめてみましょう。$Q=hat(a)+hat(a)^dagger$とおくと、$Q^2 |0 chevron.r=|0 chevron.r+sqrt(2)|2 chevron.r$です。もう1回$Q^2$をかけると
  $ Q^4 |0 chevron.r=3|0 chevron.r+6sqrt(2)|2 chevron.r+2sqrt(6)|4 chevron.r $
  です。最初の項は1~次の補正に使いました。残りの2項の分母は順に$-2 ℏ omega$、$-4 ℏ omega$なので
  $ E_0^((2)) = -(g^2 ℏ omega) (18 slash 4) / 2 - (g^2 ℏ omega) (6 slash 4) / 4 = -21 / 8 g^2 ℏ omega $
  です。まとめて$E_0 approx ℏ omega (1 slash 2 + 3 g slash 4 - 21 g^2 slash 8)$で、$g$が小さいところでは数値で求めた値によく合います（図2.2）。
]

#zu("2.2", fig22, [$beta x^4$を加えた振動子の基底状態のエネルギー（$g = beta ell^4 slash (ℏ omega)$）。数値計算の値（$|0 chevron.r$〜$|119 chevron.r$で作った行列を対角化）と、1~次の摂動、2~次までの摂動。$g$が小さいほど、次数を上げるとよく合う。])

#example("read-2",split:false,title: [$x^3$の項を加えた振動子])[
  分子の振動のポテンシャルは、つりあいの位置から伸ばす向きと縮める向きで形が違うので、ずれは$alpha x^3$の項から始まります。

  $hat(H)' = alpha hat(x)^3$の基底状態の1~次の補正は、奇関数の平均なので0です。2~次の補正には$|1 chevron.r$と$|3 chevron.r$だけが現れます。$chevron.l 1|(hat(a) + hat(a)^dagger)^3|0 chevron.r = 3$、$chevron.l 3|(hat(a) + hat(a)^dagger)^3|0 chevron.r = sqrt(6)$から、行列要素は$3 alpha ell^3 slash (2 sqrt(2))$と$sqrt(6) alpha ell^3 slash (2 sqrt(2))$です。

  分母は$-ℏ omega$、$-3 ℏ omega$なので
  $ E_0^((2)) = -(alpha^2 ell^6) / (ℏ omega) (9 / 8 + 6 / 8 times 1 / 3) = -11 / 8 (alpha^2 ell^6) / (ℏ omega) $
  です。$alpha$の符号によらず、エネルギーは下がります。この補正も、$beta x^4$の1~次の補正$3 beta ell^4 slash 4$も$ℏ^2$に比例します。
]

#stuck[
  #qa(
    [$x^3$の項があると、遠くでポテンシャルがいくらでも下がるので、束縛状態はないのではありませんか。],
    [そのとおりで、厳密には井戸の底の状態は、壁をトンネル効果で抜けて少しずつもれていきます。ただ、$alpha$が小さいと、壁は遠く高いので、もれる速さはとても小さく、底の近くの状態は長いあいだ形を保ちます。摂動論が与えるのは、この長生きする状態のエネルギーです。実際の分子では、もっと高い次数の項が加わって、遠くでポテンシャルは下がり続けません。],
  )
]

#misread[
  「2~次の補正は、行列要素の2乗をエネルギーの差で割った和なので、いつも正である」は誤りです。

  分母$E_n^((0)) - E_m^((0))$は、$m$が上の準位なら負、下の準位なら正です。基底状態ではすべて負で、2~次の補正は0以下です。
]

#summary[2~次の補正は$sum_(m != n) |chevron.l m|hat(H)'|n chevron.r|^2 slash (E_n^((0)) - E_m^((0)))$で、基底状態では0以下です。\ 非調和振動子では、生成消滅演算子で行列要素を数えて計算します。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  2~次の補正の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　もとのエネルギーが$E_1<E_2$で、摂動の対角成分が0、非対角成分がともに$v$の系を考えます。$v$は実数です。2つの準位の2~次の補正を求めなさい。次に行列を対角化し、固有値を$v$の2~次まで展開して、先ほどの結果と比べなさい。],
    [(2)　幅$L$の無限井戸に摂動$F(x-L slash 2)$を加えます。$E_n^((0))=n^2 E_1^((0))$、$integral_0^L phi_2 thin x thin phi_1 dif x=-16L slash (9pi^2)$として、基底状態の2~次の補正のうち$phi_2$の項を求めなさい（$E_1^((0))$を使って表す）。],
    [(3)　(2)で、次に大きい$phi_4$の項は、$phi_2$の項の何倍ですか。$integral_0^L phi_4 thin x thin phi_1 dif x = -32 L slash (225 pi^2)$を使いなさい。],
  )
]

#exercise("s2.2", [2.2])[
  質量$m$、角振動数$omega$の調和振動子のばね定数を$(1+epsilon)$~倍にします。$abs(epsilon)<<1$、$ell=sqrt(ℏ slash (m omega))$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l 2|hat(x)^2|0 chevron.r = ell^2 slash sqrt(2)$を示しなさい。],
    [(2)　基底状態の2~次の補正を求め、厳密な値$(ℏ omega slash 2) sqrt(1 + epsilon)$の$epsilon^2$の項と比べなさい。],
    [(3)　一様な力のポテンシャル$F x$を加えた振動子で、2~次より高い補正がすべて0であることを、厳密な値から説明しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  調和振動子に$beta x^4$を加えます。$ell=sqrt(ℏ slash (m omega))$、$g=beta ell^4 slash (ℏ omega)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　上げ下げの並べ方を数えて、$chevron.l 0|(hat(a) + hat(a)^dagger)^4|0 chevron.r = 3$と$chevron.l 4|(hat(a) + hat(a)^dagger)^4|0 chevron.r = 2 sqrt(6)$を確かめなさい。],
    [(2)　$chevron.l n|hat(x)^4|n chevron.r = (3 ell^4 slash 4)(2 n^2 + 2 n + 1)$を使って、$beta x^4$による準位の間隔$E_1 - E_0$を1~次まで求めなさい。],
    [(3)　$g = 0.1$のとき、1~次までと2~次までの$E_0 slash (ℏ omega)$を求め、数値計算の値0.559と比べなさい。],
  )
]

#deepdive[
  $x^4$の振動子の基底状態の級数は$ℏ omega (1 slash 2 + 3 g slash 4 - 21 g^2 slash 8 + 333 g^3 slash 16 - dots)$と続き、係数はしだいに激しく大きくなって、どんな小さな$g$でも収束しません。

  #box[第1節]の深追い注意の漸近級数の例です。それでも、$g$が小さければ、はじめの数項はとてもよい近似です。

  どこで打ち切るのがよいかは$g$により、図2.2の$g = 0.2$では、もう2~次までのほうが1~次より外れています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2~次の摂動のエネルギーの補正を導ける], [ステップ1・2、定義（2~次の摂動）、式を読む（計算の手間）、確認問題2.1]),
  ([基底状態の2~次の補正がいつも0以下になることと、準位が押し合うことを説明できる], [式を読む、図2.1、よくある誤解、確認問題2.1]),
  ([$x^3$や$x^4$の項を加えた振動子のエネルギーを、生成消滅演算子で計算できる], [ステップ3〜5、定義（非調和振動子の摂動）、図2.2、#study-ref("read-2")[解説例「$x^3$の項を加えた振動子」]、手が止まりやすいところ、確認問題2.2・2.3]),
)

#nextsec([第3節　縮退のある摂動論])[
  同じエネルギーの状態がいくつもあるときは、ステップ2の分母が0になって、これまでの式が使えません。縮退した状態どうしの中で摂動を対角化して、正しい出発点の状態を選ぶ方法を学びます。
]
]
