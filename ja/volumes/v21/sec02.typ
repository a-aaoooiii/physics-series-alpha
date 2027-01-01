#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：充電しているコンデンサー（図1.1と同じ配置）。極板のあいだには電場（青）があり、袋の面 S2（紫の破線）はそれを横切る。
// 導線の電流 I（橙）が S1 を通るのと同じだけ、変位電流が S2 を通る。
#let fig21 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let px = 0.22
  let ph = 0.85
  line((-2.8, 0), (-px, 0), stroke: (paint: c.ink, thickness: 1.0pt))
  line((px, 0), (2.0, 0), stroke: (paint: c.ink, thickness: 1.0pt))
  line((-px, -ph), (-px, ph), stroke: (paint: c.ink, thickness: 2.2pt))
  line((px, -ph), (px, ph), stroke: (paint: c.ink, thickness: 2.2pt))
  content((-px - 0.06, -ph - 0.04), anchor: "north-east", lab(size: 8pt)[$+Q$])
  content((px + 0.06, -ph - 0.04), anchor: "north-west", lab(size: 8pt)[$-Q$])
  for yy in (-0.62, -0.32, 0.3, 0.6) {
    arr((-px + 0.05, yy), (px - 0.05, yy), color: c.blue, w: 0.7pt, s: 0.3)
  }
  content((px + 0.1, ph - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  let cx = -1.75
  circle((cx, 0), radius: (0.13, 0.55), fill: c.blue.lighten(80%), stroke: (paint: c.blue, thickness: 0.9pt))
  content((cx - 0.12, 0.6), anchor: "south-east", lab(fill: c.blue)[$C$])
  content((cx - 0.2, -0.6), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$S_1$])
  bezier((cx, 0.55), (0.0, 1.15), (-1.0, 1.25), (-0.2, 1.3), stroke: (paint: c.purple, thickness: 0.9pt, dash: "dashed"))
  line((0.0, 1.15), (0.0, -1.15), stroke: (paint: c.purple, thickness: 0.9pt, dash: "dashed"))
  bezier((cx, -0.55), (0.0, -1.15), (-1.0, -1.25), (-0.2, -1.3), stroke: (paint: c.purple, thickness: 0.9pt, dash: "dashed"))
  content((-1.25, 1.12), anchor: "south-east", lab(size: 8pt, fill: c.purple)[$S_2$])
  arr((-2.7, 0.16), (-2.2, 0.16), color: c.orange, w: 1pt, s: 0.45)
  content((-2.45, 0.22), anchor: "south", lab(fill: c.orange)[$I$])
  arr((1.3, 0.16), (1.8, 0.16), color: c.orange, w: 1pt, s: 0.45)
  content((1.55, 0.22), anchor: "south", lab(fill: c.orange)[$I$])
})
// 図2.2：円い極板（半径 a）のあいだの磁場の大きさ。μ0 I/(2π a) を1とし、軸からの距離 s/a の関数。中では s に比例し、外では 1/s。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 1.8
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [$s \/ a$], yl: [$B \/ (mu_0 I \/ (2 pi a))$])
  fplot(u => u, 0, 1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt))
  fplot(u => 1 / u, 1, 3.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.2pt))
  line((1 * sx, 0), (1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((0.72 * sx, 0.8 * sy), anchor: "south-east", lab(size: 8pt, fill: c.green)[極板の \ あいだ])
  content((1.9 * sx, 0.58 * sy), anchor: "south-west", lab(size: 8pt, fill: c.green)[極板の外側])
})

#opener(no: 2, title: [変位電流], subtitle: [変わる電場が、電流と同じように磁場の渦をつくる])

#goals(time: [80〜100分],
  [ガウスの法則から、発散が $partial rho \/ partial t$ になる量として#strong[変位電流] $epsilon_0 partial bold(E) \/ partial t$ を導き、アンペール-マクスウェルの法則を微分形と積分の形で書ける],
  [充電しているコンデンサーで、極板のあいだを通る変位電流が導線の電流に等しいことを示し、極板のあいだの磁場を求められる],
  [導体の中やソレノイドの中で、変位電流が電流に比べてどれくらい小さいかを見積もれる],
)

