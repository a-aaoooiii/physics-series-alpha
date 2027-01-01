#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図13.1：本当に正則な写像 f(z) = z0' + a (z − z0) + b (z − z0)² で、2本の曲線と1歩を写した図。
// a = f'(z0) = 0.8 e^{i40°} なので、1歩は 40° 回って 0.8 倍になる。曲線の座標は z0 を原点にとった複素数 (実部, 虚部)。
#let fig131 = {
  let cmul(p, q) = (p.at(0) * q.at(0) - p.at(1) * q.at(1), p.at(0) * q.at(1) + p.at(1) * q.at(0))
  let cadd(p, q) = (p.at(0) + q.at(0), p.at(1) + q.at(1))
  let csc(k, p) = (k * p.at(0), k * p.at(1))
  let ang(p) = calc.atan2(p.at(0), p.at(1))
  let h1 = (1.5, 0.28)
  let h2 = (0.47, 1.4)
  // 曲線 γ(t) = t h + t² c は、t = 0 で z0 を通り、そこでの向きが h になる
  let g1(t) = cadd(csc(t, h1), csc(t * t, (-0.05, 0.2)))
  let g2(t) = cadd(csc(t, h2), csc(t * t, (0.2, -0.04)))
  let a = (0.8 * calc.cos(40deg), 0.8 * calc.sin(40deg))
  let f(p) = cadd(cmul(a, p), csc(0.12, cmul(p, p)))
  let st = (paint: c.sub, thickness: 0.7pt)
  let pa = cetz.canvas(length: 1.15cm, {
    import cetz.draw: *
    curve(g1, -0.55, 1.45, n: 60, stroke: st)
    curve(g2, -0.5, 1.4, n: 60, stroke: st)
    arr((0, 0), h1, color: c.blue, w: 1.3pt, s: 0.6)
    arr((0, 0), h2, color: c.orange, w: 1.3pt, s: 0.6)
    arc((0, 0), start: ang(h1), stop: ang(h2), radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
    content((0.42, 0.42), anchor: "south-west", lab(size: 8pt)[$alpha$])
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((0.1, -0.1), anchor: "north-west", lab(size: 8pt)[$z_0$])
    content((h1.at(0) + 0.08, h1.at(1) - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$h_1$])
    content((h2.at(0) - 0.1, h2.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[$h_2$])
    rect((-0.9, -0.75), (2.4, 2.2), stroke: none)
  })
  let pb = cetz.canvas(length: 1.15cm, {
    import cetz.draw: *
    let fa = cmul(a, h1)
    let fb = cmul(a, h2)
    curve(t => f(g1(t)), -0.55, 1.45, n: 60, stroke: st)
    curve(t => f(g2(t)), -0.5, 1.4, n: 60, stroke: st)
    arr((0, 0), fa, color: c.blue, w: 1.3pt, s: 0.6)
    arr((0, 0), fb, color: c.orange, w: 1.3pt, s: 0.6)
    arc((0, 0), start: ang(fa), stop: ang(fb), radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
    content((0.02, 0.5), anchor: "south-west", lab(size: 8pt)[$alpha$])
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((0.24, -0.06), anchor: "north-west", lab(size: 8pt)[$f(z_0)$])
    content((fa.at(0) + 0.08, fa.at(1) - 0.04), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$f'(z_0) h_1$])
    content((fb.at(0) - 0.1, fb.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[$f'(z_0) h_2$])
    rect((-1.7, -0.75), (1.9, 2.2), stroke: none)
  })
  grid(columns: 2, column-gutter: 10mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    text(size: 9pt)[(a) $z_0$ で交わる2本の曲線（灰色）と1歩], text(size: 9pt)[(b) 写したあと（回って縮むが、角 $alpha$ は同じ）])
}

#let fig132 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  line((0, 0), (2.3, 0), stroke: (paint: c.ink, thickness: 2.4pt))
  line((0, 0), (0, 2.3), stroke: (paint: c.ink, thickness: 2.4pt))
  for k in (0.25, 0.7, 1.3, 2.0) {
    let t0 = k / 2.2
    curve(t => (t, k / t), t0, 2.2, n: 60, stroke: (paint: c.blue, thickness: 1pt))
  }
  // 流れの向き（上から入り、右へ出る）
  arr((0.355, 1.97), (0.43, 1.63), color: c.blue, w: 1pt, s: 0.5)
  arr((1.55, 0.452), (1.9, 0.368), color: c.blue, w: 1pt, s: 0.5)
  content((2.35, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 2.35), anchor: "south", lab(size: 8pt)[$y$])
  content((1.15, 2.1), anchor: "west", lab(size: 8pt, fill: c.blue)[流線（$x y$ が一定）])
})

// 図13.3：(a) w 平面の等ポテンシャル線 Re w = c（縦線）と電気力線 Im w = d（横線）。
// (b) z = w² で戻した放物線。静電ポテンシャル V = −A Re w が等しい刻みになるよう、c を 0.4 おきにとる。
#let fig133 = {
  let sv = (paint: c.blue, thickness: 1pt)
  let se = (paint: c.orange, thickness: 1pt, dash: "dashed")
  let ks = (0.4, 0.8, 1.2)
  let ax = (paint: c.sub, thickness: 0.5pt)
  let pa = cetz.canvas(length: 1.25cm, {
    import cetz.draw: *
    line((-0.35, 0), (1.75, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.8, 0), anchor: "west", text(size: 8pt, fill: c.sub)[$u$])
    for cc in ks { line((cc, -1.45), (cc, 1.45), stroke: sv) }
    for d in ks {
      for sg in (1, -1) {
        line((0, sg * d), (1.6, sg * d), stroke: se)
        arr((0.95, sg * d), (1.08, sg * d), color: c.orange, w: 1pt, s: 0.5)
      }
    }
    line((0, -1.6), (0, 1.6), stroke: (paint: c.ink, thickness: 2.6pt))
    content((0, 1.65), anchor: "south", text(size: 8pt, fill: c.sub)[$v$])
    content((-0.12, -1.25), anchor: "east", lab(size: 8pt)[導体])
  })
  let pb = cetz.canvas(length: 1.25cm, {
    import cetz.draw: *
    line((0, 0), (1.95, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -2.1), (0, 2.15), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.0, 0), anchor: "west", text(size: 8pt, fill: c.sub)[$x$])
    content((0, 2.2), anchor: "south", text(size: 8pt, fill: c.sub)[$y$])
    // 図の範囲：−2.2 ≤ x ≤ 1.8、−2 ≤ y ≤ 2
    for cc in ks {
      let m = calc.min(2.0 / (2 * cc), calc.sqrt(cc * cc + 2.2))
      curve(t => (cc * cc - t * t, 2 * cc * t), -m, m, n: 80, stroke: sv)
    }
    for d in ks {
      for sg in (1, -1) {
        let dd = sg * d
        let m = calc.min(2.0 / (2 * d), calc.sqrt(1.8 + d * d))
        curve(s => (s * s - dd * dd, 2 * s * dd), 0, m, n: 60, stroke: se)
        // 電場の向き（板から離れる向き = s が大きくなる向き）の矢印
        let s0 = 0.5 * m
        let p0 = (s0 * s0 - dd * dd, 2 * s0 * dd)
        let tn = calc.sqrt(s0 * s0 + dd * dd)
        arr(p0, (p0.at(0) + 0.13 * s0 / tn, p0.at(1) + 0.13 * dd / tn), color: c.orange, w: 1pt, s: 0.5)
      }
    }
    line((-2.2, 0), (0, 0), stroke: (paint: c.ink, thickness: 2.6pt))
    circle((0, 0), radius: 0.05, fill: c.red, stroke: none)
    content((-1.94, -0.14), anchor: "north", lab(size: 8pt)[導体の板])
    content((0.24, -0.04), anchor: "north-west", lab(size: 8pt, fill: c.red)[縁])
  })
  grid(columns: 2, column-gutter: 12mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    text(size: 9pt)[(a) $w$ 平面（導体は虚軸）], text(size: 9pt)[(b) $z$ 平面（$z = w^2$ で戻した場）])
}

#opener(no: 13, title: [等角写像], subtitle: [平面の場を写して解く])

#goals(time: [70〜90分],
  [正則な写像が、$f' != 0$ の点で、交わる角（とその向き）を保つことを説明できる],
  [正則な写像で写しても調和関数が調和関数のままであることを使い、形の複雑な領域の流れや電場を、簡単な領域の問題に写して求められる],
  [角 $pi \/ n$ の隅の流れ $U z^n$ と、板の縁の近くの電場（$1 \/ sqrt(r)$ で強くなる）を求められる],
)

#prereq[第2節「写像としての複素関数」、第3節「正則関数」、第4節「複素ポテンシャル」、第5節「対数関数の主値」、第17巻第9節「ラプラス方程式」（5つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

平面の場の問題は、ラプラス方程式を、境界の条件のもとで解く問題です。境界の条件とは、「流れが壁に沿う」「導体の上で静電ポテンシャル（高校の言葉では電位）が一定」のように、境界の上で場が満たす条件のことです。

境界がまっすぐな線なら簡単ですが、かどのある壁や、薄い板の縁のまわりになると、直接解くのは大変です。

第4節で、湧き出しも渦もない平面の場は、正則関数（複素ポテンシャル）1つで書けることを見ました。

そして第2節では、正則関数を「平面を平面へ写すはたらき」として描きました。この2つを組み合わせると、複雑な形の領域を簡単な形の領域へ#strong[写して]、そこで場の問題を解けます。この節が、この巻の最後の道具です。

#recall(src: [第2節〜第5節・第17巻第9節])[
  - $f$ が $z_0$ で微分可能なら、$f(z_0 + h) approx f(z_0) + f'(z_0) h$。$z_0$ のすぐそばでは、$f$ は「角 $arg f'(z_0)$ だけ回して、$|f'(z_0)|$ 倍する」写像です。
  - $z^2$ は偏角を2倍にします。$sqrt(z)$ や、$a$ が整数でない $z^a = upright(e)^(a log z)$ は多価関数です。偏角を $-pi < theta <= pi$ から選んだもの（偏角の主値 $op("Arg") z$）で値を1つに決めたものを、主値と呼びました。$op("Log") z$ は負の実軸と原点を除いて正則で、$(op("Log") z)' = 1 \/ z$ です。
  - 複素ポテンシャル $Phi = phi + upright(i) psi$：場は $F_x - upright(i) F_y = upright(d) Phi \/ upright(d) z$、$psi$ の等高線が流線です。静電場では静電ポテンシャルが $V = op("Re") Phi$、$E_x - upright(i) E_y = -upright(d) Phi \/ upright(d) z$ です。
  - 正則関数の実部と虚部は、平面のラプラス方程式 $nabla^2 u = 0$ を満たす調和関数です。正則関数を合成した $g(f(z))$ も正則です。
]

#part[交わる角を保つ]

点 $z_0$ で交わる2本の曲線を考え、$z_0$ から曲線に沿って少し進んだ1歩を $h_1$、$h_2$ とします（図13.1(a)）。

2本のなす角 $alpha$ は、$h_2$ の偏角から $h_1$ の偏角を引いたもので、符号がつきます。$h_1$ から $h_2$ へ反時計回りに回るなら正、時計回りなら負です。

写したあとの1歩は $f(z_0 + h) - f(z_0)$ で、思い出そうの1次の近似から、およそ $f'(z_0) h_1$ と $f'(z_0) h_2$ です（ずれは、1歩の長さで割っても0に近づくほど小さい量です）。

$f'(z_0) != 0$ なら、2本とも同じ複素数 $f'(z_0)$ をかけられるので、偏角はどちらも同じだけ変わり、差の $alpha$ は変わりません。長さも同じ割合で変わります。

1歩の長さを0に近づけると、ずれの大きさを1歩の長さで割った値も0に近づきます。したがって、像の接線がなす角も $alpha$ です。

$alpha$ は符号ごと変わらないので、角の大きさだけでなく、$h_1$ から $h_2$ へ回る向きも保たれます。第3節の $overline(z)$ は、角の大きさは保ちますが、図3.2(c)のように図形を裏返すので、回る向きが逆になります。

#zu("13.1", fig131, [$f'(z_0) != 0$ なら、正則な写像は2本の接線を同じ角だけ回します。交角 $alpha$ も、$h_1$ から $h_2$ へ回る向きも変わりません。矢印は長めに描いています。])

#definition(title: [定義　等角写像])[
  点 $z_0$ で交わる曲線のなす角を、大きさも向きもそのまま保つとき、写像は $z_0$ で#strong[等角]であるといいます。

  領域のすべての点で等角な写像を、#strong[等角写像]（conformal map）と呼びます。

  正則な関数 $f$ は、$f'(z_0) != 0$ の点 $z_0$ で等角です。
]

