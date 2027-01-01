#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：右向きに一様に分極した板を横から見た図。正の電荷の分布（赤の枠）が、負の電荷の分布（青の枠）に対して右へ d だけずれている。
// 重なった内部では打ち消し合い、右の面に厚さ d の正の層（+σ）、左の面に負の層（−σ）が残る。分極 P（紫）は右向き。
#let fig21 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let w = 1.6
  let hh = 1.0
  let dd = 0.22
  rect((-w, -hh), (w, hh), fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 0.8pt))
  rect((-w + dd, -hh + 0.06), (w + dd, hh - 0.06), fill: none, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  rect((w, -hh + 0.06), (w + dd, hh - 0.06), fill: c.red.lighten(60%), stroke: none)
  rect((-w, -hh), (-w + dd, hh), fill: c.blue.lighten(45%), stroke: none)
  for yy in (-0.6, -0.2, 0.2, 0.6) {
    content((w + dd / 2, yy), anchor: "center", text(size: 7pt, fill: c.red)[$+$])
    content((-w + dd / 2, yy), anchor: "center", text(size: 7pt, fill: c.blue)[$-$])
  }
  arr((-0.6, 0), (0.6, 0), color: c.purple, w: 1.2pt, s: 0.45)
  content((0, 0.08), anchor: "south", lab(size: 8pt, fill: c.purple)[$bold(P)$])
  content((w + dd + 0.1, 0.75), anchor: "west", lab(size: 8pt, fill: c.red)[$+sigma_upright(b)$])
  content((-w - 0.1, 0.75), anchor: "east", lab(size: 8pt, fill: c.blue)[$-sigma_upright(b)$])
  line((w, -hh - 0.2), (w + dd, -hh - 0.2), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.25))
  content((w + dd + 0.08, -hh - 0.2), anchor: "west", lab(size: 8pt)[$d$])
  content((0, -hh - 0.25), anchor: "north", lab(size: 8pt)[内部は打ち消し合う])
})
// 図2.2：右向きに一様に分極した球。表面の分極電荷 σ = P cos θ（右半分が正、左半分が負、印の数で大きさ）。
// 中の電場（青）は一様に左向きで大きさ P/(3ε0)。
#let fig22 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let R = 1.1
  circle((0, 0), radius: R, fill: c.sub.lighten(88%), stroke: (paint: c.ink, thickness: 0.8pt))
  for k in range(16) {
    let th = k * 22.5deg
    let cs = calc.cos(th)
    if calc.abs(cs) > 0.2 {
      let p = ((R + 0.14) * calc.cos(th), (R + 0.14) * calc.sin(th))
      if cs > 0 { content(p, anchor: "center", text(size: 7pt, fill: c.red)[$+$]) } else { content(p, anchor: "center", text(size: 7pt, fill: c.blue)[$-$]) }
    }
  }
  for yy in (-0.55, 0.55) {
    arr((0.55, yy), (-0.55, yy), color: c.blue, w: 0.8pt, s: 0.35)
  }
  content((-0.22, -0.45), anchor: "south", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  arr((0, 0), (0.7, 0), color: c.purple, w: 1.0pt, s: 0.4)
  content((0.74, 0.0), anchor: "west", lab(size: 8pt, fill: c.purple)[$bold(P)$])
  line((0, 0), (R * calc.cos(50deg), R * calc.sin(50deg)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: 50deg, radius: 0.35, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.42, 0.28), anchor: "west", lab(size: 8pt)[$theta$])
})

#opener(no: 2, title: [分極電荷], subtitle: [そろった双極子は、表面と内部に現れる電荷と同じ電場をつくる])

