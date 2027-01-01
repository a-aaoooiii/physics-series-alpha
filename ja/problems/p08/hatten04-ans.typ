#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：|p|² = 0.80、p = √0.8、q = i√0.2、φ = 60° のときの矢印の足し算。
// 左 道2の出口：pq e^{iφ} と pq（長さはどちらも |p||q| = 0.4）。右 道1の出口：p² e^{iφ}（長さ 0.8）と q²（長さ 0.2、−1 の向き）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.6
  let sl = 3.7 // 左の図だけ、短い矢印が読めるように大きく描く
  let ph = 60deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let axes(ox, x0, x1, y0, y1) = {
    line((ox + x0, 0), (ox + x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, y0), (ox, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + x1 + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実部])
    content((ox, y1 + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部])
  }
  // 左：q p = 0.4 i、q p e^{iφ} = 0.4 e^{i(90°+60°)}
  axes(0, -1.7, 1.0, -0.35, 2.55)
  let A = (0, 0.4 * sl)
  let B = (0.4 * sl * calc.cos(90deg + ph), 0.4 * sl * calc.sin(90deg + ph))
  let S = (A.at(0) + B.at(0), A.at(1) + B.at(1))
  arr((0, 0), A, color: c.orange, w: 1.4pt)
  arr(A, S, color: c.blue, w: 1.4pt)
  arr((0, 0), S, color: c.red, w: 1.6pt)
  content((0.1, 0.5 * A.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$p q$])
  content((A.at(0) + 0.35 * B.at(0) + 0.05, A.at(1) + 0.35 * B.at(1) + 0.12), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.blue)[$q p ee^(ii phi)$]))
  content((S.at(0) - 0.08, 0.62 * S.at(1)), anchor: "east", lab(size: 8.5pt, fill: c.red)[和])
  content((-0.2, -0.5), anchor: "north", lab(size: 8.5pt)[道2の出口（2本は同じ長さ）])
  // 右：p² e^{iφ} = 0.8 e^{i60°}、q² = −0.2
  let ox = 5.6
  axes(ox, -0.95, 1.75, -0.35, 2.55)
  let C = (ox + 0.8 * s * calc.cos(ph), 0.8 * s * calc.sin(ph))
  let D = (C.at(0) - 0.2 * s, C.at(1))
  arr((ox, 0), C, color: c.blue, w: 1.4pt)
  arr(C, D, color: c.orange, w: 1.4pt)
  arr((ox, 0), D, color: c.red, w: 1.6pt)
  content((ox + 0.62 * (C.at(0) - ox) + 0.1, 0.55 * C.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$p^2 ee^(ii phi)$])
  content(((C.at(0) + D.at(0)) / 2, C.at(1) + 0.14), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$q^2$])
  content((ox + 0.5 * (D.at(0) - ox) - 0.08, 0.6 * D.at(1)), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.red)[和]))
  content((ox + 0.4, -0.5), anchor: "north", lab(size: 8.5pt)[道1の出口（長さが違う）])
})