$f'(z_0) = 0$ の点では、写した1歩が1次の近似では0になって偏角が決まらず、角は保たれません。$z^2$ の原点では、偏角が2倍になるので、原点で交わる角も2倍になります。

第2節の図2.1で、原点以外では格子が直角に交わったまま写っていたのは、$z^2$ が原点以外の点で等角だからです。

#part[調和関数を写して解く]

$w$ 平面で正則な複素ポテンシャル $Phi(w)$ と、$z$ 平面から $w$ 平面への正則な写像 $w = f(z)$ があれば、合成した $Phi(f(z))$ は $z$ について正則です。だから、その実部と虚部は、$z$ 平面でも調和関数です。#strong[正則な写像で写しても、ラプラス方程式の解は解のままです。]

流れ関数や電位が境界で一定という条件も写ります。$w$ 平面で、ある直線が流線（$psi$ が一定）なら、その直線へ写される $z$ 平面の曲線の上でも、$psi = op("Im") Phi(f(z))$ は同じ一定の値です。

だから、その曲線も流線になります。導体の上で静電ポテンシャルが一定、という条件も同じです。

#theorem(title: [定理　等角写像で平面の場の問題を解く手順])[
  + 求めたい領域 $D$（$z$ 平面）を、答えのわかっている簡単な領域（上半分の平面など）へ、重ならずに（1対1に）写す正則な写像 $w = f(z)$ を見つけます。
  + 境界での値と遠くでの条件を写した先で表し、その条件を満たす複素ポテンシャル $Phi(w)$ を求めます。
  + もとの領域 $D$ で $Phi(f(z))$ を使います。速度や電場を求めるときは、連鎖律で $Phi'(f(z))$ に $f'(z)$ をかけます。
]

