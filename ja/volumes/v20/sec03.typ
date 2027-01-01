#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "circuit.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1(a)：電流が増えている長いソレノイドを軸の向きから見た図。中の磁場は紙面の裏から表（⊙、緑）で増えている。
// 誘導電場（青）は円にそって時計回りに回り、中では s に比例、外では 1/s で弱まる（矢印の長さが大きさに比例）。
#let fig31a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.8
  circle((0, 0), radius: a, fill: c.green.lighten(90%), stroke: (paint: c.orange, thickness: 1.2pt))
  let marks = ((0, 0),) + (90deg, 210deg, 330deg).map(t => (0.22 * calc.cos(t), 0.22 * calc.sin(t))) + (0deg, 120deg, 240deg).map(t => (0.66 * calc.cos(t), 0.66 * calc.sin(t)))
  for p in marks {
    odot(p, r: 0.07)
  }
  for r in (0.5, 1.2, 1.65) {
    let emag = if r <= a { r / a } else { a / r }
    let dth = 24deg * emag * 2.0 / r
    for st in (60deg, 180deg, 300deg) {
      arc((0, 0), start: st, stop: st - dth, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    }
  }
  content((1.2 * calc.cos(64deg) + 0.05, 1.2 * calc.sin(64deg) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  content((-1.0, -0.75), anchor: "east", lab(size: 8pt, fill: c.orange)[巻き線])
  line((-0.98, -0.72), (-0.6, -0.55), stroke: (paint: c.orange, thickness: 0.4pt))
  content((0, -1.85), anchor: "north", lab(size: 8pt)[$upright(d) I \/ upright(d) t > 0$ のとき])
})
// 図3.1(b)：誘導電場の大きさ（μ0 n a |dI/dt|/2 を1とした値）。中では s/a、外では a/s。
#let fig31b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 2.2
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1), xl: [$s \/ a$], yl: [$abs(E_phi) \/ (mu_0 n a abs(upright(d) I \/ upright(d) t) \/ 2)$])
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(t => t, 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(t => 1 / t, 1, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt))
})

#opener(no: 3, title: [ファラデーの法則の微分形], subtitle: [変わる磁場のまわりを、電場が渦を巻いて回る])

#goals(time: [80〜100分],
  [ストークスの定理を使って、ファラデーの法則を#strong[微分形]（differential form of Faraday's law）$op("rot") bold(E) = -partial bold(B) \/ partial t$ に書きかえ、静電場との違いを説明できる],
  [長いソレノイドのまわりの誘導電場を、対称性と積分の形の法則から求め、ベクトルポテンシャルで $bold(E) = -partial bold(A) \/ partial t$ と書けることを確かめられる],
  [回路が動きながら磁場も変わるときにも、起電力が回路を通る磁束の減る割合になることを示せる],
)

#prereq[第1・2節（動く回路の起電力、ファラデーの電磁誘導の法則）、第16巻第3・4・6節（ストークスの定理、渦なしの場、曲線座標の回転）、第17巻第6・9節（ガウスの法則の微分形、解の一意性）、第19巻第9節（ベクトルポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節のファラデーの法則は、閉じた曲線にそった線積分と、面を通る磁束を結ぶ、積分の形の法則です。

第17巻ではガウスの法則を各点の $op("div") bold(E) = rho \/ epsilon_0$ に、第19巻ではアンペールの法則を各点の $op("rot") bold(B) = mu_0 bold(J)$ に書きかえ、場を各点の性質として扱えるようにしました。

この節では、ファラデーの法則を同じように各点の形に書きかえます。そのうえで、ソレノイドのまわりに生まれる誘導電場の形と大きさを求めます。

