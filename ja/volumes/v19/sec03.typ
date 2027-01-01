#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1(a)：一様な磁場（上向き）の中のまっすぐな導線。電流 I は右向き、力 IL×B は紙面の裏から表（⊙）の向き（右 × 上 = 手前）。
#let fig31a = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  for x in (-1.2, -0.4, 0.4, 1.2) {
    arr((x, -0.9), (x, 0.9), color: c.sub, w: 0.6pt)
  }
  content((1.28, 0.85), anchor: "west", lab(fill: c.sub)[$bold(B)$])
  line((-1.5, 0), (1.5, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  arr((-0.5, 0.12), (0.3, 0.12), color: c.orange, w: 1pt)
  content((-0.1, 0.2), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.orange)[$I$]))
  circle((0.75, -0.45), radius: 0.11, fill: white, stroke: (paint: c.green, thickness: 0.9pt))
  circle((0.75, -0.45), radius: 0.028, fill: c.green, stroke: none)
  content((0.9, -0.45), anchor: "west", box(fill: white, inset: 1pt, lab(fill: c.green)[$I bold(L) times bold(B)$]))
})
// 図3.1(b)：長方形の導線を、回転の軸（x 軸、紙面に垂直）の向きから見た図。導線は辺が見えて線分になる。
// 法線 n̂ は磁場（上向き）から角 θ だけ右に傾く。左上の端では電流が表向き（⊙）、右下の端では裏向き（⊗）。
#let fig31b = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let th = 35deg
  let hb = 0.85
  let w = (calc.cos(th), -calc.sin(th))
  let p1 = (-hb * w.at(0), -hb * w.at(1))
  let p2 = (hb * w.at(0), hb * w.at(1))
  arr((-1.55, -0.9), (-1.55, 0.9), color: c.sub, w: 0.7pt)
  content((-1.49, 0.85), anchor: "west", lab(fill: c.sub)[$bold(B)$])
  line(p1, p2, stroke: (paint: c.ink, thickness: 1.4pt))
  let nn = (calc.sin(th), calc.cos(th))
  arr((0, 0), (0.85 * nn.at(0), 0.85 * nn.at(1)), color: c.blue, w: 0.9pt)
  content((0.85 * nn.at(0) + 0.05, 0.85 * nn.at(1)), anchor: "west", lab(fill: c.blue)[$hat(bold(n))$])
  line((0, 0), (0, 0.7), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((0, 0), start: 90deg - th, stop: 90deg, radius: 0.45, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.12, 0.58), anchor: "south", lab(size: 8pt)[$theta$])
  // 端の電流
  circle(p1, radius: 0.1, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
  circle(p1, radius: 0.025, fill: c.orange, stroke: none)
  circle(p2, radius: 0.1, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
  line((p2.at(0) - 0.065, p2.at(1) - 0.065), (p2.at(0) + 0.065, p2.at(1) + 0.065), stroke: (paint: c.orange, thickness: 0.9pt))
  line((p2.at(0) - 0.065, p2.at(1) + 0.065), (p2.at(0) + 0.065, p2.at(1) - 0.065), stroke: (paint: c.orange, thickness: 0.9pt))
  arr((p1.at(0) - 0.12, p1.at(1)), (p1.at(0) - 0.7, p1.at(1)), color: c.green, w: 0.9pt)
  arr((p2.at(0) + 0.12, p2.at(1)), (p2.at(0) + 0.7, p2.at(1)), color: c.green, w: 0.9pt)
  content((p1.at(0) - 0.4, p1.at(1) + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[$I a B$])
  content((p2.at(0) + 0.4, p2.at(1) + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[$I a B$])
  arc((0, 0), start: -150deg, stop: -60deg, radius: 0.55, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((0.0, -0.66), anchor: "north", lab(size: 8pt, fill: c.red)[回る向き])
})

#opener(no: 3, title: [電流にはたらく力], subtitle: [導線の中の電荷が受けるローレンツ力を、足し合わせる])

#goals(time: [70〜90分],
  [導線の中の電荷が受けるローレンツ力を足し合わせて、#strong[電流にはたらく力] $I dif bold(l) times bold(B)$ を導ける],
  [一様な磁場の中で、まっすぐな導線にはたらく力と、閉じた導線にはたらく力の合計を求められる],
  [長方形の導線にはたらくトルクを求め、導線の面の向きと磁場の関係で説明できる。ホール効果で、電流を運ぶ電荷の符号がわかる理由を説明できる],
)

#prereq[第1・2節（電流密度、ローレンツ力）、第5巻第4節（トルク）、第4巻第9節（線積分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

モーターが回るのも、スピーカーが音を出すのも、磁場の中の導線に電流を流すと力がはたらくからです。

この力は、導線の中を動く1つ1つの電荷が受けるローレンツ力を、足し合わせたものです。この節では、その足し合わせを行い、まっすぐな導線と、閉じた導線（コイル）にはたらく力とトルクを求めます。

コイルにはたらくトルクは、第10節で、小さな電流の輪を「磁石」として表す土台になります。

#recall(src: [第1・2節、第4巻第9節、第5巻第4節])[
  - 電流密度（第1節）：電荷 $q$ の粒子が 1 m³ あたり $n$ 個、速度 $bold(v)$ で動くとき、$bold(J) = n q bold(v)$ です。断面積 $A$ の導線では、電流は $I = J A$ です。
  - ローレンツ力（第2節）：速度 $bold(v)$ の電荷 $q$ は、磁場から力 $q bold(v) times bold(B)$ を受けます。
  - 線積分（第4巻第9節）：曲線を小さな変位 $dif bold(l)$（第4巻では $dif bold(r)$ と書きました）に分けて、$integral bold(F) dot dif bold(l)$ のように足し合わせます。閉じた曲線では、変位を全部足すと $integral.cont dif bold(l) = bold(0)$ です（出発点に戻るから）。
  - トルク（第5巻第4節）：点 $bold(r)$ にはたらく力 $bold(F)$ の、原点のまわりのトルクは $bold(N) = bold(r) times bold(F)$ です。大きさが等しく逆向きの2つの力 $bold(F)$、$-bold(F)$（偶力）が点 $bold(r)_1$、$bold(r)_2$ にはたらくと、トルクの和は $(bold(r)_1 - bold(r)_2) times bold(F)$ で、原点の選び方によらず、大きさは「力の大きさ × 2つの作用線の距離」です。
]

#part[導線の小さな部分にはたらく力]

#step(1, [電荷の力を足す])[
  断面積 $A$ の導線の、長さ $dif l$ の小さな部分を考えます。電流の向きを向き、長さが $dif l$ のベクトルを $dif bold(l)$ と書きます。

  この部分の中には、電荷 $q$ の粒子が $n A dif l$ 個あり、どれも速度 $bold(v)$ で動いています。1個が受ける力は $q bold(v) times bold(B)$ なので、合計は
  $ dif bold(F) = n A dif l thin q bold(v) times bold(B) $
  です。$n q bold(v) = bold(J)$ は電流の向きを向き、大きさは $I \/ A$ なので、$n q bold(v) A dif l = I dif bold(l)$ です。$A dif l$ は小さな部分の体積 $dif V$ なので、$bold(J) dif V = I dif bold(l)$ とも書けます。したがって
  $ dif bold(F) = I dif bold(l) times bold(B) $
  です。
]

#theorem(title: [定理　電流にはたらく力])[
  磁場 $bold(B)$ の中の導線を流れる電流 $I$ には、導線にそって足し合わせた
  $ bold(F) = I integral dif bold(l) times bold(B) $
  の力がはたらきます。電流が体積に広がっているときは、体積の小さな部分にはたらく力 $bold(J) times bold(B) dif V$ を足し合わせて、$bold(F) = integral bold(J) times bold(B) dif V$ です。
]

