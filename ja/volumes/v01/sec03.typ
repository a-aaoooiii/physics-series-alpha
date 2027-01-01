#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：積の微分を長方形の面積で見る
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (F, G, dF, dG) = (3.2, 2.0, 1.05, 0.55)
  rect((0, 0), (F, G), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  rect((F, 0), (F + dF, G), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  rect((0, G), (F, G + dG), fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt))
  rect((F, G), (F + dF, G + dG), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((F / 2, G / 2), lab(fill: c.blue)[$f g$])
  content((F + dF / 2, G / 2), lab(fill: c.orange)[$Delta f dot g$])
  content((F / 2, G + dG / 2), lab(fill: c.green)[$f dot Delta g$])
  content((F + dF + 0.12, G + dG / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta f dot Delta g$（とても小さい）])
  // 辺の長さ
  content((F / 2, -0.12), anchor: "north", lab(fill: c.sub)[$f$])
  content((F + dF / 2, -0.12), anchor: "north", lab(fill: c.sub)[$Delta f$])
  content((-0.12, G / 2), anchor: "east", lab(fill: c.sub)[$g$])
  content((-0.12, G + dG / 2), anchor: "east", lab(fill: c.sub)[$Delta g$])
})

// 図3.2：道路を走る車と、道路から離れた観測者
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 例題の a = 30 m、t = 2 s（v t = 40 m）の縮尺で描く（30・40・50 の直角三角形）
  let s = 0.08
  line((-0.6, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 1.6pt))
  content((4.65, 0), anchor: "west", lab(fill: c.sub)[道路])
  let O = (0, -30 * s)
  let C = (40 * s, 0)
  circle(O, radius: 0.08, fill: c.orange, stroke: none)
  content((O.at(0) - 0.15, O.at(1)), anchor: "east", lab(fill: c.orange)[観測者])
  line(O, (0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.08, O.at(1) / 2), anchor: "west", lab[$a$])
  rect((C.at(0) - 0.3, 0.06), (C.at(0) + 0.3, 0.36), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt), radius: 2pt)
  arr((C.at(0) + 0.4, 0.21), (C.at(0) + 1.1, 0.21), color: c.blue)
  content((C.at(0) + 1.15, 0.21), anchor: "west", lab(fill: c.blue)[$v$])
  line(O, C, stroke: (paint: c.red, thickness: 1pt))
  content(((O.at(0) + C.at(0)) / 2 + 0.12, (O.at(1) + C.at(1)) / 2 - 0.08), anchor: "north-west", lab(fill: c.red)[$L(t)$])
  line((0, 0.5), (C.at(0), 0.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((C.at(0) / 2, 0.58), anchor: "south", lab[$v t$])
  content((-0.08, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$t = 0$ の位置])
})

#opener(no: 3, title: [微分の計算規則], subtitle: [積・商・関数の中の関数を微分する])

#goals(time: [70〜90分],
  [#strong[積の微分]と#strong[商の微分]の規則を定義から導き、使える],
  [#strong[合成関数の微分]を「変化の割合のかけ算」として説明し、使える],
  [$sqrt(t)$ を定義から微分し、3つの規則と組み合わせて、根号を含む式や距離の変わる速さを計算できる],
)

#prereq[第2節（極限、導関数、$t^n$ の導関数、足し算と定数倍の規則）、高校の数学「指数の拡張」「関数の極限」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

まっすぐな道路を車が一定の速さで走っています。車は道路から少し離れて立つ観測者の前を通り過ぎ、遠ざかっていきます。

車の速さが 20 m/s なら、通り過ぎた直後から観測者と車の距離も毎秒 20 m ずつ伸びるでしょうか。

観測者から道路までの距離を $a$、車の速さを $v$ とします。車が観測者にいちばん近い点を通ってから $t$ 秒後、三平方の定理から観測者と車の距離は $sqrt(a^2+v^2 t^2)$ です。

距離を微分すれば答えが出ます。ところが、根号の中にもう1つ式が入っています。第2節の多項式の微分だけでは、ここで手が止まります。

そこで、関数を掛ける、割る、別の関数に入れる、という3つの場合を調べます。最後に平方根の微分も求めて、車の話に戻りましょう。

#recall(src: [第2節・高校の数学])[
  - 導関数：$f'(t) = lim_(h -> 0) (f(t + h) - f(t)) \/ h$ です。$dif f \/ upright(d) t$ とも書きます。
  - $t$ のべき：自然数 $n$ について $(t^n)' = n t^(n-1)$、定数の導関数は0です。
  - 足し算と定数倍：$(a f + b g)' = a f' + b g'$（$a$、$b$ は定数）です。
  - 指数：$t > 0$ のとき、$t^(-n) = 1 \/ t^n$、$t^(1 \/ 2) = sqrt(t)$、$t^(p \/ q) = (t^(1 \/ q))^p$ です。指数の法則 $t^a t^b = t^(a + b)$ は、有理数の指数でも成り立ちます。
  - 極限の積と商：$A -> a$、$B -> b$ なら $A B -> a b$ です。$b != 0$ なら $A \/ B -> a \/ b$ です。
]

