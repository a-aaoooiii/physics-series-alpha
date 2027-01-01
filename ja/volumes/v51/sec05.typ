#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：波数ベクトル k（右向き）と、それに垂直な2つの偏りの向き ε_{k1}（上向き）・ε_{k2}（奥行き、斜めに描く）。
// ε_{k1} の向きに振動する電場の波（k の向きに進む）を薄く描く。k の向きの成分（縦波）はない。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  line((-0.4, 0), (6.6, 0), stroke: st)
  curve(t => (t, 0.9 * calc.sin(t * 2.0)), 0, 6.2, n: 120, stroke: 0.9pt + c.blue.lighten(40%))
  for i in range(1, 12) {
    let t = i * 0.5
    let yv = 0.9 * calc.sin(t * 2.0)
    if calc.abs(yv) > 0.2 {
      arr((t, 0), (t, yv), color: c.blue.lighten(40%), w: 0.6pt, s: 0.3)
    }
  }
  arr((0, 0), (1.9, 0), color: c.orange, w: 1.3pt, s: 0.55)
  content((1.15, -0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$bold(k)$])
  arr((0, 0), (0, 1.5), color: c.blue, w: 1.3pt, s: 0.55)
  content((-0.08, 1.5), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(epsilon)_(bold(k) 1)$])
  arr((0, 0), (-0.85, -0.85), color: c.green, w: 1.3pt, s: 0.55)
  content((-0.9, -0.9), anchor: "north-east", lab(size: 8pt, fill: c.green)[$bold(epsilon)_(bold(k) 2)$])
  content((3.4, 1.05), anchor: "south", lab(size: 7.5pt, fill: c.blue)[$bold(epsilon)_(bold(k) 1)$の向きに振動する電場])
  content((6.7, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[進む向き])
})

// 図5.2：遷移と同じ角振動数のどの基準振動にも光子が n 個ずつあるときの、上の準位の原子が光を出す速さ（A を単位に）。
// 自然放出の 1（オレンジ）と誘導放出の n（青）を積み上げる。(n + 1) は ⟨n+1|a†|n⟩ = √(n+1) の2乗。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (5.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.65 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[光を出す速さ（$A$を単位に）])
  content((5.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[光子の数$n$])
  for v in (1, 2, 3, 4) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$#v$])
  }
  for n in range(0, 4) {
    let x0 = 0.6 + n * 1.25
    rect((x0, 0), (x0 + 0.7, sy), fill: c.orange, stroke: none)
    if n > 0 {
      rect((x0, sy), (x0 + 0.7, (n + 1) * sy), fill: c.blue, stroke: none)
    }
    content((x0 + 0.35, -0.1), anchor: "north", lab(size: 8pt)[$#n$])
  }
  rect((0.6, 3.9 * sy), (0.85, 4.15 * sy), fill: c.blue, stroke: none)
  content((0.92, 4.02 * sy), anchor: "west", lab(size: 7.5pt)[誘導放出$n$])
  rect((0.6, 3.35 * sy), (0.85, 3.6 * sy), fill: c.orange, stroke: none)
  content((0.92, 3.47 * sy), anchor: "west", lab(size: 7.5pt)[自然放出$1$])
})

#opener(no: 5, title: [光子], subtitle: [電磁場の横波を量子化して光子の性質を調べる])

#goals(time: [90〜110#sym.wj;分],
  [クーロンゲージで、電磁場を横波の基準振動（波数$bold(k)$と2~つの偏りの向き）に分け、エネルギーが振動子のエネルギーの和になることを示せる],
  [基準振動を量子化し（#strong[電磁場の量子化]）、光子がエネルギー$abs(bold(k))$・運動量$bold(k)$・2~つの偏りをもつ、質量0の粒子であることを説明できる],
  [光子のない状態にも残る電場のゆらぎから、自然放出の速さを導き、水素の2pの寿命を求められる],
)

#prereq[#box[第3・4節]（場の量子化、フォック空間）、#box[第21巻]#sym.wj;#box[第4・5・7節]（ポインティングの定理、電磁場の運動量、クーロンゲージ）、#box[第23巻]#sym.wj;#box[第2・3節]（横波、偏光）、#box[第40巻]#sym.wj;#box[第9・10節]（生成消滅演算子、コヒーレント状態）、#box[第44巻]#sym.wj;#box[第2・3節]（フェルミの黄金律、双極子遷移、自然放出）（下の「思い出そう」と本文で確認します）]

