#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 速度と、まっすぐ飛ぶときの最も近づく点（1 cm = 1 km）。(b) B の速度と加速度
#let fig-read = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a) O = (0,0)、P = (5,0)。v = (−200, 150) → 単位 (−0.8, 0.6)。最も近い点 H = P + 4(−0.8, 0.6) = (1.8, 2.4)
  let s = 0.92
  let P = (5 * s, 0)
  let H = (1.8 * s, 2.4 * s)
  line((-0.3, 0), (5 * s + 1.1, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line(P, (0.9 * s, 3.075 * s), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((0, 0), H, stroke: (paint: c.green, thickness: 0.9pt))
  // 直角の印
  let w = 0.16
  line((H.at(0) - 0.6 * w, H.at(1) - 0.8 * w), (H.at(0) - 0.6 * w + 0.8 * w, H.at(1) - 0.8 * w - 0.6 * w), (H.at(0) + 0.8 * w, H.at(1) - 0.6 * w), stroke: (paint: c.green, thickness: 0.6pt))
  content((0.75 * s, 1.3 * s), anchor: "south-east", lab(size: 8pt, fill: c.green)[3.0 km])
  content((2.95 * s, 1.75 * s), anchor: "south-west", lab(size: 8pt, fill: c.sub)[4.0 km])
  content((2.2 * s, -0.08), anchor: "north", lab(size: 8pt)[$r = 5.0$~km])
  // 速度（1 cm = 125 m/s）
  let k = 0.0085
  arr(P, (P.at(0) - 200 * k, 0), color: c.red, w: 1.2pt)
  arr(P, (P.at(0), 150 * k), color: c.blue, w: 1.2pt)
  arr(P, (P.at(0) - 200 * k, 150 * k), color: c.ink, w: 1.5pt)
  line((P.at(0) - 200 * k, 0), (P.at(0) - 200 * k, 150 * k), (P.at(0), 150 * k), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((P.at(0) - 1.0, 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[$-200$])
  content((P.at(0) + 0.08, 0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[$150$])
  circle((0, 0), radius: 0.08, fill: c.ink, stroke: none)
  circle(P, radius: 0.08, fill: c.orange, stroke: none)
  content((0, -0.12), anchor: "north", lab(size: 8pt)[レーダー])
  content((P.at(0), -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[飛行機])
  content((2.2, -0.95), anchor: "north", lab(size: 8pt)[(a) 速度と、A の道筋])
  // (b)
  let Q = (9.6, 1.55)
  let kv = 0.0068
  let ka = 0.125
  arr(Q, (Q.at(0) - 200 * kv, Q.at(1) + 150 * kv), color: c.ink, w: 1.5pt)
  arr(Q, (Q.at(0) - 4.5 * ka, Q.at(1) - 12 * ka), color: c.purple, w: 1.5pt)
  // 成分：進む向き −3.6、垂直 12.3（進む向きを左へ 90° 回した向き (−0.6, −0.8)）
  let N = (Q.at(0) - 0.6 * 12.3 * ka, Q.at(1) - 0.8 * 12.3 * ka)
  let Tt = (Q.at(0) + 0.8 * 3.6 * ka, Q.at(1) - 0.6 * 3.6 * ka)
  let A = (Q.at(0) - 4.5 * ka, Q.at(1) - 12 * ka)
  line(N, A, Tt, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr(Q, N, color: c.green, w: 1.1pt)
  arr(Q, Tt, color: c.green, w: 1.1pt, s: 0.4)
  circle(Q, radius: 0.08, fill: c.orange, stroke: none)
  content((Q.at(0) - 200 * kv - 0.05, Q.at(1) + 150 * kv), anchor: "east", lab[$bold(v)$])
  content((A.at(0) + 0.1, A.at(1) - 0.02), anchor: "west", lab(fill: c.purple)[$bold(a)$（B）])
  content((N.at(0) - 0.08, N.at(1) + 0.05), anchor: "east", lab(size: 8pt, fill: c.green)[$12.3$])
  content((Tt.at(0) + 0.08, Tt.at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$-3.6$])
  content((9.3, -0.95), anchor: "north", lab(size: 8pt)[(b) B の加速度])
})

#solution([5], level: "hyojun", title: [レーダーの画面から、飛行機の動きを読む], aim: [$r$ と $phi$ の変わる割合から、本当の速度と加速度を組み立てること。向きの変わる単位ベクトルを、忘れずに数えること。], fuda: "6-4, 4-2", back: [第6巻第4節の極座標の速度と加速度、第4巻第2節の内積])[
  #plan[
    画面に出るのは $r$ と $phi$ の数字ですが、飛行機の動きを決めるのは、速度と加速度のベクトルです。極座標の速度の式 $bold(v) = r' bold(e)_r + r phi' bold(e)_phi$ と、加速度の式
    $ bold(a) = (r'' - r phi'^2) bold(e)_r + (2 r' phi' + r phi'') bold(e)_phi $
    に数を入れれば、この瞬間のベクトルがわかります。

    加速度が0なら、まっすぐ一定の速さで飛んでいます。そのときの最も近い点は、直角三角形で求まります。
  ]
  #solve[
    #strong[(1)]　長さを m にそろえます。$r = 5000$~m なので
    $ r' = -200 "m/s", quad r phi' = 5000 times 0.030 = 150 "m/s" $
    で、この2つが速度の $bold(e)_r$ 成分と $bold(e)_phi$ 成分です。2つの向きは直交しているので、速さは
    $ abs(bold(v)) = sqrt((-200)^2 + 150^2) = sqrt(62500) = 250 "m/s" $
    です。成分の比は $4 : 3$ で、飛行機は、レーダーに近づきながら、$phi$ の増える向きへ動いています。図2(a) は、$bold(e)_r$ の向きを右、$bold(e)_phi$ の向きを上にとって描いたものです。
    #kotae[$bold(e)_r$ 成分 $-200$~m/s、$bold(e)_phi$ 成分 150 m/s、速さ 250 m/s。図は図2(a)。]
    #zu([2], fig-read, [(a) この瞬間の速度（黒）と、A の道筋（灰の破線）。A は、レーダーから 3.0 km の点を通る。(b) B の速度（黒）と加速度（紫）。加速度を、進む向きとそれに垂直な向きに分けた（緑、単位 m/s²）。])

    #strong[(2)]　加速度の式に、A の値を入れます。$bold(e)_r$ 成分は
    $ r'' - r phi'^2 = 4.5 - 5000 times 0.030^2 = 4.5 - 4.5 = 0 $
    です。$bold(e)_phi$ 成分も0になります。
    $ 2 r' phi' + r phi'' = 2 times (-200) times 0.030 + 5000 times 2.4 times 10^(-3) = -12 + 12 = 0 $
    A の加速度は0です。このあとも0のままなら、A は 250 m/s でまっすぐ飛び続けます。

    まっすぐな道筋の上で、レーダーに最も近い点は、レーダーから道筋に下ろした垂線の足です。いまの位置、レーダー、垂線の足は、斜辺が 5.0 km の直角三角形を作ります（図2(a)）。いまの位置からレーダーへ向かう向きと、道筋のなす角を $alpha$ とすると、(1) の成分から $cos alpha = 200 \/ 250 = 4 \/ 5$、$sin alpha = 150 \/ 250 = 3 \/ 5$ です。
    - 最も近い距離は $5.0 times 3 \/ 5 = 3.0$~km です。
    - そこまでの道のりは $5.0 times 4 \/ 5 = 4.0$~km なので、時間は $4000 \/ 250 = 16$~s です。

    別の道でも確かめます。加速度が0なら、$bold(e)_phi$ 成分 $(1 \/ r) upright(d) (r^2 phi') \/ upright(d) t$ も0なので、$r^2 phi'$ は一定です。いまの値は $5000^2 times 0.030 = 7.5 times 10^5 space "m"^2"/s"$ です。最も近い点では $r' = 0$ で、速さ 250 m/s がすべて $r phi'$ になります。$r^2 phi' = r times 250$ とおくと、$r = 7.5 times 10^5 \/ 250 = 3000$~m で、一致します。
    #kotae[加速度は0。最も近づくのは 16 s 後で、距離は 3.0 km。]

    #strong[(3)]　$r'' = 0$、$phi'' = 0$ を加速度の式に入れます。
    $ r'' - r phi'^2 = -4.5 space "m/s"^2, quad 2 r' phi' + r phi'' = -12 space "m/s"^2 $
    $12.8^2 = 163.84$ なので、大きさは $sqrt(4.5^2 + 12^2) = sqrt(164.25) approx 12.8 space "m/s"^2$ です。

    進む向きの単位ベクトルは、速度を速さで割った $(-0.8, 0.6)$ です（順に $bold(e)_r$ 成分、$bold(e)_phi$ 成分）。加速度の進む向きの成分は、内積で求まります。
    $ (-4.5) times (-0.8) + (-12) times 0.6 = 3.6 - 7.2 = -3.6 space "m/s"^2 $
    垂直な成分の大きさは、三平方の定理から求まります。
    $ sqrt(164.25 - 3.6^2) = sqrt(151.29) = 12.3 space "m/s"^2 $

    進む向きの成分が負なので、B は遅くなりつつあります。垂直な成分は、図2(b) のように、進む向きの左側を向いています。B は、左へ曲がりつつあります。
    #kotae[$bold(e)_r$ 成分 $-4.5$、$bold(e)_phi$ 成分 $-12$、大きさ約 12.8（単位は m/s²）。\ 進む向きに $-3.6$、垂直に 12.3 なので、遅くなりながら、左へ大きく曲がりつつある。]

    #strong[(4)]　速度の成分は $r'$ と $r phi'$ です。$r'$ と $phi'$ が一定でも、次の2つの理由で、速度のベクトルは変わります。
    - $r$ が減っていくので、$bold(e)_phi$ 成分の $r phi'$ も小さくなります。変わる割合は $r' phi'$ で、$-6 space "m/s"^2$ です。
    - 飛行機が動くと、$bold(e)_r$ と $bold(e)_phi$ の向きそのものが、角速度 $phi'$ で回ります。成分の数字が同じでも、ベクトルの向きは変わります。
    速度が一定かどうかは、画面の数字ではなく、2つの単位ベクトルの変化まで入れた加速度で判定します。じっさい、一定の速度で飛んでいたのは、$r''$ も $phi''$ も0でなかった A のほうです。
    #kotae[$phi'$ が一定でも $r phi'$ は変わり、$bold(e)_r$、$bold(e)_phi$ の向きも回る。画面の数字の変わり方が一定でも、速度のベクトルは一定ではない。]
  ]
  #verify(
    unit: [rad は単位のない数として扱うので、$r phi'^2$ は $"m" times "s"^(-2)$、$2 r' phi'$ は $"m/s" times "s"^(-1)$ で、どちらも $"m/s"^2$ です。],
    limit: [$phi' = 0$、$phi'' = 0$（向きが変わらず、レーダーへまっすぐ向かう）なら、加速度は $r''$ だけになり、直線の上の運動に戻ります。],
    number: [A がまっすぐ飛ぶとき、1秒後の位置は、図2(a) の座標で横 4800 m、縦 150 m です。レーダーからの距離は $sqrt(4800^2 + 150^2) approx 4802.3$~m です。測定値から計算した $r + r' t + r'' t^2 \/ 2$ は、$t = 1$~s で $5000 - 200 + 2.25 = 4802.25$~m となり、ほぼ一致します。],
  )
  #pitfall[
    - 加速度の成分を、$r''$ と $r phi''$ だけで計算する誤りです。A では $(4.5, 12)$~m/s²、B では $(0, 0)$ となり、「A が曲がっていて、B がまっすぐ」という、正反対の答えになります。(2) の数値の確かめのように、1秒後の位置を計算して $r$ を比べると気づけます。
    - $2 r' phi'$ の2を落とす誤りです。A の $bold(e)_phi$ 成分が $-6 + 12 = 6 space "m/s"^2$ となり、0になりません。この2は、$r phi'$ の大きさが変わる分 $r' phi'$ と、$r' bold(e)_r$ の向きが回る分 $r' phi'$ の、2つの和です。
  ]
  #further[
    B のように $r'$ と $phi'$ が一定のまま飛び続けると、道筋は、レーダーを中心にうずを巻くらせんになります。飛ぶ時間は、$r$ が0になるまでの $5000 \/ 200 = 25$~s で、そのあいだに向きは $0.030 times 25 = 0.75$~rad（約 $43 degree$）だけ変わります。
  ]
]