#part[積の微分と商の微分]

#step(1, [積の変化を分ける])[
  2つの関数の積 $f(t) g(t)$ の導関数を求めます。時刻が $t$ から $t + h$ に進むあいだの $f$ と $g$ の変化を、次のように書きます。
  $ Delta f = f(t + h) - f(t), quad Delta g = g(t + h) - g(t) $
  時刻 $t$ での値を $f$、$g$ と短く書くと、$f(t + h) = f + Delta f$、$g(t + h) = g + Delta g$ です。積の変化は
  $ (f + Delta f)(g + Delta g) - f g = Delta f dot g + f dot Delta g + Delta f dot Delta g $
  です。図3.1のように、$f$ と $g$ を長方形の2辺と見ると、面積の増えた分は3つの細い長方形に分かれます。
]

#zu("3.1", fig31, [横 $f$、縦 $g$ の長方形の面積が積 $f g$。辺が $Delta f$、$Delta g$ だけのびると、面積は3つの部分だけ増える。右上の $Delta f dot Delta g$ は、小さな量どうしの積で、ほかの2つよりずっと小さい。])

#step(2, [$h$ で割って極限をとる])[
  積の変化を $h$ で割ると
  $ (Delta f dot g + f dot Delta g + Delta f dot Delta g) / h = (Delta f) / h dot g + f dot (Delta g) / h + (Delta f) / h dot Delta g $
  です。$f$ と $g$ は $t$ で微分できるとします。すると $h -> 0$ で、$Delta f \/ h -> f'$、$Delta g \/ h -> g'$ です。第3項 $(Delta f \/ h) dot Delta g$ だけ、$Delta g$ が $h$ で割られずに残っています。

  この $Delta g$ がどこに近づくかを先に調べます。
  $ Delta g = (Delta g)/h dot h -> g' dot 0 = 0 $
  そこで第3項に戻ると、$(Delta f \/ h) dot Delta g -> f' dot 0 = 0$ です。第1項と第2項が残り、次の#strong[積の微分]（product rule）の規則が出ます。
]

#theorem(title: [積の微分])[
  $f$ と $g$ が $t$ で微分できるとき
  $ (f g)' = f' g + f g' $
]

#readeq[
  - #strong[意味]：積の変化の割合は、「$f$ だけが変わった分」と「$g$ だけが変わった分」の和です。両方が同時に変わった分（図3.1の右上）は、$h -> 0$ で変化の割合に残りません。
  - #strong[符号]：$f$、$g$ が正のとき、両方が増えれば（$f' > 0$、$g' > 0$）積も増えます。片方が増えて片方が減るときは、2つの項の大小で決まります。
  - #strong[単位]：$f'g$ と $f g'$ は、どちらも「$f$ の単位 $times$ $g$ の単位 $div$ 時間の単位」で、そろっています。
  - #strong[確かめ]：$f = g = t$ とすると $(t dot t)' = 1 dot t + t dot 1 = 2 t$ で、第2節の $(t^2)' = 2 t$ に一致します。
]

#misread[
  「積の微分は、微分の積 $f' g'$」は誤りです。$f = g = t$ で試すと、$f' g' = 1 dot 1 = 1$ ですが、正しい答えは $(t^2)' = 2 t$ です。迷ったら、このように簡単な関数で確かめましょう。
]

次は、商の微分です。