境界の条件だけでは、答えは1つに決まりません。たとえば $w = u + upright(i) v$ と書くと、$U w^2$ の流れ関数 $op("Im")(U w^2) = 2 U u v$ も、実軸（$v = 0$）の上で0です。

境界で値を決めると解が1つに決まることは第17巻第9節で見ましたが、どこまでも広がった領域では、遠くでどう流れているか（どんな電場がかかっているか）まで決めて、はじめて答えが1つに決まります。

#part[例1：隅の流れ]

$w$ 平面の上半分で、実軸に沿った一様な流れ $Phi = U w$（$U > 0$）を考えます。流れ関数は $psi = U op("Im") w$ で、実軸の上で0なので、実軸は流線、つまり流れが横切らない壁です。

$z^2$ は、第1象限（$0 <= arg z <= pi \/ 2$）を上半分の平面へ、重ならずに写します。隅の点（原点）では $(z^2)' = 0$ なので、前の部分で見たとおり角は保たれず、直角が2倍の $pi$ に開いて、2つの壁が1本の実軸になります。

隅の中では $(z^2)' = 2 z != 0$ なので、角は保たれます。そこで $w = z^2$ を入れると
$ Phi(z) = U z^2 $
が、直角の隅（正の $x$ 軸と正の $y$ 軸が壁）の中の流れです。確かめます。