#goals(time: [80〜100分],
  [一様に分極した板で、内部の電荷が打ち消し合い、表面にだけ電荷が残ることを、電荷のずれから説明できる],
  [分極した物質のポテンシャルを双極子の重ね合わせで書き、発散の積の公式とガウスの定理で、表面の#strong[分極電荷] $sigma_upright(b) = bold(P) dot hat(bold(n))$ と内部の $rho_upright(b) = -op("div") bold(P)$ を導ける],
  [一様に分極した球の中と外の電場を、分極電荷から求められる],
)

#prereq[第1節（分極）、第17巻第8・10節（ポテンシャルの重ね合わせ、双極子のポテンシャル）、第15巻第3・4節（発散、ガウスの定理）、第16巻第7節（ベクトル解析の公式）、第17巻第3・5節（平面の電場、一様に帯電した球の電場）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節で、分極した物質の中では、小さな双極子がそろって並んでいることを見ました。その電場を求めるには、物質の中のすべての双極子の電場を足せばよいのですが、数えきれない双極子を1つずつ足すのはたいへんです。

この節では、そろった双極子の集まりが、物質の表面と内部に現れる「分極電荷」とまったく同じ電場をつくることを示します。

そうすれば、分極した物質の電場は、第17巻で学んだ電荷の電場の求め方で計算できます。

