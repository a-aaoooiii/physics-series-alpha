#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 磁場の向きの印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.08, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}

// ── 図 ─────────────────────────────────────────────
// 図4.1：電流 I（右向き）が流れる抵抗のある導線を横から見た図。導線の中と表面のすぐ外の電場（青、右向き）、
// 磁場（緑）は導線の上で ⊙、下で ⊗。ポインティングベクトル（赤）は上からも下からも導線に向かう。
#let fig41 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let hw = 0.32
  rect((-2.6, -hw), (2.6, hw), fill: c.orange.lighten(85%), stroke: (paint: c.ink, thickness: 0.9pt))
  arr((-2.4, 0), (-1.7, 0), color: c.orange, w: 1.1pt, s: 0.45)
  content((-2.05, 0.06), anchor: "south", lab(size: 8pt, fill: c.orange)[$I$])
  for xx in (-0.9, 0.3, 1.5) {
    arr((xx, 0.0), (xx + 0.65, 0.0), color: c.blue, w: 0.8pt, s: 0.35)
    arr((xx, hw + 0.13), (xx + 0.65, hw + 0.13), color: c.blue, w: 0.8pt, s: 0.35)
    arr((xx, -hw - 0.13), (xx + 0.65, -hw - 0.13), color: c.blue, w: 0.8pt, s: 0.35)
  }
  content((2.17, hw + 0.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  for xx in (-1.6, -0.3, 0.95, 2.2) {
    odot((xx, hw + 0.55), r: 0.09)
    otimes((xx, -hw - 0.55), r: 0.09)
  }
  content((-1.45, hw + 0.55), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)$])
  for xx in (-0.95, 0.33, 1.58) {
    arr((xx, hw + 1.25), (xx, hw + 0.72), color: c.red, w: 1.0pt, s: 0.45)
    arr((xx, -hw - 1.25), (xx, -hw - 0.72), color: c.red, w: 1.0pt, s: 0.45)
  }
  content((1.66, hw + 1.05), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(S)$])
})
// 図4.2：同軸ケーブルの断面。内側の導体（半径 a）は電荷が正で、電流は紙面の裏から表へ流れる。
// 外側の導体（内半径 b）は電荷が負で、電流は表から裏へもどる。あいだの電場（青）は外向き、磁場（緑）は反時計回り、
// ポインティングベクトル（赤）は紙面の裏から表（⊙）の向きで、ケーブルにそって流れる。
#let fig42 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let a = 0.38
  let b = 1.35
  circle((0, 0), radius: b + 0.15, fill: c.sub.lighten(75%), stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: b, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: a, fill: c.sub.lighten(75%), stroke: (paint: c.ink, thickness: 0.8pt))
  odot((0, 0), r: 0.11, col: c.orange)
  for k in range(8) {
    let th = k * 45deg + 22.5deg
    arr((calc.cos(th) * (a + 0.08), calc.sin(th) * (a + 0.08)), (calc.cos(th) * (a + 0.55), calc.sin(th) * (a + 0.55)), color: c.blue, w: 0.8pt, s: 0.35)
  }
  arc((0, 0), start: 10deg, stop: 80deg, radius: 1.0, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  arc((0, 0), start: 190deg, stop: 260deg, radius: 1.0, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((1.02, 0.42), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)$])
  for p in ((1.02, -0.55), (-1.0, 0.5), (0.0, -1.12), (-0.25, 1.1)) {
    odot(p, r: 0.09, col: c.red)
  }
  content((0.11, -1.12), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(S)$])
  content((0.5, 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  line((0, 0), (-a * 0.7, -a * 0.7), stroke: (paint: c.ink, thickness: 0.5pt))
  content((-a * 1.03, -a * 1.03), lab(size: 8pt)[$a$])
  line((0, 0), (b * 0.7, -b * 0.7), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.64, -0.94), lab(size: 8pt)[$b$])
})

#opener(no: 4, title: [ポインティングの定理], subtitle: [電磁場のエネルギーは、空間の中をどこからどこへ流れるか])