#readeq[
  - #strong[意味]：電流の向きと磁場の向きの両方に垂直な力がはたらきます。電流が磁場と平行な部分には、力がはたらきません。
  - #strong[符号]：電流の向きを逆にすると、力も逆向きになります。
  - #strong[単位]：$"A" times "m" times "T" = "A" times "m" times "N/(A" dot "m)" = "N"$ です。
  - #strong[確かめ]：電子（電荷 $-e$）は、電流と逆向きに動きます。$q bold(v) = (-e)(-v hat(bold(t)))$（$hat(bold(t))$ は電流の向きの単位ベクトル）は、正の電荷が電流の向きに動く場合と同じなので、導線にはたらく力も同じです。
]

#step(2, [一様な磁場の中のまっすぐな導線])[
  一様な磁場 $bold(B)$ の中に、長さ $L$ のまっすぐな導線を置き、電流 $I$ を流します。電流の向きを向き、長さ $L$ のベクトルを $bold(L)$ とすると、どの部分でも $dif bold(l)$ の向きは同じなので
  $ bold(F) = I bold(L) times bold(B) $
  です。大きさは、導線と磁場のなす角を $theta$ として $I L B sin theta$ です（図3.1(a)）。
]

#step(3, [一様な磁場の中の閉じた導線])[
  一様な磁場の中で、閉じた導線（輪）全体にはたらく力は、$bold(B)$ が場所によらないので積分の外に出せて
  $ bold(F) = I (integral.cont dif bold(l)) times bold(B) = bold(0) $
  です。閉じた道の変位を全部足すと $bold(0)$ だからです。一様な磁場の中のコイルは、全体として押されも引かれもしません。

  ただし、次のステップで見るように、回そうとするトルクははたらきます。
]