- 流れ関数は $psi = op("Im")(U z^2) = 2 U x y$ で、2つの壁（$x = 0$ と $y = 0$）の上で0です。壁は流線です。
- 流線（$psi$ が一定の線）は、$x y$ が一定の双曲線です（図13.2）。
- 速度は $F_x - upright(i) F_y = 2 U z = 2 U (x + upright(i) y)$ から $bold(F) = 2 U (x, -y)$ です。流れは、上から $y$ 軸の壁に沿って降りてきて、隅で向きを変え、$x$ 軸の壁に沿って出ていきます。速さ $2 U |z|$ は、隅で0になります。

この場は、第15巻第1節の確認問題1.1で、流線が双曲線になることを確かめた場 $(x, -y, 0)$ の $2 U$ 倍で、向きも同じです。

確認問題1.2の $f = x^2 - y^2$ は、ここでのポテンシャル $phi = op("Re")(U z^2) = U (x^2 - y^2)$ を $U$ で割ったものです。そこでは双曲線を計算で確かめただけでしたが、今は「上半分の一様な流れを $z^2$ で写したもの」として見ることで、流線が隅に沿って曲がる理由までわかります。

#zu("13.2", fig132, [直角の隅を流れる $Phi=U z^2$ の流線です。太線は壁です。流れは上から入り、隅で向きを変えて右へ進みます。])

