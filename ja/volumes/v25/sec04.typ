#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let fig41 = cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  axes2(r: 2.1, pad: 0.15, xl: [$x$], yl: [$y$])
  let su = (paint: c.blue, thickness: 1pt)
  let sv = (paint: c.orange, thickness: 1pt, dash: "dashed")
  // u = x^2 - y^2 = 0 の線（y = ±x）と、v = 2xy = 0 の線（座標軸に重なる）
  line((-1.45, -1.45), (1.45, 1.45), stroke: su)
  line((-1.45, 1.45), (1.45, -1.45), stroke: su)
  line((-1.95, 0), (1.95, 0), stroke: sv)
  line((0, -1.95), (0, 1.95), stroke: sv)
  // u = x^2 - y^2 = k
  for k in (0.6, 1.8) {
    let m = calc.min(calc.sqrt(4 - k), 1.9)
    curve(t => (calc.sqrt(k + t * t), t), -m, m, n: 50, stroke: su)
    curve(t => (-calc.sqrt(k + t * t), t), -m, m, n: 50, stroke: su)
    curve(t => (t, calc.sqrt(k + t * t)), -m, m, n: 50, stroke: su)
    curve(t => (t, -calc.sqrt(k + t * t)), -m, m, n: 50, stroke: su)
  }
  // v = 2xy = k
  for k in (0.6, 1.8, -0.6, -1.8) {
    let a = calc.abs(k) / 4
    curve(t => (t, k / (2 * t)), a, 2.0, n: 60, stroke: sv)
    curve(t => (-t, -k / (2 * t)), a, 2.0, n: 60, stroke: sv)
  }
})

#let fig42 = {
  let pa = cetz.canvas(length: 0.85cm, {
    import cetz.draw: *
    rect((-1.65, -1.65), (1.65, 1.65), stroke: (paint: c.line, thickness: 0.5pt))
    for y in (-1.2, -0.6, 0.0, 0.6, 1.2) {
      line((-1.5, y), (1.5, y), stroke: (paint: c.blue, thickness: 0.9pt))
      arr((-0.15, y), (0.25, y), color: c.blue, w: 0.9pt, s: 0.55)
    }
  })
  let pb = cetz.canvas(length: 0.85cm, {
    import cetz.draw: *
    rect((-1.65, -1.65), (1.65, 1.65), stroke: (paint: c.line, thickness: 0.5pt))
    for k in range(8) {
      let t = k * 45deg
      arr((0.22 * calc.cos(t), 0.22 * calc.sin(t)), (1.45 * calc.cos(t), 1.45 * calc.sin(t)), color: c.blue, w: 0.9pt, s: 0.55)
    }
    circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  })
  let pc = cetz.canvas(length: 0.85cm, {
    import cetz.draw: *
    rect((-1.65, -1.65), (1.65, 1.65), stroke: (paint: c.line, thickness: 0.5pt))
    for r in (0.45, 0.9, 1.4) {
      circle((0, 0), radius: r, stroke: (paint: c.blue, thickness: 0.9pt))
      // 向きを示す短い弧は、円の中心を基準にして円の上に重ねる
      arc((0, 0), start: -8deg, stop: 12deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
      arc((0, 0), start: 172deg, stop: 192deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    }
    circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  })
  grid(columns: 3, column-gutter: 7mm, row-gutter: 4pt, align: center + horizon,
    pa, pb, pc,
    text(size: 9pt)[(a) 一様な流れ $U z$], text(size: 9pt)[(b) 湧き出し $(m \/ 2 pi) log z$], text(size: 9pt)[(c) 渦 $-upright(i) (Gamma \/ 2 pi) log z$])
}

#opener(no: 4, title: [正則関数と平面の場], subtitle: [湧き出しも渦もない平面の流れ])

#goals(time: [70〜90分],
  [正則関数の実部と虚部が調和関数で、その等高線どうしが直角に交わることを、コーシー-リーマンの関係式から示せる],
  [平面の場が「湧き出しも渦もない」ことと、$F_x - upright(i) F_y$ が正則であることが同じだと説明し、複素ポテンシャルから場と流線を求められる],
  [一様な流れ・湧き出し・渦・線電荷の複素ポテンシャルを書き、場を計算できる],
)

