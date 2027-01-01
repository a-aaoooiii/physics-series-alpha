#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 第1象限だけを使う図の座標軸。axes2 と同じ線で描き、左と下は短くして、長さ 1 の目盛りをつける
#let axes-q1(xmax: 2.4, ymax: 2.2, neg: 0.3) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-neg, 0), (xmax, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -neg), (0, ymax), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xmax + 0.06, 0), anchor: "west", text(size: 8pt, fill: c.sub)[実軸])
  content((0, ymax + 0.06), anchor: "south", text(size: 8pt, fill: c.sub)[虚軸])
  line((1, -0.06), (1, 0.06), stroke: st)
  line((-0.06, 1), (0.06, 1), stroke: st)
  content((1, -0.1), anchor: "north", text(size: 8pt, fill: c.sub)[$1$])
  content((-0.1, 1), anchor: "east", text(size: 8pt, fill: c.sub)[$1$])
}

#let fig11 = {
  let sum-panel = cetz.canvas(length: 1.2cm, {
    import cetz.draw: *
    axes-q1(xmax: 2.5, ymax: 2.0, neg: 0.25)
    let z1 = (1.6, 0.5)
    let z2 = (0.4, 1.3)
    let s = (2.0, 1.8)
    line(z1, s, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    line(z2, s, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    arr((0, 0), z1, color: c.blue, w: 1.2pt, s: 0.7)
    arr((0, 0), z2, color: c.orange, w: 1.2pt, s: 0.7)
    arr((0, 0), s, color: c.green, w: 1.4pt, s: 0.75)
    content((z1.at(0) + 0.08, z1.at(1) - 0.05), anchor: "north-west", lab(fill: c.blue)[$z_1$])
    content((z2.at(0) - 0.08, z2.at(1)), anchor: "east", lab(fill: c.orange)[$z_2$])
    content((s.at(0) + 0.06, s.at(1)), anchor: "west", lab(fill: c.green)[$z_1 + z_2$])
  })
  // 積：|z1| = 1.2、arg z1 = 50°、|z2| = 1.5、arg z2 = 20° → |z1 z2| = 1.8、arg = 70°
  // 2本の θ2 の弧（実軸から z2 まで：破線、z1 から z1 z2 まで：実線）は同じ半径で描き、同じ角だと見比べられるようにする
  let prod-panel = cetz.canvas(length: 1.2cm, {
    import cetz.draw: *
    axes-q1(xmax: 2.0, ymax: 2.0, neg: 0.25)
    let pol(r, t) = (r * calc.cos(t), r * calc.sin(t))
    let t1 = 50deg
    let t2 = 20deg
    arc((0, 0), start: 0deg, stop: t1, radius: 0.4, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt))
    arc((0, 0), start: 0deg, stop: t2, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
    arc((0, 0), start: t1, stop: t1 + t2, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
    arr((0, 0), pol(1.2, t1), color: c.blue, w: 1.2pt, s: 0.7)
    arr((0, 0), pol(1.5, t2), color: c.orange, w: 1.2pt, s: 0.7)
    arr((0, 0), pol(1.2 * 1.5, t1 + t2), color: c.green, w: 1.4pt, s: 0.75)
    content((pol(1.2, t1).at(0) + 0.07, pol(1.2, t1).at(1) + 0.02), anchor: "west", lab(fill: c.blue)[$z_1$])
    content((pol(1.5, t2).at(0) + 0.07, pol(1.5, t2).at(1)), anchor: "west", lab(fill: c.orange)[$z_2$])
    content((pol(1.8, t1 + t2).at(0) + 0.07, pol(1.8, t1 + t2).at(1) + 0.02), anchor: "west", lab(fill: c.green)[$z_1 z_2$])
    content(pol(0.81, 35deg), lab(size: 8pt, fill: c.blue)[$theta_1$])
    content(pol(1.19, 10deg), lab(size: 8pt, fill: c.orange)[$theta_2$])
    content(pol(1.10, 60deg), lab(size: 8pt, fill: c.orange)[$theta_2$])
  })
  grid(columns: 2, column-gutter: 14mm, row-gutter: 4pt, align: center + bottom,
    sum-panel, prod-panel,
    text(size: 9pt)[(a) 和は平行四辺形の対角線], text(size: 9pt)[(b) 積は、長さをかけて偏角を足す])
}

// 回る点：この瞬間の偏角 α − ωt を 135° にとって描く（実部は負）
#let fig12 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.5, pad: 0.2, xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: 1.2, stroke: (paint: c.line, thickness: 0.8pt))
  let t = 135deg
  let p = (1.2 * calc.cos(t), 1.2 * calc.sin(t))
  arc((0, 0), start: 0deg, stop: t, radius: 0.3, anchor: "origin", stroke: (paint: c.blue, thickness: 0.6pt))
  content((0.2, 0.3), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$alpha - omega t$])
  line((0, 0), (p.at(0), 0), stroke: (paint: c.orange, thickness: 2pt))
  line(p, (p.at(0), 0), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  circle((p.at(0), 0), radius: 0.05, fill: c.orange, stroke: none)
  content((p.at(0), -0.1), anchor: "north", lab(fill: c.orange)[実部])
  arr((0, 0), p, color: c.blue, w: 1.3pt, s: 0.7)
  content((p.at(0) / 2 - 0.06, p.at(1) / 2 - 0.06), anchor: "north-east", lab(fill: c.blue)[$|A|$])
  content((p.at(0) - 0.06, p.at(1) + 0.04), anchor: "south-east", lab(fill: c.blue)[$A upright(e)^(-upright(i) omega t)$])
  // 時計回り：この先、偏角が減っていく向き
  arc((0, 0), start: 125deg, stop: 100deg, radius: 1.42, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((0.12, 1.45), anchor: "west", lab(fill: c.red, size: 8pt)[角振動数 $omega$ で時計回り])
})

#opener(no: 1, title: [複素平面], subtitle: [足し算は平行移動、かけ算は回転と拡大])

#goals(time: [60〜80分],
  [複素数を平面の点（矢印）として表し、和・差・共役・積・商を図で読める],
  [極形式 $r upright(e)^(upright(i) theta)$ を使って、積が「長さ（絶対値）をかけて、偏角を足す」ことだと説明でき、$z^n = 1$ の解を単位円の上の点として求められる],
  [$upright(e)^(-upright(i) omega t)$ が複素平面を回る点であることを使って、振動の複素表示を図で読める],
)

