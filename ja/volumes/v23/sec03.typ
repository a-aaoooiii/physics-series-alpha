#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：z の側から見た（波が向かってくる側から見た）電場の先端の描く形。x は右、y は上。
// (a) 直線偏光（a = b、δ = 0）、(b) 円偏光（a = b、δ = π/2、x から y へ回る）、(c) 楕円偏光（a = 1、b = 0.6、δ = π/3）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.95
  let panel(ox, title, a, b, dl, kind) = {
    let ax = (paint: c.sub, thickness: 0.5pt)
    line((ox - 1.25, 0), (ox + 1.3, 0), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.25), (ox, 1.3), stroke: ax, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    if kind == "line" {
      line((ox - a * r, -b * r), (ox + a * r, b * r), stroke: (paint: c.blue, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
    } else {
      curve(t => (ox + a * r * calc.cos(t), b * r * calc.cos(t - dl)), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.0pt))
      // 回る向き（t = 2.6 付近の接線の向きに矢じり）
      let t0 = 2.6
      let p0 = (ox + a * r * calc.cos(t0), b * r * calc.cos(t0 - dl))
      let p1 = (ox + a * r * calc.cos(t0 + 0.12), b * r * calc.cos(t0 + 0.12 - dl))
      line(p0, p1, stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
      // ある時刻（ωt = 1）の電場
      let ex = a * r * calc.cos(1.0)
      let ey = b * r * calc.cos(1.0 - dl)
      let el = calc.sqrt(ex * ex + ey * ey)
      line((ox, 0), (ox + ex, ey), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
      content((ox + ex * (1 + 0.2 / el), ey * (1 + 0.2 / el)), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
    }
    content((ox, -1.45), anchor: "north", lab(size: 8pt)[#title])
  }
  panel(0, [(a)　直線偏光], 1, 1, 0, "line")
  panel(3.6, [(b)　円偏光], 1, 1, calc.pi / 2, "ellipse")
  panel(7.2, [(c)　楕円偏光], 1, 0.6, calc.pi / 3, "ellipse")
})

#opener(no: 3, title: [偏光], subtitle: [電場の振動の向きが、時間とともにどう変わるか])

#goals(time: [80〜100分],
  [$z$ の向きに進む平面電磁波の電場の2つの成分の振幅と位相の差から、電場の先端が描く形（直線・円・楕円）と回る向きを決められる（#strong[偏光]）],
  [複素振幅のベクトルで偏光を表し、#strong[円偏光]の回る向きを、進む向きとの関係で言える],
  [直線偏光を2つの円偏光の和に、円偏光を2つの直線偏光の和に分け、偏光板を通った電場を求められる],
)

#prereq[第2節（平面電磁波、横波）、第3巻第7節（複素表示）、第2巻第7節（オイラーの公式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、電磁波は横波で、電場は進む向きに垂直な面の中で振動することを見ました。その面の中には、振動の向きがいろいろあります。

電場が決まった向きに往復するか、向きを変えながら回るかで、光のふるまいが変わります。

偏光サングラス、液晶の画面、立体映画の眼鏡は、どれもこの違いを利用しています。この節では、電場の振動のようすを、2つの成分の振幅と位相の差で調べます。

#recall(src: [第2節、第3巻第7節、第2巻第7節])[
  - 平面電磁波（第2節）：$z$ の向きに進む平面電磁波の電場は $x$ 成分と $y$ 成分だけをもち、磁場は $bold(B) = bold(e)_z times bold(E) \/ c$ で決まります。
  - 複素表示（第3巻第7節）：角振動数 $omega$ の振動 $a cos(omega t - phi)$ を、複素振幅 $A = a ee^(ii phi)$ を使って $op("Re")[A ee^(-ii omega t)]$ と表します。$abs(A) = a$ が振幅、$arg A = phi$ が位相の遅れです（偏角が大きいほど遅れています）。
  - オイラーの公式（第2巻第7節）：$ee^(ii theta) = cos theta + ii sin theta$ です。とくに $ee^(ii pi \/ 2) = ii$、$ee^(-ii pi \/ 2) = -ii$ です。
]

#part[電場の先端が描く形]

#step(1, [2つの成分])[
  $z$ の向きに進む平面電磁波の電場を、一般に
  $ E_x = a cos(k z - omega t), quad E_y = b cos(k z - omega t + delta) $
  と書きます。$a,b$ は各成分の振幅です。一方が0なら他方の軸に沿った直線偏光です。ここからステップ4までは $a,b>0$ とし、$x$ 成分に対する $y$ 成分の位相の遅れを $delta$ とします。

  どちらの成分も同じ $k$、$omega$ で、第2節の定理を満たします。

  $z=0$ に固定すると $E_x=a cos omega t$、$E_y=b cos(omega t-delta)$ です。$t=0$ に $E_x$ が最大になり、$t=delta \/ omega$ に $E_y$ が最大になります。$delta$ が負なら $E_y$ の山が先に来ます。電場の先端が描く図形を調べます。

  これを、波が向かってくる側（$+z$ の側）から見ます。$x$ を右、$y$ を上にとると、$z$ は手前を向きます。
]

#step(2, [直線偏光])[
  $delta = 0$ なら、$bold(E) = (a, b, 0) cos omega t$ です。先端は、原点を通り、向き $(a, b)$ の直線の上を往復します（図3.1(a)）。

  $x$ 軸となす角 $alpha$ は $tan alpha = b \/ a$ で決まります。$delta = pi$ なら $(a, -b, 0) cos omega t$ で、右下がりの直線の上を往復します。
]

#step(3, [円偏光])[
  $a = b$、$delta = pi \/ 2$ なら、$cos(omega t - pi \/ 2) = sin omega t$ なので
  $ bold(E) = a (cos omega t, sin omega t, 0) $
  です。大きさは一定の $a$ で、先端は半径 $a$ の円を、$x$ から $y$ へ向かう向き（$+z$ の側から見て反時計回り）に、角速度 $omega$ で回ります（図3.1(b)）。

  $x$ から $y$ へ回る向きに右ねじを回すと、ねじは $+z$、つまり進む向きに進みます。

  $delta = -pi \/ 2$ なら $bold(E) = a (cos omega t, -sin omega t, 0)$ で、逆向き（$+z$ の側から見て時計回り）に回ります。
]

#definition(title: [定義　偏光と円偏光])[
  平面電磁波の、ある場所での電場の先端が、時間とともに描く形と回る向きを、#strong[偏光]（polarization）と呼びます。

  先端が直線の上を往復するものを直線偏光（linear polarization）、円を描くものを#strong[円偏光]（circular polarization）、楕円を描くものを楕円偏光（elliptical polarization）と呼びます。

  円偏光と楕円偏光は、進む向きに右ねじが進む向きに回るか、その逆かで区別します。
]