#prereq[第2節「多価関数」、第3節「正則関数」、第15巻第1節「流線」、第15巻第2節「流束」、第15巻第8節「調和関数」、第16巻第1節「循環」、第16巻第4節「渦なしの場」、第17巻第3節「線電荷の電場」、第17巻第7節「静電ポテンシャル」、第17巻第9節「ラプラス方程式」（「思い出そう」と、使う場所で確認します）]

#part[なぜこれが必要？]

水の流れ、長い導体のまわりの電場、薄い板の中を伝わる熱の流れは、平面の場として扱えます。電荷のないところの静電場や、渦のない水の流れは、湧き出しも渦もない場です。

第3節のコーシー-リーマンの関係式は、偏導関数を組み合わせた2つの式で、発散と回転に似ています。

実は、この2つの式は「湧き出しがない」「渦がない」と同じことを言っています。この節でその対応を作り、そういう場を正則関数1つで書きます。

#recall(src: [第3節・第15巻第1節・第15巻第3節・第15巻第8節・第16巻第2節・第16巻第4節])[
  - コーシー-リーマンの関係式：$partial u \/ partial x = partial v \/ partial y$、$partial u \/ partial y = -partial v \/ partial x$。
  - 平面の場 $bold(F) = (F_x (x, y), F_y (x, y), 0)$ では、発散は $partial F_x \/ partial x + partial F_y \/ partial y$、回転は $z$ 成分だけが残って $partial F_y \/ partial x - partial F_x \/ partial y$ です。この $z$ は平面に垂直な3つ目の座標軸で、複素数の $z = x + upright(i) y$ とは別のものです。
  - 渦なしの場（回転が0）は、領域に穴がなければ（単連結なら）、ポテンシャル $phi$ を使って $bold(F) = nabla phi$ と書けます。穴があると、穴のまわりを1周したとき、$phi$ がもとの値に戻らないことがあります。
  - 流線は、各点で場の向きに沿う曲線です。
  - ラプラス方程式 $nabla^2 phi = 0$ を満たす関数を、調和関数と呼びます。
]

#part[実部と虚部は調和関数]

正則関数 $f = u + upright(i) v$ の $u$ と $v$ は、勝手な関数ではありません。関係式をもう1回微分すると、それぞれが満たす式が出てきます。

ここでは、$u$ と $v$ の2階の偏導関数が連続だとします（この節の関数は、どれも多項式や分数式、$ln r$、$theta$ からできていて、正則なところでこの条件を満たします）。

#step(1, [関係式を、もう1回微分する])[
  1つ目の式 $partial u \/ partial x = partial v \/ partial y$ を $x$ で微分し、2つ目の式 $partial u \/ partial y = -partial v \/ partial x$ を $y$ で微分します。
  $ (partial^2 u)/(partial x^2) = (partial^2 v)/(partial x partial y), quad (partial^2 u)/(partial y^2) = -(partial^2 v)/(partial y partial x) $
]

#step(2, [足し合わせる])[
  2つの式を足します。偏微分の順序は入れかえてよい（第4巻第6節）ので、右辺は打ち消し合います。
  $ (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0 $
  同じように、1つ目の式を $y$ で、2つ目の式を $x$ で微分して引くと、$v$ についても同じ式が出ます。
]

つまり、2階の偏導関数が連続な正則関数では、実部も虚部も、平面のラプラス方程式を満たす調和関数です。

#definition(title: [定義　共役調和関数])[
  調和関数 $u$ に対して、$u + upright(i) v$ が正則になるような関数 $v$ を、$u$ の#strong[共役調和関数]（harmonic conjugate）と呼びます。

  $v$ は、関係式から定数の違いを除いて決まります。
]

