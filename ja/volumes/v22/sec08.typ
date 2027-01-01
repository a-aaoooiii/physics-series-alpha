#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：すき間のある鉄の輪（電磁石）。平均の半径 R の鉄の輪（黒の輪郭）に N 回巻いた導線（橙）、右端にすき間 g。
// 磁場の流線（緑の破線）は鉄の中を回り、すき間を横切る。すき間の面では B の法線成分がつながる。
#let fig81 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let R = 1.2
  let w = 0.32
  let gap = 8deg
  let ink = (paint: c.ink, thickness: 0.7pt)
  arc((0, 0), start: gap, stop: 360deg - gap, radius: R + w / 2, anchor: "origin", stroke: ink)
  arc((0, 0), start: gap, stop: 360deg - gap, radius: R - w / 2, anchor: "origin", stroke: ink)
  for a in (gap, -gap) {
    line(((R - w / 2) * calc.cos(a), (R - w / 2) * calc.sin(a)), ((R + w / 2) * calc.cos(a), (R + w / 2) * calc.sin(a)), stroke: ink)
  }
  // 磁場の流線（反時計回り）
  let gs = (paint: c.green, thickness: 0.8pt, dash: "dashed")
  arc((0, 0), start: 0deg, stop: 360deg, radius: R, anchor: "origin", stroke: gs)
  for a in (90deg, 270deg) {
    let p = (R * calc.cos(a), R * calc.sin(a))
    let t = (-calc.sin(a), calc.cos(a))
    arr((p.at(0) - 0.12 * t.at(0), p.at(1) - 0.12 * t.at(1)), (p.at(0) + 0.12 * t.at(0), p.at(1) + 0.12 * t.at(1)), color: c.green, w: 0.9pt, s: 0.5)
  }
  content((0, R - w / 2 - 0.12), anchor: "north", lab(size: 8pt, fill: c.green)[$bold(B)$])
  // 巻き線
  for k in range(9) {
    let a = 135deg + k * 11deg
    let p1 = ((R - w / 2 - 0.08) * calc.cos(a), (R - w / 2 - 0.08) * calc.sin(a))
    let p2 = ((R + w / 2 + 0.08) * calc.cos(a + 5deg), (R + w / 2 + 0.08) * calc.sin(a + 5deg))
    line(p1, p2, stroke: (paint: c.orange, thickness: 0.9pt))
  }
  content((-R - w / 2 - 0.2, 0.0), anchor: "east", lab(size: 8pt, fill: c.orange)[$N$ 回巻き\ 電流 $I$])
  content((R + w / 2 + 0.15, 0.0), anchor: "west", lab(size: 8pt)[すき間 $g$])
  // 平均の半径
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  line((0, 0), (R * calc.cos(-40deg), R * calc.sin(-40deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.42 * R * calc.cos(-40deg) + 0.05, 0.42 * R * calc.sin(-40deg) - 0.05), anchor: "north-east", lab(size: 8pt)[$R$])
})

#opener(no: 8, title: [物質中のマクスウェル方程式], subtitle: [自由な電荷と電流だけで書いた、物質の中の電場と磁場の法則])