#goals(time: [80〜100分],
  [電場が電荷にする仕事率 $bold(J) dot bold(E)$ から出発し、マクスウェル方程式を使って#strong[ポインティングの定理]を導ける],
  [#strong[ポインティングベクトル] $bold(S) = bold(E) times bold(B) \/ mu_0$ が、単位時間に単位面積を通って流れるエネルギーを表すことを説明し、閉じた面を通るエネルギーの出入りを計算できる],
  [抵抗のある導線、同軸ケーブル、充電しているコンデンサーで、エネルギーが導線の中ではなく、まわりの空間を通って流れることを示せる],
)

#prereq[第3節（マクスウェル方程式）、第16巻第7節（ベクトル解析の公式）、第18巻第3節（電場のエネルギー密度）、第20巻第6節（磁場のエネルギー密度）、第19巻第1・2・8節（オームの法則の局所形と仕事率、ローレンツ力、対称性による磁場の計算）、第17巻第5節（対称性による電場の計算）、第15巻第9節（連続の式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第18巻では、電荷を集める仕事が、電場の中に $epsilon_0 E^2 \/ 2$ の密度のエネルギーとしてたくわえられることを、第20巻では、磁場にも $B^2 \/ (2 mu_0)$ の密度のエネルギーがたくわえられることを見ました。

けれども、場が時間とともに変わるとき、このエネルギーがどこからどこへ動くのかは、まだ調べていません。

電池で電球をともすとき、電池の化学エネルギーは、どの道を通って電球に届くのでしょうか。この節では、マクスウェル方程式から、エネルギーの流れを表すベクトルを導き、その答えが「導線の中」ではないことを確かめます。

#recall(src: [第15巻第9節、第16巻第7節、第17巻第5節、第18巻第3節、第19巻第1・2・8節、第20巻第6節])[
  - 場のエネルギー密度（第18巻第3節、第20巻第6節）：電場には $epsilon_0 E^2 \/ 2$、磁場には $B^2 \/ (2 mu_0)$ の密度でエネルギーがたくわえられます。
  - ローレンツ力と仕事率（第19巻第1・2節）：磁場からの力 $q bold(v) times bold(B)$ は速度に垂直なので、仕事をしません。電場の中を流れる電流には、単位体積あたり $bold(J) dot bold(E)$ の仕事率で電場が仕事をし、導体ではそれが熱になります（オームの法則の局所形 $bold(J) = sigma bold(E)$ では $sigma E^2$）。抵抗 $R$ に電流 $I$ が流れるときの仕事率は $I^2 R$ です。
  - ベクトル解析の公式（第16巻第7節）：$op("div") (bold(A) times bold(B)) = bold(B) dot op("rot") bold(A) - bold(A) dot op("rot") bold(B)$ です。
  - 連続の式（第15巻第9節）：保存する量の密度 $rho$ と、その流れの密度 $bold(j)$ のあいだには $partial rho \/ partial t + op("div") bold(j) = 0$ が成り立ちます。量が生まれたり消えたりする場所があれば、第15巻第9節の導き方をそのままたどって、右辺が、単位体積・単位時間あたりに生まれる量（消えるときは負）になります。
  - 対称性で求めた場（第17巻第5節、第19巻第8節）：長い直線にそって一様な線密度 $lambda$ の電荷があると、距離 $s$ の点の電場は外向きに $lambda \/ (2 pi epsilon_0 s)$ です。長い導線に電流 $I$ が流れると、導線の外の距離 $s$ の点の磁場は、導線を囲む向きに $mu_0 I \/ (2 pi s)$ です。
]

#part[エネルギーの流れを表す式]

#step(1, [場が電荷にする仕事率])[
  電荷 $q$、速度 $bold(v)$ の粒子に、電場と磁場がする仕事率は
  $ q (bold(E) + bold(v) times bold(B)) dot bold(v) = q bold(E) dot bold(v) $
  です（$bold(v) times bold(B)$ は $bold(v)$ に垂直）。単位体積の中の電荷について足すと、$sum q bold(v)$ は電流密度 $bold(J)$ なので、場が電荷に単位体積あたりする仕事率は $bold(J) dot bold(E)$ です。この仕事の分だけ、場のエネルギーは減るはずです。
]

