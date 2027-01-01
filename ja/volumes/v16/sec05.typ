#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：円筒座標を z 軸の上から見た図（xy 平面）。
// (a) 2つの点 P、Q での単位ベクトル ŝ（青）と φ̂（橙）。場所によって向きが変わる。
// (b) 小さな曲がった箱の断面：s から s + Δs、φ から φ + Δφ。内側の面の幅は sΔφ、外側の面の幅は (s + Δs)Δφ。
#let fig51 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  group({
    line((-0.3, 0), (2.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.3), (0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 2.46), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    for (ang, nm) in ((20deg, [P]), (70deg, [Q])) {
      let r = 1.5
      let p = (r * calc.cos(ang), r * calc.sin(ang))
      line((0, 0), p, stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
      circle(p, radius: 0.045, fill: c.ink, stroke: none)
      arr(p, (p.at(0) + 0.6 * calc.cos(ang), p.at(1) + 0.6 * calc.sin(ang)), color: c.blue, w: 1pt)
      arr(p, (p.at(0) - 0.6 * calc.sin(ang), p.at(1) + 0.6 * calc.cos(ang)), color: c.orange, w: 1pt)
      content((p.at(0) + 0.08, p.at(1) - 0.08), anchor: "north-west", lab(size: 8.5pt)[#nm])
    }
    content((1.5 * calc.cos(20deg) + 0.66 * calc.cos(20deg), 1.5 * calc.sin(20deg) + 0.66 * calc.sin(20deg)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$hat(bold(s))$])
    content((1.5 * calc.cos(20deg) - 0.62 * calc.sin(20deg), 1.5 * calc.sin(20deg) + 0.62 * calc.cos(20deg)), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$hat(bold(phi))$])
    content((1.1, -0.55), anchor: "north", lab(size: 9pt)[(a) 単位ベクトル])
  })
  // (b)
  group({
    translate((4.0, 0))
    line((-0.3, 0), (2.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.3), (0, 2.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 2.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    let s1 = 1.3
    let s2 = 2.1
    let a1 = 25deg
    let a2 = 55deg
    let pts = (
      ..range(11).map(i => (s1 * calc.cos(a1 + (a2 - a1) * i / 10), s1 * calc.sin(a1 + (a2 - a1) * i / 10))),
      ..range(11).map(i => (s2 * calc.cos(a2 - (a2 - a1) * i / 10), s2 * calc.sin(a2 - (a2 - a1) * i / 10))),
    )
    line(..pts, close: true, fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 0.9pt))
    line((0, 0), (s1 * calc.cos(a1), s1 * calc.sin(a1)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    line((0, 0), (s1 * calc.cos(a2), s1 * calc.sin(a2)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    curve(u => (0.45 * calc.cos(u), 0.45 * calc.sin(u)), a1, a2, n: 20, stroke: st)
    content((0.5 * calc.cos(40deg) + 0.05, 0.5 * calc.sin(40deg)), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$Delta phi$])
    let am = 40deg
    arr((s1 * calc.cos(am) - 0.32 * calc.cos(am), s1 * calc.sin(am) - 0.32 * calc.sin(am)), (s1 * calc.cos(am), s1 * calc.sin(am)), color: c.red, w: 1pt)
    arr((s2 * calc.cos(am), s2 * calc.sin(am)), (s2 * calc.cos(am) + 0.38 * calc.cos(am), s2 * calc.sin(am) + 0.38 * calc.sin(am)), color: c.red, w: 1pt)
    content((s1 * calc.cos(a1) + 0.05, s1 * calc.sin(a1) - 0.08), anchor: "north", lab(size: 8pt)[$s$])
    content((s2 * calc.cos(a1) + 0.1, s2 * calc.sin(a1) - 0.08), anchor: "north", lab(size: 8pt)[$s + Delta s$])
    content((1.25, -0.55), anchor: "north", lab(size: 9pt)[(b) 小さな曲がった箱])
  })
})

#opener(no: 5, title: [曲線座標の勾配と発散], subtitle: [円筒座標と球座標で、場を微分する])

#goals(time: [80〜100分],
  [円筒座標と球座標の単位ベクトルが場所によって向きを変えることを説明し、小さな変位から#strong[スケール因子] $h_1$、$h_2$、$h_3$ を読み取れる],
  [曲線座標の#strong[勾配] $nabla f = sum_i (1 \/ h_i)(partial f \/ partial u_i) bold(e)_i$ を全微分から導き、円筒座標と球座標で書ける],
  [小さな曲がった箱の流束から、曲線座標の#strong[発散]の式を導き、第15巻の球対称な場の式に戻ることを確かめられる],
)

#prereq[第5巻第7節（円筒座標、球座標、体積要素）、第4巻第7・8節（全微分、勾配）、第15巻第3・6節（発散を小さな箱で作る手順、球対称な場と軸対称な場の発散）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

点電荷のまわりの電場は原点からの距離だけで決まり、まっすぐな導線のまわりの磁場は導線からの距離だけで決まります。

こうした場は、直交座標 $(x, y, z)$ より、球座標 $(r, theta, phi)$ や円筒座標 $(s, phi, z)$ で書くほうが、ずっと簡単です。

第15巻第6節では、球対称な場と軸対称な場に限って、薄い殻の流束から発散の式を作りました。

けれども、電磁気学では、角 $theta$ や $phi$ によって変わる場も扱います。この節では、球座標や円筒座標のような「曲線座標」での勾配と発散の一般の式を作ります。

#recall(src: [第5巻第7節、第4巻第7・8節、第15巻第3・6節])[
  - 円筒座標（第5巻第7節）：$x = s cos phi$、$y = s sin phi$、$z = z$。$s$ は $z$ 軸からの距離です。小さな部分の体積は $s thin Delta s thin Delta phi thin Delta z$ です。
  - 球座標（第5巻第7節）：$x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$。$theta$ は $z$ 軸から測った角です。小さな部分の体積は $r^2 sin theta thin Delta r thin Delta theta thin Delta phi$ です。
  - 全微分と勾配（第4巻第7・8節）：$f$ の全微分は $dif f = nabla f dot dif bold(r)$ と書け、$dif bold(r)$ は小さな変位です。
  - 発散（第15巻第3・6節）：小さな立体から出ていく正味の流束を体積で割り、立体を縮めた極限です。ガウスの定理から、立体は箱でも薄い殻でもかまいません。$f(r) hat(bold(r))$ の発散は $(1 \/ r^2) dif (r^2 f) \/ upright(d) r$、$g(s) hat(bold(s))$ の発散は $(1 \/ s) dif (s g) \/ upright(d) s$ でした。
]

#part[単位ベクトルとスケール因子]

#step(1, [単位ベクトルは、場所で向きが変わる])[
  円筒座標では、点ごとに、$s$ が増える向きの単位ベクトル $hat(bold(s))$、$phi$ が増える向きの単位ベクトル $hat(bold(phi))$、$z$ の向きの $bold(e)_z$ を使います。
  $ hat(bold(s)) = (cos phi, sin phi, 0), quad hat(bold(phi)) = (-sin phi, cos phi, 0) $
  です。3つはたがいに直交し、$hat(bold(s)) times hat(bold(phi)) = bold(e)_z$ です。$bold(e)_z$ はどこでも同じですが、$hat(bold(s))$ と $hat(bold(phi))$ は、角 $phi$ によって向きが変わります（図5.1(a)）。
]

#step(2, [小さな変位を、単位ベクトルで書く])[
  円筒座標で、$s$、$phi$、$z$ をそれぞれ $dif s$、$dif phi$、$dif z$ だけ変えると、点は $hat(bold(s))$ の向きに $dif s$、$hat(bold(phi))$ の向きに半径 $s$ の円弧の長さ $s dif phi$、$bold(e)_z$ の向きに $dif z$ だけ動きます。
  $ dif bold(r) = upright(d) s thin hat(bold(s)) + s dif phi thin hat(bold(phi)) + dif z thin bold(e)_z $
  です。同じように、球座標では、$r$、$theta$、$phi$ が増える向きの単位ベクトル $hat(bold(r))$、$hat(bold(theta))$、$hat(bold(phi))$ を使います。

  $hat(bold(theta))$ は、$z$ 軸と点を含む平面の中で、$hat(bold(r))$ を $theta$ が増える向きに直角だけ回した向き（地球なら南向き）です。

  $hat(bold(phi))$ は円筒座標と同じものです。小さな変位は
  $ dif bold(r) = upright(d) r thin hat(bold(r)) + r dif theta thin hat(bold(theta)) + r sin theta dif phi thin hat(bold(phi)) $
  です。$theta$ を変えると、点は半径 $r$ の円の上を、$phi$ を変えると、$z$ 軸からの距離 $r sin theta$ の円の上を動くからです。
]

#definition(title: [定義　直交曲線座標とスケール因子])[
  3つの数 $(u_1, u_2, u_3)$ で空間の点を表し、それぞれが増える向きの単位ベクトル $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ が、どの点でもたがいに直交するとき、$(u_1, u_2, u_3)$ を#strong[直交曲線座標]（orthogonal curvilinear coordinates）と呼びます。小さな変位が
  $ dif bold(r) = h_1 dif u_1 thin bold(e)_1 + h_2 dif u_2 thin bold(e)_2 + h_3 dif u_3 thin bold(e)_3 $
  と書けるときの $h_1$、$h_2$、$h_3$ を、#strong[スケール因子]（scale factor）と呼びます。

  $u_i$ を少し変えたとき、点が動く距離は $h_i dif u_i$ です。
]

スケール因子は、円筒座標 $(s, phi, z)$ と球座標 $(r, theta, phi)$ で、それぞれ次のとおりです。
$ (h_1, h_2, h_3) = (1, s, 1), quad (h_1, h_2, h_3) = (1, r, r sin theta) $
3つの向きがたがいに直交するので、小さな部分は3辺が $h_i dif u_i$ のほぼ直方体で、体積は $h_1 h_2 h_3 dif u_1 dif u_2 dif u_3$ です。

$h_1 h_2 h_3$ は、円筒座標で $s$、球座標で $r^2 sin theta$ で、第5巻第7節の体積要素と一致します。

#zu("5.1", fig51, [円筒座標を $z$ 軸の上から見た図。(a) 2つの点 P、Q での単位ベクトル $hat(bold(s))$（青）と $hat(bold(phi))$（橙）は、場所によって向きが変わる。(b) $s$ から $s + Delta s$、$phi$ から $phi + Delta phi$ の小さな曲がった箱。内側の面の幅 $s thin Delta phi$ より、外側の面の幅 $(s + Delta s) Delta phi$ のほうが広い。])

#part[勾配]

#step(3, [全微分から勾配の成分を読む])[
  関数 $f$ を曲線座標の関数とみると、全微分は
  $ dif f = (partial f) / (partial u_1) dif u_1 + (partial f) / (partial u_2) dif u_2 + (partial f) / (partial u_3) dif u_3 $
  です。一方、勾配を $nabla f = G_1 bold(e)_1 + G_2 bold(e)_2 + G_3 bold(e)_3$ と成分に分けると、$bold(e)_i$ がたがいに直交する単位ベクトルなので
  $ nabla f dot dif bold(r) = G_1 h_1 dif u_1 + G_2 h_2 dif u_2 + G_3 h_3 dif u_3 $
  です。どんな $dif u_i$ でも $dif f = nabla f dot dif bold(r)$ なので、係数を比べて $G_i = (1 \/ h_i) partial f \/ partial u_i$ です。
]

