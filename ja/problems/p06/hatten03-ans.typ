#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U_eff = (L²/(2m)) (r² − 4R²)/r⁴。横は r/R、縦は U_eff ÷ (L²/(mR²))。山の高さ 1/32、r = 2R で 0、r = 2√2 R で山
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 34
  let u(q) = (q * q - 4) / (2 * q * q * q * q)
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (7.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.7), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.4 * sx + 0.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$r$])
  content((0, 1.8), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$U_"eff"$])
  // E = 0 の線。動ける範囲は実線、動けない範囲は破線
  line((0, 0), (2 * sx, 0), stroke: (paint: c.orange, thickness: 1.8pt))
  line((2 * sx, 0), (7.1 * sx, 0), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((0.62 * sx, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$E = 0$])
  curve(q => (q * sx, u(q) * sy), 1.72, 7.1, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  // 山
  let rc = 2 * calc.sqrt(2)
  line((rc * sx, 0), (rc * sx, u(rc) * sy), stroke: dot)
  line((0, u(rc) * sy), (rc * sx, u(rc) * sy), stroke: dot)
  circle((rc * sx, u(rc) * sy), radius: 0.06, fill: c.red, stroke: none)
  content((rc * sx + 0.1, u(rc) * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[円軌道（不安定）])
  content((-0.1, u(rc) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$L^2 \/ (32 m R^2)$])
  content((rc * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 sqrt(2) R$])
  circle((2 * sx, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((2 * sx - 0.06, 0.1), anchor: "south-east", lab(size: 8.5pt)[A])
  content((2 * sx + 0.02, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$2 R$])
  content((1.78 * sx + 0.12, -2.2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$U_"eff" (r)$（O に近づくと限りなく低くなる）])
})

#solution([3], level: "hatten", title: [中心を通る円：軌道の形から、力を読む], aim: [軌道の形から力を逆算し、同じ運動を、エネルギー・面積速度・有効ポテンシャルのグラフの3つから見て、つじつまを合わせること。], fuda: "6-4, 6-5, 6-6, 6-8", back: [第6節の距離の逆数 $u = 1 \/ r$ の微分方程式、第4節の中心力と極座標（角運動量）、第5節の有効ポテンシャルのグラフの読み方、第8節の円軌道の安定性の判定])[
  #plan[
    ふつうは力から軌道を求めますが、ここでは逆です。軌道の形 $r(phi)$ がわかっているので、$u = 1 \/ r$ を $phi$ で2回微分して、$u$ の微分方程式の左辺に入れれば、右辺の力が決まります。

    (2) の全エネルギーは、いつでも同じ値なので、計算しやすい点 A で求めます。時間は、$phi' = L \/ (m r^2)$ から、角についての積分に直します。

    (3) は、有効ポテンシャルの傾きが0の点と、2階微分の符号を調べます。グラフの山の高さと、(2) の全エネルギーを見くらべるのが、最後の説明の要です。
  ]
  #solve[
    #strong[(1)]　軌道を極座標の式にします。円周の上の点と、直径 OA の両端を結ぶ角は直角です。OA を斜辺とする直角三角形で、角 $phi$ をはさむ辺が $r$ なので、軌道は次の式で書けます。
    $ r = 2 R cos phi quad (-90 degree < phi < 90 degree) $

    中心力のもとで、$u = 1 \/ r$ は次の式を満たします。左辺の $u$ が軌道から決まるので、右辺の力が求まります。
    $ -(L^2 u^2) / m ((dif^2 u) / (dif phi^2) + u) = f(r) $

    $u = 1 \/ (2 R cos phi)$ を $phi$ で微分します。はじめは合成関数の微分を使います。
    $ (dif u) / (dif phi) = 1 / (2 R) dot (sin phi) / (cos^2 phi) $
    もう1回微分するときは、商の微分を使います。
    $ (dif^2 u) / (dif phi^2) = 1 / (2 R) dot (cos phi dot cos^2 phi + sin phi dot 2 cos phi sin phi) / (cos^4 phi) = 1 / (2 R) dot (cos^2 phi + 2 sin^2 phi) / (cos^3 phi) $
    ここに $u = (1 \/ (2 R)) dot cos^2 phi \/ cos^3 phi$ を足すと、分子は $2 cos^2 phi + 2 sin^2 phi = 2$ になります。
    $ (dif^2 u) / (dif phi^2) + u = 1 / (2 R) dot 2 / (cos^3 phi) = 1 / (R cos^3 phi) $

    力は $r$ の関数なので、角 $phi$ を消して $u$ だけの式にします。軌道の式から $1 \/ cos phi = 2 R u$ です。これを3乗して $R$ で割ると、右辺は $8 R^2 u^3$ になります。力の式に入れて、$u = 1 \/ r$ を戻します。
    $ f(r) = -(L^2 u^2) / m dot 8 R^2 u^3 = -(8 R^2 L^2) / m u^5 = -(8 R^2 L^2) / (m r^5) $

    #kotae[$upright(d)^2 u \/ upright(d) phi^2 + u = 8 R^2 u^3$ となるので、力は距離の5乗に反比例する引力 $f(r) = -8 R^2 L^2 \/ (m r^5)$。]

    #strong[(2)]　ポテンシャルエネルギー $U(r)$ は、$f = -upright(d) U \/ upright(d) r$ を満たし、遠くで0になるものです。$1 \/ r^4$ を $r$ で微分すると $-4 \/ r^5$ になることから
    $ U(r) = -(2 R^2 L^2) / (m r^4) $
    とわかります（$-upright(d) U \/ upright(d) r = -8 R^2 L^2 \/ (m r^5)$ で、確かに $f$ になります）。

    全エネルギーは一定なので、A で計算します。A では $r$ が最大で $r' = 0$ なので、速さは $r phi' = L \/ (m r)$ に $r = 2 R$ を入れた $L \/ (2 m R)$ です。
    $ E = 1 / 2 m (L / (2 m R))^2 - (2 R^2 L^2) / (m (2 R)^4) = L^2 / (8 m R^2) - L^2 / (8 m R^2) = 0 $
    全エネルギーは、ちょうど0です。

    時間は、$phi' = L \/ (m r^2)$ から求めます。A は $phi = 0$ で、O に近づくのは $phi$ が $90 degree$ に近づくときです。時刻を $phi$ の関数とみて $upright(d) t \/ upright(d) phi = m r^2 \/ L$ を積分すると、かかる時間 $t_"O"$ は
    $ t_"O" = m / L integral_0^(pi \/ 2) (2 R cos phi)^2 dif phi = (4 m R^2) / L integral_0^(pi \/ 2) (1 + cos 2 phi) / 2 dif phi = (4 m R^2) / L dot pi / 4 = (pi m R^2) / L $
    です。被積分関数は端の $phi = pi \/ 2$ でも有限なので、積分も有限です。物体は、有限の時間で O に届きます。

    速さは、エネルギーの式から出ます。$E = 0$ なので、どの点でも $(1 \/ 2) m v^2 = -U$ です。
    $ v^2 = 2 / m dot (2 R^2 L^2) / (m r^4), quad "つまり" quad v = (2 R L) / (m r^2) $
    $r -> 0$ で、速さは限りなく大きくなります。

    #kotae[全エネルギーは0。O に届くまでの時間は $pi m R^2 \/ L$。\ 速さは $v = 2 R L \/ (m r^2)$ で、O に近づくと限りなく大きくなる。]

    #strong[(3)]　有効ポテンシャルは、$U$ に $L^2 \/ (2 m r^2)$ を足したものです。通分しておくと、符号が読みやすくなります。
    $ U_"eff" (r) = -(2 R^2 L^2) / (m r^4) + L^2 / (2 m r^2) = L^2 / (2 m r^4) (r^2 - 4 R^2) $

    円軌道の半径 $r_0$ では、$U_"eff"$ の微分が0です。
    $ (dif U_"eff") / (dif r) = (8 R^2 L^2) / (m r^5) - L^2 / (m r^3) = L^2 / (m r^5) (8 R^2 - r^2) $
    かっこの中が0になるのは $r^2 = 8 R^2$ のときなので、$r_0 = 2 sqrt(2) R$ です。

    安定かどうかは、2階微分の符号で決まります。
    $ (dif^2 U_"eff") / (dif r^2) = -(40 R^2 L^2) / (m r^6) + (3 L^2) / (m r^4) = L^2 / (m r^6) (3 r^2 - 40 R^2) $
    ここに $r^2 = 8 R^2$ を入れると、かっこの中は $24 R^2 - 40 R^2 = -16 R^2$ で負です。したがって、この円軌道は不安定です。

    グラフを描くために、要になる値を集めます。
    - $r = 2 R$ で $U_"eff" = 0$ です。それより内側では負、外側では正です。
    - $r = 2 sqrt(2) R$ で山になり、高さは $L^2 \/ (2 m dot 64 R^4) times (8 R^2 - 4 R^2) = L^2 \/ (32 m R^2)$ です。
    - $r -> 0$ では $-1 \/ r^4$ の項がまさって限りなく低くなり、$r -> infinity$ では正の側から0に近づきます。

    物体が動けるのは、$U_"eff" (r) <= E = 0$ の範囲だけです。図2から、それは $r <= 2 R$ です。$2 R$ より外では、$U_"eff"$ はどこまで行っても正なので、$E = 0$ の物体は入れません。だから A が最も遠い点になり、物体はそこで折り返します。

    #zu([2], fig2, [有効ポテンシャル（青）と、全エネルギー $E = 0$ の線（橙。実線は動ける範囲）。A（$r = 2 R$）が折り返し点で、その外には高さ $L^2 \/ (32 m R^2)$ の山がある。山の頂上が、不安定な円軌道の半径にあたる。])

    内側には、折り返し点がありません。万有引力のときは、$r$ が小さいところで $L^2 \/ (2 m r^2)$ の項がまさって $U_"eff"$ が高い壁になり、中心に近づけませんでした。この力のポテンシャルエネルギーは $-1 \/ r^4$ の形です。$r$ が小さくなると、その大きさは $1 \/ r^2$ の項よりずっと急に増えます。回る運動のエネルギーが増える分より、引力のする仕事のほうが大きいので、角運動量があっても O まで届いてしまいます。

    #kotae[円軌道の半径は $2 sqrt(2) R$ で、不安定。グラフは図2。\ $r > 2 R$ ではどこでも $U_"eff" > 0 = E$ なので、A より遠くへは行けない。O の近くでは $-1 \/ r^4$ の項がまさり、壁ができないので、O まで届く。]
  ]
  #verify(
    unit: [$L$ の単位 $"kg" dot "m"^2"/s"$ を使います。力の式の $R^2 L^2 \/ (m r^5)$ は $"kg" dot "m/s"^2$、つまり N に、時間の式の $m R^2 \/ L$ は s になり、どちらもそろっています。],
    limit: [O に近づく極限では、速度のうち回る向きの成分は $L \/ (m r)$、速さ全体は $2 R L \/ (m r^2)$ です。比は $r \/ (2 R) -> 0$ なので、物体は最後に O へまっすぐ向かいます。円が O で、OA に垂直な向き（$phi = 90 degree$）に O を通ることと合っています。],
    number: [時間を面積速度で確かめます。A から O まで、位置ベクトルは円の上半分を掃きます。半円の面積 $pi R^2 \/ 2$ を、面積速度 $L \/ (2 m)$ で割ると $pi m R^2 \/ L$ で、積分と一致します。力は A で確かめます。A では力が円の中心も向くので、大きさは $m v^2 \/ R$ に等しいはずです。$v = L \/ (2 m R)$ を入れると $L^2 \/ (4 m R^3)$ で、(1) の式に $r = 2 R$ を入れた値と一致します。],
  )
  #pitfall[
    #slip([円の上を動くから、力は $m v^2 \/ R$ で、円の中心を向くとする], [力の中心は、円の中心ではなく O です。$m v^2 \/ R$ は、力のうち円の中心を向く成分だけを表し、残りの成分が速さを変えています。], [この考えでは速さが一定になるはずですが、角運動量の保存 $m r^2 phi' = L$ から、O の近くほど速くなることと合いません。A では2つの向きが重なり、同じ値になるので、A だけを調べても気づけません。])
    #slip([全エネルギーを計算するとき、速さを $r phi' = L \/ (m r)$ とする], [$r$ が変わっている途中では、$bold(e)_r$ の向きの速さ $r'$ もあります。$r phi'$ だけでよいのは、A のように $r' = 0$ の点だけです。], [$r = R$ で計算すると $L^2 \/ (2 m R^2) - 2 L^2 \/ (m R^2) = -3 L^2 \/ (2 m R^2)$ となり、A での値0と違います。全エネルギーが場所で変わることはありません。])
    #slip([$U_"eff" = 0$ となる $r = 2 R$ を、円軌道の半径とする], [円軌道の条件は、$U_"eff"$ の値ではなく、傾きが0であることです。], [$r = 2 R$ での傾きは $L^2 \/ (8 m R^3)$ で、0ではありません。図1の物体が、A にとどまらずに内側へ戻ることとも合いません。])
  ]
  #further[
    力から軌道を求めるより、軌道から力を求めるほうが、微分だけで済むので簡単です。ニュートンも、楕円の軌道から逆2乗の力を導きました。同じ力で、エネルギーが0より少し大きく、山の高さより低い物体が遠くから来ると、どうなるでしょうか。山の外側で折り返し、また遠くへ去ります。
  ]
]
