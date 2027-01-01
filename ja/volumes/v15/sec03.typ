#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図3.1（CeTZ で描く。文字は本文と同じ書体で組まれる） ─────────
#let fig31 = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  let hx = 1.3
  let hy = 1.0
  let hz = 0.9
  let P(x, y, z) = (x + 0.5 * y, z + 0.35 * y)
  let edge = (paint: c.sub, thickness: 0.9pt)
  let hidden = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  let ef = (paint: c.orange, thickness: 1.6pt)

  // 左右の面（x に垂直な2枚）を薄く塗る
  line(P(-hx, -hy, -hz), P(-hx, hy, -hz), P(-hx, hy, hz), P(-hx, -hy, hz), close: true, fill: c.orange-l, stroke: none)
  line(P(hx, -hy, -hz), P(hx, hy, -hz), P(hx, hy, hz), P(hx, -hy, hz), close: true, fill: c.orange-l, stroke: none)

  // 見えない辺（破線）
  line(P(-hx, hy, -hz), P(hx, hy, -hz), stroke: hidden)
  line(P(-hx, hy, -hz), P(-hx, -hy, -hz), stroke: hidden)
  line(P(-hx, hy, -hz), P(-hx, hy, hz), stroke: hidden)

  // P を通る x 方向の線（箱の中）
  line(P(-hx, 0, 0), P(hx, 0, 0), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))

  // 見える辺
  line(P(-hx, -hy, -hz), P(hx, -hy, -hz), P(hx, -hy, hz), P(-hx, -hy, hz), close: true, stroke: edge)
  line(P(-hx, -hy, hz), P(-hx, hy, hz), P(hx, hy, hz), P(hx, -hy, hz), stroke: edge)
  line(P(hx, -hy, -hz), P(hx, hy, -hz), P(hx, hy, hz), stroke: edge)

  // 電場の x 成分：左の面から入る（短い）、右の面から出る（長い）
  line(P(-hx - 1.1, 0, 0), P(-hx, 0, 0), stroke: ef, mark: (end: "stealth", fill: c.orange))
  line(P(hx, 0, 0), P(hx + 1.8, 0, 0), stroke: ef, mark: (end: "stealth", fill: c.orange))

  // 中心 P
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((0.07, -0.07), anchor: "north-west", text(size: 9pt)[P])

  // 矢印の説明
  content((-1.95, 0.14), anchor: "south-east", align(right, text(size: 8.5pt)[左の面から入ってくる\ $E_x (x - Delta x \/ 2, y, z)$]))
  content((2.0, 0.14), anchor: "south-west", text(size: 8.5pt)[右の面から出ていく\ $E_x (x + Delta x \/ 2, y, z)$])

  // 辺の長さ
  content((-0.5, -1.34), anchor: "north", text(size: 9pt)[$Delta x$])
  content((1.42, -0.95), anchor: "north-west", text(size: 9pt)[$Delta y$])
  content((-1.9, -0.5), anchor: "east", text(size: 9pt)[$Delta z$])

  // 座標の向き
  let o = (-3.7, -1.3)
  let ax = (paint: c.sub, thickness: 0.7pt)
  line(o, (-3.15, -1.3), stroke: ax, mark: (end: "stealth", fill: c.sub))
  line(o, (-3.7, -0.75), stroke: ax, mark: (end: "stealth", fill: c.sub))
  line(o, (-3.42, -1.105), stroke: ax, mark: (end: "stealth", fill: c.sub))
  content((-3.1, -1.3), anchor: "west", text(size: 8.5pt, fill: c.sub)[$x$])
  content((-3.7, -0.7), anchor: "south", text(size: 8.5pt, fill: c.sub)[$z$])
  content((-3.38, -1.08), anchor: "south-west", text(size: 8.5pt, fill: c.sub)[$y$])
})

// 和文にはさまれた $times$ $div$ = は、文中の式にして両側のアキをそろえる
// （ただの文字で書くと、共通部品の和欧間の処理で、前のアキだけが消える）

#opener(no: 3, title: [発散], subtitle: [小さな箱から「湧き出す量」を測る])

