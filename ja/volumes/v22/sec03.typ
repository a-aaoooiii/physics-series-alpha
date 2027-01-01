#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：誘電体を満たした平行板コンデンサーを横から見た図。極板の自由な電荷 +Q（下）と −Q（上）、
// 誘電体の上下の面の分極電荷（極板と逆の符号、小さい印）。電束密度 D（紫）と電場 E（青、D より短い）はどちらも上向き。
#let fig31 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let w = 1.8
  let hh = 0.8
  rect((-w, -hh), (w, hh), fill: c.green.lighten(85%), stroke: none)
  line((-w - 0.1, -hh - 0.06), (w + 0.1, -hh - 0.06), stroke: (paint: c.ink, thickness: 2.2pt))
  line((-w - 0.1, hh + 0.06), (w + 0.1, hh + 0.06), stroke: (paint: c.ink, thickness: 2.2pt))
  for xx in (-1.5, -0.9, -0.3, 0.3, 0.9, 1.5) {
    content((xx, -hh - 0.3), anchor: "center", text(size: 8pt, fill: c.red)[$+$])
    content((xx, hh + 0.3), anchor: "center", text(size: 8pt, fill: c.blue)[$-$])
  }
  for xx in (-1.2, 0.0, 1.2) {
    content((xx, -hh + 0.14), anchor: "center", text(size: 6.5pt, fill: c.blue)[$-$])
    content((xx, hh - 0.14), anchor: "center", text(size: 6.5pt, fill: c.red)[$+$])
  }
  arr((-0.75, -0.45), (-0.75, 0.45), color: c.purple, w: 1.1pt, s: 0.4)
  content((-0.68, 0.0), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(D)$])
  arr((0.6, -0.2), (0.6, 0.2), color: c.blue, w: 1.1pt, s: 0.35)
  content((0.67, 0.0), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  content((w + 0.2, -hh - 0.06), anchor: "west", lab(size: 8pt)[$+Q$])
  content((w + 0.2, hh + 0.06), anchor: "west", lab(size: 8pt)[$-Q$])
  content((-w + 0.1, 0.2), anchor: "west", lab(size: 8pt, fill: c.green)[誘電体])
})

#opener(no: 3, title: [電束密度], subtitle: [自由な電荷だけで湧き出しが決まる量を使って、誘電体の中のガウスの法則を書く])

#goals(time: [80〜100分],
  [電荷を自由な電荷と分極電荷に分けてガウスの法則を書き、#strong[電束密度] $bold(D)$ の湧き出しが自由な電荷だけで決まることを示せる],
  [線形で等方な誘電体で、電気感受率と#strong[誘電率]、比誘電率を定義し、$bold(D) = epsilon bold(E)$ を使える],
  [誘電体の中の点電荷の電場と、誘電体を満たしたコンデンサーの静電容量を、$bold(D)$ のガウスの法則で求められる],
)

#prereq[第2節（分極電荷）、第1節（分極、ふつうの電場では分極が電場に比例すること）、第17巻第4・6節（ガウスの法則とその微分形）、第17巻第5節（対称性による電場の計算）、第18巻第2節（静電容量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、分極した物質は分極電荷と同じ電場をつくることを見ました。ところが、分極電荷は、物質の中の電場で決まる分極から生まれ、その電場は分極電荷自身にもよります。

電場を求めるために分極電荷が要り、分極電荷を求めるために電場が要るのです。

私たちが自由に決められるのは、極板にのせる電荷のような、自由に動かせる電荷だけです。この節では、ガウスの法則を、自由な電荷と分極電荷に分けて書き直し、自由な電荷だけで湧き出しが決まる量を作ります。

対称性のよい問題では、これで分極電荷を求めずに場が決まります。

#recall(src: [第17巻第4・5・6節、第18巻第2節、第1・2節])[
  - ガウスの法則（第17巻第4・6節）：$op("div") bold(E) = rho \/ epsilon_0$ で、閉じた面から出る電場の流束は、中の電荷の合計の $1 \/ epsilon_0$ 倍です。$rho$ には、そこにあるすべての電荷が入ります。
  - 分極電荷（第2節）：分極 $bold(P)$ の物質は、内部の $rho_upright(b) = -op("div") bold(P)$ と、表面の $sigma_upright(b) = bold(P) dot hat(bold(n))$ の電荷と同じ電場をつくります。
  - 分極と電場（第1節）：ふつうの電場では、原子のずれも分子のそろい方も電場に比例し、分極は電場に比例します。
  - 静電容量（第18巻第2節）：導体の電荷 $Q$ とポテンシャルの差 $V$ の比 $C = Q \/ V$ です。面積 $A$、間隔 $d$ の平行板コンデンサー（真空）では $C_0 = epsilon_0 A \/ d$ です。
]

