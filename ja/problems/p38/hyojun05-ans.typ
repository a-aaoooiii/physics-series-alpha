#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：物質の中の確率密度 e^(−x/ℓ)。v = 2.2 km/s（ℓ = 14.5 μm）と、22 km/s（ℓ = 145 μm）
#let fig-decay = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.1
  let sy = 2.3
  let l1 = 14.476
  let l2 = 144.76
  rect((0, 0), (50 * sx, 1.08 * sy), fill: c.gray-l, stroke: none)
  line((-1.2, 0), (57 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((58 * sx, 0), anchor: "west", lab(size: 8pt)[$x$（μm）])
  line((0, 0), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.28 * sy), anchor: "south", lab(size: 8pt)[$abs(psi)^2 \/ abs(psi(0))^2$])
  for v in (0, 10, 20, 30, 40, 50) {
    line((v * sx, 0), (v * sx, -0.07), stroke: 0.5pt + c.sub)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt)[#v])
  }
  line((0, sy), (-0.07, sy), stroke: 0.5pt + c.sub)
  content((-0.12, sy + 0.14), anchor: "east", lab(size: 8pt)[1])
  line((-1.2, sy), (0, sy), stroke: 1.2pt + c.sub)
  fplot(x => calc.exp(-x / l2), 0, 50, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  fplot(x => calc.exp(-x / l1), 0, 50, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.blue)
  content((51 * sx, calc.exp(-50 / l2) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[22 km/s：71%])
  content((51 * sx, calc.exp(-50 / l1) * sy + 0.34), anchor: "west", lab(size: 8pt, fill: c.blue)[2.2 km/s：3.2%])
  content((25 * sx, 0.45 * sy), anchor: "west", lab(size: 8pt)[吸いこむ物質])
})

#solution([5], level: "hyojun", title: [吸いこまれながら進む中性子], aim: [複素数の波数を、方程式の実部と虚部から決めること。確率が減ることを、流れの減り方として読むこと。], fuda: "38-4, 38-5", back: [第4節の一定のポテンシャルの中の波、第5節の確率流と確率の連続の式])[
  #plan[
    $V$ が一定なので、平面波の形 $ee^(ii k x)$ が解になります。ただし $V$ が虚数なので、波数 $k$ も複素数です。方程式の両辺の実部と虚部をそれぞれ等しいとおくと、式が2つ出て、$k_upright(r)$ と $k_upright(i)$ が決まります。

    $ee^(ii k x)$ の大きさは $ee^(-k_upright(i) x)$ なので、$k_upright(i)$ が減り方を、$k_upright(r)$ が進む速さを決めます。
  ]
  #solve[
    #strong[(1)]　$phi = A ee^(ii k x)$ を2回微分すると、$phi'' = -k^2 phi$ です。これを、時間に依存しないシュレディンガー方程式 $-(ℏ^2 \/ (2 m)) phi'' + V phi = E phi$ に入れ、両辺を $phi$ で割ると
    $ (ℏ^2 k^2) / (2 m) = E - V = E + ii Gamma / 2 $
    です。左辺の $k^2$ は $(k_upright(r) + ii k_upright(i))^2 = k_upright(r)^2 - k_upright(i)^2 + 2 ii k_upright(r) k_upright(i)$ です。両辺の実部どうし、虚部どうしを等しいとおきます。
    $ (ℏ^2 (k_upright(r)^2 - k_upright(i)^2)) / (2 m) = E, quad (ℏ^2 k_upright(r) k_upright(i)) / m = Gamma / 2 $
    2つ目の式を $ℏ k_upright(r) \/ m = v$ で書くと $ℏ v k_upright(i) = Gamma \/ 2$ となり、$k_upright(i) = Gamma \/ (2 ℏ v)$ です。

    次に、速さを調べます。1つ目の式は、$ℏ k_upright(r) = m v$ を使うと
    $ E = 1 / 2 m v^2 (1 - (k_upright(i) / k_upright(r))^2) $
    です。かっこの中は1より小さいので、$m v^2 >= 2 E$ です。すると
    $ k_upright(i) / k_upright(r) = Gamma / (2 ℏ v) dot ℏ / (m v) = Gamma / (2 m v^2) <= Gamma / (4 E) $
    で、$Gamma << E$ なら、とても小さい数です。その2乗を1に対して落としてよいので、$E approx m v^2 \/ 2$、つまり $v approx sqrt(2 E \/ m)$ です。
    #kotae[$ℏ^2 (k_upright(r)^2 - k_upright(i)^2) \/ (2 m) = E$ と $ℏ^2 k_upright(r) k_upright(i) \/ m = Gamma \/ 2$ から、$k_upright(i) = Gamma \/ (2 ℏ v)$。速さのずれの割合は $(Gamma \/ (4 E))^2$ より小さく、無視できる。]

    #strong[(2)]　$abs(ee^(ii k x)) = abs(ee^(ii k_upright(r) x)) ee^(-k_upright(i) x) = ee^(-k_upright(i) x)$ なので、確率密度は
    $ abs(psi)^2 = abs(A)^2 ee^(-2 k_upright(i) x) = abs(psi(0))^2 ee^(-x \/ ell), quad ell = 1 / (2 k_upright(i)) = (ℏ v) / Gamma $
    です。時刻の部分 $ee^(-ii E t \/ ℏ)$ は、$E$ が実数なので大きさが1で、確率密度には現れません。

    確率流は、$partial psi \/ partial x = ii k psi$ から
    $ psi^* (partial psi) / (partial x) = ii (k_upright(r) + ii k_upright(i)) abs(psi)^2 = (-k_upright(i) + ii k_upright(r)) abs(psi)^2 $
    の虚部をとって
    $ j = (ℏ k_upright(r)) / m abs(psi)^2 = v abs(psi)^2 $
    です。$x$ で微分すると、$abs(psi)^2$ が $-1 \/ ell$ 倍になります。
    $ (dif j) / (dif x) = -v / ell abs(psi)^2 = -v dot Gamma / (ℏ v) abs(psi)^2 = -Gamma / ℏ abs(psi)^2 $
    (1) の虚部の式だけを使ったので、$Gamma << E$ という近似は要りません。

    幅 $dif x$ のうすい層を考えます。左から入る流れは、右から出る流れより $(Gamma \/ ℏ) abs(psi)^2 dif x$ だけ大きくなっています。その分が、この層で毎秒吸いこまれます。入る分と、出る分と吸いこまれる分の和がつり合っているので、中の確率密度は時刻が変わっても同じです。
    #kotae[$ell = ℏ v \/ Gamma$、$j = v abs(psi)^2$。どの場所でも、入る流れと出る流れの差が、ちょうど吸いこまれる分になっているので、流れは減っても確率密度は変わらない。]

    #strong[(3)]　$v = 2.2 times 10^3$~m/s を入れます。
    $ ell = (ℏ v) / Gamma = (6.58 times 10^(-16) times 2.2 times 10^3) / (1.0 times 10^(-7)) "m" approx 1.45 times 10^(-5) "m" $
    厚さ 50 μm は $ell$ の $50 \/ 14.5 approx 3.45$ 倍なので、通り抜ける割合は $ee^(-3.45) approx 0.032$、約 3.2% です。

    10倍速い中性子では、$ell$ も10倍になります。厚さは $ell$ の 0.345 倍しかないので、$ee^(-0.345) approx 0.71$、約 71% が通り抜けます（図1）。
    #zu([1], fig-decay, [物質の中の確率密度。速い中性子（橙の破線）ほど、奥まで届く。])
    #kotae[$ell approx 14$~μm、約 3.2%。10倍速い中性子では約 71%。]

    #strong[(4)]　厚さ $d$ の板の中にいる時間は $d \/ v$ です。1秒あたり $Gamma \/ ℏ$ の割合で消えていくと、残る割合は $ee^(-(Gamma \/ ℏ)(d \/ v)) = ee^(-d \/ ell)$ で、(2) と同じになります。$Gamma \/ ℏ approx 1.52 times 10^8 space "s"^(-1)$ です。速さ 2.2 km/s の中性子は板の中に $2.27 times 10^(-8)$~s だけいるので、2つをかけると 3.45 で、(3) の指数と合います。10倍速い中性子は、いる時間が 1/10 なので、あまり消えずに通り抜けます。

    $E < V$ の場所にしみ出した波は、実数の関数 $ee^(-kappa x)$ に、場所によらない位相をかけた形です。このとき $psi^* partial psi \/ partial x$ は実数なので、確率流はどこでも0です。粒子は奥へ流れているのでも、消えているのでもなく、奥ほど見つかりにくいだけです。

    吸いこむ物質では、確率流 $v abs(psi)^2$ が0でなく、進むにつれて減っていきます。こちらは、粒子が奥へ進みながら、途中で消えていくようすです。確率密度のグラフの形は同じでも、流れを見ると区別できます。
    #kotae[中にいる時間 $d \/ v$ のあいだに割合 $Gamma \/ ℏ$ で消えると、残りは $ee^(-Gamma d \/ (ℏ v))$ で、(2) と同じ。しみ出しでは流れが0、吸いこむ物質では流れがあって、進むにつれて減る。]
  ]
  #verify(
    unit: [$ℏ v \/ Gamma$ は、eV·s·(m/s)/eV = m です。$Gamma \/ ℏ$ は 1/s で、$abs(psi)^2$ をかけると、$upright(d) j \/ upright(d) x$ と同じ単位になります。],
    limit: [$Gamma -> 0$ では $ell$ が限りなく長くなり、流れはどこでも同じになります。ふつうの平面波に戻ります。],
    number: [$v = 2.2$~km/s の中性子の運動エネルギーは、$m = 1.675 times 10^(-27)$~kg から約 0.025 eV です。$Gamma \/ (4 E) approx 1 times 10^(-6)$ で、$Gamma << E$ は十分に成り立っています。],
  )
  #pitfall[
    #slip([確率密度も $ee^(-k_upright(i) x)$ で減るとする], [$ee^(-k_upright(i) x)$ は波動関数の大きさです。確率密度はその2乗なので、$ee^(-2 k_upright(i) x)$ です。], [$ell$ が2倍の約 29 μm になり、通り抜ける割合が約 18% と出ます。(4) の、時間で数えた割合と合わないことで気づけます。])
    #slip([確率密度が時刻によらないので、連続の式から $upright(d) j \/ upright(d) x = 0$ とする], [$partial abs(psi)^2 \/ partial t + partial j \/ partial x = 0$ は、$V$ が実数のときの式です。虚数の部分があると、右辺に $-(Gamma \/ ℏ) abs(psi)^2$ が残ります。], [流れが変わらないなら、板を通り抜ける割合は、厚さによらず 100% になってしまいます。])
  ]
  #further[
    いろいろな速さ $v$ の中性子で、通り抜ける割合 $T$ を測ると、$ln(1 \/ T) = Gamma d \/ (ℏ v)$ なので、$1 \/ v$ に比例します。横軸を $1 \/ v$ にしたグラフの傾きから、$Gamma$ がわかります。遅い中性子ほどよく吸収されるのは、物質の中に長くいるからです。
  ]
]
