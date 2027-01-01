#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：磁束・電流・力の時刻変化（1.25周期）。左 L = 0：I ∝ sin ωt、F ∝ −sin ωt cos ωt。右 ωL ≫ R：I ∝ −cos ωt、F ∝ cos² ωt
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let W = 4.6
  let T = 1.25
  let sx = W / T
  let panel(ox, cur, force, name) = {
    let ax(y0, lbl) = {
      line((ox - 0.12, y0), (ox + W + 0.25, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
      line((ox, y0 - 0.75), (ox, y0 + 0.85), stroke: st)
      content((ox + W + 0.3, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    }
    // 力の面積
    let pts = range(101).map(i => (ox + W * i / 100, -2.0 + 0.62 * force(2 * calc.pi * T * i / 100)))
    line((ox, -2.0), ..pts, (ox + W, -2.0), close: true, fill: c.purple-l, stroke: none)
    ax(0, [])
    ax(-2.0, [])
    let cv(f, y0, a, ..s) = line(..range(121).map(i => (ox + W * i / 120, y0 + a * f(2 * calc.pi * T * i / 120))), ..s)
    cv(x => calc.cos(x), 0, 0.62, stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
    cv(cur, 0, 0.62, stroke: (paint: c.orange, thickness: 1.4pt))
    cv(force, -2.0, 0.62, stroke: (paint: c.purple, thickness: 1.3pt))
    content((ox + W / 2, 1.0), anchor: "south", lab(size: 8.5pt, name))
    content((ox - 0.15, -2.0 + 0.5), anchor: "east", lab(size: 8pt, fill: c.purple)[力])
  }
  panel(0, x => calc.sin(x), x => -calc.sin(x) * calc.cos(x), [(a) $L = 0$])
  panel(6.6, x => -calc.cos(x), x => calc.cos(x) * calc.cos(x), [(b) $omega L$ が $R$ よりずっと大きい])
  content((-0.15, 0.5), anchor: "east", lab(size: 8pt, fill: c.green)[磁束])
  content((-0.15, -0.35), anchor: "east", lab(size: 8pt, fill: c.orange)[電流])
  content((6.45, 0.5), anchor: "east", lab(size: 8pt, fill: c.green)[磁束])
  content((6.45, -0.5), anchor: "east", lab(size: 8pt, fill: c.orange)[電流])
})

#solution([3], level: "hatten", title: [交流の電磁石の上に浮く輪], aim: [電流と磁場の積で決まる力の平均を、複素表示で求めること。平均が0になるかどうかを決めるのは、大きさではなく、時刻のずれ（位相）だと読むこと。], fuda: "20-4, 20-5, 20-7, 3-10", back: [第4節のレンツの法則、第5節の自己誘導と回路の方程式、第7節の複素表示と電流の複素振幅、第3巻第10節の複素表示の時間平均])[
  #plan[
    力は、輪の電流と、輪のところの磁場の「軸から遠ざかる向きの成分」で決まります。この成分は問題文にないので、磁場の発散が0であること（閉じた面から出る流束が0）を使い、磁束の高さによる変わり方で書きかえます。

    電流は、起電力・自己誘導・抵抗の回路の式から、複素振幅で求めます。力は同じ角振動数の2つの量の積なので、平均は複素表示の時間平均で出せます。(3) は、平均の力が高さとともに指数関数で減ることを使って、重力とつり合う高さを解きます。
  ]
  #solve[
    #strong[(1)]　#strong[力の式]。輪の半径を $b$ とし、上から見て反時計回りを電流 $I$ の正の向きとします。軸から遠ざかる向きを $bold(e)_s$、反時計回りの向きを $bold(e)_phi$、上向きを $bold(e)_z$ とすると、$bold(e)_phi times bold(e)_s = -bold(e)_z$ です。

    磁場の $bold(e)_s$ の向きの成分を $B_s$ とすると、輪の長さ $dif l$ の部分が受ける力の鉛直な成分は $-I B_s dif l$ です。輪の上で $B_s$ は同じ値なので、1周分では
    $ F = -2 pi b I B_s $
    です。磁場の上下の成分は輪を広げたり縮めたりする力になり、1周で足すと0です。

    $B_s$ を、磁束で書きかえます。輪の位置に、半径 $b$、高さ $dif z$ のうすい円筒をとります。閉じた面から出る磁場の流束は0なので、上の面から出る分、下の面から入る分、側面から出る分を合わせて
    $ Phi(z + dif z) - Phi(z) + 2 pi b B_s dif z = 0, quad "つまり" quad 2 pi b B_s = -(partial Phi) / (partial z) $
    です。力の式に入れると
    $ F = I (partial Phi) / (partial z) = I (dif Phi_0) / (dif z) cos omega t $
    になります。

    #strong[電流]。止まった輪の起電力は、電磁石の磁束による $-partial Phi \/ partial t$ と、自己誘導の $-L thin upright(d) I \/ upright(d) t$ の和で、これが $R I$ に等しくなります。
    $ -(partial Phi) / (partial t) - L (dif I) / (dif t) = R I $
    $I = op("Re") [tilde(I) ee^(-ii omega t)]$ とおきます。$Phi$ の複素振幅は $Phi_0$ で、時間での微分は $-ii omega$ のかけ算です。
    $ ii omega Phi_0 + ii omega L tilde(I) = R tilde(I), quad "つまり" quad tilde(I) = (ii omega Phi_0) / (R - ii omega L) $

    #strong[平均]。$F$ は、複素振幅が $tilde(I)$ と $upright(d) Phi_0 \/ upright(d) z$（実数）の2つの振動の積です。複素表示の時間平均から
    $ chevron.l F chevron.r = 1 / 2 op("Re") [tilde(I)] (dif Phi_0) / (dif z) $
    です。$tilde(I)$ の分母と分子に $R + ii omega L$ をかけると、実部は
    $ op("Re") [tilde(I)] = op("Re") [(ii omega Phi_0 (R + ii omega L)) / (R^2 + omega^2 L^2)] = -(omega^2 L Phi_0) / (R^2 + omega^2 L^2) $
    なので、平均の力が求まります。
    $ chevron.l F chevron.r = -1 / 2 (omega^2 L) / (R^2 + omega^2 L^2) Phi_0 (dif Phi_0) / (dif z) $
    $Phi_0$ は高さとともに減るので $upright(d) Phi_0 \/ upright(d) z < 0$ で、平均の力は上向きです。

    #kotae[$chevron.l F chevron.r = -omega^2 L thin Phi_0 (upright(d) Phi_0 \/ upright(d) z) \/ {2 (R^2 + omega^2 L^2)}$（上向きが正）。$Phi_0$ が高さとともに減るので、上向き。]

    #strong[(2)]　#strong[$L = 0$ のとき]。(1) の式には $L$ がかかっているので、平均の力は0です。理由を、時刻を追って考えます。

    $L = 0$ なら、電流は起電力 $-partial Phi \/ partial t = omega Phi_0 sin omega t$ だけで決まり、$sin omega t$ に比例します。磁場は $cos omega t$ に比例するので、電流は磁場より4分の1周期遅れます。

    はじめの4分の1周期では、上向きの磁束が0まで減ります。電流は磁束を保とうとする向きに流れて、輪は引き寄せられます。次の4分の1周期では、磁束は下向きに増えていきます。電流は同じ向きのままで、こんどは下向きの磁束の増加を妨げるので、輪は押し上げられます。2つは同じ大きさなので、平均すると打ち消し合います（図2(a)）。

    #zu([2], fig2, [輪を通る磁束（緑の破線）、電流（橙）、力（紫、上向きが正）。(a) $L = 0$ では、押し上げる時間と引き下げる時間が同じだけある。(b) $omega L$ が $R$ よりずっと大きいと、電流はいつも磁束と逆の符号で、力はいつも上向き。])

    自己インダクタンスがあると、電流は起電力よりさらに遅れます。そのため、押し上げる時間のほうが長くなり、平均が上向きに残ります。輪を浮かせているのは、この遅れです。

    #strong[$omega L$ が $R$ よりずっと大きいとき]。(1) の分母の $R^2$ を無視すると
    $ chevron.l F chevron.r = -1 / (2 L) Phi_0 (dif Phi_0) / (dif z) = -(dif) / (dif z) ((Phi_0^2) / (4 L)) $
    なので、$U(z) = Phi_0^2 \/ (4 L)$ とおけば $-upright(d) U \/ upright(d) z$ の形になります。

    このとき $tilde(I) = -Phi_0 \/ L$ で、電流は $I = -(Phi_0 \/ L) cos omega t$ です。電磁石の磁束と輪自身の磁束の和 $Phi_0 cos omega t + L I$ は、いつも0です。電流のエネルギーの平均は、$cos^2 omega t$ の平均が $1 \/ 2$ であることから
    $ chevron.l 1 / 2 L I^2 chevron.r = 1 / 2 L times 1 / 2 (Phi_0 / L)^2 = (Phi_0^2) / (4 L) = U(z) $
    で、$U(z)$ とちょうど同じです。輪は、自分の電流のエネルギーの平均が小さくなる向き、つまり上へ押されます。

    #kotae[$L = 0$ では平均は0（電流が磁場より4分の1周期遅れ、引く時間と押す時間が打ち消し合う）。\ $omega L$ が $R$ よりずっと大きいと $U = Phi_0^2 \/ (4 L)$ で、輪の電流のエネルギーの平均に等しい。]

    #strong[(3)]　#strong[$z = 0$ の力]。$Phi_0 = Phi_"m" ee^(-z \/ h)$ を微分すると $upright(d) Phi_0 \/ upright(d) z = -Phi_0 \/ h$ なので
    $ chevron.l F chevron.r = (Phi_"m"^2) / (2 h) times (omega times omega L) / (R^2 + (omega L)^2) ee^(-2 z \/ h) $
    です。$omega = 2 pi times 50 approx 314$~rad/s です。分母は、2乗して足すと
    $ R^2 + (omega L)^2 = (16 + 4) times 10^(-10) = 2.0 times 10^(-9) thin Omega^2 $
    になります。$z = 0$ での力を $F_0$ とすると
    $ F_0 = (2.0 times 10^(-4))^2 / (2 times 0.050) times (314 times 2.0 times 10^(-5)) / (2.0 times 10^(-9)) = 4.0 times 10^(-7) times 3.14 times 10^6 approx 1.26 "N" $
    です。重力は $m g = 0.064 times 9.8 approx 0.627$~N なので、平均の力はその2.0倍で、輪は浮き上がります。

    #strong[浮いて止まる高さ]。平均の力 $F_0 ee^(-2 z \/ h)$ が $m g$ と等しくなる高さを $z_1$ とします。両辺の対数をとって
    $ z_1 = h / 2 ln F_0 / (m g) = (5.0 "cm") / 2 times ln 2.0 = 2.5 times 0.693 approx 1.7 "cm" $
    です。これより高いところでは力が重力より小さく、低いところでは大きいので、少しずれても、もとの高さへ戻す向きの力がはたらきます。

    #strong[冷やした輪]。抵抗が $1 \/ 4$ の $1.0 times 10^(-5) thin Omega$ になると、力の式の分母は
    $ R^2 + (omega L)^2 = (1 + 4) times 10^(-10) = 5.0 times 10^(-10) thin Omega^2 $
    で、これももとの $1 \/ 4$ です。ほかは変わらないので、力はどの高さでも4倍になります。$F_0 \/ (m g)$ は8.0になり、$ln 8 = 3 ln 2$ なので、高さは
    $ h / 2 ln 8 = 3 times h / 2 ln 2 approx 5.2 "cm" $
    で、ちょうど3倍です。

    #kotae[$z = 0$ の力は 1.3 N で、重力の2.0倍。浮いて止まる高さは 1.7 cm。\ 抵抗を $1 \/ 4$ にすると 5.2 cm で、3倍の高さ。]
  ]
  #verify(
    unit: [$omega^2 L \/ (R^2 + omega^2 L^2)$ の単位は、$omega times (omega L) \/ Omega^2$ とみて 1/(s·Ω) です。これに Wb²/m をかけると、Wb $=$ V·s から V²·s/(Ω·m) $=$ V·A·s/m $=$ J/m $=$ N になります。],
    limit: [$R -> infinity$（電流が流れない輪）では、平均の力は0に近づきます。$omega -> 0$（直流）でも0で、変わらない磁場では誘導電流が流れないことに合います。磁場が高さによらない（$upright(d) Phi_0 \/ upright(d) z = 0$）ときも0です。],
    number: [$z = 0$ での電流の振幅は $omega Phi_0 \/ sqrt(R^2 + omega^2 L^2) approx 1.4 times 10^3$~A です。1 V に満たない起電力（振幅 0.063 V）でも、抵抗がとても小さいので、大きな電流になります。もとの回路の式を時間の刻みで追い、力の平均を数値でとっても、1.26 N になります。],
  )
  #pitfall[
    #slip([輪の自己インダクタンスを無視して電流を求める], [直流を増やしていくときは、無視しても力の向きがわかります。交流では、押す時間と引く時間が打ち消し合うので、残るのは無視した分だけです。], [平均の力が0になり、輪が浮かないことになります。])
    #slip([平均を、振幅の積の半分 $abs(tilde(I)) abs(upright(d) Phi_0 \/ upright(d) z) \/ 2$ とする], [積の平均が振幅の積の半分になるのは、2つの振動の位相がそろっているときだけです。], [$z = 0$ の力が 2.8 N になります。同じ式で $L = 0$ としても0にならず、(2) と合わないことで気づけます。])
    #slip([力は $R^2$ に反比例するとみて、抵抗が $1 \/ 4$ なら16倍とする], [分母は $R^2 + omega^2 L^2$ で、$omega^2 L^2$ は冷やしても変わりません。], [高さが 8.7 cm になります。抵抗を0にしても、$z = 0$ の力はもとの5倍までしか増えないことを確かめると気づけます。])
  ]
  #further[
    抵抗を0とみなせる輪なら、力はもとの5倍で、浮く高さは $(h \/ 2) ln 10 approx 5.8$~cm です。そのとき輪は、自分を通る磁束をいつも0に保ちます。ある温度より低いと抵抗が0になる物質は、第54巻第4節「超伝導の現象」で扱います。
  ]
]