#theorem(title: [定理　曲線座標の勾配])[
  $ nabla f = 1 / h_1 (partial f) / (partial u_1) bold(e)_1 + 1 / h_2 (partial f) / (partial u_2) bold(e)_2 + 1 / h_3 (partial f) / (partial u_3) bold(e)_3 $
  円筒座標と球座標では、次のようになります。
  $ nabla f = (partial f) / (partial s) hat(bold(s)) + 1 / s (partial f) / (partial phi) hat(bold(phi)) + (partial f) / (partial z) bold(e)_z $
  $ nabla f = (partial f) / (partial r) hat(bold(r)) + 1 / r (partial f) / (partial theta) hat(bold(theta)) + 1 / (r sin theta) (partial f) / (partial phi) hat(bold(phi)) $
]

#readeq[
  - #strong[意味]：$u_i$ の向きに距離 $h_i dif u_i$ 進んだときの、距離あたりの $f$ の増え方が、$u_i$ の向きの勾配の成分です。角で微分したものは、長さで割り直す必要があります。
  - #strong[符号]：$f$ が増える向きの成分が正です。
  - #strong[単位]：$f$ の単位を m で割ったものです。$partial f \/ partial theta$ は $f$ と同じ単位なので、$1 \/ r$ をかけてはじめて、ほかの成分と単位がそろいます。
  - #strong[確かめ]：$f = 1 \/ r$ では $nabla f = -(1 \/ r^2) hat(bold(r))$ で、直交座標で計算した $-bold(r) \/ r^3$ と一致します。
]

