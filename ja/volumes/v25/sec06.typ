#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1は第1象限しか使わないので、軸は正の側だけ長く描く（線・矢印・文字の形は figs.typ の axes2 と同じ）
#let axes-q(x0: -0.2, x1: 1.0, y0: -0.2, y1: 1.0, xl: [実軸], yl: [虚軸]) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0, 0), (x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0), (0, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 + 0.06, 0), anchor: "west", text(size: 8pt, fill: c.sub, xl))
  content((0, y1 + 0.06), anchor: "south", text(size: 8pt, fill: c.sub, yl))
}

#let fig61 = cetz.canvas(length: 2.1cm, {
  import cetz.draw: *
  axes-q(x0: -0.22, x1: 1.47, y0: -0.18, y1: 1.4)
  line((0, 0), (1, 1), stroke: (paint: c.blue, thickness: 1.3pt))
  arr((0.35, 0.35), (0.55, 0.55), color: c.blue, w: 1.3pt, s: 0.6)
  line((0, 0), (1, 0), (1, 1), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  arr((0.45, 0), (0.6, 0), color: c.orange, w: 1.3pt, s: 0.6)
  arr((1, 0.45), (1, 0.6), color: c.orange, w: 1.3pt, s: 0.6)
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  circle((1, 1), radius: 0.035, fill: c.ink, stroke: none)
  content((1.05, 1.03), anchor: "south-west", lab[$1 + upright(i)$])
  content((0.42, 0.55), anchor: "south-east", lab(fill: c.blue)[経路A])
  content((1.06, 0.32), anchor: "west", lab(fill: c.orange)[経路B])
  content((1.0, -0.06), anchor: "north", lab(size: 8pt)[$1$])
  content((-0.05, -0.06), anchor: "north-east", lab(size: 8pt)[$0$])
})

#let fig62 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.6, pad: 0.15, xl: [実軸], yl: [虚軸])
  circle((0, 0), radius: 1.2, stroke: (paint: c.blue, thickness: 1pt))
  arc((1.2, 0), start: 0deg, stop: 25deg, radius: 1.2, stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  let t = 50deg
  let p = (1.2 * calc.cos(t), 1.2 * calc.sin(t))
  arr((0, 0), p, color: c.ink, w: 0.9pt, s: 0.55)
  let d = (-0.75 * calc.sin(t), 0.75 * calc.cos(t))
  arr(p, (p.at(0) + d.at(0), p.at(1) + d.at(1)), color: c.orange, w: 1.3pt, s: 0.6)
  arc((0, 0), start: 0deg, stop: t, radius: 0.35, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.42, 0.17), anchor: "west", lab(size: 8pt)[$theta$])
  // 円の外側（右上）に置き、円の線と重ならないようにする
  content((p.at(0) + 0.1, p.at(1) + 0.06), anchor: "south-west", lab[$z = R upright(e)^(upright(i) theta)$])
  content((p.at(0) + d.at(0) - 0.34, p.at(1) + d.at(1) + 0.04), anchor: "east", lab(fill: c.orange)[$dif z = upright(i) R upright(e)^(upright(i) theta) dif theta$])
})


#opener(no: 6, title: [複素積分], subtitle: [経路に沿って $f(z) dif z$ を足す])

#goals(time: [70〜90分],
  [複素積分の定義を書き、パラメータ表示で計算できる。原始関数があれば端の値の差で求められ、$overline(z)$ のように原始関数がないと値が経路によることを説明できる],
  [円に沿った $z^n$ の積分を計算し、$integral.cont dif z \/ z = 2 pi upright(i)$ を偏角の変化で説明できる],
  [積分の大きさを、$|f|$ を押さえる数 $M$ と曲線の長さ $L$ の積 $M L$ で見積もれる],
)

#prereq[第4巻第9節「線積分と仕事」、第2巻第7節「オイラーの公式」、第1節「複素平面」、第2節「多価関数」、第3節「正則関数」、第5節「対数関数の主値」（6つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第4巻では、力 $bold(F)$ を経路に沿って足し合わせる線積分で、仕事を計算しました。複素関数でも、平面の上の曲線に沿って値を足し合わせる積分を考えられます。

