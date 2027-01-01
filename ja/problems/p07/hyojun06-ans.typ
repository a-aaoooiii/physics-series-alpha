#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：慣性系で見た図。h/R = 0.2 で描く（cos β = 0.8、β = 36.87°、tan β = 0.75 rad = 42.97°）
#let fig-inertial = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 4.2
  let be = 36.87deg
  let ga = 42.97deg
  let pt(a, rr) = (rr * calc.sin(a), -rr * calc.cos(a))
  let P = (0, -0.8 * R)
  let Q = pt(be, R)
  let F = (0, -R)
  let G = pt(ga, R)
  arc((0, 0), start: 250deg, stop: 332deg, radius: R, anchor: "origin", stroke: (paint: c.ink, thickness: 1.1pt))
  line((0, 0), F, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.1, 0.05), anchor: "south-east", lab(size: 8pt)[O])
  // 物体の道すじ
  arr(P, Q, color: c.orange, w: 1.4pt)
  circle(P, radius: 0.08, fill: c.orange, stroke: none)
  content((P.at(0) - 0.12, P.at(1) + 0.02), anchor: "east", lab(size: 8pt, fill: c.orange)[P（はなした点）])
  line((0, P.at(1) + 0.16), (0.16, P.at(1) + 0.16), (0.16, P.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  circle(Q, radius: 0.08, fill: c.orange, stroke: none)
  content(pt(be, R + 0.28), lab(size: 8.5pt, fill: c.orange)[Q])
  // 床の点
  circle(F, radius: 0.07, fill: c.blue, stroke: none)
  content((-0.12, -R - 0.08), anchor: "north-east", lab(size: 8pt, fill: c.blue)[F（はじめの真下の床の点）])
  circle(G, radius: 0.07, fill: c.blue, stroke: none)
  content((G.at(0) + 0.14, G.at(1) - 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[F′（物体が届いたときの、F の位置）])
  curve(t => pt(t * ga, R + 0.62), 0.32, 0.93, n: 40, stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content(pt(0.6 * ga, R + 0.72), anchor: "north-west", lab(size: 8pt, fill: c.blue)[床の点は、$R omega t = R tan beta$ だけ動く])
  // 角 β、長さ
  arc((0, 0), start: -90deg, stop: -90deg + be, radius: 0.85, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(pt(be / 2, 1.1), lab(size: 8.5pt)[$beta$])
  content((-0.1, -1.75), anchor: "east", lab(size: 8.5pt)[$R - h$])
  content((0.5 * Q.at(0) + 0.25, 0.5 * Q.at(1) + 0.05), anchor: "west", lab(size: 8.5pt)[$R$])
  content((1.0, P.at(1) + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$R sin beta$])
})

#solution([6], level: "hyojun", title: [回る宇宙ステーションの中で、物を落とす], aim: [同じ運動を、慣性系の幾何と、回転座標系のコリオリ力の2つの立場から計算し、近似で一致することを確かめること。], fuda: "7-5, 7-7, 7-8, 2-4", back: [第5節の慣性系、第7節の遠心力とコリオリ力、第8節の落とした物体のずれ、第2巻第4節のテイラー展開])[
  #plan[
    慣性系から見ると、はなしたあとの物体には力がはたらかないので、運動はまっすぐで、図形の問題になります。床のほうは円を描いて回るので、「物体が床のどこに届くか」と「そのとき、はじめの床の点がどこまで動いたか」を別々に求めて、差をとります。回る座標系では、遠心力で「落ち」、コリオリ力で横へずれる、と見ます。
  ]
  #solve[
    #strong[(1)]　床での遠心力による加速度は $omega^2 R$ です。これが $g$ に等しいので、$omega$ は次の値になります。
    $ omega = sqrt(g / R) = sqrt(9.8 / 100) = sqrt(0.098) approx 0.313 "rad/s" $

    はなす前の物体は、慣性系から見ると、軸から $R - h$ の円を速さ $omega (R - h)$ で回っています。はなしたあとは力がはたらかないので、物体は、はなした瞬間の速度のまま、円の接線の向きにまっすぐ進みます（図2）。

    はなした点を P、床に届く点を Q とします。三角形 OPQ は、P のところが直角で、OP $= R - h$、OQ $= R$ です。$cos beta = (R - h) \/ R$ なので、角 POQ が $beta$ で、進む距離は PQ $= R sin beta$ です。速さは $omega (R - h) = omega R cos beta$ なので、かかる時間は
    $ t = (R sin beta) / (omega R cos beta) = (tan beta) / omega approx 0.203 / 0.313 approx 0.649 "s" $
    です。地上で 2.0 m 落ちる時間 $sqrt(2 h \/ g) approx 0.639$~s と、ほとんど同じです。
    #kotae[$omega approx 0.313$~rad/s。慣性系から見ると、一定の速さでまっすぐ進む。時間は $tan beta \/ omega approx 0.649$~s。]

    #zu([2], fig-inertial, [慣性系から見た運動（$h$ は大きく描いてある）。物体は、P から、床に届く点 Q までまっすぐ進む。そのあいだに、はじめに真下にあった床の点は F から F′ まで回り、Q を追いこしている。])

    #strong[(2)]　物体が床に届く点 Q は、軸のまわりに、はじめの向きから角 $beta$ だけ回った向きにあります。F から床に沿って測ると $R beta$ です。同じ時間に、はじめに真下にあった床の点は、角 $omega t = tan beta$ だけ回ります。床に沿って測ると $R tan beta$ です。

    $0 < beta < pi \/ 2$ では $tan beta > beta$ なので、床の点のほうが先まで進んでいます。したがって、物体は、その床の点より後ろに、つまり回る向きと逆の側に届きます。その距離は、次のとおりです。
    $ R (tan beta - beta) approx 100 times (0.203059 - 0.200335) = 0.2724 "m" $
    #kotae[回る向きと逆の向きに、$R (tan beta - beta) approx 0.272$~m。]

    #strong[(3)]　まず、$beta$ を $h$ で表します。$h$ が $R$ に比べて小さいと $beta$ も小さいので、$cos beta$ を2次まで展開して、$cos beta = 1 - h \/ R$ と比べます。
    $ 1 - beta^2 / 2 approx 1 - h / R quad "より" quad beta approx sqrt((2 h) / R) $

    次に、$tan beta$ を3次まで展開します。$f(beta) = tan beta$ とおくと、微分は $1 \/ cos^2 beta$、つまり $1 + tan^2 beta$ なので、$f' = 1 + f^2$ です。これをくり返し微分すると
    $ f'' = 2 f f', quad f''' = 2 f'^2 + 2 f f'' $
    です。$f(0) = 0$ なので、$f'(0) = 1$、$f''(0) = 0$、$f'''(0) = 2$ となり
    $ tan beta approx beta + 2 / (3 !) beta^3 = beta + beta^3 / 3 $
    です。1次の項は $tan beta - beta$ で打ち消し合うので、3次の項まで必要でした。ずれは $R beta^3 \/ 3$ です。

    最後に、これを $omega$、$g$、$t_0$ で書き直します。$g = omega^2 R$ なので、$1 \/ R$ は $omega^2 \/ g$ に等しく、$beta$ は
    $ beta approx sqrt((2 h) / R) = omega sqrt((2 h) / g) = omega t_0 $
    と書けます。これを入れて、$omega^2 R$ を $g$ に戻すと
    $ (R beta^3) / 3 approx (R omega^3 t_0^3) / 3 = 1 / 3 omega (omega^2 R) t_0^3 = 1 / 3 omega g t_0^3 $
    です。値は、$beta approx sqrt(2 h \/ R) = sqrt(0.040) = 0.20$ を使うと
    $ (R beta^3) / 3 = (100 times 0.20^3) / 3 approx 0.267 "m" $
    で、(2) の 0.272 m より約 2% 小さいだけです。
    #kotae[ずれは $(1 \/ 3) omega g t_0^3 approx 0.267$~m。(2) の値との差は約 2%。]

    #strong[(4)]　ステーションといっしょに回る座標系では、物体には遠心力とコリオリ力がはたらきます。$h$ は $R$ に比べて小さいので、落ちるあいだの遠心力の加速度は、ほぼ $g$ のままです。物体は、軸から遠ざかる向き（人にとっての下）へ、速さ $g t$ で落ちます。

    図1のように反時計回りに回る座標系では、コリオリ力は、動く向きの右にはたらきます。図1で、軸から遠ざかる向き（下）へ動く物体の右は、紙面の左、つまり回る向きと逆です。加速度の大きさは $2 omega v = 2 omega g t$ です。はじめの横向きの速度と位置は0なので、時刻で2回積分すると、横向きの速度と、ずれは、順に
    $ integral_0^t 2 omega g s dif s = omega g t^2, quad integral_0^t omega g s^2 dif s = 1 / 3 omega g t^3 $
    です。落ちる時間は $t_0 = sqrt(2 h \/ g)$ なので、ずれは回る向きと逆に $(1 \/ 3) omega g t_0^3$ で、(3) と一致します。

    地球の赤道で物を落としたときの東へのずれも、$omega$ を地球の自転の角速度として、同じ形の $(1 \/ 3) omega g t_0^3$ です（北緯 $lambda$ では、これに $cos lambda$ がかかります）。違うのは向きです。

    向きの違いは、「落ちる」向きから来ます。地球の上では、落ちる物体は回転の軸に近づきます。ステーションの中では、落ちる物体は軸から遠ざかります。コリオリ力 $-2 m bold(omega) times bold(v)'$ は、速度の向きが逆になると向きも逆になるので、ずれの向きも逆になります。

    慣性系で言うと、こうなります。地球の上では、高いところほど軸から遠く、自転による速さが大きいので、落とした物体は地面より先へ進みます。ステーションでは、高いところほど軸に近く、回る速さが小さいので、落とした物体は床に遅れます。
    #kotae[落ちる向きが、地球では軸へ近づく向き、ステーションでは軸から遠ざかる向き。速度が逆向きなので、コリオリ力も逆向きになる。]
  ]
  #verify(
    unit: [$omega g t_0^3$ は（1/s）×（m/s²）×（s³）で m です（rad は単位のない数です）。$R (tan beta - beta)$ も m です。],
    limit: [$h -> 0$ では $beta -> 0$ で、ずれは0に近づきます。また、床での加速度 $g$ を変えずに $R$ を大きくすると、$omega = sqrt(g \/ R)$ が小さくなり、ずれも0に近づきます。とても大きなステーションほど、中の様子は地上に近づきます。],
    number: [図の幾何だけでも桁を確かめます。物体は角 $beta$ で約 20.03 m、床の点は約 20.31 m 動き、差は約 0.27 m です。どちらも 20 m ほど動くのに、差はその 1% ほどしかありません。],
  )
  #pitfall[
    #slip([速さの差に時間をかけて、$omega h t approx 0.41$~m と答える], [はじめから速さ $omega h$ でずれていくと考えています。ステーションから見ると、横向きの速度は、はなした瞬間には0で、(4) のとおり $omega g t^2$ で少しずつ増えていきます。], [ずれの向きは合うので、気づきにくい誤りです。$h = (1 \/ 2) g t_0^2$ を入れて (3) と比べると、ちょうど 1.5 倍になっていることがわかります。])
    #slip([$tan beta$ と $beta$ を3桁に丸めて $100 times (0.203 - 0.200) = 0.3$~m とする], [近い数どうしの引き算では、上の桁が消えて、丸めた誤差が目立ちます。], [残った数字が「3」の1桁だけになっていることから気づけます。(3) のように、引き算をしたあとの式を作っておくと、この心配がなくなります。])
  ]
  #further[
    床の上を、回る向きと逆に速さ $omega R approx 31$~m/s で走ると、慣性系からは止まって見えるので、足が床を離れると、もう「落ちる」ことがなくなります。
  ]
]
