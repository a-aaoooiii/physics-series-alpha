#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：占有数の箱。4つの基準振動 k1〜k4 を箱にし、粒子を玉で描く。
// 上から |0⟩、a_{k2}†|0⟩、a_{k1}† a_{k2}†|0⟩、(a_{k3}†)²|0⟩/√2。右に粒子の数とエネルギー。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bw = 0.85
  let bh = 0.55
  let gap = 1.05
  let x0 = 3.2
  let rows = (
    ([$|0 chevron.r$（真空）], (0, 0, 0, 0), [$N = 0$、$E = 0$]),
    ([$hat(a)_(bold(k)_2)^dagger |0 chevron.r$], (0, 1, 0, 0), [$N = 1$、$E = omega_2$]),
    ([$hat(a)_(bold(k)_1)^dagger hat(a)_(bold(k)_2)^dagger |0 chevron.r$], (1, 1, 0, 0), [$N = 2$、$E = omega_1 + omega_2$]),
    ([$(hat(a)_(bold(k)_3)^dagger)^2 |0 chevron.r slash sqrt(2)$], (0, 0, 2, 0), [$N = 2$、$E = 2 omega_3$]),
  )
  for (r, (lb, occ, rt)) in rows.enumerate() {
    let yv = -r * 0.95
    content((x0 - 0.3, yv + bh / 2), anchor: "east", lab(size: 8pt)[#lb])
    for j in range(4) {
      let xl = x0 + j * gap
      rect((xl, yv), (xl + bw, yv + bh), radius: 0.06, stroke: 0.6pt + c.sub, fill: c.blue-l.lighten(40%))
      let nb = occ.at(j)
      for b in range(nb) {
        let cx = xl + bw / 2 + (b - (nb - 1) / 2) * 0.26
        circle((cx, yv + bh / 2), radius: 0.1, fill: c.orange, stroke: none)
      }
    }
    content((x0 + 4 * gap + 0.15, yv + bh / 2), anchor: "west", lab(size: 8pt)[#rt])
  }
  for j in range(4) {
    content((x0 + j * gap + bw / 2, 0.75), anchor: "south", lab(size: 8pt)[$bold(k)_#(j + 1)$])
  }
})

// 図4.2：エネルギーと運動量（m = 1）。上の枝 ω = √(k² + m²)（実線）に、粒子も反粒子も乗る。
// 下の枝（破線）は古典的な負の振動数の解。e^{−i(k·x − ωt)} の波（運動量 −k、エネルギー −ω の点）には
// b_k† がかかり、運動量 k・エネルギー ω の反粒子を作る（原点について反対の点、点線の矢印）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.56
  let mm = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.3 * s, 0), (3.5 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.7 * s), (0, 3.9 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.55 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[運動量])
  content((0, 3.95 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  curve(k => (k * s, calc.sqrt(k * k + mm * mm) * s), -3.2, 3.2, stroke: 1.3pt + c.blue)
  curve(k => (k * s, -calc.sqrt(k * k + mm * mm) * s), -3.2, 3.2, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  line((-0.06, mm * s), (0.06, mm * s), stroke: st)
  content((-0.1, mm * s - 0.2), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$m$])
  let k0 = 1.6
  let w0 = calc.sqrt(k0 * k0 + mm * mm)
  circle((k0 * s, w0 * s), radius: 0.075, fill: c.orange, stroke: none)
  circle((-k0 * s, -w0 * s), radius: 0.075, fill: c.sub, stroke: none)
  line((-k0 * s * 0.93, -w0 * s * 0.93), (k0 * s * 0.93, w0 * s * 0.93), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((k0 * s + 0.15, w0 * s - 0.05), anchor: "north-west", lab(size: 7.5pt, fill: c.orange)[$hat(b)_(bold(k))^dagger$が作る反粒子 \ $(bold(k), omega_(bold(k)))$])
  content((-k0 * s - 0.15, -w0 * s + 0.05), anchor: "south-east", lab(size: 7.5pt, fill: c.sub)[$ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))$の波 \ $(-bold(k), -omega_(bold(k)))$])
  content((-3.2 * s - 0.12, 3.25 * s), anchor: "east", align(right, lab(size: 7.5pt, fill: c.blue)[粒子も反粒子も、\ この枝に乗る]))
  content((3.2 * s + 0.12, -3.3 * s), anchor: "west", lab(size: 7.5pt, fill: c.sub)[負の振動数の解])
})

#opener(no: 4, title: [フォック空間], subtitle: [生成演算子で真空から多粒子状態を作る])

#goals(time: [80〜100#sym.wj;分],
  [#strong[真空]を$hat(a)_(bold(k)) |0 chevron.r = 0$で定め、$hat(a)_(bold(k))^dagger |0 chevron.r$が運動量$bold(k)$・エネルギー$omega_(bold(k))$の1~つの粒子の状態であることを示せる],
  [粒子がいくつもある状態を占有数で書き（#strong[フォック空間]）、粒子が入れかえについて対称なボース粒子になることを説明できる],
  [複素スカラー場を量子化すると、質量が同じで電荷が逆の2~種類の粒子（粒子と反粒子）が現れることを示せる],
)

#prereq[#box[第1節]（複素スカラー場の電荷）、#box[第3節]（場の量子化）、#box[第31巻]#sym.wj;#box[第8節]（エネルギー運動量テンソル）、#box[第40巻]#sym.wj;#box[第9節]（生成消滅演算子）、#box[第44巻]#sym.wj;#box[第4節]（同種粒子）、#box[第45巻]#sym.wj;#box[第1節]（占有数表示）、#box[第50巻]#sym.wj;#box[第7節]（反粒子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]で、場のエネルギーは、各基準振動の段の位置$n_(bold(k))$で決まるとわかりました。この節では、段を1~つ上がることが、運動量$bold(k)$・エネルギー$omega_(bold(k))$の粒子が1~つ増えることだと確かめます。

粒子の数がちがう状態も、1~つの空間の中で扱えるようになり、粒子が生まれたり消えたりする現象を書く準備がととのいます。

最後に、複素スカラー場から、#box[第50巻]で出会った反粒子が自然に出てくることを見ます。

#recall(src: [#box[第1・3節]、#box[第31巻]#sym.wj;#box[第8節]、#box[第40巻]#sym.wj;#box[第9節]、#box[第44巻]#sym.wj;#box[第4節]、#box[第45巻]#sym.wj;#box[第1節]、#box[第50巻]#sym.wj;#box[第7節]])[
  - 場の量子化（#box[第3節]）：$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$で、場と、零点エネルギーを差し引いたハミルトニアンは
    $ hat(phi)(bold(x)) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii bold(k) dot bold(x)) + hat(a)_(bold(k))^dagger ee^(-ii bold(k) dot bold(x))), quad hat(H) = sum_(bold(k)) omega_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(k)) $
    でした。正準運動量$hat(pi) = dot(hat(phi))$は、$hat(a)_(bold(k))$の項に$-ii omega_(bold(k))$、$hat(a)_(bold(k))^dagger$の項に$ii omega_(bold(k))$をかけたものです。
  - 生成消滅演算子（#box[第40巻]#sym.wj;#box[第9節]）：1~つの振動子では、$hat(a) |0 chevron.r = 0$の状態から$|n chevron.r = (hat(a)^dagger)^n |0 chevron.r slash sqrt(n!)$を作ると、$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$、$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$で、数演算子$hat(N) = hat(a)^dagger hat(a)$について$hat(N) |n chevron.r = n |n chevron.r$です。
  - 同種粒子（#box[第44巻]#sym.wj;#box[第4節]）：区別できない粒子の状態は、入れかえで変わらない（ボース粒子）か、符号が変わる（フェルミ粒子）かのどちらかです。
  - 占有数表示（#box[第45巻]#sym.wj;#box[第1節]）：相互作用のない同種粒子の状態を、1~粒子の状態ごとの粒子の数$n_j$の組で表します。ボース粒子では$n_j = 0, 1, 2, dots$です。
  - エネルギー運動量テンソル（#box[第31巻]#sym.wj;#box[第8節]）：$T^(mu nu) = -(partial cal(L) slash partial (partial_mu phi)) partial^nu phi + eta^(mu nu) cal(L)$で、$T^(0 i)$は$i$の向きの運動量の密度です（$c = 1$）。
  - 複素スカラー場（#box[第1節]）：電荷の密度は$j^0 = ii (phi^* dot(phi) - phi dot(phi)^*)$で、$ee^(-ii omega t)$の成分と$ee^(ii omega t)$の成分で、符号が逆でした。
  - 反粒子（#box[第50巻]#sym.wj;#box[第7節]）：ある粒子と同じ質量とスピンをもち、電荷と、スピンに対する磁気モーメントの向きが逆の粒子です。電子の反粒子が陽電子で、負のエネルギーの状態がすべて埋まった海の穴として読みました。
]