#prereq[第2巻第6節「複素数と複素平面」、第2巻第7節「オイラーの公式」、第3巻第7節「複素数で解く振動」（3つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

複素数には、これまでに何度も助けられてきました。第3巻では、振動を $upright(e)^(-upright(i) omega t)$ で書くと、微分がかけ算に変わり、減衰振動や強制振動が代数の計算で解けました。第23巻の電磁波でも、同じ書き方を使いました。

この巻では、一歩進んで、複素数の関数を微分したり積分したりします。そこで見える性質は、とても強力です。

たとえば、実数だけで考えると手のつけようがない積分が、複素平面を回り道するだけで計算できてしまいます（第11節）。

振動の応答に「原因より前に結果が出ない」という性質がどう表れるかも、複素平面の上で見えてきます（第12節）。

その出発点は、第2巻で出会った複素平面を、もう1回ていねいに見直すことです。この節では、複素数の足し算とかけ算を、#strong[平面の上の動き]として読めるようにします。

#recall(src: [第2巻第6節・第2巻第7節・第3巻第7節])[
  - 複素数 $z = x + upright(i) y$（$x$、$y$ は実数、$upright(i)^2 = -1$）。$x$ を実部 $op("Re") z$、$y$ を虚部 $op("Im") z$ と呼びます。共役複素数は $overline(z) = x - upright(i) y$、絶対値は $|z| = sqrt(x^2 + y^2)$ です。
  - 複素平面：$z = x + upright(i) y$ を点 $(x, y)$ で表します。横軸が実軸、縦軸が虚軸です。
  - 極形式：$z = r (cos theta + upright(i) sin theta)$。$r = |z|$、$theta$ は偏角です。$z = 0$ だけは、偏角が決まりません。
  - オイラーの公式：$upright(e)^(upright(i) theta) = cos theta + upright(i) sin theta$。極形式は $z = r upright(e)^(upright(i) theta)$ とも書けます。
  - 振動の複素表示：$x(t) = op("Re")[A upright(e)^(-upright(i) omega t)]$。$A$ は複素数の振幅で、$A = |A| upright(e)^(upright(i) alpha)$ と書くと $x(t) = |A| cos(omega t - alpha)$ です。$|A|$ が振幅、$alpha$ が位相を表します。
]

