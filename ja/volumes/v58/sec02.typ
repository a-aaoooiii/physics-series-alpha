#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：半径 r の位置の、厚さ dr・底面積 A の小さな柱。内側の面を押す力 P(r)A、外側の面を押す力 P(r + dr)A、重力 G M(r) ρ A dr / r²。
#let fig21 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let R = 3.6
  arc((0, 0), start: 40deg, stop: 140deg, radius: 2.0, anchor: "origin", mode: "PIE", fill: c.blue.lighten(88%), stroke: none)
  arc((0, 0), start: 40deg, stop: 140deg, radius: R, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), (R * calc.cos(40deg), R * calc.sin(40deg)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((0, 0), (R * calc.cos(140deg), R * calc.sin(140deg)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.1, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.ink)[中心])
  content((0.12, 1.15), anchor: "west", lab(size: 8pt, fill: c.blue)[内側の質量\ $M(r)$])
  rect((-0.3, 2.0), (0.3, 2.5), fill: c.orange.lighten(75%), stroke: (paint: c.orange, thickness: 0.8pt))
  content((0, 2.25), lab(size: 8pt, fill: c.orange)[$dif r$])
  line((0.55, 1.65), (0.55, 2.05), stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((0.62, 1.75), anchor: "west", lab(size: 8pt, fill: c.green)[$P(r) A$])
  line((0.55, 2.95), (0.55, 2.55), stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((0.62, 2.85), anchor: "west", lab(size: 8pt, fill: c.green)[$P(r + dif r) A$])
  line((-0.55, 2.4), (-0.55, 1.8), stroke: (paint: c.purple, thickness: 1.0pt), mark: (end: "stealth", fill: c.purple, scale: 0.5))
  content((-0.62, 2.1), anchor: "east", lab(size: 8pt, fill: c.purple)[重力])
  line((0, 0.1), (0, 1.95), stroke: (paint: c.sub, thickness: 0.4pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.08, 0.9), anchor: "east", lab(size: 8pt, fill: c.sub)[$r$])
})

// 図2.2：一様な密度の星の、内側の質量 M(r)/M と圧力 P(r)/P_c（横は r/R）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 2.4
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.18 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.05, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$r slash R$])
  for (v, s) in ((0.5, [0.5]), (1.0, [1])) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, s))
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[0])
  let pts = range(0, 101).map(i => { let x = i / 100; (x * sx, x * x * x * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  let pts2 = range(0, 101).map(i => { let x = i / 100; (x * sx, (1 - x * x) * sy) })
  line(..pts2, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((1.0 * sx + 0.1, 1.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$M(r) slash M = (r slash R)^3$])
  content((0.22 * sx, (1 - 0.22 * 0.22) * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$P(r) slash P_"c" = 1 - (r slash R)^2$])
})

#opener(no: 2, title: [星の静水圧平衡], subtitle: [重力で縮もうとする星を、内側ほど高い圧力が支える])

#goals(time: [80〜100分],
  [半径$r$の内側の質量$M(r)$と、小さな柱にはたらく力のつり合いから、#strong[静水圧平衡]の式を導ける],
  [一様な密度の星で圧力の分布を求め、太陽の中心の圧力と温度を見積もれる],
  [静水圧平衡がくずれたときに星がつぶれる時間を見積もり、星がつり合いの状態にあることを説明できる],
)

#prereq[#box[第6巻第1・7節]（万有引力の法則、球殻の定理、ケプラーの法則）、#box[第36巻第3節]（理想気体の分配関数、状態方程式）、#box[第1節]（太陽の質量・半径）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

太陽は、約46#sym.wj;億年のあいだ、ほとんど同じ大きさで光り続けています。太陽をつくるガスは、自分自身の重力で中心に向かって引かれています。

それでもつぶれないのは、内側ほど圧力が高く、その圧力の差が重力を支えているからです。この節では、このつり合いを式に表し、太陽の中心がどれほどの圧力と温度になっているかを見積もります。星の構造を調べるすべての計算の出発点です。

#recall(src: [#box[第6巻第1・7節]、#box[第36巻第3節]、#box[第1節]])[
  - 万有引力の法則と球殻の定理（#box[第6巻第1節]）：質量$m_1$、$m_2$の2~つの質点は、たがいに$G m_1 m_2 slash r^2$の引力を及ぼします（$G = 6.674 times 10^(-11)$~N·m#super[2]/kg#super[2]）。一様な球殻は、外の質点を、中心に全質量を集めた質点と同じ力で引き、内の質点には力を及ぼしません。
  - ケプラーの第3法則（#box[第6巻第7節]）：質量$M$のまわりの楕円軌道の周期は$2 pi sqrt(a^3 slash (G M))$で、長半径$a$だけで決まります。まっすぐ落ちる運動は、とてもつぶれた楕円軌道の半周とみなせます（#box[第6巻]確認問題7.4）。
  - 理想気体の状態方程式（#box[第36巻第3節]）：$N$~個の粒子が体積$V$にある理想気体の圧力は$P = N k_"B" T slash V$です（$k_"B" = 1.381 times 10^(-23)$~#box[J/K]）。
  - 太陽の値（#box[第1節]）：質量#box[$M_dot.o = 1.989 times 10^(30)$~kg]、半径#box[$R_dot.o = 6.957 times 10^8$~m]です。
]

#part[つり合いの式]

#step(1, [内側の質量])[
  星は、中心からの距離$r$だけで密度$rho(r)$が決まる球だとします。半径$r$の球の内側の質量を$M(r)$と書くと、半径$r$から$r + dif r$の球殻の体積は$4 pi r^2 dif r$なので
  $ (dif M) / (dif r) = 4 pi r^2 rho(r), quad M(R) = M $
  です（$R$は星の半径、$M$は全質量）。球殻の定理から、半径$r$の位置の物質が受ける重力は、内側の質量$M(r)$が中心にあるときと同じで、外側の球殻からの力は打ち消し合います。

  半径$r$での重力の加速度の大きさは$g(r) = G M(r) slash r^2$です。
]