#recall(src: [第15巻第3・4節、第16巻第7節、第17巻第3・5・8・10節、第1節])[
  - 分極（第1節）：単位体積あたりの双極子モーメント $bold(P)$ で、単位は $"C/m"^2$ です。
  - 双極子のポテンシャルと重ね合わせ（第17巻第8・10節）：点 $bold(r)'$ にある双極子モーメント $bold(p)$ は、点 $bold(r)$ に $bold(p) dot (bold(r) - bold(r)') \/ (4 pi epsilon_0 abs(bold(r) - bold(r)')^3)$ のポテンシャルをつくります。電荷密度 $rho$ のポテンシャルは $(1 \/ 4 pi epsilon_0) integral rho(bold(r)') \/ abs(bold(r) - bold(r)') dif V'$、面電荷密度 $sigma$ の面のポテンシャルは $(1 \/ 4 pi epsilon_0) integral sigma \/ abs(bold(r) - bold(r)') dif S'$ です。
  - ベクトル解析の公式（第16巻第7節）：関数 $f$ とベクトル場 $bold(F)$ について
    $ op("div") (f bold(F)) = nabla f dot bold(F) + f op("div") bold(F) $
    です。また、$bold(r)'$ について勾配をとると、$nabla' (1 \/ abs(bold(r) - bold(r)')) = (bold(r) - bold(r)') \/ abs(bold(r) - bold(r)')^3$ です。
  - ガウスの定理（第15巻第4節）：立体の表面から出る流束は、中の発散の体積積分に等しくなります。
  - 平面と球の電場（第17巻第3・5節）：面電荷密度 $plus.minus sigma$ の2枚の平行な平面のあいだの電場は一様で $sigma \/ epsilon_0$、外では0です。一様な電荷密度 $rho$ の球の中で、中心から $bold(r)$ の点の電場は $rho bold(r) \/ (3 epsilon_0)$ で、球の外では、全電荷を中心に集めた点電荷の電場と同じです。
]

#part[表面に残る電荷]

#step(1, [一様に分極した板])[
  厚さのある板が、面に垂直な向きに一様に分極しているとします。板の中の正の電荷（原子核）を密度 $+rho_0$ の一様な分布、負の電荷（電子）を密度 $-rho_0$ の一様な分布とみなすと、分極した板では、正の分布が負の分布に対して、分極の向きに $d$ だけずれています（図2.1）。

  単位体積あたりの双極子モーメントは $rho_0 d$ なので、分極の大きさは $P = rho_0 d$ です。

  2つの分布が重なった内部では、電荷は打ち消し合います。打ち消されずに残るのは、正の分布がはみ出した片方の面の、厚さ $d$ の層（電荷は面積あたり $rho_0 d = P$）と、負の分布がはみ出した反対の面の層（面積あたり $-P$）です。

  厚さ $d$ は原子の大きさよりずっと小さいので、2つの層は、面電荷密度 $plus.minus P$ の面とみなせます。

  分極が外向きの面に正、内向きの面に負の電荷が現れます。
]

#zu("2.1", fig21, [右向きに一様に分極した板。正の電荷の分布（赤の破線）が、負の電荷の分布（青）に対して右へ $d$ だけずれる。内部では打ち消し合い、右の面に正、左の面に負の電荷の層が残る。])

#step(2, [分極が場所によって変わるとき])[
  分極が一様でないと、内部にも電荷が残ります。物質の中に小さな立体 $V$ をとります。分極をつくるとき、立体の表面の小さな面 $dif S$ を通って外へずれ出る正の電荷は、ずれの向きの成分で決まり、$bold(P) dot hat(bold(n)) dif S$ です（ステップ1の板の面と同じ数え方）。

  外へずれ出た分だけ、立体の中には負の電荷が残るので、中に残る電荷は
  $ -integral.surf thin (bold(P) dot hat(bold(n))) dif S = -integral_V op("div") bold(P) dif V $
  です（ガウスの定理）。これがどんな小さな立体でも成り立つので、内部には電荷密度 $-op("div") bold(P)$ の電荷が現れます。
]

#part[ポテンシャルから導く]

#step(3, [双極子のポテンシャルを足す])[
  ステップ1・2の数え方が正しいことを、ポテンシャルから確かめます。体積 $V$ の物質の中で、点 $bold(r)'$ のまわりの小さな体積 $dif V'$ の双極子モーメントは $bold(P)(bold(r)') dif V'$ です。

  それが物質の外や中の点 $bold(r)$ につくるポテンシャルを足し合わせると
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral_V bold(P)(bold(r)') dot (bold(r) - bold(r)') / abs(bold(r) - bold(r)')^3 dif V' = 1 / (4 pi epsilon_0) integral_V bold(P) dot nabla' 1 / abs(bold(r) - bold(r)') dif V' $
  です。
]

#step(4, [積の公式とガウスの定理])[
  ベクトル解析の公式を、$f = 1 \/ abs(bold(r) - bold(r)')$、$bold(F) = bold(P)$ として $bold(r)'$ について使うと
  $ bold(P) dot nabla' 1 / abs(bold(r) - bold(r)') = op("div")' (bold(P) / abs(bold(r) - bold(r)')) - (op("div")' bold(P)) / abs(bold(r) - bold(r)') $
  です。第1項の体積積分にガウスの定理を使うと、物質の表面の積分になり
  $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral.surf_(partial V) (bold(P) dot hat(bold(n))') / abs(bold(r) - bold(r)') dif S' + 1 / (4 pi epsilon_0) integral_V (-op("div")' bold(P)) / abs(bold(r) - bold(r)') dif V' $
  となります（$partial V$ は物質の表面、$hat(bold(n))'$ はその外向きの単位法線）。第1項は面電荷密度 $bold(P) dot hat(bold(n))$ の面の、第2項は電荷密度 $-op("div") bold(P)$ の分布のポテンシャルです。

  点 $bold(r)$ が物質の中にあるときは、$bold(r)' = bold(r)$ のまわりの小さな球を除いてから同じ計算をします。除いた球の表面の積分は、半径を小さくすると0になるので、同じ式が成り立ちます。
]

#theorem(title: [分極電荷])[
  分極 $bold(P)$ の物質は、表面の面電荷密度と、内部の電荷密度
  $ sigma_upright(b) = bold(P) dot hat(bold(n)), quad rho_upright(b) = -op("div") bold(P) $
  の電荷と同じポテンシャル（したがって同じ電場）をつくります。これらを#strong[分極電荷]（polarization charge）と呼びます。

  添字 b は、原子や分子に縛られた（bound）電荷であることを表します。
]