#part[平面の点としての複素数]

第2巻で見たように、複素数 $z = x + upright(i) y$ は、複素平面の点 $(x, y)$ で表せます。原点から点 $z$ へ引いた矢印を思い浮かべると、複素数は2次元のベクトルのように見えます。

この見方で、計算の1つ1つを図として読んでいきます。

- #strong[和]：$z_1 + z_2$ は、実部どうし・虚部どうしを足したものなので、矢印の足し算そのものです。2つの矢印が作る平行四辺形の対角線になります（図1.1(a)）。見方を変えると、どの点にも同じ $z_2$ を足すことは、平面全体を矢印 $z_2$ の分だけずらす平行移動です。
- #strong[差]：$z_1 - z_2$ は、$z_2$ に足すと $z_1$ になる数です（$z_2 + (z_1 - z_2) = z_1$）。だから矢印 $z_1 - z_2$ は、点 $z_2$ から点 $z_1$ へ向かう矢印を、根元が原点に来るように平行移動したものです。その大きさ $|z_1 - z_2|$ は、2点のあいだの距離です。
- #strong[共役]：$overline(z) = x - upright(i) y$ は、点 $z$ を実軸で折り返した点です。

ここまでは平面のベクトルと同じです。複素数ならではの性質は、かけ算に現れます。

#part[かけ算は、回転と拡大]

#step(1, [極形式で2つの数をかける])[
  $z_1 = r_1 upright(e)^(upright(i) theta_1)$、$z_2 = r_2 upright(e)^(upright(i) theta_2)$ とします。指数法則 $upright(e)^(upright(i) a) upright(e)^(upright(i) b) = upright(e)^(upright(i)(a + b))$（第2巻第7節で、三角関数の加法定理と同じ内容だと確かめました）を使うと
  $ z_1 z_2 = r_1 r_2 thin upright(e)^(upright(i)(theta_1 + theta_2)) $
  です。
]

#step(2, [図で読む])[
  積の長さ（絶対値）は $r_1 r_2$、偏角は $theta_1 + theta_2$ です。長さをかけて、偏角を足すのです。$z_1$ に $z_2$ をかけることは、矢印 $z_1$ を角 $theta_2$ だけ回し、長さを $r_2$ 倍することです（図1.1(b)）。

  $r_2 < 1$ なら縮みますが、これも「拡大」と呼びます。
]

#zu("1.1", fig11, [和は平行四辺形の対角線です。目盛りの間隔は1です。(b) では積の長さは $1.2 times 1.5=1.8$ です。$z_1$ を $z_2$ の偏角 $theta_2$ だけ反時計回りに回すと、積の向きになります。])

いくつか、大切な例を見ます。

