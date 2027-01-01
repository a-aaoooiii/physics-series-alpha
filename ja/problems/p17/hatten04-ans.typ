#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：r0 = 1、β = 1 の道すじ。変数 s（ds = dt/r²）で θ'' = sinθ を追う。60° は r = 1/cos s、90° は r = 1、120° は r = 1/cosh s（どれも r² = 1 + 2cosθ0 t² から）
#let path(th0, rf, s1, n: 160) = {
  let h = s1 / n
  let (th, w) = (th0, 0.0)
  let pts = ()
  for i in range(n + 1) {
    let r = rf(i * h)
    pts.push((r * calc.sin(th), r * calc.cos(th)))
    // 2次の刻み（速度ベルレ法）
    let a = calc.sin(th)
    let th2 = th + h * w + h * h / 2 * a
    w = w + h / 2 * (a + calc.sin(th2))
    th = th2
  }
  pts
}
#let fig1a = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.45, 0), (2.5, 0), stroke: st)
  line((0, -1.5), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  let run(pts, col, dash, k) = {
    line(..pts, stroke: (paint: col, thickness: 1.2pt, dash: dash))
    line(pts.at(k - 2), pts.at(k + 2), stroke: (paint: col, thickness: 1.2pt), mark: (end: "stealth", fill: col, scale: 0.5))
    circle(pts.at(0), radius: 0.045, fill: col, stroke: none)
  }
  let p60 = path(calc.pi / 3, s => 1 / calc.cos(s), 1.17)
  let p90 = path(calc.pi / 2, s => 1.0, 3.70)
  let p120 = path(2 * calc.pi / 3, s => 1 / calc.cosh(s), 2.6)
  run(p60, c.orange, "solid", 110)
  run(p90, c.blue, "solid", 75)
  run(p120, c.red, "dashed", 60)
  arr((0, -0.14), (0, 0.2), color: c.green, w: 1.6pt)
  content((-0.07, 0.12), anchor: "east", lab(fill: c.green)[$bold(p)$])
  content((calc.sin(calc.pi / 3) - 0.02, 0.6), anchor: "south", lab(size: 8pt, fill: c.orange)[$60 degree$])
  content((1.05, 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$90 degree$])
  content((0.8, -0.42), anchor: "south-east", lab(size: 8pt, fill: c.red)[$120 degree$])
})
#let fig1b = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.3, 0), (1.3, 0), stroke: st)
  line((0, 0), (0, -1.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: 180deg, stop: 360deg, radius: 1, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  let ps = 50deg
  let b = (calc.sin(ps), -calc.cos(ps))
  line((0, 0), b, stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (1, 0), stroke: (paint: c.sub, thickness: 0.9pt))
  circle((1, 0), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
  circle(b, radius: 0.07, fill: c.blue, stroke: none)
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  arc((0, 0), start: -90deg, stop: -90deg + ps, radius: 0.35, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.2, -0.47), anchor: "center", lab[$psi$])
  content((0.42, -0.2), anchor: "south-west", lab[$ell$])
  content((1.0, 0.12), anchor: "south", lab(size: 8pt)[水平から放す])
  arr((-0.32, -0.2), (-0.32, -0.62), color: c.green, w: 1pt)
  content((-0.38, -0.42), anchor: "east", lab(fill: c.green)[$g$])
})

