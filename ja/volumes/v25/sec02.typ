#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 座標軸。figs.typ の axes2 と同じ線・矢印・文字で、正の向きと負の向きの長さを別に決める。
// 図2.1・2.2 の曲線は上半分にしかないので、下半分の空きをなくすために使う。
#let axes-part(x0, x1, y0, y1, xl: [$x$], yl: [$y$]) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0, 0), (x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0), (0, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 + 0.06, 0), anchor: "west", text(size: 8pt, fill: c.sub, xl))
  content((0, y1 + 0.06), anchor: "south", text(size: 8pt, fill: c.sub, yl))
}
// 横軸・縦軸の目盛り（短い線と数字）。s は線の半分の長さ（図の単位）
#let tick-h(x, t, s: 0.05) = {
  import cetz.draw: *
  line((x, -s), (x, s), stroke: (paint: c.sub, thickness: 0.5pt))
  content((x, -s - 0.04), anchor: "north", lab(size: 8pt, t))
}
#let tick-v(y, t, s: 0.05) = {
  import cetz.draw: *
  line((-s, y), (s, y), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-s - 0.04, y), anchor: "east", lab(size: 8pt, t))
}

#let fig21 = {
  let zp = cetz.canvas(length: 1.45cm, {
    import cetz.draw: *
    axes-part(-0.25, 1.85, -0.25, 1.35, xl: [$x$], yl: [$y$])
    for a in (0.5, 1.0, 1.4) { line((a, 0), (a, 1.1), stroke: (paint: c.blue, thickness: 1pt)) }
    for b in (0.5, 1.0) { line((0, b), (1.6, b), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
    tick-h(1.0, [$1$], s: 0.04)
    tick-v(1.0, [$1$], s: 0.04)
  })
  let wp = cetz.canvas(length: 0.82cm, {
    import cetz.draw: *
    axes-part(-1.45, 2.75, -0.35, 3.55, xl: [$u$], yl: [$v$])
    for a in (0.5, 1.0, 1.4) {
      curve(y => (a * a - y * y, 2 * a * y), 0, 1.1, n: 60, stroke: (paint: c.blue, thickness: 1pt))
    }
    for b in (0.5, 1.0) {
      curve(x => (x * x - b * b, 2 * b * x), 0, 1.6, n: 60, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
    }
    tick-h(1.0, [$1$], s: 0.07)
    tick-h(-1.0, [$-1$], s: 0.07)
  })
  grid(columns: 2, column-gutter: 14mm, row-gutter: 4pt, align: center + horizon,
    zp, wp,
    text(size: 9pt)[$z$ 平面（第1象限の格子）], text(size: 9pt)[$w = z^2$ による像（上半分）])
}

#let fig22 = {
  let zp = cetz.canvas(length: 1.05cm, {
    import cetz.draw: *
    axes-part(-2.15, 1.05, -0.45, 1.95, xl: [$x$], yl: [$y$])
    for t in (0.0, 0.5, 1.0, 1.5) { line((-1.9, t), (0.7, t), stroke: (paint: c.orange, thickness: 1pt)) }
    for a in (-1.0, 0.0, 0.7) { line((a, -0.2), (a, 1.7), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed")) }
  })
  let wp = cetz.canvas(length: 1.05cm, {
    import cetz.draw: *
    axes-part(-0.6, 2.35, -0.6, 2.35, xl: [$u$], yl: [$v$])
    // 横線 x = −1.9〜0.7 の像：半径 e^(−1.9) から e^(0.7) までの半直線
    let r0 = calc.exp(-1.9)
    let r1 = calc.exp(0.7)
    for t in (0.0, 0.5, 1.0, 1.5) {
      line((r0 * calc.cos(t * 1rad), r0 * calc.sin(t * 1rad)), (r1 * calc.cos(t * 1rad), r1 * calc.sin(t * 1rad)), stroke: (paint: c.orange, thickness: 1pt))
    }
    // 縦線 y = −0.2〜1.7 の像：角 −0.2〜1.7 rad の円弧
    for a in (-1.0, 0.0, 0.7) {
      arc((0, 0), start: -0.2rad, stop: 1.7rad, radius: calc.exp(a), anchor: "origin", stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
    }
  })
  grid(columns: 2, column-gutter: 12mm, row-gutter: 4pt, align: center + horizon,
    zp, wp,
    text(size: 9pt)[$z$ 平面の横線（実線）と縦線（破線）], text(size: 9pt)[$w = upright(e)^z$ による像])
}

#opener(no: 2, title: [複素関数], subtitle: [平面から平面への写像として見る])

#goals(time: [70〜90分],
  [複素関数 $w = f(z)$ を、$z$ 平面から $w$ 平面への写像として描き、読める],
  [$a z + b$、$z^2$、$1 \/ z$、$upright(e)^z$ が平面をどう写すかを、直線や円の行き先で説明でき、複素数をかける写像を行列で書ける],
  [$sqrt(z)$ や $log z$ が1つの値に決まらない（#strong[多価]になる）理由を、原点のまわりを1周したときの偏角の変化から説明できる],
)

#prereq[第1節「複素平面」、第2巻第7節「複素指数関数」、第8巻第2節「線形変換」（3つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、1つ1つの複素数を、平面の点として見ました。この節では、複素数を入れると複素数が出てくる関数を考えます。

物理では、たとえば直角に折れた壁の隅を回る水の流れで役に立ちます。流れの道すじ（流線）は双曲線ですが、この節で見る複素関数 $z^2$ で写すと、まっすぐな線に変わります。

曲がった流れの問題を、まっすぐな流れの問題に写して解けるのです（第13節）。

ただし、複素関数はグラフに描けません。実数の関数 $y = f(x)$ は、入力も出力も1つの実数なので、平面にグラフを描けました。

複素関数 $w = f(z)$ では、入力 $z$ も出力 $w$ も平面の点なので、グラフには4次元が必要です。

そこで見方を変えます。#strong[$z$ 平面の点や線が、$w$ 平面のどこへ写るか]を描くのです。

第8巻では、行列を「平面のベクトルを動かす操作」として見ました。複素関数は、平面全体を動かす、もっと自由な（曲がった）操作です。

#recall(src: [第1節・第2巻第7節・第8巻第2節])[
  - 複素数のかけ算は回転と拡大です。$a = abs(a) upright(e)^(upright(i) alpha)$ をかけると、角 $alpha$ だけ回って $abs(a)$ 倍になります。
  - 複素指数関数：$z = x + upright(i) y$ に対して $upright(e)^z = upright(e)^x (cos y + upright(i) sin y)$ でした。
  - 線形変換：平面のベクトル $(x, y)$ に行列をかける操作です。角 $alpha$ の回転の行列は、次のとおりでした。
    $ mat(cos alpha, -sin alpha; sin alpha, cos alpha) $
]

#part[複素関数を写像として描く]

$z = x + upright(i) y$ に、複素数 $w = f(z)$ を1つずつ対応させる関数を#strong[複素関数]（complex function）と呼びます。

$w$ の実部と虚部を $u$、$v$ と書くと、それぞれは $x$ と $y$ の関数です。
$ f(z) = u(x, y) + upright(i) v(x, y) $
たとえば $f(z) = z^2$ では、$(x + upright(i) y)^2 = x^2 - y^2 + 2 upright(i) x y$ なので、$u = x^2 - y^2$、$v = 2 x y$ です。複素関数は、2つの変数をもつ2つの実関数を、ひとまとめにしたものです。

$v = 2 x y$ なので、$x y$ の値が一定の双曲線は、$v$ の値が一定の横の直線に写ります（「なぜこれが必要？」の流線です）。

#definition(title: [定義　写像と像])[
  複素関数 $w = f(z)$ を、#strong[$z$ 平面の点を $w$ 平面の点へ写すはたらき]として見るとき、これを#strong[写像]（mapping）と呼びます。

  点 $z$ が写った先の点 $f(z)$ を、$z$ の#strong[像]（image）と呼びます。線や図形の像は、その上の点の像をすべて集めたものです。
]

図には、$z$ 平面の直線や円の像が、$w$ 平面のどんな線になるかを描きます。「直線の像が円になる」と言うには、直線の上の点の像がどれも円の上にあることと、逆に、円のどの点も直線の上のどこかの点の像であることの、両方を確かめます。

#part[1次関数：回転・拡大・平行移動]

$w = a z + b$（$a = abs(a) upright(e)^(upright(i) alpha)$ は0でない複素数、$b$ は複素数の定数）は、$z$ を角 $alpha$ だけ回して $abs(a)$ 倍し、$b$ だけ平行移動する写像です。

図形は形を変えず、大きさと向きと位置だけが変わります。

平行移動の $b$ は、最後に足すだけです。そこで、$b$ を除いた $w = a z$ を行列で書いてみます。$a = p + upright(i) q$（$p$、$q$ は実数）とすると、$a z = (p x - q y) + upright(i)(q x + p y)$ なので、$u = p x - q y$、$v = q x + p y$ です。行列で書くと、次のようになります。
$ mat(u; v) = mat(p, -q; q, p) mat(x; y) $
$b = b_1 + upright(i) b_2$ も入れると、$u$ には $b_1$ が、$v$ には $b_2$ が足されます。

この行列は、思い出そうの回転の行列とつながっています。オイラーの公式から $a = abs(a)(cos alpha + upright(i) sin alpha)$ なので、$p = abs(a) cos alpha$、$q = abs(a) sin alpha$ です。だから、行列は次のように分けられます。
$ mat(p, -q; q, p) = abs(a) mat(cos alpha, -sin alpha; sin alpha, cos alpha) $
右辺は、角 $alpha$ の回転の行列の $abs(a)$ 倍です。つまり、「角 $alpha$ の回転」と「$abs(a)$ 倍の拡大」を続けたものです。

平面の線形変換のうち、複素数のかけ算で表せるのは、この「回転と拡大」の形の行列だけです。この形の行列は、左上と右下が同じ数で、右上と左下は符号だけが反対の数です。

たとえば、$x$ 方向だけを2倍に引き伸ばす変換の行列は、左上が2、右下が1、ほかが0です。左上と右下が違うので、どんな複素数のかけ算でも表せません。この違いが、第3節の大切な条件につながります。

#part[$z^2$：偏角を2倍にする]

極形式で $z = r upright(e)^(upright(i) theta)$ とすると、$z^2 = r^2 upright(e)^(upright(i) 2 theta)$ です。#strong[原点からの距離は2乗に、偏角は2倍になります]。

第1象限（$0 <= theta <= pi \/ 2$）は、上半分の平面（$0 <= theta <= pi$）に広がります。

格子の行き先を見ます（図2.1）。
- 縦の直線 $x = a$（$a$ は0でない実数）の上の点 $a + upright(i) y$ は、$u = a^2 - y^2$、$v = 2 a y$ に写ります。2つ目の式から $y = v \/ (2 a)$ として、1つ目に入れて $y$ を消すと、左に開いた放物線になります。
  $ u = a^2 - v^2/(4 a^2) $
- 横の直線 $y = b$（$b$ は0でない実数）の上の点 $x + upright(i) b$ は、$u = x^2 - b^2$、$v = 2 b x$ に写ります。同じように $x = v \/ (2 b)$ を入れて $x$ を消すと、右に開いた放物線になります。
  $ u = v^2/(4 b^2) - b^2 $

#zu("2.1", fig21, [$w=z^2$ で縦線は左に開く放物線に、横線は右に開く放物線に写ります。図の交点では直角が保たれます。$x=1$ と $y=1$ の像の頂点は順に $u=1$ と $u=-1$ です。])

図2.1を見ると、$z$ 平面で直角に交わっていた縦線と横線が、写ったあとの放物線どうしでも直角に交わっています。写像で形は大きくゆがむのに、原点以外で交わる線どうしの角は保たれています。

原点だけは別です。原点から出る2本の半直線のなす角は、2本の偏角の差です。偏角が2倍になると、この角も2倍になります。

たとえば、第1象限の縁の正の $x$ 軸と正の $y$ 軸は、原点で直角に交わります。その像の正の実軸と負の実軸は $180 degree$ をなし、第1象限は上半分の平面に広がりました。

原点以外で角が保たれる理由は第3節で、その使い道は第13節で見ます。

#part[$1 \/ z$：距離を逆数に、偏角の符号を反対に]

$z = r upright(e)^(upright(i) theta)$ なら、$1 \/ z = (1 \/ r) upright(e)^(-upright(i) theta)$ です。原点からの距離が逆数になり、偏角は符号が反対になります。単位円（$r = 1$）の上の点は単位円の上に写り、単位円の内側は外側へ、外側は内側へ写ります。

原点そのものは、どこにも写りません（$1 \/ 0$ は定義されない）。

小さな図形の向きも見ておきます。距離が逆数になるので原点から遠ざかる向きは近づく向きに変わり、偏角の符号も変わるので反時計回りの向きは時計回りの向きになります。

2つの向きが両方とも反対になるのは $180 degree$ 回したのと同じなので、図形は裏返りません（偏角の符号だけを変える共役 $overline(z)$ では、裏返ります）。

原点を通らない直線は、原点を通る円から原点を除いたものに写ります。確認問題2.2で、1本の直線について確かめます。

#part[$upright(e)^z$：横の帯を、原点を除いた平面へ]

$z = x + upright(i) y$ のとき、思い出そうの複素指数関数の式は、次のようにも書けます。
$ upright(e)^z = upright(e)^x (cos y + upright(i) sin y) = upright(e)^x upright(e)^(upright(i) y) $
2つ目の等号では、オイラーの公式で $cos y + upright(i) sin y$ を $upright(e)^(upright(i) y)$ に書きかえました。$w = upright(e)^z$ の絶対値は $upright(e)^x$、偏角は $y$ です（図2.2）。
- $y$ が一定の横の直線は、偏角 $y$ の向きに原点から出る半直線（原点は含みません）に写ります。
- $x$ が一定の縦の直線は、半径 $upright(e)^x$ の円に写ります。
- $y$ を $2 pi$ 増やしても、偏角がちょうど1周分変わるだけで同じ点に写るので、$upright(e)^(z + 2 pi upright(i)) = upright(e)^z$ です。指数関数は、虚軸の方向に周期 $2 pi upright(i)$ をもちます。
- だから、高さ $2 pi$ の横の帯 $-pi < y <= pi$ だけで、原点を除いた $w$ 平面全体に写ります（下の「手が止まりやすいところ」）。

#readeq[
  - #strong[意味]：$upright(e)^z$ の絶対値は実部 $x$ だけで、偏角は虚部 $y$ だけで決まります。実部が「大きさ」を、虚部が「向き」を受け持ちます。
  - #strong[符号]：$x < 0$ なら $upright(e)^x < 1$ なので、左半分の平面は単位円の内側へ、右半分は外側へ写ります。
  - #strong[単位]：指数の肩に乗る $z$ は、単位のない数でなければなりません。振動の $upright(e)^(-upright(i) omega t)$ で $omega t$ が単位のない角度だったのと同じです。
  - #strong[確かめ]：$x = 0$ なら $upright(e)^(upright(i) y) = cos y + upright(i) sin y$ で、オイラーの公式に戻ります。$y = 0$ なら実数の指数関数 $upright(e)^x$ に戻ります。
]

#zu("2.2", fig22, [$w=upright(e)^z$ で横線は原点を除く半直線に、縦線は原点を中心とする円に写ります。$x=0$ の像は単位円、$y=0$ の像は正の実軸です。])

#stuck[
  #qa(
    [$upright(e)^z$ が0になる $z$ は、ありませんか。],
    [ありません。$abs(upright(e)^z) = upright(e)^x$ で、実数の指数関数 $upright(e)^x$ はいつも正だからです。逆に、0でない $w$ には、$upright(e)^x = abs(w)$ となる実数 $x$ と、$-pi < y <= pi$ の範囲の $w$ の偏角 $y$ が1つずつ決まります。だから帯 $-pi < y <= pi$ は、原点を除いた $w$ 平面へ、ちょうど1回ずつ写ります。],
  )
]