#part[なぜこれが必要？]

光がエネルギー$ℏ omega$の粒（光子）としてふるまうことは、光電効果などで確かめられてきました。また#box[第44巻]#sym.wj;#box[第3節]では、光の電場を古典的な波として扱ったため、光がないところで原子がひとりでに光を出す自然放出を、導けませんでした。

この節では、電磁場を#box[第3・4節]と同じ方法で量子化し、光子が電磁場の量子として現れることを示します。

さらに、光子が1~つもない真空にも電場のゆらぎが残り、それが自然放出を起こすことを、計算で確かめます。

#recall(src: [#box[第21巻]#sym.wj;#box[第4・7節]、#box[第23巻]#sym.wj;#box[第2・3節]、#box[第44巻]#sym.wj;#box[第2・3節]])[
  - この節の単位：$ℏ = c = 1$に加えて、電磁気の式では$epsilon_0 = mu_0 = 1$とします（$c = 1$なので、$epsilon_0 mu_0 = 1 slash c^2$と両立します）。このとき$alpha = e^2 slash (4 pi)$で、電子の電荷の大きさは$e = sqrt(4 pi alpha) approx 0.303$です。SIに戻すときは、巻末の表のように$epsilon_0$を補います。
  - ポインティングの定理（#box[第21巻]#sym.wj;#box[第4節]）：この単位では、電磁場のエネルギー密度は次の式です。
    $ u = 1 / 2 (bold(E)^2 + bold(B)^2) $
  - クーロンゲージ（#box[第21巻]#sym.wj;#box[第7節]）：$nabla dot bold(A) = 0$を選ぶと、電荷のない空間ではスカラーポテンシャルを0にでき、$bold(E) = -partial bold(A) slash partial t$、$bold(B) = nabla times bold(A)$で、$bold(A)$の各成分は波動方程式$partial_t^2 bold(A) = nabla^2 bold(A)$を満たします。
  - 横波と偏光（#box[第23巻]#sym.wj;#box[第2・3節]）：平面電磁波の電場は、進む向き$bold(k)$に垂直です。垂直な向きは2~つあり、どの偏光も、その2~つの重ね合わせで書けます。
  - フェルミの黄金律（#box[第44巻]#sym.wj;#box[第2節]）：連続的に並んだ状態$|f chevron.r$へ移る、単位時間あたりの確率は$Gamma = 2 pi abs(V_(f i))^2 rho(E_f)$です（$ℏ = 1$、$E_f = E_i$）。
  - 双極子遷移と自然放出（#box[第44巻]#sym.wj;#box[第3節]）：原子の大きさが波長よりずっと小さいとき、光の電場による摂動は$-hat(bold(d)) dot bold(E)$です。古典的な光の電場では、光がないと摂動が0なので、自然放出は出てきませんでした。
]

#part[電磁場の基準振動]

#step(1, [クーロンゲージで基準振動に分ける])[
  電荷のない空間を考えます。クーロンゲージでは、$bold(A)$の各成分が質量0のクライン-ゴルドン方程式（波動方程式）を満たすので、#box[第2節]と同じように、1辺$L$の箱で
  $ bold(A)(bold(x), t) = sum_(bold(k), lambda) 1 / sqrt(2 omega_(bold(k)) V) bold(epsilon)_(bold(k) lambda) (alpha_(bold(k) lambda) ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) + alpha_(bold(k) lambda)^* ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))) $
  と分けます（質量0なので$omega_(bold(k)) = abs(bold(k))$）。#h(1.2pt)$nabla dot bold(A) = 0$から$bold(k) dot bold(epsilon)_(bold(k) lambda) = 0$なので、$bold(epsilon)_(bold(k) lambda)$は$bold(k)$に垂直な実数の単位ベクトルで、たがいに垂直な2~つ（$lambda = 1, 2$）をとります。

  $bold(epsilon)_(bold(k) lambda)$を、偏りの向き（電場が振動する向き）と呼びます（図5.1）。
]

#zu("5.1", fig51, [波数ベクトル$bold(k)$と、それに垂直な2~つの偏りの向き$bold(epsilon)_(bold(k) 1)$、$bold(epsilon)_(bold(k) 2)$。クーロンゲージの条件$bold(k) dot bold(epsilon) = 0$のため、$bold(k)$の向きに振動する成分（縦波）はない。])