この節で作る積分は、ここから先の主役です。第7節では、閉じた曲線とその内側の全体で正則な関数なら、1周の積分が0になることを見ます。

第10節ではそれを使って積分を「特別な点だけで決まる量」に置きかえ、第11節・第12節では実数の積分や振動の応答の計算に使います。

どれも、この節の定義と、積分 $integral.cont dif z \/ z = 2 pi upright(i)$ の上に立っています。

#recall(src: [第4巻第9節・第2巻第7節・第1節・第2節・第3節・第5節])[
  - 線積分：曲線 $C$ を $bold(r)(t)$（$a <= t <= b$）と表して、次のように計算しました。
    $ integral_C bold(F) dot dif bold(r) = integral_a^b bold(F)(bold(r)(t)) dot bold(r)'(t) dif t $
  - オイラーの公式：$upright(e)^(upright(i) theta) = cos theta + upright(i) sin theta$。$theta$ で微分すると $(dif \/ upright(d) theta) upright(e)^(upright(i) theta) = upright(i) upright(e)^(upright(i) theta)$ です。
  - 絶対値：積では $|z_1 z_2| = |z_1| |z_2|$ です。和では $|z_1 + z_2| <= |z_1| + |z_2|$ で、これを三角不等式と呼びます（三角形の2辺の和は、残りの1辺より長い）。
  - 正則：領域（ひと続きで、境目を含まない部分）のすべての点で微分可能なことでした。正則な $F$ は、$F(z + h) - F(z) approx F'(z) h$（$h$ は小さな複素数）を満たします。
  - 対数：$log z = ln |z| + upright(i) arg z$ は多価で、原点のまわりを反時計回りに1周すると、偏角が $2 pi$ だけ進みます。負の実軸と原点を除いたところでは、主値 $op("Log") z$ が1価の（各点で値が1つに決まる）正則な関数で、$(op("Log") z)' = 1 \/ z$ でした。
]

#part[複素積分の定義]

平面の上の曲線 $C$ に沿って、$f(z)$ を足し合わせます。$C$ を細かく分けて、分け目の点を始点から順に $z_0, z_1, dots, z_N$ とします。

小さな1歩 $Delta z_k = z_k - z_(k - 1)$（複素数）に、その場所の値 $f(z_k)$ をかけて足し合わせ、分け方を細かくした極限を
$ integral_C f(z) dif z = lim sum_(k = 1)^N f(z_k) Delta z_k $
と書きます。実数の積分の「高さ $times$ 幅」の幅が、複素数の1歩 $Delta z_k$ に変わったものです。1歩 $Delta z_k$ は向きをもつ複素数なので、$f(z_k)$ にかけると、$f(z_k)$ の矢印が $Delta z_k$ の偏角だけ回り、長さが $|Delta z_k|$ 倍になります（第1節のかけ算）。

計算には、パラメータ表示を使います。曲線を $z(t) = x(t) + upright(i) y(t)$（$a <= t <= b$）と表すと、1歩は $Delta z approx z'(t) Delta t$ です。ここで $z'(t) = x'(t) + upright(i) y'(t)$ は、実部と虚部をそれぞれ $t$ で微分したものです。そこで、次のように定義します。

#definition(title: [定義　複素積分])[
  曲線 $C$ が $z(t)$（$a <= t <= b$）とパラメータ表示されるとき
  $ integral_C f(z) dif z = integral_a^b f(z(t)) thin z'(t) dif t $
  を、$C$ に沿った $f$ の#strong[複素積分]（complex integral）と呼びます。

  $z'(t) = x'(t) + upright(i) y'(t)$ です。右辺は実数 $t$ についての積分で、実部と虚部をそれぞれ積分します。
]

折れ曲がる曲線では、なめらかにつながった部分に分けて、それぞれの積分を足します。定義の和の式から、$f + g$ の積分は $f$ の積分と $g$ の積分の和になり、定数 $c$ をかけた関数の積分は $c$ 倍になります。