#goals(time: [80〜100分],
  [分極が時間とともに変わるときに流れる#strong[分極電流] $partial bold(P) \/ partial t$ を、電荷のずれの模型から導き、分極電荷の保存と合うことを確かめられる],
  [電流を自由な電流・分極電流・磁化電流に分けてアンペール-マクスウェルの法則を書き直し、#strong[物質中のマクスウェル方程式]を導ける],
  [境目で $bold(B)$ の法線成分がつながり、$bold(H)$ の接線成分が自由な面電流の分だけ跳ぶこと（#strong[磁場の境界条件]）を示し、すき間のある鉄の輪の磁場を求められる],
)

#prereq[第2・3節（分極電荷、電束密度）、第4節（電場の境界条件）、第6・7節（磁化電流、磁場の強さ H）、第21巻第2・3節（アンペール-マクスウェルの法則、マクスウェル方程式）、第15巻第9節（連続の式）、第19巻第5・8節（ソレノイドの磁場）、第4巻第3節（三重積）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節の $bold(D)$ と第7節の $bold(H)$ は、どちらも時間とともに変わらない場で導きました。電場と磁場が時間とともに変わるとき、たとえば物質の中を光が進むときには、第21巻のマクスウェル方程式にもどって考えなければなりません。

この節では、分極が時間とともに変わるときに新しく流れる電流を見つけ、マクスウェル方程式を、自由な電荷と電流だけを使う形に書き直します。これで、物質の中の電磁気の法則がそろいます。

#recall(src: [第2〜4・6・7節、第21巻第2・3節、第15巻第9節、第19巻第5・8節、第4巻第3節])[
  - 分極の模型（第2節）：密度 $rho_0$ の正の電荷の分布が、負の電荷の分布に対して $bold(d)$ だけずれると、分極は $bold(P) = rho_0 bold(d)$ です。分極電荷は $rho_upright(b) = -op("div") bold(P)$ です。
  - 電束密度と境界条件（電場）（第3・4節）：$bold(D) = epsilon_0 bold(E) + bold(P)$、$op("div") bold(D) = rho_upright(f)$ です。境目では、$bold(D)$ の法線成分は自由な面電荷の分だけ跳び、$bold(E)$ の接線成分はつながります。
  - 磁化電流と磁場の強さ（第6・7節）：$bold(J)_upright(b) = op("rot") bold(M)$、$bold(H) = bold(B) \/ mu_0 - bold(M)$ です。
  - マクスウェル方程式（第21巻第3節）：$op("div") bold(E) = rho \/ epsilon_0$、$op("div") bold(B) = 0$、$op("rot") bold(E) = -partial bold(B) \/ partial t$、$op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ です。$rho$ と $bold(J)$ には、すべての電荷と電流が入ります。
  - 連続の式（第15巻第9節）：保存する量の密度 $rho$ と、その流れの密度 $bold(j)$ のあいだには、$partial rho \/ partial t + op("div") bold(j) = 0$ が成り立ちます。
  - 長いソレノイドの磁場（第19巻第5・8節）：単位長さあたり $K$ の面電流が巻いた長いソレノイドの中の磁場は、軸の向きに大きさ $mu_0 K$ で、外の磁場は0です。
  - 三重積（第4巻第3節）：$bold(a) dot (bold(b) times bold(c)) = bold(b) dot (bold(c) times bold(a))$（順番を回しても変わらない）、$bold(a) times (bold(b) times bold(c)) = bold(b) (bold(a) dot bold(c)) - bold(c) (bold(a) dot bold(b))$ です。
]

#part[分極電流]

#step(1, [分極が変わると電流が流れる])[
  分極が時間とともに変わると、物質の中の正と負の電荷のずれも変わるので、電荷が動いて電流が流れます。

  第2節の模型で、負の電荷の分布は止まったまま、正の電荷の分布のずれ $bold(d)$ が時間とともに変わるとします。

  正の電荷は速度 $partial bold(d) \/ partial t$ で動くので、流れる電流の密度は
  $ rho_0 (partial bold(d)) / (partial t) = (partial (rho_0 bold(d))) / (partial t) = (partial bold(P)) / (partial t) $
  です。負の電荷が動く場合も、両方が動く場合も、電流の密度は2つの分布の速度の差だけで決まるので、同じ結果になります。

  この電流は、分極電荷の保存と合っています。$rho_upright(b) = -op("div") bold(P)$ を時間で微分すると
  $ (partial rho_upright(b)) / (partial t) = -op("div") (partial bold(P)) / (partial t) $
  なので、流れの密度を $partial bold(P) \/ partial t$ とすれば、連続の式 $partial rho_upright(b) \/ partial t + op("div") (partial bold(P) \/ partial t) = 0$ がちょうど成り立ちます。
]

#definition(title: [定義　分極電流])[
  分極 $bold(P)$ が時間とともに変わるときに流れる、電流密度
  $ bold(J)_upright(p) = (partial bold(P)) / (partial t) $
  の電流を、#strong[分極電流]（polarization current）と呼びます。
]

#readeq[
  - #strong[意味]：分極が変わる速さが、そのまま電流密度になります。原子や分子の中で電荷が少しずつ動く流れを、平均したものです。
  - #strong[符号]：分極が増える向き、つまり正の電荷がずれていく向きに流れます。
  - #strong[単位]：$bold(P)$ は C/m² なので、$partial bold(P) \/ partial t$ は C/(m²·s) = A/m² で、電流密度の単位です。
  - #strong[確かめ]：分極が時間とともに変わらなければ、分極電流は0です。第2〜5節の、時間とともに変わらない場の話と合います。
]

#part[物質中のマクスウェル方程式]