#step(3, [逆数の導関数])[
  まず、$1 \/ g$ の導関数を求めます（$g(t) != 0$ とします）。ステップ2で見たとおり、$g$ が微分できれば $h -> 0$ で $Delta g -> 0$、つまり $g(t + h) -> g(t)$ です。

  $g(t) != 0$ なので、$h$ が十分小さければ $g(t + h)$ も0ではありません。そこで通分すると
  $ 1 / g(t + h) - 1 / g(t) = (g(t) - g(t + h)) / (g(t + h) g(t)) = - (Delta g) / (g(t + h) g(t)) $
  です。$h$ で割って
  $ (1 \/ g(t + h) - 1 \/ g(t)) / h = - (Delta g) / h dot 1 / (g(t + h) g(t)) $
  となります。$h -> 0$ で、$Delta g \/ h -> g'$、$g(t + h) -> g(t)$ なので、極限は $-g' \/ g^2$ です。
]

商 $f \/ g$ は、$f$ と $1 \/ g$ の積なので、積の微分を使うと
$ (f / g)' = f' dot 1 / g + f dot (- g' / g^2) = (f' g - f g') / g^2 $
です。これを#strong[商の微分]（quotient rule）と呼びます。

#theorem(title: [商の微分])[
  $f$ と $g$ が微分でき、$g != 0$ のところで
  $ (1 / g)' = - g' / g^2, quad (f / g)' = (f' g - f g') / g^2 $
]

#readeq[
  - #strong[意味]：$f$、$g$ が正なら、分子の $f$ が増えると商は増え、分母の $g$ が増えると商は減ります。分子の $f' g$ と $- f g'$ が、それぞれを表します。
  - #strong[符号]：$f$、$g$ が正で、$f$ が増え（$f' > 0$）、$g$ が減る（$g' < 0$）なら、2つの項はどちらも正で、商は増えます。
  - #strong[単位]：$(f' g - f g') \/ g^2$ は「$f$ の単位 $div$ $g$ の単位 $div$ 時間の単位」で、$f \/ g$ を時間で微分したものの単位と一致します。
  - #strong[確かめ]：$g = 1$（定数）なら $g' = 0$ で、$(f \/ 1)' = f'$ に戻ります。$f = g = t$ なら $(1 dot t - t dot 1) \/ t^2 = 0$ で、$t \/ t = 1$（定数）の導関数 0 と一致します。
]

たとえば $1 \/ t^n$（$n$ は自然数、$t != 0$）は
$ (1 / t^n)' = - (n t^(n-1)) / t^(2 n) = - n t^(-n-1) $
です。$1 \/ t^n = t^(-n)$ と書くと、これは $(t^(-n))' = (-n) t^(-n-1)$ で、第2節の $(t^n)' = n t^(n-1)$ が、負の整数のべきにもそのまま成り立つことがわかります。

#exercise("E3-3", [行って戻ってくる運動],kind:[例題])[
時刻 $t$（秒）での位置 $x$（m）が $x(t)=t\/(1+t^2)$ で与えられます。$t>=0$ とします。速度を求め、折り返す位置と時刻を調べましょう。その後、原点に戻る時刻はありますか。
]

#part[合成関数の微分]

#step(4, [関数の中の関数])[
  $(1 + t^2)^5$ は、まず $u = 1 + t^2$ を計算し、その $u$ を5乗したものです。このように、ある関数 $u = g(t)$ の値を、別の関数 $y = f(u)$ に入れたもの $y = f(g(t))$ を、#strong[合成関数]（composite function）と呼びます。

  $g$ を中の関数、$f$ を外の関数と呼ぶことにします。

  合成関数の変化の割合を考えます。$t$ が $h$ だけ進むと、$u$ が $Delta u = g(t + h) - g(t)$ だけ変わり、その結果 $y$ が $Delta y = f(u + Delta u) - f(u)$ だけ変わります。$Delta u != 0$ なら
  $ (Delta y) / h = (Delta y) / (Delta u) dot (Delta u) / h $
  と書けます。$h -> 0$ のとき、ステップ2の $Delta g$ と同じ理由で
  $ Delta u = (Delta u) / h dot h -> g'(t) dot 0 = 0 $
  です。そのため $Delta y \/ Delta u -> f'(u)$、$Delta u \/ h -> g'(t)$ です。
]