曲線を逆向きにたどると、1歩 $Delta z_k$ がすべて逆向きになるので、積分は符号が変わります。閉じた曲線を1周する積分は $integral.cont_C$ と書き、とくに断らなければ、#strong[内側を左に見て進む向き]（円なら反時計回り）にたどります。

実部と虚部に分けると、第4巻の線積分とのつながりが見えます。$f = u + upright(i) v$ と $dif z = upright(d) x + upright(i) dif y$ のかけ算を展開すると
$ f dif z = (u dif x - v dif y) + upright(i) (v dif x + u dif y) $
なので、複素積分は、実数の線積分2本を組にしたものです。
$ integral_C f dif z = integral_C (u dif x - v dif y) + upright(i) integral_C (v dif x + u dif y) $
この2本が物理で何を表すかは、第7節で見ます。

#part[経路によるか、よらないか]

始点と終点が同じでも、経路が違えば積分の値は違うのでしょうか。2つの関数で、0から $1 + upright(i)$ への2本の経路（図6.1）を比べます。

#zu("6.1", fig61, [0から $1+upright(i)$ まで、経路Aは直線で結びます。経路Bは実軸に沿って1まで進み、そこから真上へ向かいます。])

#example("read-11",split:false,title: [$f = z$ の場合])[
  #strong[経路A]：$z(t) = (1 + upright(i)) t$（$0 <= t <= 1$）、$z'(t) = 1 + upright(i)$ なので
  $ integral_0^1 (1 + upright(i)) t dot (1 + upright(i)) dif t = (1 + upright(i))^2 integral_0^1 t dif t = 2 upright(i) dot 1/2 = upright(i) $
  です（$(1 + upright(i))^2 = 1 + 2 upright(i) - 1 = 2 upright(i)$）。

  #strong[経路B]：前半は $z = t$、$z' = 1$ で $integral_0^1 t dif t = 1 \/ 2$ です。後半は $z = 1 + upright(i) t$、$z' = upright(i)$ で
  $ integral_0^1 (1 + upright(i) t) upright(i) dif t = upright(i) (1 + upright(i)/2) = upright(i) - 1/2 $
  です。合わせて $1 \/ 2 + upright(i) - 1 \/ 2 = upright(i)$ で、経路Aと同じです。
]

#example("read-12",split:false,title: [$f = overline(z)$ の場合])[
  #strong[経路A]：$overline(z) = (1 - upright(i)) t$ なので、$(1 - upright(i))(1 + upright(i)) integral_0^1 t dif t = 2 dot 1 \/ 2 = 1$ です。

  #strong[経路B]：前半は $overline(z) = t$ で $1 \/ 2$、後半は $overline(z) = 1 - upright(i) t$ で
  $ integral_0^1 (1 - upright(i) t) upright(i) dif t = upright(i) (1 - upright(i)/2) = upright(i) + 1/2 $
  です。合わせて $1 + upright(i)$ で、経路Aの1と違います。
]

$z$ の積分は経路によらず、$overline(z)$ の積分は経路によりました。違いは、#strong[原始関数]（微分すると $f$ になる、1価の正則な関数）があるかどうかです。

#block(breakable:false)[
#step(1, [原始関数があれば、積分は端の値の差])[
  曲線 $C$ を含む領域で、1価の正則な関数 $F$ が $F' = f$ を満たすとします。曲線の上を $t$ から $t + Delta t$ へ進むと、$z$ は $Delta z approx z'(t) Delta t$ だけ動きます。

  $F(z + Delta z) - F(z) approx F'(z) Delta z$ にこれを入れると、$F(z(t + Delta t)) - F(z(t)) approx F'(z(t)) thin z'(t) Delta t$ です。両辺を $Delta t$ で割り、$Delta t -> 0$ とすると
  $ (dif)/(dif t) F(z(t)) = F'(z(t)) thin z'(t) = f(z(t)) thin z'(t) $
  です。右辺は、複素積分の定義の中身そのものです。だから、両辺を $t$ で $a$ から $b$ まで積分すると
  $ integral_C f(z) dif z = F(z(b)) - F(z(a)) $
  です。積分は、終点と始点での $F$ の値だけで決まり、途中の経路によりません。
]
]