#part[発散]

#step(4, [曲がった箱の、向かい合う面の流束])[
  $u_1$ から $u_1 + Delta u_1$、$u_2$ から $u_2 + Delta u_2$、$u_3$ から $u_3 + Delta u_3$ の小さな曲がった箱を考えます（図5.1(b)）。$bold(e)_1$ に垂直な2つの面は、どちらも辺の長さが $h_2 Delta u_2$ と $h_3 Delta u_3$ ですが、$h_2$、$h_3$ は場所によるので、2つの面の面積は違います。

  円筒座標の $s$ の面なら、内側の面の幅 $s thin Delta phi$ より、外側の面の幅 $(s + Delta s) Delta phi$ のほうが広いのです。

  そこで、場の成分 $E_1$ と面積の因子 $h_2 h_3$ をいっしょにして、$F_1 = h_2 h_3 E_1$ とおきます。$u_1 + Delta u_1$ の面から出ていく流束は $F_1 (u_1 + Delta u_1) Delta u_2 Delta u_3$、$u_1$ の面から入ってくる流束は $F_1 (u_1) Delta u_2 Delta u_3$ なので、正味に出ていく流束は、1次の近似で
  $ (F_1 (u_1 + Delta u_1) - F_1 (u_1)) Delta u_2 thin Delta u_3 approx (partial (h_2 h_3 E_1)) / (partial u_1) Delta u_1 thin Delta u_2 thin Delta u_3 $
  です。
]

