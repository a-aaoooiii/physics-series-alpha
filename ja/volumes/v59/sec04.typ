#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：大きな容器の側面の小さな穴から水が出る（トリチェリの定理）。水面から穴までの深さ h。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.2
  let Hw = 2.0
  line((0, 2.6), (0, 0), (W, 0), (W, 2.6), stroke: (paint: c.ink, thickness: 1pt))
  rect((0, 0), (W, Hw), fill: rgb("#dbe8f6"), stroke: none)
  line((0, Hw), (W, Hw), stroke: (paint: c.blue, thickness: 1pt))
  // 穴と噴流
  let hy = 0.45
  let pts = range(0, 41).map(i => { let x = 0.06 * i; (W + x, hy - 0.16 * x * x) })
  line(..pts, stroke: (paint: c.blue, thickness: 2.2pt))
  line((W + 0.05, hy + 0.12), (W + 0.75, hy + 0.12), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((W + 0.78, hy + 0.14), anchor: "south-west", lab(size: 8pt, fill: c.red)[$v = sqrt(2 g h)$])
  // 深さ
  line((-0.15, Hw), (-0.55, Hw), stroke: (paint: c.sub, thickness: 0.5pt))
  line((-0.15, hy), (-0.55, hy), stroke: (paint: c.sub, thickness: 0.5pt))
  line((-0.4, hy), (-0.4, Hw), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.48, (hy + Hw) / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  line((0.2, hy), (W - 0.05, hy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  // 流線（水面から穴へ）
  let sl = range(0, 21).map(i => { let t = i / 20; (0.9 + 1.25 * t * t, Hw - 0.05 - (Hw - 0.05 - hy) * t) })
  line(..sl, stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.35))
  content((0.85, Hw - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.green)[流線])
  content((W / 2, 2.25), anchor: "south", lab(size: 8pt, fill: c.sub)[気圧$p_0$])
})

// 図4.2：ベンチュリ管。太い部分（断面 A1、速さ v1、圧力 p1）と細い部分（A2、v2、p2）に細い管を立て、水の高さの差で圧力の差を読む。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let up(x) = 0.75 - 0.35 * calc.exp(-calc.pow((x - 3.0) / 0.7, 2))
  let xs = range(0, 61).map(k => 0.1 * k)
  line(..xs.map(x => (x, up(x))), stroke: (paint: c.ink, thickness: 1pt))
  line(..xs.map(x => (x, -up(x))), stroke: (paint: c.ink, thickness: 1pt))
  // 縦の管
  for (x0, hgt) in ((1.0, 2.0), (3.0, 1.2)) {
    line((x0 - 0.12, up(x0)), (x0 - 0.12, 2.4), stroke: (paint: c.ink, thickness: 0.8pt))
    line((x0 + 0.12, up(x0)), (x0 + 0.12, 2.4), stroke: (paint: c.ink, thickness: 0.8pt))
    rect((x0 - 0.12, up(x0)), (x0 + 0.12, hgt), fill: rgb("#dbe8f6"), stroke: none)
    line((x0 - 0.12, hgt), (x0 + 0.12, hgt), stroke: (paint: c.blue, thickness: 1pt))
  }
  line((1.2, 2.0), (3.55, 2.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((3.45, 1.2), (3.45, 2.0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((3.55, 1.6), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta h$])
  // 速さ
  line((0.3, 0), (1.3, 0), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((0.8, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[$v_1$])
  line((2.4, 0), (3.9, 0), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((3.6, -0.12), anchor: "north", lab(size: 8pt, fill: c.red)[$v_2$])
  content((1.0, -0.95), anchor: "north", lab(size: 8pt, fill: c.ink)[$A_1$、$p_1$])
  content((3.0, -0.95), anchor: "north", lab(size: 8pt, fill: c.ink)[$A_2$、$p_2$])
})

#opener(no: 4, title: [ベルヌーイの定理], subtitle: [流線に沿って圧力、速さ、高さの関係を調べる])

#goals(time: [70〜90分],
  [定常な完全流体で、オイラー方程式を流線に沿って積分し、#strong[ベルヌーイの定理]を導ける],
  [ベルヌーイの定理を、圧力がする仕事を含めたエネルギーの保存として説明し、成り立つ条件を説明できる],
  [容器から出る水の速さ、ベンチュリ管とピトー管による流量・速さの測定を、ベルヌーイの定理と連続の式で求められる],
)

#prereq[#box[第3節]（流体のオイラー方程式）、#box[第1節]（流体の連続の式）、#box[第15巻第1節]（流線）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ホースの口を指でせばめると水が勢いよく飛び出し、狭いところを速く流れる水の圧力は下がります。

オイラー方程式は、そのままでは解くのが難しい式ですが、流れが時間によらないとき、流線に沿って積分すると、圧力・速さ・高さの間の簡単な関係が得られます。

これがベルヌーイの定理で、流量計や飛行機の速度計にも使われています。

#recall(src: [#box[第1節]、#box[第3節]、#box[第15巻第1節]])[
  - 流線（#box[第15巻第1節]）：ベクトル場の向きをつないだ線を流線と呼びました。流線の各点の接線は、その点の速度$bold(v)$の向きです。粒子はいつも、いる点の$bold(v)$の向きに進むので、流れが時間によらないときは、粒子の道すじは流線と一致します。
  - オイラー方程式（#box[第3節]）：完全流体では$rho (partial bold(v) slash partial t + (bold(v) dot nabla) bold(v)) = -nabla p + rho bold(g)$です。
  - 連続の式（#box[第1節]）：縮まない流れでは、太さの変わる管の断面を通る流量$A v$がどこでも同じです。
]

#part[ベルヌーイの定理]

#step(1, [流線に沿った成分])[
  流れが定常で、密度$rho$が一定とします。1~本の流線を選び、流線に沿って測った長さを$s$、その向きの単位ベクトルを$bold(e)_s$とします。

  粒子の速さを$v$とすると$bold(v) = v bold(e)_s$で、$(bold(v) dot nabla)$は「速さ$v$で流線に沿って微分する」ことなので
  $ (bold(v) dot nabla) bold(v) = v (partial (v bold(e)_s)) / (partial s) = v (partial v) / (partial s) bold(e)_s + v^2 (partial bold(e)_s) / (partial s) $
  です。単位ベクトルの変化$partial bold(e)_s slash partial s$は$bold(e)_s$に垂直なので（長さが変わらないベクトルの変化は、もとのベクトルに垂直です）、2~つめの項は流線を曲げる向き（向心の加速度）を表し、流線に沿った成分は1~つめの項$v partial v slash partial s = partial (v^2 slash 2) slash partial s$だけです。
]

#step(2, [流線に沿って積分する])[
  オイラー方程式の流線に沿った成分をとります。高さを$z$とすると、流線の向きの単位ベクトルの$z$#sym.wj;成分は、流線に沿って進むときの高さの変わる割合$partial z slash partial s$で、$bold(g) dot bold(e)_s = -g partial z slash partial s$なので
  $ rho (partial) / (partial s) (v^2 / 2) = -(partial p) / (partial s) - rho g (partial z) / (partial s) $
  です。$rho$は一定なので、まとめると
  $ (partial) / (partial s) (p + 1 / 2 rho v^2 + rho g z) = 0 $
  で、かっこの中は、流線に沿って変わりません。
]

#definition(title: [定義　ベルヌーイの定理])[
  縮まない完全流体の定常な流れでは、1~本の流線に沿って
  $ p + 1 / 2 rho v^2 + rho g z = "一定" $
  が成り立ちます。これを#strong[ベルヌーイの定理]（Bernoulli's theorem）と呼びます。一定の値は、流線ごとにちがってもかまいません。
]

#readeq[
  - #strong[意味]：同じ流線の上では、高さが同じなら速いところほど、速さが同じなら高いところほど、圧力が低くなります。
  - #strong[エネルギー]：$rho v^2 slash 2$と$rho g z$は、単位体積あたりの運動エネルギーと重力のポテンシャルエネルギーで、$p$はまわりの流体が押しこむ仕事の分です（ステップ3）。
  - #strong[単位]：どの項もPa（$"J/m³"$）です。両辺を$rho g$でわった$p slash (rho g) + v^2 slash (2 g) + z$は長さで、「水頭（すいとう）」と呼ばれます。
  - #strong[確かめ]：$v = 0$なら$p + rho g z$が一定で、静水圧の式$p = p_0 + rho g h$に戻ります。
]