$f = z$ なら $F = z^2 \/ 2$ が平面全体で原始関数で、$F(1 + upright(i)) - F(0) = (2 upright(i)) \/ 2 = upright(i)$ です。#study-ref("read-11")[解説例「$f = z$ の場合」]の答えと一致します。いっぽう $overline(z)$ には、平面全体（経路Aと経路Bを両方含む領域）で原始関数がありません。

もしあれば、2本の経路の積分は等しいはずですが、#study-ref("read-12")[解説例「$f = overline(z)$ の場合」]では違ったからです。

#theorem(title: [定理　原始関数と積分])[
  曲線 $C$ を含む領域で、$f$ に1価の（各点で値が1つに決まる）正則な原始関数 $F$（$F' = f$）があれば
  $ integral_C f(z) dif z = F(#text[終点]) - F(#text[始点]) $
  です。とくに、$C$ が閉じた曲線なら、終点と始点は同じ点で、そこでの $F$ の値も1つなので、積分は0です。
]

#part[円に沿った $z^n$ の積分]

これから何度も使う積分を計算します。$n$ を整数として、原点を中心とする半径 $R$ の円 $C$ を反時計回りに1周する積分 $integral.cont_C z^n dif z$ です。

#step(2, [円をパラメータ表示する])[
  $z = R upright(e)^(upright(i) theta)$（$0 <= theta <= 2 pi$）とすると、$theta$ を0から $2 pi$ まで動かすと $z$ は円を反時計回りに進み、$dif z \/ upright(d) theta = upright(i) R upright(e)^(upright(i) theta)$ です。1歩 $dif z$ は、半径の矢印 $z$ を $upright(i)$ 倍、つまり $90 degree$ 左へ（反時計回りに）回した向きで、円の接線の向きです（図6.2）。
]

#zu("6.2", fig62, [円 $|z|=R$ の上で偏角をわずかに大きくします。$dif z$ は半径の矢印 $z$ を左に $90 degree$ 回した向きで、長さは $R dif theta$ です。])

#step(3, [積分を計算する])[
  定義に入れて、指数法則でまとめます。
  $ integral.cont_C z^n dif z = integral_0^(2 pi) R^n upright(e)^(upright(i) n theta) dot upright(i) R upright(e)^(upright(i) theta) dif theta = upright(i) R^(n + 1) integral_0^(2 pi) upright(e)^(upright(i) (n + 1) theta) dif theta $
  $k = n + 1$ が0でなければ、$upright(e)^(upright(i) k theta)$ の $theta$ についての原始関数 $upright(e)^(upright(i) k theta) \/ (upright(i) k)$（$theta$ で微分すると $upright(e)^(upright(i) k theta)$）を使って
  $ integral_0^(2 pi) upright(e)^(upright(i) k theta) dif theta = (upright(e)^(2 pi upright(i) k) - 1)/(upright(i) k) = 0 $
  です（$k$ は整数なので $upright(e)^(2 pi upright(i) k) = 1$）。$k = 0$、つまり $n = -1$ なら、中身は1なので、$theta$ についての積分は $2 pi$ です。

  前の因子 $upright(i) R^(n + 1)$ は、$n = -1$ なら $upright(i) R^0 = upright(i)$ です。だから $integral.cont_C dif z \/ z = upright(i) times 2 pi = 2 pi upright(i)$ で、$R$ が消えるので、値は半径によりません。
]

#theorem(title: [定理　円に沿った $z^n$ の積分])[
  $n$ を整数、$C$ を円 $|z| = R$（反時計回り）とすると
  $ integral.cont_C z^n dif z = cases(2 pi upright(i) & quad (n = -1), 0 & quad (n != -1)) $
  です。値は半径 $R$ によりません。中心を $z_0$ にずらした円 $|z - z_0| = R$ でも、$(z - z_0)^n$ について同じ結果です（$z = z_0 + R upright(e)^(upright(i) theta)$ として同じ計算になります）。
]