#readeq[
  - #strong[意味]：そろった双極子の集まりの電場を、分極電荷という電荷の電場として計算できます。分極電荷は、原子や分子の中で電荷がずれた結果として現れる本物の電荷ですが、物質から取り出すことはできません。
  - #strong[符号]：分極が外を向く面には正、内を向く面には負の分極電荷が現れます。分極が湧き出す場所（$op("div") bold(P) > 0$）には負の、吸いこまれる場所には正の分極電荷が現れます。
  - #strong[単位]：$sigma_upright(b)$ は $"C/m"^2$、$rho_upright(b)$ は $"C/m"^2$ を長さで割った $"C/m"^3$ です。
  - #strong[確かめ]：分極電荷の合計は、ガウスの定理から $integral.surf thin (bold(P) dot hat(bold(n))) dif S - integral op("div") bold(P) dif V = 0$ です。もともと中性の物質の電荷をずらしただけなので、合計は0のはずで、合っています。
]

#part[一様に分極した球]

#example("read-4",title: [一様に分極した球の電場])[
  半径 $R$ の球が、一様な分極 $bold(P)$（$z$ の向き）をもっています。$op("div") bold(P) = 0$ なので内部の分極電荷はなく、表面に、$bold(P)$ と外向きの法線のなす角を $theta$ として
  $ sigma_upright(b) = P cos theta $
  の分極電荷があります（図2.2）。

  #strong[中の電場]　ステップ1と同じく、この球を、密度 $+rho_0$ の一様な球と密度 $-rho_0$ の一様な球を、$bold(d)$（$rho_0 bold(d) = bold(P)$）だけずらして重ねたものとみます。正の球の中心を $bold(d) \/ 2$、負の球の中心を $-bold(d) \/ 2$ とすると、両方の球の中の点 $bold(r)$ の電場は
  $ (rho_0 (bold(r) - bold(d) \/ 2)) / (3 epsilon_0) - (rho_0 (bold(r) + bold(d) \/ 2)) / (3 epsilon_0) = -(rho_0 bold(d)) / (3 epsilon_0) = -bold(P) / (3 epsilon_0) $
  です。球の中の電場は一様で、分極と逆向き、大きさは $P \/ (3 epsilon_0)$ です。

  #strong[外の電場]　球の外では、2つの一様な球は、それぞれ中心にある点電荷 $plus.minus rho_0 (4 pi R^3 \/ 3)$ と同じ電場をつくります。2つの点電荷は $bold(d)$ だけ離れているので、双極子モーメント
  $ bold(p) = rho_0 (4 pi R^3) / 3 bold(d) = (4 pi R^3) / 3 bold(P) $
  の双極子の電場です。分極（単位体積あたりの双極子モーメント）に体積をかけた、球全体の双極子モーメントです。
]

#zu("2.2", fig22, [右向き（$z$ の向き）に一様に分極した球。表面の分極電荷は $P cos theta$（$theta$ は分極の向きから測った角）で、右半分が正、左半分が負。中の電場（青）は一様に左向きで、大きさは $P \/ (3 epsilon_0)$。])

#misread[
  「分極電荷は見かけの電荷なので、電場はつくらない」は誤りです。分極電荷は、原子や分子の中で正と負の電荷がずれた結果として、そこに実際に片寄っている電荷です。

  ほかの電荷とまったく同じように電場をつくり、図2.2 の球の中の電場を生んでいます。ほかの電荷と違うのは、原子や分子に縛られていて、導線でつないでも流れ出していかないことです。
]

#stuck[
  #qa(
    [双極子のポテンシャルは、双極子から十分遠い点での近似でした。ステップ3で、物質の中の点にも使ってよいのですか。],
    [物質の中の点 $bold(r)$ のすぐ近くの分子については、双極子の近似は正しくありません。けれども、ここで求めたいのは、第1節のように原子の大きさよりずっと大きな体積でならした電場です。ならすと、すぐ近くの分子の電場の細かい凸凹は平均で消え、ならした値は、分極を「なめらかに広がった双極子」とみたときの積分の値と同じになります。この平均の電場を、物質の中の電場と呼びます。以下、物質の中の電場 $bold(E)$ は、いつもこの平均の電場です。],
  )
]

