#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：q/q最大 = sin ω0 t（青）と I/I0 = cos ω0 t（橙の破線）を1周期分。印：全部コイル（橙の丸）、全部コンデンサー（青の四角）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9 // 1/4 周期
  let sy = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  for k in (1, 2, 3, 4) {
    line((k * sx, -1.15 * sy), (k * sx, 1.15 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  line((-0.2, 0), (4 * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2 * sy), (0, 1.2 * sy + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * sx + 0.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  content((-0.1, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
  content((-0.26, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  fplot(u => calc.sin(u * 90deg), 0, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(u => calc.cos(u * 90deg), 0, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((1.32 * sx, 1.0 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$q \/ q_"最大"$])
  content((0.12, 1.12 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$I \/ I_0$])
  // 印（軸の下に並べる）
  for (k, name) in ((0, [0]), (1, [$T \/ 4$]), (2, [$T \/ 2$]), (3, [$3 T \/ 4$]), (4, [$T$])) {
    content((k * sx, -1.25 * sy), anchor: "north", lab(size: 8pt, fill: c.sub, name))
    if calc.even(k) {
      circle((k * sx, -2.0), radius: 0.09, fill: c.orange, stroke: none)
      content((k * sx, -2.14), anchor: "north", lab(size: 8pt, fill: c.orange)[コイル])
    } else {
      rect((k * sx - 0.08, -2.08), (k * sx + 0.08, -1.92), fill: c.blue, stroke: none)
      content((k * sx, -2.14), anchor: "north", lab(size: 8pt, fill: c.blue)[コンデンサー])
    }
  }
})

#solution([8], level: "kihon", title: [コイルの電流を、コンデンサーに移す], aim: [「電流が流れている」というはじめの条件から、回路の単振動の解を決めること。ポテンシャルの差の最大値を、方程式とエネルギーの保存の2通りで求めること。], fuda: "20-7, 20-6", back: [第7節のコイルとコンデンサーの回路の方程式と電気の単振動、第6節のコイルのエネルギー])[
  #plan[回路の方程式は、電荷から始まる振動と同じです。違うのは、はじめの条件だけです。時刻0に $q = 0$、$I = upright(d) q \/ upright(d) t = I_0$ なので、$cos$ ではなく $sin$ の形になります。(2) は、コイルにあった $L I_0^2 \/ 2$ が、すべてコンデンサーの $q^2 \/ (2 C)$ に移ったときが最大、と考えれば、方程式を解かなくても出せます。]
  #solve[
    #strong[(1)]　$q$ は、$I$ が流れこむ極板の電荷なので、$I = upright(d) q \/ upright(d) t$ です。回路を電流の向きに1周すると、極板のあいだの電場の線積分 $q \/ C$ が、自己誘導の起電力 $-L thin upright(d) I \/ upright(d) t$ に等しくなります。
    $ q / C = -L (dif I) / (dif t) quad "より" quad (dif^2 q) / (dif t^2) = -1 / (L C) q $
    これは、角振動数 $omega_0 = 1 \/ sqrt(L C)$ の単振動の式で、解は $q = A cos omega_0 t + B sin omega_0 t$ の形です。

    時刻0で $q = 0$ なので、$A = 0$ です。残った $q = B sin omega_0 t$ を微分すると $I = B omega_0 cos omega_0 t$ で、時刻0で $I = I_0$ なので、$B = I_0 \/ omega_0 = I_0 sqrt(L C)$ です。
    $ q(t) = I_0 sqrt(L C) sin omega_0 t $
    数値は、$L C = 0.040 times 1.0 times 10^(-6) = 4.0 times 10^(-8) space "s"^2$ なので、次のようになります。
    $ omega_0 = 1 / sqrt(4.0 times 10^(-8)) = 1 / (2.0 times 10^(-4)) = 5.0 times 10^3 "rad/s" $
    #kotae[$q(t) = I_0 sqrt(L C) sin omega_0 t$、$omega_0 = 1 \/ sqrt(L C) = 5.0 times 10^3$~rad/s。]

    #strong[(2)]　ポテンシャルの差は $q \/ C$ なので、$sin omega_0 t = 1$ のときに最大になります。
    $ (I_0 sqrt(L C)) / C = I_0 sqrt(L / C) = 2.0 times sqrt(0.040 / (1.0 times 10^(-6))) = 2.0 times 200 = 400 "V" $
    はじめて最大になるのは、$omega_0 t = pi \/ 2$ のときです。
    $ t = pi / (2 omega_0) = 3.14 / (2 times 5.0 times 10^3) approx 3.1 times 10^(-4) "s" $

    エネルギーの保存からも求めます。はじめ、エネルギーはすべてコイルにあります。
    $ 1 / 2 L I_0^2 = 1 / 2 times 0.040 times 2.0^2 = 0.080 "J" $
    ポテンシャルの差 $V$ が最大になるのは、電流が0になり、エネルギーがすべてコンデンサーに移ったときです。コンデンサーのエネルギーは $q^2 \/ (2 C) = C V^2 \/ 2$ なので
    $ 1 / 2 C V^2 = 0.080 quad "より" quad V = sqrt((2 times 0.080) / (1.0 times 10^(-6))) = 400 "V" $
    で、方程式から求めた値と一致します。
    #kotae[最大値は $I_0 sqrt(L \/ C) = 400$~V、時刻は $pi \/ (2 omega_0) approx 0.31$~ms。\ エネルギーの保存（0.080 J）からも 400 V になる。]

    #strong[(3)]　$q$ は $sin$、$I = I_0 cos omega_0 t$ は $cos$ の形です（図2）。周期は $T = 2 pi \/ omega_0 approx 1.3$~ms です。エネルギーがすべてコイルにあるのは、$q = 0$ になる $t = 0$、$T \/ 2$、$T$ です。すべてコンデンサーにあるのは、$I = 0$ になる $t = T \/ 4$、$3 T \/ 4$ です。

    保存するのは、エネルギーであって、ポテンシャルの差ではありません。電池は、数 V のままで、時間をかけて電荷を押し続け、コイルに 0.080 J をたくわえました。コンデンサーに移っても、エネルギーは 0.080 J のままで、増えていません。

    ところが、このコンデンサーは静電容量が小さく、少しの電荷でポテンシャルの差が大きくなります。もし差が 2 V なら、たまるエネルギーは $C V^2 \/ 2 = 2 times 10^(-6)$~J だけです。0.080 J を全部受けとるには、400 V が必要です。
    #kotae[グラフと印は図2。電池は時間をかけて 0.080 J をたくわえた。同じ 0.080 J を\ 静電容量の小さいコンデンサーが受けとるので、ポテンシャルの差が大きくなる。]

    #zu([2], fig-k08a, [$q$（青の実線）と $I$（橙の破線）を、それぞれの最大値で割った値。下の印は、エネルギーがすべてコイルにある時刻（橙の丸）と、すべてコンデンサーにある時刻（青の四角）。])
  ]
  #verify(
    unit: [$L \/ C$ の単位は $"H/F" = ("V" dot "s/A") \/ ("A" dot "s/V") = ("V/A")^2 = Omega^2$ です。$sqrt(L \/ C)$ の単位は Ω で、電流をかけると V になります。],
    limit: [静電容量を大きくすると、$I_0 sqrt(L \/ C)$ は小さくなります。$C$ を4倍にすると、最大の差は半分の 200 V です。反対に $C -> 0$ とすると、差は限りなく大きくなります。コンデンサーのないままコイルの電流を切ると、非常に大きな起電力が生まれることと合います。],
    number: [最大の電荷は $q_"最大" = 2.0 times 2.0 times 10^(-4) = 4.0 times 10^(-4)$~C です。$q_"最大" \/ C = 400$~V で、(2) と合います。エネルギー $q_"最大"^2 \/ (2 C)$ も $1.6 times 10^(-7) \/ (2.0 times 10^(-6)) = 0.080$~J です。],
  )
  #pitfall[
    - 電荷から始まる振動の式 $q = q_0 cos omega_0 t$ を、そのまま使う→この式では、時刻0に電荷があり、電流は0です。ここでは逆に、電流があり、電荷は0です。→$t = 0$ を入れて、はじめの条件に合うかを見ると気づけます。
    - ポテンシャルの差が最大になるのを、電流が最大の時刻0だと考える→差は $q \/ C$ なので、電流ではなく電荷で決まります。→時刻0では $q = 0$ で、差は0です。
    - 最大の差を $I_0 L \/ C$ とし、平方根を忘れる→$8.0 times 10^4$~V になります。→$L \/ C$ の単位は $Omega^2$ なので、電流をかけても V にならないことで気づけます。
  ]
  #further[図1の回路に小さな抵抗があると、振動は少しずつ弱まり、0.080 J は最後にすべて熱に変わります。スイッチと並列にコンデンサーを入れておくと、切ったときのコイルの電流の行き場ができ、火花をおさえられます。また、極板のあいだには電荷の流れがないのに、回路の電流は流れ続けています。このことは、第21巻第2節「変位電流」で考えます。]
]