#goals(time: [60〜90分],
  [#strong[発散]を「小さな箱から外へ出ていく正味の流束 $div$ 箱の体積」として説明できる],
  [成分で書かれたベクトル場の発散を計算し、その値が何を意味するかを言える],
)

#prereq[第2節「流束」、第2巻第1節「1次の近似」、第4巻第2節「内積」、第4巻第6節「偏微分」、第4巻第8節「勾配」（5つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

高校物理では、電気力線は正の電荷から出て負の電荷に入ると学びます。正の電荷のところでは電気力線が「湧き出し」、負の電荷のところでは「吸い込まれて」います。

では、空間の1点に目をつけたとき、そこで電気力線がどれだけ湧き出しているか（吸い込まれているか）を、電場の式から計算で言い当てられるでしょうか。

前の節では、閉じた面の「全体」から出ていく正味の流束を数えました。場 $(c x, 0, 0)$（$c$ は定数）では、立方体の正味の流束を体積で割ると $c$ になり、立方体の大きさによりませんでした。

この節では、この「正味の流束 $div$ 体積」を、閉じた面をどんどん小さくした極限で考えて、「点ごと」の湧き出しを測る道具を作ります。それが発散です。

#recall(src: [第2節・第2巻第1節・第4巻第2節・第4巻第6節・第4巻第8節])[
  - 流束：一様な場が平らな面を通る流束は「面に垂直な場の成分 $times$ 面積」でした。場が面の上で変わるときは、面を小さく分けて足し合わせます（重積分）。閉じた面では法線を外向きにとり、すべての面の流束の和を正味の流束と呼びました。
  - 1次の近似：1変数の関数では、$h$ が小さいとき $f(x + h) approx f(x) + f'(x) h$ で、捨てた分は $h^2$ くらいの小ささです（$f(x) = x^2$ なら、ちょうど $h^2$）。
  - 偏微分 $partial f \/ partial x$ は、$y$ と $z$ を止めて $x$ だけを動かしたときの $f$ の変化の割合です。だから $y$ と $z$ を止めれば、上の $f'$ を偏微分に変えて、次のように見積もれます。
    $ f(x + h, y, z) approx f(x, y, z) + (partial f)/(partial x) h $
  - 内積とナブラ：内積は $bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z$ です。偏微分を3つ並べた記号 $nabla = (partial \/ partial x, partial \/ partial y, partial \/ partial z)$ を関数 $f$ の左に置くと、勾配 $nabla f$ になりました。
]

#part[式を組み立てる]

ここでは電場 $bold(E) = (E_x, E_y, E_z)$ を例にしますが、どんなベクトル場でも同じ手順がそのまま使えます。

#step(1, [小さな箱を置く])[
  点 $upright(P)(x, y, z)$ を中心にして、辺が $x$、$y$、$z$ 軸に平行な小さな箱を置きます（図3.1）。辺の長さは、$x$ 方向が $Delta x$、$y$ 方向が $Delta y$、$z$ 方向が $Delta z$ です。箱には面が6枚あります。体積は次のとおりです。
  $ Delta V = Delta x thin Delta y thin Delta z $
]

#zu("3.1", fig31, [点 $upright(P)$ を中心とする小さな箱で、$x$ 軸に垂直な2枚の面（色をつけた面）に注目した図。右の面から出ていく量から、左の面から入ってくる量を引いた差が、この2枚の分の「出ていく正味の量」になる。箱全体での湧き出しは、残り4枚の分も足して決まる。])

#step(2, [$x$ 方向に並ぶ2枚の面だけを見る（図3.1）])[
  まず、$x$ 軸に垂直な2枚の面だけに注目します。どちらも面積は $Delta y thin Delta z$ です。箱は小さいので、1枚の面の上の $E_x$ は、面の真ん中の点での値でほぼ代表できます。

  そのときの誤差が最後に消えることは、あとの「手が止まりやすいところ」で確かめます。
  - 右の面（$x + Delta x \/ 2$ の位置）：外向きが $+x$ の向きなので、出ていく流束はおよそ
    $ E_x (x + (Delta x)/2, y, z) thin Delta y thin Delta z $
  - 左の面（$x - Delta x \/ 2$ の位置）：外向きが $-x$ の向きなので、出ていく流束はおよそ
    $ -E_x (x - (Delta x)/2, y, z) thin Delta y thin Delta z $

  左の面にマイナスがつくのは、外向きが $x$ の負の向きだからです。左の面で $E_x$ が正なら、電場は箱の中へ入ってくる向きなので、「出ていく量」としてはマイナスになります。
]