$u$ と $v$ の等高線の関係も、関係式からわかります。2つの勾配の内積を計算すると、関係式で入れかえて
$ nabla u dot nabla v = (partial u)/(partial x) (partial v)/(partial x) + (partial u)/(partial y) (partial v)/(partial y) = (partial u)/(partial x) (partial v)/(partial x) + (-(partial v)/(partial x)) (partial u)/(partial x) = 0 $
です。勾配は等高線に垂直なので（第15巻第1節）、$u$ の等高線と $v$ の等高線は、交わるところで直角に交わります。

ただし、$f' != 0$ の点に限ります。$f'$ の実部と虚部は、第3節の式と関係式の2つ目から $partial u \/ partial x$ と $-partial u \/ partial y$ なので、$|f'| = |nabla u|$ です（同じく $|f'| = |nabla v|$）。

$f' = 0$ の点では勾配が0になり、等高線の向きが決まりません。図4.1は、$f = z^2$ の場合です。

#zu("4.1", fig41, [$f=z^2$ の実部 $x^2-y^2$ の等高線を実線、虚部 $2 x y$ の等高線を破線で示します。原点以外では直交します。原点では $y=plus.minus x$ と座標軸が $45 degree$ で交わります。])

#part[正則関数と、湧き出しも渦もない場]

正則関数 $f=u+upright(i)v$ の共役 $overline(f)=u-upright(i)v$ を、平面の場として表します。
$ bold(F) = (u, -v) $
虚部の符号を変えたこの場の発散と回転を計算します。

#block(breakable:false)[
#step(3, [発散と回転を計算する])[
  $F_x = u$、$F_y = -v$ なので、関係式を使って
  $ op("div") bold(F) = (partial u)/(partial x) - (partial v)/(partial y) = 0, quad (op("rot") bold(F))_z = -(partial v)/(partial x) - (partial u)/(partial y) = 0 $
  です。1つ目は関係式の1つ目、2つ目は関係式の2つ目そのものです。
]
]

#stuck[
  #qa(
    [なぜ $(u, v)$ ではなく、符号を変えた $(u, -v)$ を場にするのですか。],
    [関係式の符号に合わせるためです。$(u, v)$ をそのまま場にすると、発散は、関係式の1つ目を使って $2 thin partial u \/ partial x$ になり、ふつうは0になりません。$f = z$ なら $(u, v) = (x, y)$ で、発散はどの点でも2です。第15巻第3節の図3.2(b) の場と同じで、原点だけでなく、あらゆる点で湧き出しています。],
  )
]

逆向きも成り立ちます。平面の場 $bold(F)$ の発散と回転がどちらも0なら、$u = F_x$、$v = -F_y$ とおくと、上の計算を逆にたどって関係式が出てきます。

偏導関数が連続なら、第3節の定理の後半から、$f = F_x - upright(i) F_y$ は正則です。

#theorem(title: [定理　正則関数と平面の場])[
  平面の場 $bold(F) = (F_x, F_y, 0)$ の偏導関数が、ある領域で連続なとき、その領域で次の2つは同じことです。
  - $bold(F)$ に湧き出しがなく（$op("div") bold(F) = 0$）、渦もない（$(op("rot") bold(F))_z = 0$）こと。
  - $f = F_x - upright(i) F_y$ が正則であること。
]

#part[複素ポテンシャル]

湧き出しも渦もない場には、穴のない領域で、2つの「ポテンシャル」があります。

- 渦がないので、$bold(F) = nabla phi$ と書ける関数 $phi$（ポテンシャル）があります。成分で書くと $F_x = partial phi \/ partial x$、$F_y = partial phi \/ partial y$ です。
- 湧き出しがないことからは、もう1つの関数が作れます。$bold(F)$ を $90 degree$ 左へ回した場 $bold(G) = (-F_y, F_x, 0)$ の回転は $partial F_x \/ partial x - partial (-F_y) \/ partial y$、つまり $bold(F)$ の発散で、0です。だから $bold(G) = nabla psi$ となる $psi$ があり、$F_x = partial psi \/ partial y$、$F_y = -partial psi \/ partial x$ です。この $psi$ を#strong[流れ関数]（stream function）と呼びます。