#step(5, [体積で割って、箱を縮める])[
  ほかの2組の面も同じで、3組の和を、箱の体積 $h_1 h_2 h_3 Delta u_1 thin Delta u_2 thin Delta u_3$ で割って箱を縮めると、発散になります。箱が曲がっていてもよいことは「思い出そう」のとおりで、捨てた項も、第15巻第3節と同じく極限で消えます。
]

#theorem(title: [定理　曲線座標の発散])[
  $ op("div") bold(E) = 1 / (h_1 h_2 h_3) ((partial (h_2 h_3 E_1)) / (partial u_1) + (partial (h_3 h_1 E_2)) / (partial u_2) + (partial (h_1 h_2 E_3)) / (partial u_3)) $
  円筒座標と球座標では、次のようになります。
  $ op("div") bold(E) = 1 / s (partial (s E_s)) / (partial s) + 1 / s (partial E_phi) / (partial phi) + (partial E_z) / (partial z) $
  $ op("div") bold(E) = 1 / r^2 (partial (r^2 E_r)) / (partial r) + 1 / (r sin theta) (partial (sin theta thin E_theta)) / (partial theta) + 1 / (r sin theta) (partial E_phi) / (partial phi) $
]

#readeq[
  - #strong[意味]：$u_1$ が一定の面を通る流束は $h_2 h_3 E_1 Delta u_2 Delta u_3$ です。その増え方を3組足し、体積の因子 $h_1 h_2 h_3$ で割ったものが発散です。
  - #strong[符号]：$h_2 h_3 E_1$ が $u_1$ とともに増えるなら、出る流束が多く、その項は正です。
  - #strong[単位]：$h_2 h_3$ は分母と打ち消し、$h_1 dif u_1$ は長さなので、場の単位 $div$ m です。
  - #strong[確かめ]：球対称な場 $f(r) hat(bold(r))$ では、発散が $(1 \/ r^2) dif (r^2 f) \/ upright(d) r$ になります。軸対称な場 $g(s) hat(bold(s))$ でも $(1 \/ s) dif (s g) \/ upright(d) s$ になり、第15巻第6節の式に戻ります。
]

#example("read-9",title: [同じ場を、2つの座標で計算する])[
  $bold(E) = (0, 0, z)$ の発散は、直交座標では $partial z \/ partial z = 1$ です。球座標で計算して確かめます。$bold(E) = z bold(e)_z$ で、ステップ2の $hat(bold(theta))$ の向きから $bold(e)_z dot hat(bold(r)) = cos theta$、$bold(e)_z dot hat(bold(theta)) = cos(theta + pi \/ 2) = -sin theta$（成分でも確認問題5.1で確かめます）なので、$z = r cos theta$ を使って
  $ E_r = r cos^2 theta, quad E_theta = -r cos theta sin theta, quad E_phi = 0 $
  です。発散の式の1つめの項は $(1 \/ r^2) partial (r^3 cos^2 theta) \/ partial r = 3 cos^2 theta$ です。2つめの項は
  $ 1 / (r sin theta) (partial) / (partial theta) (-r sin^2 theta cos theta) = -1 / (sin theta) (2 sin theta cos^2 theta - sin^3 theta) = -2 cos^2 theta + sin^2 theta $
  です。合わせて $3 cos^2 theta - 2 cos^2 theta + sin^2 theta = 1$ で、直交座標の結果と一致します。
]