#step(2, [電荷と電流を分ける])[
  物質の中の電荷と電流をすべて書き出すと
  $ rho = rho_upright(f) - op("div") bold(P), quad bold(J) = bold(J)_upright(f) + (partial bold(P)) / (partial t) + op("rot") bold(M) $
  です。ガウスの法則 $op("div") bold(E) = rho \/ epsilon_0$ に入れて $epsilon_0$ をかけ、$op("div") bold(P)$ を左辺へ移すと、第3節と同じく $op("div") (epsilon_0 bold(E) + bold(P)) = op("div") bold(D) = rho_upright(f)$ です。

  場が時間とともに変わっても、この形のまま成り立ちます。
]

#step(3, [アンペール-マクスウェルの法則を書き直す])[
  $op("rot") bold(B) = mu_0 bold(J) + mu_0 epsilon_0 partial bold(E) \/ partial t$ にステップ2の $bold(J)$ を入れて、$mu_0$ で割ると
  $ op("rot") bold(B) / mu_0 = bold(J)_upright(f) + (partial bold(P)) / (partial t) + op("rot") bold(M) + epsilon_0 (partial bold(E)) / (partial t) $
  です。$op("rot") bold(M)$ を左辺へ移し、$partial bold(P) \/ partial t$ と $epsilon_0 partial bold(E) \/ partial t$ を1つにまとめると
  $ op("rot") (bold(B) / mu_0 - bold(M)) = bold(J)_upright(f) + partial / (partial t) (epsilon_0 bold(E) + bold(P)) $
  です。左辺のかっこの中は $bold(H)$、右辺のかっこの中は $bold(D)$ なので、$op("rot") bold(H) = bold(J)_upright(f) + partial bold(D) \/ partial t$ となります。
]

#theorem(title: [物質中のマクスウェル方程式])[
  物質の中の電場と磁場は、自由な電荷密度 $rho_upright(f)$ と自由な電流密度 $bold(J)_upright(f)$ を使って
  $ op("div") bold(D) = rho_upright(f), quad op("div") bold(B) = 0 $
  $ op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(H) = bold(J)_upright(f) + (partial bold(D)) / (partial t) $
  を満たします。これを#strong[物質中のマクスウェル方程式]と呼びます。線形で等方な物質では $bold(D) = epsilon bold(E)$、$bold(B) = mu bold(H)$ です。
]

#readeq[
  - #strong[意味]：源（電荷や電流）の入った2つの式は、$bold(D)$ と $bold(H)$ を使うと、自由な電荷と電流だけで書けます。源のない2つの式は、真空のときと同じです。
  - #strong[符号]：$bold(J)_upright(f)$ と $partial bold(D) \/ partial t$ は同じ符号で足されます。コンデンサーを充電するとき、導線の電流と、極板のあいだの $partial bold(D) \/ partial t$ は同じ向きで、つながった1本の電流のように磁場の渦をつくります。
  - #strong[単位]：$op("rot") bold(H)$ は (A/m)/m = A/m²、$partial bold(D) \/ partial t$ は C/(m²·s) = A/m² で、どちらも電流密度の単位です。
  - #strong[確かめ]：真空（$bold(P) = bold(M) = bold(0)$）では $bold(D) = epsilon_0 bold(E)$、$bold(H) = bold(B) \/ mu_0$ で、第21巻のマクスウェル方程式に戻ります。
  - #strong[数える]：未知の関数は、$bold(E)$、$bold(B)$、$bold(D)$、$bold(H)$ の成分で12個あります。方程式だけでは足りず、$bold(D) = epsilon bold(E)$、$bold(B) = mu bold(H)$ のような、物質の性質を表す関係を合わせて、はじめて場が決まります。この関係を#strong[構成方程式]（constitutive relation）と呼びます。
]

#step(4, [第21巻の話を回収する])[
  第21巻第2節では、変位電流 $epsilon_0 partial bold(E) \/ partial t$ は電荷の流れではないこと、そして物質の中では、原子に縛られた電荷が電場で本当に少しずれ、その流れも磁場の渦をつくることを述べました。

  その流れが分極電流です。物質の中では、ステップ3の $partial bold(D) \/ partial t = epsilon_0 partial bold(E) \/ partial t + partial bold(P) \/ partial t$ をまとめて変位電流と呼ぶことが多く、第1項は電荷の流れでない部分、第2項は分極電流です。
]

#part[境界条件（磁場）]