#theorem(title: [合成関数の微分])[
  $y = f(u)$、$u = g(t)$ で、$g$ が $t$ で、$f$ がその $u = g(t)$ で微分できるとき
  $ (dif y) / (dif t) = (dif y) / (dif u) dot (dif u) / (dif t), quad "つまり" quad (f(g(t)))' = f'(g(t)) dot g'(t) $
  です。これを#strong[合成関数の微分]（chain rule、連鎖律）と呼びます。
]

#readeq[
  - #strong[意味]：変化の割合のかけ算です。$u$ が $t$ の3倍の割合で変わり、$y$ が $u$ の2倍の割合で変わるなら、$y$ は $t$ の $2 times 3 = 6$ 倍の割合で変わります。
  - #strong[符号]：2つの割合の符号の積です。$u$ が増えるとき $y$ が減る（$dif y \/ upright(d) u < 0$）なら、$u$ が増えている時刻には $y$ は減っています。
  - #strong[単位]：（$y$ の単位 $div$ $u$ の単位）×（$u$ の単位 $div$ $t$ の単位）$=$ $y$ の単位 $div$ $t$ の単位で、左辺と一致します。
  - #strong[確かめ]：$(1 + t^2)^2$ を、規則で微分した結果（左）と、展開してから微分した結果（右）を比べると
    $ 2 (1 + t^2) dot 2 t = 4 t + 4 t^3, quad (1 + 2 t^2 + t^4)' = 4 t + 4 t^3 $
    で、一致します。
]

$dif y \/ upright(d) u dot dif u \/ upright(d) t$ は、分数のように $dif u$ を「約分」すると $dif y \/ upright(d) t$ になります。第2節で、$dif x \/ upright(d) t$ は分数ではないが分数のように扱える場面がある、と書いたのは、たとえばこの式のことです。

#stuck[
  #qa(
    [ステップ4では $Delta u != 0$ として $Delta u$ で割りました。$h$ をどんなに小さくしても、$Delta u = 0$ になってしまう $h$ がある場合（たとえば中の関数が一定のとき）はどうなりますか。],
    [割り算を使わない形に直せば、その場合も含めて示せます。$u$ の小さな変化を $k$ として
    $ epsilon(k) = (f(u + k) - f(u)) / k - f'(u) quad (k != 0), quad epsilon(0) = 0 $
    と決めます。$f'(u)$ の定義から、$k -> 0$ で $epsilon(k) -> 0$ です。すると $k = 0$ も含めて $f(u + k) - f(u) = (f'(u) + epsilon(k)) k$ が成り立ちます。$k = Delta u$ を入れて $h$ で割ると
    $ (Delta y) / h = (f'(u) + epsilon(Delta u)) (Delta u) / h $
    となり、この式には $Delta u$ での割り算がありません。$h$ を0に近づけると、$Delta u$ も0に近づくので $epsilon(Delta u)$ は0に、$Delta u \/ h$ は $g'(t)$ に近づきます。したがって、同じ規則 $f'(u) g'(t)$ が出ます。],
  )
]

#example("read-3",title: [合成関数の微分を使う])[
  (1)　$y = (1 + t^2)^5$：$u = 1 + t^2$、$y = u^5$ とすると、$dif y \/ upright(d) u = 5 u^4$、$dif u \/ upright(d) t = 2 t$ なので
  $ (dif y) / (dif t) = 5 (1 + t^2)^4 dot 2 t = 10 t (1 + t^2)^4 $

  (2)　$y = 1 \/ (1 + t^2)$：$y = u^(-1)$ とすると $dif y \/ upright(d) u = -u^(-2)$ なので
  $ (dif y) / (dif t) = - 1 / (1 + t^2)^2 dot 2 t = - (2 t) / (1 + t^2)^2 $
  です。商の微分で $(1 \/ g)' = -g' \/ g^2$ を使っても、同じ答えになります。

  (3)　速度 $v(t)$ がどんな関数かわからなくても、$v^2$ の導関数は書けます。$u = v(t)$、$y = u^2$ とすると
  $ (dif) / (dif t) (v^2) = 2 v (dif v) / (dif t) $
  です。中の関数がわからなくても使えるのが、この規則の強いところです。
]

