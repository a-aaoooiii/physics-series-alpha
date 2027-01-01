#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：横に時刻、縦に場所。A の山（青の点）と B の山（橙の点）を結ぶ線の傾きが、山の進む速さ
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.2
  let H = 2.3
  line((-0.6, 0), (50 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-0.6, H), (50 * sx, H), stroke: st)
  content((50 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻（ms）])
  content((-0.7, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[点 A（0 m）])
  content((-0.7, H), anchor: "east", lab(size: 8pt, fill: c.orange)[点 B（0.30 m）])
  // 右へ進む（A から B へ）
  line((0, 0), (5 * sx, H), stroke: (paint: c.red, thickness: 1.2pt))
  line((0, 0), (25 * sx, H), stroke: (paint: c.red, thickness: 1.2pt))
  // 左へ進む（B から A へ）
  line((25 * sx, H), (40 * sx, 0), stroke: (paint: c.purple, thickness: 1.2pt, dash: "dashed"))
  line((5 * sx, H), (40 * sx, 0), stroke: (paint: c.purple, thickness: 1.2pt, dash: "dashed"))
  for t in (0, 20, 40) { circle((t * sx, 0), radius: 0.08, fill: c.blue, stroke: none); content((t * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.blue)[$#t$]) }
  for t in (5, 25, 45) { circle((t * sx, H), radius: 0.08, fill: c.orange, stroke: none); content((t * sx, H + 0.14), anchor: "south", lab(size: 8pt, fill: c.orange)[$#t$]) }
  content((0.36, 1.35), anchor: "east", lab(size: 8pt, fill: c.red)[60 m/s])
  content((1.7, 0.62), anchor: "north-west", lab(size: 8pt, fill: c.red)[12 m/s])
  content((6.75, 1.35), anchor: "west", lab(size: 8pt, fill: c.purple)[20 m/s])
  content((5.55, 0.62), anchor: "north-east", lab(size: 8pt, fill: c.purple)[8.6 m/s])
})

#solution([4], level: "kihon", title: [2か所の記録から、波を言い当てる], aim: [山がどれも同じ形なので、位相の差が $2 pi$ の整数倍だけ決まらないことを、候補を数え上げて理解すること。], fuda: "11-4", back: [第4節の、場所を止めて見た正弦波、位相速度])[
  #plan[右へ進む波なら、山は先に A を通り、あとで B を通ります。左へ進む波なら逆です。B の山が「A のどの山と同じ山か」は、記録からはわかりません。そこで、A と B のあいだを進むのにかかった時間の候補を、周期 20 ms ずつずらして書き出します。(3) では、同じことを、時間の代わりに位相の差で言い直します。]
  #solve[
    #strong[(1)]　#strong[右へ進む場合]：1つの山が A を通ってから B を通るまでの時間を考えます。A の山が時刻0に通ったとすると、B に山が来る時刻は 5 ms、25 ms、45 ms、…です。このうちのどれが、時刻0に A を通った山なのかは、どの山も同じ形なので区別できません。0.30 m をこの時間で割ると、速さの候補は次のようになります。
    $ 0.30 / 0.005 "m/s" = 60 "m/s", quad 0.30 / 0.025 "m/s" = 12 "m/s", quad 0.30 / 0.045 "m/s" approx 6.7 "m/s" $

    #strong[左へ進む場合]：山は B を先に通ります。5 ms に B を通った山が A に来るのは、A に山が来る時刻 20 ms、40 ms、60 ms、…のどれかなので、かかる時間は 15 ms、35 ms、55 ms、…です。
    $ 0.30 / 0.015 "m/s" = 20 "m/s", quad 0.30 / 0.035 "m/s" approx 8.6 "m/s", quad 0.30 / 0.055 "m/s" approx 5.5 "m/s" $

    図2 は、山が A と B を通った時刻を点で示し、同じ山かもしれない点どうしを線で結んだものです。線の傾きが速さです。かかる時間は、周期 20 ms を何回足しても記録に合うので、候補は限りなくあります。
    #zu([2], fig-k04a, [A の山（青の点）と B の山（橙の点）の結び方。赤の実線は右へ、紫の破線は左へ進む場合で、それぞれ速いほうから2つを描いた。どの結び方も、記録と合う。])
    #kotae[右へ：60 m/s、12 m/s、約 6.7 m/s。左へ：20 m/s、約 8.6 m/s、約 5.5 m/s。 \ どの山も同じ形なので、進む時間に周期 20 ms の整数倍を足しても記録に合う。]

    #strong[(2)]　弦の波の速さは、張力と線密度で決まります。
    $ v = sqrt(36 / 0.010) "m/s" = sqrt(3600) "m/s" = 60 "m/s" $
    (1) の候補のうち、60 m/s は右へ進む場合にだけあります。左へ進む場合の候補は、大きくても 20 m/s なので、合いません。波長は $lambda = v \/ f = 60 \/ 50$~m $= 1.2$~m です。A と B の間隔 0.30 m は、波長の $1 \/ 4$ にあたります。
    #kotae[右へ進む、波長 1.2 m の波。]

    #strong[(3)]　波数を $k = 2 pi \/ lambda$、A と B の間隔を $d$ とします。右へ進む波では、B の振動は、A の振動より位相が $k d$ だけ遅れます。左へ進む波では、$k d$ だけ進みます。

    ところが、記録からわかるのは、位相の差から $2 pi$ の整数倍を除いた残りだけです。規則は、この残りを、$pi$（半周期）より小さい遅れか、$pi$ より小さい進みとして読んでいます。右へ進む波の本当の遅れ $k d$ が $pi$ より小さければ、そのまま遅れと読まれ、答えは正しくなります。$k d$ が $pi$ をこえて $2 pi$ より小さいと、$2 pi - k d$ の進みと読まれ、左へ進むという誤った答えが出ます。左へ進む波でも、同じことが逆向きに起こります。

    したがって、どの波でも $k d < pi$、つまり
    $ (2 pi d) / lambda < pi quad "より" quad d < lambda / 2 $
    であればよいことになります。いちばん厳しいのは、波長がいちばん短い 1.2 m のときで、$d < 0.60$~m です。逆に、$d$ が 0.60 m 以上だと、波長 $2 d$ の波（1.2 m 以上なので、考えている波に入ります）で、B の山がちょうど半周期ずれて現れ、右か左かを決められません。
    #kotae[0.60 m より短くする。位相の差 $k d$ が $pi$ より小さい（間隔が、いちばん短い波長の半分より短い）とき、記録の遅れと進みを取りちがえない。]
  ]
  #verify(
    number: [右へ進む 60 m/s の波を $u = a cos(k x - omega t)$ と書くと、$k = 2 pi \/ 1.2$~rad/m なので、$x = 0.30$~m では $k x = pi \/ 2$ です。位相 $pi \/ 2$ の遅れは $1 \/ 4$ 周期、つまり 5.0 ms で、記録と合います。左へ進む 20 m/s の波では、波長が 0.40 m なので、位相は $k x = 3 pi \/ 2$ だけ進みます。$3 \/ 4$ 周期（15 ms）早いことは、5 ms 遅いことと区別できません。],
    limit: [A と B の間隔 $d$ を0に近づけると、B の山は、右へ進む波では A の山の直後に、左へ進む波では直前に現れます。間隔が十分短ければ、規則は必ず正しく向きを答えるので、(3) の結果に合います。],
  )
  #pitfall[
    #slip([「B のほうがあとだから、右へ進んでいる」と、記録だけで決める], [左へ進む波でも、1つ前に B を通った山を見落としていれば、B の山は A の山のあとに見えます。], [この弦では、たまたま正しい答えになるので、(2) では気づけません。もし張力が 4.0 N なら $v = 20$~m/s で、同じ記録でも、左へ進む波です。])
    #slip([左へ進む場合も、かかる時間を 5 ms として 60 m/s とする], [左へ進む山は、B を通ってから A に着きます。B の山（5 ms）のあとで、A に山が来るのは 20 ms なので、かかる時間は 15 ms です。], [5 ms で B から A へ進むなら、A の山が B の山の 5 ms あとに現れるはずで、記録と逆になります。])
  ]
  #further[回る車輪を動画で撮ると、逆向きに回って見えることがあります。動画の1こまのあいだに、車輪の模様が、模様の間隔の半分より多く動くと、「少し前へ進んだ」のか「少し後ろへ戻った」のか、こまの並びからは決まらなくなるからです。場所と時刻を入れかえた、同じ理屈です。]
]