- $upright(i) = upright(e)^(upright(i) pi \/ 2)$ をかけると、長さはそのままで $90 degree$ 回ります。$upright(i)^2 = -1$ は、$90 degree$ 回転を2回すると $180 degree$ 回転、つまり向きが反対になる、という意味です。
- $upright(e)^(upright(i) alpha)$（$alpha$ は実数）をかけると、角 $alpha$ だけ回ります（長さは1倍）。
- 商は逆の操作です。$z_2 != 0$ なら $z_1 \/ z_2 = (r_1 \/ r_2) upright(e)^(upright(i)(theta_1 - theta_2))$ で、長さを割って、偏角を引きます（これに $z_2$ をかけると、ステップ1から $z_1$ に戻ります）。
- $n$ 乗（$n$ は正の整数）は、ステップ1をくり返し使って $z^n = r^n upright(e)^(upright(i) n theta)$ です。偏角が $n$ 倍になります。

#readeq[
  - #strong[意味]：複素数のかけ算は、「回転と拡大」をひとまとめにした操作です。
  - #strong[符号]：反時計回りが、偏角の正の向きです。$upright(e)^(-upright(i) alpha)$ をかけると、時計回りに $alpha$ だけ回ります。
  - #strong[単位]：物理で使うとき、たとえば $z_1$ が長さ（m）で $z_2$ が単位のない数なら、積も m です。偏角は角度（rad）なので、単位のない数どうしとして足せます。
  - #strong[確かめ]：$z_2 = 2$（偏角0）なら、積は回らずに長さが2倍になるだけです。$z_2 = -1 = upright(e)^(upright(i) pi)$ なら、$180 degree$ 回って反対向きになります。どちらも、ふつうのかけ算の感覚と合っています。
]

#stuck[
  #qa(
    [偏角は、$2 pi$ を足しても同じ点を表します。$theta$ と $theta + 2 pi$ のどちらを選べばよいのですか。],
    [どちらでもかまいません。かけ算で偏角を足すときも、$2 pi$ の整数倍のずれは同じ点を指すので、結果に影響しません。ただ、1つの複素数を極形式で書いて答えるときは、偏角を1つに決めたほうが、答え合わせがしやすくなります。そこでこの巻では、偏角を $-pi < theta <= pi$ の範囲から選ぶと約束します。入口テストでは $0 <= theta < 2 pi$ の範囲から選びました。どちらも「幅 $2 pi$ の範囲から1つ選ぶ」決め方で、違うのは範囲だけです。確認問題1.1(1) は、$-pi < theta <= pi$ の範囲で答えます。],
  )
]

#example("read-1",split:false,title: [1の3乗根])[
  $z^3 = 1$ を満たす $z$ をすべて求めます。$z = r upright(e)^(upright(i) theta)$ とおくと、$z^3 = r^3 upright(e)^(3 upright(i) theta)$ です。これが $1 = upright(e)^(upright(i) 0)$ と同じ点になる条件は2つです。

  まず、長さが等しいので $r^3 = 1$ です。次に、偏角は $2 pi$ の整数倍だけずれていてよいので、$3 theta = 2 pi k$（$k$ は整数）です。

  $r$ は0以上の実数なので、$r = 1$ です。$k = 0, 1, 2$ から、$theta = 0$、$2 pi \/ 3$、$4 pi \/ 3$ の3つが出ます。$k$ を3増やすと $theta$ に $2 pi$ が加わるだけなので、$k$ をほかの整数（負の数も）にしても、この3つのどれかと同じ点になります。
  $ z = 1, quad upright(e)^(2 pi upright(i) \/ 3) = -1/2 + (sqrt(3))/2 upright(i), quad upright(e)^(4 pi upright(i) \/ 3) = -1/2 - (sqrt(3))/2 upright(i) $
  3つの点の偏角は $0$、$2 pi \/ 3$、$4 pi \/ 3$ で、$2 pi \/ 3$（$120 degree$）ずつ等間隔に並びます。単位円を3等分する点なので、正三角形の頂点になります。

  同じように考えると、$z^n = 1$（$n$ は正の整数）の解は、次の $n$ 個です。
  $ z = upright(e)^(2 pi upright(i) k \/ n) quad (k = 0, 1, dots, n - 1) $
  単位円の上に $2 pi \/ n$ ずつ等間隔に並び、$n$ が3以上なら正 $n$ 角形の頂点になります。$n = 2$ なら $z = 1, -1$ で、$z^2 = 1$ の解 $plus.minus 1$ に戻ります。
]