#part[電束密度]

#step(1, [電荷を2種類に分ける])[
  物質の中の電荷を、#strong[自由な電荷]（free charge）と分極電荷に分けます。自由な電荷とは、極板や導体の上にのせた電荷や外から入れたイオンのように、私たちが置いた電荷のことです。

  自由な電荷の密度を $rho_upright(f)$（f は free）と書くと、全体の電荷密度は $rho_upright(f) + rho_upright(b) = rho_upright(f) - op("div") bold(P)$ です。ガウスの法則は
  $ epsilon_0 op("div") bold(E) = rho_upright(f) - op("div") bold(P), quad "つまり" quad op("div") (epsilon_0 bold(E) + bold(P)) = rho_upright(f) $
  となります。分極電荷の分は、左辺の $op("div")$ の中に $bold(P)$ として入りました（表面の分極電荷も、$bold(P)$ が表面で0に変わる薄い層の $-op("div") bold(P)$ として入ります）。
]

#definition(title: [定義　電束密度])[
  $ bold(D) = epsilon_0 bold(E) + bold(P) $
  を#strong[電束密度]（electric flux density）と呼びます。単位は $"C/m"^2$ です。電束密度は
  $ op("div") bold(D) = rho_upright(f), quad integral.surf thin (bold(D) dot hat(bold(n))) dif S = Q_upright(f) $
  を満たします（$Q_upright(f)$ は閉じた面の中の自由な電荷）。
]

#readeq[
  - #strong[意味]：電束密度の湧き出しは、自由な電荷だけで決まります。分極電荷は $bold(P)$ の中に入っているので、数えなくてよくなりました。
  - #strong[単位]：$epsilon_0 bold(E)$ の単位は $"C"^2 "/(N·m"^2")" times "N/C" = "C/m"^2$ で、$bold(P)$ と同じです。
  - #strong[確かめ]：真空では $bold(P) = bold(0)$ で $bold(D) = epsilon_0 bold(E)$、$op("div") bold(D) = rho$ はもとのガウスの法則です。
]

#part[線形な誘電体]

#step(2, [電場に比例する分極])[
  ふつうの電場では、分極は電場に比例します。どの向きにも同じ性質の物質（等方な物質）では、分極は電場と同じ向きなので
  $ bold(P) = epsilon_0 chi_upright(e) bold(E) $
  と書けます。単位のない比例の係数 $chi_upright(e)$ を#strong[電気感受率]（electric susceptibility）と呼びます。このとき
  $ bold(D) = epsilon_0 (1 + chi_upright(e)) bold(E) = epsilon bold(E) $
  です。
]

#definition(title: [定義　誘電率と比誘電率])[
  線形で等方な誘電体の $bold(D) = epsilon bold(E)$ の係数
  $ epsilon = epsilon_0 (1 + chi_upright(e)) $
  をその物質の#strong[誘電率]（permittivity）、真空の誘電率との比 $epsilon_upright(r) = epsilon \/ epsilon_0 = 1 + chi_upright(e)$ を#strong[比誘電率]（relative permittivity）と呼びます。
]

#step(3, [いろいろな物質の比誘電率])[
  室温での比誘電率の例です（静電場の値）。
  #align(center, table(columns: (auto, auto), align: (left, right), inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
    [物質], [比誘電率 $epsilon_upright(r)$],
    [空気（1気圧）], [1.0006],
    [ポリエチレン], [2.3],
    [石英ガラス], [3.8],
    [水（20 ℃）], [80],
    [チタン酸バリウム], [数千],
  ))
  気体では、第1節で見たとおり $chi_upright(e)$ は $10^(-4)$ ほどです。水が大きいのは、極性分子だからです。チタン酸バリウムは、イオンの並びそのものが大きくずれる結晶で、小さなセラミックコンデンサーに使われます。
]

