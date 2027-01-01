#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：(a) 原子核（陽子）の静止系では、電子が速度 v で回る。(b) 電子の静止系では、陽子が −v で回り、その電流が
// 電子の位置に磁場 B' をつくる。B' は軌道角運動量 L = r × m_e v と同じ向き（紙面の手前向き、⊙）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  // (a)
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.16, fill: c.orange-l, stroke: 0.8pt + c.orange)
  content((0, 0), lab(size: 7pt)[$+$])
  circle((R * calc.cos(-30deg), R * calc.sin(-30deg)), radius: 0.12, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((R * calc.cos(-30deg), R * calc.sin(-30deg)), (R * calc.cos(-30deg) + 0.55 * calc.cos(60deg), R * calc.sin(-30deg) + 0.55 * calc.sin(60deg)), stroke: 1pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.45))
  content((R * calc.cos(-30deg) + 0.62 * calc.cos(60deg) + 0.05, R * calc.sin(-30deg) + 0.62 * calc.sin(60deg)), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(v)$])
  content((R * calc.cos(-30deg) + 0.05, R * calc.sin(-30deg) - 0.18), anchor: "north-west", lab(size: 8pt)[電子])
  content((0, -R - 0.32), anchor: "north", lab(size: 8pt)[(a) 原子核の静止系])
  // (b)
  let ox = 4.6
  let ex = ox + R * calc.cos(-30deg)
  let ey = R * calc.sin(-30deg)
  circle((ex, ey), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((ex, ey), radius: 0.12, fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((ex + 0.18, ey - 0.12), anchor: "north-west", lab(size: 8pt)[電子])
  let px = ex + R * calc.cos(150deg)
  let py = ey + R * calc.sin(150deg)
  circle((px, py), radius: 0.16, fill: c.orange-l, stroke: 0.8pt + c.orange)
  content((px, py), lab(size: 7pt)[$+$])
  line((px, py), (px + 0.55 * calc.cos(240deg), py + 0.55 * calc.sin(240deg)), stroke: 1pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.45))
  content((px + 0.62 * calc.cos(240deg) - 0.05, py + 0.62 * calc.sin(240deg)), anchor: "east", lab(size: 8pt, fill: c.orange)[$-bold(v)$])
  circle((ex, ey + 0.55), radius: 0.13, stroke: 0.8pt + c.green)
  circle((ex, ey + 0.55), radius: 0.035, fill: c.green, stroke: none)
  content((ex + 0.18, ey + 0.55), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)'$])
  content((ex, ey - R - 0.32), anchor: "north", lab(size: 8pt)[(b) 電子の静止系（$bold(B)'$は手前向き）])
})

// 図5.2：2p の準位（6つの状態）がスピン軌道相互作用で分かれる様子。j = 3/2（4つ）は ⟨ξ⟩ℏ²/2 上がり、
// j = 1/2（2つ）は ⟨ξ⟩ℏ² 下がる。状態の数で重みをつけた平均（重心）は動かない。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.1
  line((0, 0), (1.8, 0), stroke: 1.4pt + c.ink)
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[2p（6つ）])
  line((1.8, 0), (3.0, 0.5 * u), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((1.8, 0), (3.0, -1.0 * u), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((3.0, 0.5 * u), (4.8, 0.5 * u), stroke: 1.4pt + c.orange)
  line((3.0, -1.0 * u), (4.8, -1.0 * u), stroke: 1.4pt + c.blue)
  line((3.0, 0), (4.8, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((4.9, 0.5 * u), anchor: "west", lab(size: 8pt, fill: c.orange)[$j = 3 slash 2$（4つ）：$+chevron.l xi chevron.r ℏ^2 slash 2$])
  content((4.9, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[重心])
  content((4.9, -1.0 * u), anchor: "west", lab(size: 8pt, fill: c.blue)[$j = 1 slash 2$（2つ）：$-chevron.l xi chevron.r ℏ^2$])
})

#opener(no: 5, title: [スピン軌道相互作用], subtitle: [電子から見た原子核の磁場が、スピンの向きで準位を分ける])

#goals(time: [80〜100分],
  [電子の静止系で見た原子核の磁場とスピンの磁気モーメントから、#strong[スピン軌道相互作用] $xi(r) hat(bold(L)) dot hat(bold(S))$を導ける],
  [角運動量の合成で$hat(bold(L)) dot hat(bold(S))$の値を求め、準位が$j = l plus.minus 1 slash 2$に分かれることを示せる],
  [水素原子の2pの分かれ幅を見積もり、ナトリウムのD線と比べられる],
)

#prereq[#box[第3節]（縮退のある摂動論）、#box[第31巻]#box[第5節]（電磁場のローレンツ変換）、#box[第42巻]#box[第1・5・6節]（g因子、角運動量の合成、クレブシュ-ゴルダン係数）、#box[第41巻]#box[第7節]（水素原子の波動関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ナトリウムの黄色い光（D線）をよく分けて見ると、589.0~nmと589.6~nmの2~本に分かれています。

#box[第41巻]のハミルトニアンでは、同じ$n$、$l$の状態はスピンの向きによらず同じエネルギーなので、この分かれ方は説明できません。

電子のスピンは磁気モーメントをもち、電子から見ると、まわりを回る原子核の電荷が磁場をつくります。

この節では、その相互作用を導き、縮退のある摂動論で準位の分かれ方を求めます。

#recall(src: [#box[第3節]、#box[第31巻]#box[第5節]、#box[第42巻]#box[第1・5節]])[
  - 電磁場のローレンツ変換（#box[第31巻]#box[第5節]）：速度$bold(V)$で動く慣性系では、$V << c$のとき、磁場は$bold(B)' approx bold(B) - bold(V) times bold(E) slash c^2$に見えます。
  - スピンの磁気モーメント（#box[第42巻]#box[第1節]）：$bold(mu) = -g (e slash (2 m_e)) bold(S)$（電子のスピンでは$g approx 2$）で、磁場の中のエネルギーは$-bold(mu) dot bold(B)$です。
  - 角運動量の合成（#box[第42巻]#box[第5節]）：$bold(J) = bold(L) + bold(S)$の量子数は$j = l plus.minus 1 slash 2$（$l >= 1$）で、$hat(bold(L)) dot hat(bold(S)) = (hat(J)^2 - hat(L)^2 - hat(S)^2) slash 2$です。
  - 縮退のある摂動論（#box[第3節]）：$hat(H)_0$とも摂動とも交換する演算子の固有値が違う状態どうしの$W$は0です。縮退した状態がその固有値で1~つずつ区別できる基底を選べば、$W$は対角です。
]

#part[電子から見た原子核の磁場]

#step(1, [電子の静止系での磁場])[
  水素原子の電子が、陽子のまわりを速度$bold(v)$で動いているとします。電子の位置$bold(r)$での陽子の電場は$bold(E) = e bold(r) slash (4 pi epsilon_0 r^3)$で、磁場はありません。

  その瞬間に電子と同じ速度で動く慣性系（電子の静止系）では、ローレンツ変換で$bold(V) = bold(v)$とおいて
  $ bold(B)' = -(bold(v) times bold(E)) / c^2 = e / (4 pi epsilon_0 c^2 r^3) bold(r) times bold(v) = e / (4 pi epsilon_0 m_e c^2 r^3) bold(L) $
  の磁場があります（$bold(L) = bold(r) times m_e bold(v)$）。電子から見ると陽子が回っていて、その電流が磁場をつくると考えても同じ向きです（図5.1）。
]

#zu("5.1", fig51, [(a)原子核の静止系では電子が回る。(b)電子の静止系では原子核が同じ向きに回り、その電流が電子の位置に、軌道角運動量$bold(L)$と同じ向きの磁場$bold(B)'$をつくる。])

#step(2, [スピンのエネルギー])[
  スピンの磁気モーメント$bold(mu) = -(e slash m_e) bold(S)$（$g = 2$）が$bold(B)'$の中でもつエネルギーは
  $ -bold(mu) dot bold(B)' = e / m_e bold(S) dot bold(B)' = e^2 / (4 pi epsilon_0 m_e^2 c^2 r^3) bold(L) dot bold(S) $
  です。ただし、電子は回っているので、電子の静止系は1~つの慣性系ではなく、瞬間ごとに乗りかえる慣性系です。

  その分を正しく扱うと、エネルギーはちょうど半分になります（トーマス因子$1 slash 2$）。ここでは結果だけを使います。
]