#recall(src: [第1・2節、第16巻第3・4・6節、第17巻第6・9節、第19巻第9節])[
  - ファラデーの電磁誘導の法則（第2節）：止まった閉じた曲線 $C$ と、$C$ を縁とする面 $S$ について、$integral.cont_C bold(E) dot dif bold(r) = -(upright(d) \/ upright(d) t) integral_S (bold(B) dot hat(bold(n))) dif S$ です（$hat(bold(n))$ と $C$ の向きは右ねじの関係）。
  - ストークスの定理（第16巻第3節）：$integral.cont_C bold(F) dot dif bold(r) = integral_S (op("rot") bold(F) dot hat(bold(n))) dif S$ です。
  - 渦なしの場（第16巻第4節）：空間全体で $op("rot") bold(F) = bold(0)$ なら、ある関数 $phi$ で $bold(F) = -nabla phi$ と書けます。また、どんな場でも $op("div") (op("rot") bold(F)) = 0$ です。
  - 曲線座標の回転（第16巻第6節）：円筒座標で、円の向きの成分だけをもち、その大きさが軸からの距離 $s$ だけで決まる場 $bold(F) = F_phi (s) bold(e)_phi$ の回転は、$op("rot") bold(F) = (1 \/ s) (upright(d) (s F_phi) \/ upright(d) s) bold(e)_z$ です（添字の $phi$ は方位角の印で、上の関数 $phi$ とは別のものです）。
  - ガウスの法則と解の一意性（第17巻第6・9節）：$op("div") bold(E) = rho \/ epsilon_0$ です。空間全体で発散も回転も0で、遠くで十分速く（$1 \/ r^2$ 程度か、それより速く）0になる場は、$bold(0)$ だけです。
  - ベクトルポテンシャル（第19巻第9節）：磁場は $bold(B) = op("rot") bold(A)$ と書け、電流から決まる $bold(A)$ は $op("div") bold(A) = 0$ を満たします。長いソレノイド（第19巻では半径を $R$ と書きましたが、この巻では抵抗の $R$ と区別して $a$ と書きます）では、$bold(A) = A_phi bold(e)_phi$ で、$A_phi = mu_0 n I s \/ 2$（$s <= a$）、$A_phi = mu_0 n I a^2 \/ (2 s)$（$s >= a$）でした。
]

#part[各点で成り立つ形]

#step(1, [ストークスの定理を使う])[
  止まった面 $S$ と、その縁 $C$ にファラデーの法則を使います。左辺は、ストークスの定理で面積分に書きかえられます。

  右辺は、面が動かないので、時間微分を積分の中に入れられ、各点での磁場の時間微分 $partial bold(B) \/ partial t$ になります。
  $ integral_S (op("rot") bold(E) dot hat(bold(n))) dif S = -integral_S ((partial bold(B)) / (partial t) dot hat(bold(n))) dif S $
  移項すると
  $ integral_S ((op("rot") bold(E) + (partial bold(B)) / (partial t)) dot hat(bold(n))) dif S = 0 $
  です。これがどんな面でも成り立ちます。点 P のまわりの小さな平らな円板（面積 $Delta S$、法線 $hat(bold(n))$）をとると、左辺は $(op("rot") bold(E) + partial bold(B) \/ partial t) dot hat(bold(n)) thin Delta S$ に近づきます。

  左辺はいつも0なので、$Delta S$ で割って $Delta S -> 0$ とすると、このベクトルの $hat(bold(n))$ の向きの成分は0です。

  $hat(bold(n))$ はどの向きにもとれるので、ベクトルそのものが0です。
]

#theorem(title: [定理　ファラデーの法則の微分形])[
  電場と磁場は、各点で次の関係を満たします。
  $ op("rot") bold(E) = -(partial bold(B)) / (partial t) $
]

#readeq[
  - #strong[意味]：磁場が時間とともに変わる場所では、電場が渦を巻きます。渦の軸の向きは $-partial bold(B) \/ partial t$ の向きです。
  - #strong[比べる]：第19巻のアンペールの法則 $op("rot") bold(B) = mu_0 bold(J)$ と同じ形で、$mu_0 bold(J)$ の代わりに $-partial bold(B) \/ partial t$ が入っています。電流のまわりを磁場が回るように、変わる磁場のまわりを電場が回ります。
  - #strong[単位]：左辺は V/m を長さで割った V/m² です。右辺は T/s で、$"T" = "V" dot "s/m"^2$（第1節から $"T" dot "m"^2\/"s" = "V"$）なので、V/m² です。
  - #strong[確かめ]：磁場が変わらなければ $op("rot") bold(E) = bold(0)$ で、静電場の性質（第17巻）に戻ります。
]