#readeq[
  - #strong[意味]：偏光は、2つの成分の振幅の比 $b \/ a$ と、位相の差 $delta$ だけで決まります。
  - #strong[符号]：$sin delta > 0$ なら、先端は $x$ から $y$ へ向かう向き（進む向きに右ねじが進む向き）に回り、$sin delta < 0$ なら逆に回ります（ステップ4）。
  - #strong[単位]：$a$、$b$ は V/m、$delta$ は rad で、楕円の式の両辺は単位のない数です。
  - #strong[呼び名]：円偏光の「右回り」「左回り」は、光学と電波工学などで、見る側の約束が逆です。この本では名前を使わず、進む向きとの関係で言います。
  - #strong[確かめ]：$b = 0$ なら、$delta$ によらず $x$ の向きの直線偏光です。
]

#zu("3.1", fig31, [$+z$ の側（波が向かってくる側）から見た、ある場所での電場の先端の動き。(a) 直線偏光（$a = b$、$delta = 0$）。(b) 円偏光（$a = b$、$delta = pi \/ 2$）。$x$ から $y$ へ反時計回りに回る。(c) 楕円偏光（$b = 0.6 a$、$delta = pi \/ 3$）。])

#block(breakable:false)[
#step(4, [楕円偏光])[
  一般の $delta$ では、加法定理から
  $ E_y / b = cos omega t cos delta + sin omega t sin delta $
  です。$sin delta != 0$ のとき、$cos omega t = E_x \/ a$ と、$sin omega t = (E_y \/ b - (E_x \/ a) cos delta) \/ sin delta$ を $cos^2 omega t + sin^2 omega t = 1$ に入れると
  $ (E_x / a)^2 - 2 (E_x / a)(E_y / b) cos delta + (E_y / b)^2 = sin^2 delta $
  です。これは楕円の式で、先端は、横 $2 a$、縦 $2 b$ の長方形に内側から接する楕円を描きます（図3.1(c)）。

  回る向きは、$t = 0$ で先端が $(a, b cos delta)$ にあり、$y$ 成分の変わる割合が $b omega sin delta$ であることから、$sin delta > 0$ なら $x$ から $y$ へ向かう向きです。
]
]

#part[複素振幅で表す]