#step(3, [エネルギーの保存として読む])[
  流線を束ねた細い管（流管）の、断面1と断面2のあいだの流体を考えます（図4.1の緑の流線のまわり。断面積・速さ・圧力・高さを$A_1$、$v_1$、$p_1$、$z_1$のように書きます）。

  短い時間$dif t$に、断面1から質量$dif m = rho A_1 v_1 dif t$が入り、断面2から同じ質量が出ていきます（連続の式）。

  流れは定常なので、あいだの流体のようすは変わらず、変わるのは入る$dif m$と出る$dif m$のエネルギーの差だけです。

  このあいだに、後ろの流体が断面1で押しこむ仕事は$p_1 A_1 v_1 dif t$、前の流体が断面2で押し返す仕事は$-p_2 A_2 v_2 dif t$です。

  体積$dif V = upright(d) m slash rho$を使うと、エネルギーの保存は
  $ (p_1 - p_2) dif V = (1 / 2 v_2^2 - 1 / 2 v_1^2) dif m + g (z_2 - z_1) dif m $
  で、$dif m = rho dif V$を入れて並べかえると、ベルヌーイの定理になります。粘性による摩擦があると、エネルギーの一部が熱になるので、この関係は成り立ちません。
]

#part[ベルヌーイの定理を使う]