#step(5, [B の法線成分と H の接線成分])[
  2つの物質の境目で、法線 $hat(bold(n))$ を物質1から物質2へ向かう向きにとり、第4節と同じく、境目をはさむ薄い箱と細い長方形を考えます。

  #strong[B の法線成分]　$op("div") bold(B) = 0$ から、どんな閉じた面を通る磁束も0です。底面積 $Delta S$ の薄い箱で、厚さを0に近づけると、側面を通る磁束は0に近づくので、$(B_(2 n) - B_(1 n)) Delta S = 0$、つまり $B_(2 n) = B_(1 n)$ です。

  #strong[H の接線成分]　境目にそう単位ベクトルを $hat(bold(t))$ とし、長さ $ell$ の辺を $hat(bold(t))$ の向きに、ごく短い辺を $hat(bold(n))$ の向きにとった長方形を考えます。物質2の側を $hat(bold(t))$ の向きに、物質1の側を逆向きに回るとき、長方形の面の向き（右ねじの進む向き）は $hat(bold(n)) times hat(bold(t))$ です。物質中のアンペール-マクスウェルの法則を長方形の上で積分すると、左辺はストークスの定理で $bold(H)$ の循環になります。短い辺を0に近づけると、短い辺に沿う線積分と、$partial bold(D) \/ partial t$ や体積の電流 $bold(J)_upright(f)$ の面積分は0に近づき、境目の上を流れる自由な面電流 $bold(K)_upright(f)$ の分だけが残るので
  $ (bold(H)_2 - bold(H)_1) dot hat(bold(t)) ell = bold(K)_upright(f) dot (hat(bold(n)) times hat(bold(t))) ell $
  です。右辺のスカラー三重積の順番を回すと $hat(bold(t)) dot (bold(K)_upright(f) times hat(bold(n))) ell$ です。これが境目にそうどの向き $hat(bold(t))$ でも成り立つので、$bold(H)_2 - bold(H)_1$ の接線成分は $bold(K)_upright(f) times hat(bold(n))$ です。

  両辺に左から $hat(bold(n)) times$ をかけると、法線成分は消え、ベクトル三重積の公式と $hat(bold(n)) dot bold(K)_upright(f) = 0$（面電流は面にそう）から
  $ hat(bold(n)) times (bold(H)_2 - bold(H)_1) = hat(bold(n)) times (bold(K)_upright(f) times hat(bold(n))) = bold(K)_upright(f) (hat(bold(n)) dot hat(bold(n))) - hat(bold(n)) (hat(bold(n)) dot bold(K)_upright(f)) = bold(K)_upright(f) $
  です。第4節の電場の条件も、場が時間とともに変わるときに、そのまま成り立ちます。$bold(D)$ の法線成分は、ステップ2の $op("div") bold(D) = rho_upright(f)$ に同じ箱を使えばよく、$bold(E)$ の接線成分は、$op("rot") bold(E) = -partial bold(B) \/ partial t$ を同じ長方形の上で積分すると、右辺の面積分が、短い辺とともに0に近づくからです。
]

#theorem(title: [境界条件（磁場）])[
  2つの物質の境目で、法線 $hat(bold(n))$ を物質1から物質2へ向かう向きにとると
  $ B_(2 n) = B_(1 n), quad hat(bold(n)) times (bold(H)_2 - bold(H)_1) = bold(K)_upright(f) $
  が成り立ちます。$bold(K)_upright(f)$ は境目を流れる自由な面電流の密度です。場が時間とともに変わっても、第4節の電場の条件とともに成り立ちます。

  これを#strong[境界条件（磁場）]と呼びます。
]

#readeq[
  - #strong[意味]：電場では「$bold(D)$ の法線成分と $bold(E)$ の接線成分」が決まりました。磁場では「$bold(B)$ の法線成分と $bold(H)$ の接線成分」が決まります。自由な面電流がなければ、$bold(H)$ の接線成分はつながります。
  - #strong[符号]：$hat(bold(n)) times (bold(H)_2 - bold(H)_1)$ は、$bold(H)$ の接線成分の跳びを、$hat(bold(n))$ のまわりに90度回したものです。面電流は、跳びに垂直な向きに流れます。
  - #strong[単位]：$bold(H)$ も面電流の密度 $bold(K)_upright(f)$ も A/m で、両辺がそろいます。
  - #strong[確かめ]：長いソレノイドの巻き線を、真空の中の面電流とみます。中（物質1）では $bold(H) = K bold(e)_z$、外（物質2）では $bold(H) = bold(0)$ で、側面の外向きの法線 $bold(e)_s$ について $bold(e)_s times (bold(0) - K bold(e)_z) = K bold(e)_phi$ です。中の磁場が $+z$ の向きになる巻き線の電流の向きと、大きさ $K$ に合います。
]