#step(3, [2枚の分を足す])[
  $x$ 方向の2枚から出ていく流束を $Phi_x$ と書くと、
  $ Phi_x approx [E_x (x + (Delta x)/2, y, z) - E_x (x - (Delta x)/2, y, z)] thin Delta y thin Delta z $
  です。右の面での $E_x$ から左の面での $E_x$ を引き、面積 $Delta y thin Delta z$ をかけたもの、つまり「出ていく量と入ってくる量の差」になっています。
]

#step(4, [1次の近似を使う])[
  「思い出そう」の1次の近似で、ずらす幅を $h = plus.minus Delta x \/ 2$ とおきます。
  $ E_x (x + (Delta x)/2, y, z) & approx E_x (x, y, z) + (partial E_x)/(partial x) dot (Delta x)/2 \
    E_x (x - (Delta x)/2, y, z) & approx E_x (x, y, z) - (partial E_x)/(partial x) dot (Delta x)/2 $
  上の式から下の式を引くと、$E_x (x, y, z)$ どうしが打ち消し合って、
  $ E_x (x + (Delta x)/2, y, z) - E_x (x - (Delta x)/2, y, z) approx (partial E_x)/(partial x) Delta x $
  が残ります。これをステップ3の式に入れると、
  $ Phi_x approx (partial E_x)/(partial x) thin Delta x thin Delta y thin Delta z = (partial E_x)/(partial x) thin Delta V $
  となります。
]

#step(5, [$y$ 方向・$z$ 方向も同じように])[
  $y$ 軸に垂直な2枚、$z$ 軸に垂直な2枚についても、ステップ2〜4とまったく同じ計算ができます。それぞれから出ていく流束は
  $ Phi_y approx (partial E_y)/(partial y) thin Delta V, quad Phi_z approx (partial E_z)/(partial z) thin Delta V $
  です。6枚の面全体から出ていく正味の流束 $Phi$ は、この3つの和です。
  $ Phi = Phi_x + Phi_y + Phi_z approx ((partial E_x)/(partial x) + (partial E_y)/(partial y) + (partial E_z)/(partial z)) thin Delta V $
]

#step(6, [体積で割って、箱を小さくする])[
  $Phi$ を箱の体積 $Delta V$ で割ると、「単位体積あたり」に出ていく量になります。このとき、ステップ4で捨てた分は、ずらす幅 $Delta x \/ 2$ の2乗程度なので、$Phi_x$ の誤差は多くても $(Delta x)^2 Delta y thin Delta z$ くらいです。

  $Delta V = Delta x thin Delta y thin Delta z$ で割ると $Delta x$ くらいしか残らず、$Phi_y$、$Phi_z$ も同じです。ステップ2の近似の誤差も、$Delta V$ で割ったあと 0 に近づきます（あとの「手が止まりやすいところ」）。

  だから、3辺をすべて短くして箱を点 $upright(P)$ に縮めていくと、誤差は 0 に近づき、その極限で次の量が残ります。
]

#definition(title: [定義　発散])[
  ベクトル場 $bold(E)$ が点 $upright(P)$ のまわりでなめらかに変わる（偏微分でき、その偏微分も場所によってなめらかに変わる）とき、点 $upright(P)$ での $bold(E)$ の#strong[発散]（divergence）を次で定義します。
  $ op("div") bold(E) = (partial E_x)/(partial x) + (partial E_y)/(partial y) + (partial E_z)/(partial z) = lim_(Delta V -> 0) Phi / (Delta V) $
  $Phi$ は、点 $upright(P)$ を中心とする小さな箱から外へ出ていく $bold(E)$ の正味の流束です。極限は、$Delta x$、$Delta y$、$Delta z$ をすべて 0 に近づけて、箱を点 $upright(P)$ に縮めるようにとります。
]