#step(4, [容器の穴から出る水])[
  大きな容器の水面から深さ$h$のところに小さな穴をあけます（図4.1）。水面から穴まで1~本の流線をとると、水面では圧力が気圧$p_0$で、容器が大きいので水面の速さはほぼ0です。

  穴を出たところでも、水の流れはまわりの空気と同じ圧力$p_0$になります。ベルヌーイの定理から
  $ p_0 + 0 + rho g h = p_0 + 1 / 2 rho v^2 + 0, quad v = sqrt(2 g h) $
  です。これはトリチェリの定理と呼ばれ、高さ$h$から自由落下した物体の速さと同じです。
]

#zu("4.1", fig41, [大きな容器の穴から出る水。水面から穴まで流線に沿ってベルヌーイの定理を使うと、出る速さは高さ$h$から自由落下した速さ$sqrt(2 g h)$になる。])

#step(5, [ベンチュリ管])[
  管の途中を細くし、太い部分と細い部分の圧力の差を測ると、流量がわかります（図4.2）。断面積を$A_1$、$A_2$とすると、連続の式から$v_2 = (A_1 slash A_2) v_1$で、高さが同じなのでベルヌーイの定理から
  $ p_1 - p_2 = 1 / 2 rho (v_2^2 - v_1^2) = 1 / 2 rho v_1^2 ((A_1 / A_2)^2 - 1) $
  です。圧力の差を測れば$v_1$、流量$Q = A_1 v_1$がわかります。この装置をベンチュリ管と呼びます。
]

#example("read-4",split:false,title: [ベンチュリ管で流量を測る])[
  直径10~cmの水の管の途中を、直径5.0~cmに細くしました。圧力の差が3.0~kPaのとき、$A_1 slash A_2 = 4$なので
  $ v_1 = sqrt((2 (p_1 - p_2)) / (rho (16 - 1))) = sqrt((2 times 3.0 times 10^3) / (1.00 times 10^3 times 15)) "m/s" med approx 0.63 "m/s" $
  です。流量は$Q = pi (0.050)^2 times 0.63 "m³/s" med approx 4.9 times 10^(-3) "m³/s"$で、1~秒に約5~Lです。
]

#zu("4.2", fig42, [ベンチュリ管。細い部分は速く流れて圧力が下がるので、立てた管の水の高さが低い。高さの差$Delta h$から$p_1 - p_2 = rho g Delta h$がわかる。])

#stuck[
  #qa(
    [流線が曲がっているところでも、ベルヌーイの定理を使ってよいのですか。],
    [流線に沿った向きの式なので使えます。流線を曲げる向きには、別に、向心の加速度$v^2 slash R$（$R$は流線の曲がりの半径）を生む圧力の差があります。曲がりの中心から外へ測った長さを$n$とすると、重力を考えないとき$partial p slash partial n = rho v^2 slash R$で、曲がりの外側ほど圧力が高くなります（ステップ1の2~つめの項）。],
  )
  #qa(
    [ちがう流線どうしでは、なぜ一定の値がちがってよいのですか。],
    [ステップ2は、流線に沿った成分だけを使ったからです。流れに渦がない（#h(1.2pt)$nabla times bold(v) = bold(0)$）ときは、すべての流線で同じ値になることが、#box[第5節]の式からわかります（確認問題5.3）。],
  )
]

#misread[
  「翼の上の空気は、下の空気と同じ時間で後ろの端に着かなければならないので、道のりの長い上側が速い」は誤りです。

  同じ時間で着く理由はなく、実際の上側の空気は、それよりずっと速く流れて先に着きます。翼の上が速いのは、翼のまわりに循環のある流れができるからで（#box[第6節]）、速いところで圧力が低いことを結ぶのが、ベルヌーイの定理です。
]