2つを見比べると、$partial phi \/ partial x = partial psi \/ partial y$、$partial phi \/ partial y = -partial psi \/ partial x$ です。これは $phi$ と $psi$ についてのコーシー-リーマンの関係式そのものなので、$phi + upright(i) psi$ は正則関数です。

#definition(title: [定義　複素ポテンシャル])[
  穴のない領域で湧き出しも渦もない平面の場 $bold(F) = nabla phi$ と、その流れ関数 $psi$ から作った正則関数 $Phi(z) = phi + upright(i) psi$ を、#strong[複素ポテンシャル]（complex potential）と呼びます。場は、その導関数から
  $ (dif Phi)/(dif z) = F_x - upright(i) F_y $
  で求まります。
]

導関数の式は、第3節の $f' = partial u \/ partial x + upright(i) thin partial v \/ partial x$ に $u = phi$、$v = psi$ を入れたものです。$partial phi \/ partial x = F_x$、$partial psi \/ partial x = -F_y$ なので、$F_x - upright(i) F_y$ になります。

#readeq[
  - #strong[意味]：複素ポテンシャルを1回微分すると、場が（虚部の符号を変えた形で）出てきます。2つの成分を、1つの正則関数がまとめて受け持ちます。
  - #strong[符号]：$F_y$ の前のマイナスが大切です。場の矢印は、$dif Phi \/ upright(d) z$ の共役 $F_x + upright(i) F_y$ です。
  - #strong[単位]：水の流れなら、場（流速）は m/s、$z$ は m なので、$phi$ と $psi$ は m#super[2]/s です。$Phi$ を m で割った $dif Phi \/ upright(d) z$ は m/s で、流速の単位と合います。
  - #strong[確かめ]：$Phi = U z$（$U$ は正の実数）なら $dif Phi \/ upright(d) z = U$ なので、$F_x = U$、$F_y = 0$ です。$x$ の向きへ速さ $U$ で一様に流れる場で、$phi = U x$ の勾配とも一致します。
]

$phi$ と $psi$ の等高線には、はっきりした意味があります。

- $psi$ が一定の曲線は、流線です。曲線に沿って動いても $psi$ は変わらないので
  $ dif psi = (partial psi)/(partial x) dif x + (partial psi)/(partial y) dif y = -F_y dif x + F_x dif y = 0 $
  です。$F_x != 0$ なら $dif y \/ upright(d) x = F_y \/ F_x$ です。$F_x=0$ で $F_y != 0$ なら $dif x=0$ で、流線は鉛直です。
- $phi$ が一定の曲線は、等ポテンシャル線です。場が0でない点では $nabla phi dot nabla psi = 0$ から、流線と直角に交わります。
- 2本の流線のあいだを流れる量（奥行き1あたりの流束）は、2本の上の $psi$ の値の差です。曲線の小さな部分 $(dif x, dif y)$（長さ $dif l$）に奥行き1の面を立てると、進む向きの右側を向く単位法線は、接線を $90 degree$ 右へ回した $hat(bold(n)) = (dif y, -upright(d) x) \/ upright(d) l$ です。流束は「面に垂直な場の成分 $times$ 面積」（第15巻第2節）なので、右側へ通り抜ける流束は $bold(F) dot hat(bold(n)) thin dif l = F_x dif y - F_y dif x$ で、上の $dif psi$ と同じです。点 $upright(P)$ から点 $upright(Q)$ まで足すと $psi(upright(Q)) - psi(upright(P))$ です。

#part[基本の流れと、線電荷]

#study-ref("read-6")[解説例「湧き出し」]と#study-ref("read-7")[解説例「渦」]で使う $log z$ の導関数を、第3節の方法で求めます。第2節で見たように、$z = r upright(e)^(upright(i) theta)$ なら $log z = ln r + upright(i) (theta + 2 pi n)$（$n$ は整数）で、原点を反時計回りに1周すると $theta$ が $2 pi$ だけ進む多価関数でした。