#misread[
  合成関数の微分で、中の関数の導関数をかけ忘れる誤りがとても多いです。たとえば $((3 t - 1)^4)'$ を $4 (3 t - 1)^3$ とするのは誤りで、正しくは次のとおりです。
  $ ((3 t - 1)^4)' = 4 (3 t - 1)^3 dot 3 = 12 (3 t - 1)^3 $「外を微分して、中の微分をかける」と唱えながら計算しましょう。
]

#part[根号の微分と、規則の組み合わせ]

#step(5, [$sqrt(t)$ の導関数])[
  $sqrt(t)$（$t > 0$）を定義どおりに微分します。定義の分数 $(sqrt(t + h) - sqrt(t)) \/ h$ の分子は根号の差なので、このままでは $h$ で約分できません。

  そこで、分子と分母に $sqrt(t + h) + sqrt(t)$ をかけます。すると分子は $(sqrt(t + h))^2 - (sqrt(t))^2 = h$ に変わります。
  $ (sqrt(t + h) - sqrt(t)) / h = ((sqrt(t + h) - sqrt(t))(sqrt(t + h) + sqrt(t))) / (h (sqrt(t + h) + sqrt(t))) = h / (h (sqrt(t + h) + sqrt(t))) = 1 / (sqrt(t + h) + sqrt(t)) $
  $h -> 0$ で分母は $2 sqrt(t)$ に近づくので
  $ (dif) / (dif t) sqrt(t) = 1 / (2 sqrt(t)) $
  です。$sqrt(t) = t^(1 \/ 2)$ と書くと、右辺は $(1 \/ 2) t^(-1 \/ 2)$ で、ここでも $(t^r)' = r t^(r - 1)$ の形になっています。
]

この結果と積の微分を組み合わせると、たとえば $t^(3 \/ 2) = t dot t^(1 \/ 2)$ は
$ (t^(3 \/ 2))' = 1 dot t^(1 \/ 2) + t dot 1 / 2 t^(-1 \/ 2) = 3 / 2 t^(1 \/ 2) $
で、やはり $r t^(r-1)$ の形です。

#example("read-4",title: [車が離れていく速さ])[
  まっすぐな道路から $a = 30$~m 離れたところに、観測者が立っています。道路の上の、観測者にいちばん近い点を、車が時刻 $t = 0$ に一定の速さ $v = 20$~m/s で通り過ぎました（図3.2）。

  時刻 $t$ に車は道路に沿って $v t$ 進んでいるので、三平方の定理より、観測者と車の距離は
  $ L(t) = sqrt(a^2 + v^2 t^2) $
  です。車が観測者から離れていく速さは、この距離 $L(t)$ が増える割合です。$t>0$ で $L(t)$ を微分しましょう。$u = a^2 + v^2 t^2$ とおくと $dif u \/ upright(d) t = 2 v^2 t$ なので、合成関数の微分とステップ5から
  $ (dif L) / (dif t) = 1 / (2 sqrt(u)) dot 2 v^2 t = (v^2 t) / sqrt(a^2 + v^2 t^2) $
  です。$t = 2$~s では
  $ (dif L) / (dif t) = (400 times 2) / sqrt(900 + 1600) = 800 / 50 = 16 "m/s" $
  です。車は 20 m/s で走っていますが、観測者から離れていく速さはそれより小さい 16 m/s です。

  なぜ 20 m/s より小さいのでしょうか。距離の変化率の式で、分子の $v^2 t$ を $v dot (v t)$、分母を $L$ と書くと、 $dif L \/ upright(d) t = v dot (v t) \/ L$ です。$(v t) \/ L$ は、図3.2の直角三角形の「道路に沿った辺 $div$ 斜辺」で、1 より小さい数です。

  $t = 2$~s では $40 \/ 50$ なので、離れていく速さは車の速さの $40 \/ 50$ 倍、$20 times 40 \/ 50 = 16$~m/s です。車の進む向きと、観測者から車へ向かう向きがずれているほど、この割合は小さくなります。

  $t$ が大きくなると、$sqrt(a^2 + v^2 t^2)$ はおよそ $v t$ なので、離れていく速さは $v = 20$~m/s に近づきます。
]

#zu("3.2", fig32, [道路から $a$ 離れて立つ観測者と、速さ $v$ で走る車。$t = 0$ に観測者にいちばん近い点を通り過ぎ、時刻 $t$ には $v t$ 先にいる。距離は $L = sqrt(a^2 + v^2 t^2)$。図は、#study-ref("read-4")[解説例「車が離れていく速さ」]の $a = 30$~m、$t = 2$~s（$v t = 40$~m）の縮尺で描いた。])