#prereq[第1節（アンペールの法則と電荷保存の矛盾）、第17巻第4・6節（ガウスの法則とその微分形）、第18巻第2節（平行板コンデンサー）、第19巻第8節（対称性による磁場の計算）、第16巻第7節（ヘルムホルツの定理）、第20巻第3節（ソレノイドの誘導電場）、第4巻第6節（偏微分の順序交換）、第16巻第3節（ストークスの定理）、第19巻第1節（オームの法則の局所形）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節で、アンペールの法則 $op("rot") bold(B) = mu_0 bold(J)$ が、電荷がたまる場所で電荷の保存と矛盾することを見ました。矛盾をなくすには、右辺の電流に、発散が $partial rho \/ partial t$ になる項 $bold(X)$ を足せばよいのでした。

電荷がたまれば、その電荷のつくる電場も変わります。この節では、ガウスの法則を使って、電場の変わる割合が、ちょうど足りない項になることを示します。

こうして直した法則では、電流だけでなく、変わる電場のまわりにも磁場が渦を巻きます。

#recall(src: [第4巻第6節、第16巻第3・7節、第17巻第4・6・9節、第18巻第2節、第19巻第1・8節、第20巻第3節])[
  - 第1節：$op("rot") bold(B) = mu_0 bold(J)$ の発散は $op("div") bold(J) = 0$ を求め、連続の式 $partial rho \/ partial t + op("div") bold(J) = 0$ と矛盾します。$op("div") bold(X) = partial rho \/ partial t$ を満たす $bold(X)$ を電流に足せば、矛盾はなくなります。
  - ストークスの定理（第16巻第3節）は $integral.cont_C bold(F) dot dif bold(r) = integral_S (op("rot") bold(F) dot hat(bold(n))) dif S$ で、オームの法則の局所形（第19巻第1節）は、導体の中で $bold(J) = sigma bold(E)$ です。
  - ガウスの法則（第17巻第4・6節）：閉じた面から出る電場の流束は、中の電荷の $1 \/ epsilon_0$ 倍で、微分形は $op("div") bold(E) = rho \/ epsilon_0$ です。電荷が動いていても、磁場が変わっていても成り立つことが、実験で確かめられています（第20巻第3節）。
  - 平行板コンデンサー（第18巻第2節）：面積 $A$ の2枚の極板に $plus.minus Q$ の電荷があり、間隔が極板の大きさよりずっと小さいとき、極板のあいだの電場は一様で、大きさは $E = Q \/ (epsilon_0 A)$、外では0です（端の近くは無視します）。
  - 対称性による磁場の計算（第19巻第8節）：電流の分布が、ある平面について鏡に映しても変わらないとき、その平面の上の点の磁場は平面に垂直です。半径 $a$ の太い導線に電流 $I$ が一様に流れるとき、磁場は軸を囲む向きで、大きさは中で $mu_0 I s \/ (2 pi a^2)$、外で $mu_0 I \/ (2 pi s)$ でした（$s$ は軸からの距離）。この議論は、ビオ-サバールの法則から導いたものです。
  - ヘルムホルツの定理（第16巻第7節・第17巻第9節）：遠くで十分速く0になるベクトル場は、空間全体の発散と回転から、ただ1つに決まります。とくに、$op("div") bold(B) = 0$、$op("rot") bold(B) = mu_0 bold(J)$（$op("div") bold(J) = 0$）を満たし、遠くで十分速く0になる場は、ビオ-サバールの法則で $bold(J)$ から求めた磁場です。
  - ソレノイドの誘導電場（第20巻第3節）：半径 $a$ の長いソレノイドの磁場 $B(t)$ が変わると、中には軸を囲む向きの電場 $E_phi = -(s \/ 2) upright(d) B \/ upright(d) t$ ができます。
  - 偏微分の順序交換（第4巻第6節）：なめらかな関数では、$t$ での偏微分と $x$ での偏微分の順序を入れかえてよいです。
]