そこで、原点を除き、原点のまわりを1周できない範囲（たとえば、原点から出る半直線を1本除いた平面）で考えます。

そこでは偏角 $theta$ を連続に変わるように選べて、実部 $u = (1 \/ 2) ln(x^2 + y^2)$ も虚部 $v = theta$ も $x$、$y$ の関数です。

$tan theta = y \/ x$ を $x$ で偏微分すると $(1 \/ cos^2 theta) thin partial theta \/ partial x = -y \/ x^2$ で、$cos^2 theta = x^2 \/ r^2$ をかけて $partial theta \/ partial x = -y \/ r^2$ です。同じように $partial theta \/ partial y = x \/ r^2$ です（$x = 0$ の点では $cot theta = x \/ y$ を使います）。

$partial u \/ partial x = x \/ r^2$、$partial u \/ partial y = y \/ r^2$ と比べると関係式が成り立ち、偏導関数も連続なので、第3節の定理の後半から $log z$ は微分できます。

導関数は、$z overline(z) = r^2$ を使って
$ (log z)' = (partial u)/(partial x) + upright(i) (partial v)/(partial x) = (x - upright(i) y)/r^2 = 1/z $
です。$theta$ に $2 pi$ の整数倍を足しても偏導関数は変わらないので、この式は原点以外のどこでも使えます。

$z$ が正の実数 $x$ なら、実数の $(ln x)' = 1 \/ x$ に戻ります。

#example("read-6",split:false,title: [湧き出し])[
  $Phi = (m \/ 2 pi) log z$（$m$ は正の実数）を考えます。$log z = ln r + upright(i) theta$ なので、$phi = (m \/ 2 pi) ln r$、$psi = (m \/ 2 pi) theta$ です。上で求めた $(log z)' = 1 \/ z$ から $dif Phi \/ upright(d) z = m \/ (2 pi z)$ で、分母と分子に $overline(z)$ をかけると
  $ F_x - upright(i) F_y = m/(2 pi) (x - upright(i) y)/r^2, quad bold(F) = m/(2 pi r^2) (x, y) $
  です。原点から放射状に出ていく場で、大きさは $m \/ (2 pi r)$ です（図4.2(b)）。半径 $r$ の円を通り抜ける流束（奥行き1の円筒の側面を通る量）は、場が円に垂直で大きさが一定なので、大きさに円周をかけて $m \/ (2 pi r) times 2 pi r = m$ で、$r$ によりません。

  $m$ は、原点に置いた湧き出しの強さ（奥行き1あたり、毎秒湧き出す量）です。
]

#zu("4.2", fig42, [流線を比べます。(a) は $x$ の正の向きへの一様な流れ、(b) は原点からの湧き出し、(c) は原点のまわりを反時計回りに進む渦です。])

#example("read-7",split:false,title: [渦])[
  $Phi = -upright(i) (Gamma \/ 2 pi) log z$（$Gamma$ は正の実数）では、$-upright(i)(ln r + upright(i) theta) = theta - upright(i) ln r$ なので、$phi = (Gamma \/ 2 pi) theta$、$psi = -(Gamma \/ 2 pi) ln r$ です。$(log z)' = 1 \/ z$ から $dif Phi \/ upright(d) z = -upright(i) Gamma \/ (2 pi z)$ で、湧き出しと同じように整理すると
  $ F_x - upright(i) F_y = Gamma/(2 pi) (-y - upright(i) x)/r^2, quad bold(F) = Gamma/(2 pi r^2) (-y, x) $
  です。$(-y, x)$ は位置の矢印 $(x, y)$ を $90 degree$ 左へ回した向きなので、原点のまわりを反時計回りに回る場です。

  大きさは $Gamma \/ (2 pi r)$ です。半径 $r$ の円に沿った循環（円に沿って場の接線成分を足し合わせた $integral.cont bold(F) dot dif bold(r)$）は、場が円に沿っていて大きさが一定なので、$Gamma \/ (2 pi r) times 2 pi r = Gamma$ です（図4.2(c)）。

  流線は $psi$ が一定、つまり $r$ が一定の円です。
]