同じように、角 $pi \/ n$ の隅（$0 <= arg z <= pi \/ n$）の流れを作ります。隅の中の点を $z = r upright(e)^(upright(i) theta)$（$r = |z|$、$0 <= theta <= pi \/ n$）と書きます。$n$ が整数でないとき $z^n$ は多価なので、この範囲の $theta$ で $z^n = r^n upright(e)^(upright(i) n theta)$ と値を1つに決めます（$n >= 1$ なら、この $theta$ は偏角の主値です）。

隅の角 $pi \/ n$ は、平面を1周する $2 pi$（板の縁）までなので、$n >= 1 \/ 2$ です。

$w = z^n$ は偏角を $n$ 倍にするので、この隅を上半分の平面へ重ならずに写します。隅の点では、$n != 1$ なら $(z^n)'$ が0か無限大になるので、角は保たれず、角 $pi \/ n$ が $pi$ に開きます。隅の流れは $Phi = U z^n$ です。

速さを求めるため、$z^n$ を微分します。$L = ln r + upright(i) theta$ とおくと、$z^n = upright(e)^(n L)$ です。$upright(e)^L = z$ なので $L$ は $log z$ の値の1つで、第5節で $op("Log") z$ を微分したのと同じ計算で、$L$ の導関数は $1 \/ z$ です。連鎖律から
$ (z^n)' = n upright(e)^(n L) dot 1/z = n z^(n - 1) $
です（$z^(n - 1)$ も同じ $theta$ で値を決めます）。$n$ が整数でなくても同じ形で、確認問題13.2で見るように、速さは $|dif Phi \/ upright(d) z| = n U r^(n - 1)$ です。

#readeq[
  - #strong[意味]：隅の角が $pi$ より小さい（$n > 1$）と、隅で流れが止まります。角が $pi$ より大きい出っ張ったかど（$1 \/ 2 <= n < 1$）では、かどを回りこむ流れが、かどで無限に速くなります。
  - #strong[符号]：$U > 0$ なら、$psi = U r^n sin(n theta)$ は隅の中（$0 < theta < pi \/ n$）で正です。
  - #strong[単位]：$U$ の単位は、$Phi$ の単位 $upright(m)^2 slash upright(s)$ を $z^n$ の単位 $upright(m)^n$ で割った $upright(m)^(2 - n) slash upright(s)$ で、$n$ によって変わります。$U$ は流れの強さを表す係数で、遠くの速さそのものではありません。速さ $n U r^(n - 1)$ の単位は、どの $n$ でも m/s です。
  - #strong[確かめ]：$n = 1$（角 $pi$、まっすぐな壁）なら、$Phi = U z$ で、一様な流れに戻ります。
]

#part[例2：板の縁の電場]

薄い導体の板が、負の実軸の上に置かれているとします（板は紙面に垂直な方向に無限に長く、断面が半直線です）。

板の静電ポテンシャルを0とします。板のまわりの領域は、負の実軸を除いた平面、つまり $-pi < arg z < pi$ です。

$w = sqrt(z)$ は主値の平方根です。$z = r upright(e)^(upright(i) theta)$（$-pi < theta < pi$）と書くと $sqrt(z) = sqrt(r) thin upright(e)^(upright(i) theta \/ 2)$ で、絶対値の平方根をとり、偏角を半分にします。

だから $w = sqrt(z)$ は、この領域を右半分の平面（$-pi \/ 2 < arg w < pi \/ 2$）へ重ならずに写します。板の上側（$theta -> pi$）は正の虚軸へ、下側（$theta -> -pi$）は負の虚軸へ写ります。

$w$ 平面（$w = u + upright(i) v$）では、虚軸に置いた導体（静電ポテンシャル0）の右側（$u > 0$）に一様な電場がある状態は、$A$ を正の実数として $Phi = -A w$ で書けます。

