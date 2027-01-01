#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：自然単位系のものさし。左はエネルギー（対数目盛り）、右は同じ数の逆数を長さに直したもの 1/E = ħc/E。
// ħc = 197.3 MeV·fm。印：水素原子の 13.6 eV（14.5 nm）、電子の質量 0.511 MeV（386 fm）、
// ミュー粒子 105.7 MeV（1.87 fm）、陽子 938 MeV（0.210 fm）。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.52
  let Y(lgE) = lgE * sy
  line((0, Y(0) - 0.15), (0, Y(10.6)), stroke: 1.0pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  for k in range(0, 11) {
    line((-0.08, Y(k)), (0.08, Y(k)), stroke: 0.6pt + c.ink)
  }
  for (k, t, u) in ((0, [1 eV], [197 nm]), (3, [1 keV], [0.197 nm]), (6, [1 MeV], [197 fm]), (9, [1 GeV], [0.197 fm])) {
    content((-0.15, Y(k)), anchor: "east", lab(size: 8pt)[#t #text(fill: c.sub)[（#u）]])
  }
  content((-0.15, Y(10.75)), anchor: "south-east", lab(size: 8pt)[エネルギー$E$ #text(fill: c.sub)[（長さ$ℏ c slash E$）]])
  let marks = ((1.134, [水素原子の$13.6$~eV], [14.5 nm]), (5.708, [電子の質量$0.511$~MeV], [386 fm]), (8.024, [ミュー粒子の質量$106$~MeV], [1.87 fm]), (8.972, [陽子の質量$938$~MeV], [0.210 fm]))
  for (lg, a, b) in marks {
    circle((0, Y(lg)), radius: 0.07, fill: c.blue, stroke: none)
    line((0.1, Y(lg)), (0.8, Y(lg)), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
    content((0.88, Y(lg)), anchor: "west", lab(size: 8pt, fill: c.blue)[#a ↔ #b])
  }
})

// 図1.2：エネルギーと運動量の関係（自然単位系、m を単位）。相対論の E = √(p² + m²)（青）、
// 非相対論の E = m + p²/(2m)（橙の破線）、光の E = p（灰の破線）。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 1.05
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 4.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 2, 3, 4), xl: [$p slash m$], yl: [$E slash m$])
  fplot(x => calc.sqrt(1 + x * x), 0, 3.1, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
  fplot(x => 1 + x * x / 2, 0, 2.55, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(x => x, 0, 3.1, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((3.17 * sx, 3.42 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$sqrt(p^2 + m^2)$])
  content((2.33 * sx, 4.1 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$m + p^2 slash (2 m)$])
  content((3.12 * sx, 2.85 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$p$（光）])
})

#opener(no: 1, title: [クライン-ゴルドン方程式], subtitle: [相対論のエネルギーの式を、波の方程式にする])

#goals(time: [70〜90#sym.wj;分],
  [$ℏ = c = 1$の#strong[自然単位系]で、質量・エネルギー・長さ・時間をeVのべきで表し、SIと行き来できる],
  [エネルギー運動量関係から#strong[クライン-ゴルドン方程式]を導き、平面波の解と、どの慣性系でも同じ形であることを確かめられる],
  [非相対論の極限で、クライン-ゴルドン方程式がシュレディンガー方程式に戻ることを示せる],
)

#prereq[#box[第2巻]#sym.wj;#box[第8節]（次元解析）、#box[第30巻]#sym.wj;#box[第3節]（エネルギー運動量関係）、#box[第38巻]#sym.wj;#box[第3・4節]（物質波の群速度、シュレディンガー方程式）、#box[第31巻]#sym.wj;#box[第2節]（ダランベール演算子）、#box[第41巻]#sym.wj;#box[第6節]（水素原子のエネルギー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

シュレディンガー方程式のもとになるのは、非相対論のエネルギーの式$E = p^2 slash (2 m) + V$です。時間については1#sym.wj;階、空間については2#sym.wj;階の微分が現れます。

時間と空間を混ぜるローレンツ変換をすると、この方程式は形が変わります。光速に近い速さで動く粒子には使えません。

原子核から飛び出す電子や加速器の中の粒子、重い原子の内側にある電子の速さは、光速に近づくことがあります。

こうした粒子の運動を、相対論と量子力学の両方に合う波動方程式で表せるでしょうか。

まず、相対論のエネルギーと運動量の関係をそのまま波動方程式に書き換えてみます。

#recall(src: [#box[第2巻]#sym.wj;#box[第8節]、#box[第30巻]#sym.wj;#box[第3節]、#box[第38巻]#sym.wj;#box[第3・4節]、#box[第31巻]#sym.wj;#box[第2節]、#box[第41巻]#sym.wj;#box[第6節]])[
  - 次元解析（#box[第2巻]#sym.wj;#box[第8節]）：物理量の次元は、長さL、質量M、時間Tのべきの積で表せます。式の両辺の次元はそろっていなければならず、物理定数を組み合わせると、決まった次元の量を作れます。
  - エネルギー運動量関係（#box[第30巻]#sym.wj;#box[第3節]）：質量$m$の物体のエネルギー$E$と運動量$bold(p)$は、$E^2 = (p c)^2 + (m c^2)^2$を満たします。4#sym.wj;元運動量$p^mu = (E slash c, bold(p))$では、$p_mu p^mu = -m^2 c^2$で、どの慣性系でも同じ値です。物体の速度は$bold(p) c^2 slash E$です。
  - 群速度とシュレディンガー方程式（#box[第38巻]#sym.wj;#box[第3・4節]）：平面波$psi = ee^(ii (bold(p) dot bold(x) - E t) slash ℏ)$では、$ii ℏ partial_t psi = E psi$、#h(1.2pt)$-ii ℏ nabla psi = bold(p) psi$です。非相対論のエネルギー$E = p^2 slash (2 m) + V$に、この置きかえをして
    $ ii ℏ (partial psi) / (partial t) = -ℏ^2 / (2 m) nabla^2 psi + V psi $
    を作りました。波束は、群速度$v_"g" = upright(d) E slash upright(d) p$で進みます。
  - ダランベール演算子（#box[第31巻]#sym.wj;#box[第2節]）：$square = nabla^2 - (1 slash c^2) partial_t^2$は、どの慣性系でも同じ形です。光の速さで伝わる波は$square f = 0$を満たします。
  - 水素原子（#box[第41巻]#sym.wj;#box[第6節]）：ボーア半径は$a_0 = 4 pi epsilon_0 ℏ^2 slash (m_e e^2) = 0.0529$~nm、エネルギー準位は$E_n = -E_"R" slash n^2$で、$E_"R" = ℏ^2 slash (2 m_e a_0^2) = 13.6$~eVです。
]

#part[自然単位系]

#step(1, [$ℏ$と$c$を1にする])[
  相対論の量子力学では、どの式にも$ℏ$と$c$が何度も出てきます。そこで、時間と長さを、光がその時間に進む距離で同じ単位にそろえ（$c = 1$）、さらにエネルギーと時間の逆数を、$E = ℏ omega$で同じ単位にそろえます（$ℏ = 1$）。

  すると、質量$m$はエネルギー$m c^2$と、運動量$p$はエネルギー$p c$と同じ単位になり、長さと時間はエネルギーの逆数の単位になります。SIに戻すときに使うのは
  $ ℏ c = 197.3 "MeV" dot "fm", quad ℏ = 6.582 times 10^(-16) "eV" dot "s" $
  の2~つです（$1 "fm" = 10^(-15) "m"$）。
]

#definition(title: [定義　自然単位系])[
  $ℏ = c = 1$として、すべての量をエネルギーの単位（eVなど）のべきで表す単位の決め方を、#strong[自然単位系]（natural units）と呼びます。

  質量・エネルギー・運動量の単位はeV、長さと時間の単位は$"eV"^(-1)$です。
]

#readeq[
  - #strong[SIに戻す]：次元解析で、$ℏ$と$c$を足りないだけかけます。エネルギー$E$の逆数を長さに直すには$ℏ c slash E$、時間に直すには$ℏ slash E$にします。たとえば$1 space "MeV"^(-1)$は、長さなら$197.3$~fm、時間なら$6.58 times 10^(-22)$~sです。
  - #strong[単位のない数]：電磁気の力の強さを表す$alpha = e^2 slash (4 pi epsilon_0 ℏ c) = 1 slash 137.0$は、どの単位系でも同じ値の、単位のない数です。これを#strong[微細構造定数]（fine-structure constant）と呼びます。自然単位系では、水素原子の中の電子のポテンシャルエネルギーは$V = -alpha slash r$です。
]

#zu("1.1", fig11, [自然単位系のものさし。エネルギー$E$（対数目盛り）と、その逆数を長さに直した$ℏ c slash E$（かっこの中）。エネルギーが大きいほど、対応する長さは短い。])

#example("read-1",split:false,title: [水素原子を自然単位系で見る])[
  電子の質量は$m_e = 0.511$~MeVです。電子の質量に対応する長さは
  $ 1 / m_e = (ℏ c) / (m_e c^2) = (197.3 "MeV" dot "fm") / (0.511 "MeV") = 386 "fm" $
  です。次に、ボーア半径$a_0 = 4 pi epsilon_0 ℏ^2 slash (m_e e^2)$の分母と分子に$c$を掛けます。微細構造定数を使うと$a_0 = ℏ slash (m_e c alpha)$となるので、
  $ a_0 = 1 slash (m_e alpha) = 386 "fm" times 137.0 = 5.29 times 10^4 "fm" = 0.0529 "nm" $
  と求まります。この半径から基底状態のエネルギーの大きさを求めると
  $ E_"R" = 1 slash (2 m_e a_0^2) = (m_e alpha^2) / 2 = (0.511 times 10^6 "eV") / (2 times 137.0^2) = 13.6 "eV" $
  です。どちらも、#box[第41巻]の値と一致します。電子の運動量はおよそ$1 slash a_0 = m_e alpha$なので、速さは$v approx alpha$（光の速さの$1 slash 137$）で、非相対論でよく近似できます。
]

#part[クライン-ゴルドン方程式]

#step(2, [エネルギーと運動量を微分に置きかえる])[
  ここからは自然単位系を使います。平面波$ee^(ii (bold(p) dot bold(x) - E t))$に$ii partial_t$を作用させると、もとの波の$E$倍になります。同様に$-ii nabla$を作用させると$bold(p)$が前に出ます。そこで$E^2 = p^2 + m^2$の両辺を微分演算子に書き換え、波動関数$phi$に作用させると
  $ (ii partial_t)^2 phi = (-ii nabla)^2 phi + m^2 phi, quad "つまり" quad -(partial^2 phi) / (partial t^2) = -nabla^2 phi + m^2 phi $
  です。ダランベール演算子$square = nabla^2 - partial_t^2$を使うと、$(square - m^2) phi = 0$とまとめられます。
]