#step(2, [小さな柱にはたらく力])[
  半径$r$の位置に、底面積$A$、厚さ$dif r$の小さな柱を考えます（図2.1）。柱の質量は$rho A dif r$で、中心に向かって重力$G M(r) rho A dif r slash r^2$を受けます。

  内側の面は外向きに$P(r) A$、外側の面は内向きに$P(r + dif r) A$の力で押されます。柱が動かないなら、外向きの力の和が0なので
  $ P(r) A - P(r + dif r) A - (G M(r) rho A dif r) / r^2 = 0 $
  です。$P(r + dif r) - P(r) = (dif P slash upright(d) r) dif r$として$A dif r$で割ると、$dif P slash upright(d) r = -G M(r) rho slash r^2$になります（下の定義）。
]

#zu("2.1", fig21, [半径$r$で底面積$A$、厚さ$dif r$の柱を考える。内側の面を押す力$P(r) A$（上向き）と、外側の面を押す力$P(r + dif r) A$（下向き）の差が、質量$M(r)$による重力$G M(r) rho A dif r slash r^2$を支える。])

#definition(title: [定義　静水圧平衡])[
  重力と圧力の差がつり合って、物質が動かない状態を、#strong[静水圧平衡]（hydrostatic equilibrium）と呼びます。球対称の星では
  $ (dif P) / (dif r) = -(G M(r) rho(r)) / r^2 $
  で、圧力は中心ほど高くなります。
]

#readeq[
  - #strong[符号]：右辺は負なので、外へ行くほど圧力は下がります。星の表面（$r = R$）では、圧力はほぼ0です。
  - #strong[単位]：左辺の単位は#box[Pa/m]です。右辺の単位も$"N·m²/kg²" times "kg" times "kg/m³" slash "m²" = "N/m³" = "Pa/m"$です。
  - #strong[地球の大気と同じ式]：地表の近くで$G M(r) slash r^2$を一定の$g$とおくと$dif P slash upright(d) r = -rho g$で、空気や海の水の圧力が深さとともに増える式と同じです。
]

#part[中心の圧力と温度]

#step(3, [一様な密度の星])[
  いちばん簡単な場合として、密度がどこでも同じ$rho = 3 M slash (4 pi R^3)$の星を考えます。$M(r) = M (r slash R)^3$なので、静水圧平衡の式は
  $ (dif P) / (dif r) = -(G M (r slash R)^3) / r^2 (3 M) / (4 pi R^3) = -(3 G M^2) / (4 pi R^6) r $
  です。表面で$P(R) = 0$となるように積分すると
  $ P(r) = (3 G M^2) / (8 pi R^4) (1 - r^2 / R^2), quad P_"c" = P(0) = (3 G M^2) / (8 pi R^4) $
  です（図2.2）。太陽の値を入れると
  $ P_"c" = (3 times 6.674 times 10^(-11) times (1.989 times 10^(30))^2) / (8 pi (6.957 times 10^8)^4) "Pa" med approx 1.3 times 10^(14) "Pa" $
  で、大気圧のおよそ#box[$10^9$~倍]です。
]