静電ポテンシャル $V = -A u$ は虚軸で0です。電場の成分を $(E_u, E_v)$ とすると、$E_u - upright(i) E_v = -upright(d) Phi \/ upright(d) w = A$ なので、電場は $(A, 0)$ で、導体から離れる向きに一様です。

$w = sqrt(z)$ を入れます。$sqrt(z)$ の実部は $sqrt(r) cos(theta \/ 2)$ なので
$ Phi(z) = -A sqrt(z), quad V = -A op("Re") sqrt(z) = -A sqrt(r) cos(theta/2) $
です。板の上（$theta -> plus.minus pi$）では $cos(plus.minus pi \/ 2) = 0$ なので、$V = 0$ になっています。

電場を求めるため、$sqrt(z)$ を微分します。第5節で $op("Log") z$ を微分したときと同じく、逆の関数から求めます。

$z = w^2$ なので $dif z \/ upright(d) w = 2 w$ で、その逆数の $1 \/ (2 w) = 1 \/ (2 sqrt(z))$ が $sqrt(z)$ の導関数です。だから電場は
$ E_x - upright(i) E_y = -(dif Phi)/(dif z) = A/(2 sqrt(z)), quad |bold(E)| = A/(2 sqrt(r)) $
です。#strong[板の縁に近づくほど、電場は $1 \/ sqrt(r)$ で強くなります]。とがった縁や先端のまわりで電場が強くなる（避雷針の先や、高電圧の電極の縁で放電が起きやすい）のも、同じしくみです。

ただし、3次元の先端では、強まり方（$r$ の何乗か）は先端の形で変わります。

#readeq[
  - #strong[意味]：電場の強さは、板の縁からの距離 $r$ だけで決まり、縁に近づくほど $1 \/ sqrt(r)$ で強くなります。
  - #strong[符号]：$V = -A sqrt(r) cos(theta \/ 2)$ は、板の上で0、まわりでは負です。電場は $V$ が下がる向き、つまり板から離れる向きで、板のすぐ上では上向き、すぐ下では下向きです（確認問題13.3(1)で、式から確かめます）。
  - #strong[単位]：$Phi$ の単位は $upright(V)$、$sqrt(z)$ の単位は $upright(m)^(1 \/ 2)$ なので、$A$ の単位は $upright(V) slash upright(m)^(1 \/ 2)$ です。$|bold(E)| = A \/ (2 sqrt(r))$ の単位は $upright(V) slash upright(m)$ で、電場の単位になります。$w$ 平面の「一様な電場」$A$ は計算のための量で、本当の電場ではありません。
  - #strong[確かめ]：縁の正面の正の実軸（$theta = 0$、$r = x$）では $V = -A sqrt(x)$ で、$x$ で微分すると $-upright(d) V \/ upright(d) x = A \/ (2 sqrt(x))$ です。式の $|bold(E)|$ と一致し、向きも $+x$（縁から離れる向き）です。
]

$w$ 平面では、等ポテンシャル線（$op("Re") w$ が一定）は虚軸に平行な縦線、電気力線（$op("Im") w$ が一定）は実軸に平行な横線です。

$z = w^2$ で $z$ 平面に戻すと、第2節の図2.1と同じように、縦線は左に開いた放物線、横線は右に開いた放物線になります（図13.3）。

#zu("13.3", fig133, [太線は静電ポテンシャル0の導体の板です。実線は静電ポテンシャルが等間隔の等ポテンシャル線、破線は電気力線です。(a) の縦線と横線を $z=w^2$ で写すと、(b) のように板の縁を焦点とする放物線になります。])

#misread[
  「導体の板の上では静電ポテンシャルが一定なので、板のまわりの電場もどこでも同じ強さ」は誤りです。

  静電ポテンシャルが一定でも、等ポテンシャル線のこみ具合は場所によって違います。図13.3(b)では、縁の近くで等ポテンシャル線が集まっていて、そこで電場が強くなっています。電場の強さは、境界の形で大きく変わるのです。
]

#summary[正則な写像は $f' != 0$ の点で角を保ち、ラプラス方程式の解を解のまま写します。\ 形の複雑な領域の場は、簡単な領域へ写して解き、答えを戻して求めます。]

#part[確認問題]

