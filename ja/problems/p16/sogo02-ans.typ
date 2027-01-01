#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：渦とともに動く立場の流線（z 軸を含む断面、a = 1）。
// 中：s²(1 − s² − z²) = C（C の最大は 1/4）。z = zm sin t、s² = (w ± √(w² − 4C))/2（w = 1 − z²）で閉じた曲線になる。
// 外：s²(1 − 1/r³) = C'。z ごとに s を2分法で求める。
#let fig2 = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: 1, fill: c.blue-l, stroke: (paint: c.ink, thickness: 1pt))
  line((0, -1.75), (0, 1.75), stroke: st)
  content((0.05, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  arr((0, 1.7), (0, 1.8), color: c.sub, w: 0.5pt, s: 0.4)
  for q in (0.88, 0.55, 0.2) {
    let C = q / 4
    let zm = calc.sqrt(1 - 2 * calc.sqrt(C))
    let g(t, sg) = {
      let z = zm * calc.sin(t)
      let w = 1 - z * z
      let d = calc.sqrt(calc.max(0, w * w - 4 * C))
      let s2 = (w + (if calc.cos(t) >= 0 { d } else { -d })) / 2
      (sg * calc.sqrt(s2), z)
    }
    for sg in (1, -1) {
      line(..range(121).map(i => g(i * calc.pi / 60, sg)), close: true, stroke: (paint: c.blue, thickness: 0.9pt))
      // 軸に近い側（t = π）で上向き、球面に近い側（t = 0）で下向き
      arr(g(calc.pi + 0.06, sg), g(calc.pi - 0.06, sg), color: c.blue, w: 0.9pt, s: 0.55)
      arr(g(0.06, sg), g(-0.06, sg), color: c.blue, w: 0.9pt, s: 0.55)
    }
  }
  for sg in (1, -1) {
    circle((sg * calc.sqrt(0.5), 0), radius: 0.035, fill: c.red, stroke: none)
  }
  circle((0, 1), radius: 0.035, fill: c.red, stroke: none)
  circle((0, -1), radius: 0.035, fill: c.red, stroke: none)
  // 外の流線
  let sout(z, C) = {
    let lo = if calc.abs(z) < 1 { calc.sqrt(1 - z * z) } else { 0 }
    let hi = 4.0
    for _ in range(36) {
      let m = (lo + hi) / 2
      let r = calc.sqrt(m * m + z * z)
      if m * m * (1 - 1 / (r * r * r)) < C { lo = m } else { hi = m }
    }
    (lo + hi) / 2
  }
  for C in (0.06, 0.45, 1.4) {
    for sg in (1, -1) {
      line(..range(71).map(i => { let z = 1.7 - 3.4 * i / 70; (sg * sout(z, C), z) }), stroke: (paint: c.orange, thickness: 0.9pt))
      arr((sg * sout(1.3, C), 1.3), (sg * sout(1.2, C), 1.2), color: c.orange, w: 0.9pt, s: 0.55)
    }
  }
  // 名前
  line((calc.sqrt(0.5), 0), (1.75, -0.35), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.79, -0.35), anchor: "west", lab(size: 8.5pt, fill: c.red)[$s = a \/ sqrt(2)$、$z = 0$ の円])
  line((0, 1), (1.75, 1.0), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.79, 1.0), anchor: "west", lab(size: 8.5pt, fill: c.red)[$z = plus.minus a$ の点])
})