#misread[
  「$|z_1 + z_2| = |z_1| + |z_2|$」は、一般には誤りです。和は矢印の足し算なので、等号になるのは、2つの矢印が同じ向きのとき（どちらかが0のときも）だけです。

  向きが違い、反対向きでもなければ、矢印 $z_1$ の先に矢印 $z_2$ の根元をつなぐと、矢印 $z_1 + z_2$ と合わせて三角形ができます。

  三角形の2辺の和は残りの1辺より長いので、$|z_1 + z_2| < |z_1| + |z_2|$ です。反対向きなら、和の長さは2つの長さの差 $abs(|z_1| - |z_2|)$ になり、やはり小さくなります。

  いっぽう積では、いつでも $|z_1 z_2| = |z_1| |z_2|$ が成り立ちます。
]

#part[回る矢印と振動]

振動の複素表示で使った $upright(e)^(-upright(i) omega t)$ を、複素平面の上で見てみます。$upright(e)^(-upright(i) omega t) = cos omega t - upright(i) sin omega t$ は、絶対値が1で、偏角が $-omega t$ の点です。

時間とともに偏角が減っていくので、この点は単位円の上を、角振動数 $omega$ で#strong[時計回り]に回ります。

$upright(e)^(-upright(i) omega t)$ に、複素数の振幅 $A = |A| upright(e)^(upright(i) alpha)$ をかけると
$ A upright(e)^(-upright(i) omega t) = |A| upright(e)^(upright(i)(alpha - omega t)) $
です。これは、半径 $|A|$ の円の上を、偏角 $alpha$ から出発して時計回りに回る点です。この $alpha$ を、振動の位相と呼びます。

その実部は、回る点を実軸に映した影で、$cos(-x) = cos x$ を使うと
$ op("Re")[A upright(e)^(-upright(i) omega t)] = |A| cos(alpha - omega t) = |A| cos(omega t - alpha) $
です（図1.2）。振動は「回る矢印の影」だと読めます。

#zu("1.2", fig12, [$A upright(e)^(-upright(i) omega t)$ は半径 $|A|$ の円を時計回りに進みます。時刻 $t$ での偏角は $alpha-omega t$ です。橙の太線は実部 $|A| cos(omega t-alpha)$ を示します。])

この見方を使うと、次の2つのことを矢印で読めます。

- #strong[同じ角振動数の振動の和]：$a cos omega t$（$a$ は実数）は、実軸の上の矢印 $a$ を回したときの影 $op("Re")[a upright(e)^(-upright(i) omega t)]$ です。$b sin omega t$（$b$ は実数）は、虚軸の上の矢印 $upright(i) b$ を回したときの影です（$op("Re")[upright(i) b (cos omega t - upright(i) sin omega t)] = b sin omega t$）。2本の矢印は同じ角振動数で一緒に回るので、2本を足した矢印 $a + upright(i) b$ も、長さを変えずに一緒に回ります。矢印を足すと実部どうしも足されるので、影の和は、足した矢印の影です。
  $ a cos omega t + b sin omega t = op("Re")[(a + upright(i) b) upright(e)^(-upright(i) omega t)] $
  和もまた同じ角振動数の振動で、振幅は矢印 $a + upright(i) b$ の長さ $sqrt(a^2 + b^2)$、位相はその偏角です。
- #strong[時間微分]：$upright(e)^(-upright(i) omega t)$ を $t$ で微分すると
  $ (dif)/(dif t) upright(e)^(-upright(i) omega t) = -upright(i) omega thin upright(e)^(-upright(i) omega t) $
  なので、微分は「$-upright(i) omega$ をかける」ことです。$-upright(i) omega = omega upright(e)^(-upright(i) pi \/ 2)$ なので、これは矢印を $90 degree$ 時計回りに回して $omega$ 倍することです。

  回る点の速度は位置の矢印に垂直で、速さは $omega |A|$（半径 $times$ 角振動数）です。どちらも、等速円運動（第4巻第4節）と同じです。