#exercise("s13.1", [13.1])[
  $f(z) = z^2$ について答えてください。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $z_0 = 1 + upright(i)$ で直角に交わる2本の直線 $x = 1$ と $y = 1$ の、点 $z_0$ での1歩を $h_1 = upright(i) epsilon$、$h_2 = epsilon$ とします（$epsilon$ は小さな正の数）。写したあとの1歩 $f'(z_0) h_1$、$f'(z_0) h_2$ を求め、像でも直角に交わり、$h_1$ から $h_2$ へ回る向きも同じであることを確かめてください。],
    [(2)　原点で角 $pi \/ 4$ をなす2本の半直線 $arg z = 0$ と $arg z = pi \/ 4$ の像を答え、像のなす角が2倍になることを確かめてください。],
  )
]

#exercise("s13.2", [13.2])[
  $n >= 1 \/ 2$ として、隅 $0 <= arg z <= pi \/ n$ の中の流れ $Phi = U z^n$（$U > 0$）を考えます。$z = r upright(e)^(upright(i) theta)$（$0 <= theta <= pi \/ n$）として、$z^n = r^n upright(e)^(upright(i) n theta)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　流れ関数 $psi$ を求め、2つの壁 $theta = 0$ と $theta = pi \/ n$ が流線であることを確かめてください。],
    [(2)　速さが $n U r^(n - 1)$ であることを示し、$n = 3$（角 $60 degree$）と $n = 1 \/ 2$（角 $360 degree$、正の実軸の上の板の縁を回る流れ）で、隅に近づいたときの速さがどうなるかを答えてください。],
  )
]

#exercise("s13.3", [13.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　負の実軸に沿う導体の板の縁を原点とします。$z=r upright(e)^(upright(i) theta)$、$r>0$、$-pi<theta<pi$ とし、平方根には主値を使います。$A>0$ として、電場 $E_x - upright(i) E_y = A \/ (2 sqrt(z))$ について、板のすぐ上（$theta -> pi$）とすぐ下（$theta -> -pi$）で $E_x$ と $E_y$ を求め、電場が板に垂直で、板から離れる向きであることを確かめてください。また、縁からの距離 $r$ が $1 \/ 4$ になると、電場の強さは何倍になりますか。],
    [(2)　静電ポテンシャルが0の導体の板が2枚、正の $x$ 軸と正の $y$ 軸に沿って置かれ、直角の隅を作っています。$w = z^2$ で隅の中（第1象限）を上半分の平面へ写し、$w$ 平面では、実軸の導体の上に一様な電場がある $Phi = upright(i) A w$（$A$ は正の実数）を使います。$z$ 平面の $Phi$ と静電ポテンシャル $V$ を求め、2枚の板の上で $V = 0$ となることを確かめてください。また、電場の強さを求め、隅に近づくとどうなるかを、(1) の板の縁と比べて答えてください。],
  )
]

#deepdive[
  円柱のまわりの流れ（第4節の確認問題4.2）に第4節の渦を足し、ジューコフスキーの変換という等角写像で写すと、翼の断面のまわりを循環をもって回る流れが作れ、揚力が計算できます（第59巻第6節「ポテンシャル流」）。

  また、現実の流体では、板の縁（確認問題13.2の $n = 1 \/ 2$）で速さは無限大にならず、流体の中の摩擦（粘性）がはたらいて、縁から渦がはがれていきます（第59巻第7節「ナビエ-ストークス方程式」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([正則な写像が $f' != 0$ の点で角とその向きを保つ理由を説明できる], [交わる角を保つ、図13.1、確認問題13.1]),
  ([写しても調和関数のままであることを使い、簡単な領域の答えを写して、平面の場を求められる], [調和関数を写して解く、確認問題13.3(2)]),
  ([角 $pi \/ n$ の隅の流れを書き、隅の近くの速さを求められる], [例1、確認問題13.2]),
  ([板の縁の近くの電場が $1 \/ sqrt(r)$ で強くなることを導ける], [例2、確認問題13.3(1)]),
)

#nextsec([第26巻　偏微分方程式Ⅰ])[
  正則関数で場を表す方法は、平面の場にしか使えません。次の巻では、熱の拡散や、長方形・円・球の形に合わせたラプラス方程式を、変数分離（第11巻第6節）で解きます。

  球座標で現れるルジャンドル多項式の級数の収束は、第5節・第8節の「最も近い特異点」で決まります。
]
]