#definition(title: [定義　スピン軌道相互作用])[
  電子のポテンシャルエネルギーを$V(r)$とするとき、電子のスピンと軌道角運動量の間の相互作用
  $ hat(H)_"SO" = xi(r) hat(bold(L)) dot hat(bold(S)), quad xi(r) = 1 / (2 m_e^2 c^2) 1 / r (dif V) / (dif r) $
  を、#strong[スピン軌道相互作用]（spin-orbit interaction）と呼びます。

  水素原子では$V = -e^2 slash (4 pi epsilon_0 r)$なので、$xi(r) = e^2 slash (8 pi epsilon_0 m_e^2 c^2 r^3)$です。
]

#readeq[
  - #strong[向き]：$xi > 0$なので、$bold(L)$と$bold(S)$が同じ向きにそろうほうが、エネルギーは高くなります。
  - #strong[大きさの目安]：$m_e c^2 approx 511$~keVで割っているので、原子のエネルギー（eVの程度）に比べてとても小さく、摂動として扱えます。
  - #strong[ほかの原子]：中心力$V(r)$の中の電子では、電場が$bold(E) = (1 slash e)(dif V slash upright(d) r) bold(r) slash r$です（電子の電荷は$-e$）。ステップ1の$e slash (4 pi epsilon_0 r^3)$が$(1 slash (e r)) dif V slash upright(d) r$に変わるだけなので、同じ手順で定義の形になります。原子核の近くで$V$が急なほど、$xi$は大きくなります。
]