#step(2, [エネルギー])[
  $bold(E) = -partial bold(A) slash partial t$は$alpha_(bold(k) lambda)$の項に$ii omega_(bold(k))$を、$bold(B) = nabla times bold(A)$は$ii bold(k) times$をかけたものです。エネルギー$(1 slash 2) integral (bold(E)^2 + bold(B)^2) dif^3 x$を#box[第2節]と同じように直交性で計算すると、$bold(epsilon) perp bold(k)$から$abs(bold(k) times bold(epsilon))^2 = k^2 = omega_(bold(k))^2$です。同じ波数の振幅とその複素共役の積には、電場と磁場から等しい項が現れます。一方、$bold(k)$と$-bold(k)$を組み合わせた項は打ち消し合います。したがって
  $ H = sum_(bold(k), lambda) omega_(bold(k)) abs(alpha_(bold(k) lambda))^2 $
  です（確認問題5.1）。偏りの向き1~つずつが、質量0のスカラー場の基準振動と同じ振動子です。
]

#part[光子]

#step(3, [電磁場の量子化])[
  #box[第3節]と同じように、$alpha_(bold(k) lambda)$を消滅演算子$hat(a)_(bold(k) lambda)$に置きかえ、$[hat(a)_(bold(k) lambda), hat(a)_(bold(k)' lambda')^dagger] = delta_(bold(k) bold(k)') delta_(lambda lambda')$とします。時刻0で
  $ hat(bold(A))(bold(x)) = sum_(bold(k), lambda) bold(epsilon)_(bold(k) lambda) / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k) lambda) ee^(ii bold(k) dot bold(x)) + hat(a)_(bold(k) lambda)^dagger ee^(-ii bold(k) dot bold(x))) $
  $ hat(bold(E))(bold(x)) = sum_(bold(k), lambda) ii sqrt(omega_(bold(k)) / (2 V)) bold(epsilon)_(bold(k) lambda) (hat(a)_(bold(k) lambda) ee^(ii bold(k) dot bold(x)) - hat(a)_(bold(k) lambda)^dagger ee^(-ii bold(k) dot bold(x))) $
  です（$hat(bold(E)) = -partial hat(bold(A)) slash partial t$で、$hat(a)$の項に$ii omega_(bold(k))$、$hat(a)^dagger$の項に$-ii omega_(bold(k))$がかかります）。
  零点エネルギーを差し引いたハミルトニアンと運動量は、#box[第4節]と同じく
  $ hat(H) = sum_(bold(k), lambda) omega_(bold(k)) hat(a)_(bold(k) lambda)^dagger hat(a)_(bold(k) lambda), quad hat(bold(P)) = sum_(bold(k), lambda) bold(k) thin hat(a)_(bold(k) lambda)^dagger hat(a)_(bold(k) lambda) $
  です（運動量は、#box[第21巻]#sym.wj;#box[第5節]の電磁場の運動量$integral bold(E) times bold(B) dif^3 x$に展開を入れても出ます）。
]

#definition(title: [定義　電磁場の量子化と光子])[
  電磁場をクーロンゲージで基準振動に分け、複素振幅を生成消滅演算子に置きかえることを、#strong[電磁場の量子化]（quantization of the electromagnetic field）と呼びます。

  その量子$hat(a)_(bold(k) lambda)^dagger |0 chevron.r$が、光子です。
]

#theorem(title: [定理　光子の性質])[
  光子の状態$hat(a)_(bold(k) lambda)^dagger |0 chevron.r$は、エネルギー$omega_(bold(k)) = abs(bold(k))$、運動量$bold(k)$で、偏りの向き$bold(epsilon)_(bold(k) lambda)$は$bold(k)$に垂直です。$omega^2 - bold(k)^2 = 0$なので質量は0で、1~つの$bold(k)$について偏りの状態は2~つです。
]

#readeq[
  - #strong[光の粒の関係式]：SIに戻すと、エネルギーは$ℏ omega = h f$、運動量は$ℏ bold(k)$（大きさ$h slash lambda$）です。光電効果などで見つかった関係が、電磁場の量子として導かれました。
  - #strong[偏りは2~つ]：$bold(k)$の向きの成分は、ガウスの法則$nabla dot bold(E) = 0$のために振動できません。質量0の光子には、縦の偏りがありません。
  - #strong[自分自身の反粒子]：$hat(bold(A))$はエルミートなので、#box[第4節]の実数の場と同じく、光子は自分自身の反粒子です。
]