#part[真空と1~つの粒子]

#step(1, [真空])[
  ハミルトニアン$hat(H) = sum_(bold(k)) omega_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$の各項は、期待値$chevron.l psi|hat(a)_(bold(k))^dagger hat(a)_(bold(k))|psi chevron.r$が$hat(a)_(bold(k)) |psi chevron.r$の大きさの2#sym.wj;乗なので（#box[第40巻]#sym.wj;#box[第9節]）、0以上です。

  そこで、すべての$bold(k)$について$hat(a)_(bold(k)) |0 chevron.r = 0$となる状態$|0 chevron.r$を考えると、$hat(H) |0 chevron.r = 0$で、これがエネルギーのいちばん低い状態です。
]

#definition(title: [定義　真空])[
  すべての$bold(k)$について$hat(a)_(bold(k)) |0 chevron.r = 0$を満たす、規格化された状態$|0 chevron.r$を、場の#strong[真空]（vacuum）と呼びます。

  どの基準振動も$n_(bold(k)) = 0$で、零点エネルギーを差し引いたエネルギーは0です。
]

#step(2, [1~つの量子の状態])[
  $|bold(k) chevron.r = hat(a)_(bold(k))^dagger |0 chevron.r$とおきます。$hat(a)_(bold(l)) hat(a)_(bold(k))^dagger = hat(a)_(bold(k))^dagger hat(a)_(bold(l)) + delta_(bold(l) bold(k))$と$hat(a)_(bold(l)) |0 chevron.r = 0$から
  $ hat(H) |bold(k) chevron.r = sum_(bold(l)) omega_(bold(l)) hat(a)_(bold(l))^dagger (hat(a)_(bold(k))^dagger hat(a)_(bold(l)) + delta_(bold(l) bold(k))) |0 chevron.r = omega_(bold(k)) hat(a)_(bold(k))^dagger |0 chevron.r = omega_(bold(k)) |bold(k) chevron.r $
  です。大きさは$chevron.l bold(k)|bold(k) chevron.r = chevron.l 0|hat(a)_(bold(k)) hat(a)_(bold(k))^dagger|0 chevron.r = chevron.l 0|(1 + hat(a)_(bold(k))^dagger hat(a)_(bold(k)))|0 chevron.r = 1$です。
]

