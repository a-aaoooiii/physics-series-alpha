#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ばねの場合の流線（m = 1、ω = 1 の単位）。左は抵抗なし（円。縦横の目盛りを合わせると一般に楕円）、右は b/m = 0.3 の抵抗つき
#let fig-phase = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ax(ox) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox - 2.15, 0), (ox + 2.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.65), (ox, 1.7), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    content((ox, 1.76), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  }
  let (kx, ky) = (1.8, 1.3)
  // 左：楕円（時計回り）
  ax(0)
  for R in (0.4, 0.7, 1.0) {
    line(..range(73).map(i => (kx * R * calc.cos(i * 5deg), ky * R * calc.sin(i * 5deg))), close: true, stroke: (paint: c.blue, thickness: 0.9pt))
    for th in (55deg, 235deg) {
      let f(a) = (kx * R * calc.cos(a), ky * R * calc.sin(a))
      arr(f(th + 3deg), f(th - 3deg), color: c.blue, w: 0.9pt, s: 0.65)
    }
  }
  content((0, -1.8), anchor: "north", lab(size: 8pt)[抵抗がないとき])
  // 右：減衰する流線。q̈ = −q − γ q̇ の解
  let ox = 6.2
  ax(ox)
  let g = 0.3
  let w = calc.sqrt(1 - g * g / 4)
  let sol(q0, p0, t) = {
    let B = (p0 + g / 2 * q0) / w
    let e = calc.exp(-g * t / 2)
    let (cc, ss) = (calc.cos(w * t), calc.sin(w * t))
    let q = e * (q0 * cc + B * ss)
    let p = e * ((B * w - g / 2 * q0) * cc - (q0 * w + g / 2 * B) * ss)
    (ox + kx * q, ky * p)
  }
  for (q0, p0) in ((0.98, 0.1), (-0.98, -0.1)) {
    line(..range(181).map(i => sol(q0, p0, i * 0.12)), stroke: (paint: c.orange, thickness: 0.9pt))
    for t in (0.9, 3.6) { arr(sol(q0, p0, t), sol(q0, p0, t + 0.12), color: c.orange, w: 0.9pt, s: 0.65) }
  }
  circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((ox, -1.8), anchor: "north", lab(size: 8pt)[抵抗があるとき])
})