#summary[分極は、$sigma_upright(b) = bold(P) dot hat(bold(n))$ と $rho_upright(b) = -op("div") bold(P)$ の電荷と同じ電場をつくります。\ 一様に分極した球の中の電場は、一様で $-bold(P) \/ (3 epsilon_0)$ です。]

#exercise("E2-0", [表面に電荷がない板],kind:[例題])[
厚さ $d$ の板が $0<x<d$ にあります。分極は $bold(P)=4P_0 (x/d)(1-x/d) bold(e)_x$ で、$P_0>0$ です。板の外は真空です。両面と内部の分極電荷の密度を求めましょう。

板を厚さの中央で2つに分けて考えると、左半分（$x<d/2$）には面積あたりいくらの電荷がありますか。切り離さずに考えます。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  面に垂直な向きに一様な分極 $P$ をもつ、厚さ $L$ の大きな板があります。自由な電荷も外からの電場もなく、端の影響は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　板の2つの面と内部の分極電荷を求めなさい。],
    [(2)　板の中と外の電場を求めなさい。中の電場と分極の向きの関係も答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  半径 $R$ の球の中に、中心から外向きの分極 $bold(P) = k bold(r)$（$k$ は正の定数、$bold(r)$ は中心からの位置）があります。球の外は真空で、自由な電荷も外からの電場もありません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　内部と表面の分極電荷を求め、合計が0であることを確かめなさい。],
    [(2)　球の中と外の電場を、ガウスの法則で求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  断面積 $A$、長さ $ell$ の細い棒が、棒にそった向きに一様な分極 $P$ をもっています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　棒の両端と側面の分極電荷を求めなさい。],
    [(2)　棒から遠く離れた点から見た双極子モーメントを、(1) の電荷から求め、分極に体積をかけたものに等しいことを確かめなさい。],
    [(3)　半径 $R$ の球の中に一様な分極 $bold(P)$ があります。球の外は真空で、自由な電荷も外からの電場もありません。中心から $bold(P)$ の向きに進んだとき、球のすぐ外の電場を、球全体の双極子モーメントから求めなさい。すぐ内側の電場と、向きと大きさを比べなさい。],
  )
]

#deepdive[
  ステップ2では、分極を「電荷がずれた量」と読みました。このとき、表面の電荷の符号は、ずれる向きで決まります。

  一方、結晶のように、原子の並び方そのものに分極がある物質では、どこを境にして結晶を切り出すかで表面の電荷が変わり、分極の値そのものが1つに決まらないことが知られています。

  この問題は、量子力学の位相（ベリー位相）を使って解かれ、「分極の現代的な理論」と呼ばれています（ベリー位相は第43巻第11節「断熱近似」で学びますが、この理論そのものは、このシリーズでは扱いません）。

  この巻で扱う、電場で生まれる分極の変化には、この難しさはありません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([一様に分極した板で、表面にだけ電荷が残ることを説明できる], [ステップ1、図2.1、確認問題2.1]),
  ([双極子のポテンシャルの重ね合わせから、分極電荷 $sigma_upright(b)$、$rho_upright(b)$ を導ける], [ステップ2〜4、定理、式を読む、手が止まりやすいところ、確認問題2.2・2.3]),
  ([一様に分極した球の中と外の電場を求められる], [#study-ref("read-4")[解説例「一様に分極した球の電場」]、図2.2、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　電束密度])[
  物質の中には、自由に動ける電荷と、分極電荷の2種類の電荷があります。次の節では、ガウスの法則を2種類に分けて書き、自由な電荷だけで湧き出しが決まる量（電束密度 $bold(D)$）を導きます。
]
]