#step(3, [運動量])[
  場の運動量は、運動量の密度$T^(0 i)$を空間で積分したものです。#box[第31巻]#sym.wj;#box[第8節]の式に$cal(L)$を入れると、スカラー場では$T^(0 i) = -dot(phi) thin partial_i phi$なので
  $ hat(bold(P)) = -integral hat(pi) nabla hat(phi) dif^3 x = sum_(bold(k)) bold(k) thin hat(a)_(bold(k))^dagger hat(a)_(bold(k)) $
  です（2~つめの等号は確認問題4.1）。ステップ2と同じ計算で、$hat(bold(P)) |bold(k) chevron.r = bold(k) |bold(k) chevron.r$です。
]

#theorem(title: [定理　1~つの粒子の状態])[
  $|bold(k) chevron.r = hat(a)_(bold(k))^dagger |0 chevron.r$は、運動量$bold(k)$、エネルギー
  $ omega_(bold(k)) = sqrt(bold(k)^2 + m^2) $
  の状態です。これは、質量$m$の粒子1~つのエネルギーと運動量の関係（#box[第50巻]#sym.wj;#box[第1節]）そのものです。
]

#readeq[
  - #strong[場の量子は粒子]：基準振動$bold(k)$の段を1~つ上がると、運動量$bold(k)$とエネルギー$sqrt(bold(k)^2 + m^2)$が1~つ分増えます。場の量子の1~つ1~つを、質量$m$の粒子1~つと読みます。
  - #strong[1~つの粒子の波動関数]：$chevron.l 0|hat(phi)(bold(x), t)|bold(k) chevron.r = ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) slash sqrt(2 omega_(bold(k)) V)$は、クライン-ゴルドン方程式の正のエネルギーの平面波です（確認問題4.1）。#box[第50巻]で波動関数とみなした解は、場の量子論では、粒子1~つの状態を場で見たときの形として現れます。
]