#summary[積は $(f g)' = f' g + f g'$、商は $(f \/ g)' = (f' g - f g') \/ g^2$ で微分します。\ 合成関数は「外を微分して、中の微分をかける」：$dif y \/ upright(d) t = (dif y \/ upright(d) u)(dif u \/ upright(d) t)$。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = (t^2 + 1)(t^3 - t)$ を積の微分で微分しなさい。また、展開してから微分した結果と一致することを確かめなさい。],
    [(2)　$x = (t^2 - 1) \/ (t^2 + 1)$ を商の微分で微分しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  次の関数を $t$ で微分しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(2 - 5 t)^3$],
    [(2)　$sqrt(1 + t^2)$],
    [(3)　$1 \/ (1 + 2 t)^2$（$t != -1 \/ 2$）],
    [(4)　$t sqrt(1 + t)$（$t > -1$）],
  )
]

#exercise("s3.3", [3.3])[
  ふくらんでいく球形の風船の半径を $r(t)$ とします。体積は $V = (4 \/ 3) pi r^3$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif V \/ upright(d) t$ を、$r$ と $dif r \/ upright(d) t$ で表しなさい。また、その式を「変化の割合のかけ算」として言葉で読みなさい。],
    [(2)　半径が $r(t) = 2 + 0.5 t$（$r$ は cm、$t$ は s）のとき、$t = 2$~s での体積の増える割合を求めなさい。],
    [(3)　(1) の結果の $4 pi r^2$ は、球のどんな量を表していますか。体積の増え方との関係を説明しなさい。],
  )
]

#deepdive[
  $(t^r)' = r t^(r-1)$ は、整数 $r$ と、$r = 1 \/ 2$、$3 \/ 2$ で確かめました。一般の有理数 $r = p \/ q$（$q$ は自然数、$p$ は整数、$t > 0$）でも成り立ちます。

  $y = t^(1 \/ q)$ は $y^q = t$ を満たすので、両辺を $t$ で微分します。左辺は合成関数の微分で $q y^(q-1) dot dif y \/ upright(d) t$、右辺は1なので
  $ (dif y) / (dif t) = 1 / (q y^(q-1)) = 1 / q t^(-(q-1) \/ q) = 1 / q t^(1 \/ q - 1) $
  です（ここでは、$t^(1 \/ q)$ が微分できることを使いました。ステップ5の $sqrt(t)$ と同じように、定義から確かめられます）。

  $t^(p \/ q) = (t^(1 \/ q))^p$ に合成関数の微分を使うと、$p (t^(1 \/ q))^(p-1) dot (1 \/ q) t^(1 \/ q - 1) = (p \/ q) t^(p \/ q - 1)$ です。$r$ が $sqrt(2)$ のような無理数のときの $t^r$ の意味と導関数は、第2巻第2節「指数関数と対数関数」で扱います。
]

#part[要点・関連節]

#clear-check(
  ([積の微分を、変化を3つに分ける考えで導き、使える], [ステップ1・2、図3.1、確認問題3.1(1)]),
  ([逆数の導関数から商の微分を導き、負のべきにも $(t^n)' = n t^(n-1)$ が成り立つことを説明できる], [ステップ3、商の微分、#study-ref("qE3-3")[例題「行って戻ってくる運動」]、確認問題3.1(2)・3.2(3)]),
  ([合成関数の微分を「変化の割合のかけ算」として説明し、中の関数の微分をかけ忘れずに使える], [ステップ4、合成関数の微分、式を読む、確認問題3.2(1)〜(3)・3.3(1)]),
  ([$sqrt(t)$ を定義から微分し、規則を組み合わせて根号を含む式を微分できる], [ステップ5、#study-ref("read-4")[解説例「車が離れていく速さ」]、確認問題3.2(4)]),
)

#nextsec([第4節　加速度と2階微分])[
  速度 $v(t)$ も時刻の関数なので、もう1回微分できます。次の節では、速度の変化の割合である加速度を定義し、「位置を2回微分すると加速度」という関係から、速くなっているのか遅くなっているのかを読み取ります。
]
