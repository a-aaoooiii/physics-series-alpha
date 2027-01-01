#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：倍率 1 + r² + 2r cos ωT（r = 1/2、T = 5.0 ms）。横軸は振動数（100 Hz を 1.7 cm）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 1.05)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (5.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 2.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[振動数（Hz）])
  content((0, 2.8 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[倍率])
  line((0, 1.25 * sy), (5.1 * sx, 1.25 * sy), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  fplot(x => 1.25 + calc.cos(calc.pi * x), 0, 5, sx: sx, sy: sy, n: 220, stroke: (paint: c.blue, thickness: 1.5pt))
  for m in range(0, 6) {
    line((m * sx, -0.05), (m * sx, 0.05), stroke: st)
    content((m * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#(m * 100)])
  }
  for (v, t) in ((2.25, [$9 \/ 4$]), (1.25, [$5 \/ 4$]), (0.25, [$1 \/ 4$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: if v == 1.25 { c.green } else { c.sub }, t))
  }
})

#solution([10], level: "kihon", title: [遅れて重なる音], aim: [「時間を遅らせると、変換に位相がかかる」ことから、2つの信号の重なりを、角振動数ごとの倍率として読むこと。], fuda: "10-10", back: [第10節の時間のフーリエ変換の性質と、スペクトル])[
  #plan[遅れた音の変換は、もとの変換に $upright(e)^(ii omega T)$ をかけたものです。だから、$tilde(q)$ は $tilde(p)$ に1つの複素数をかけたものになり、その大きさの2乗が倍率です。(3) の合計は、時刻の側で計算すると、2つの音が時間的に重ならないことがそのまま使えます。]
  #solve[
    #strong[(1)]　$p(t - T)$ の変換は、$s = t - T$ と置換すると
    $ integral_(-infinity)^infinity p(t - T) upright(e)^(ii omega t) dif t = integral_(-infinity)^infinity p(s) upright(e)^(ii omega (s + T)) dif s = upright(e)^(ii omega T) tilde(p)(omega) $
    です。変換は足し算と数倍をそのまま通すので、$tilde(q) = (1 + r upright(e)^(ii omega T)) tilde(p)$ です。かかっている数の大きさの2乗が、スペクトルの倍率です。共役をかけて計算します。
    $ |1 + r upright(e)^(ii omega T)|^2 = (1 + r upright(e)^(ii omega T))(1 + r upright(e)^(-ii omega T)) = 1 + r^2 + r (upright(e)^(ii omega T) + upright(e)^(-ii omega T)) = 1 + r^2 + 2 r cos omega T $
    #kotae[$tilde(q) = (1 + r upright(e)^(ii omega T)) tilde(p)$ から、$|tilde(q)|^2 = (1 + r^2 + 2 r cos omega T) |tilde(p)|^2$。]

    #strong[(2)]　遅れは、道の長さの差を音の速さで割って、$T = 1.7 \/ 340 = 5.0 times 10^(-3)$~s、つまり 5.0 ms です。

    振動数を $f = omega \/ 2 pi$ と書くと、$cos omega T = cos 2 pi f T$ です。いちばん大きいのは $f T$ が整数のときです。$1 \/ T = 200$~Hz なので、$f = 0, 200, 400$~Hz です。このとき、遅れがちょうど周期の整数倍になり、2つの音の山と山が重なります。

    いちばん小さいのは $f T = 1 \/ 2, 3 \/ 2, 5 \/ 2$ のときで、$f = 100, 300, 500$~Hz です。遅れが、周期の整数倍から半周期だけずれているので、山と谷が重なります。

    $r = 1 \/ 2$ では、倍率は $5 \/ 4 + cos omega T$ です。最大は $9 \/ 4$、最小は $1 \/ 4$ で、9倍の開きがあります（図2）。
    #kotae[$T = 5.0$~ms。最大は 0、200、400 Hz、最小は 100、300、500 Hz。グラフは図2。]

    #zu([2], fig-k10a, [$r = 1 \/ 2$、$T = 5.0$~ms のときの倍率 $1 + r^2 + 2 r cos omega T$。緑の破線は、上がり下がりの平均の $1 + r^2 = 5 \/ 4$。])

    #strong[(3)]　$q^2$ を開いて積分します。
    $ integral_(-infinity)^infinity q^2 dif t = integral_(-infinity)^infinity p(t)^2 dif t + r^2 integral_(-infinity)^infinity p(t - T)^2 dif t + 2 r integral_(-infinity)^infinity p(t) p(t - T) dif t $
    2つ目の積分は、時刻をずらしただけなので、1つ目と同じ値です。3つ目では、音が $T$ より短い時間で終わるので、まっすぐ届いた音が終わってから、はね返った音が始まります。どの時刻でも、$p(t)$ と $p(t - T)$ の少なくとも一方が0なので、積分は0です。だから、合計は $(1 + r^2) integral p^2 dif t$ です。

    同じことを、振動数の側から見ます。$integral q^2 dif t$ は、$|tilde(p)|^2$ に図2の倍率をかけて、すべての角振動数で足したものです。音の長さが $T$ より短いので、そのスペクトルは、$1 \/ T = 200$~Hz より広い範囲に、ゆるやかに広がっています（幅の反比例関係）。だから、図2の上がり下がりが、その中に1回分以上入ります。

    $5 \/ 4$ より上に出た分と下に出た分は、足し合わせると打ち消し合い、平均の $1 + r^2$ だけが残ります。時刻の側の計算は、この打ち消し合いが、ちょうど0になることを示しています。
    #kotae[2つの音は時間的に重ならず、$p(t) p(t - T) = 0$ だから。\ 振動数の側では、短い音のスペクトルが広く、倍率の上がり下がりがならされて、平均の $1 + r^2$ だけが残る。]
  ]
  #verify(
    limit: [$r -> 0$（はね返りがない）では、倍率はどの振動数でも1です。$r -> 1$ では、倍率は $2 + 2 cos omega T$ で、最大4、最小0になります。同じ大きさの音が重なると、振れ幅が2倍（2乗で4倍）になるか、完全に打ち消し合うかです。],
    number: [100 Hz の音の周期は 10 ms で、遅れの 5.0 ms はちょうど半周期です。山と谷が重なり、振れ幅は $1 - 1 \/ 2 = 1 \/ 2$ 倍、2乗で $1 \/ 4$ 倍になります。(2) の最小の値と一致します。],
  )
  #pitfall[
    #slip([2つの音のスペクトルを足して、倍率を $1 + r^2$ とする], [足すのは圧力（変換）のほうです。2乗するのは、足したあとです。], [倍率が振動数によらなくなり、100 Hz で山と谷が重なって弱まることを説明できません。])
    #slip([$cos omega T$ がいちばん小さくなるところを、$omega T = pi$ から「628 Hz」と答える], [$omega = pi \/ T approx 628$ は角振動数で、単位は rad/s です。], [振動数は $2 pi$ で割って 100 Hz です。628 Hz では遅れが周期の約3.1倍で、半周期のずれになりません。])
    #slip([遅れた音の変換に、$upright(e)^(-ii omega T)$ をかける], [時間の変換は $upright(e)^(ii omega t)$ をかけて積分するので、符号は空間の変換と逆です。], [この問題では、大きさの2乗をとると同じ $cos omega T$ になり、答えからは気づけません。変換の約束に戻って確かめます。])
  ]
  #further[道の差を10倍の 17 m にすると、遅れも10倍の 50 ms になり、倍率の上がり下がりは 20 Hz ごとになります。遅れが長いほど、振動数の側の縞は細かくなります。$x$ の側で2つの山を離すほど、変換の縞が細かくなるのと、同じしくみです。]
]