#part[準位の分かれ方]

#step(3, [どの状態から出発するか])[
  $n$と$l$を決めると、$m_l$が$2 l + 1$~通り、$m_s$が2~通りで、$2(2 l + 1)$~個の状態が同じエネルギーです。

  $hat(bold(L)) dot hat(bold(S)) = (hat(J)^2 - hat(L)^2 - hat(S)^2) slash 2$は$hat(J)^2$、$hat(J)_z$、$hat(L)^2$と交換します。合成した状態$|n, l, j, m_j chevron.r$（クレブシュ-ゴルダン係数でつくる状態）は$l$、$j$、$m_j$の組で1~つずつ区別できるので、#box[第3節]の定理から、これを出発点に選べば$W$は対角です。

  $hat(L)_z$と$hat(S)_z$は$hat(bold(L)) dot hat(bold(S))$と交換しないので、$m_l$と$m_s$を決めた状態は、$m_j = plus.minus (l + 1 slash 2)$の2~つをのぞいて、出発点になりません。
]

#step(4, [1~次の補正])[
  $r$の部分と角運動量の部分は分かれるので、1~次の補正は
  $ E^((1)) = chevron.l xi chevron.r_(n l) ℏ^2 / 2 (j (j + 1) - l (l + 1) - 3 / 4) $
  です（$chevron.l xi chevron.r_(n l)$は動径関数$R_(n l)$での平均）。$j = l + 1 slash 2$ではかっこの中が$l$、$j = l - 1 slash 2$では$-(l + 1)$なので
  $ E^((1)) = l / 2 chevron.l xi chevron.r_(n l) ℏ^2 quad (j = l + 1 slash 2), quad E^((1)) = -(l + 1) / 2 chevron.l xi chevron.r_(n l) ℏ^2 quad (j = l - 1 slash 2) $
  で、分かれ幅は$(2 l + 1) chevron.l xi chevron.r_(n l) ℏ^2 slash 2$です。$l = 0$では$hat(bold(L)) dot hat(bold(S)) = 0$で、分かれません。
]

#readeq[
  - #strong[名前]：分かれた準位を、$j$を右下に書いて、$2 upright(p)_(3 slash 2)$、$2 upright(p)_(1 slash 2)$のように呼びます。
  - #strong[重心]：$j = l + 1 slash 2$には$2 l + 2$~個、$j = l - 1 slash 2$には$2 l$~個の状態があり、状態の数で重みをつけた補正の和は$(2 l + 2) l - 2 l (l + 1) = 0$です。分かれても、準位の重心は動きません（図5.2）。
]

#zu("5.2", fig52, [2pの準位（6~つの状態）が、スピン軌道相互作用で$j = 3 slash 2$（4~つ）と$j = 1 slash 2$（2~つ）に分かれる。状態の数で重みをつけた平均（重心）は動かない。])

#example("read-4",split:false,title: [水素原子の2pの分かれ幅])[
  2pの動径関数$R_(2 1) = a_0^(-3 slash 2) rho ee^(-rho slash 2) slash (2 sqrt(6))$（$rho = r slash a_0$）で平均すると$chevron.l 1 slash r^3 chevron.r = 1 slash (24 a_0^3)$です（確認問題5.2）。分かれ幅は
  $ Delta E = 3 / 2 ℏ^2 e^2 / (8 pi epsilon_0 m_e^2 c^2) 1 / (24 a_0^3) = (E_"R")^2 / (8 m_e c^2) $
  です。最後の形は、$a_0 = 4 pi epsilon_0 ℏ^2 slash (m_e e^2)$と$E_"R" = e^2 slash (8 pi epsilon_0 a_0)$を使って書き直したものです（確認問題5.2）。$E_"R" = 13.6$~eV、$m_e c^2 = 5.11 times 10^5$~eVを入れると
  $ Delta E = (13.6 "eV")^2 / (8 times 5.11 times 10^5 "eV") approx 4.5 times 10^(-5) "eV" $
  で、eVの程度の準位の間隔に比べて、ずっと小さい値です。振動数にすると約11~GHzのマイクロ波に当たります。
]

#stuck[
  #qa(
    [電子の静止系では原子核が回って磁場をつくるのに、原子核の静止系には磁場がありません。どちらが正しいのですか。],
    [どちらも正しい見方です。電場と磁場は、慣性系ごとに見え方が変わります（#box[第31巻]#box[第5節]）。原子核の静止系では、動く磁気モーメントが電場の中で受ける効果として、同じエネルギーが出ます。エネルギーの計算には、スピンの磁気モーメントが止まって見える電子の静止系が便利です。],
  )
]