#part[多価関数：1周すると値が変わる]

$w^2 = z$ を満たす $w$、つまり $sqrt(z)$ を考えます。$z = r upright(e)^(upright(i) theta)$ なら、$w = sqrt(r) thin upright(e)^(upright(i) theta \/ 2)$ は確かに $w^2 = z$ を満たします（$sqrt(r)$ は、正の数 $r$ の正の平方根です）。

ここで、点 $z$ を、原点を中心とする円の上で反時計回りに1周させます。そのあいだ $w$ は、とびがないように（連続に）変えながら追いかけることにします。

途中で $theta$ を最初の値に戻すと、$z$ は動かなくても、そこで $w$ がとんでしまうので、戻しません。

$z$ が原点のまわりを反時計回りに1周すると、偏角 $theta$ は $2 pi$ だけ進みます。$w$ の偏角はその半分の $pi$ だけ進むので、$w$ は出発点の反対側に移り、値はもとの $-1$ 倍になります。

もう1周すると、もとの $w$ に戻ります。同じ $z$ に対して $w$ の値が2つあり、どちらになるかは、それまでに原点のまわりを何周したかで決まります。

#definition(title: [定義　多価関数])[
  1つの $z$ に対して2つ以上の値をとるものを#strong[多価関数]（multivalued function）と呼びます。

  値が1つに決まる、ふつうの意味の関数ではありませんが、慣習でこう呼びます。区別したいときは、値が1つに決まるふつうの関数を#strong[1価関数]（single-valued function）と呼びます。
]