#part[足りない項を見つける]

#step(1, [ガウスの法則を時間で微分する])[
  ガウスの法則 $rho = epsilon_0 op("div") bold(E)$ は、各時刻で成り立ちます。両辺を $t$ で偏微分し、右辺で $t$ と $x$、$y$、$z$ での偏微分の順序を入れかえると
  $ (partial rho) / (partial t) = epsilon_0 (partial) / (partial t) ((partial E_x) / (partial x) + (partial E_y) / (partial y) + (partial E_z) / (partial z)) = op("div") (epsilon_0 (partial bold(E)) / (partial t)) $
  です。つまり、$bold(X) = epsilon_0 partial bold(E) \/ partial t$ が、第1節で探していた条件 $op("div") bold(X) = partial rho \/ partial t$ を満たします。連続の式と合わせると
  $ op("div") (bold(J) + epsilon_0 (partial bold(E)) / (partial t)) = op("div") bold(J) + (partial rho) / (partial t) = 0 $
  で、電流にこの項を足したものの発散は、いつも0です。
]

#definition(title: [法則　アンペール-マクスウェルの法則])[
  電流密度 $bold(J)$ と、変わる電場 $bold(E)$ のまわりの磁場 $bold(B)$ について
  $ op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 (partial bold(E)) / (partial t) $
  が成り立ちます。これを#strong[アンペール-マクスウェルの法則]（Ampère-Maxwell law）と呼びます。

  $epsilon_0 partial bold(E) \/ partial t$ を#strong[変位電流]（displacement current）の密度と呼び、面 $S$ を通る量 $epsilon_0 (upright(d) \/ upright(d) t) integral_S (bold(E) dot hat(bold(n))) dif S$ を、$S$ を通る変位電流と呼びます。
]

#step(2, [積分の形])[
  閉じた曲線 $C$ と、$C$ を縁とする動かない面 $S$ をとり、法則の両辺の $S$ での面積分をとります。

  左辺にストークスの定理を使い、右辺の第2項で、$t$ での微分を面積分の外に出すと
  $ integral.cont_C bold(B) dot dif bold(r) = mu_0 integral_S (bold(J) dot hat(bold(n))) dif S + mu_0 epsilon_0 (upright(d)) / (upright(d) t) integral_S (bold(E) dot hat(bold(n))) dif S $
  です（$C$ をたどる向きと $hat(bold(n))$ は右手の関係）。右辺の2つの面積分を合わせた量は、発散が0の場の流束なので、同じ縁をもつどの面で数えても同じになります（2つの面を合わせた閉じた面の流束は、ガウスの定理から0です）。第1節で見た食い違いは、もう起こりません。
]

#readeq[
  - #strong[意味]：電流だけでなく、変わる電場のまわりにも、磁場が渦を巻きます。ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$（変わる磁場のまわりに電場が渦を巻く）と、対になる形です。
  - #strong[符号]：変位電流の項の符号は、電流の項と同じく正です。電場がある向きに強くなっていくとき、その向きに電流が流れているのと同じ向きに、磁場が回ります。ファラデーの法則の負の符号に当たるものは、ここにはありません。
  - #strong[単位]：$epsilon_0 partial bold(E) \/ partial t$ の単位は $"C"^2 "/(N·m"^2")" times "N/C" \/ "s" = "A/m"^2$ で、電流密度と同じです。
  - #strong[確かめ]：何も時間とともに変わらなければ、第19巻のアンペールの法則に戻ります。両辺の発散をとると、左辺は0で、右辺は $mu_0 (op("div") bold(J) + partial rho \/ partial t)$ なので、電荷の保存がそのまま出てきます。
]