#misread[
  「スピン軌道相互作用があっても、$m_l$と$m_s$を決めた状態がそのまま固有状態である」は誤りです。

  $hat(bold(L)) dot hat(bold(S))$は$hat(L)_z$とも$hat(S)_z$とも交換しないので、固有状態は$j$と$m_j$を決めた状態で、$m_j = plus.minus (l + 1 slash 2)$の2~つをのぞいて、2~通りの$m_l$、$m_s$が混ざっています。

  保存するのは、$z$成分の和$m_j = m_l + m_s$です。
]

#summary[電子から見た原子核の磁場とスピンから、スピン軌道相互作用$xi(r) hat(bold(L)) dot hat(bold(S))$が出ます。\ $l >= 1$の準位は$j = l plus.minus 1 slash 2$に分かれ、水素の2pでは約$4.5 times 10^(-5)$~eVです。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  スピン軌道相互作用の形と、$hat(bold(L)) dot hat(bold(S))$の値を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$l = 2$のとき、$j$の値と、それぞれの$hat(bold(L)) dot hat(bold(S))$の値と状態の数を求めなさい。],
    [(2)　中心力のポテンシャルエネルギー$V(r)$の中の電子について、ステップ1・2と同じ手順で、定義の$xi(r)$を導きなさい（電子の電荷は$-e$で、トーマス因子$1 slash 2$も入れます）。],
    [(3)　$hat(bold(L)) dot hat(bold(S))$が$hat(L)_z$と交換しないことを、$[hat(L)_z, hat(L)_x hat(S)_x]$を計算して示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  水素原子の2pの分かれ幅を調べます。$E_"R"=13.6$~eV、$m_e c^2=5.11 times 10^5$~eV、$h=4.14 times 10^(-15)$~eV·sとします。動径関数は$rho=r slash a_0$として$R_(2 1)=rho ee^(-rho slash 2) slash sqrt(24a_0^3)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2pで$chevron.l 1 slash r^3 chevron.r = 1 slash (24 a_0^3)$を示しなさい。],
    [(2)　$Delta E = E_"R"^2 slash (8 m_e c^2)$を、$a_0$と$E_"R"$の式を使って導きなさい。],
    [(3)　$Delta E$に当たる電磁波の振動数を求め、$n = 2$から$n = 1$に移るときの光（10.2~eV）と、エネルギーの比を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ナトリウムのD線（589.0~nmと589.6~nm）を調べます（$h c = 1240$~eV·nm）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2~本の線は、3pが$j = 3 slash 2$と$1 slash 2$に分かれた準位から3sへ移るときの光です。3pの分かれ幅をeVで求めなさい。],
    [(2)　(1)は水素の2pの分かれ幅$4.52 times 10^(-5)$~eVの何倍ですか。],
    [(3)　589.0~nmの線は、$j = 3 slash 2$と$1 slash 2$のどちらから出る光ですか。$xi > 0$から説明しなさい。],
  )
]

#deepdive[
  トーマス因子（Thomas factor）$1 slash 2$は、慣性系を乗りかえるたびに電子の静止系の向きが少しずつ回る、相対論の効果（トーマス歳差）から来ます。

  相対論的な電子の方程式（ディラック方程式）を、速さが光より十分小さいとして近似すると、この因子が自然に出てきます（#box[第50巻]#box[第6節]「非相対論極限」）。

  水素原子では、運動エネルギーの相対論的な補正も同じ程度の大きさです。この2つを合わせた準位の分かれ方は#box[第55巻]#box[第1節]「微細構造」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電子の静止系の磁場とスピンの磁気モーメントから、スピン軌道相互作用を導ける], [ステップ1・2、図5.1、定義、式を読む（最初）、手が止まりやすいところ、確認問題5.1(2)]),
  ([角運動量の合成で$hat(bold(L)) dot hat(bold(S))$の値を求め、準位が$j = l plus.minus 1 slash 2$に分かれることを示せる], [ステップ3・4、式を読む（2~つめ）、図5.2、よくある誤解、確認問題5.1]),
  ([水素原子の2pの分かれ幅を見積もり、ナトリウムのD線と比べられる], [#study-ref("read-4")[解説例「水素原子の2pの分かれ幅」]、確認問題5.2・5.3]),
)

#nextsec([第6節　ゼーマン効果])[
  原子を磁場の中に置くと、準位がさらに分かれます。軌道とスピンの磁気モーメントのg因子が違うことから、$j$ごとに分かれ方の違う「ランデのg因子」を導き、弱い磁場と強い磁場での分かれ方の違いを見ます。
]
]