$sqrt(z)$ の値が入れかわったのは、$z$ が原点のまわりを回ったからです。原点を囲まない円を1周するなら、$theta$ はもとの値に戻るので、$w$ ももとに戻ります。

原点のように、そのまわりを1周すると値が入れかわる点を#strong[分岐点]（branch point）と呼びます。

$upright(e)^w = z$ を満たす $w$、つまり $log z$ も多価です。$z = r upright(e)^(upright(i) theta)$（$z != 0$ なので $r > 0$）とすると、$w = ln r + upright(i) theta$（$ln$ は実数の自然対数）は、思い出そうの複素指数関数の式から $upright(e)^w = r upright(e)^(upright(i) theta) = z$ を満たします。

ところが $theta$ の代わりに $theta + 2 pi n$（$n$ は整数）を使っても同じ $z$ になるので、$log z$ には、次の無限に多くの値があります。
$ log z = ln abs(z) + upright(i)(theta + 2 pi n) $
$upright(e)^w$ は0にならないので（「手が止まりやすいところ」）、$log 0$ はありません。

$z$ を原点のまわりに反時計回りに1周させて、$w = ln r + upright(i) theta$ を連続に追いかけると、$theta$ が $2 pi$ だけ進むので、もとの $log z$ に $2 pi upright(i)$ が加わります。