湧き出しの場も渦の場も、原点の外では発散も回転も0です。湧き出しや渦は、原点の1点に集まっています。

一様な流れ $U z$ の流線は、$psi = U y$ が一定の直線です（図4.2(a)）。正則関数の和は正則なので、基本の流れを足し合わせると、湧き出しも渦もないまま、もっと複雑な流れが作れます（確認問題4.2では、一様な流れに $U a^2 \/ z$ を足します）。

#misread[
  「$log z$ は多価なので、湧き出しの場も1つに決まらない」は誤りです。原点を除いた平面には穴があり、単連結ではありません（第16巻第4節）。

  原点のまわりを反時計回りに1周すると、湧き出しの $psi$ には $m$ が、渦の $phi$ には $Gamma$ が加わります。

  多価なのはこの部分だけで、場を決める導関数 $m \/ (2 pi z)$ や $-upright(i) Gamma \/ (2 pi z)$ は1つに決まります。1周での $psi$ の変化量 $m$ は、ちょうど原点（穴の中）から湧き出す量です。

  渦の場では、循環 $integral.cont nabla phi dot dif bold(r)$ は、1周での $phi$ の変化量 $Gamma$ に等しくなります。
]

静電場にも、同じ数学が使えます。電荷の配置が平面に垂直な向きにどこでも同じなら、静電場 $bold(E)$ は平面の場です。

電荷のないところでは渦も湧き出しもないので、定理から $E_x - upright(i) E_y$ が正則です。ただし、$bold(E)$ は静電ポテンシャル $V$（高校で学んだ電位）から $bold(E) = -nabla V$ とマイナスつきで求まり（第17巻第7節）、定義の $phi$ にあたるのは $-V$ です。

そこで静電場では、$V$ を実部にもつ $Phi = V + upright(i) W$（定義の $Phi$ の $-1$ 倍）を複素ポテンシャルとし、次の式で場を求めます。
$ E_x - upright(i) E_y = -(dif Phi)/(dif z) $
右辺の単位は V/m（V はボルト）で、電場と合います。$W$ が一定の曲線は、$psi$ が一定の曲線と同じなので、電気力線です。

平面に垂直な（3次元の $z$ 軸の向きの）線電荷の電場は、直線から離れる向きに大きさ $lambda \/ (2 pi epsilon_0 s)$ でした（第17巻第3節）。

断面を複素平面にとると $s = |z| = r$ なので、湧き出しの $m$ を $lambda \/ epsilon_0$ にした場です。だから $Phi = -(lambda \/ 2 pi epsilon_0) log z$ です。

実部 $V = -(lambda \/ 2 pi epsilon_0) ln r$ は $-upright(d) V \/ upright(d) r = lambda \/ (2 pi epsilon_0 r)$ を満たし、$bold(E) = -nabla V$ の外向きの成分と合います。直線が点 $z_0$ を通るなら、場は直線からのずれで決まるので、$z$ を $z - z_0$ に置きかえます。

#summary[湧き出しも渦もない平面の場は、複素ポテンシャル $Phi$ 1つで書けます。\ $dif Phi \/ upright(d) z = F_x - upright(i) F_y$ で場が、$psi$ の等高線で流線が求まります。]

#exercise("E4-0", [斜めの壁に沿う流れ],kind:[例題])[
長さをm、速度をm/sで測ります。領域 $y>x$ で、流れの複素ポテンシャルは $Phi(z)=-upright(i) a z^2$ です。$z=x+upright(i)y$、$a=1.5 upright(s)^(-1)$とします。