#step(2, [磁場の発散と矛盾しない])[
  両辺の発散をとると
  $ op("div") (op("rot") bold(E)) = -(partial) / (partial t) op("div") bold(B) $
  です。左辺は、どんな場でも0なので
  $ (partial) / (partial t) op("div") bold(B) = 0 $
  で、$op("div") bold(B)$ は時間とともに変わりません。ある時刻に $op("div") bold(B) = 0$ なら、いつまでも0です。ファラデーの法則は、磁場に湧き出しがないこと（第19巻第6節）と矛盾しません。
]

#step(3, [ベクトルポテンシャルで書く])[
  $bold(B) = op("rot") bold(A)$ を代入すると、$op("rot") bold(E) = -(partial \/ partial t) op("rot") bold(A) = -op("rot") (partial bold(A) \/ partial t)$ なので
  $ op("rot") (bold(E) + (partial bold(A)) / (partial t)) = bold(0) $
  です。空間全体で回転が0の場は、勾配で書けるので、ある関数 $phi$ を使って
  $ bold(E) = -nabla phi - (partial bold(A)) / (partial t) $
  と書けます。何も時間とともに変わらなければ、静電場の $bold(E) = -nabla phi$ に戻ります。

  ガウスの法則 $op("div") bold(E) = rho \/ epsilon_0$ は、電荷が動いていても、磁場が変わっていても成り立つことが、実験で確かめられています。

  どこにも電荷がないとき、各時刻の $bold(A)$ をその時刻の電流から第19巻第9節の式で求めると（準定常電流）、$op("div") bold(A) = 0$ です。

  すると $-nabla phi = bold(E) + partial bold(A) \/ partial t$ は、発散も回転も0です。$bold(E)$ と $partial bold(A) \/ partial t$ が遠くで十分速く0に近づくなら、一意性から $nabla phi = bold(0)$ です。したがって、電荷がないときの誘導電場は
  $ bold(E) = -(partial bold(A)) / (partial t) $
  です。
]

#part[ソレノイドのまわりの誘導電場]

#step(4, [対称性で形を決める])[
  半径 $a$、長さあたり $n$ 回巻きの無限に長いソレノイドに、時間とともに変わる準定常電流 $I(t)$ を流します。

  ソレノイドを、円筒の面を回る面電流 $K = n I$ とみなし（1 m あたり $n$ 本の導線に電流 $I$ が流れるので、軸にそった長さ 1 m あたりの電流は $n I$ です）、どこにも電荷はないとします。

  軸を $z$ 軸にとり、電流が $z$ 軸の正の側から見て反時計回りに流れるとすると、中の磁場は $mu_0 n I bold(e)_z$、外は0です（第19巻第8節）。

  ソレノイドは、$z$ の向きにずらしても、軸のまわりに回しても変わらないので、誘導電場の円筒座標の成分 $E_s$、$E_phi$、$E_z$ は、軸からの距離 $s$ だけで決まります。
  - #strong[$E_s = 0$]：軸を中心とする半径 $s$、長さ $ell$ の円筒の閉じた面を考えます。電荷がないので、ガウスの法則から、閉じた面から出る電場の流束は0です。上と下のふたを通る流束は、$E_z$ が同じで向きが逆なので打ち消し合い、残る側面の流束 $E_s (s) times 2 pi s ell$ が0なので、$E_s = 0$ です。
  - #strong[$E_z = 0$]：軸を含む平面の中に、軸に平行な2辺（距離 $s_1$ と $s_2$、長さ $ell$）をもつ長方形をとります。磁場は軸に平行で、この平面にそっているので、長方形を通る磁束は0です。ファラデーの法則から循環も0です。半径方向の2辺では $E_s = 0$ なので、線積分は0です。したがって、軸に平行な2辺の線積分の和 $(E_z (s_2) - E_z (s_1)) ell$ も0です。$E_z$ はどの $s$ でも同じ値で、遠く離れると0に近づくので、$E_z = 0$ です。
  したがって、誘導電場は円にそった向きで、$bold(E) = E_phi (s) bold(e)_phi$ です。
]