$sqrt(z)$ と違って、何周しても、もとの値には戻りません。$log z$ でも、原点が分岐点です。値を1つ選んで1価関数にする方法は、第5節で扱います。

#readeq[
  - #strong[意味]：値どうしは $2 pi upright(i)$ の整数倍だけ違い、実部 $ln abs(z)$（大きさの対数）はどの値でも同じです。
  - #strong[符号]：反時計回りに1周すると虚部の変化は $2 pi$、時計回りなら $-2 pi$ です。
  - #strong[単位]：$upright(e)^w = z$ の $w$ も $z$ も単位のない数なので、$log z$ の中身にも値にも単位はありません。
  - #strong[確かめ]：$z$ が正の実数 $r$（$theta = 0$）なら、$n = 0$ の値は実数の $ln r$ に戻ります。$log 1 = 2 pi n upright(i)$ の $n = 0$ の値は、$ln 1 = 0$ です。
]

#misread[
  「$sqrt(z^2) = z$」は、複素数では正しいとは限りません。たとえば $z = -1$ なら $z^2 = 1$ で、$sqrt(1)$ として $1$ を選べば $-1$ に戻りません。

  多価関数では、どの値を選ぶかを決めておかないと、式の意味が決まりません。実数の $sqrt(x^2) = abs(x)$ でも、すでに同じことが起きていました。
]