#zu("3.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig31a, fig31b,
    [(a) まっすぐな導線], [(b) 長方形の導線を、回転の軸の向きから見た図],
  )
}, [(a) 上向きの一様な磁場の中で、右向きの電流には、紙面の裏から表へ向かう力（$dot.o$）がはたらく。(b) 長方形の導線の、回転の軸に平行な2つの辺（長さ $a$）。電流は左上で表向き（$dot.o$）、右下で裏向き（$times.o$）に流れ、大きさ $I a B$ の逆向きの力（緑）が偶力になって、法線 $hat(bold(n))$ を磁場の向きへ回そうとする。])

#part[コイルにはたらくトルク]

#step(4, [長方形の導線のトルク])[
  辺の長さが $a$ と $b$ の長方形の導線に電流 $I$ を流し、一様な磁場 $bold(B) = B bold(e)_z$ の中に置きます。長方形の中心を原点に置き、長さ $a$ の辺を $x$ 軸に平行にします。

  導線の面の単位法線 $hat(bold(n))$（電流の回る向きと右手の関係）は、磁場と角 $theta$ をなすとします。

  長さ $a$ の2つの辺では、電流の向きは $plus.minus bold(e)_x$ で、力は $I (plus.minus a bold(e)_x) times B bold(e)_z = minus.plus I a B bold(e)_y$ です。大きさ $I a B$ の逆向きの2つの力で、偶力になっています。

  図3.1(b) のように $x$ 軸の向きから見ると、2つの辺は、長さ $b$ の線分の両端に見えます。

  この線分は $y$ 軸と角 $theta$ をなすので、両端の高さ（$z$ 座標）の差は $b sin theta$ です。2つの力はどちらも $y$ の向き（図では水平）なので、作用線の距離は $b sin theta$ で、トルクの大きさは
  $ N = I a B times b sin theta = I a b B sin theta $
  です。長さ $b$ の2つの辺にはたらく力は、$x$ 軸にそった同じ直線の上で逆向きなので、トルクを生みません。
]

#step(5, [トルクをベクトルで書く])[
  長方形の面積は $S = a b$ です。ステップ4のトルクは、ベクトル $I S hat(bold(n))$ と $bold(B)$ の外積で
  $ bold(N) = (I S hat(bold(n))) times bold(B) $
  と書けます。大きさは $I S B sin theta$ で、向きは、$hat(bold(n))$ を $bold(B)$ の向きへ回す向きです（図3.1(b) の赤の矢印）。

  トルクが0になるのは、$hat(bold(n))$ が $bold(B)$ と同じ向きか逆向きのときです。同じ向きのときは、少しずれると戻される安定なつり合い、逆向きのときは、少しずれると離れていく不安定なつり合いです。

  方位磁針の針が北を向くのと同じふるまいで、第10節では、$I S hat(bold(n))$ を磁気モーメントと呼び、小さな電流の輪を小さな磁石として扱います。
]