成分の式は、$nabla$ の3つの成分を、$bold(E)$ の同じ向きの成分の左に置いて（つまり偏微分して）足した形です。

これは内積（成分どうしをかけて足したもの）と同じ形なので、$op("div") bold(E)$ を $nabla dot bold(E)$ とも書きます。
$ nabla dot bold(E) = ((partial)/(partial x), (partial)/(partial y), (partial)/(partial z)) dot (E_x, E_y, E_z) = (partial E_x)/(partial x) + (partial E_y)/(partial y) + (partial E_z)/(partial z) $

#stuck[
  #qa(
    [ステップ2で、面を通る流束を「面の真ん中での値 $times$ 面積」で済ませてよいのでしょうか。面の上でも、$E_x$ は場所ごとに少しずつ違うはずです。],
    [そのとおり、面の上でも $E_x$ は少しずつ違います。右の面で確かめます。まず $z$ を止め、$y$ が面の真ん中から正の側と負の側に $s$ だけずれた2点を対にします。$y$ についての1次の近似では、$E_x$ のずれは $+(partial E_x \/ partial y) thin s$ と $-(partial E_x \/ partial y) thin s$ なので、対にすると打ち消し合い、$y$ が真ん中の点での値が残ります。その値どうしを、$z$ が正の側と負の側に $t$ だけずれた2点で対にすると、同じように打ち消し合い、面の真ん中の値が残ります。打ち消し合わずに残るのは、1次の近似で捨てた、ずれの幅の2乗くらいの分だけです。

    面を通る流束は「面の上で平均した $E_x$ $times$ 面積」です。箱の3辺がどれも同じくらいの長さ $L$ なら、平均した $E_x$ と真ん中の値の差は $L^2$ 程度なので、面積（$L^2$ くらい）をかけた流束の差は $L^4$ くらいです。ほかの面も同じです。$Delta V$（$L^3$ くらい）で割ると $L$ くらいになり、箱を小さくすると 0 に近づきます。だから「真ん中の値 $times$ 面積」で、正しい答えにたどり着けます。],
  )
]

#readeq[
  - #strong[意味]：$op("div") bold(E)$ は、点 $upright(P)$ のまわりで、単位体積あたりに外へ出ていく電場の正味の流束です。
  - #strong[符号]：正なら湧き出し、負なら吸い込み、0 なら入る量と出る量がつり合っています。
  - #strong[単位]：$bold(E)$ の単位が V/m なら、流束の単位は (V/m) $times$ m² = V·m です。それを体積 m³ で割るので、発散の単位は V/m² になります。$partial E_x \/ partial x$ の単位も (V/m)/m = V/m² で、ちゃんと一致します。
  - #strong[確かめ]：一様な場 $bold(E) = (E_0, 0, 0)$ では、どの偏微分も 0 なので $op("div") bold(E) = 0$ です。左の面から入った分が、そのまま右の面から出ていくからです。また、第2節の場 $(c x, 0, 0)$ では、発散は $partial (c x) \/ partial x = c$ です。第2節で立方体について求めた「正味の流束 $div$ 体積 $= c$」と一致します。
]

#let div-panel(f) = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.0)
  quiver(f, r: 1.0, n: 7, scale: 0.2)
  rect((0.17, 0.17), (0.83, 0.83), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
})

#zu("3.2", {
  set text(size: 9pt)
  grid(columns: 3, column-gutter: 7mm, row-gutter: 5pt, align: center,
    div-panel((x, y) => (1, 0)), div-panel((x, y) => (x, y)), div-panel((x, y) => (-y, x)),
    [(a) 一様な場], [(b) 放射状に広がる場], [(c) 回る場],
    [$bold(E) = (E_0, 0, 0)$], [$bold(E) = a(x, y, 0)$], [$bold(E) = a(-y, x, 0)$],
    text(weight: "bold")[$op("div") bold(E) = 0$],
    text(weight: "bold", fill: c.blue)[$op("div") bold(E) > 0$],
    text(weight: "bold")[$op("div") bold(E) = 0$],
  )
}, [第1節の図1.1と同じ形の3つの場（$E_0$ と $a$ は正の定数）と、小さな箱（破線）。箱から外へ出ていく量が、入ってくる量より多いのは (b) だけ。])