#summary[複素関数は、平面を平面へ写すはたらきとして描きます。\ $sqrt(z)$ や $log z$ は、原点を1周すると値が変わる多価関数です。]

#exercise("E2-0", [半周した点の平方根],kind:[例題])[
円 $|z|=9$ の上を $z=-9$ から反時計回りに半周します。$w^2=z$ を満たす $w$ を $3 upright(i)$ から連続に追うと、途中で $z=-9 upright(i)$ を通るときと、終点での $w$ はそれぞれいくつですか。$w$ が描く弧の長さも求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  $w = z^2$ について答えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点で直角に交わる2本の直線 $y = x$ と $y = -x$ の像を求め、$w$ 平面に描いてください。2本の像は、原点でどんな角をなしますか。],
    [(2)　円 $abs(z) = 2$ の像を答えてください。$z$ が円を反時計回りに1周するあいだに、$w$ は像の上を何周しますか。],
  )
]

#exercise("s2.2", [2.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$w = (1 + upright(i)) z + 2$ は、$z$ を何度回して何倍し、どれだけ平行移動する写像ですか。また、平行移動を除いた $w = (1 + upright(i)) z$ を、行列で書いてください。],
    [(2)　$w = 1 \/ z$ による直線 $op("Re") z = 1$（$z = 1 + upright(i) y$）の像が、円 $abs(w - 1 \/ 2) = 1 \/ 2$ から原点を除いたものになることを確かめてください。像の点が円の上にあることと、円の上の原点以外の点がすべて像になることの両方を示し、原点が像に入らない理由も書いてください。],
  )
]