#example("read-6",title: [ホール効果])[
  幅 $w$（$y$ 方向）、厚さ $t$（$z$ 方向）の薄い板の導体に、$x$ の向きに電流 $I$ を流し、板に垂直な $z$ の向きに一様な磁場 $B$ をかけます。

  電流を運ぶ電荷 $q$ の粒子（1 m³ あたり $n$ 個）の速度の $x$ 成分を $v$ とします（$q$ が負なら $v$ も負で、どちらでも $I = n q v w t$ です）。

  粒子は $q bold(v) times bold(B)$ の力で、板の $y$ の向きの片側に押され、そこにたまります。たまった電荷がつくる電場の $y$ 成分 $E_upright(H)$ が、磁場からの力とつり合うと、粒子はまっすぐ進むようになり、$q E_upright(H) = q v B$ です。

  $-y$ の側のポテンシャルから $+y$ の側のポテンシャルを引いた差は
  $ V_upright(H) = E_upright(H) w = v B w = (I B) / (n q t) $
  です。これを#strong[ホール電圧]と呼び、電流と磁場の両方に垂直な向きにポテンシャルの差ができる現象を#strong[ホール効果]（Hall effect）と呼びます。

  $q$ が正でも負でも、粒子は同じ側（$-y$ の側）に押されるので、その側に正の電荷がたまるか負の電荷がたまるかで、$V_upright(H)$ の符号が変わります。

  ホール電圧の符号から、電流を運ぶ粒子の電荷の符号がわかり、大きさから $n$ がわかります。銅（電子なので $q = -1.6 times 10^(-19)$~C、$n = 8.5 times 10^28 space "/m"^3$）の厚さ 0.10 mm の板で $I = 1.0$~A、$B = 1.0$~T なら、$V_upright(H) approx -7.4 times 10^(-7)$~V で、ごくわずかです。

  半導体では $n$ がずっと小さく、ホール電圧が大きくなるので、磁場を測るセンサーに使われます。
]

#misread[
  「一様な磁場の中に置いたコイルは、磁場の向きに引き寄せられる」は誤りです。一様な磁場の中では、閉じた導線にはたらく力の合計は0で、トルクだけがはたらきます。

  コイルが引き寄せられたり押し返されたりするのは、磁場が場所によって違う場合です（第10節）。
]

#stuck[
  #qa(
    [ステップ4で、長さ $b$ の辺の力がトルクを生まないのはなぜですか。],
    [長さ $b$ の2つの辺は平行で、電流の向きが逆です。2つの辺の力は $I (plus.minus b hat(bold(w))) times bold(B)$（$hat(bold(w))$ は辺の向きの単位ベクトル）で、大きさが等しく逆向きです。$hat(bold(w))$ は $x$ 軸に垂直なので、$hat(bold(w)) times bold(e)_z$ は $x$ の向きを向きます。力は辺にそって一様にはたらくので、合力は辺の中点にはたらくと考えてよく、2つの辺の中点 $(plus.minus a \/ 2, 0, 0)$ は $x$ 軸の上にあります。2つの力は同じ直線（$x$ 軸）の上で逆向きなので、打ち消し合うだけで、回そうとはしません。],
  )
  #qa(
    [ステップ4では、長さ $a$ の辺を磁場に垂直に置きました。ほかの向きの長方形や、長方形でない平らな導線では、トルクはどうなりますか。],
    [同じ $(I S hat(bold(n))) times bold(B)$ です（$S$ は導線が囲む面積）。囲まれた面を、辺の1組が磁場に垂直（$hat(bold(n)) times bold(B)$ の向き）な細い長方形に分け、どのふちにも同じ回り方で電流 $I$ を流すと考えます。となり合う長方形の共通の辺では電流が逆向きで、力もトルクも打ち消し合うので、残るのは外側のふちで、細かく分けるほどもとの導線に近づきます。どの長方形もステップ4の置き方なので、トルク $(I Delta S hat(bold(n))) times bold(B)$ を足し合わせると $(I S hat(bold(n))) times bold(B)$ です。],
  )
]