#step(5, [複素振幅のベクトル])[
  複素表示を成分ごとに使うと、$E_x = op("Re")[a ee^(ii (k z - omega t))]$、$E_y = op("Re")[b ee^(ii delta) ee^(ii (k z - omega t))]$ なので
  $ bold(E) = op("Re")[tilde(bold(E)) ee^(ii (k z - omega t))], quad tilde(bold(E)) = (a, thin b ee^(ii delta), thin 0) $
  と書けます。複素数を成分にもつベクトル $tilde(bold(E))$ を、複素振幅のベクトルと呼びます。偏光は、この $tilde(bold(E))$ で決まります。
  - 直線偏光：$tilde(bold(E))$ の成分がどちらも実数（全体に共通の複素数をかけてもよい）。例 $(1, 1, 0)$。
  - 円偏光：$tilde(bold(E)) prop (1, ii, 0)$ は $delta = pi \/ 2$ で、進む向きに右ねじが進む向きに回ります。$tilde(bold(E)) prop (1, -ii, 0)$ は逆に回ります。
]

#step(6, [直線偏光と円偏光は、互いの重ね合わせ])[
  複素振幅のベクトルは、ふつうのベクトルと同じように足せます。
  $ (1, 0, 0) = 1 / 2 (1, ii, 0) + 1 / 2 (1, -ii, 0), quad (1, ii, 0) = (1, 0, 0) + ii (0, 1, 0) $
  1つ目の式は、$x$ の向きの直線偏光が、逆向きに回る同じ大きさの2つの円偏光の和であることを表します。

  2つ目の式は、円偏光が、$x$ の向きと $y$ の向きの同じ大きさの直線偏光を、位相を $pi \/ 2$ ずらして足したものであることを表します（$ii = ee^(ii pi \/ 2)$）。
]

#part[偏光板]

#step(7, [偏光板は、軸にそった成分だけを通す])[
  $y$ の向きにのびる細い金属の線を、$x$ の向きに、波長よりずっと狭いすき間をあけて並べた網に、電磁波を当てます。

  電場の $y$ 成分は、線の中の電子を線にそって動かし、電流を流します。この電流が、$y$ 成分のエネルギーを吸収したり、はね返したりするので、網を通りぬけるのは $x$ 成分だけです。

  光の場合は、細長い分子を1方向にそろえた膜が同じはたらきをします。

  このように、電場のうち、ある向き $hat(bold(p))$（透過軸）にそった成分だけを通す板を、偏光板（polarizer）と呼びます。理想的な偏光板を通った電場は
  $ bold(E)_"通過" = (bold(E) dot hat(bold(p))) hat(bold(p)) $
  です。透過軸と角 $theta$ をなす直線偏光の振幅を $E_0$ とすると、軸に沿った成分の係数は $E_0 cos theta$、透過後の振幅はその絶対値です。
]

#step(8, [自然光])[
  太陽や電球の光は、たくさんの原子が、ばらばらに出した光の集まりです。電場の振動の向きは、ごく短い時間ごとに、でたらめに変わります。

  このような光を、自然光（偏光していない光、unpolarized light）と呼びます。自然光を偏光板に通すと、透過軸の向きの直線偏光が得られます。
]

#example("read-6",split:false,title: [円偏光を偏光板に通す])[
  円偏光 $tilde(bold(E)) = a (1, ii, 0)$ を、透過軸 $hat(bold(p)) = (cos theta, sin theta, 0)$ の偏光板に通します。通った電場の複素振幅は
  $ (tilde(bold(E)) dot hat(bold(p))) hat(bold(p)) = a (cos theta + ii sin theta) hat(bold(p)) = a ee^(ii theta) hat(bold(p)) $
  です。通った光は、透過軸の向きの直線偏光で、振幅は $a$ です。振幅は偏光板の向き $theta$ によらず、位相だけが $theta$ ずれます。

  偏光板を回しても、通る光の強さが変わらないことは、円偏光と自然光に共通の性質です。
]

#misread[
  「透過軸が直交する2枚の偏光板のあいだに、もう1枚の偏光板を入れても、光は通らない」は誤りです。

  1枚目を通った $x$ の向きの直線偏光（振幅 $E_0$）は、透過軸が $45 degree$ の2枚目を通ると、振幅 $E_0 cos 45 degree$ の $45 degree$ の向きの直線偏光になります。

  これは $y$ 成分をもつので、$y$ の向きの3枚目を通り、振幅は $E_0 cos^2 45 degree = E_0 \/ 2$ です。偏光板は、光を「通すか、止めるか」の2つに分けるのではなく、電場の成分を取り出します。
]

#stuck[
  #qa(
    [円偏光の電場の先端は、空間の中でらせんを描くと聞きました。回る向きは、ステップ3の向きと同じですか。],
    [逆になります。ステップ3は、場所を止めて時間とともに見た回り方です。時刻を $t = 0$ に止めて場所とともに見ると、$delta = pi \/ 2$ の円偏光は $bold(E) = a (cos k z, -sin k z, 0)$ で、$z$ が増えると $x$ から $-y$ へ向かって回ります。このらせんがそのまま $+z$ の向きへ進むので、止まった場所では、先に（$z$ の小さい側に）あった向きが次々にやってきて、$x$ から $y$ へ向かって回って見えます。],
  )
]