#solution([4], level: "hatten", title: [光を失わない鏡が、位相を決める], aim: [「大きさを変えない」という条件だけから、内積も変わらないことを導き、複素数の成分どうしの位相の関係を読み取ること。2つの道すじの重なりを、複素数の足し算で説明すること。], fuda: "8-2, 8-9, 3-7", back: [第9節のエルミート内積とユニタリ行列、第2節の行列の積と「列は基本ベクトルの行き先」、第3巻第7節の複素振幅と位相の遅れ])[
  #plan[
    わかっているのは大きさのことだけです。内積の情報を取り出すには、和の大きさ $abs(bold(z) + bold(w))^2$ を展開します。すると内積の実部が現れます。虚部は、$bold(w)$ のかわりに $ii bold(w)$ を入れると現れます。

    (2) では、$U^dagger U = I$ の対角でない成分が、$p$ と $q$ の位相の関係になります。(3) は、鏡・遅れ・鏡の順に複素振幅を追い、出口の複素振幅を2つの複素数の和として読みます。
  ]
  #solve[
    #strong[(1)]　エルミート内積は、右側の足し算と数倍がそのまま外に出て、左右を入れかえると共役になります。和の大きさの2乗を展開すると
    $ abs(bold(z) + bold(w))^2 = abs(bold(z))^2 + abs(bold(w))^2 + chevron.l bold(z), bold(w) chevron.r + chevron.l bold(w), bold(z) chevron.r = abs(bold(z))^2 + abs(bold(w))^2 + 2 op("Re") chevron.l bold(z), bold(w) chevron.r $
    です（複素数とその共役の和は、実部の2倍です）。

    行列をかける操作は線形変換なので、$U (bold(z) + bold(w)) = U bold(z) + U bold(w)$ です。$U bold(z)$ と $U bold(w)$ についても、同じ展開をします。
    $ abs(U (bold(z) + bold(w)))^2 = abs(U bold(z))^2 + abs(U bold(w))^2 + 2 op("Re") chevron.l U bold(z), U bold(w) chevron.r $
    条件から、$abs(U (bold(z) + bold(w))) = abs(bold(z) + bold(w))$、$abs(U bold(z)) = abs(bold(z))$、$abs(U bold(w)) = abs(bold(w))$ です。2つの展開を比べると、実部が等しいことがわかります。
    $ op("Re") chevron.l U bold(z), U bold(w) chevron.r = op("Re") chevron.l bold(z), bold(w) chevron.r $

    この式は、どんな $bold(z)$、$bold(w)$ でも成り立つので、$bold(w)$ のかわりに $ii bold(w)$ を入れます。右側の数倍は外に出て $ii chevron.l bold(z), bold(w) chevron.r$ になり、複素数 $c$ について $op("Re")(ii c) = -op("Im") c$ なので
    $ op("Im") chevron.l U bold(z), U bold(w) chevron.r = op("Im") chevron.l bold(z), bold(w) chevron.r $
    です。実部も虚部も等しいので、$chevron.l U bold(z), U bold(w) chevron.r = chevron.l bold(z), bold(w) chevron.r$ です。

    次に、$bold(z)$、$bold(w)$ として、$bold(e)_1 = (1, 0)$ と $bold(e)_2 = (0, 1)$ をとります。$U bold(e)_i$ は、$U$ の $i$ 列目です。$U^dagger U$ の $(i, j)$ 成分は、$U$ の $i$ 列目と $j$ 列目のエルミート内積なので
    $ (U^dagger U)_(i j) = chevron.l U bold(e)_i, U bold(e)_j chevron.r = chevron.l bold(e)_i, bold(e)_j chevron.r = delta_(i j) $
    で、$U^dagger U = I$ です。

    #kotae[$abs(bold(z) + bold(w))^2$ から内積の実部が、$abs(bold(z) + ii bold(w))^2$ から虚部が決まり、\ どちらも変わらないので、内積も変わらない。\ 基本ベクトルの内積から $U^dagger U = I$ で、$U$ はユニタリ行列。]

    #strong[(2)]　$U^dagger U$ を計算します。
    $ U^dagger U = mat(overline(p), overline(q); overline(q), overline(p)) mat(p, q; q, p) = mat(abs(p)^2 + abs(q)^2, overline(p) q + overline(q) p; overline(q) p + overline(p) q, abs(q)^2 + abs(p)^2) $
    これが $I$ に等しいので、2つの条件が出ます。
    $ abs(p)^2 + abs(q)^2 = 1, quad overline(p) q + overline(q) p = 2 op("Re")(overline(p) q) = 0 $

    #strong[位相の差]。$p = abs(p) ee^(ii alpha)$、$q = abs(q) ee^(ii beta)$ と書くと、$overline(p) q = abs(p) abs(q) ee^(ii (beta - alpha))$ です。$abs(p) abs(q) != 0$ なので、2つ目の条件は $cos(beta - alpha) = 0$ です。つまり、$p$ と $q$ の位相は、$90 degree$ だけずれています。

    #strong[半分ずつの鏡]。$abs(p) = abs(q) = 1 \/ sqrt(2)$ です。$p$ と $q$ がどちらも実数なら、位相の差は0か $180 degree$ で、$90 degree$ にはなれません。式で見ると、$overline(p) q = p q = plus.minus 1 \/ 2$ で、$2 op("Re")(overline(p) q) = 0$ を満たしません。

    強さで見ると、たとえば $p = q = 1 \/ sqrt(2)$ の鏡の両方の道に、同じ $bold(z) = (1, 1) \/ sqrt(2)$ を入れると、出てくる組は $(1, 1)$ です。強さの和は1から2に増えてしまいます。逆に $bold(z) = (1, -1) \/ sqrt(2)$ を入れると、出てくる組は $(0, 0)$ で、光が消えてしまいます。

    位相が $90 degree$ ずれていれば、一方の道で強め合った分だけ、もう一方の道で弱め合い、強さの和は変わりません。$p = 1 \/ sqrt(2)$ とすると $q = plus.minus ii \/ sqrt(2)$ で、これが、半分に分ける鏡の行列に $ii$ が出てくる理由です。

    #kotae[$abs(p)^2 + abs(q)^2 = 1$ で、$p$ と $q$ の位相の差は $90 degree$（どちらが遅れていてもよい）。\ $p$、$q$ が両方とも実数だと $overline(p) q$ の実部が0にならず、入れ方によって強さの和が増えたり、消えたりしてしまう。]

    #strong[(3)]　入れた光を $(1, 0)$ とします。1枚目の鏡のあとは、$U$ の1列目の $(p, q)$ です。道1だけ位相を遅らせると $(p ee^(ii phi), q)$ になります。これに、もう1回 $U$ をかけます。
    $ mat(p, q; q, p) vec(p ee^(ii phi), q) = vec(p^2 ee^(ii phi) + q^2, q p ee^(ii phi) + p q) $

    #strong[道2の出口]。複素振幅は $p q (ee^(ii phi) + 1)$ です。入れた強さは $abs(1)^2 = 1$ なので、割合は絶対値の2乗そのものです。$abs(1 + ee^(ii phi))^2 = (1 + cos phi)^2 + sin^2 phi = 2 + 2 cos phi = 4 cos^2 (phi \/ 2)$ なので
    $ abs(p)^2 abs(q)^2 abs(1 + ee^(ii phi))^2 = 4 abs(p)^2 abs(q)^2 cos^2 phi / 2 $
    です。2枚の鏡も位相の遅れも、強さの和を変えないので、道1の出口には残りの全部が出ます。

    #strong[全部を道2へ出す条件]。$cos^2 (phi \/ 2) <= 1$ なので、割合は $4 abs(p)^2 abs(q)^2$ をこえません。$abs(p)^2 = P$ とおくと $abs(q)^2 = 1 - P$ で
    $ 4 P (1 - P) = 1 - (1 - 2 P)^2 $
    です。これが1になるのは $P = 1 \/ 2$ のときだけです。つまり、全部を道2へ出せるのは、強さを半分ずつに分ける鏡で、$phi = 0$（または $360 degree$ の整数倍）のときです。

    $abs(p)^2 = 0.80$ の鏡では、$phi = 0$ のときの $4 times 0.80 times 0.20 = 0.64$ が最大で、64%です。

    #strong[行き先が変わる理由]。道2の出口に来る光には、2つの道すじがあります。1枚目で道1に残り、2枚目で道2へ移る光（$q p ee^(ii phi)$）と、1枚目で道2へ移り、2枚目で道2に残る光（$p q$）です。どちらも $p$ と $q$ を1回ずつ通るので、2本の矢印の長さは同じ $abs(p) abs(q)$ です。

    $phi = 0$ なら2本は同じ向きで、足すといちばん長くなります。$phi = 180 degree$ なら逆向きで、どんな鏡でもちょうど打ち消し合い、道2の出口には何も出ません。強さは矢印を足した#strong[あとで]2乗するので、分かれた割合が同じでも、重なるときの向きで行き先が変わるのです（図2）。

    道1の出口に来る2本は、$p^2 ee^(ii phi)$ と $q^2$ です。$p$ と $q$ は位相が $90 degree$ ずれているので、2乗した $p^2$ と $q^2$ は逆向きです。$phi = 0$ では打ち消し合いますが、長さ $abs(p)^2$ と $abs(q)^2$ が等しくないと、差が残ります。全部を道2へ出せるのが半分ずつの鏡に限られるのは、このためです。

    #zu([2], fig2, [$abs(p)^2 = 0.80$、$phi = 60 degree$ のときの、2つの道すじの矢印の足し算（$p$ を正の実数、$q$ を $ii$ の正の数倍とした）。道2の出口では2本の長さが同じなので、$phi = 180 degree$ で完全に打ち消し合う。道1の出口では長さが $abs(p)^2$ と $abs(q)^2$ で違うので、打ち消し合っても残る。])

    #kotae[道2の出口に出る割合は $4 abs(p)^2 abs(q)^2 cos^2 (phi \/ 2)$。\ 全部を出せるのは、半分ずつに分ける鏡で $phi = 0$ のとき。$abs(p)^2 = 0.80$ では最大64%。\ 行き先が変わるのは、2つの道すじの矢印が、$phi$ によって、そろったり逆を向いたりするから。]
  ]
  #verify(
    unit: [$p$、$q$、$ee^(ii phi)$ には単位がなく、$U bold(z)$ の単位は $bold(z)$ と同じです。(3) の割合も単位のない数で、$4 abs(p)^2 abs(q)^2 cos^2 (phi \/ 2)$ は0と1のあいだにあります。],
    limit: [$abs(q) -> 0$（道を移さない鏡）では、道2の出口に出る割合は0に近づきます。$abs(p) -> 0$（全部を移す鏡）でも0に近づきます。1枚目で道2へ、2枚目で道1へ戻るからです。],
    number: [$phi = 0$ で、$p = 1 \/ sqrt(2)$、$q = ii \/ sqrt(2)$ のとき、出口の組は $(p^2 + q^2, 2 p q) = (0, ii)$ で、全部が道2へ出ます。$abs(p)^2 = 0.80$、$phi = 0$ で道1の出口を直接計算すると、$p^2$ と $q^2$ は逆向きなので $(0.80 - 0.20)^2 = 0.36$ です。道2の $0.64$ と足すと1になります。],
  )
  #pitfall[
    #slip([(1) で、$abs(bold(z) + bold(w))^2$ の展開だけから、内積が等しいとする], [この展開からわかるのは、内積の実部だけです。], [実部だけでは足りない例があります。1列目が $(1, 1) \/ sqrt(2)$、2列目が $(ii, ii) \/ sqrt(2)$ の行列では、2つの列の内積は $ii$ で、実部は0です。ところが $bold(z) = (1, ii)$ を入れると、出てくる組は $(0, 0)$ で、大きさが変わってしまいます。])
    #slip([$90 degree$ ずれるから、いつでも $q = ii p$ とする], [位相の差が $90 degree$ でも、絶対値が同じとは限りません。], [この式では $abs(p)$ と $abs(q)$ がいつも等しくなり、強さを半分ずつに分ける鏡しか表せません。$abs(p)^2 = 0.80$ なら $abs(q)^2$ も $0.80$ で、和が1をこえることで気づけます。])
    #slip([(3) で、2つの道すじの強さを足す], [強さは、複素振幅を足してから2乗したものです。], [道2の割合は $2 abs(p)^2 abs(q)^2$ となって、$phi$ が消えます。道1の割合は $abs(p)^4 + abs(q)^4$ で、2つの和は1になるので、和を見ても気づけません。半分ずつの鏡で $phi = 0$ とすると50%になり、行列を2回かけた $(0, ii)$、つまり100%と合わないことで気づけます。])
  ]
  #further[
    2つの道すじの重なりで明るさが変わる現象は、第24巻第4節「光の干渉」で、道の長さの差と結びつけます。(1) の「大きさを変えない線形変換は、内積も変えない」は、確率の和が1であることを保つ量子力学の時間の進み（第40巻第8節「時間発展の描像」）でも、同じ形で使います。
  ]
]