#part[D で場を求める]

#step(4, [誘電体の中の点電荷])[
  比誘電率 $epsilon_upright(r)$ の一様な誘電体で満たされた空間に、自由な点電荷 $q$ を置きます。対称性から、$bold(D)$ は電荷から外向きで、大きさは距離 $r$ だけで決まります。

  半径 $r$ の球面で $bold(D)$ のガウスの法則を使うと
  $ D times 4 pi r^2 = q, quad bold(D) = q / (4 pi r^2) hat(bold(r)), quad bold(E) = bold(D) / epsilon = q / (4 pi epsilon r^2) hat(bold(r)) $
  です。電場は、真空のときの $1 \/ epsilon_upright(r)$ 倍に弱まります。電荷のまわりの分子がそろい、電荷のすぐ近くに逆符号の分極電荷 $-(1 - 1 \/ epsilon_upright(r)) q$ が集まって、電荷の一部を打ち消すからです（確認問題3.2）。
]

#step(5, [誘電体を満たしたコンデンサー])[
  面積 $A$、間隔 $d$ の平行板コンデンサーの極板のあいだを、比誘電率 $epsilon_upright(r)$ の誘電体で満たし、極板に自由な電荷 $plus.minus Q$ をのせます（図3.1）。

  端の効果を無視すると、$bold(D)$ は極板に垂直で一様です。正の極板を包む薄い箱の面で $bold(D)$ のガウスの法則を使うと、極板の外では $bold(D) = bold(0)$ なので $D A = Q$、$D = Q \/ A$ です。

  電場は $E = D \/ epsilon = Q \/ (epsilon A)$、極板のポテンシャルの差は $V = E d$ なので
  $ C = Q / V = (epsilon A) / d = epsilon_upright(r) C_0 $
  です。静電容量は、真空のときの $epsilon_upright(r)$ 倍になります。
]

#zu("3.1", fig31, [誘電体を満たした平行板コンデンサー。極板の自由な電荷（大きな印）の内側に、逆符号の分極電荷（小さな印）が現れる。電束密度 $bold(D)$（紫）は自由な電荷だけで決まり、電場 $bold(E)$（青）は $epsilon_upright(r)$ 分の1に弱まる。])

#readeq[
  - #strong[意味]：誘電体の表面に、極板の電荷と逆符号の分極電荷 $minus.plus P$ が現れ、極板の電荷の一部を打ち消します（図3.1）。同じ電荷でも電場とポテンシャルの差が小さくなるので、静電容量が大きくなります。
  - #strong[確かめ]：分極電荷の面電荷密度の大きさは $P = D - epsilon_0 E = (1 - 1 \/ epsilon_upright(r)) Q \/ A$ です。極板の電荷 $Q \/ A$ からこれを引いた $Q \/ (epsilon_upright(r) A)$ が、電場をつくる実質の面電荷密度で、$epsilon_0 E = Q \/ (epsilon_upright(r) A)$ と合います。
]

#misread[
  「$bold(D)$ は自由な電荷だけでつくられる場なので、自由な電荷がなければ $bold(D) = bold(0)$」は誤りです。$bold(D)$ の発散は自由な電荷で決まりますが、回転は、静電場では $op("rot") bold(E) = bold(0)$ なので $op("rot") bold(D) = op("rot") bold(P)$ で、0とは限りません。

  たとえば、第2節の一様に分極した球（分極が電場によらず固定されたもの）には自由な電荷がありませんが、中の電束密度は $epsilon_0 (-bold(P) \/ (3 epsilon_0)) + bold(P) = 2 bold(P) \/ 3$ で、0ではありません（回転は、$bold(P)$ の接線成分が跳ぶ表面にあります）。

  ステップ4・5のように対称性で $bold(D)$ の向きが決まる問題でだけ、$bold(D)$ のガウスの法則だけで場が求まります。
]