#definition(title: [定義　クライン-ゴルドン方程式])[
  質量$m$の粒子の波動関数$phi(bold(x), t)$についての方程式
  $ (square - m^2) phi = 0, quad square = nabla^2 - (partial^2) / (partial t^2) $
  を、#strong[クライン-ゴルドン方程式]（Klein--Gordon equation）と呼びます。

  SIでは$(square - (m c slash ℏ)^2) phi = 0$で、$square = nabla^2 - (1 slash c^2) partial_t^2$です。
]

#readeq[
  - #strong[意味]：どの平面波の成分も、相対論のエネルギー運動量関係を満たします。$phi$は1~つの複素数の関数で、向きをもたない（スピン0の）粒子を表します。
  - #strong[単位]：$m c slash ℏ$は長さの逆数で、その逆数$ℏ slash (m c)$は、その粒子の質量に対応する長さ（#study-ref("read-1")[解説例「水素原子を自然単位系で見る」]の386~fm）です。
  - #strong[確かめ]：$m = 0$なら$square phi = 0$で、光の速さで伝わる波の方程式に戻ります。
]

#step(3, [平面波の解])[
  $phi = N ee^(ii (bold(p) dot bold(x) - E t))$を入れると、#h(1.2pt)$partial_t^2 phi = -E^2 phi$、#h(1.2pt)$nabla^2 phi = -p^2 phi$なので
  $ (-p^2 + E^2 - m^2) phi = 0 $
  となります。振幅が0でなければ、かっこの中が0です。$E^2 = p^2 + m^2$を$E$について解くと
  $ E = plus.minus sqrt(p^2 + m^2) $
  となります。2~通りの符号のうち、負の方を捨ててよいかどうかは#box[第2節]で調べます。

  正のエネルギーの解の波の群速度は$upright(d) E slash upright(d) p = p slash E$で、相対論の粒子の速さ$v = p slash E$と同じです（図1.2）。
]