#step(2, [電流を場で書きかえる])[
  アンペール-マクスウェルの法則から $bold(J) = op("rot") bold(B) \/ mu_0 - epsilon_0 partial bold(E) \/ partial t$ なので
  $ bold(J) dot bold(E) = 1 / mu_0 bold(E) dot op("rot") bold(B) - epsilon_0 bold(E) dot (partial bold(E)) / (partial t) $
  です。第1項に、ベクトル解析の公式 $op("div") (bold(E) times bold(B)) = bold(B) dot op("rot") bold(E) - bold(E) dot op("rot") bold(B)$ と、ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$ を使うと
  $ bold(E) dot op("rot") bold(B) = bold(B) dot op("rot") bold(E) - op("div") (bold(E) times bold(B)) = -bold(B) dot (partial bold(B)) / (partial t) - op("div") (bold(E) times bold(B)) $
  です。さらに $bold(E) dot partial bold(E) \/ partial t = (1 \/ 2) partial (E^2) \/ partial t$、$bold(B) dot partial bold(B) \/ partial t = (1 \/ 2) partial (B^2) \/ partial t$ を使ってまとめると
  $ bold(J) dot bold(E) = -(partial) / (partial t) (epsilon_0 / 2 E^2 + 1 / (2 mu_0) B^2) - op("div") (1 / mu_0 bold(E) times bold(B)) $
  となります。
]

#theorem(title: [定理　ポインティングの定理（Poynting#"'"s theorem）])[
  電磁場のエネルギー密度 $u$ と、#strong[ポインティングベクトル]（Poynting vector）$bold(S)$ を
  $ u = epsilon_0 / 2 E^2 + 1 / (2 mu_0) B^2, quad bold(S) = 1 / mu_0 bold(E) times bold(B) $
  とすると、各点で
  $ (partial u) / (partial t) + op("div") bold(S) = -bold(J) dot bold(E) $
  が成り立ちます。動かない立体 $V$ で体積積分し、その表面（閉じた面）$partial V$ でガウスの定理を使うと
  $ -(upright(d)) / (upright(d) t) integral_V u dif V = integral.surf_(partial V) (bold(S) dot hat(bold(n))) dif S + integral_V bold(J) dot bold(E) dif V $
  です。
]

#readeq[
  - #strong[意味]：立体の中の場のエネルギーが減る割合は、表面から外へ流れ出す割合と、中の電荷に場がする仕事率の和です。$bold(S)$ は、エネルギーの流れの密度で、向きは流れる向き、大きさは、流れに垂直な単位面積を単位時間に通るエネルギーです。
  - #strong[比べる]：電荷の連続の式 $partial rho \/ partial t + op("div") bold(J) = 0$ と同じ形で、右辺の $-bold(J) dot bold(E)$ は、単位体積あたりに場のエネルギーが生まれる割合です。
  - #strong[単位]：$bold(S)$ の単位は $("V/m") times "T" \/ ("T·m/A") = "V·A/m"^2 = "W/m"^2$ で、単位面積あたりの仕事率です。
  - #strong[符号]：場が電荷に正の仕事をする（$bold(J) dot bold(E) > 0$、抵抗の中など）と、その場所の場のエネルギーが減るか、流れ込む分で補われます。電池の中のように、電荷が電場に逆らって運ばれる場所では $bold(J) dot bold(E) < 0$ で、場がエネルギーを受け取ります。
  - #strong[向き]：$bold(S)$ は $bold(E)$ にも $bold(B)$ にも垂直で、$bold(E)$ から $bold(B)$ へ右ねじを回したときにねじが進む向きです。
]

#part[導線のまわりのエネルギーの流れ]

