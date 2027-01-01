#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.3 は2次元の理想気体（位置は互いに無関係）。ここは、太さがあって追いこせない棒の列で、位置どうしがからみ合う系を、座標をずらす工夫で正確に数える。すき間の分布と、ゆっくりした断熱圧縮まで進む。
// 図1：長さ L の溝に並んだ棒（N = 4 で描く）。a = 1.05、L = 9.0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 9.0
  let a = 1.05
  let h = 0.42
  let qs = (0.75, 2.25, 4.9, 6.55)
  rect((-0.22, -0.18), (0, 0.8), fill: c.gray-l, stroke: 0.7pt + c.sub)
  rect((L, -0.18), (L + 0.22, 0.8), fill: c.gray-l, stroke: 0.7pt + c.sub)
  line((0, 0), (L, 0), stroke: 0.7pt + c.sub)
  for q in qs { rect((q, 0.03), (q + a, 0.03 + h), fill: c.blue-l, stroke: 0.9pt + c.blue) }
  let st = (paint: c.sub, thickness: 0.5pt)
  let mk = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((qs.at(0), 0.66), (qs.at(0) + a, 0.66), stroke: st, mark: mk)
  content((qs.at(0) + a / 2, 0.7), anchor: "south", lab(size: 8.5pt)[$a$])
  line((qs.at(1) + a, 0.24), (qs.at(2), 0.24), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content(((qs.at(1) + a + qs.at(2)) / 2, 0.3), anchor: "south", lab(size: 8.5pt, fill: c.orange)[すき間])
  line((0, -0.38), (L, -0.38), stroke: st, mark: mk)
  content((L / 2, -0.44), anchor: "north", lab(size: 8.5pt)[$L$])
})
#problem([2], level: "hatten", title: [太さのある粒の、1次元の気体], fuda: "35-3, 35-5, 35-6, 35-7", time: [75分], types: ([長い計算], [説明]))[
  長さ $L$ のまっすぐな溝に、長さ $a$、質量 $m$ のかたい棒が $N$ 本、1列に並んでいます（図1。$L > N a$）。棒は溝にそって左右に動くだけで、となりの棒を追いこせません。棒どうしも、棒と両端の壁も、触れ合ったときに弾性的にはね返るだけで、ほかの力ははたらきません。

  #zu([1], fig1, [溝の中に1列に並んだ、かたい棒（4本だけ描いた）。])

  $N$ はとても大きいとします。全体は平衡にあり、取りうる微視状態は、どれも同じ確率で現れるとします。$d$ 次元の、半径 $r$ の球の体積が $pi^(d \/ 2) r^d \/ Gamma(d \/ 2 + 1)$ であることを使ってかまいません。プランク定数を $h$、ボルツマン定数を $k_upright(B)$ とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒の全エネルギーが $E$ 以下の状態数を求め、エントロピー $S(E, L, N)$ を書きなさい。次に、$E$ と温度 $T$ の関係と、棒が壁を押す力の大きさ $P$ を求めなさい。引き合う力のない気体の、ファン・デル・ワールスの状態方程式 $P (V - n b) = n R T$（$n$ は物質量、$R$ は気体定数、$b$ は 1 mol あたりの、押し縮められない体積）と比べ、何と何が対応するかを答えなさい。],
    [(2)　となり合う2本の棒を1組決めて、そのすき間に注目します。すき間が $g$ 以上である確率を、$P$、$T$、$g$ で表しなさい。$L = 2 N a$ のとき、すき間が $a \/ 2$ より小さい確率はいくらですか（$ee^(-1 \/ 2) = 0.607$）。また、すき間の確率密度は、すき間がいくらのところで最大ですか。棒どうしは引き合わないのに、そうなる理由を説明しなさい。],
    [(3)　溝を断熱壁で囲み、片方の壁をゆっくり動かして、$L$ を $2 N a$ から $1.5 N a$ に縮めます。温度と $P$ は、それぞれ何倍になりますか。長さのない点の粒を、同じ割合だけ縮める場合と比べ、ちがいの理由を説明しなさい。],
  )
]