#step(5, [循環から大きさを求める])[
  軸を中心とする半径 $s$ の円 $C$ を、反時計回り（$hat(bold(n)) = bold(e)_z$）にたどります。$E_phi$ は円の上で一定なので、循環は $2 pi s E_phi$ です。

  円を縁とする円板を通る磁束は、中（$s <= a$）では $mu_0 n I pi s^2$、外（$s >= a$）では、磁場のあるソレノイドの断面の分だけの $mu_0 n I pi a^2$ です。ファラデーの法則から
  $ E_phi = -(mu_0 n s) / 2 (dif I) / (dif t) quad (s <= a), quad E_phi = -(mu_0 n a^2) / (2 s) (dif I) / (dif t) quad (s >= a) $
  です。電流が増えているとき（$upright(d) I \/ upright(d) t > 0$）は $E_phi < 0$ で、電場は時計回りに回ります（図3.1(a)）。大きさは、中では軸からの距離に比例し、外では距離に反比例して弱まります（図3.1(b)）。
]

#zu("3.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig31a, fig31b,
    [(a) 軸の向きから見た図], [(b) 誘導電場の大きさ],
  )
}, [(a) 電流が増えている長いソレノイド。中の磁場（緑、紙面の裏から表）が増え、誘導電場（青。矢印の長さは大きさに比例）は円にそって時計回りに回る。(b) 誘導電場の大きさは、中では $s$ に比例し、外では $1 \/ s$ で弱まる。])

#readeq[
  - #strong[比べる]：第19巻第9節のベクトルポテンシャルから $-partial A_phi \/ partial t$ を計算すると、中では $-(mu_0 n s \/ 2) upright(d) I \/ upright(d) t$、外では $-(mu_0 n a^2 \/ (2 s)) upright(d) I \/ upright(d) t$ で、ステップ5の結果と一致します。ステップ3の $bold(E) = -partial bold(A) \/ partial t$ のとおりです。
  - #strong[確かめ]：微分形で確かめます。中では $(1 \/ s) upright(d) (s E_phi) \/ upright(d) s = -mu_0 n thin upright(d) I \/ upright(d) t$ で、$-partial B_z \/ partial t$ に等しくなります。外では $s E_phi$ が $s$ によらないので回転は0で、外の磁場が0で変わらないことと合います。
  - #strong[単位]：$mu_0 n s thin upright(d) I \/ upright(d) t$ の単位は $"T" dot "m/A" times "1/m" times "m" times "A/s" = "T" dot "m/s"$ で、V/m です。
]

#part[動きながら磁場も変わる回路]

#step(6, [磁束の変わり方を2つに分ける])[
  閉じた回路 $C$ が動き、同時に磁場も時間とともに変わるとします。回路を通る磁束 $Phi(t)$ が、時間 $dif t$ のあいだに変わる量を、2つに分けます。

  1つは、回路を時刻 $t$ の位置に止めたまま、磁場が変わる分です。止まった曲線にファラデーの法則を使うと
  $ dif t integral_S ((partial bold(B)) / (partial t) dot hat(bold(n))) dif S = -upright(d) t integral.cont_C bold(E) dot dif bold(r) $
  です。もう1つは、磁場を時刻 $t$ のまま止めて、回路が動く分で、第1節のステップ6から
  $ -upright(d) t integral.cont_C (bold(v) times bold(B)) dot dif bold(r) $
  です（第1節の計算は、ある時刻の磁場が $op("div") bold(B) = 0$ を満たすことだけを使いました）。2つを同時に起こしたときのずれは、回路が掃く帯（第1節）の面積と、そこでの磁場の変わる分 $(partial bold(B) \/ partial t) dif t$ の積で、どちらも $dif t$ に比例するので、$dif t$ の2乗の大きさです。

  これは無視できます。2つを足して $dif t$ で割ると
  $ (dif Phi) / (dif t) = -integral.cont_C bold(E) dot dif bold(r) - integral.cont_C (bold(v) times bold(B)) dot dif bold(r) $
  です。動く回路の中の電荷が受ける単位電荷あたりの力は $bold(E) + bold(v) times bold(B)$ なので、右辺は起電力の符号を変えたものです。

  回路が止まっていれば第2節の法則に、磁場が変わらなければ第1節の定理に戻ります。
]

