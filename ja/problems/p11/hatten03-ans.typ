#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：一様な球の F(s)（奇関数にのばした形）。|s| < b で A s、外で0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.35
  let sy = 1.0
  line((-2.9 * sx, 0), (3.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$F(s)$])
  line((0, 0), (sx, sy), (sx, 0), (2.8 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, 0), (-sx, -sy), (-sx, 0), (-2.8 * sx, 0), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  content((sx + 0.05, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$b$])
  content((-sx - 0.05, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[$-b$])
  line((0, sy), (sx, sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$A b$])
  content((1.15 * sx, 0.62 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[はじめの $r u$])
  content((-1.15 * sx, -0.62 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[逆さの鏡の山])
})

// 図2：r = 4b での u(t)。3b/v に A/8、直線で下がって 5b/v に −A/8
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.15
  let sy = 0.95
  line((-0.2, 0), (6.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.7 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$u(4 b, t)$])
  line((3 * sx, 0), (3 * sx, sy), (4 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((5 * sx, 0), (5 * sx, -sy), (4 * sx, 0), close: true, fill: c.red-l, stroke: none)
  line((0, 0), (3 * sx, 0), (3 * sx, sy), (5 * sx, -sy), (5 * sx, 0), (6.4 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  for (k, tx, an) in ((3, [$3 b \/ v$], "north"), (4, [$4 b \/ v$], "north-east"), (5, [$5 b \/ v$], "south")) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, if an == "south" { 0.12 } else { -0.12 }), anchor: an, lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((1, [$A \/ 8$]), (-1, [$-A \/ 8$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
    line((0.06, k * sy), ((4 - k) * sx, k * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  content((3.75 * sx, 0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[押し])
  content((4.3 * sx, -0.8 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[引き])
})

// 図3：u0 = A(1 − r²/b²)。球の中心 A(1 − 3v²t²/b²)（青）と、弦の x = 0 の A(1 − v²t²/b²)（橙の破線）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 4.2
  let sy = 0.85
  line((-0.2, 0), (1.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.25 * sy), (0, 1.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.45 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.4 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  curve(t => (t * sx, (1 - t * t) * sy), 0, 1, n: 100, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(t => (t * sx, (1 - 3 * t * t) * sy), 0, 1, n: 100, stroke: (paint: c.blue, thickness: 1.4pt))
  line((sx, -2 * sy), (sx, 0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((sx, 0), (1.35 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  circle((sx, -2 * sy), radius: 0.055, fill: white, stroke: (paint: c.blue, thickness: 0.9pt))
  content((sx + 0.02, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$b \/ v$])
  for (k, tx) in ((1, [$A$]), (-2, [$-2 A$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  content((0.6 * sx, 0.72 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[長い弦の $x = 0$])
  content((0.72 * sx, -0.95 * sy), anchor: "north-east", lab(size: 8pt, fill: c.blue)[球の中心])
})

#solution([3], level: "hatten", title: [はじける球], aim: [$r u$ という置きかえで、球の波を「片方の端を固定した弦」に直し、反射と鏡の山で最後まで解くこと。$r$ で割るために中心で何が起こるかを、微分の定義を使って読むこと。], fuda: "11-3, 11-8, 11-10, 1-2", back: [第10節の球面波、第3節の「はじめの形から、のちの形を求める」式、第8節の固定端の反射と鏡の山、第1巻第2節の微分の定義])[
  #plan[
    与えられた式は、$r u$ を弦のずれと見れば、弦の波動方程式です。違うのは、$r$ が0以上しかないことです。中心で $u$ が有限なら $r u$ は $r = 0$ で0なので、中心は「固定端」になります。固定端は、逆さの鏡の山を向こう側に置くと、端のない弦の問題に直せます。

    (2) は、$F$ の0でない部分が $r = 4 b$ をいつ通るかを調べます。(3) の中心の値は、$r$ を0に近づけると $0 \/ 0$ の形になりますが、そのまま微分の定義の形になっています。
  ]
  #solve[
    #strong[(1)]　$y(r, t) = r u(r, t)$ とおき、$y$ を、$r >= 0$ にのびた弦のずれだと思います。弦の問題と同じ条件がそろっているかを、1つずつ確かめます。

    - 方程式：$r > 0$ で $partial^2 y \/ partial t^2 = v^2 partial^2 y \/ partial r^2$ です。弦の波動方程式と同じです。
    - 端の条件：$u$ は中心でも有限なので、$r -> 0$ で $y = r u -> 0$ です。どの時刻でも $y(0, t) = 0$ で、これは固定端の条件です。
    - はじめの条件：$y(r, 0) = r u_0(r)$ で、$partial y \/ partial t = r partial u \/ partial t = 0$ です。形 $r u_0(r)$ にして、静かにはなした弦と同じです。

    端のない弦を、形 $y_0(r)$ から静かにはなすと、ずれは $[y_0(r - v t) + y_0(r + v t)] \/ 2$ です。半分ずつが左右へ進みます。端のある弦では、$r - v t < 0$ のときに $y_0$ の値が決まっていません。

    そこで、端の向こう側（$r < 0$）に、上下も左右も逆にした鏡の山を置き、はじめの形を奇関数にのばします。それが $F$ です。のばした弦を静かにはなしたときのずれ
    $ y(r, t) = (F(r - v t) + F(r + v t)) / 2 $
    は、波動方程式を満たします。$r >= 0$ の部分は、はじめの形 $r u_0$ にも合っています。端 $r = 0$ では $F(-v t) + F(v t) = 0$ なので、固定端の条件も、いつも満たしています。$y = r u$ だったので、$r$ で割れば求める答えになります。
    $ u(r, t) = (F(r - v t) + F(r + v t)) / (2 r) $

    #kotae[$r u$ は、$r = 0$ でいつも0（固定端）、はじめの形 $r u_0(r)$、はじめの速度0の弦と同じ。$u(r, t) = [F(r - v t) + F(r + v t)] \/ (2 r)$。]

    #strong[(2)]　$0 <= s < b$ で $F(s) = A s$、奇関数なので $-b < s < 0$ でも $F(s) = -A abs(s) = A s$ です。$abs(s) > b$ では0です（図1）。

    #zu([1], fig1, [一様な球の $F(s)$。右側（青）がはじめの $r u$、左側（赤の破線）が、端の向こうに置いた逆さの鏡の山。この形の半分ずつが、左右へ速さ $v$ で進む。])

    $r = 4 b$ では、$r + v t >= 4 b$ なので $F(r + v t) = 0$ です。残るのは、右へ進む $F(4 b - v t)$ だけです。これが0でないのは $-b < 4 b - v t < b$、つまり $3 b \/ v < t < 5 b \/ v$ のときで、そのあいだは
    $ u(4 b, t) = (A (4 b - v t)) / (8 b) $
    です。$t = 3 b \/ v$ に $A b \/ (8 b) = +A \/ 8$ で急に始まり、直線で下がって、$t = 4 b \/ v$ で0、$t = 5 b \/ v$ の直前に $-A \/ 8$ になり、そのあとは0です（図2）。

    #zu([2], fig2, [$r = 4 b$ での圧力の変化。前半は「押し」（$u > 0$）、後半は「引き」（$u < 0$）。2つの三角の面積は等しい。])

    前半の「押し」は、球の中から直接外へ向かった部分です。後半の「引き」は、はじめに中心へ向かい、中心ではね返って上下が逆になった部分です。

    続く時間は $2 b \/ v = 0.30 \/ 340 approx 8.8 times 10^(-4)$~s で、0.88 ms です。

    #strong[どんな $u_0 (r)$ でも成り立つこと]。球の外の点（$r > b$）では、いつも $r + v t > b$ なので、$F(r + v t) = 0$ です。$s = r - v t$ とおくと $dif t = -(1 \/ v) dif s$ で、$t = 0$ は $s = r$、$t -> infinity$ は $s -> -infinity$ にあたるので
    $ integral_0^infinity u dif t = 1 / (2 r) integral_0^infinity F(r - v t) dif t = 1 / (2 r v) integral_(-infinity)^r F(s) dif s $
    です。$F$ が0でないのは $-b < s < b$ だけで、この範囲は積分の区間にすべて入っています。$F$ は奇関数なので、$s > 0$ の分と $s < 0$ の分が打ち消し合い、積分は0です。球の外のどの点でも、「押し」と「引き」は、時間について足すと、ちょうどつり合います。

    #kotae[$3 b \/ v < t < 5 b \/ v$ で $u = A (4 b - v t) \/ (8 b)$、ほかの時刻は0。続く時間は 0.88 ms。$F$ が奇関数なので、球の外ではいつも $integral_0^infinity u dif t = 0$。]

    #strong[(3)]　$F$ は奇関数なので、$F(r - v t) = -F(v t - r)$ です。これを (1) の答えに入れると
    $ u(r, t) = (F(v t + r) - F(v t - r)) / (2 r) $
    です。これは、$s = v t$ をまん中にして、幅 $2 r$ だけ離れた2点での $F$ の差を、その幅で割ったものです。$r -> 0$ とすると、微分の定義から
    $ u(0, t) = F'(v t) $
    です。中心の値は、$F$ のグラフの傾きで決まります。

    いまの $u_0$ では、$0 <= s <= b$ で $F(s) = A (s - s^3 \/ b^2)$ です。微分すると $F'(s) = A (1 - 3 s^2 \/ b^2)$ なので、中心の値は、$0 <= t < b \/ v$ のあいだ
    $ u(0, t) = A (1 - (3 v^2 t^2) / b^2) $
    です（図3）。$A$ から始まり、$t = b \/ (sqrt(3) v)$ で0になり、$t$ が $b \/ v$ に近づくと $-2 A$ に近づきます。$t > b \/ v$ では $F = 0$ なので0です。

    #zu([3], fig3, [$u_0 = A (1 - r^2 \/ b^2)$ のときの球の中心の値（青）と、同じ形の長い弦の $x = 0$ のずれ（橙の破線）。中心の値だけが負になり、はじめの2倍の大きさの「引き」で終わる。])

    #strong[端での反射]。中心の近くでは、$r u$ は、外から着いたばかりの $F(v t + r) \/ 2$ と、少し先に着いて逆さにはね返った $-F(v t - r) \/ 2$ の和です。$F(s)$ は $s = b \/ sqrt(3)$ で最大で、その先では $s$ とともに小さくなります。$v t > b \/ sqrt(3)$ では、あとから着く分のほうが、先に着いて逆さになった分より小さいので、和は負になります。

    #strong[中心へ集まること]。$r u$ の差は、中心の近くでは小さい値です。けれども、波は小さな球面へ集まってくるので、$u$ は、それを小さな $r$ で割った値になります。そのため、中心でも0にならずに残ります。$F(s) = s u_0(s)$ を積の微分で微分すると、その大きさが見えます。
    $ u(0, t) = F'(v t) = u_0(v t) + v t dot u'_0 (v t) $
    （$u'_0$ は $u_0$ を $r$ で微分した関数です）。2つ目の項は、外へ向かって圧力が下がる傾き（負）に、波が集まってきた距離 $v t$ をかけたものです。遠くから集まってくるほど傾きにかかる係数が大きくなり、$v t -> b$ では、1つ目が0、2つ目が $b times (-2 A \/ b) = -2 A$ になります。

    #strong[弦と比べる]。両側に長い弦では、$x = 0$ のずれは
    $ (u_0(-v t) + u_0(v t)) / 2 = u_0(v t) = A (1 - (v^2 t^2) / b^2) $
    です。これは、球の中心の式の1つ目の項だけにあたります。弦には、はね返る端も、1点へ集まることもありません。2つの正の山が通りすぎるだけなので、$A$ から0まで下がって終わり、負にはなりません。

    #kotae[$u(0, t) = A (1 - 3 v^2 t^2 \/ b^2)$ で、$t -> b \/ v$ の直前に $-2 A$。中心で逆さにはね返った分が、あとから着く分より大きくなり、その差が、中心へ集まることで大きくなる。長い弦の $x = 0$ は $A (1 - v^2 t^2 \/ b^2)$ で、負にならない。]
  ]
  #verify(
    unit: [$F(s) = s u_0$ は（長さ）×（圧力）なので、$F \/ (2 r)$ も $F'$ も圧力の単位になります。$2 b \/ v$ は m ÷ (m/s) $=$ s です。],
    limit: [$t = 0$ とすると $u(r, 0) = F(r) \/ r = u_0(r)$ で、はじめの形に戻ります。$r$ を大きくすると、球の外での $u$ の大きさは $A b \/ (2 r)$ 以下で、球面波の $1 \/ r$ の小さくなり方になります。],
    number: [中心でも、時間の積分は0になります。(3) の答えでは
      $ integral_0^(b \/ v) A (1 - (3 v^2 t^2) / b^2) dif t = A b / v - A b / v = 0 $
      です。1つ目が $A$ の分、2つ目が $3 v^2 t^2 \/ b^2$ の分で、球の外の点と同じように、押しと引きがつり合います。],
  )
  #pitfall[
    #slip([$u$ そのものが弦の波動方程式に従うとして、$[u_0(r - v t) + u_0(r + v t)] \/ 2$ とする。], [弦の式に従うのは $r u$ です。この式では、$r = 4 b$ に $A \/ 2$ の「押し」だけが来ます。], [$r = 400 b$ でも $A \/ 2$ のままで、波が球面に広がっても弱まらず、エネルギーが増えていくことになるので気づけます。])
    #slip([$s < 0$ で $F = 0$ とする（中心での反射を忘れる）。], [$r = 4 b$ には前半の「押し」だけが来て、$4 b \/ v$ で終わります。], [中心の近くで $r u$ が0にならず、$u$ が限りなく大きくなることで気づけます。])
    #slip([中心の値を、$r = 0$ を入れて $F(-v t) + F(v t) = 0$ だから0とする。], [分母も0なので、値は決まりません。$r$ を0に近づけた極限をとります。], [$t = 0$ でも0になり、はじめの値 $A$ と合わないことで気づけます。])
  ]
  #further[
    一様な球の中心では、$F$ が $s = b$ で急に0へ落ちるので、$t = b \/ v$ に、とても短く深い「引き」が現れます（段を丸めるほど浅く、長くなります）。この問題のように簡単にした風船の音は、離れたところでは、短い「押し」と「引き」の組として聞こえます。空気の圧力の変化がこの方程式に従うことは、第59巻第12節「音波」で示します。
  ]
]