#step(3, [この項で決まりか])[
  発散の条件だけでは、足す項は1つに決まりません。発散が0のベクトル場をさらに足しても、条件は満たされるからです。

  変位電流 $epsilon_0 partial bold(E) \/ partial t$ は、条件を満たし、何も変わらないときには0になる、いちばん簡単な選び方です。これが自然界の法則として正しいかどうかは、実験で決めることです。

  第3節で見るように、この項を足した方程式には光の速さが現れ、マクスウェルはそこから、電場と磁場が互いに相手を生み出しながら伝わる波を予言しました。

  その波は、1888年にヘルツが実験でつくり、確かめました。
]

#part[コンデンサーで確かめる]

#step(4, [2つの面で数え直す])[
  第1節の充電しているコンデンサーにもどります（図2.1）。面積 $A$ の極板のあいだの電場は $E = Q \/ (epsilon_0 A)$ で、極板の外ではほぼ0です。

  袋の面 $S_2$ は、極板のあいだの電場をすべて横切るので
  $ mu_0 epsilon_0 (upright(d)) / (upright(d) t) integral_(S_2) (bold(E) dot hat(bold(n))) dif S = mu_0 epsilon_0 (upright(d)) / (upright(d) t) (Q / (epsilon_0 A) times A) = mu_0 (upright(d) Q) / (upright(d) t) = mu_0 I $
  です。$S_2$ を通る電流は0なので、右辺は $mu_0 I$ です。平らな面 $S_1$ では、電場はほぼ0で、電流 $I$ が通るので、右辺はやはり $mu_0 I$ です。2つの面の答えがそろいました。
]

#zu("2.1", fig21, [充電しているコンデンサー。極板のあいだの電場（青）は強くなっていき、袋の面 $S_2$（紫の破線）を、導線の電流 $I$ と同じ大きさの変位電流が通る。])

#step(5, [極板のあいだの磁場])[
  極板を半径 $a$ の円板とし、間隔は $a$ よりずっと小さいとします。極板の中心を通る軸を $z$ 軸にとり、導線もこの軸にそって張られているとします。

  #strong[磁場の向き]　$bold(J)_upright(t) = bold(J) + epsilon_0 partial bold(E) \/ partial t$ とおくと、ステップ1から $op("div") bold(J)_upright(t) = 0$ です。磁場は
  $ op("div") bold(B) = 0, quad op("rot") bold(B) = mu_0 bold(J)_upright(t) $
  を満たし、これは、電流を $bold(J)_upright(t)$ に置きかえた静磁場の方程式と同じ形です。ヘルムホルツの定理から、各時刻の磁場は、$bold(J)_upright(t)$ からビオ-サバールの法則で求めたものになり、第19巻第8節の対称性の議論が、そのまま使えます。

  $bold(J)_upright(t)$ の分布（導線の電流、極板の上を広がる電流、極板のあいだの変位電流）は、軸のまわりに回しても、軸を含むどの平面について鏡に映しても変わりません。

  そのため、磁場は軸を囲む向き（$bold(e)_phi$ の向き）で、大きさは軸からの距離 $s$ と $z$ だけで決まります。

  #strong[大きさ]　極板のあいだで、軸を中心とする半径 $s$ の円を、極板に平行な面の中にとります。この円を縁とする平らな円板を通る電流は0です。$s <= a$ なら、円板を横切る電場の流束は $E pi s^2 = Q s^2 \/ (epsilon_0 a^2)$ なので
  $ B times 2 pi s = mu_0 epsilon_0 (upright(d)) / (upright(d) t) ((Q s^2) / (epsilon_0 a^2)) = mu_0 I s^2 / a^2 $
  です。$s >= a$ なら、流束は $E pi a^2 = Q \/ epsilon_0$ で、右辺は $mu_0 I$ です。したがって
  $ B = (mu_0 I s) / (2 pi a^2) quad (s <= a), quad B = (mu_0 I) / (2 pi s) quad (s >= a) $
  です（図2.2）。半径 $a$ の太い導線に電流 $I$ が一様に流れるときと、同じ形です。
]