#solution([2], level: "hyojun", title: [相空間の点の群れは、縮まない水のように流れる], aim: [運動方程式を「平面の上の速度の場」と見て、発散と連続の式を使うこと。流れに乗って見た密度の変化が、発散で決まることを読むこと。], fuda: "15-1, 15-3, 15-9, 14-2", back: [第1節の流線、第3節の発散、第9節の連続の式、第14巻第2節の正準方程式])[
  #plan[
    相空間の点の動きを、平面を流れる水の動きだと思って読みます。(1) は、速度の成分を書き下して偏微分するだけです。(2) では、連続の式の発散の項を積の微分で開くと、「流れに乗って見た密度の変化」が、多変数の連鎖律の形で出てきます。(3)(4) では、発散だけを計算し直せば、同じ式が使えます。
  ]
  #solve[
    #strong[(1)]　速度の場は
    $ v_q = (partial H) / (partial p) = p / m, quad v_p = - (partial H) / (partial q) = - (dif U) / (dif q) $
    です。$v_q$ は $q$ を含まず、$v_p$ は $p$ を含まないので、発散は
    $ (partial v_q) / (partial q) + (partial v_p) / (partial p) = 0 + 0 = 0 $
    です。（どんな $H$ でも、偏微分の順序を交換できることから、$partial^2 H \/ partial q partial p - partial^2 H \/ partial p partial q = 0$ になります。）

    次に、流線に沿って $H$ がどう変わるかを調べます。流れに乗って動く点の $H$ の変化は、多変数の連鎖律で書けます。そこに正準方程式を入れます。
    $ (dif H) / (dif t) = (partial H) / (partial q) dot(q) + (partial H) / (partial p) dot(p) = (partial H) / (partial q) (partial H) / (partial p) - (partial H) / (partial p) (partial H) / (partial q) = 0 $
    流線の上では $H$ が一定なので、流線は $H$ の等高線です（速度が0になる、つり合いの点は除きます）。

    ばねの場合の等高線は、$E$ を正の定数として
    $ p^2 / (2 m) + 1 / 2 m omega^2 q^2 = E $
    で、原点を中心とする楕円です。$p > 0$ のところでは $dot(q) = p \/ m > 0$ なので、点は右へ動きます。上半分で右へ進むので、流れは時計回りです（図1の左）。
    #kotae[$v_q$ は $q$ を、$v_p$ は $p$ を含まないので、発散は0。$dif H \/ upright(d) t = 0$ なので、流線は $H$ の等高線。ばねの場合は、時計回りの楕円。]

    #zu([1], fig-phase, [ばねの場合の流線。左：抵抗がないと、$H$ の等高線（楕円）を時計回りに回る。右：抵抗があると、回りながら原点へ近づく（$b = 0.3 m omega$ のとき）。])

    #strong[(2)]　物体は、急に現れたり消えたりせず、相空間の中をなめらかに動きます。だから、物体の数は、となりへ流れることでしか増減しません。流れの密度は $(rho v_q, rho v_p)$ なので、連続の式は
    $ (partial rho) / (partial t) + (partial (rho v_q)) / (partial q) + (partial (rho v_p)) / (partial p) = 0 $
    です。積の微分で開き、$rho$ がかかった項をまとめます。
    $ (partial rho) / (partial t) + v_q (partial rho) / (partial q) + v_p (partial rho) / (partial p) + rho ((partial v_q) / (partial q) + (partial v_p) / (partial p)) = 0 $

    いっぽう、流れに乗って動く点で見た密度は、$q(t)$、$p(t)$、$t$ の3つを通して時刻で変わります。多変数の連鎖律で微分すると
    $ (dif) / (dif t) rho(q(t), p(t), t) = (partial rho) / (partial t) + (partial rho) / (partial q) dot(q) + (partial rho) / (partial p) dot(p) $
    です。$dot(q) = v_q$、$dot(p) = v_p$ なので、これは上の式のはじめの3つの項と同じです。だから
    $ (dif) / (dif t) rho(q(t), p(t), t) = - rho times ("発散") $
    です。(1) から発散は0なので、右辺は0です。
    #kotae[$partial rho \/ partial t + partial (rho v_q) \/ partial q + partial (rho v_p) \/ partial p = 0$。発散が0なので、流れに乗って見た密度は変わらない。]

    #strong[(3)]　抵抗力が加わると、$v_q = p \/ m$ は同じで、$v_p$ が次のように変わります。
    $ v_p = - (dif U) / (dif q) - b / m p quad "より" quad ("発散") = 0 - b / m = - b / m $
    物体の数が変わらないことは同じなので、(2) の「密度の変化 $= -rho times$ 発散」は、そのまま使えます。
    $ (dif rho) / (dif t) = b / m rho quad "より" quad rho = rho_0 ee^(b t \/ m) $
    （$rho_0$ は、その点の $t = 0$ での密度。）2倍になるのは $ee^(b t \/ m) = 2$ のときで、$t = (m \/ b) ln 2$ です。

    発散が負なので、流れはどこでも縮んでいます。いっしょに流れる群れが占める面積は、時間とともに小さくなります。その中の物体の数は変わらないので、面積あたりの数がふえるのです。

    ばねの場合、$H$ の変化を (1) と同じように計算すると、抵抗の分だけが残ります。
    $ (dif H) / (dif t) = (partial H) / (partial p) (- b / m p) = - (b p^2) / m^2 <= 0 $
    $H$ は減り続け、振動はだんだん小さくなって止まります。止まった状態は $q = 0$、$p = 0$ なので、どの点も原点へ近づきます（図1の右）。
    #kotae[発散は $-b \/ m$、2倍になるまで $(m \/ b) ln 2$。同じ数の物体が占める面積が縮むので、密度がふえる。ばねの場合、群れは原点に集まる。]

    #strong[(4)]　絶対値をはずして、$p$ の符号で分けます。
    - $p > 0$ では、抵抗力は $-c p^2$ で、$p$ で微分すると $-2 c p$ です。
    - $p < 0$ では、$abs(p) = -p$ なので抵抗力は $+c p^2$ で、$p$ で微分すると $2 c p$ です。これは負の数です。
    どちらも、まとめて $-2 c abs(p)$ と書けます（$p = 0$ では0です）。$U$ の項は $p$ を含まないので、これが発散です。流れに乗って見た密度は
    $ (dif rho) / (dif t) = 2 c abs(p) rho $
    に従うので、$abs(p)$ が大きいほど、ふえる割合も大きくなります。(3) の抵抗では、どこでも同じ割合 $b \/ m$ で縮みました。こちらでは、速く動いている群れほど速く縮み、止まりかけた群れは、ほとんど縮みません。
    #kotae[発散は $-2 c abs(p)$。速く動いている（$abs(p)$ の大きい）群れほど、密度が速くふえる。]
  ]
  #verify(
    unit: [発散は (速度の成分)÷(座標) なので、どちらの項も 1/s です。$b$ の単位は kg/s なので、$b \/ m$ も 1/s になります。$c p^2$ が力（kg·m/s²）なので、$c$ は 1/(kg·m) で、$c abs(p)$ も 1/s です。],
    limit: [$b -> 0$ とすると、2倍になるまでの時間 $(m \/ b) ln 2$ は限りなく長くなり、密度が変わらない (2) に戻ります。],
    number: [ばねのない物体（$U = 0$）で、運動を解いて確かめます。
      $ p = p_0 ee^(-b t \/ m), quad q = q_0 + p_0 / b (1 - ee^(-b t \/ m)) $
      はじめに、$q$ の幅 $Delta q$、$p$ の幅 $Delta p$ の長方形にいた群れを考えます。同じ $p_0$ の点は同じだけ右へずれるので、長方形は平行四辺形になります。底辺は $Delta q$ のまま、高さは $ee^(-b t \/ m)$ 倍です。面積も $ee^(-b t \/ m)$ 倍なので、密度は $ee^(b t \/ m)$ 倍で、(3) と合います。],
  )
  #pitfall[
    #slip([(2) の結果を「どの場所でも、密度は時間とともに変わらない」と読む], [変わらないのは、流れに乗って動く点での密度です。決まった場所 $(q, p)$ での密度の変化は $partial rho \/ partial t$ で、別のものです。], [群れが通りすぎる場所を考えます。群れが来る前と去ったあとは0で、通っているあいだは0でないので、その場所の密度は変わっています。])
    #slip([(3) で符号を落とし、密度が $ee^(-b t \/ m)$ 倍に減るとする], [連続の式で $rho times$（発散）を右辺へ移すと、マイナスがつきます。発散 $-b \/ m$ と合わせて、正になります。], [面積が縮むのに密度も減ると、物体の数（密度×面積）が減ってしまいます。])
  ]
  #further[
    (2) は、相空間の点の集まりの面積が変わらないというリウヴィルの定理を、密度の側から見たものです。「流れに乗って見た密度の変化は、$-rho times$ 発散」という読み方は、水や空気の流れでも同じ形で使います。第59巻第1節「連続体の記述と質量保存」で扱います。
  ]
]