#part[粒子がいくつもある状態]

#step(4, [粒子を入れ替えたときの対称性])[
  $hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r$は、ステップ2と同じ計算で、エネルギー$omega_(bold(k)) + omega_(bold(l))$、運動量$bold(k) + bold(l)$の状態です。$[hat(a)_(bold(k))^dagger, hat(a)_(bold(l))^dagger] = 0$なので
  $ hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r = hat(a)_(bold(l))^dagger hat(a)_(bold(k))^dagger |0 chevron.r $
  です。指定したのは運動量$bold(k)$と$bold(l)$の占有数だけです。どちらの粒子を先に作ったかは区別できません。

  状態は入れかえについて対称で、場の量子はボース粒子です（#box[第44巻]#sym.wj;#box[第4節]）。
]

#step(5, [占有数で書く])[
  一般に、基準振動$bold(k)$に$n_(bold(k))$~個ずつ粒子がいる状態は
  $ |n_(bold(k)_1), n_(bold(k)_2), dots chevron.r = product_(bold(k)) (hat(a)_(bold(k))^dagger)^(n_(bold(k))) / sqrt(n_(bold(k)) !) |0 chevron.r $
  です。数演算子$hat(N) = sum_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$、$hat(H)$、$hat(bold(P))$の固有値は、それぞれ$sum n_(bold(k))$、$sum n_(bold(k)) omega_(bold(k))$、$sum n_(bold(k)) bold(k)$です（図4.1）。これは、#box[第45巻]#sym.wj;#box[第1節]の占有数表示そのもので、同じ基準振動にいくつでも入れます。
]

#definition(title: [定義　フォック空間])[
  真空と、それに生成演算子をかけて作った状態$|n_(bold(k)_1), n_(bold(k)_2), dots chevron.r$（粒子の数は何個でもよい）とその重ね合わせ全体を、#strong[フォック空間]（Fock space）と呼びます。
]

#zu("4.1", fig41, [占有数で見たフォック空間の状態。箱が基準振動$bold(k)_1$〜$bold(k)_4$、玉が粒子。生成演算子$hat(a)_(bold(k))^dagger$は、箱$bold(k)$に玉を1~つ入れる。どの玉が「1#sym.wj;番め」かという区別はない。])

#readeq[
  - #strong[粒子の数が変わってよい]：$hat(a)_(bold(k))^dagger$は粒子の数を1~つ増やし、$hat(a)_(bold(k))$は1~つ減らします。粒子の数がちがう状態が同じ空間にあるので、粒子が生まれたり消えたりする現象を書けます。
  - #strong[第二量子化]：場を演算子にして、粒子の数が変わる状態を生成消滅演算子で扱う方法を、#strong[第二量子化]（second quantization）と呼びます。1~つの粒子の波動関数を求める量子化に対して、その波動関数にあたる場を、もう1回量子化するという意味の名前です。
]

#part[粒子と反粒子]