#step(3, [抵抗のある導線])[
  半径 $a$、長さ $ell$、抵抗 $R$ の導線に、一定の電流 $I$ が流れ、両端の電位差が $V = I R$ だとします。

  導線の中の電場は、導線にそって一様で、大きさは $V \/ ell$ です。電流が変わらないので場は時間によらず、閉じた曲線にそった電場の線積分は0です。

  表面をはさむ細長い長方形で線積分を考えると、表面に平行な電場の成分は、表面のすぐ内と外で同じです。

  したがって、表面のすぐ外にも、導線にそった大きさ $V \/ ell$ の電場の成分があります。表面の電荷は、表面に垂直な電場も作ります。この成分と磁場の外積は導線に平行なので、側面を通るエネルギーの流れは変わりません。

  表面のすぐ外の磁場は、導線を囲む向きに $mu_0 I \/ (2 pi a)$ です（図4.1）。

  電場の導線にそった成分は電流の向き、磁場は導線を囲む向きなので、その外積は導線の軸へ向かう向きです。ポインティングベクトルの、軸へ向かう成分の大きさは
  $ S = 1 / mu_0 times V / ell times (mu_0 I) / (2 pi a) = (V I) / (2 pi a ell) $
  で、導線の側面（面積 $2 pi a ell$）から流れ込むエネルギーは、単位時間あたり
  $ S times 2 pi a ell = V I = I^2 R $
  です。抵抗で熱に変わる仕事率と、ちょうど同じです。
]

#zu("4.1", fig41, [電流 $I$ が流れる抵抗のある導線。導線の中と表面のすぐ外には、導線にそった電場（青）があり、磁場（緑）は導線を囲む。ポインティングベクトル（赤）は、まわりの空間から導線の側面に向かう。])

#readeq[
  - #strong[意味]：抵抗で熱になるエネルギーは、導線の中を電流と一緒に流れてくるのではなく、まわりの空間から側面を通って入ってきます。
  - #strong[確かめ]：導線の中（$s < a$）では、磁場は $mu_0 I s \/ (2 pi a^2)$ なので、$bold(S)$ は軸へ向かう向きに $V I s \/ (2 pi a^2 ell)$ です。軸からの距離 $s$ の向きの成分 $S_s = -V I s \/ (2 pi a^2 ell)$ の発散は、軸対称な場の発散の式（第15巻第6節）から
    $ op("div") bold(S) = 1 / s (upright(d)) / (upright(d) s) (s S_s) = -(V I) / (pi a^2 ell) $
    で、導線の中の $bold(J) dot bold(E) = (I \/ (pi a^2)) (V \/ ell)$ の符号を変えたものです。場が変わらない（$partial u \/ partial t = 0$）ので、定理が各点で成り立っています。
]

#example("read-8",title: [同軸ケーブルが運ぶエネルギー])[
  同軸ケーブルで電源から負荷へエネルギーを送ります（図4.2）。共通の軸から内側の導体の表面までの距離を $a$、外側の導体の内面までの距離を $b$ とし、あいだは真空とします（$0<a<b$）。

  内側の導体は長さあたり $+lambda$ の電荷をもち、外側の導体に対する電位差は
  $ V = lambda / (2 pi epsilon_0) ln b / a $
  です。電流 $I$ は内側の導体を負荷へ向かって流れ、外側の導体を通ってもどります。導体の抵抗は無視します。

  導体のあいだ（$a < s < b$）の電場は外向きに $lambda \/ (2 pi epsilon_0 s)$、磁場は内側の導体を囲む向きに $mu_0 I \/ (2 pi s)$ です。外向きの向きと囲む向きの外積は、内側の導体の電流の向きなので、ポインティングベクトルはケーブルにそって負荷へ向かい、大きさは
  $ S = 1 / mu_0 times lambda / (2 pi epsilon_0 s) times (mu_0 I) / (2 pi s) = (lambda I) / (4 pi^2 epsilon_0 s^2) $
  です。ケーブルの断面のうち、導体のあいだの部分を単位時間に通るエネルギーは、半径 $s$、幅 $dif s$ の輪の面積 $2 pi s dif s$ を使って
  $ integral_a^b (lambda I) / (4 pi^2 epsilon_0 s^2) times 2 pi s dif s = (lambda I) / (2 pi epsilon_0) ln b / a = V I $
  で、電源が送り出す仕事率 $V I$ に一致します。導体の外側では電場も磁場も0なので、エネルギーは、2つの導体のあいだの空間だけを通って運ばれています。
]