#zu("2.2", fig22, [円い極板のあいだの磁場の大きさ（$mu_0 I \/ (2 pi a)$ を1とする）。極板のあいだ（$s <= a$）では $s$ に比例し、外側では $1 \/ s$ で減る。半径 $a$ の太い導線の磁場と同じ形。])

#example("read-3",title: [球対称に流れ出す電流と変位電流])[
  第1節の#study-ref("read-1")[解説例「球対称に流れ出す電流」]では、電荷 $Q(t)$ の小さな導体の球から、まわりの導体へ電流が球対称に流れ出し、対称性から磁場は0なのに、アンペールの法則とは合いませんでした。

  中心から距離 $r$ の点の電流密度は $bold(J) = -(1 \/ (4 pi r^2)) (upright(d) Q \/ upright(d) t) hat(bold(r))$ です。

  ガウスの法則と球対称から、電場は $bold(E) = Q \/ (4 pi epsilon_0 r^2) hat(bold(r))$ です。変位電流の密度は
  $ epsilon_0 (partial bold(E)) / (partial t) = 1 / (4 pi r^2) (upright(d) Q) / (upright(d) t) hat(bold(r)) = -bold(J) $
  なので、$bold(J) + epsilon_0 partial bold(E) \/ partial t = bold(0)$ です。アンペール-マクスウェルの法則の右辺はどこでも0で、$bold(B) = bold(0)$ と合います。電流と変位電流が、各点で打ち消し合っています。
]

#part[変位電流はどれくらいの大きさか]

#step(6, [導体の中])[
  導体の中では、オームの法則の局所形から $bold(J) = sigma bold(E)$ です。電場が $bold(E)_0 cos omega t$ と振動するとき、電流密度の振幅は $sigma E_0$、変位電流の密度の振幅は $epsilon_0 omega E_0$ なので、比は
  $ (epsilon_0 omega) / sigma $
  です。銅の電気伝導度は約 $6.0 times 10^7$~S/m です。50 Hz の交流（$omega approx 314$~rad/s）では
  $ (epsilon_0 omega) / sigma approx (8.85 times 10^(-12) times 314) / (6.0 times 10^7) approx 4.6 times 10^(-17) $
  で、導線の中の変位電流は、まったく無視できます。
]

#example("read-4",title: [ソレノイドの中の変位電流])[
  半径 $a$、長さあたりの巻き数 $n$ の長いソレノイドに、交流の電流 $I = I_0 cos omega t$ を流します。変位電流の影響が小さいとして、まず中の磁場を $B approx mu_0 n I$ で近似します。中の点には $E_phi = -(s \/ 2) upright(d) B \/ upright(d) t$ の電場が生まれます。

  $upright(d)^2 B \/ upright(d) t^2 = -omega^2 B$ なので、変位電流の密度は
  $ epsilon_0 (partial E_phi) / (partial t) = -(epsilon_0 s) / 2 (upright(d)^2 B) / (upright(d) t^2) = (epsilon_0 omega^2 s) / 2 B $
  で、巻き線の電流と同じく軸を囲む向きに回ります。軸を含む面の上で、軸から半径 $a$ までの長さ $ell$ の長方形を通る変位電流は
  $ ell integral_0^a (epsilon_0 omega^2 s) / 2 B dif s = (epsilon_0 omega^2 a^2 ell) / 4 B = (mu_0 epsilon_0 omega^2 a^2) / 4 times n ell I $
  です。同じ長さの巻き線を流れる電流は $n ell I$ なので、比は
  $ (mu_0 epsilon_0 omega^2 a^2) / 4 $
  です。$mu_0 epsilon_0 approx 1.11 times 10^(-17)$~s²/m² です。半径 1.0 cm のソレノイドに 1.0 MHz の交流（$omega approx 6.3 times 10^6$~rad/s）を流しても、比は
  $ (1.11 times 10^(-17) times (6.3 times 10^6)^2 times (1.0 times 10^(-2))^2) / 4 approx 1.1 times 10^(-8) $
  にしかなりません。
]