#readeq[
  - #strong[意味]：$n != -1$ なら、$z^(n + 1) \/ (n + 1)$ が原点を除いた平面（円を含む領域）で1価の原始関数なので、1周の積分は0です（定理「原始関数と積分」）。$n = -1$ では、原始関数の候補 $log z$ が円を含む領域で1価に決められず、定理は使えません。そこで、円に沿って偏角 $theta$ を連続に増やしながら $log z = ln R + upright(i) theta$ を追うと、微小な変化 $upright(i) dif theta$ は $dif z \/ z$ と同じです（$dif z = upright(i) z dif theta$）。だから1周の積分は、1周での $log z$ の変化量 $(ln R + 2 pi upright(i)) - ln R = 2 pi upright(i)$ です。
  - #strong[符号]：時計回りでは、1歩がすべて逆向きになり（偏角は $2 pi$ 減り）、$-2 pi upright(i)$ です。
  - #strong[単位]：$z$ が長さなら $dif z \/ z$ は単位のない数で、答え $2 pi upright(i)$ に単位がないことと合います。
  - #strong[確かめ]：$n = 0$ なら、$integral.cont dif z$ は1歩 $Delta z_k$ をすべて足したもので、閉じた曲線では出発点に戻るので、和は（終点）−（始点）$= 0$ です。定理の値0と合っています。
]

#misread[
  「$1 \/ z$ は原点以外で正則だから、原点を通らない円なら、どんな円でも1周の積分は0」は誤りです。

  原始関数の定理を使うには、#strong[曲線を含む領域で1価の原始関数]が必要です。原点を囲む円では、$1 \/ z$ の原始関数の候補 $log z$ が、円を1周すると $2 pi upright(i)$ ずれます。

  主値 $op("Log") z$ のように値を1つに選ぶと、こんどは円が切れ目（負の実軸）を横切るところでとびます。

  円を含む領域で1価には決められず、この「ずれ」が積分の値 $2 pi upright(i)$ として残ります。原点を囲まない円、たとえば $|z - 2| = 1$ は、負の実軸と原点を除いたところにすっぽり入り、そこでは $op("Log") z$ が1価の原始関数なので、積分は0です。
]

#part[積分の大きさを見積もる]

値が計算できない積分でも、その大きさなら、関数の大きさと曲線の長さで上から押さえられます。第11節で、大きな半円の上の積分が0に近づくことを示すのに使います。

#theorem(title: [定理　積分の大きさの見積もり])[
  曲線 $C$ の長さを $L$ とします。$C$ の上のすべての点で $|f(z)| <= M$ となる数 $M$ があれば
  $ lr(|integral_C f(z) dif z|) <= M L $
  です。$M$ に、$C$ の上での $|f|$ の最大値をとると、右辺がいちばん小さくなります。
]

理由は、足し合わせの式で、和の絶対値は絶対値の和以下だからです（三角不等式を2つずつ繰り返し使うと、何個の和でも成り立ちます）。また、積の絶対値は絶対値の積です（第1節）。
$ lr(|sum_k f(z_k) Delta z_k|) <= sum_k |f(z_k)| |Delta z_k| <= M sum_k |Delta z_k| $
最後の和 $sum_k |Delta z_k|$ は、曲線に沿って引いた折れ線の長さで、どの分け方でも $L$ 以下です（弦は弧より短いからです）。

だから、どの分け方でも左辺は $M L$ 以下で、分け方を細かくした極限でも $lr(|integral_C f dif z|) <= M L$ です。