#misread[
  「曲線座標の発散は $partial E_r \/ partial r + partial E_theta \/ partial theta + partial E_phi \/ partial phi$」は誤りです。単位ベクトルの向きと面の広さが場所で変わるので、スケール因子が微分の中に入ります。

  たとえば $bold(E) = hat(bold(r))$ は $partial E_r \/ partial r = 0$ ですが、外ほど広い面に同じ大きさで出ていくので、$op("div") hat(bold(r)) = (1 \/ r^2) dif (r^2) \/ upright(d) r = 2 \/ r$ です。
]

#stuck[
  #qa(
    [勾配の式では、単位ベクトルが場所で向きを変えることを気にしなくてよかったのはなぜですか。],
    [勾配は、1つの点での小さな変位 $dif bold(r)$ と $dif f$ の関係だけで決まり、その点の単位ベクトルしか使わないからです。発散は、少し離れた2つの面の流束の差で決まるので、面の広さ（スケール因子）の違いが表れます。回転も同じで、次の節で、少し離れた2つの辺の差から作ります。],
  )
]

#summary[曲線座標の勾配は、偏微分をスケール因子 $h_i$ で割ったものです。\ 発散は、面積の因子をかけて微分し、体積の因子 $h_1 h_2 h_3$ で割ります。]

#exercise("E5-0", [数値が一定でも向きが変わる],kind:[例題])[
円筒座標で $s>0$、$bold(E)=3 hat(bold(s))$ です。発散を求めてください。次に、$z$ 軸を中心とする半径1と2の円筒にはさまれた高さ1の領域で、外へ出る流束と発散の体積分を比べてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$r>0$、$0<theta<pi$ とします。球座標の位置 $bold(r) = (r sin theta cos phi, r sin theta sin phi, r cos theta)$ を $r$、$theta$、$phi$ でそれぞれ偏微分し、その大きさからスケール因子 $(1, r, r sin theta)$ を、向きから $hat(bold(r))$、$hat(bold(theta))$、$hat(bold(phi))$ の成分を読み取りなさい。また、3つがたがいに直交することを確かめなさい。],
    [(2)　$bold(e)_z dot hat(bold(r)) = cos theta$、$bold(e)_z dot hat(bold(theta)) = -sin theta$ を確かめなさい。],
    [(3)　$f = z = r cos theta$ の勾配を、球座標の式で計算し、$bold(e)_z$ に等しいことを確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球座標で $r>0$ とし、$bold(E) = r^n hat(bold(r))$ の発散を求めなさい。$n = -2$ ではどうなりますか。],
    [(2)　円筒座標で $s>0$ とし、$bold(E) = s^n hat(bold(s))$ の発散を求めなさい。発散が0になる $n$ を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  円筒座標で $s>0$ とし、$bold(E) = s hat(bold(phi))$ と書ける場を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この場を直交座標の成分で書きなさい。],
    [(2)　発散を円筒座標の式で計算し、直交座標で計算した結果と比べなさい。],
    [(3)　$f = s^2 sin 2 phi$ の勾配を、円筒座標と直交座標の両方で求めなさい。],
  )
]

#deepdive[
  直交曲線座標には、球座標と円筒座標のほかに、楕円の形をした座標や放物線の形をした座標などがあります。

  どの座標でも、スケール因子さえ求めれば、この節の式がそのまま使えます。座標が直交しない場合や、空間が曲がっている場合の発散は、第47巻第5節「曲がった空間の体積と発散」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([単位ベクトルが場所で変わることを説明し、スケール因子を読み取れる], [ステップ1・2、図5.1(a)、直交曲線座標とスケール因子の定義、確認問題5.1]),
  ([曲線座標の勾配を導き、円筒座標と球座標で書ける], [ステップ3、定理「曲線座標の勾配」、式を読む、確認問題5.1・5.3]),
  ([曲線座標の発散を導き、球対称な場の式に戻ることを確かめられる], [ステップ4・5、図5.1(b)、定理「曲線座標の発散」、#study-ref("read-9")[解説例「同じ場を、2つの座標で計算する」]、よくある誤解、確認問題5.2・5.3]),
)

#nextsec([第6節　曲線座標の回転とラプラシアン])[
  回転は、小さな道の循環から作りました。次の節では、曲線座標の小さな道の循環から回転の式を作り、勾配と発散を組み合わせてラプラシアンの式を作ります。
]
]