#summary[電流にはたらく力は $I dif bold(l) times bold(B)$ の和で、一様な磁場の中の閉じた導線では0です。\ 平らなコイルのトルクは $(I S hat(bold(n))) times bold(B)$ で、法線を磁場の向きへ回そうとします。]

#exercise("E3-0", [折れ曲がった導線],kind:[例題])[
一様な磁場 $B bold(e)_z$ の中に、原点から $(a,0,0)$ を通り $(a,2a,0)$ まで進む折れ線状の導線があります。電流 $I$ がこの順に流れます（$a,B,I>0$）。

2辺の受ける力の和を求めてください。終点から原点まで直線の導線を足して閉じると、回路全体の力の和はどうなりますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $x y$ 平面の上の、原点を中心とする半径 $R$ の半円（$y >= 0$）の形の導線に、点 $(R, 0)$ から $(-R, 0)$ の向きに電流 $I$ を流します。一様な磁場は $B bold(e)_z$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　導線全体にはたらく力を、半円にそった積分で求めなさい。],
    [(2)　(1) の結果が、2つの端を結ぶまっすぐな導線にはたらく力と同じになる理由を説明しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  2.0 cm $times$ 3.0 cm の長方形に導線を 50 回巻いたコイルに、0.10 A の電流を流し、大きさ 0.50 T の一様な磁場の中に置きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　コイルにはたらくトルクの最大値を求めなさい。],
    [(2)　トルクが最大値の半分になるのは、コイルの面の法線と磁場のなす角がいくらのときですか。],
  )
]

#exercise("s3.3", [3.3])[
  $z$ 方向の厚さが 0.50 mm の半導体の板に、$x$ の向きに 10 mA の電流を流し、$z$ の向きに 0.20 T の磁場をかけると、板の $y$ の負の側が、正の側より 4.0 mV だけ高いポテンシャルになりました。電流を運ぶ粒子は1種類だけで、電流密度は一様とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電流を運ぶ粒子の電荷は、正と負のどちらですか。],
    [(2)　電荷の大きさを $1.6 times 10^(-19)$~C として、1 m³ あたりの粒子の数を求めなさい。],
  )
]

#exercise("s3.4", [3.4])[
  断面積 1.0 mm² の銅線（自由電子は 1 m³ あたり $8.5 times 10^28$ 個）に 1.0 A の電流を流し、0.50 T の一様な磁場に垂直に置きます。

  電子の電荷の大きさは $1.6 times 10^(-19)$~C、速さは $7.4 times 10^(-5)$~m/s です。ここでの速さは、電子が平均として導線に沿って進む速さです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電子1個が磁場から受ける力の大きさを求めなさい。],
    [(2)　長さ 1.0 m の部分の電子について (1) の力を足し合わせ、$I L B$ と比べなさい。],
  )
]

#deepdive[
  電気のモーターは、コイルのトルクで回りますが、コイルの法線が磁場の向きを過ぎるたびに電流の向きを切りかえて、同じ向きに回り続けるようにしています。

  磁場から力を受けるのは動く電荷ですが、導線が押されるのは、#study-ref("read-6")[解説例「ホール効果」]でたまった電荷の電場が、動かない電荷（金属なら正のイオン）を同じ向きに押すからです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電荷のローレンツ力を足し合わせて、電流にはたらく力を導ける], [ステップ1、定理、式を読む、確認問題3.4]),
  ([まっすぐな導線と、閉じた導線にはたらく力を求められる], [ステップ2・3、図3.1(a)、よくある誤解、確認問題3.1]),
  ([長方形の導線のトルクを求め、ホール効果を説明できる], [ステップ4・5、図3.1(b)、#study-ref("read-6")[解説例「ホール効果」]、手が止まりやすいところ、確認問題3.2・3.3]),
)

#nextsec([第4節　ビオ-サバールの法則])[
  ここまでは、磁場があるとして、電荷や電流が受ける力を調べました。次の節では、逆に、電流がどんな磁場をつくるかを表す実験の法則（ビオ-サバールの法則）を学びます。
]
]