#example("read-13",split:false,title: [大きな半円の上の積分])[
  $C_R$ を、原点を中心とし、上半分の平面にある半径 $R$（$R > 1$）の半円の弧とし、$f(z) = 1 \/ (z^2 + 1)$ の積分を見積もります。

  弧の長さは $L = pi R$ です。弧の上では $|z| = R$ なので、$|z^2| = |z|^2 = R^2$ です。$z^2$ を $(z^2 + 1)$ と $(-1)$ の和と見て三角不等式を使うと、$|z^2| <= |z^2 + 1| + 1$ です。1を左辺へ移すと
  $ |z^2 + 1| >= |z^2| - 1 = R^2 - 1 $
  です。だから弧の上のすべての点で $|f| <= 1 \/ (R^2 - 1)$ で、これを $M$ にとると
  $ lr(|integral_(C_R) (dif z)/(z^2 + 1)|) <= (pi R)/(R^2 - 1) $
  です。$R$ を大きくすると、右辺は $pi \/ R$ のように0へ近づきます。分母が $R^2$ で大きくなるのに、弧の長さは $R$ でしか伸びないからです。
]

#summary[複素積分は $f(z) dif z$ の足し合わせで、1価の原始関数があれば端の値の差です。\ 円を1周する $z^n$ の積分は、$n = -1$ のときだけ $2 pi upright(i)$、ほかは0です。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  0から $2 upright(i)$ までの積分を考えます。(1)〜(3) では、$z^2$ の積分を3つの方法で求めてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　虚軸に沿ってまっすぐ進む経路（$z = upright(i) t$、$0 <= t <= 2$）],
    [(2)　実軸を0から2まで進み、円 $|z| = 2$ に沿って反時計回りに $2 upright(i)$ まで進む経路],
    [(3)　原始関数 $z^3 \/ 3$ を使う方法],
    [(4)　$overline(z)$ についても、(1) と (2) の経路で積分してください。値が違うことから、$overline(z)$ には平面全体で原始関数がないことを説明してください。],
  )
]

#exercise("s6.2", [6.2])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　円 $|z| = 1$ を反時計回りに1周する積分 $integral.cont thin (1 \/ z + 3 z + 1 \/ z^2) dif z$ を求めてください。],
    [(2)　円 $|z - 1| = 2$ を#strong[時計回り]に1周する積分 $integral.cont dif z \/ (z - 1)$ を求め、答えの符号を、$z - 1$ の偏角が1周でどう変わるかを使って説明してください。],
  )
]

#exercise("s6.3", [6.3])[
  $C_R$ を、原点を中心とし、上半分の平面にある半径 $R$（$R > 2$）の半円の弧とします。弧を $R$ から $-R$ まで進みます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$z = x + upright(i) y$ で $y >= 0$ なら、$|upright(e)^(upright(i) z)| <= 1$ であることを示してください。],
    [(2)　$lr(|integral_(C_R) upright(e)^(upright(i) z) \/ (z^2 + 4) dif z|) <= pi R \/ (R^2 - 4)$ を示し、$R -> infinity$ でこの積分が0に近づくことを説明してください。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([複素積分を、パラメータ表示で計算できる], [#box[複素積分の定義]、#box[#study-ref("read-11")[解説例「$f = z$ の場合」]]と#box[#study-ref("read-12")[解説例「$f = overline(z)$ の場合」]]、#box[確認問題6.1]]),
  ([原始関数があれば積分が端の値の差になることを導き、$overline(z)$ に平面全体で原始関数がない理由を言える], [#box[ステップ1]、#box[定理「原始関数と積分」]、#box[確認問題6.1(4)]]),
  ([円に沿った $z^n$ の積分を計算し、$integral.cont dif z \/ z = 2 pi upright(i)$ になる理由を、偏角の変化で説明できる], [#box[ステップ2・3]、#box[式を読む]、#box[確認問題6.2(2)]]),
  ([積分の大きさを $M L$ で見積もれる], [#box[積分の大きさを見積もる]、#box[確認問題6.3]]),
)

#nextsec([第7節　コーシーの積分定理])[
  この節では、1価の原始関数があれば、閉じた経路の積分が0になることを見ました。ところが $1 \/ z$ の例のように、曲線の上で正則なだけでは、0になるとは限りません。

  次の節では、第16巻のグリーンの定理とコーシー-リーマンの関係式から、#strong[閉じた曲線とその内側の全体で正則なら]積分は0になることを示します。

  $1 \/ z$ の積分が「原点が中にあるかどうか」で変わる理由も、そこでわかります。
]
]