#readeq[
  - #strong[意味]：ソレノイドの例の比は、$omega a$ が $1 \/ sqrt(mu_0 epsilon_0) approx 3.0 times 10^8$~m/s と同じくらいになると、1の程度になります（$omega a = 2 \/ sqrt(mu_0 epsilon_0)$ でちょうど1）。変化が非常に速いか、装置が大きいときです。この速さの意味は、第3節で見ます。第20巻の準定常電流は、この比が小さい場合でした。
  - #strong[単位]：$mu_0 epsilon_0$ は $"s"^2\/"m"^2$、$omega a$ は m/s なので、比 $mu_0 epsilon_0 omega^2 a^2 \/ 4$ は単位のない数です。
  - #strong[確かめ]：$omega -> 0$（変わらない電流）では、この比も導体の比 $epsilon_0 omega \/ sigma$ も0になり、第19巻の静磁場に戻ります。
  - #strong[例外]：コンデンサーの極板のあいだのように電荷がたまる場所では、ステップ4のとおり、変位電流は電流そのものと同じ大きさになります。
]

#misread[
  「変位電流は、極板のあいだを電荷が流れていくもの」は誤りです。真空の極板のあいだを動く電荷はありません。

  変位電流は、電場の変わる割合に $epsilon_0$ をかけたもので、電流と同じように磁場の渦にかかわるので、電流と呼んでいるだけです。

  この名前は、マクスウェルが、真空にも何かが満ちていて、電場がかかるとその中の電荷が少しずれる（変位する）と考えたことに由来します。

  物質の中では、原子に縛られた電荷が電場で本当に少しずれ、その流れも磁場の渦をつくります。ここでは、真空の場合だけを考えています。
]

#stuck[
  #qa(
    [ステップ5で、磁場の向きを決めるのに、ビオ-サバールの法則を使ってよいのはなぜですか。変位電流は電荷の流れではないのに。],
    [ビオ-サバールの法則は、$op("div") bold(B) = 0$ と $op("rot") bold(B) = mu_0 bold(J)$ の解として使ったからです。ヘルムホルツの定理によれば、発散が0の場 $bold(J)$ がどこでもわかっていれば、この2つの式を満たして遠くで十分速く0になる磁場は、ビオ-サバールの法則の積分でただ1つに決まります。$bold(J)$ が電荷の流れかどうかは使っていません。$bold(J)_upright(t) = bold(J) + epsilon_0 partial bold(E) \/ partial t$ も発散が0なので、同じ議論が成り立ちます。],
  )
]

#summary[変位電流 $epsilon_0 partial bold(E) \/ partial t$ を足した電流は、発散がいつも0です。\ これで、アンペール-マクスウェルの法則は電荷保存と矛盾しません。]

#exercise("E2-0", [極板の半分を通る変位電流],kind:[例題])[
半径 $a$ の円い極板のあいだは真空です。一様な電場が極板に垂直な $+z$ 向きに一定の割合で強くなっています。

端の効果は無視します。両極板の中間に、極板と平行な面をとります。この面内で、軸を中心に半径 $a\/sqrt(2)$ の円に沿って磁場を1周積分すると、$+z$ 側から見て反時計回りに $mu_0 times 3$~mA でした。