#step(6, [鉄の表面で折れる流線])[
  自由な面電流のない境目で、2つの線形な物質（透磁率 $mu_1$、$mu_2$）の中の磁場が、法線となす角を $theta_1$、$theta_2$ とします。

  $bold(H)$ の接線成分がつながることと、$bold(B)$ の法線成分がつながることから
  $ H_1 sin theta_1 = H_2 sin theta_2, quad mu_1 H_1 cos theta_1 = mu_2 H_2 cos theta_2 $
  です。左の式を右の式で割ると $tan theta_1 \/ mu_1 = tan theta_2 \/ mu_2$、つまり
  $ (tan theta_2) / (tan theta_1) = mu_2 / mu_1 $
  です。鉄（物質1、$mu_upright(r) = 1000$）の中で法線と $80 degree$ をなす磁場も、空気（物質2）の中では $tan theta_2 = tan 80 degree \/ 1000 approx 5.7 times 10^(-3)$ で、法線とほぼ平行に出ていきます。

  電磁石の磁場が、鉄の面からほぼ垂直に出てくるのはこのためです。
]

#example("read-13",title: [すき間のある鉄の輪])[
  平均の半径 $R$ の鉄の輪（比透磁率 $mu_upright(r)$、断面は $R$ より十分小さい）に、幅 $g$（$R$ よりずっと小さい）のすき間をあけ、$N$ 回巻いた導線に電流 $I$ を流します（図8.1）。

  鉄の側面やすき間の端から外へはみ出す磁場は無視します。

  磁場は輪にそって回り、すき間の面に垂直です。$op("div") bold(B) = 0$ から、輪のどの断面を通る磁束も同じで、断面積は同じなので、鉄の中の $B$ は輪のどこでも同じです。

  すき間の面では $bold(B)$ の法線成分がつながるので、すき間の $B$ も同じです。鉄の中では $H = B \/ (mu_upright(r) mu_0)$、すき間では $H = B \/ mu_0$ なので、輪にそった円で $bold(H)$ の循環をとると、囲む自由な電流は $N I$ で
  $ B / (mu_upright(r) mu_0) (2 pi R - g) + B / mu_0 g = N I, quad B = (mu_0 N I) / (g + (2 pi R - g) \/ mu_upright(r)) $
  です。数を入れてみます。
  $ R = 0.10 "m", quad g = 1.0 "mm", quad mu_upright(r) = 2000, quad N I = 250 "A" $
  とすると、分母は $1.0 times 10^(-3) + 3.1 times 10^(-4) approx 1.3 times 10^(-3)$~m で、$B approx 0.24$~T です。すき間がなければ $B = mu_upright(r) mu_0 N I \/ (2 pi R) approx 1.0$~T なので、わずか $1$~mm のすき間が、磁場を4分の1ほどにします。

  分母の第1項 $g$ が第2項より大きいことからわかるように、$bold(H)$ の循環の大部分は、すき間で使われています。
]

#zu("8.1", fig81, [すき間のある鉄の輪（電磁石）。磁場（緑の破線）は鉄の中を回り、すき間を横切る。すき間の面では $bold(B)$ の法線成分がつながるので、鉄の中とすき間の $B$ は同じ。])

#misread[
  「物質の中では、マクスウェル方程式そのものが変わる」は誤りです。物質の中でも、すべての電荷と電流を入れた第21巻のマクスウェル方程式が、そのまま成り立ちます。

  $bold(D)$ と $bold(H)$ を使った形は、分極と磁化による電荷と電流を $bold(P)$ と $bold(M)$ にまとめて書き直したもので、新しい法則ではありません。
]

#stuck[
  #qa(
    [$partial bold(P) \/ partial t$ は本当に電荷が動く電流なのに、なぜ「変位電流」の仲間の $partial bold(D) \/ partial t$ の中に入れるのですか。],
    [分け方の都合です。$bold(D)$ は、分極電荷をまとめて、自由な電荷だけで湧き出しが決まるように作った量でした。アンペール-マクスウェルの法則でも、$bold(P)$ に結びついた電流を $bold(D)$ の中に入れておくと、右辺に残るのが自由な電流だけになります。どの電流が「本物」かという区別ではなく、私たちが導線などで直接決められる自由な電流と、物質の応答で決まる電流を分けた、ということです。],
  )
]

