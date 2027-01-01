#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：⟨x²⟩/(ℓ²/2) = (1 + q)/(1 − q)、q = exp(−1/s)、s = kBT/ħω（0〜2.5）。破線は古典の値 2s
#let fig-rms = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.4, 0.72)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (2.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.73 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k_upright(B) T \/ (ℏ omega)$])
  line((0, 0), (0, 5.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 5.4 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$chevron.l x^2 chevron.r \/ (ell^2 \/ 2)$])
  for (v, t) in ((1, [$1$]), (2, [$2$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for v in (1, 2, 3, 4, 5) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  fplot(s => 2 * s, 0, 2.5, sx: sx, sy: sy, n: 2, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(s => if s < 0.03 { 1.0 } else { let q = calc.exp(-1 / s); (1 + q) / (1 - q) }, 0, 2.5, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  line((1 * sx, 0), (1 * sx, 2.164 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  circle((1 * sx, 2.164 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((0.93 * sx, 2.35 * sy), anchor: "south-east", lab(size: 8pt)[2.16])
  content((0.08 * sx, 1.75 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[量子力学])
  content((1.75 * sx, 2.95 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[古典物理（等分配則）])
})

#solution([9], level: "hyojun", title: [冷やしても残るゆれ], aim: [1つの状態の広がりを、温度で混ざった状態の広がりにのばすこと。冷やしても消えないゆれの大きさを、実際の物質で見積もること。], fuda: "39-5, 36-1", back: [第5節の $chevron.l x^2 chevron.r$ と零点エネルギー、第36巻第1節のボルツマン因子])[
  #plan[
    温度 $T$ の平均は、$n$ の状態での平均に、その状態にいる確率をかけて足したものです。確率は $q$ の等比数列になるので、等比級数の和で計算できます。

    高温と低温の極限は、$q$ が1に近いか、0に近いかで分けます。あとは、与えられた物質の値を入れるだけです。
  ]
  #solve[
    #strong[(1)]　ボルツマン因子は $ee^(-E_n \/ (k_upright(B) T)) = ee^(-ℏ omega \/ (2 k_upright(B) T)) q^n$ です。$n$ によらない因子は、確率の和を1にそろえると消えるので、確率は $q^n$ に比例します。等比級数の和 $sum_(n = 0)^infinity q^n = 1 \/ (1 - q)$ で割ると、確率は $(1 - q) q^n$ です。

    $x^2$ の平均は、$n$ の平均 $chevron.l n chevron.r$ を使って $chevron.l x^2 chevron.r = (chevron.l n chevron.r + 1 \/ 2) ell^2$ と書けます。$chevron.l n chevron.r$ を求めるために、等比級数の式の両辺を $q$ で微分して $q$ をかけると
    $ sum_(n = 0)^infinity n q^n = q / (1 - q)^2, quad chevron.l n chevron.r = (1 - q) sum_(n = 0)^infinity n q^n = q / (1 - q) $
    です。これを入れて通分します。
    $ chevron.l x^2 chevron.r = (q / (1 - q) + 1 / 2) ell^2 = (2 q + 1 - q) / (2 (1 - q)) ell^2 = ell^2 / 2 dot (1 + q) / (1 - q) $
    #kotae[確率は $(1 - q) q^n$。$chevron.l n chevron.r = q \/ (1 - q)$ を $(chevron.l n chevron.r + 1 \/ 2) ell^2$ に入れると、問題文の式になる。]

    #strong[(2)]　温度が高いと、$ℏ omega \/ (k_upright(B) T)$ は小さいので、1次の近似で $q approx 1 - ℏ omega \/ (k_upright(B) T)$ です。$1 + q approx 2$、$1 - q approx ℏ omega \/ (k_upright(B) T)$ なので
    $ chevron.l x^2 chevron.r approx ell^2 / 2 dot (2 k_upright(B) T) / (ℏ omega) = ℏ / (m omega) dot (k_upright(B) T) / (ℏ omega) = (k_upright(B) T) / (m omega^2) $
    です。$ℏ$ は消えました。これは、古典物理の等分配則（ポテンシャルエネルギー $m omega^2 x^2 \/ 2$ の平均が $k_upright(B) T \/ 2$）の値と同じです。

    温度が低いと、$q -> 0$ なので $chevron.l x^2 chevron.r -> ell^2 \/ 2 = ℏ \/ (2 m omega)$ です。$ℏ$ が残り、温度を下げてもこれより小さくなりません。

    $k_upright(B) T = ℏ omega$ では、$q = ee^(-1) = 0.368$ なので、平均は $ell^2 \/ 2$ の $1.368 \/ 0.632 approx 2.16$ 倍です。高温での式は、同じ単位で $2 k_upright(B) T \/ (ℏ omega) = 2$ 倍なので、正しい値は高温の式の約1.08倍です。温度がここまで高ければ、古典物理とのずれは1割もありません。グラフは図1のようになります。
    #kotae[高温で $k_upright(B) T \/ (m omega^2)$、低温で $ℏ \/ (2 m omega)$。$ℏ$ が残るのは低温。\ $k_upright(B) T = ℏ omega$ では、高温の式の約1.08倍。]

    #zu([1], fig-rms, [$x^2$ の平均と温度の関係。古典物理（橙の破線）では絶対零度で0になるが、量子力学（青）では $ell^2 \/ 2$ が残る。高温では、2つが重なっていく。])

    #strong[(3)]　絶対零度でのゆれの標準偏差を $sigma$ とします。$chevron.l x chevron.r = 0$ なので、$sigma^2 = ℏ \/ (2 m omega)$ です。

    ネオンでは、$omega = (k_upright(B) \/ ℏ) times 60 "K" approx 7.85 times 10^12$~rad/s、$m = 20 u = 3.32 times 10^(-26)$~kg なので
    $ sigma = sqrt((1.055 times 10^(-34)) / (2 times 3.32 times 10^(-26) times 7.85 times 10^12)) "m" approx 1.4 times 10^(-11) "m" $
    で、0.014 nm です。間隔 0.32 nm の約 4% です。ヘリウムでは、$omega approx 3.27 times 10^12$~rad/s、$m = 4 u = 6.64 times 10^(-27)$~kg なので、同じように
    $ sigma = sqrt((1.055 times 10^(-34)) / (2 times 6.64 times 10^(-27) times 3.27 times 10^12)) "m" approx 4.9 times 10^(-11) "m" $
    で、0.049 nm です。間隔 0.36 nm の約 14% です。

    ばね定数 $m omega^2$ は、ネオンで約 2.0 N/m、ヘリウムで約 0.071 N/m です。$m omega = sqrt(m times m omega^2)$ なので、$sigma^2 = ℏ \/ (2 sqrt(m times m omega^2))$ と書けます。ヘリウムは、質量が5分の1、ばね定数が約29分の1です。2つの積の平方根が約12分の1になるので、$sigma^2$ は約12倍、$sigma$ は約3.5倍です。軽いことよりも、ばねが弱い（原子どうしの引き合う力が弱い）ことのほうが、大きく影響しています。
    #kotae[ネオンは約 0.014 nm で間隔の約 4%、ヘリウムは約 0.049 nm で約 14%。\ ヘリウムは質量が5分の1で、ばね定数も約29分の1と小さいから。]

    #strong[(4)]　(3) では、固体になったと仮定して、ゆれを求めました。ヘリウムのゆれは、絶対零度でも間隔の約 14% で、目安の1割をこえています。温度を下げても、これより小さくなりません。固体になったという仮定と合わないので、どんなに冷やしても固体にならないのは、ヘリウムだと考えられます。ネオンは約 4% なので、十分に冷やせば、ゆれが目安より小さくなって固体になれます。

    古典物理では、$chevron.l x^2 chevron.r = k_upright(B) T \/ (m omega^2)$ なので、冷やせばゆれはいくらでも小さくなります。どんなに弱いばねでも、絶対零度に近づければ、必ず間隔の1割より小さくなります。だから、古典物理が正しければ、ヘリウムも低温で固体になるはずです。
    #kotae[ヘリウム。絶対零度でも、ゆれが間隔の1割をこえて残るから。\ 古典物理なら、ゆれは0に近づくので、どちらも固体になるはず。]
  ]
  #verify(
    unit: [$ℏ \/ (m omega)$ は J·s を kg·rad/s で割るので m² です。$k_upright(B) T \/ (m omega^2)$ も、J を N/m で割って m² です。],
    limit: [$omega$ を決めて $m -> infinity$ とすると、絶対零度のゆれ $ℏ \/ (2 m omega)$ は0に近づきます。重い粒子では古典物理に戻ることと合います。],
    number: [絶対零度では、ばねのエネルギー $(1 \/ 2) m omega^2 sigma^2$ は、零点エネルギー $ℏ omega \/ 2$ のちょうど半分のはずです。ヘリウムでは、$ℏ omega \/ 4 = k_upright(B) times 6.25 "K" approx 8.6 times 10^(-23)$~J です。(3) の値から計算すると、$0.5 times 0.071 times (4.9 times 10^(-11))^2 approx 8.5 times 10^(-23)$~J で、丸めの範囲で合います。],
  )
  #pitfall[
    #slip([(1) で、確率を $q^n$ のままにして、$1 - q$ をかけ忘れる], [確率は、すべて足して1にならなければなりません。], [$chevron.l n chevron.r = q \/ (1 - q)^2$ となり、(2) の高温の極限が $(k_upright(B) T \/ (ℏ omega))^2$ に比例します。等分配則の値と合いません。])
    #slip([絶対零度のゆれを $ell = sqrt(ℏ \/ (m omega))$ とする], [$ell$ は長さの単位で、標準偏差は $ell \/ sqrt(2)$ です。], [ネオンが 6.3%、ヘリウムが 19% と、約1.4倍になります。結論は同じなので (4) では気づけません。零点エネルギーの半分がばねのエネルギーになることと照らすと、2倍ずれています。])
  ]
  #further[
    ヘリウムも、強く圧力をかけると固体になります。原子が近づくと、原子どうしが強く押し合ってばねが強くなり、ゆれの割合が小さくなるからです。ただし、1割は大まかな目安で、圧力で固めたヘリウムでも、ゆれは1割をこえています。ふつうの圧力では、絶対零度の近くまで冷やしても、液体のままです。
  ]
]
