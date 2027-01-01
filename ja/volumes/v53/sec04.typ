#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：1~次元の強束縛近似の帯 E = ε0 − 2t cos ka（青）。横は ka/π（−1〜1）、縦は (E − ε0)/t（−2〜2）。
// 8個の原子の輪で許される波数 ka = 2πm/8（m = −3, …, 4）の8つの状態を点で示す。灰の破線は原子の準位 ε0。右の印は帯の幅 4t。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.55
  let x0 = -1.25 * sx
  let y0 = -2.7 * sy
  line((x0, y0), (1.25 * sx, y0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  line((x0, y0), (x0, 2.9 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((1.25 * sx + 0.08, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((x0, 2.9 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$E$])
  for (t, s) in ((-1, [$-pi slash a$]), (0, [$0$]), (1, [$pi slash a$])) {
    line((t * sx, y0 - 0.06), (t * sx, y0 + 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, y0 - 0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  for (v, s) in ((-2, [$epsilon_0 - 2 t$]), (0, [$epsilon_0$]), (2, [$epsilon_0 + 2 t$])) {
    line((x0 - 0.06, v * sy), (x0 + 0.06, v * sy), stroke: 0.5pt + c.sub)
    content((x0 - 0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub, s))
  }
  line((-1 * sx, 0), (1 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for x in (-1, 1) { line((x * sx, y0), (x * sx, 2.4 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  fplot(t => -2 * calc.cos(calc.pi * t), -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.1pt + c.blue)
  for m in range(-3, 5) {
    let t = m / 4
    circle((t * sx, -2 * calc.cos(calc.pi * t) * sy), radius: 0.06, fill: c.orange, stroke: none)
  }
  // 幅 4t
  let xb = 1.12 * sx
  line((xb, -2 * sy), (xb, 2 * sy), stroke: 0.6pt + c.red)
  line((xb - 0.06, -2 * sy), (xb + 0.06, -2 * sy), stroke: 0.6pt + c.red)
  line((xb - 0.06, 2 * sy), (xb + 0.06, 2 * sy), stroke: 0.6pt + c.red)
  content((xb + 0.1, 0.35 * sy), anchor: "west", lab(size: 7.5pt, fill: c.red)[$4 t$])
})

// 図4.2：原子の間隔 d を小さくすると、原子の2つの準位（ε1 = −1、ε2 = 0、単位は任意）が帯に広がる模式図（単純立方格子、幅 12t）。
// t1(d) = 0.05 e^{−(d/d0 − 1)/0.25}、t2(d) = 0.07 e^{−(d/d0 − 1)/0.30}。横は d/d0（0.75〜2.2）。d = d0 ですき間 0.28、d が小さいと2つの帯は重なる。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 0.62
  let t1 = d => 0.05 * calc.exp(-(d - 1) / 0.25)
  let t2 = d => 0.07 * calc.exp(-(d - 1) / 0.30)
  let X = d => (d - 0.75) * sx
  let y0 = -2.05 * sy
  line((0, y0), (X(2.25), y0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  line((0, y0), (0, 1.35 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((X(2.25) + 0.08, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$d slash d_0$])
  content((0, 1.35 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$E$])
  for (d, s) in ((1, [$1$]), (1.5, [$1.5$]), (2, [$2$])) {
    line((X(d), y0 - 0.06), (X(d), y0 + 0.06), stroke: 0.5pt + c.sub)
    content((X(d), y0 - 0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  let ds = range(0, 146).map(i => 0.75 + i * 0.01)
  // 2つの帯を半透明にぬり、重なる場所が見えるようにする。ふちの線はあとから描く
  for (eps, tt, col) in ((-1.0, t1, c.blue), (0.0, t2, c.orange)) {
    let up = ds.map(d => (X(d), (eps + 6 * tt(d)) * sy))
    let lo = ds.rev().map(d => (X(d), (eps - 6 * tt(d)) * sy))
    line(..(up + lo), close: true, fill: col.lighten(40%).transparentize(55%), stroke: none)
  }
  for (eps, tt, col) in ((-1.0, t1, c.blue), (0.0, t2, c.orange)) {
    line(..ds.map(d => (X(d), (eps + 6 * tt(d)) * sy)), stroke: 0.6pt + col)
    line(..ds.map(d => (X(d), (eps - 6 * tt(d)) * sy)), stroke: 0.6pt + col)
  }
  line((X(1), y0), (X(1), 1.2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((X(1) + 0.06, 1.12 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[実際の間隔$d_0$])
  content((X(2.22), -1.0 * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$epsilon_1$])
  content((X(2.22), 0), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$epsilon_2$])
})

#opener(no: 4, title: [強束縛近似], subtitle: [原子の軌道を並べて、帯を作る])

#goals(time: [80〜100分],
  [原子の軌道を波数ごとの位相で重ねた関数がブロッホの定理を満たすことを示し、となりの原子へ移る強さ$t$から、1~次元の帯$E(k) = epsilon_0 - 2 t cos k a$を導ける],
  [帯の幅が$t$と、となりの原子の数で決まり、原子の間隔が狭いほど帯が広がることを説明できる],
  [原子1~つの準位から$N$~個の状態をもつ帯ができること、単位胞に2~つの原子があると2~本の帯とすき間ができることを、行列の固有値から求められる],
)

#prereq[#box[第9巻]#sym.wj;#box[第9節]（輪の基準振動）、#box[第43巻]#sym.wj;#box[第7節]（量子力学の変分法）、#box[第53巻]#sym.wj;#box[第2節]（ブロッホの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]では、ポテンシャルが弱く、電子がほとんど自由に動く場合を考えました。けれども、原子の内側の電子や、遷移金属のd電子のように、電子が原子に強く結びついている場合もあります。

その極限では、電子はまず原子の軌道に入っていて、ときどきとなりの原子へ移る、と考えるほうが自然です。

この節では、原子の軌道を並べてブロッホ関数を作り、帯の形と幅を求めます。弱いポテンシャルと強いポテンシャルの両側から見ることで、帯とすき間の考えがどんな結晶にも使えるとわかります。

#recall(src: [#box[第9巻]#sym.wj;#box[第9節]、#box[第43巻]#sym.wj;#box[第7節]、#box[第53巻]#sym.wj;#box[第2節]])[
  - 輪の基準振動（#box[第9巻]#sym.wj;#box[第9節]）：$N$~個のおもりが輪につながった列では、$x_n = ee^(ii n theta)$を入れると$x_(n + 1) + x_(n - 1) = 2 cos theta dot x_n$で、輪につながる条件から$theta_j = 2 pi j slash N$（$j = 0, 1, dots, N - 1$）です。ちがう$j$の形はたがいに直交します。
  - 量子力学の変分法（#box[第43巻]#sym.wj;#box[第7節]）：正規直交な関数$phi_i$を組み合わせた$psi = sum_i c_i phi_i$を、試しの関数にします。係数の条件は
    $ sum_j H_(i j) c_j = E c_i, quad H_(i j) = chevron.l phi_i|hat(H)|phi_j chevron.r $
    です。この行列の固有値が、エネルギーの近似になります。
  - ブロッホの定理（#box[第2節]）：周期的なポテンシャルの中の固有状態は、格子点$bold(R)$だけずらすと$ee^(ii bold(k) dot bold(R))$~倍になるようにとれます。波数$bold(k)$は、ブリルアンゾーンの中の$N$~個の値です。
]

#part[原子の軌道からブロッホ関数を作る]

#step(1, [原子の軌道の組み合わせ])[
  1~つの原子だけがあるとき、電子の軌道$phi(bold(r))$のエネルギーを$epsilon_a$とします。原子が格子点$bold(R)$に並んだ結晶では、それぞれの原子の軌道$phi_(bold(R)) (bold(r)) = phi(bold(r) - bold(R))$が$N$~個あります。

  原子が遠く離れていれば、この$N$~個はどれもエネルギー$epsilon_a$で、縮退しています。原子を近づけると、となりの原子のポテンシャルのために、軌道どうしが混ざります。そこで、#box[第43巻]#sym.wj;#box[第7節]にならい、試しの関数を
  $ psi = sum_(bold(R)) c_(bold(R)) phi_(bold(R)) $
  とします。ちがう原子の軌道の重なり$chevron.l phi_(bold(R))|phi_(bold(R')) chevron.r$は小さいとして0とおき、$phi_(bold(R))$を正規直交とみなします。
]

#step(2, [ハミルトニアンの行列])[
  行列$H_(bold(R) bold(R')) = chevron.l phi_(bold(R))|hat(H)|phi_(bold(R')) chevron.r$のうち、同じ原子のものを$epsilon_0$と書きます（まわりの原子のポテンシャルのぶん、$epsilon_a$から少しずれます）。

  すぐとなりの原子どうしのものを$-t$と書き、それより遠い原子どうしは0とします。ポテンシャルが引力で、軌道がs軌道のように符号を変えないときは、2~つの軌道が重なる場所でとなりの原子のポテンシャルが負なので、$t > 0$です。

  1~次元の鎖（間隔$a$、原子$n$の係数$c_n$）では、#box[第43巻]#sym.wj;#box[第7節]の式は
  $ epsilon_0 c_n - t (c_(n + 1) + c_(n - 1)) = E c_n $
  です。
]

#step(3, [ブロッホ和])[
  $N$~個の原子が輪につながっているとして、#box[第9巻]#sym.wj;#box[第9節]と同じく$c_n = ee^(ii k n a) slash sqrt(N)$を入れると、$c_(n + 1) + c_(n - 1) = 2 cos k a dot c_n$なので
  $ E(k) = epsilon_0 - 2 t cos k a $
  です。輪の条件から$k = 2 pi j slash (N a)$で、ゾーンの中に$N$~個あります。この和
  $ psi_(bold(k)) = 1 / sqrt(N) sum_(bold(R)) ee^(ii bold(k) dot bold(R)) phi_(bold(R)) $
  をブロッホ和（Bloch sum）と呼びます。格子点$bold(R')$だけずらすと、和の番号をつけかえて
  $ psi_(bold(k)) (bold(r) + bold(R')) = ee^(ii bold(k) dot bold(R')) psi_(bold(k)) (bold(r)) $
  なので、ブロッホの定理を満たします（確認問題4.1）。
]

#definition(title: [定義　強束縛近似])[
  原子の軌道の組み合わせを試しの関数にして、結晶の中の電子の帯を求める近似を、#strong[強束縛近似]（tight-binding approximation）と呼びます。

  ふつう、同じ原子の行列要素$epsilon_0$と、すぐとなりの原子へ移る行列要素$-t$だけを残します。
]

#theorem(title: [定理　強束縛近似の帯])[
  1~つの軌道をもつ原子が、間隔$a$の1~次元の鎖に並ぶとき、すぐとなりへ移る行列要素を$-t$とすると、帯のエネルギーは
  $ E(k) = epsilon_0 - 2 t cos k a $
  で、幅は$4 t$です。1辺$a$の単純立方格子では（ステップ4）
  $ E(bold(k)) = epsilon_0 - 2 t (cos k_x a + cos k_y a + cos k_z a) $
  で、幅は$12 t$です。どちらも、原子の数$N$と同じ数の状態があります。
]

#zu("4.1", fig41, [1~次元の強束縛近似の帯$E(k) = epsilon_0 - 2 t cos k a$（青）。橙の点は、8~個の原子の輪で許される8~つの状態。灰の破線は原子の準位$epsilon_0$。帯の幅は$4 t$。])

#readeq[
  - #strong[状態の数]：1~つの原子の1~つの準位から、$N$~個の状態をもつ帯が1~本できます。スピンの向きもこめると、1~本の帯に$2 N$~個の電子が入ります。この数え方は、#box[第5節]で金属と絶縁体を分けるときに使います。単位胞に原子が2~つあると、ブロッホ和も2~つになり、2#sym.wj;行2#sym.wj;列の行列から帯が2~本できます（確認問題4.3）。
  - #strong[帯の幅]：幅は、となりへ移る強さ$t$と、となりの原子の数で決まります。軌道が原子の近くに縮こまっていて、となりとの重なりが小さいほど、帯は細くなります。遷移金属のd電子の帯が、s電子の帯より細いのはこのためです。
  - #strong[底と上の端]：$k = 0$ではすべての軌道が同じ符号で重なり、エネルギーがいちばん低くなります。$k = pi slash a$では、となりどうしが逆の符号になり、いちばん高くなります。
]

#part[帯の幅と原子の間隔]

#step(4, [3~次元と、底の近くの形])[
  単純立方格子では、すぐとなりの6~つの原子$plus.minus a bold(e)_x$、#h(1.2pt)$plus.minus a bold(e)_y$、#h(1.2pt)$plus.minus a bold(e)_z$から同じように
  $ E(bold(k)) = epsilon_0 - t sum_(bold(delta)) ee^(ii bold(k) dot bold(delta)) = epsilon_0 - 2 t (cos k_x a + cos k_y a + cos k_z a) $
  です（$bold(delta)$はとなりの原子への6~つのベクトル）。$bold(k) = 0$で最小の$epsilon_0 - 6 t$、ゾーンの角$(pi slash a)(1, 1, 1)$で最大の$epsilon_0 + 6 t$です。

  底の近くでは$cos x approx 1 - x^2 slash 2$から
  $ E(bold(k)) approx epsilon_0 - 6 t + t a^2 k^2 $
  で、自由な電子と同じく$k^2$に比例します。$ℏ^2 k^2 slash (2 m)$とくらべると、質量$m$を$ℏ^2 slash (2 t a^2)$にかえた形です。この見方は、#box[第7節]で有効質量として扱います。
]

#zu("4.2", fig42, [原子の2~つの準位$epsilon_1$、$epsilon_2$が、間隔$d$を小さくすると帯に広がる模式図（単純立方格子で幅$12 t$。$t$は$d$とともに指数関数で小さくなるとした）。$d_0$ではすき間があり、近づけると帯が重なる。])

#step(5, [間隔を変える])[
  $t$は、となりの原子の軌道の重なりで決まります。原子の軌道は遠くで指数関数で小さくなるので、$t$も原子の間隔$d$とともに、ほぼ指数関数で小さくなります。

  原子を遠ざけると帯は細くなって原子の準位に戻り、近づけると帯は広がって、ちがう準位からできた帯どうしが重なることもあります（図4.2）。
]


#example("read-5",split:false,title: [帯の幅と底の形])[
  となりへ移る強さ$t = 0.50$~eV、間隔$a = 0.30$~nmとします。

  #strong[1~次元の鎖]　帯は$epsilon_0 - 1.0$~eVから$epsilon_0 + 1.0$~eVまでで、幅は$4 t = 2.0$~eVです。

  #strong[単純立方格子]　幅は$12 t = 6.0$~eVです。底の近くの$t a^2 k^2$の係数は
  $ t a^2 = 0.50 "eV" med times (0.30 "nm")^2 = 0.045 space "eV·nm"^2 $
  で、自由な電子の$ℏ^2 slash (2 m_e) = 0.0381 space "eV·nm"^2$より少し大きいので、底の近くの帯は自由な電子より少し強く曲がります。質量でいえば$m_e times 0.0381 slash 0.045 approx 0.85 m_e$の自由な粒子と同じ形です。
]

#stuck[
  #qa(
    [ブロッホ和で、$bold(k)$を$bold(k) + bold(G)$にかえるとどうなりますか。],
    [すべての格子点で$ee^(ii bold(G) dot bold(R)) = 1$なので、$ee^(ii (bold(k) + bold(G)) dot bold(R)) = ee^(ii bold(k) dot bold(R))$で、ブロッホ和はまったく同じ関数です。そのため$E(bold(k))$自身が逆格子ベクトルの周期をもち、$bold(k)$はゾーンの中だけを考えれば十分です。1~つの軌道からは1~本の帯しかできないので、自由な電子のように、放物線をずらして集める必要もありません。],
  )
]

#misread[
  「強束縛近似では、電子は原子に捕まっていて動けない」というのは誤りです。ブロッホ和は結晶全体に広がった状態で、電子はどの原子にも同じ確率でいます。

  $t$が小さいと、帯が細くなり、電子が動く速さが小さくなるだけです（#box[第6節]）。電子どうしの反発を考えない帯の考えでは、完全な結晶の中で$t$がどんなに小さくても、電子は止まりません（反発が強いときは#box[第5節]の深追い注意）。
]

#summary[原子の軌道のブロッホ和から、帯$E(k) = epsilon_0 - 2 t cos k a$ができ、幅は$4 t$です。\ 1~つの準位から$N$~個の状態の帯ができ、原子が近いほど帯は広がります。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  1~次元の強束縛近似を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ブロッホ和$psi_k = N^(-1 slash 2) sum_n ee^(ii k n a) phi(x - n a)$が、$psi_k (x + a) = ee^(ii k a) psi_k (x)$を満たすことを示しなさい（輪の上で、番号は$N$ごとにくり返すとします）。],
    [(2)　4~個の原子の輪で、4#sym.wj;行4#sym.wj;列の行列$H_(n m)$を書き、固有値を求めなさい。どの固有値が縮退していますか。],
    [(3)　$E(k) = epsilon_0 - 2 t cos k a$の帯の、エネルギーごとの状態の数（状態密度）が、帯の両端で大きくなる理由を、$upright(d) E slash upright(d) k$を使って説明しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  1辺$a$の単純立方格子の帯$E(bold(k)) = epsilon_0 - 2 t (cos k_x a + cos k_y a + cos k_z a)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(k) = 0$、$(pi slash a)(1, 0, 0)$、$(pi slash a)(1, 1, 0)$、$(pi slash a)(1, 1, 1)$でのエネルギーを求めなさい。],
    [(2)　$t = 0.10$~eV、$a = 0.30$~nmのとき、帯の幅と、底の近くの帯と同じ形になる自由な粒子の質量を、$m_e$の何倍か求めなさい（$ℏ^2 slash (2 m_e) = 0.0381$~#box[eV·nm]²）。],
    [(3)　$k$の向きが$(1, 1, 1)$のとき、底の近くの形$epsilon_0 - 6 t + t a^2 k^2$が向きによらないことを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  帯の幅と、2~種類の原子が交互に並ぶ鎖を調べます。軌道どうしは直交し、隣り合う原子の間だけ電子が移れるとします。スピンによるエネルギーの違いは無視します。

  原子の間隔を変えるのは小問1だけです。小問2と3では、隣の原子までの距離と単位胞の長さを区別してください。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$t$が原子の間隔$d$によって$t = t_0 ee^(-(d - d_0) slash ell)$（$ell = 0.05$~nm）と変わるとします。圧力で、$d_0 = 0.30$~nmの間隔が1%縮むと、帯の幅は#box[#set text(cjk-latin-spacing: none);何%]広がりますか。],
    [(2)　原子A（$x = n a$、準位$epsilon_A$）と原子B（$x = n a + a slash 2$、準位$epsilon_B$）が交互に並ぶ鎖で、となりへ移る行列要素を$-t$とします。AとBのブロッホ和の2#sym.wj;行2#sym.wj;列の行列を作り、2~本の帯$E_plus.minus (k)$と、$k = pi slash a$のすき間を求めなさい。],
    [(3)　(2)で$epsilon_A = epsilon_B$なら、2~本の帯は、間隔$a slash 2$の1~種類の原子の鎖の帯を、#h(1.2pt)$abs(k) <= pi slash a$に折り返したものになることを示しなさい。],
  )
]

#deepdive[
  1~つの帯のブロッホ関数を波数について重ね直すと、原子のまわりにまとまり、たがいに直交する関数（ワニエ関数。ワニエ、1937~年）が作れます。

  これを使うと、遠くへ移る項までふくめて、この節と同じ形の式が厳密に成り立ちます。強束縛近似は、炭素原子が蜂の巣の形に並んだ1層のグラフェンにもよく合い、となりへ移る強さ$t approx 2.7$~eVで表されます。

  この計算はウォレスが1947~年に黒鉛で行ったのが最初で、この模型では、2~本の帯がゾーンの角で円錐の形に接します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ブロッホ和がブロッホの定理を満たすことを示し、1~次元の帯を導ける], [ステップ1〜3、定義、定理、手が止まりやすいところ、確認問題4.1(1)]),
  ([帯の幅が$t$ととなりの数で決まり、間隔が狭いほど広がることを説明できる], [ステップ4・5、図4.2、#study-ref("read-5")[解説例「帯の幅と底の形」]、式を読む、よくある誤解、確認問題4.2・4.3(1)]),
  ([$N$~個の状態の帯と、2~つの原子の鎖の2~本の帯を行列から求められる], [ステップ3、図4.1、式を読む、確認問題4.1(2)(3)・4.3(2)(3)]),
)

#nextsec([第5節　金属と絶縁体])[
  1~本の帯に入る電子の数を数え、電子が帯をちょうど埋めるか、とちゅうまでしか埋めないかで、結晶が金属になるか絶縁体になるかが決まることを見ます。
]
]