#part[自然放出]

#step(4, [光子を1個放出するときの行列要素])[
  #box[第40巻]#sym.wj;#box[第9節]から、$chevron.l n + 1|hat(a)^dagger|n chevron.r = sqrt(n + 1)$です。基準振動$(bold(k), lambda)$に光子が$n$~個あるとき、電場の行列要素は
  $ chevron.l n + 1|hat(bold(E))(bold(0))|n chevron.r = -ii sqrt(omega_(bold(k)) / (2 V)) bold(epsilon)_(bold(k) lambda) sqrt(n + 1) $
  です。その基準振動へ光を出す速さは行列要素の2#sym.wj;乗に比例するので、$n + 1$に比例します（図5.2）。

  $n$に比例する部分は、#box[第44巻]#sym.wj;#box[第3節]で古典的な光から導いた誘導放出です。残りの「$+ 1$」は、光子が1~つもない（$n = 0$）ときにも残る部分で、これが自然放出です。
]

#zu("5.2", fig52, [遷移と同じ角振動数の、どの向き・偏りの基準振動にも光子が$n$~個ずつあるときの、上の準位の原子が光を出す速さ（自然放出の速さ$A$を単位に）。1~つの基準振動へ出す速さが行列要素$sqrt(n + 1)$の2#sym.wj;乗に比例するので、自然放出の1（オレンジ）と誘導放出の$n$（青）の和になる。])

#step(5, [自然放出の速さ])[
  原子が上の準位$|i chevron.r$、電磁場が真空のはじめの状態から、原子が$|f chevron.r$に移って光子$(bold(k), lambda)$を1~つ出す遷移を考えます。

  原子の位置を原点とし、摂動$hat(V) = -hat(bold(d)) dot hat(bold(E))(bold(0))$の行列要素は、ステップ4で$n = 0$として
  $ abs(V_(f i))^2 = omega_(bold(k)) / (2 V) abs(bold(epsilon)_(bold(k) lambda) dot bold(d)_(f i))^2, quad bold(d)_(f i) = chevron.l f|hat(bold(d))|i chevron.r $
  です。光子の状態の数は、向きの範囲$dif Omega$、角振動数$omega$から$omega + dif omega$のあいだに$V omega^2 dif omega dif Omega slash (2 pi)^3$なので（#box[第2節]の#study-ref("read-2")[解説例「箱の中の基準振動の数」]）、状態密度は$rho = V omega^2 dif Omega slash (2 pi)^3$です。

  2~つの偏りについて足すと、$bold(epsilon)_(bold(k) 1)$、$bold(epsilon)_(bold(k) 2)$、$bold(k) slash k$がたがいに垂直な単位ベクトルなので、$bold(d)_(f i)$と$bold(k)$のなす角を$theta$として（ここでは$bold(d)_(f i)$を実数のベクトルとします。複素数のベクトルでも、向きについて積分した$A$は同じです）
  $ sum_lambda abs(bold(epsilon)_(bold(k) lambda) dot bold(d)_(f i))^2 = abs(bold(d)_(f i))^2 sin^2 theta $
  です。黄金律で、$omega$を遷移のエネルギー$omega_(i f) = E_i - E_f$において、向きについて積分すると
  $ A = integral 2 pi dot omega_(i f) / (2 V) abs(bold(d)_(f i))^2 sin^2 theta dot (V omega_(i f)^2) / (2 pi)^3 dif Omega = (omega_(i f)^3 abs(bold(d)_(f i))^2) / (8 pi^2) integral sin^2 theta dif Omega $
  で、#h(1.2pt)$integral sin^2 theta dif Omega = 8 pi slash 3$です。
]

#theorem(title: [定理　自然放出の速さ])[
  上の準位$|i chevron.r$から下の準位$|f chevron.r$へ、光子を1~つ出して移る自然放出の速さは
  $ A = (omega_(i f)^3 abs(bold(d)_(f i))^2) / (3 pi) $
  です。SIでは$A = omega_(i f)^3 abs(bold(d)_(f i))^2 slash (3 pi epsilon_0 ℏ c^3)$です。#box[第44巻]#sym.wj;#box[第3節]では、古典的な放射の式の係数をこの結果に合わせて使いましたが、ここで電磁場の量子化から導けました。
]