#zu("2.2", fig22, [一様な密度の星の、内側の質量$M(r) slash M$と圧力$P(r) slash P_"c"$。質量は外側に多く、圧力は中心で最も高く表面で0になる。])

#step(4, [本当の星は中心ほど密度が高い])[
  本当の星は、中心ほど密度が高くなっています。標準太陽模型と呼ばれる詳しい計算では、太陽の中心の密度は、平均の密度$1.41 times 10^3$~kg/m#super[3]の約100~倍の、$1.5 times 10^5$~kg/m#super[3]ほどです。

  そのため中心の圧力は、一様な密度の場合よりずっと高く、約#box[$2.5 times 10^(16)$~Pa]です。一様な密度の見積もりは、中心の圧力を200#sym.wj;分の1ほどに小さく見積もります。

  密度の分布がどうであっても、静水圧平衡にある球対称の星の中心の圧力は$G M^2 slash (8 pi R^4)$より大きいことが示せます（確認問題2.3）。
]

#example("read-2",split:false,title: [太陽の中心の温度の見積もり])[
  中心のガスを理想気体とします。太陽の中心では、水素とヘリウムは電離して、原子核と電子がばらばらに動いています。

  1~つの粒子の平均の質量を$mu m_p$と書くと（#box[$m_p = 1.673 times 10^(-27)$~kg]は陽子の質量）、単位体積あたりの粒子の数は$rho slash (mu m_p)$で、状態方程式は
  $ P = rho / (mu m_p) k_"B" T, quad T = (mu m_p P) / (rho k_"B") $
  です。水素は質量$m_p$あたり2~つ（陽子と電子）、ヘリウム4は$4 m_p$あたり3~つ（原子核と電子2~つ）の粒子になります。

  質量の約73%が水素、約25%がヘリウムの太陽の組成では、質量$m_p$あたりの粒子の数は$1 slash mu = 2 times 0.73 + 3 slash 4 times 0.25 approx 1.65$で、$mu approx 0.6$です。一様な密度の星の中心の圧力と、平均の密度を入れると
  $ T_"c" approx (0.6 times 1.673 times 10^(-27) times 1.3 times 10^(14)) / (1.41 times 10^3 times 1.381 times 10^(-23)) "K" med approx 7 times 10^6 "K" $
  です。標準太陽模型の値は#box[$1.57 times 10^7$~K]で、桁はよく合います。中心の圧力も密度も一様な場合より100~倍以上大きいので、その比で決まる温度は、2~倍ほどしかずれません。

  太陽の中心は、1000#sym.wj;万Kをこえる高温の気体です。
]

#part[つり合いがくずれたら]

#step(5, [つぶれるまでの時間])[
  もし圧力が急になくなったら、星はどれくらいの時間でつぶれるでしょうか。表面の物質は、中心に向かってほぼ自由に落ちます。

  半径$R$から中心まで、質量$M$に引かれて落ちる時間は、ケプラーの第3法則で、長半径$R slash 2$のとてもつぶれた楕円軌道の周期の半分と考えて（#box[第6巻第7節]）
  $ t_"ff" = 1 / 2 sqrt((4 pi^2 (R slash 2)^3) / (G M)) = sqrt((3 pi) / (32 G rho)) $
  です（$rho = 3 M slash (4 pi R^3)$は平均の密度）。これを自由落下時間（free-fall time）と呼びます。太陽では
  $ t_"ff" = sqrt((3 pi) / (32 times 6.674 times 10^(-11) times 1.41 times 10^3)) "s" med approx 1.8 times 10^3 "s" $
  で、約30分です。つり合いがずれていれば、太陽は30分ほどの時間で、目に見えて縮むか広がるはずです。

  太陽が#box[何十億年]もほとんど同じ大きさで光っていることから、星は、ほぼ完全に静水圧平衡にあると考えてかまいません。
]