#step(6, [複素スカラー場を量子化する])[
  複素スカラー場$phi = (phi_1 + ii phi_2) slash sqrt(2)$は、2~つの実数の場$phi_1$、$phi_2$の組です。それぞれを#box[第3節]のように量子化し、消滅演算子を$hat(a)_(1 bold(k))$、$hat(a)_(2 bold(k))$とします。
  $ hat(a)_(bold(k)) = (hat(a)_(1 bold(k)) + ii hat(a)_(2 bold(k))) / sqrt(2), quad hat(b)_(bold(k)) = (hat(a)_(1 bold(k)) - ii hat(a)_(2 bold(k))) / sqrt(2) $
  とおくと、次のようになり、$hat(a)$と$hat(b)$のあいだの交換子はすべて0です（確認問題4.3）。
  $ [hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = [hat(b)_(bold(k)), hat(b)_(bold(k)')^dagger] = delta_(bold(k) bold(k)') $
  場は
  $ hat(phi)(bold(x)) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii bold(k) dot bold(x)) + hat(b)_(bold(k))^dagger ee^(-ii bold(k) dot bold(x))) $
  です。$hat(phi)$はエルミートではないので、$ee^(-ii bold(k) dot bold(x))$の項に、$hat(a)_(bold(k))^dagger$とは別の演算子$hat(b)_(bold(k))^dagger$がつきます。
]

#step(7, [エネルギー・運動量・電荷])[
  $hat(H) = sum omega_(bold(k)) (hat(a)_(1 bold(k))^dagger hat(a)_(1 bold(k)) + hat(a)_(2 bold(k))^dagger hat(a)_(2 bold(k)))$を$hat(a)$、$hat(b)$で書きなおすと、$hat(a)^dagger hat(a) + hat(b)^dagger hat(b)$の和になります（運動量も同じです）。電荷$Q = integral j^0 dif^3 x$は、古典的な場の$ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t))$の係数を$alpha_(bold(k))$、$ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))$の係数を$beta_(bold(k))^*$とすると（どちらも$1 slash sqrt(2 omega_(bold(k)) V)$をくくり出したもの）、#box[第2節]と同じ直交性で、波数が同じか逆向きの組だけが残ります。

  $ee^(plus.minus 2 ii omega_(bold(k)) t)$で振動する項は、$bold(k)$を$-bold(k)$と付けかえると打ち消し合うので、$sum (abs(alpha_(bold(k)))^2 - abs(beta_(bold(k)))^2)$です。#box[第1節]の#study-ref("read-1")[解説例「一様な複素スカラー場の電荷」]の$plus.minus 2 omega A^2$を、成分ごとに足したものです。

  演算子では、エネルギーと同じく生成演算子を左に並べ、真空の電荷を0にします。
]

#theorem(title: [定理　複素スカラー場の粒子と反粒子])[
  量子化した複素スカラー場では
  $ hat(H) = sum_(bold(k)) omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(b)_(bold(k))^dagger hat(b)_(bold(k))), quad hat(bold(P)) = sum_(bold(k)) bold(k) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(b)_(bold(k))^dagger hat(b)_(bold(k))), quad hat(Q) = sum_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) - hat(b)_(bold(k))^dagger hat(b)_(bold(k))) $
  です。$hat(a)_(bold(k))^dagger |0 chevron.r$と$hat(b)_(bold(k))^dagger |0 chevron.r$は、どちらもエネルギー$omega_(bold(k))$、運動量$bold(k)$で、電荷は$+1$と$-1$です。質量が同じで電荷が逆の、粒子と反粒子です。
]

#readeq[
  - #strong[負のエネルギーはどこへ行ったか]：#box[第50巻]#sym.wj;#box[第2節]で困った負の振動数の解は、$hat(b)_(bold(k))^dagger$の係数として現れ、正のエネルギーの反粒子を作ります（図4.2）。すべての状態のエネルギーは0以上です。ボース粒子にはパウリの排他原理がないので、#box[第50巻]#sym.wj;#box[第7節]のディラックの海の考えは使えませんが、場の量子論では、その必要もありません。
  - #strong[負になってよい$j^0$]：#box[第50巻]#sym.wj;#box[第2節]では、密度$rho = j^0 slash (2 m)$が負にもなることが、確率の密度として読む妨げでした。場の量子論では$j^0$は電荷の密度で、反粒子のいるところで負になります。
]

