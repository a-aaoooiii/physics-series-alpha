#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：複素数の平面での α の道すじ（c を単位に 1.3 cm）。力をかけているあいだは中心 c・半径 c の円を時計回り（実線）。
// 放したあとは原点中心の円（破線）：T/4 で放すと半径 √2 c、T/2 で放すと半径 2c。T で放すと原点にもどる
#let fig-alpha = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.0, 0), (3.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.95), (0, 3.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") alpha$（位置）])
  content((0, 3.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") alpha$（運動量）])
  // 放したあと
  let circ(r, col, dash) = curve(t => (r * s * calc.cos(t * 1deg), -r * s * calc.sin(t * 1deg)), 0, 360, n: 120, stroke: (paint: col, thickness: 0.9pt, dash: dash))
  circ(calc.sqrt(2), c.green, "dashed")
  circ(2, c.red, "dash-dotted")
  // 力をかけているあいだ
  curve(t => (s * (1 - calc.cos(t * 1deg)), s * calc.sin(t * 1deg)), 0, 360, n: 120, stroke: 1.6pt + c.blue)
  let tip(p, a, col) = {
    let u = (calc.cos(a * 1deg), calc.sin(a * 1deg))
    line((p.at(0) - 0.12 * u.at(0), p.at(1) - 0.12 * u.at(1)), (p.at(0) + 0.1 * u.at(0), p.at(1) + 0.1 * u.at(1)), stroke: 1pt + col, mark: (end: "stealth", fill: col, scale: 0.6))
  }
  tip((s * (1 - calc.cos(45deg)), s * calc.sin(45deg)), 45, c.blue)
  tip((s * (1 - calc.cos(225deg)), s * calc.sin(225deg)), 225, c.blue)
  tip((calc.sqrt(2) * s * calc.cos(100deg), calc.sqrt(2) * s * calc.sin(100deg)), 10, c.green)
  tip((2 * s * calc.cos(-60deg), 2 * s * calc.sin(-60deg)), 210, c.red)
  tip((2 * s * calc.cos(120deg), 2 * s * calc.sin(120deg)), 30, c.red)
  // 点
  circle((s, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((s, -0.1), anchor: "north", lab(size: 8pt)[$c$])
  circle((s, s), radius: 0.07, fill: c.green, stroke: none)
  content((s + 0.1, s + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.green)[$T \/ 4$])
  circle((2 * s, 0), radius: 0.07, fill: c.red, stroke: none)
  content((2 * s + 0.12, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[$T \/ 2$])
  circle((0, 0), radius: 0.07, fill: c.blue, stroke: none)
  content((-0.12, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$0$、$T$])
})

#solution([8], level: "hyojun", title: [押して、放す], aim: [ずらした消滅演算子の動きから、もとの振動子の状態を読み取ること。複素数の平面の道すじを、古典のおもりの動きと重ねて読むこと。], fuda: "40-8, 40-9, 40-10, 14-3", back: [第8節のハイゼンベルク描像、第9節の消滅演算子の動き、第10節のコヒーレント状態の運動、第14巻第3節の相空間])[
  #plan[
    力をかけているあいだ、$hat(b)$ は、ふつうの振動子の $hat(a)$ と同じ役をします。だから、$hat(b)$ は $ee^(-ii omega t)$ をかけるだけで動きます。それを $hat(a) = hat(b) + c$ に戻せば、$hat(a)$ の動きがわかります。

    状態がコヒーレント状態かどうかは、$hat(a)$ をかけて数倍になるかで判定します。あとは、$alpha$ という1つの複素数の動きを追うだけです。
  ]
  #solve[
    #strong[(1)]　$c$ は数なので、$[hat(b), hat(b)^dagger] = [hat(a), hat(a)^dagger] = 1$ です。$hat(H)'$ は、定数をのぞいて、ふつうの振動子の $hat(a)$ を $hat(b)$ に置きかえた形です。だから $[hat(b), hat(H)'] = ℏ omega hat(b)$ で、$hat(b)_"H" (t) = hat(b) ee^(-ii omega t)$ です。$hat(a) = hat(b) + c$ に戻すと、次のようになります。
    $ hat(a)_"H" (tau) = (hat(a) - c) ee^(-ii omega tau) + c = hat(a) ee^(-ii omega tau) + c (1 - ee^(-ii omega tau)) $
    時刻 $tau$ の状態は、力をかけているあいだの時間発展演算子 $hat(U)'$ を使うと、$|psi chevron.r = hat(U)' |0 chevron.r$ と書けます。これに $hat(a)$ をかけ、あいだに $hat(U)' hat(U)'^dagger = hat(1)$ をはさみます。
    $ hat(a) |psi chevron.r = hat(U)' (hat(U)'^dagger hat(a) hat(U)') |0 chevron.r = hat(U)' hat(a)_"H" (tau) |0 chevron.r = c (1 - ee^(-ii omega tau)) hat(U)' |0 chevron.r $
    最後は、$hat(a) |0 chevron.r = 0$ を使いました。右端の $hat(U)' |0 chevron.r$ は $|psi chevron.r$ なので、$|psi chevron.r$ は $hat(a)$ の固有状態、つまりコヒーレント状態です。
    #kotae[$hat(a)_"H" (tau) = hat(a) ee^(-ii omega tau) + c (1 - ee^(-ii omega tau))$。\ 状態は、$alpha = c (1 - ee^(-ii omega tau))$ のコヒーレント状態。]

    #strong[(2)]　$alpha - c = -c ee^(-ii omega tau)$ なので、$alpha$ は、点 $c$ から、いつも距離 $c$ のところにあります。はじめは原点にいて、偏角が時間とともに減るので、中心 $c$、半径 $c$ の円を時計回りに動き、1周期で原点にもどります。$tau = T \/ 4$ では $c (1 + ii)$、$T \/ 2$ では $2 c$ にいます。

    放したあとは、もとの振動子の時間発展で、$alpha$ に $ee^(-ii omega t)$ がかかります。今度は、原点を中心とする円を時計回りに動きます。半径は、放した瞬間の $|alpha|$ です。
    $ |alpha| = c abs(1 - ee^(-ii omega tau)) = c abs(ee^(-ii omega tau \/ 2)) abs(ee^(ii omega tau \/ 2) - ee^(-ii omega tau \/ 2)) = 2 c abs(sin (omega tau) / 2) $
    $T \/ 4$ で放すと半径 $sqrt(2) c$、$T \/ 2$ で放すと半径 $2 c$ です。$T$ で放すと原点にとどまります（図1）。
    #zu([1], fig-alpha, [$alpha$ の道すじ。青の実線は力をかけているあいだ（中心 $c$、半径 $c$）。緑の破線は $T \/ 4$ で、赤の一点鎖線は $T \/ 2$ で放したあと（中心は原点）。どれも時計回り。])
    #kotae[力をかけるあいだは中心 $c$、半径 $c$ の円、放したあとは原点中心の円。どちらも時計回り（図1）。\ $|alpha| = 2 c abs(sin (omega tau \/ 2))$。]

    #strong[(3)]　もらうエネルギーは $ℏ omega |alpha|^2$ で、これに (2) の $|alpha|$ を入れます。$c$ の決め方から $c^2 = F^2 ell^2 \/ (2 ℏ^2 omega^2)$ です。最後に $ell^2 = ℏ \/ (m omega)$ を使うと、$ℏ$ がすべて消えます。
    $ ℏ omega |alpha|^2 = 4 ℏ omega dot (F^2 ell^2) / (2 ℏ^2 omega^2) sin^2 (omega tau) / 2 = (2 F^2) / (m omega^2) sin^2 (omega tau) / 2 $

    放したあとの $chevron.l x chevron.r$ の振幅は $sqrt(2) ell |alpha|$ です。最大になるのは $|alpha| = 2 c$（$tau = T \/ 2$ など）のときで、次の値です。
    $ sqrt(2) ell dot 2 c = 2 sqrt(2) ell dot (F ell) / (sqrt(2) ℏ omega) = (2 F ell^2) / (ℏ omega) = (2 F) / (m omega^2) $

    $ℏ$ が消えるのは、$hat(x)_"H"$ と $hat(p)_"H"$ の運動方程式が、古典のばねと同じ1次式だからです。期待値は、古典のおもりとまったく同じに動きます。静止していた古典のおもりに同じ力をかけても、同じエネルギーと同じ振幅になります。量子力学に特有の零点エネルギー $ℏ omega \/ 2$ は、引き算で消えました。
    #kotae[もらうエネルギーは $(2 F^2 \/ (m omega^2)) sin^2 (omega tau \/ 2)$、振幅は最大で $2 F \/ (m omega^2)$。\ 期待値の運動方程式が古典と同じ1次式なので、$ℏ$ が入らない。]

    #strong[(4)]　基底状態が出る確率は、$n = 0$ が出る確率なので
    $ P_0 = ee^(-|alpha|^2) = exp (-4 c^2 sin^2 (omega tau) / 2) $
    です。$c = 1$ のとき、$tau = T \/ 2$ では $ee^(-4) approx 0.018$ で、ほとんどいつも上の段に移っています。$tau = T$ では $sin pi = 0$ なので、ちょうど1です。

    図では、$alpha$ が円を1周して、原点にもどった瞬間に力が切れます。原点は、もとの振動子の基底状態です。放したあとも、原点から動きません。

    古典のおもりは、力をかけると、新しいつり合いの位置 $F \/ (m omega^2)$ のまわりで振動します。$x = 0$ から静かに出発し、$2 F \/ (m omega^2)$ まで行って、1周期でまた $x = 0$ にもどり、その瞬間に止まります。そこで力を切れば、おもりは、つり合いの位置で止まったままです。行きに力がした仕事を、帰りにちょうど返したので、合わせた仕事は0です。
    #kotae[$P_0 = exp [-4 c^2 sin^2 (omega tau \/ 2)]$。$c = 1$ では、$T \/ 2$ で 0.018、$T$ で1。\ 1周期で $alpha$ は原点に、おもりは $x = 0$ で静止した状態にもどり、力のした仕事は合わせて0。]
  ]
  #verify(
    unit: [$c = F ell \/ (sqrt(2) ℏ omega)$ は (N·m) ÷ J で単位がありません。$F^2 \/ (m omega^2)$ は、$m omega^2$ がばね定数（N/m）なので、N² ÷ (N/m) = N·m = J です。],
    limit: [$tau$ がとても短いと、$alpha approx ii c omega tau$ です。実部はほぼ0で、$chevron.l p chevron.r = (sqrt(2) ℏ \/ ell) c omega tau = F tau$ です。まだ動かないうちに、力積の分だけ運動量をもらう、という古典の結果と合います。],
    number: [仕事で確かめます。$tau = T \/ 2$ では、おもりは力の向きに $2 F \/ (m omega^2)$ だけ動くので、力のした仕事は $2 F^2 \/ (m omega^2)$ です。(3) の答えで $sin^2 (pi \/ 2) = 1$ としたものと一致します。],
  )
  #pitfall[
    #slip([放したあとも、$alpha$ は中心 $c$ の円を回り続けると考える], [中心が $c$ なのは、力がかかっているあいだだけです。放すと、つり合いの位置は $x = 0$ にもどります。], [$T \/ 2$ で放したときの $chevron.l x chevron.r$ が、0と $2 sqrt(2) ell c$ のあいだだけを動くことになります。ばねだけがついたおもりが、$x = 0$ の片側だけで振動するのはおかしいと気づけます。])
    #slip([力をかけると、状態は $hat(H)'$ のいちばん低い状態（$alpha = c$）になると考える], [力を一瞬でかけても、状態は $|0 chevron.r$ のままです。$|0 chevron.r$ は、$hat(H)'$ では動く状態です。], [$c = 1$ の $P_0$ が、$tau$ によらず $ee^(-1) approx 0.37$ になります。$tau -> 0$ では、押していないのと同じで、1のはずです。])
    #slip([$hat(b)_"H" = hat(b) ee^(+ii omega t)$ として、反時計回りに描く], [$[hat(b), hat(H)'] = ℏ omega hat(b)$ を $ii ℏ$ で割ると、$-ii omega hat(b)$ です。], [$|alpha|$ も $P_0$ も同じになるので、(3) と (4) では気づけません。はじめの動きを見ます。右へ押したのに $op("Im") alpha$（運動量）が負になります。])
  ]
  #further[
    力が弱い（$c << 1$）とき、上の段に移る確率 $1 - P_0$ は、およそ $4 c^2 sin^2 (omega tau \/ 2)$ で、$F^2$ に比例します。まとめて解けない場合にも、弱い力なら、移る確率をこの形で求められます（第44巻第1節「時間に依存する摂動論」）。
  ]
]