// 図3：(3) の道。z 軸を上へ、経線を下へ
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line(..range(41).map(i => (R * calc.sin(i * calc.pi / 40), R * calc.cos(i * calc.pi / 40))), close: true, fill: c.orange-l, stroke: none)
  curve(t => (R * calc.sin(t), R * calc.cos(t)), 0, calc.pi, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  line((0, -R), (0, R), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((0, -0.1), (0, 0.12), color: c.blue, w: 1.2pt, s: 0.7)
  arr((R * calc.sin(1.5), R * calc.cos(1.5)), (R * calc.sin(1.64), R * calc.cos(1.64)), color: c.blue, w: 1.2pt, s: 0.7)
  line((0, R), (0, R + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, R + 0.38), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  // φ̂ は紙面の裏へ
  let p = (0.62, 0.28)
  circle(p, radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 0.8pt))
  line((p.at(0) - 0.07, p.at(1) - 0.07), (p.at(0) + 0.07, p.at(1) + 0.07), stroke: (paint: c.red, thickness: 0.8pt))
  line((p.at(0) - 0.07, p.at(1) + 0.07), (p.at(0) + 0.07, p.at(1) - 0.07), stroke: (paint: c.red, thickness: 0.8pt))
  content((0.62, 0.1), anchor: "north", lab(size: 8.5pt, fill: c.red)[$op("rot") bold(v)$])
  content((-0.1, 0.05), anchor: "east", lab(size: 8.5pt, fill: c.blue)[軸を上へ])
  content((R + 0.12, -0.1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[経線を下へ])
})

#solution([2], level: "sogo", title: [球の形をした渦], aim: [渦のある球の中と、渦なしの球の外の流れを作ってつなぎ、流れの全体が球の中の渦から組み立てられることを、循環で確かめること。], fuda: "16", back: [第2節の羽根車、第3節のストークスの定理、第4節のベクトルポテンシャル、第5・6節の円筒座標と球座標の式、第7節のヘルムホルツの定理])[
  #plan[
    球の中は、円筒座標の回転の式を2回使えば、速度と回転が出ます。球面の上のことは、$s = a sin theta$、$z = a cos theta$ とおいて調べます。

    球の外は、渦なし・湧き出しなしなので、ラプラシアンが0になるポテンシャルを探します。2つの条件（球面と遠く）で、残った定数を決めます。

    最後に、速度を球面でつないで $k$ を決め、立場を変えて循環を調べます。
  ]
  #solve[
    #strong[(1)]　#strong[速度]。$bold(A)$ の成分は $A_phi = k s (a^2 - s^2 - z^2)$ だけで、$phi$ によりません。円筒座標の回転の式で残るのは、次の2つです。
    $ v_s &= -(partial A_phi) / (partial z) = 2 k s z \
      v_z &= 1 / s (partial (s A_phi)) / (partial s) = k / s (partial) / (partial s) (a^2 s^2 - s^4 - s^2 z^2) = 2 k (a^2 - z^2 - 2 s^2) $

    #strong[発散]。$bold(v)$ は回転の形で書けています。どんな場でも、回転の発散は0です。

    #strong[球面]。球面に垂直な成分は、$hat(bold(r)) = (s thin hat(bold(s)) + z bold(e)_z) \/ r$ との内積です。$s^2 + z^2 = r^2$ を使ってまとめます。
    $ v_r = (s v_s + z v_z) / r = (2 k z) / r (s^2 + a^2 - z^2 - 2 s^2) = (2 k z) / r (a^2 - r^2) $
    $r = a$ では0なので、水は球面を通り抜けません。

    #kotae[円筒座標の回転の式から示せる。回転の発散はいつも0。球面に垂直な成分は $2 k z (a^2 - r^2) \/ r$ で、$r = a$ では0。]

    #strong[(2)]　$bold(v)$ は $s$ 成分と $z$ 成分だけで、$phi$ によりません。回転で残るのは $hat(bold(phi))$ 成分だけです。
    $ (op("rot") bold(v))_phi = (partial v_s) / (partial z) - (partial v_z) / (partial s) = 2 k s - (-8 k s) = 10 k s $

    羽根車の角速度は、回転の、軸の向きの成分の半分です。軸を回転と同じ $hat(bold(phi))$ の向きに向けると、いちばん速く、$5 k s$ で回ります。$s$ がいちばん大きいのは、球の「赤道」（$z = 0$、$s = a$）なので、そのすぐ内側に置きます。球面をまたいで置くと、腕が渦のない外の水（(5)）にもかかり、これより遅くなります。

    #kotae[$op("rot") bold(v) = 10 k s thin hat(bold(phi))$。いちばん速いのは、赤道（$z = 0$、$s = a$）のすぐ内側に、軸を $hat(bold(phi))$ の向き（赤道にそう向き）に向けて置いたときで、角速度は $5 k a$。]

    #strong[(3)]　#strong[球面の上の速度]。$s = a sin theta$、$z = a cos theta$ を (1) の式に入れます。
    $ v_s = 2 k a^2 sin theta cos theta, quad v_z = 2 k a^2 (1 - cos^2 theta - 2 sin^2 theta) = -2 k a^2 sin^2 theta $
    $hat(bold(theta)) = cos theta thin hat(bold(s)) - sin theta thin bold(e)_z$ なので、まとめると $bold(v) = 2 k a^2 sin theta thin hat(bold(theta))$ です。

    #strong[線積分]。$z$ 軸の上では、$s = 0$ なので $v_z = 2 k (a^2 - z^2)$ です。経線の上では、$theta$ が0から $pi$ まで増える向きに進み、小さな変位は $a dif theta thin hat(bold(theta))$ です。
    $ integral_(-a)^a 2 k (a^2 - z^2) dif z = 8 / 3 k a^3, quad integral_0^pi 2 k a^2 sin theta dot a dif theta = 4 k a^3 $
    合わせて $(8 \/ 3 + 4) k a^3 = (20 \/ 3) k a^3$ です。

    #strong[面積分]。この道を縁とする半円板をとります（図2）。縁は、$z$ の向きから $s$ の向きへ回るので、右手の関係にある法線は $bold(e)_z times hat(bold(s)) = hat(bold(phi))$ です。半円板の面要素は、断面の中の極座標 $(r, theta)$ で $r dif r dif theta$、$s = r sin theta$ なので
    $ integral_0^pi integral_0^a 10 k r sin theta dot r dif r dif theta = 10 k dot a^3 / 3 dot 2 = 20 / 3 k a^3 $
    となり、線積分と一致します。

    #zu([2], fig3, [(3) の道（青）と、それを縁とする半円板（橙）。回転は $hat(bold(phi))$ の向き、つまり紙面の表から裏への向き（赤）で、縁の向きと右手の関係にある。])

    #kotae[線積分は、軸の上の $8 k a^3 \/ 3$ と経線の $4 k a^3$ の和。面積分は $10 k s$ を半円板で積分したもの。どちらも $20 k a^3 \/ 3$。]

    #strong[(4)]　#strong[速度が0の点]。$v_s = 2 k s z = 0$ から、$s = 0$ か $z = 0$ です。
    - $s = 0$ のとき、$v_z = 2 k (a^2 - z^2) = 0$ から $z = plus.minus a$ です。
    - $z = 0$ のとき、$v_z = 2 k (a^2 - 2 s^2) = 0$ から $s = a \/ sqrt(2)$ です。

    #strong[流線]。$psi = s^2 (a^2 - r^2) = s^2 (a^2 - s^2 - z^2)$ とおきます。偏微分を、速度の成分と見比べます。
    $ (partial psi) / (partial s) = 2 s (a^2 - z^2 - 2 s^2) = s / k v_z, quad (partial psi) / (partial z) = -2 s^2 z = -s / k v_s $
    速度にそって進むときの $psi$ の変わる割合は、多変数の連鎖律から $bold(v) dot nabla psi$ です。
    $ bold(v) dot nabla psi = v_s dot s / k v_z + v_z dot (-s / k v_s) = 0 $
    流線にそって進んでも $psi$ は変わらないので、流線の上で一定です。

    $psi$ は、$z$ 軸の上と球面の上で0、そのあいだで正です。$z = 0$ では $s^2 (a^2 - s^2)$ で、$s = a \/ sqrt(2)$ のときにいちばん大きくなります。だから、$psi$ が一定の線は、円 $s = a \/ sqrt(2)$ の切り口を囲む閉じた曲線です。水は、軸の近くを上がり、球面の近くを下がって回ります（図3の青）。

    #zu([3], fig2, [渦とともに動く立場の流線。青は球の中、橙は球の外（(5) の流れ）。赤い点では速度が0。下向きに流れてきた外の水は、球をよけて流れ、球の中の水は中で回り続ける。])

    #kotae[速度が0なのは、$z$ 軸の上の2点 $z = plus.minus a$ と、円 $z = 0$、$s = a \/ sqrt(2)$。流線は、この円の切り口を囲む閉じた曲線（図3）。]

    #strong[(5)]　#strong[$f$ の方程式]。湧き出しなしの条件は $op("div") (-nabla Phi) = 0$、つまり $nabla^2 Phi = 0$ です。渦なしの条件は、$bold(v) = -nabla Phi$ と書いたことで満たされています。$Phi = f(r) cos theta$ を入れると、$theta$ で微分する項は次のようになります。
    $ 1 / (r^2 sin theta) (partial) / (partial theta) (-f sin^2 theta) = -(2 f) / r^2 cos theta $
    $r$ で微分する項と合わせて $cos theta$ で割ると、$f$ の方程式になります。
    $ f'' + 2 / r f' - 2 / r^2 f = 0 $

    左辺は、ちょうど $f' + 2 f \/ r$ の微分になっています。だから、$f' + 2 f \/ r$ は一定です。この量は $(r^2 f)' \/ r^2$ とも書けます。一定の値を $3 alpha$ とおき、もう1回積分します（$beta$ は積分で出てくる定数です）。
    $ (r^2 f)' = 3 alpha r^2, quad r^2 f = alpha r^3 + beta, quad f = alpha r + beta / r^2 $
    #strong[定数を決める]。速度の2つの成分は
    $ v_r = -(partial Phi) / (partial r) = -(alpha - (2 beta) / r^3) cos theta, quad v_theta = -1 / r (partial Phi) / (partial theta) = (alpha + beta / r^3) sin theta $
    です。遠くでは $Phi$ は $alpha r cos theta = alpha z$ に、速度は $-alpha bold(e)_z$ に近づくので、$alpha = U$ です。球面では $v_r = 0$ なので、$beta = U a^3 \/ 2$ です。これで、求める $Phi$ が得られました。

    #kotae[$f'' + 2 f' \/ r - 2 f \/ r^2 = 0$ の解は $f = alpha r + beta \/ r^2$。遠くの条件から $alpha = U$、球面の条件から $beta = U a^3 \/ 2$。]

    #strong[(6)]　球面に垂直な成分は、内でも外でも0なので、もうつながっています。球面にそう成分は、外では (5) の $v_theta$ で $r = a$ とおいて $(U + U \/ 2) sin theta = (3 \/ 2) U sin theta$、内では (3) から $2 k a^2 sin theta$ です。2つはどちらも $sin theta$ に比例するので、係数をそろえるだけで、球面のどこでもつながります。
    $ 2 k a^2 = 3 / 2 U quad "より" quad k = (3 U) / (4 a^2) $

    #kotae[$k = 3 U \/ (4 a^2)$。球面の上の速さは $(3 \/ 2) U sin theta$。]

    #strong[(7)]　渦とともに動く立場では、遠くの水の速度は $-U bold(e)_z$ です。遠くの水を止めて見るには、すべての速度に $U bold(e)_z$ を足します。止まっていた渦の全体は、$+z$ の向きに速さ $U$ で進むことになります。

    球の中心の水は、渦とともに動く立場では $2 k a^2 bold(e)_z = (3 \/ 2) U bold(e)_z$ で動いています。足し合わせると $(5 \/ 2) U bold(e)_z$ です。

    #kotae[渦が進む速さの $5 \/ 2$ 倍で、渦が進む向き（$+z$ の向き）。]

    #strong[(8)]　#strong[球の中の分]。$z$ 軸の上の速度は、$2 k (a^2 - z^2) + U$ です。$8 k a^3 \/ 3 = 2 U a$ を使います。
    $ integral_(-a)^a (2 k (a^2 - z^2) + U) dif z = 2 U a + 2 U a = 4 U a $

    #strong[球の外の分]。$z$ 軸の上（$z > a$）では $theta = 0$ なので、$v_z = v_r = -U (1 - a^3 \/ z^3)$ です。$U$ を足すと、$U a^3 \/ z^3$ が残ります。$z < -a$ でも同じように $U a^3 \/ abs(z)^3$ なので、2つの部分は等しくなります。
    $ 2 integral_a^infinity (U a^3) / z^3 dif z = 2 dot (U a) / 2 = U a $

    #strong[遠くを回る分]。$U bold(e)_z$ を足すと、$Phi$ の $U r cos theta$ の項が打ち消され、速度は $1 \/ r^3$ に比例して小さくなります。半径 $R$ の半円の長さは $pi R$ なので、半円上の線積分は $1 \/ R^2$ の程度で、$R$ を大きくすると0になります。

    合わせて $5 U a$ です。(3) の循環は、$k$ を入れると $(20 \/ 3) dot (3 U \/ (4 a^2)) dot a^3 = 5 U a$ で、同じです。大きな道を縁とする半平面のうち、回転が0でないのは球の中の半円板だけなので、ストークスの定理からも、2つは等しくなるはずです。

    #strong[ヘルムホルツの定理]。遠くの水が止まって見える立場では、速度は遠くで $1 \/ r^3$ に比例して0に近づきます。定理が求める「$1 \/ r^2$ 程度か、それより速い」を満たすので、流れは発散と回転から組み立てられます。

    発散はどこでも0なので、発散から作る勾配の部分はありません。残るのは、回転から作るベクトルポテンシャルの部分です。
    $ bold(v) = op("rot") bold(A)', quad bold(A)' (bold(r)) = 1 / (4 pi) integral (op("rot")' bold(v)(bold(r)')) / (|bold(r) - bold(r)'|) dif V' $
    回転は球の外では0なので、積分で値が残るのは球の中だけです。球面では速度がつながっているので、球面の上だけに集まった渦もありません。だから、球の外に広がる流れも、すべて、球の中の渦 $10 k s thin hat(bold(phi))$ が作っています。

    #kotae[球の中 $4 U a$、外 $U a$、遠く0で、循環は $5 U a = 20 k a^3 \/ 3$。\ 発散はどこでも0、回転は球の中だけにあり、速度は遠くで十分速く0になる。だから、流れの全体が、球の中の回転の体積積分から組み立てられる。]
  ]
  #verify(
    unit: [$k a^2$ が速度なので、$k$ の単位は 1/(m·s) です。回転 $10 k s$ は 1/s、循環 $k a^3$ と $U a$ は m²/s で、そろっています。],
    limit: [(5) で $a -> 0$ とすると $Phi -> U r cos theta = U z$ で、球がないときの一様な流れ $-U bold(e)_z$ に戻ります。],
    number: [円 $z = 0$、$s = a \/ sqrt(2)$ の中を上へ通る流量を、2通りで求めます。$v_z$ の面積分は
      $ integral_0^(a\/sqrt(2)) 2 k (a^2 - 2 s^2) dot 2 pi s dif s = 4 pi k (a^4 / 4 - a^4 / 8) = 1 / 2 pi k a^4 $
      です。$bold(A)$ の循環は $2 pi s A_phi = 2 pi k s^2 (a^2 - s^2) = 2 pi k dot (a^2 \/ 2)^2$ で、同じ値です。],
  )
  #pitfall[
    #slip([(2) で、羽根車の角速度を $10 k a$ とする], [羽根車の角速度は、回転の半分です。], [剛体の回転で試すと、流れ全体の角速度 $omega$ に対して回転は $2 omega$ です。羽根車が、いっしょに回る流れの2倍の速さで回ることになって、気づけます。])
    #slip([(5) で、$theta$ の項を忘れて $(r^2 f')' = 0$ とする], [$cos theta$ も位置によって変わるので、角の項が残ります。], [解が $f = C_1 + C_2 \/ r$ となり、一様な流れの $f = U r$ が含まれません。遠くの条件を満たせないことで気づけます。])
    #slip([(7) で $U$ を引いて、$(3 \/ 2) U - U = U \/ 2$ とする], [遠くの水を止めるには、$-U bold(e)_z$ を打ち消す $+U bold(e)_z$ を足します。], [遠くの水の速度を同じ計算で求めると $-2 U bold(e)_z$ で、止まらないことで気づけます。])
  ]
  #further[
    (8) の循環を $Gamma$ と書くと、渦の進む速さは $U = Gamma \/ (5 a)$ です。同じ大きさなら、渦が強いほど速く進みます。粘りけのない水では、この $Gamma$ が時間がたっても変わらないことを、第59巻第5節「渦度と循環定理」で学びます。
  ]
]