#example("read-5",split:false,title: [水素の2pの寿命])[
  $psi_(2 1 0)$から$psi_(1 0 0)$への遷移では、$bold(d)_(f i)$は$z$の成分だけで、#box[第44巻]#sym.wj;#box[第3節]で求めた行列要素を使うと
  $ chevron.l 1 0 0|z|2 1 0 chevron.r = (128 sqrt(2)) / 243 a_0 approx 0.745 a_0 $
  です。#h(1.2pt)$abs(bold(d)_(f i))^2 = e^2 (0.745 a_0)^2$と$e^2 = 4 pi alpha$から
  $ A = 4 / 3 alpha omega_(i f)^3 (0.745 a_0)^2 $
  です。$omega_(i f) = 10.2$~eV、$a_0 = 1 slash (m alpha) = 137.0 slash (0.511 times 10^6 "eV") = 2.68 times 10^(-4) space "eV"^(-1)$を入れると
  $ A = 4 / 3 times 1 / 137.0 times (10.2 "eV")^3 times (2.00 times 10^(-4) space "eV"^(-1))^2 approx 4.1 times 10^(-7) "eV" $
  です。$ℏ = 6.58 times 10^(-16)$~#box[eV·s]で割って$A approx 6.3 times 10^8 space "s"^(-1)$、寿命は$tau = 1 slash A approx 1.6$~nsで、測られた値と一致します。
]

#stuck[
  #qa(
    [クーロンゲージは、相対論の形（ローレンツ変換で形が変わらないこと）をくずしませんか。],
    [くずします。#h(1.2pt)$nabla dot bold(A) = 0$は、慣性系を1~つ決めないと書けない条件です。それでも、電場・磁場や光子のエネルギーのような、測れる量はゲージによりません。相対論の形を保ったまま量子化する方法もありますが、余分な成分を取りのぞく手続きが要ります（深追い注意）。],
  )
  #qa(
    [ステップ5の$sum_lambda abs(bold(epsilon)_(bold(k) lambda) dot bold(d))^2 = abs(bold(d))^2 sin^2 theta$は、なぜですか。],
    [3~つの単位ベクトル$bold(epsilon)_(bold(k) 1)$、$bold(epsilon)_(bold(k) 2)$、$bold(k) slash k$はたがいに垂直なので、#h(1.2pt)$abs(bold(d))^2$は3~つの向きの成分の2#sym.wj;乗の和です。$bold(k) slash k$の向きの成分の2#sym.wj;乗は$abs(bold(d))^2 cos^2 theta$なので、残りの2~つの和は$abs(bold(d))^2 (1 - cos^2 theta)$です。],
  )
]

#misread[
  「光子は、電磁場とは別の、場の中を飛ぶ小さな玉である」というのは誤りです。光子は電磁場の量子そのものです。

  光子の数が決まった状態$|n chevron.r$では、電場の期待値$chevron.l n|hat(bold(E))|n chevron.r$は0です。古典的な電磁波にあたるのは、光子の数が決まっていないコヒーレント状態（#box[第40巻]#sym.wj;#box[第10節]）です。
]

#summary[電磁場をクーロンゲージで量子化すると、質量0で偏りが2~つの光子が現れます。\ 真空にも電場のゆらぎが残り、自然放出の速さは$omega^3 abs(bold(d))^2 slash (3 pi)$です。]

#exercise("E5-0", [光子を出す向きと偏光],kind:[例題])[
$ℏ=c=epsilon_0=mu_0=1$とします。実数の遷移双極子が$bold(d)=d_0 (1,2,3)$です。$z$#sym.wj;軸に沿って出る光子を、まず$x,y$#sym.wj;方向の直線偏光に分け、次に$(1,1,0) slash sqrt(2)$と$(-1,1,0) slash sqrt(2)$の偏光に分けます。