#zu("1.2", fig12, [エネルギーと運動量の関係（$m$を単位）。相対論の$sqrt(p^2 + m^2)$（青）は、$p << m$では非相対論の$m + p^2 slash (2 m)$（橙）に近く、$p >> m$では光の$E = p$（灰）に近づく。])

#step(4, [どの慣性系でも同じ形])[
  ダランベール演算子は、どの慣性系でも同じ形です（#box[第31巻]）。$phi$が、慣性系を取りかえても値が変わらないスカラー（$phi'(x') = phi(x)$）なら、$(square' - m^2) phi' = 0$で、方程式の形は変わりません。

  平面波の位相$bold(p) dot bold(x) - E t = p_mu x^mu$も、4#sym.wj;元ベクトルの内積なので、どの慣性系でも同じです。時間を1#sym.wj;階、空間を2#sym.wj;階で微分するシュレディンガー方程式は、こうはなりません。
]

#stuck[
  #qa(
    [$ii partial_t phi = sqrt(-nabla^2 + m^2) phi$のように、正のエネルギーの式をそのまま方程式にしないのはなぜですか。],
    [ルートの中の$nabla^2$を展開すると、#h(1.2pt)$nabla^2$の何乗もの項が限りなく続き、離れた点の$phi$がまざる、扱いにくい方程式になります。時間は1#sym.wj;階、空間は限りなく高い階の微分なので、どの慣性系でも同じ形であることも見えません。2#sym.wj;乗した$E^2 = p^2 + m^2$を使うと、時間と空間を同じ2#sym.wj;階の微分で扱えます。],
  )
]