#zu("4.2", fig42, [エネルギーと運動量（$m = 1$）。粒子も反粒子も、エネルギーが正の上の枝（実線）に乗る。古典的な負の振動数の波（下の枝の点）には、反粒子の生成演算子$hat(b)_(bold(k))^dagger$がかかり、原点について反対の点の反粒子を作る。])

#example("read-4",split:false,title: [π中間子の対の状態])[
  電荷をもつπ中間子$pi^+$、$pi^-$は、スピン0の粒子と反粒子で、質量はどちらも$m = 139.57$~MeVです。

  内部に構造をもつ粒子ですが、エネルギーが低いところでは、複素スカラー場の量子として扱えます。

  $pi^+$を運動量$bold(k)$、$pi^-$を運動量$-bold(k)$でもつ状態$hat(a)_(bold(k))^dagger hat(b)_(-bold(k))^dagger |0 chevron.r$で、#h(1.2pt)$abs(bold(k)) = 100$~MeVとします。定理から、エネルギー・運動量・電荷は
  $ E = 2 sqrt((100 "MeV")^2 + (139.57 "MeV")^2) = 2 times 171.7 "MeV" = 343.4 "MeV" $
  $ bold(P) = bold(k) + (-bold(k)) = bold(0), quad Q = 1 - 1 = 0 $
  です。$bold(k) = bold(0)$のとき、エネルギーは最も小さい$2 m = 279.1$~MeVになります。電荷も運動量も0の状態から$pi^+$と$pi^-$の対を作るには、少なくともこれだけのエネルギーが要ります。
]

#stuck[
  #qa(
    [$|bold(k) chevron.r = hat(a)_(bold(k))^dagger |0 chevron.r$の粒子は、どこにいるのですか。],
    [運動量が決まった状態なので、位置は箱全体に広がっています（最初の式を読むの2~つめの項目で、波動関数が平面波）。場所をしぼった粒子は、いろいろな$bold(k)$の状態を重ね合わせた波束として作ります。],
  )
]

#misread[
  「真空では、場の値は0のまま動かない」というのは誤りです。真空での期待値は$chevron.l 0|hat(phi)(bold(x))|0 chevron.r = 0$ですが、2#sym.wj;乗の期待値は$chevron.l 0|hat(phi)(bold(x))^2|0 chevron.r = sum_(bold(k)) 1 slash (2 omega_(bold(k)) V) > 0$です（確認問題4.2）。

  1~つの振動子の基底状態で、位置の期待値は0でも、ゆらぎ$chevron.l q^2 chevron.r = 1 slash (2 omega)$が残るのと同じです。
]

#summary[真空に$hat(a)_(bold(k))^dagger$をかけるたびに、運動量$bold(k)$の粒子が1~つ増えます。\ 複素スカラー場では、質量が同じで電荷が逆の粒子と反粒子が現れます。]

#exercise("E4-0", [エネルギーと電荷から粒子を数える],kind:[例題])[
$ℏ=c=1$とします。自由な複素スカラー場で、粒子と反粒子の電荷を順に$+1,-1$とします。すべての量子は静止し、質量は2~MeVです。