#solution([4], level: "hatten", title: [双極子のそばで、そっと放した電荷], aim: [極座標の運動方程式と、エネルギー保存則を組み合わせ、じゃまな変数を消して運動を解ききること。できた式の形を見て、よく知っている運動と同じだと気づくこと。], fuda: "17-2, 17-7, 17-10, 6-4", back: [第10節の双極子のポテンシャルと電場、第7節の電荷のポテンシャルエネルギー、第2節の電場と力、第6巻第4節の極座標の加速度])[
  #plan[
    力は、原点からの向きだけでなく、$theta$ の向きにもはたらくので、角運動量は保存しません。使えるのは、2つの成分の運動方程式と、エネルギー保存則です。

    $r$ の式にも $theta$ が入っていて、そのままでは解けません。そこで、$r$ より扱いやすい $r^2$ の2階微分を調べ、エネルギー保存則と見比べます。(2) は $r$ が一定になることを使って $theta$ の式に進み、(3) は初期条件だけを変えて (1) をやり直します。
  ]
  #solve[
    はじめに、使う式をそろえます。双極子のポテンシャルは $phi = p cos theta \/ (4 pi epsilon_0 r^2)$ なので、粒のポテンシャルエネルギーは
    $ q phi = (m beta cos theta) / r^2 $
    です。双極子の電場は、$r$ 成分が $2 p cos theta \/ (4 pi epsilon_0 r^3)$、$theta$ 成分が $p sin theta \/ (4 pi epsilon_0 r^3)$ です。$z$ 軸のまわりを回る向きの成分はないので、静かに放した粒は、$z$ 軸を含む1つの平面の中を動きます。

    この平面で、$z$ 軸の正の向きから測った角 $theta$ を使う極座標をとります（粒が $z$ 軸の負の側を通りこしたら、$180 degree$ より大きい角で表します）。運動方程式を $m$ で割ると、極座標の加速度の式から
    $ dot.double(r) - r dot(theta)^2 = (2 beta cos theta) / r^3, quad 1 / r dif / (dif t) (r^2 dot(theta)) = (beta sin theta) / r^3 $
    です。また、全エネルギーを $W$ とすると（$E$ は電場に使うので、$W$ と書きます）、エネルギー保存則は次の形です。
    $ 1 / 2 (dot(r)^2 + r^2 dot(theta)^2) + (beta cos theta) / r^2 = W / m $

    #strong[(1)]　$r^2$ を時刻で2回微分します。1回目は $2 r dot(r)$ なので、2回目は
    $ (dif^2 (r^2)) / (dif t^2) = 2 dot(r)^2 + 2 r dot.double(r) $
    です。運動方程式の $r$ 成分に $r$ をかけると、$r dot.double(r) = r^2 dot(theta)^2 + 2 beta cos theta \/ r^2$ です。これを入れて
    $ (dif^2 (r^2)) / (dif t^2) = 2 dot(r)^2 + 2 r^2 dot(theta)^2 + (4 beta cos theta) / r^2 = 4 [1 / 2 (dot(r)^2 + r^2 dot(theta)^2) + (beta cos theta) / r^2] $
    となります。角かっこの中は、エネルギー保存則の左辺そのものです。つまり
    $ (dif^2 (r^2)) / (dif t^2) = (4 W) / m $
    で、右辺は定数です。$theta$ がすっかり消えました。

    静かに放したので、$t = 0$ では $dot(r) = 0$、$dot(theta) = 0$ で、$W \/ m = beta cos theta_0 \/ r_0^2$ です。$t = 0$ で $r^2 = r_0^2$、その1階微分 $2 r dot(r)$ は0です。この条件で2回積分すると、$r^2$ が求まります。
    $ r^2 = r_0^2 + (2 beta cos theta_0) / r_0^2 t^2 $
    行き先は、$t^2$ の係数の符号、つまり $cos theta_0$ の符号で分かれます（図1の左）。

    - $theta_0 < 90 degree$ のとき：$r$ は増え続け、粒は遠くへ離れていきます。遠くではポテンシャルエネルギーが0に近づくので、エネルギー保存則から $v^2 \/ 2 -> W \/ m$ で、速さは $sqrt(2 beta cos theta_0) \/ r_0$ に近づきます。
    - $theta_0 = 90 degree$ のとき：$r = r_0$ のままです。粒がどう動くかは、(2) で調べます。
    - $theta_0 > 90 degree$ のとき：$r$ は減り続け、$r^2 = 0$ となる時刻に原点に届きます。その時刻は $r_0^2 \/ sqrt(2 beta abs(cos theta_0))$ です。ただし、双極子の長さくらいまで近づくと、ここで使った双極子の式そのものが合わなくなります。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [静かに放した粒の道すじ], [(2) と同じ式に従う振り子],
      )
    }, [左：同じ距離 $r_0$ の3つの点（丸）から放した粒の道すじ。$60 degree$（橙）は遠くへ離れ、$120 degree$（赤の破線）は原点に近づく。$90 degree$（青）は、半円の上を行き来する。右：糸を水平にして静かに放した振り子。])

    #kotae[$r = sqrt(r_0^2 + 2 beta cos theta_0 t^2 \/ r_0^2)$。\
    $theta_0 < 90 degree$ なら遠くへ離れ、速さは $sqrt(2 beta cos theta_0) \/ r_0$ に近づく。$theta_0 = 90 degree$ なら $r = r_0$ のまま。$theta_0 > 90 degree$ なら、時間 $r_0^2 \/ sqrt(2 beta abs(cos theta_0))$ で原点に届く。]

    #strong[(2)]　$theta_0 = 90 degree$ では $cos theta_0 = 0$ なので、いつも $r = r_0$ です。粒は、原点を中心とする半径 $r_0$ の円の上を動きます。運動方程式の $theta$ 成分で $r = r_0$ とおくと
    $ dot.double(theta) = beta / r_0^4 sin theta $
    です。放した点では $sin theta = 1 > 0$ なので、$theta$ は増えはじめ、粒は $z$ 軸の負の側へ向かいます。

    どこまで動くかは、エネルギー保存則でわかります。$theta_0 = 90 degree$ では $W = 0$ なので
    $ 1 / 2 v^2 = -(beta cos theta) / r_0^2 $
    です。左辺は負にならないので、粒が動けるのは $cos theta <= 0$、つまり $90 degree <= theta <= 270 degree$ の範囲です。粒は $theta = 180 degree$ の点（$z$ 軸の負の側）をいちばん速く通り、反対側の $theta = 270 degree$ の点で一瞬止まって、同じ半円をもどります。道すじは、$z <= 0$ の側の半円です（図1の左の青）。

    振り子と見比べます。長さ $ell$ の振り子の、いちばん下の位置から測った角を $psi$ とすると、運動方程式は $dot.double(psi) = -(g \/ ell) sin psi$ です。粒の角も、速さがいちばん大きくなる $theta = 180 degree$ から測り直して、$psi = theta - 180 degree$ とおきます。$sin theta = -sin psi$ なので
    $ dot.double(psi) = -beta / r_0^4 sin psi $
    です。$g \/ ell = beta \/ r_0^4$ とすれば、2つの式はまったく同じです。

    放した点 $theta = 90 degree$ は $psi = -90 degree$ で、振り子の糸が水平になる位置です。つまり粒は、$g \/ ell = beta \/ r_0^4$ の振り子を、糸を水平にして静かに放したのと同じ動きをします（図1の右）。$z$ 軸の負の向きが、振り子の「下」にあたります。

    #kotae[道すじは、原点を中心とする半径 $r_0$ の円の、$z <= 0$ の側の半円。その上を行き来する。\
    $g \/ ell = beta \/ r_0^4$ の振り子を、糸を水平にして静かに放した動きと同じ。]

    #strong[(3)]　(1) で出した $upright(d)^2 (r^2) \/ upright(d) t^2 = 4 W \/ m$ は、放し方によらず成り立ちます。変わるのは初期条件です。$t = 0$ で $theta = 90 degree$、$dot(r) = v_1$、$dot(theta) = 0$ なので、ポテンシャルエネルギーは0で、$W \/ m = v_1^2 \/ 2$ です。したがって
    $ (dif^2 (r^2)) / (dif t^2) = 2 v_1^2 $
    です。$t = 0$ で $r^2 = r_0^2$、その1階微分は $2 r_0 v_1$ なので、2回積分すると、右辺はちょうど2乗の形になります。
    $ r^2 = r_0^2 + 2 r_0 v_1 t + v_1^2 t^2 = (r_0 + v_1 t)^2, quad r = r_0 + v_1 t $
    $v_1$ がどんなに小さくても、$r$ は一定の割合で増え続け、もとの半円には戻りません。粒は $z$ 軸の負の側で左右にゆれながら、外へ広がる道すじを進みます。$r$ が $2 r_0$ になるのは、$v_1 t = r_0$ から $t = r_0 \/ v_1$ のときです。

    数値を入れます。水分子と陽子では
    $ beta = (8.99 times 10^9 times 1.60 times 10^(-19) times 6.2 times 10^(-30)) / (1.67 times 10^(-27)) = 5.34 times 10^(-12) space "m"^4"/s"^2 $
    です。(2) でいちばん速いのは $theta = 180 degree$ のときで、$v^2 \/ 2 = beta \/ r_0^2$ から
    $ v = sqrt(2 beta) / r_0 = (3.27 times 10^(-6)) / (1.0 times 10^(-9)) = 3.3 times 10^3 "m/s" $
    です。$v_1$ はその 2% で $65$~m/s です。ここから、$r$ が $2 r_0$ になるまでの時間が求まります。
    $ t = r_0 / v_1 = (1.0 times 10^(-9)) / 65 = 1.5 times 10^(-11) "s" $

    #kotae[$r = r_0 + v_1 t$ で、わずかな $v_1$ でも、粒は半円から離れ続ける。\
    いちばん速いときの速さは $3.3 times 10^3$~m/s。$r$ が $2 r_0$ になるまでの時間は $1.5 times 10^(-11)$~s。]
  ]
  #verify(
    unit: [$beta$ は、$"N" dot "m"^2"/C"^2$ に C と C·m をかけ、kg で割ったものなので、$"N" dot "m"^3"/kg" = "m"^4"/s"^2$ です。$beta t^2 \/ r_0^2$ は $"m"^2$、$sqrt(beta) \/ r_0$ は m/s、$r_0^2 \/ sqrt(beta)$ は s で、答えの単位がそろいます。],
    limit: [$theta_0 = 0$ では、粒は $z$ 軸にそってまっすぐ離れるので、エネルギー保存則は $dot(r)^2 = 2 beta (1 \/ r_0^2 - 1 \/ r^2)$ です。(1) の $r$ を入れると、左辺も右辺も $4 beta^2 t^2 \/ (r_0^4 r^2)$ となり、一致します。(3) で $v_1 -> 0$ とすると $r = r_0$ で、(2) に戻ります。],
    number: [(2) で、円の上を動くには、中心へ向かって $v^2 \/ r_0 = -2 beta cos theta \/ r_0^3$ の加速度が要ります。これは、双極子の電場の $r$ 成分がつくる加速度 $2 beta cos theta \/ r_0^3$（$cos theta < 0$ なので中心向き）と、どの角でもちょうど同じ大きさです。],
  )
  #pitfall[
    #slip([(1) で、はじめの加速度がずっと続くとして、$r = r_0 + beta cos theta_0 t^2 \/ r_0^3$ とする], [力は、$r$ と $theta$ が変わると変わります。], [$theta_0 = 60 degree$、$t = r_0^2 \/ sqrt(beta)$ では、正しい $1.41 r_0$ が $1.50 r_0$ になります。放した直後は一致するので見落としやすいのですが、速さが限りなく大きくなり、エネルギー保存則に合わないことで気づけます。])
    #slip([(2) で、はじめの力が $z$ 軸の負の向きなので、粒はその向きにまっすぐ進むとする], [少し動くと、力の向きが変わり、中心へ引く成分が現れます。], [まっすぐ進むなら、$r = sqrt(r_0^2 + z^2)$ は増えるはずです。(1) の $r = r_0$ と食いちがうことで気づけます。])
    #slip([(2) で、振り子の「下」を $z$ 軸の正の側にとる], [$z$ 軸の正の側は、ポテンシャルエネルギーがいちばん高い場所です。], [$dot.double(theta) = +(beta \/ r_0^4) sin theta$ の符号が、振り子の式と逆になっていることで気づけます。])
  ]
  #further[
    振れ幅 $90 degree$ の振り子の周期は、小さな振れの周期 $2 pi sqrt(ell \/ g)$ の約1.18倍です。(3) の数値では、半円の1往復は約 $3.2 times 10^(-12)$~s です。$r$ が広がると行き来は遅くなるので、$r$ が $2 r_0$ になるまでに、2往復あまりしかできません。
    また、(1) で $theta$ が消えたのは、ポテンシャルエネルギーが $1 \/ r^2$ に比例するからです。$1 \/ r$ に比例する点電荷のまわりでは、同じ計算をしても、右辺は定数になりません。
  ]
]