#theorem(title: [定理　起電力と磁束（一般の場合）])[
  回路が動いていても、磁場が時間とともに変わっていても、回路の起電力は、回路を通る磁束の減る割合に等しくなります。
  $ cal(E) = integral.cont_C (bold(E) + bold(v) times bold(B)) dot dif bold(r) = -(dif Phi) / (dif t) $
]

#misread[
  「誘導電場は、磁場が変わっている場所にだけ生まれる」は誤りです。ソレノイドの外では、磁場はずっと0で変わりませんが、誘導電場は $1 \/ s$ で弱まりながら広がっています。

  外で成り立つのは $op("rot") bold(E) = bold(0)$ で、$bold(E) = bold(0)$ ではありません。外の電場の循環が0でないのは、どの円もソレノイドを囲み、中の変わる磁束を通すからです。
]

#stuck[
  #qa(
    [ソレノイドの外で $op("rot") bold(E) = bold(0)$ なのに、円にそった循環が0でないのはなぜですか。回転が0なら、勾配で書けるのではありませんか。],
    [勾配で書けるのは、回転が0の領域のどの閉じた曲線も、領域の中で1点に縮められる（単連結）ときです（第16巻第4節）。ソレノイドを囲む円は、ソレノイドの外側だけでは1点に縮められません。第19巻第7節で、直線電流のまわりの磁場が、回転は0なのに循環をもったのと同じです。],
  )
]

#summary[ファラデーの法則の微分形は $op("rot") bold(E) = -partial bold(B) \/ partial t$ です。\ 電荷がなければ誘導電場は $bold(E) = -partial bold(A) \/ partial t$ で、起電力はいつも $-upright(d) Phi \/ upright(d) t$ です。]

#exercise("E3-0", [外の円で測れない変化],kind:[例題])[
$z$ 軸からの距離を $s$ とします。磁場は $z$ 方向で、$partial B_z\/partial t$ は $s<a$ で $k$、$a<s<2a$ で $-k\/3$、さらに外で0です（$a,k>0$）。