#summary[$bold(D)$ と $bold(H)$ を使うと、源の式は自由な電荷と電流だけで書けます。\ 境目では、$bold(B)$ の法線成分と、自由な面電流がなければ $bold(H)$ の接線成分がつながります。]

#exercise("E8-0", [極板に来た電流を2つに分ける],kind:[例題])[
平行板コンデンサーのすき間を、比誘電率4の線形で等方な誘電体で満たしています。比誘電率は時間によらず、電流の漏れも端の効果もありません。

正の極板へ 12 mA が流れ込むとき、極板間の断面を通る $epsilon_0 partial bold(E) \/ partial t$ と $partial bold(P) \/ partial t$ の面積分をそれぞれ求めましょう。正の極板から負の極板へ向かう向きを正とします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　物質中のマクスウェル方程式から、自由な電荷が保存すること（$partial rho_upright(f) \/ partial t + op("div") bold(J)_upright(f) = 0$）を導きなさい。],
    [(2)　比誘電率 $epsilon_upright(r)$ が一定の線形で等方な誘電体を満たしたコンデンサーに交流の電圧をかけます。電場の時間変化が0でない瞬間に、極板のあいだの $partial bold(D) \/ partial t$ のうち分極電流 $partial bold(P) \/ partial t$ が占める割合を求めなさい。],
    [(3)　密度が一定の2つの分布が一様にずれる模型で、正の電荷の分布（密度 $rho_0$）が速度 $bold(v)_+$ で、負の電荷の分布（密度 $-rho_0$）が速度 $bold(v)_-$ で動くとき、電流の密度が $partial bold(P) \/ partial t$ になることを確かめなさい。],
  )
]

#exercise("s8.2", [8.2])[
  平均半径 $R=0.10$~m、比透磁率 $mu_upright(r)=2000$ の鉄の輪に、幅 $g=1.0$~mm のすき間があります。細い輪の断面積は一定です。$N$ 回巻いた導線に一定の電流 $I$ を流し、$N I=250$~A とします。磁場のはみ出しを無視し、すき間は真空、$mu_0 approx 4 pi times 10^(-7)$~T·m/A とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ほかの条件はそのままで、すき間の幅を $2.0$~mm にすると、磁場はいくらになりますか。],
    [(2)　幅 $g>0$ のすき間を保ったまま、$mu_upright(r)$ が非常に大きいとき、磁場はどんな式に近づきますか。そのとき磁場の大きさを決めているのは何ですか。],
  )
]

#exercise("s8.3", [8.3])[
  比透磁率 $1500$ の鉄の平らな表面のすぐ内側で、磁場の大きさが $1.5$~T、表面の法線となす角が $60 degree$ です。表面に自由な面電流はありません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　すぐ外（空気の中）の磁場の、法線成分と表面に平行な成分を求めなさい。],
    [(2)　すぐ外の磁場の大きさと、法線となす角を求めなさい。],
  )
]

#deepdive[
  この巻では、物質の応答を $bold(D) = epsilon bold(E)$、$bold(B) = mu bold(H)$ のように、同じ時刻の場だけで決まるとしました。実際には、物質の中の電荷がずれるには時間がかかるので、速く振動する場では、$epsilon$ が振動数によって変わります。

  そのため、ガラスの中の光の速さは色によって違い、プリズムで光が分かれます。この効果は、第23巻第6節「分散と吸収」で、原子の中の電子をばねにつながれた粒子とみる模型で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分極電流 $partial bold(P) \/ partial t$ を電荷のずれの模型から導き、分極電荷の保存と合うことを確かめられる], [ステップ1、定義、式を読む、ステップ4、確認問題8.1]),
  ([アンペール-マクスウェルの法則を書き直して、物質中のマクスウェル方程式を導ける], [ステップ2・3、定理、式を読む、よくある誤解、手が止まりやすいところ、確認問題8.1]),
  ([境界条件（磁場）を示し、すき間のある鉄の輪の磁場を求められる], [ステップ5・6、定理、式を読む、#study-ref("read-13")[解説例「すき間のある鉄の輪」]、図8.1、確認問題8.2・8.3]),
)

#nextsec([第23巻　電磁波Ⅰ])[
  第21巻と第22巻で、真空と物質の中のマクスウェル方程式がそろいました。第23巻では、これらの方程式から、電場と磁場が互いに相手を生み出しながら進む波（電磁波）を導き、その速さが光の速さに一致すること、つまり光が電磁波であることを確かめます。
]
]