#stuck[
  #qa(
    [電場 $bold(E)$ と電束密度 $bold(D)$ のどちらが「本物の」電場ですか。],
    [電荷が受ける力を決めるのは $bold(E)$ で、これが物質の中の（平均の）電場です。$bold(D)$ は、自由な電荷と分極電荷を分けて扱うための、計算に便利な量です。$op("div") bold(D) = rho_upright(f)$ は新しい法則ではなく、分極電荷も数えたガウスの法則の書きかえです。物質の性質（$bold(P)$ と $bold(E)$ の関係）がわかってはじめて、$bold(D)$ から $bold(E)$ が求まります。],
  )
]

#summary[$bold(D) = epsilon_0 bold(E) + bold(P)$ の湧き出しは、自由な電荷だけで決まります（$op("div") bold(D) = rho_upright(f)$）。\ 線形な誘電体では $bold(D) = epsilon bold(E)$ で、コンデンサーの静電容量は $epsilon_upright(r)$ 倍になります。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  面積 $A$、間隔 $d$ の平行板コンデンサーの極板のあいだに、極板と同じ面積で厚さ $t$（$t < d$）、比誘電率 $epsilon_upright(r)$ の誘電体の板を、極板に平行に入れます。残りは真空です。端の影響は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極板の電荷が $plus.minus Q$ のとき、誘電体の中と真空の部分の電場を求めなさい。],
    [(2)　静電容量を求め、$t = 0$ と $t = d$ で、知っている結果に戻ることを確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  真空の中に、内半径 $a$、外半径 $b$（$0<a<b$）、比誘電率 $epsilon_upright(r)$ の誘電体の球殻があり、その中心に自由な点電荷 $q$ があります。ほかに電荷を置かず、球殻は線形で等方とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　中心から距離 $r$ の点の電束密度と電場を、3つの領域（$0 < r < a$、$a < r < b$、$r > b$）で求めなさい。],
    [(2)　球殻の内側と外側の面の分極電荷を求め、合計が0であることを確かめなさい。],
    [(3)　内側の面の分極電荷の合計が $a$ によらないことを確かめ、ステップ4の、点電荷のすぐまわりに集まる分極電荷と比べなさい。],
  )
]

#exercise("s3.3", [3.3])[
  内側の導体の半径 0.50 mm、外側の導体の内半径 1.75 mm の同軸ケーブルのあいだを、ポリエチレン（$epsilon_upright(r) = 2.3$）で満たします。ケーブルは十分に長く、$epsilon_0 approx 8.85 times 10^(-12)$~F/m とします。

  長さあたりの静電容量を、$bold(D)$ のガウスの法則から求めなさい。
]

#deepdive[
  ステップ2の「分極が電場に比例する」は、電場が原子の内部の電場（$10^(11)$~V/m ほど）よりずっと弱いときに成り立ちます。

  強いレーザー光の中では、分極に電場の2乗や3乗に比例する部分が現れ、光の色が変わる（波長が半分になる）などの現象が起こります（非線形光学）。

  また、結晶のように方向によって性質の違う物質では、$bold(P)$ と $bold(E)$ の向きがそろわず、$epsilon$ は3行3列の行列（テンソル）になります。

  方解石を通すと物が二重に見える現象（複屈折）は、これで説明されます。どちらも、このシリーズでは扱いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([自由な電荷と分極電荷に分けてガウスの法則を書き、電束密度の湧き出しが自由な電荷だけで決まることを示せる], [ステップ1、定義（電束密度）、式を読む、よくある誤解、手が止まりやすいところ]),
  ([電気感受率・誘電率・比誘電率を定義し、$bold(D) = epsilon bold(E)$ を使える], [ステップ2・3、定義（誘電率と比誘電率）]),
  ([誘電体の中の点電荷の電場と、誘電体を満たしたコンデンサーの静電容量を求められる], [ステップ4・5、図3.1、式を読む、確認問題3.1〜3.3]),
)

#nextsec([第4節　境界条件（電場）])[
  2つの誘電体の境目では、分極電荷が現れ、電場の向きと大きさが変わります。次の節では、境目の両側で $bold(E)$ と $bold(D)$ のどの成分がつながるかを調べ、一様な電場の中に置いた誘電体の球の場を求めます。
]
]