#summary[和は矢印の足し算、積は「長さをかけて、偏角を足す」回転と拡大です。\ $A upright(e)^(-upright(i) omega t)$ は時計回りに回る矢印で、実部（影）が振動です。]

#part[確認問題]

#exercise("s1.1", [1.1])[
  $z_1 = 1 + upright(i)$、$z_2 = sqrt(3) - upright(i)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z_1$、$z_2$ を極形式 $r upright(e)^(upright(i) theta)$ で表してください（$-pi < theta <= pi$）。],
    [(2)　$z_1 z_2$ と $z_1 \/ z_2$ を、極形式と $x + upright(i) y$ の形の両方で求め、絶対値が一致することを確かめてください。],
    [(3)　$z_1$、$z_2$、$z_1 z_2$、$z_1 - z_2$、$overline(z_1)$ を、複素平面に矢印で描いてください。$z_1 z_2$ の矢印は、$z_1$ の矢印をどちら向きに何度回し、何倍したものですか。図と (1) の極形式の両方から答えてください。],
  )
]

#exercise("s1.2", [1.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z^6 = 1$ を満たす $z$ をすべて求め、$x + upright(i) y$ の形で書いてください。複素平面に描くと、どんな図形の頂点に並びますか。],
    [(2)　(1) の6つの数を足すと0になることを、計算と、複素平面の矢印の図の両方で確かめてください。],
  )
]

#exercise("s1.3", [1.3])[
  角振動数は $omega>0$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$3 cos omega t + 4 sin omega t$ を $op("Re")[A upright(e)^(-upright(i) omega t)]$ の形に書き、振幅 $|A|$ と位相 $alpha$（$A = |A| upright(e)^(upright(i) alpha)$）を求めてください（$alpha$ は $cos alpha$ と $sin alpha$ の値で答えてよい）。],
    [(2)　(1) の振動を時間で微分したものを、$A$ に $-upright(i) omega$ をかけて求め、ふつうに微分した結果と一致することを確かめてください。],
    [(3)　$omega = 2$ として、$A$ と $-upright(i) omega A$ を同じ複素平面に矢印で描き、$-upright(i) omega A$ が、$A$ を時計回りに $90 degree$ 回して $omega$ 倍した矢印になっていることを、図で確かめてください。],
  )
]

#deepdive[
  この節では、答えを1つに書くために、偏角を $-pi < theta <= pi$ の範囲から選びました。この範囲から選んだ偏角を、第5節「べき級数と初等関数」で「偏角の主値」と名づけます。

  第2節で出会う $log z$ のように、1つの $z$ に値がいくつもある関数から、1つの値を選ぶときに使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([複素数の和・差・共役を、複素平面の矢印で説明できる], [平面の点としての複素数、図1.1(a)、確認問題1.1(3)]),
  ([積と商を極形式で計算し、積は「長さをかけて、偏角を足す」、商は「長さを割って、偏角を引く」と説明できる], [ステップ1・2、そのあとの大切な例（商）、確認問題1.1]),
  ([$z^n = 1$ の解を、単位円の上の点として求められる], [#study-ref("read-1")[解説例「1の3乗根」]、確認問題1.2]),
  ([$A upright(e)^(-upright(i) omega t)$ を回る矢印として読み、振幅・位相・時間微分を図で説明できる], [回る矢印と振動、確認問題1.3]),
)

#nextsec([第2節　複素関数])[
  この節では、1つ1つの複素数を、平面の点として見ました。次の節では、複素数を入れると複素数が出てくる関数を考えます。

  入力も出力も平面の点なので、関数は「平面を、別の平面へ写すはたらき」として描けます。$z^2$、$1 \/ z$、$upright(e)^z$ が平面をどう写すかを調べます。
]
]