#step(5, [非相対論の極限])[
  正のエネルギーで、$p << m$の解を考えます。エネルギーはほぼ静止エネルギー$m$なので、$phi$から速く振動する因子$ee^(-ii m t)$をくくり出し、$phi = ee^(-ii m t) psi$とおきます。
  $ (partial^2 phi) / (partial t^2) = ee^(-ii m t) (-m^2 psi - 2 ii m (partial psi) / (partial t) + (partial^2 psi) / (partial t^2)) $
  をクライン-ゴルドン方程式に入れると、$m^2 psi$の項は打ち消し合って
  $ -2 ii m (partial psi) / (partial t) + (partial^2 psi) / (partial t^2) - nabla^2 psi = 0 $
  となります。静止エネルギーの分を除いた$psi$の角振動数は$E-m$です。$E-m << m$なら、$partial_t^2 psi$の大きさは$2 m partial_t psi$の大きさの$(E-m) slash (2 m)$倍にすぎません。2#sym.wj;階の時間微分を省いて整理すると
  $ ii (partial psi) / (partial t) = -1 / (2 m) nabla^2 psi $
  となり、自由な粒子のシュレディンガー方程式が得られます。ここでは$ℏ = 1$です。
]

#readeq[
  - #strong[意味]：シュレディンガー方程式の$psi$は、相対論の波動関数から、静止エネルギーの振動$ee^(-ii m t)$を取り除いたものです。
  - #strong[大きさ]：落とした項と残した項の比は、およそ（運動エネルギー）$slash (2 m)$です。水素原子の電子では$13.6 "eV" slash (2 times 0.511 "MeV") approx 1.3 times 10^(-5)$で、とても小さな補正です。
]

#misread[
  「クライン-ゴルドン方程式は、相対論的な電子の方程式だ」は誤りです。この方程式の$phi$は1~つの関数で、スピンの自由度をもちません。

  スピン0の粒子（たとえばπ中間子）を表す方程式です。スピン$1 slash 2$の電子の方程式は、#box[第3節]のディラック方程式です。
]

#summary[自然単位系（$ℏ = c = 1$）では、すべての量をeVのべきで表せます。\ $E^2 = p^2 + m^2$を表す$(square - m^2) phi = 0$は、遅い粒子でシュレディンガー方程式です。]

#exercise("E1-0", [波の山と波束の進み方],kind:[例題])[
質量3~MeVの自由な粒子を表す波束が、正のエネルギーをもち、運動量4~MeVの近くに集中しています。