直線 $y=x$ を水が横切りますか。流れ関数を求め、壁の点 $(2,2)$ での速度も調べてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  $u = x y$ とします。共役調和関数は原点で0になるように選んでください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u$ が調和関数であることを確かめてください。],
    [(2)　関係式を使って、$u$ の共役調和関数 $v$ を求め、$u + upright(i) v$ を $z$ の式で表してください。],
    [(3)　$nabla u dot nabla v$ を計算して、$u$ と $v$ の等高線が原点以外では直角に交わることを確かめてください。原点では、$u = 0$ の線と $v = 0$ の線は何度で交わりますか。],
    [(4)　$u$ と $v$ から作った2つの場 $(u, -v)$ と $(u, v)$ の、発散と回転（$z$ 成分）を計算してください。湧き出しも渦もないのはどちらですか。],
  )
]

#exercise("s4.2", [4.2])[
  $a$ と $U$ を正の実数として、複素ポテンシャル $Phi = U (z + a^2 \/ z)$ の流れを考えます。領域は $|z|>a$ で、円の上では外からの極限をとります。速度は $F_x-upright(i) F_y=Phi'(z)$ です。長さは共通の単位で測った数値を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　流れ関数 $psi$ を $x$、$y$ で表し、円 $|z| = a$ が流線（$psi = 0$）であることを確かめてください。],
    [(2)　$|z|$ が大きいところでは、どんな流れになりますか。],
    [(3)　点 $z = upright(i) a$ と点 $z = a$ での流れの速度を求めてください。],
    [(4)　$Phi$ に、さらに渦 $-upright(i) (Gamma \/ 2 pi) log z$を足します。$Gamma>0$ とし、対数の偏角は各点の近くで連続に選びます。円 $|z| = a$ がやはり流線であることを確かめ、点 $z = upright(i) a$ と点 $z = -upright(i) a$ での流れの速さを比べてください。],
  )
]

#exercise("s4.3", [4.3])[
  真空中で平面に垂直な2本の無限に長い直線に、単位長さあたり $+lambda$ と $-lambda$ の電荷があり、それぞれ複素平面の点 $d$ と $-d$ を通るとします。$d,lambda>0$ とします。各直線から同じ距離で各電位を0とし、対数は各点の近くで連続に選びます。電場は $bold(E)=-nabla V$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2本の直線の複素ポテンシャルを足し合わせて、全体の $Phi$ を書いてください。],
    [(2)　虚軸（$x = 0$）の上で、静電ポテンシャル $V = op("Re") Phi$ が0であることを確かめてください。],
    [(3)　原点の電場を求め、2本の直線の電場の和と一致することを確かめてください。],
  )
]

#deepdive[
  この節では、$u$ と $v$ の2階の偏導関数が連続だと仮定しました。正則関数なら、この仮定はいつも満たされます（何回でも微分できます）。第8節「コーシーの積分公式」で示します。

  確認問題4.2(4) のように渦を足すと、円柱の上と下で流れの速さが違い、円柱には流れと垂直な向きの力がはたらきます。

  飛行機の翼が浮く力（揚力）は、これと第13節の等角写像で計算します。第59巻第6節「ポテンシャル流」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([正則関数の実部と虚部が調和関数で、等高線が直交することを示せる], [ステップ1・2、図4.1、確認問題4.1]),
  ([場 $(u, -v)$ の発散と回転が0になることを、関係式から計算できる], [ステップ3、定理、確認問題4.1]),
  ([複素ポテンシャルから、$dif Phi \/ upright(d) z = F_x - upright(i) F_y$ で場を求め、流線を求められる], [複素ポテンシャル、確認問題4.2]),
  ([一様な流れ・湧き出し・渦・線電荷の複素ポテンシャルを書ける], [基本の流れと、線電荷、確認問題4.2・4.3]),
)

#nextsec([第5節　べき級数と初等関数])[
  この節では、$log z$ を「1周すると値が変わる」関数として使いました。次の節では、$upright(e)^z$、$cos z$、$sin z$ をべき級数から作り直して、複素数全体へ広げます。

  $log z$ については、値を1つに選ぶ方法（主値）を決めます。
]
]