#zu("4.2", fig42, [同軸ケーブルの断面。内側の導体は電荷が正で、電流は紙面の裏から表へ流れる。導体のあいだの電場（青）は外向き、磁場（緑）は内側の導体を囲み、ポインティングベクトル（赤）はケーブルにそって手前へ向かう。])

#step(4, [充電しているコンデンサー])[
  半径 $a$ の円い極板、間隔 $d$ の平行板コンデンサーを、電流 $I$ を一定に保って充電します。極板のあいだの電場は、正の極板から負の極板へ向かう向きに $E = Q \/ (epsilon_0 pi a^2)$ で、極板の縁（$s = a$）の磁場は、第2節から $mu_0 I \/ (2 pi a)$ で、変位電流（充電中は $bold(E)$ と同じ向き）を右ねじの向きに囲みます。

  そのため $bold(E) times bold(B)$ は軸へ向かう向きで、エネルギーは、すき間の縁から流れ込みます。その割合は、縁の側面の面積 $2 pi a d$ をかけて
  $ 1 / mu_0 times Q / (epsilon_0 pi a^2) times (mu_0 I) / (2 pi a) times 2 pi a d = (Q I d) / (epsilon_0 pi a^2) $
  です。いっぽう、極板のあいだの電場のエネルギーは
  $ U = epsilon_0 / 2 E^2 times pi a^2 d = (Q^2 d) / (2 epsilon_0 pi a^2) $
  で、$upright(d) Q \/ upright(d) t = I$ から
  $ (upright(d) U) / (upright(d) t) = (Q I d) / (epsilon_0 pi a^2) $
  です。磁場は、電流が一定なので時間によらず、磁場のエネルギーは変わりません。流れ込む割合と、たまる割合が一致しました。
]

#misread[
  「電池のエネルギーは、導線の中を電流と一緒に流れて電球に届く」は誤りです。ステップ3や同軸ケーブルの例のとおり、エネルギーは、導線のまわりの空間を通って流れ、負荷の側面から入ります。

  導線は、エネルギーの通り道を案内する役をしていて、導線のまわりの電場は、導線の表面にわずかにたまった電荷がつくっています。
]

#stuck[
  #qa(
    [静止した電荷を磁石のそばに置くと、$bold(E) times bold(B)$ が0でない場所ができます。何も変わっていないのに、エネルギーが流れているのですか。],
    [$bold(S)$ は0でなくても、場が変わらないので、電流のない場所では、ポインティングの定理から $op("div") bold(S) = 0$ です。電流のない場所を囲む閉じた面では、流れ込む量と流れ出る量が等しく、エネルギーはたまりも減りもしません。エネルギーは、ぐるぐる回る流れになっています。また、定理が決めるのは $op("div") bold(S)$ と閉じた面を通る量だけで、$bold(S)$ に発散が0の場（ある場の回転）を足しても定理は成り立つので、閉じていない面を通る量に、いつも決まった意味があるわけではありません。この配置の $bold(E) times bold(B)$ を、次の節で見る運動量としてどう数えるかは、次の節の深追い注意で触れます。],
  )
]

#summary[ポインティングの定理は、場のエネルギーの連続の式です。\ エネルギーは $bold(S) = bold(E) times bold(B) \/ mu_0$ の向きに、導線のまわりの空間を流れます。]

#exercise("E4-0", [導線のどこで熱が出るか],kind:[例題])[
半径 $a$ の長い円柱状の導線に、一様な電流密度 $J bold(e)_z$ が流れています。中の電場は $E bold(e)_z$、磁場は $+z$ 側から見て反時計回りで、軸から距離 $s$ の点で $B_phi=mu_0 J s\/2$ です（$E,J>0$）。