#stuck[
  #qa(
    [球殻の定理が使えるのは、密度が半径だけで決まるときだけですか。],
    [はい。球殻の定理は、一様な球殻について成り立つので、どの球殻も一様、つまり密度が$r$だけで決まる球対称のときに使えます。速く自転して平たくなった星では、補正が要ります。],
  )
  #qa(
    [太陽の中のガスの圧力は、地上の気体と同じように考えてよいのですか。],
    [太陽の中心は水の150~倍ほどの密度ですが、電離した原子核と電子は原子よりずっと小さく、となりの粒子とのクーロンのエネルギーも$k_"B" T$の20#sym.wj;分の1ほどなので、理想気体の式がよい近似で成り立ちます。理想気体の式が使えなくなるのは、白色矮星のように、量子力学の縮退圧を無視できないほど密になったときです（#box[第7節]）。],
  )
]

#misread[
  「中心の圧力を生み出すのは、おもに外側の層の重さ」は、本当の星にはあてはまりません。静水圧平衡の式の右辺には、その位置の密度と内側の質量の両方が入ります。

  本当の星は中心ほど密度が高いので、中心に近い部分が圧力の大部分を生み出しています。
]

#summary[静水圧平衡は$dif P slash upright(d) r = -G M(r) rho slash r^2$で、圧力の差が重力を支えます。\ 太陽の中心は、圧力#box[$10^(16)$~Pa]ほど、温度1000#sym.wj;万K以上です。]

#exercise("E2-0", [同じ質量で半径が違う星],kind:[例題])[
質量と組成が等しく、半径が一方は他方の2~倍の星があります。各星の密度は一様で、理想気体の圧力だけで重力を支えます。大きい星の中心の圧力と温度は小さい星の何倍ですか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  一様な密度の星を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　太陽の平均の密度を求めなさい。],
    [(2)　底面積$A$、厚さ$dif r$の柱の力のつり合いから静水圧平衡の式を導き、一様な密度の星で積分して、ステップ3の$P(r)$になることを確かめなさい。],
    [(3)　地球（#box[$M = 5.97 times 10^24$~kg]、#box[$R = 6.37 times 10^6$~m]）を一様な密度の球とみて、中心の圧力を求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  中心の温度と、つり合いの速さを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$10 M_dot.o$・$5 R_dot.o$の星の中心の温度を、密度が一様な理想気体の星として、$mu=0.6$で見積もりなさい。],
    [(2)　自由落下時間の式$t_"ff" = sqrt(3 pi slash (32 G rho))$を、楕円軌道の周期の半分から導き、太陽がつり合いの状態にあるといえる理由を説明しなさい。],
    [(3)　平均の密度が$10^9$~kg/m#super[3]の白色矮星の自由落下時間を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  中心の圧力の下限を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　静水圧平衡の式と$dif M slash upright(d) r = 4 pi r^2 rho$を使って、次の式を示しなさい。
    $ dif / (dif r) (P + (G M^2) / (8 pi r^4)) = -(G M^2) / (2 pi r^5) $],
    [(2)　（1）から、中心の圧力が$P_"c" > G M^2 slash (8 pi R^4)$を満たすことを示しなさい（中心の近くでは$M(r) prop r^3$）。],
    [(3)　（2）の下限を太陽について求め、一様な密度の場合の$P_"c"$と比べなさい。],
  )
]

#deepdive[
  静水圧平衡の式だけでは、圧力と密度の2~つの未知の関数を決められません。圧力と密度の関係（状態方程式）を加える必要があり、ふつうは温度も入るので、エネルギーの出入り（#box[第4・5節]）も合わせて解きます。

  とくに$P = K rho^(1 + 1 slash n)$の形を仮定した星をポリトロープと呼び、静水圧平衡の式はレイン-エムデン方程式という1~つの微分方程式になります。

  $n = 3$のポリトロープは、太陽の構造のよい近似になっているほか、相対論的な電子の縮退圧で支えられる白色矮星にもあてはまり、その質量の上限（#box[第7節]）の係数を与えます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([内側の質量と小さな柱の力のつり合いから、静水圧平衡の式を導ける], [ステップ1・2、定義（静水圧平衡）、図2.1、式を読む]),
  ([一様な密度の星の圧力の分布を求め、太陽の中心の圧力と温度を見積もれる], [ステップ3・4、図2.2、#study-ref("read-2")[解説例「太陽の中心の温度の見積もり」]、確認問題2.1・2.3]),
  ([自由落下時間を見積もり、星がつり合いの状態にあることを説明できる], [ステップ5、確認問題2.2]),
)

#nextsec([第3節　ビリアル定理])[
  静水圧平衡の式を星全体で足し合わせると、重力のエネルギーと熱のエネルギーのあいだの簡単な関係が出ます。そこから、星が光を出すと、逆に温度が上がるというふしぎな性質を学びます。
]
]