#summary[偏光は、2つの成分の振幅の比と位相の差で決まり、直線・円・楕円になります。\ 偏光板は、透過軸にそった成分 $(bold(E) dot hat(bold(p))) hat(bold(p))$ だけを通します。]

#exercise("E3-0", [回る電場を斜めの軸に映す],kind:[例題])[
真空を $+z$ 向きに進む波の電場は $op("Re")[tilde(bold(E)) ee^(ii (k z-omega t))]$ です。$k,omega>0$ で、複素振幅の成分は $(3,-4ii,0)$~V/m です。原点で電場の先端はどんな形を描き、$t=0$ の直後にどちらへ動きますか。

理想的な偏光板を置き、透過軸を $(bold(e)_x+bold(e)_y) \/ sqrt(2)$ にすると、通った電場の振幅はいくらですか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $+z$ 向きに進む次の平面電磁波の偏光を答えなさい。$E_0,k,omega>0$ とします。円偏光と楕円偏光では、場所を固定し、$+z$ 側から見た回転の向きも答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = E_0 (cos(k z - omega t), thin -cos(k z - omega t), thin 0)$],
    [(2)　$bold(E) = E_0 (sin(k z - omega t), thin cos(k z - omega t), thin 0)$],
    [(3)　$bold(E) = E_0 (cos(k z - omega t), thin 2 sin(k z - omega t), thin 0)$],
  )
]

#exercise("s3.2", [3.2])[
  $+z$ 向きに進み、$+x$ から $+y$ へ測った角が $alpha$ の直線偏光 $tilde(bold(E)) = E_0 (cos alpha, sin alpha, 0)$ について、時間因子を $ee^(-ii omega t)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$tilde(bold(E)) = (E_0 \/ 2)(ee^(-ii alpha)(1, ii, 0) + ee^(ii alpha)(1, -ii, 0))$ を示しなさい。],
    [(2)　(1) から、逆向きに回る2つの円偏光の位相の差を変えると、直線偏光の向きが変わることを説明しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  光が $+z$ 向きに進み、4分の1波長板（quarter-wave plate）を通ります。この透明な板は電場の $y$ 成分の位相だけを $pi \/ 2$ 進めます。時間因子は $ee^(-ii omega t)$、$E_0,a>0$ とし、振幅の減少は無視します。回転は場所を固定して $+z$ 側から見ます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x$ 軸と $45 degree$ の向きの直線偏光 $tilde(bold(E)) = (E_0 \/ sqrt(2))(1, 1, 0)$ を通すと、偏光はどうなりますか。回る向きも答えなさい。],
    [(2)　$-45 degree$ の向きの直線偏光 $tilde(bold(E)) = (E_0 \/ sqrt(2))(1, -1, 0)$ を通すと、どうなりますか。],
    [(3)　円偏光 $tilde(bold(E)) = a (1, ii, 0)$ を通すと、どうなりますか。],
    [(4)　(3) で通った光を、理想的な偏光板に通します。透過軸が $hat(bold(p)) = (cos theta, sin theta, 0)$ のとき、透過した電場の振幅はいくらですか。4分の1波長板を外し、(3) の円偏光を直接この偏光板に通した場合と比べなさい。],
  )
]

#deepdive[
  水面やガラスの面ではね返った光は、入射の角によって、一部または全部が直線偏光になります。偏光サングラスが水面のまぶしさを消せるのは、このためです。

  反射で偏光が生まれるしくみは、第24巻第3節「ブルースター角と全反射」で、境目での電場と磁場の条件から導きます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2つの成分の振幅と位相の差から、偏光の形と回る向きを決められる], [ステップ1〜4、定義、式を読む、図3.1、手が止まりやすいところ、確認問題3.1]),
  ([複素振幅のベクトルで偏光を表し、円偏光の回る向きを進む向きとの関係で言える], [ステップ5、式を読む（呼び名）、確認問題3.1・3.3]),
  ([直線偏光と円偏光を互いの重ね合わせに分け、偏光板を通った電場を求められる], [ステップ6〜8、#study-ref("read-6")[解説例「円偏光を偏光板に通す」]、よくある誤解、確認問題3.2・3.3]),
)

#nextsec([第4節　エネルギーと運動量の輸送])[
  電磁波は、エネルギーと運動量を運びます。次の節では、平面電磁波のポインティングベクトルと運動量の密度を求め、光の強さと、光が物体を押す力を計算します。偏光板を通った光の強さも、そこで求めます。
]
]