#exercise("s2.3", [2.3])[
  $w = upright(e)^z$ について答えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　直線 $y = pi \/ 2$ の像を求め、$w$ 平面に描いてください。],
    [(2)　$upright(e)^z = -1$ を満たす $z$ をすべて求めてください。],
  )
]

#exercise("s2.4", [2.4])[
  $z$ を、円 $abs(z) = 4$ の上で、$z = 4$ から反時計回りに1周させます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$sqrt(z)$ の値を、$w = 2$ から出発して連続に追いかけます。$z = 4 upright(i)$、$-4$、$-4 upright(i)$ を通るときと、1周して $z = 4$ に戻ったときの $w$ を求めてください。],
    [(2)　同じ1周で、$log z$ を $ln 4$ から出発して連続に追いかけると、1周後の値はいくつになりますか。],
    [(3)　(1)(2) の結果から、$sqrt(z)$ と $log z$ が多価になる理由を、言葉で説明してください。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([複素関数を $u + upright(i) v$ に分け、写像として図に描ける], [複素関数を写像として描く、確認問題2.1(1)・2.3(1)]),
  ([$a z + b$ が回転・拡大・平行移動であることを説明でき、$a$ をかける写像を行列で書いて、それが「回転と拡大」の形に限られることを言える], [1~次関数、確認問題2.2(1)]),
  ([$z^2$、$1 \/ z$、$upright(e)^z$ による直線や円の像を求め、像に入らない点があれば、それも言える], [図2.1・2.2、確認問題2.1〜2.3]),
  ([$sqrt(z)$ と $log z$ が多価になる理由を、原点のまわりの1周で説明できる], [多価関数、確認問題2.4]),
)

#nextsec([第3節　正則関数])[
  図2.1の $z^2$ による写像は、形を大きくゆがめるのに、原点以外では線の交わる角を保っていました。

  原点以外の点のすぐ近くでは、$z^2$ のはたらきが1次関数と同じ「回転と拡大」だからです。次の節では、「複素数で微分できる」ことを定義し、それが「すぐ近くでは回転と拡大」と同じであることを見ます。
]
]