#summary[縮まない完全流体の定常な流れでは、流線に沿って$p + rho v^2 slash 2 + rho g z$が一定です。\ 連続の式とあわせると、穴から出る水の速さや、圧力の差からの流量がわかります。]

#exercise("E4-0", [高い位置にある太い管],kind:[例題])[
密度が一様で一定の水が管を上り、速さが5.0~#box[m/s]から3.0~#box[m/s]に下がりました。粘性を無視できる定常な流れです。

同じ流線上の2点で圧力が等しくなる高低差を求めてください。高低差が1.0~mなら、どちらの圧力が高いですか。$g=9.8$~#box[m/s²]とします。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  水を入れた大きな容器の底近くに、小さな穴があります（$g = 9.81 "m/s²"$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　水面から穴までの深さが1.0~mのとき、穴から出る水の速さを求めなさい。穴から出るのは穴の高さにあった水なのに、高さ1.0~mから落ちた物体と同じ速さになる理由を、ステップ3のエネルギーの見方で説明しなさい。],
    [(2)　容器の水平な断面積が$A = 0.50 space "m"^2$、穴の面積が$a = 1.0 space "cm"^2$です。水面の高さ$h$（穴から測る）の変わる割合が$dif h slash upright(d) t = -(a slash A) sqrt(2 g h)$となることを示しなさい。水面が下がっていく流れに、定常な流れで導いたベルヌーイの定理を使ってよい理由も説明しなさい。],
    [(3)　（2）の式を解いて、深さ1.0~mから水がなくなるまでの時間を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  飛行機の速さを、ピトー管で測ります。前に向いた口では空気がせき止められ（よどみ点）、横の穴では、まわりと同じ速さで流れています。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2~つの口の圧力の差が$Delta p = rho v^2 slash 2$になることを、流線に沿ってオイラー方程式を積分して示しなさい（高さの差は考えません）。],
    [(2)　空気（$rho = 1.2 "kg/m³"$）で$Delta p = 500$~Paのとき、飛行機の速さを#box[m/s]とkm/hで求めなさい。],
    [(3)　音速（343~#box[m/s]）の3#sym.wj;割の速さでは、$Delta p$は気圧（$1.0 times 10^5$~Pa）の#box[#set text(cjk-latin-spacing: none);何%]ですか。空気を縮まないとみなせる速さの目安を考えなさい。],
  )
]

#exercise("s4.3", [4.3])[
  大きな容器の水を、管で水面より高いところを通して低いところへ流し出します（サイフォン）。管の出口は水面より0.50~m低く、管のいちばん高いところは水面より1.0~m高いとします（$g = 9.81 "m/s²"$、気圧$1.013 times 10^5$~Pa）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　出口から出る水の速さを求めなさい。],
    [(2)　管のいちばん高いところの圧力を求めなさい（管の太さは一定とします）。],
    [(3)　出口の高さは変えずに、管のいちばん高いところを上げていきます。そこの圧力が0になるのは、水面から何mの高さのときですか。],
  )
]

#deepdive[
  ベルヌーイの定理は、ダニエル・ベルヌーイの1738~年の本『流体力学』にさかのぼります。流れが渦なしで、速度がポテンシャル$phi$で$bold(v) = nabla phi$と書けるときは、時間による流れでも、オイラー方程式を積分して$partial phi slash partial t + v^2 slash 2 + p slash rho + g z$が空間全体で時刻だけの関数になります。

  密度が変わる流れでは、$p slash rho$のかわりに熱力学の量（比エンタルピー）を使った形になります（どちらもこの巻では扱いません）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([オイラー方程式を流線に沿って積分し、ベルヌーイの定理を導ける], [ステップ1・2、定義（ベルヌーイの定理）、式を読む、確認問題4.2（1）]),
  ([ベルヌーイの定理をエネルギーの保存として説明し、成り立つ条件を説明できる], [ステップ3、定義、手が止まりやすいところ、確認問題4.1（1）（2）]),
  ([穴から出る水の速さ、ベンチュリ管とピトー管の測定を求められる], [ステップ4・5、図4.1・4.2、#study-ref("read-4")[解説例「ベンチュリ管で流量を測る」]、確認問題4.1〜4.3]),
)

#nextsec([第5節　渦度と循環定理])[
  流れの「回り具合」を表す渦度を導入し、粘りけのない流体では、流れとともに動く閉じた道の循環が変わらないことを示します。
]
]