#misread[
  「場が強いところほど、発散も大きい」は誤りです。発散が見ているのは場の大きさではなく、場所による変化、それも「$E_x$ が $x$ 方向に」「$E_y$ が $y$ 方向に」「$E_z$ が $z$ 方向に」変わる分だけです。

  図3.2の (c) の場は、$z$ 軸から離れるほど強くなりますが、発散はどこでも 0 です。$E_x = -a y$ は $y$ が変わると変わりますが、$x$ が変わっても変わりません。

  $E_y = a x$ も、$x$ が変わると変わりますが、$y$ が変わっても変わりません。発散に入る $partial E_x \/ partial x$ と $partial E_y \/ partial y$ はどちらも 0 で、$E_z = 0$ なので $partial E_z \/ partial z$ も 0 です。だから、ぐるぐる回っていても発散は 0 です。
]

#analogy[
  水の流れで考えると、速度の場 $bold(v)$ の発散は「単位体積あたり、1秒間に湧き出す水の体積」になり、イメージしやすくなります。

  ただし、電場は何かが流れているわけではありません。このたとえが正しいのは「線の出入りを数える」ところまでで、「電場に乗って何かが運ばれている」と考えると誤りになります。
]

#summary[発散は「小さな箱から外へ出ていく正味の流束 $div$ 箱の体積」。\ 成分で書くと $partial E_x \/ partial x + partial E_y \/ partial y + partial E_z \/ partial z$ です。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  次の場の発散を求め、湧き出しや吸い込みがどこにあるか（どこにもないか）を、言葉で説明しなさい。$a$ は正の定数とします。
  #grid(columns: (1fr, 1fr), [(1)　$bold(E) = a(x, y, z)$], [(2)　$bold(E) = a(-y, x, 0)$])
  (2) では、発散が 0 になる理由を、小さな箱に入る量と出る量でも説明しなさい。
]

#exercise("s3.2", [3.2])[
  場 $bold(E) = b(x^2, 0, 0)$ を考えます。$b$ は正の定数です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　発散を求め、湧き出しのある場所と、吸い込みのある場所を答えなさい。],
    [(2)　点 $(1, 0, 0)$ を中心とする小さな箱（辺の長さ $Delta x$、$Delta y$、$Delta z$）について、ステップ2〜4の手順で、箱から外へ出ていく正味の流束 $Phi$ を求めなさい。],
    [(3)　(2) の $Phi$ を箱の体積 $Delta V = Delta x thin Delta y thin Delta z$ で割り、(1) の発散の $x = 1$ での値と比べなさい。],
  )
]

#deepdive[
  球対称な場や軸対称な場の発散は、この巻の第6節で、薄い殻の出入りを数えて求めます。一般の球座標・円筒座標での式は、第16巻第5節「曲線座標の発散」で導きます。

  いまは、デカルト座標 $(x, y, z)$ の式が使えれば十分です。図3.2(c) のように回っているだけの場の発散は 0 です。

  回り方を測る道具は、第16巻第2節「回転」で作ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([発散を「小さな箱から外へ出ていく正味の流束 $div$ 箱の体積」と、言葉で説明できる], [ステップ6と定義、確認問題3.2]),
  ([成分で書かれた場の発散を計算できる], [定義の囲み、確認問題3.1]),
  ([一様な場や回る場の発散が 0 になる理由を、箱の出入りで説明できる], [式を読む（確かめ）、よくある誤解、確認問題3.1]),
  ([発散の符号から、湧き出しと吸い込みの場所を言い分けられる], [式を読む（符号）・図3.2、確認問題3.2]),
)

#nextsec([第4節　ガウスの定理])[
  この節では、小さな箱1つから出ていく正味の流束を測りました。次の節では、箱をたくさん積み上げて大きな立体を作ります。

  隣り合う箱の境目では流束が打ち消し合い、いちばん外側の面の流束だけが残ります。これがガウスの定理で、「中の湧き出しの合計 $=$ 外の面から出ていく量」という関係です。
]
]