自然単位系で、中央の平面波の山の速さと波束の群速度を求めてください。波束が進む距離を1~fmとすると、その間に波の山はどれだけ進みますか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  自然単位系を使います（$ℏ c = 197.3$~#box[MeV·fm]、$ℏ = 6.582 times 10^(-16)$~#box[eV·s]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　長さ1~fmを$"eV"^(-1)$で、時間$1 space "eV"^(-1)$をsで表しなさい。],
    [(2)　ミュー粒子（質量105.7~MeV）の質量に対応する長さ$1 slash m$をfmで求めなさい。],
    [(3)　電子をミュー粒子に置きかえた水素原子（ミュー粒子と陽子の原子）の$a_0 = 1 slash (m alpha)$と$m alpha^2 slash 2$を求めなさい（$alpha = 1 slash 137.0$。換算質量は考えない）。],
  )
]

#exercise("s1.2", [1.2])[
  クライン-ゴルドン方程式の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　SIの$E^2 = (p c)^2 + (m c^2)^2$に$E -> ii ℏ partial_t$、$bold(p) -> -ii ℏ nabla$を入れて、SIのクライン-ゴルドン方程式を導きなさい。],
    [(2)　平面波の解の群速度$upright(d) E slash upright(d) p$が$p c^2 slash E$になることを示し、それが粒子の速さと同じであることを説明しなさい（SI）。],
    [(3)　$x$の向きのローレンツ変換$t = gamma (t' + V x')$、$x = gamma (x' + V t')$（$c = 1$、$gamma = 1 slash sqrt(1 - V^2)$）で、平面波の位相$p x - E t$を$p' x' - E' t'$の形に書いて$E'$、$p'$を求め、$E'^2 - p'^2 = E^2 - p^2$を確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  非相対論の極限を調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$phi = ee^(-ii m t) psi$をクライン-ゴルドン方程式に入れ、#h(1.2pt)$partial_t^2 psi$を落として、シュレディンガー方程式を導きなさい。],
    [(2)　ポテンシャルエネルギー$V$があるときは、$E$を$E - V$に置きかえた
      $ (ii partial_t - V)^2 phi = (-nabla^2 + m^2) phi $
      を使います。同じ極限で、$psi$がシュレディンガー方程式$ii partial_t psi = -nabla^2 psi slash (2 m) + V psi$を満たすことを示しなさい（$V$は時間によらず、#h(1.2pt)$abs(V) << m$とします）。],
    [(3)　運動エネルギーが1.0~MeVの電子では、(1)で落とした項と残した項の比はおよそいくらですか。シュレディンガー方程式は使えますか。],
  )
]

#deepdive[
  シュレディンガーは、1926年に非相対論の方程式を発表する前に、相対論の方程式（この節の方程式）を試していましたが、水素原子の細かい準位の分かれ方が実験と合わなかったといわれています。

  同じ年に、クライン、ゴルドン、フォックらが、この方程式を発表しました。電子のスピンを入れられないことが、実験と合わなかった理由です。

  この方程式は、#box[第51巻]で場の方程式として読みかえられ、π中間子のようなスピン0の粒子を正しく表します。

  時間によらない場の方程式$(nabla^2 - m^2) phi = 0$は、質量$m$の粒子をやりとりして伝わる力の届く距離が$1 slash m$であることを表し、#box[第56巻]#sym.wj;#box[第3節]「核力」で使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([自然単位系で量をeVのべきで表し、SIと行き来できる], [ステップ1、定義（自然単位系）、式を読む（定義のあと）、図1.1、#study-ref("read-1")[解説例「水素原子を自然単位系で見る」]、確認問題1.1]),
  ([クライン-ゴルドン方程式を導き、平面波の解と、どの慣性系でも同じ形であることを確かめられる], [ステップ2〜4、定義（クライン-ゴルドン方程式）、式を読む（定義のあと）、図1.2、手が止まりやすいところ、よくある誤解、確認問題1.2]),
  ([非相対論の極限で、シュレディンガー方程式に戻ることを示せる], [ステップ5、式を読む（ステップ5のあと）、確認問題1.3]),
)

#nextsec([第2節　負のエネルギーの問題])[
  クライン-ゴルドン方程式には、負のエネルギーの解があり、シュレディンガー方程式のような正の確率密度も作れません。この2~つの問題を調べます。
]
]