場は時間によらず、磁気的な性質は真空と同じです。半径 $a\/2$、長さ $L$ の同軸の円柱に毎秒流れ込むエネルギーは、同じ長さの導線全体で発生する熱の何倍ですか。熱も1秒あたりで比べます。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  半径 0.50 mm、長さ 1.0 m、抵抗 $1.4 thin Omega$ のニクロム線に、一定の電流 2.0 A を流します。端の影響は無視し、$mu_0 approx 4 pi times 10^(-7)$~T·m/A とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　導線の表面のすぐ外の、導線にそった電場の成分と、磁場の大きさを求めなさい。],
    [(2)　表面でのポインティングベクトルの、表面に垂直な成分の大きさと向きを求め、側面全体から単位時間に流れ込むエネルギーが $I^2 R$ に等しいことを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  半径 $a$、長さあたりの巻き数 $n$ の長いソレノイドの電流 $I(t)>0$ をゆっくり増やします。磁場の向きを $+z$、$+z$ 側から見て反時計回りを円周方向の正とします。中の磁場は $B = mu_0 n I$、中の誘導電場の円周方向の成分は $E_phi = -(s \/ 2) upright(d) B \/ upright(d) t$ です（$s$ は軸からの距離）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$s = a$ のすぐ内側で、ポインティングベクトルの向きと大きさを求めなさい。],
    [(2)　長さ $ell$ の部分の側面から流れ込むエネルギーの割合が、中の磁場のエネルギー $(B^2 \/ (2 mu_0)) pi a^2 ell$ の増える割合に等しいことを示しなさい。],
    [(3)　電流を一定の割合で増やすとき、中では $bold(E)$ が時間によらず、電流もありません。ステップ2の書きかえをこの $bold(E)$ と $bold(B)$ でたどり、中の各点で $partial u \/ partial t + op("div") bold(S) = 0$ となることを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  同軸ケーブルの軸から内側の導体の表面までは $a=1.0$~mm、外側の導体の内面までは $b=3.5$~mm です。あいだは真空です。内側の導体の電位は外側より $V=1.0 times 10^2$~V 高く、内側を負荷に向かって流れる電流 $I=2.0$~A が外側を通って戻ります。軸からの距離を $s$ とします。$epsilon_0 approx 8.85 times 10^(-12)$~F/m とします。

  $ln 3.5 approx 1.25$ を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　内側の導体の長さあたりの電荷 $lambda$ を求めなさい。],
    [(2)　$s = 2.0$~mm の点のポインティングベクトルの大きさを求めなさい。],
    [(3)　ポインティングベクトルが最も大きいのはどこですか。そこでの値を、ケーブルの断面のうち導体のあいだの面積で、送る仕事率を割った値（平均）と比べなさい。],
  )
]

#deepdive[
  この定理は、1884年にポインティング（J. H. Poynting）が示しました。ポインティングは人の名前で、英語の pointing（向きを指す）とは関係ありませんが、エネルギーの流れる向きを指すベクトルなので、覚えやすい名前です。

  電磁波が運ぶエネルギーの強さは、第23巻第4節「エネルギーと運動量の輸送」で、この $bold(S)$ の時間平均として求めます。

  また、第31巻第9節「電磁場のラグランジアン」では、相対論の立場から、エネルギー密度 $u$、エネルギーの流れ $bold(S)$、次の節の運動量密度、運動量の流れを1つの組（エネルギー運動量テンソル）にまとめます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([仕事率 $bold(J) dot bold(E)$ から、マクスウェル方程式を使ってポインティングの定理を導ける], [ステップ1・2、定理、確認問題4.2(3)]),
  ([ポインティングベクトルの意味を説明し、閉じた面を通るエネルギーの出入りを計算できる], [定理、式を読む、手が止まりやすいところ、確認問題4.2]),
  ([導線、同軸ケーブル、コンデンサーで、エネルギーがまわりの空間を通って流れることを示せる], [ステップ3・4、図4.1・4.2、#study-ref("read-8")[解説例「同軸ケーブルが運ぶエネルギー」]、よくある誤解、確認問題4.1・4.3]),
)

#nextsec([第5節　電磁場の運動量])[
  電磁場がエネルギーをもって運ぶなら、運動量はどうでしょうか。次の節では、電荷が受ける力をマクスウェル方程式で書きかえ、電場と磁場が $epsilon_0 bold(E) times bold(B)$ の密度で運動量をもつことを示します。
]
]