真空を基準とした全エネルギーが10~MeVで、電荷が3のとき、粒子と反粒子はそれぞれ何個ですか。同じエネルギーで電荷を2にできますか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  運動量と、1~つの粒子の波動関数を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$-integral hat(pi) nabla hat(phi) dif^3 x$に展開を入れ、$hat(a)_(bold(k)) hat(a)_(-bold(k))$と$hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger$の項が消えて、#h(1.2pt)$sum_(bold(k)) bold(k) hat(a)_(bold(k))^dagger hat(a)_(bold(k))$が残ることを示しなさい（$bold(k)$と$-bold(k)$の付けかえを使います）。],
    [(2)　$hat(bold(P)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r = (bold(k) + bold(l)) hat(a)_(bold(k))^dagger hat(a)_(bold(l))^dagger |0 chevron.r$を示しなさい。],
    [(3)　$hat(phi)(bold(x), t)$を使って$chevron.l 0|hat(phi)(bold(x), t)|bold(k) chevron.r$を求め、クライン-ゴルドン方程式を満たすことを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  粒子がいくつもある状態と、真空のゆらぎを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$(hat(a)_(bold(k))^dagger)^2 |0 chevron.r$の大きさの2#sym.wj;乗が2であることを示しなさい。],
    [(2)　$|n_(bold(k)_1) = 2, n_(bold(k)_2) = 1 chevron.r$の、粒子の数・エネルギー・運動量を書きなさい。],
    [(3)　$chevron.l 0|hat(phi)(bold(x))^2|0 chevron.r = sum_(bold(k)) 1 slash (2 omega_(bold(k)) V)$を示しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  複素スカラー場を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ6の$hat(a)_(bold(k))$、$hat(b)_(bold(k))$について、$[hat(a)_(bold(k)), hat(a)_(bold(k))^dagger] = 1$、$[hat(a)_(bold(k)), hat(b)_(bold(k))^dagger] = 0$、$[hat(a)_(bold(k)), hat(b)_(bold(k))] = 0$を示しなさい。],
    [(2)　$hat(a)_(1 bold(k))^dagger hat(a)_(1 bold(k)) + hat(a)_(2 bold(k))^dagger hat(a)_(2 bold(k)) = hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(b)_(bold(k))^dagger hat(b)_(bold(k))$を示しなさい。],
    [(3)　質量139.57~MeVの$pi^+$と$pi^-$がそれぞれ運動量$bold(k)$と$-bold(k)$をもつとします。#h(1.2pt)$abs(bold(k)) = 300$~MeVのときのエネルギーを求めなさい。また、$hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger |0 chevron.r$（$pi^+$が2~つ）の電荷を求めなさい。],
  )
]

#deepdive[
  クライン-ゴルドン方程式を場の方程式として量子化し、$j^0$を電荷の密度と読みかえたのは、1934年のパウリとワイスコップです。

  実数の場では$hat(b)_(bold(k)) = hat(a)_(bold(k))$で、粒子は自分自身の反粒子です。電荷をもたないπ中間子$pi^0$がその例で、光子もそうです（#box[第5節]）。

  この節の場は、たがいに力をおよぼさない粒子を表します。粒子どうしの散乱や、粒子が生まれたり消えたりする反応は、ハミルトニアンに場の3#sym.wj;乗や4#sym.wj;乗の項を加えると起こり、その計算はファインマン図で整理されます（#box[第57巻]#sym.wj;#box[第8節]「ファインマン図」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([真空を定め、$hat(a)_(bold(k))^dagger |0 chevron.r$が運動量$bold(k)$・エネルギー$omega_(bold(k))$の1~つの粒子の状態であることを示せる], [ステップ1〜3、定義（真空）、定理（1~つの粒子の状態）、式を読む（最初）、#box[手が止まりやすいところ]、確認問題4.1]),
  ([粒子がいくつもある状態を占有数で書き、ボース粒子になることを説明できる], [ステップ4・5、定義（フォック空間）、図4.1、式を読む（2~つめ）、よくある誤解、確認問題4.2]),
  ([複素スカラー場から、質量が同じで電荷が逆の粒子と反粒子が現れることを示せる], [ステップ6・7、定理（粒子と反粒子）、式を読む（3~つめ）、図4.2、#study-ref("read-4")[解説例「π中間子の対の状態」]、確認問題4.3]),
)

#nextsec([第5節　光子])[
  電磁場を同じように量子化すると、その量子が光子です。光子には、進む向きに垂直な2~つの偏りがあります。
]
]