極板全体に対応する充電電流の大きさと、半径 $a\/2$ の円での同じ積分の値を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  極板のあいだが真空で、半径 5.0 cm の円い極板をもつ平行板コンデンサー（間隔は半径よりずっと小さい）を、一定の電流 2.0 A で充電しています。端の効果は無視し、$epsilon_0 approx 8.85 times 10^(-12)$~F/m、$mu_0 approx 4 pi times 10^(-7)$~T·m/A とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極板のあいだの電場の変わる割合 $upright(d) E \/ upright(d) t$ を求めなさい。],
    [(2)　極板のあいだの変位電流の密度と、変位電流の合計を求めなさい。],
    [(3)　両極板のちょうど中間を通り、極板に平行な平面上で、軸から 3.0 cm と 10 cm の点の磁場の大きさを求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  面積 $A$、間隔 $d$ の平行板コンデンサーの極板のあいだを、電気伝導度 $sigma$ の弱い導体で満たします（電場の性質は真空と同じとします）。

  電荷 $Q$ をためたあと、導線をつながずに置いておくと、電荷は極板のあいだの導体を通って少しずつ減っていきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極板のあいだの電流密度を $Q$ で表し、$upright(d) Q \/ upright(d) t$ を求めなさい。],
    [(2)　極板のあいだで、$bold(J) + epsilon_0 partial bold(E) \/ partial t = bold(0)$ であることを示しなさい。],
    [(3)　極板に平行な面の中で、極板のあいだにある円にそった磁場の循環を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  角振動数 $omega$ の交流を考えます。導体中では、電流密度の振幅に対する変位電流密度の振幅の比は $epsilon_0 omega \/ sigma$ です。$epsilon_0 approx 8.85 times 10^(-12)$~F/m、$mu_0 epsilon_0 approx 1.11 times 10^(-17)$~s²/m² とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　銅（$sigma = 6.0 times 10^7$~S/m）で、1.0 GHz の振動のときの比を求めなさい。],
    [(2)　$sigma = 1.0 times 10^(-4)$~S/m の弱い導体（第1節確認問題1.3）で、比が1になる角振動数を求めなさい。その逆数は、確認問題1.3の時間の目安と、どう関係していますか。],
    [(3)　真空中にある半径 $a=5.0$~cm の長いソレノイドでは、巻き線の電流に対する変位電流の振幅の比を $mu_0 epsilon_0 omega^2 a^2 \/ 4$ と見積もれます。この比が 1.0% になる角振動数と振動数を求めなさい。],
  )
]

#deepdive[
  ステップ5では、変位電流も含めた $bold(J)_upright(t)$ からビオ-サバールの法則で磁場を求めました。ところが、電場がゆっくり変わり、電場を各時刻の電荷からクーロンの法則で求めてよいときは、導線と極板の上を流れる本当の電流だけからビオ-サバールの法則で計算しても、同じ磁場が得られます。

  そのような電場の変位電流は、静電ポテンシャルの変わる割合の $-epsilon_0$ 倍という、遠くで0に近づく関数の勾配の形をしていて、勾配の形の場をビオ-サバールの積分に入れると、空間全体で足して0になるからです（ビオ-サバールの積分は、$(mu_0 \/ 4 pi) integral bold(J)(bold(r)') \/ abs(bold(r) - bold(r)') dif V'$ というベクトルポテンシャルの回転です。$bold(J)$ が勾配の形なら、このベクトルポテンシャルも勾配の形になり、勾配の回転は0です）。

  極板のあいだの磁場を、変位電流が「つくる」と考えても、極板の上を広がる電流が「つくる」と考えても、計算が正しければ同じ答えになります。

  違いが出るのは、場が速く変わり、電場がクーロンの法則で決まらなくなるときで、そのときは変位電流が欠かせません（第28巻）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ガウスの法則から変位電流を導き、アンペール-マクスウェルの法則を微分形と積分の形で書ける], [ステップ1〜3、法則、式を読む、確認問題2.2]),
  ([充電しているコンデンサーで、変位電流が導線の電流に等しいことを示し、極板のあいだの磁場を求められる], [ステップ4・5、図2.1・2.2、確認問題2.1]),
  ([導体やソレノイドの中で、変位電流が電流に比べてどれくらい小さいかを見積もれる], [ステップ6、#study-ref("read-4")[解説例「ソレノイドの中の変位電流」]、式を読む、確認問題2.3]),
)

#nextsec([第3節　マクスウェル方程式])[
  これで、電場と磁場の4つの法則がそろいました。次の節では、4つを並べてマクスウェル方程式としてまとめ、互いに矛盾しないことと、その中に光の速さが現れることを確かめます。
]
]