誘導電場は円に沿う成分 $E_phi(s)$ だけで、$+z$ 側から見て反時計回りを正とします。$s=a$ と $s=3a$ で $E_phi$ を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  一様な磁場 $bold(B) = B(t) bold(e)_z$ が、時間とともに変わっています。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(E) = (1 \/ 2)(upright(d) B \/ upright(d) t)(y, -x, 0)$ が、$op("rot") bold(E) = -partial bold(B) \/ partial t$ と $op("div") bold(E) = 0$ を満たすことを確かめなさい。また、$bold(A) = (B \/ 2)(-y, x, 0)$ の $-partial bold(A) \/ partial t$ に等しいことも確かめなさい。],
    [(2)　原点を中心とする $x y$ 平面の上の半径 $r$ の円を $+z$ 側から見て反時計回りにたどり、(1) の $bold(E)$ の循環を計算し、ファラデーの法則と合うことを確かめなさい。],
    [(3)　定数ベクトル $bold(c)$ を足した $bold(E) + bold(c)$ も、(1) の2つの式を満たすことを確かめなさい。実際の誘導電場を1つに決めるには、何がわかればよいですか。],
    [(4)　原点を中心とする $x y$ 平面の上の円い導線の輪が、円の形のまま広がり、半径が $r(t)$ と変わります。輪の起電力 $integral.cont_C (bold(E) + bold(v) times bold(B)) dot dif bold(r)$ を (1) の $bold(E)$ を使って求め、$-upright(d) Phi \/ upright(d) t$ に等しいことを確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  半径 $a=3.0$~cm、長さ1 mあたり $2.0 times 10^3$ 回巻きの長いソレノイドに、振動数 60 Hz の電流 $I(t) = I_0 sin omega t$（$I_0 = 2.0$~A）を流します。芯は真空で、端の効果は無視します。数値には $mu_0 approx 4pi times 10^(-7)$~N/A² を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ソレノイドの巻き線のすぐ内側（$s = a$）の誘導電場の大きさの最大値を求めなさい。],
    [(2)　軸から 6.0 cm の点の誘導電場の大きさの最大値を求め、軸を中心としてその点を通る円の循環の大きさの最大値が、ソレノイドの中の磁束の変わる割合の最大値に等しいことを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  軸のまわりに対称で、軸の向き（$z$ の向き）の磁場 $B_z (s, t)$ が、時間とともに増えていきます。速さは光速に比べて十分小さく、放射の影響は無視します。電子（電荷 $-e$、$e>0$、質量 $m$）が、軸を中心とする半径 $r_0$ の円の上を、$z$ 軸の正の側から見て反時計回りに回ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円の内側を通る磁束を $Phi(t)$ として、円の上の誘導電場の円の向きの成分 $E_phi$ を求め、電子が円の向きに加速されることを示しなさい。],
    [(2)　電子が半径 $r_0$ の円を回り続けるには、運動量の大きさが $m v = e r_0 B_z (r_0, t)$ でなければなりません。この式と (1) から、$B_z (r_0, t)$ が、円の内側の磁場の平均 $Phi \/ (pi r_0^2)$ のちょうど半分でなければならないことを示しなさい（はじめ磁場は0とします）。],
  )
]

#deepdive[
  ステップ3の $bold(E) = -nabla phi - partial bold(A) \/ partial t$ は、時間とともに変わる場でも、そのまま成り立つ形です。ただし、場が速く変わるときは、場はその時刻の電荷と電流だけでは決まらず、少し前の時刻の電荷と電流で決まります（光の速さで伝わる時間の分だけ）。

  この節の $op("div") bold(A) = 0$ の選び方では、$phi$ はその時刻の電荷だけで決まり、遅れは $bold(A)$ のほうに入ります。

  選び方を変えると、$phi$ と $bold(A)$ の両方を少し前の時刻の電荷と電流から求められます。そのことは、第21巻第6節「ポテンシャルで書く」、第21巻第7節「ゲージ変換」と第28巻第1節「遅延ポテンシャル」で扱います。

  確認問題3.3の電子を加速する装置はベータトロンと呼ばれ、電子が光の速さに近づいても、運動量を相対論の形（第30巻第5節「相対論的な運動方程式」）にすれば同じ条件が成り立ちます。

  なお、定理（一般の場合）の回路は、導線の各点とともに動く閉じた曲線です。回る円板の軸と縁から、すべる接点で電流を取り出す単極発電機のように、導体が回路の線を横切って動く場合は、磁束の変わり方ではなく、$integral (bold(v) times bold(B)) dot dif bold(r)$ を直接計算して起電力を求めます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ファラデーの法則を微分形に書きかえ、静電場との違いを説明できる], [ステップ1・2、定理（微分形）、式を読む、確認問題3.1]),
  ([ソレノイドのまわりの誘導電場を求め、$bold(E) = -partial bold(A) \/ partial t$ と書けることを確かめられる], [ステップ3〜5、図3.1、式を読む、よくある誤解、手が止まりやすいところ、確認問題3.1(1)・3.2・3.3]),
  ([動きながら磁場も変わる回路でも、起電力が $-upright(d) Phi \/ upright(d) t$ になることを示せる], [ステップ6、定理（一般の場合）、確認問題3.1(4)]),
)

#nextsec([第4節　レンツの法則と渦電流])[
  ファラデーの法則の負の符号には、エネルギーの保存と結びついた意味があります。次の節では、その意味をレンツの法則として読み、導体の板の中に渦を巻いて流れる電流（渦電流）を調べます。
]
]