各組で放出率の比を求め、和が変わらないことを示してください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  電磁場の基準振動を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(A) = bold(epsilon) A_0 ee^(ii bold(k) dot bold(x))$について、#h(1.2pt)$nabla dot bold(A) = ii (bold(k) dot bold(epsilon)) A_0 ee^(ii bold(k) dot bold(x))$を確かめ、クーロンゲージでは$bold(k) dot bold(epsilon) = 0$であることを示しなさい。],
    [(2)　実数の波$bold(A) = bold(epsilon) A_0 cos(bold(k) dot bold(x) - omega t)$（$omega = k$、$bold(epsilon) perp bold(k)$）の$bold(E)$と$bold(B)$を求め、エネルギー密度の時間平均が$A_0^2 omega^2 slash 2$で、$bold(E)^2$と$bold(B)^2$が等しいことを示しなさい。この波は、ステップ1の1~つの基準振動で$alpha = A_0 sqrt(omega V slash 2)$としたものです。箱の中のエネルギーが$omega abs(alpha)^2$になることを確かめなさい。],
    [(3)　波長500~nmの光子のエネルギーと、運動量の大きさ（$ℏ k c$をeVで）を求めなさい（$ℏ c = 197.3$~#box[eV·nm]）。],
  )
]

#exercise("s5.2", [5.2])[
  光子の数の状態と、真空のゆらぎを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l n + 1|hat(a)^dagger|n chevron.r = sqrt(n + 1)$を、#h(1.2pt)$|n chevron.r = (hat(a)^dagger)^n |0 chevron.r slash sqrt(n!)$から示しなさい。],
    [(2)　$chevron.l n|hat(bold(E))(bold(x))|n chevron.r = bold(0)$を示しなさい（ほかの基準振動は真空とします）。],
    [(3)　$chevron.l 0|hat(bold(E))(bold(x))^2|0 chevron.r = sum_(bold(k), lambda) omega_(bold(k)) slash (2 V)$を示しなさい。],
  )
]

#exercise("s5.3", [5.3])[
  自然放出の速さを計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の$abs(V_(f i))^2$、状態密度$rho$、偏りの和を黄金律に入れ、#h(1.2pt)$integral sin^2 theta dif Omega = 8 pi slash 3$（$dif Omega = sin theta dif theta dif phi$）を確かめて、定理の$A$を導きなさい。],
    [(2)　定理の式に$epsilon_0$、$ℏ$、$c$を補ってSIの式にし、次元が$"s"^(-1)$になることを確かめなさい。],
    [(3)　水素の$psi_(3 1 0)$から$psi_(1 0 0)$への遷移の$A$を、次の値で求めなさい。また、3pからは2sへの遷移（$A approx 2.2 times 10^7 space "s"^(-1)$）もあることを使って、3pの寿命を求めなさい。
    $ chevron.l 1 0 0|z|3 1 0 chevron.r = (27 sqrt(2)) / 128 a_0 approx 0.298 a_0, quad omega_(i f) = 12.1 "eV" $],
  )
]

#deepdive[
  光子のない真空の電場のゆらぎは、原子のエネルギーの準位もわずかにずらします。水素の2sと、2pの$j = 1 slash 2$の準位は、ディラック方程式では同じエネルギーですが、実際には2sが約1058~MHz分だけ高く、このずれは1947年にラムとレザフォードが初めて測りました（ラムシフト）。

  電子の場と電磁場をあわせて量子化した理論を量子電磁力学と呼び、その計算はファインマン図で整理されます（#box[第57巻]#sym.wj;#box[第8節]「ファインマン図」）。

  相対論の形を保った量子化では、$A^mu$の4~つの成分をすべて使い、物理的な状態を2~つの横波だけに制限する条件を課します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([クーロンゲージで電磁場を横波の基準振動に分け、エネルギーが振動子の和になることを示せる], [ステップ1・2、図5.1、手が止まりやすいところ（1~つめ）、確認問題5.1]),
  ([電磁場を量子化し、光子がエネルギー$abs(bold(k))$・運動量$bold(k)$・2~つの偏りをもつ質量0の粒子であることを説明できる], [ステップ3、定義、定理（光子の性質）、式を読む、よくある誤解、確認問題5.2]),
  ([真空の電場のゆらぎから自然放出の速さを導き、水素の2pの寿命を求められる], [ステップ4・5、図5.2、定理（自然放出の速さ）、#study-ref("read-5")[解説例「水素の2pの寿命」]、手が止まりやすいところ（2~つめ）、確認問題5.3]),
)

#nextsec([第6節　フェルミ場])[
  電子のようなフェルミ粒子の場は、交換関係ではなく反交換関係で量子化します。そうしないとエネルギーに下限がなくなることを、ディラック場で確かめます。
]
]
