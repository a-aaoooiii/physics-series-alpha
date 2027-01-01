#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：g(r)/g_R。芯の中は 12x/5、外の層は (4/5)(x + 1/(4x²))、天体の外は 1/x²
#let fig-g = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.6, 2.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  let xm = 1 / calc.pow(2, 1 / 3)
  line((-0.2, 0), (1.42 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.38 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.42 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r \/ R$])
  content((0, 1.38 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$g \/ g_R$])
  for (k, tx) in ((0.5, [$0.5$]), (xm, [$0.79$]), (1, [$1$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for (k, tx) in ((1, [$1$]), (1.2, [$1.2$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // 芯・外の層・外の区切り
  line((0.5 * sx, 0), (0.5 * sx, 1.2 * sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((1 * sx, 0), (1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((xm * sx, 0), (xm * sx, 1.2 * xm * sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  line((0, 1 * sy), (1 * sx, 1 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  line((0, 1.2 * sy), (0.5 * sx, 1.2 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  // 一様な球（くらべるため）
  line((0, 0), (1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((0.33 * sx, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[一様な球])
  // g(r)
  curve(z => (z * sx, 2.4 * z * sy), 0, 0.5, n: 2, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(z => (z * sx, 0.8 * (z + 0.25 / (z * z)) * sy), 0.5, 1, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(z => (z * sx, sy / (z * z)), 1, 1.38, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0.5 * sx, 1.2 * sy), radius: 0.06, fill: c.orange, stroke: none)
  circle((xm * sx, 1.2 * xm * sy), radius: 0.06, fill: c.red, stroke: none)
  circle((1 * sx, 1 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((xm * sx, 1.2 * xm * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.red)[最小 $0.95$])
  content((0.25 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[芯])
  content((0.64 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[外の層])
  content((1.17 * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[天体の外])
})

#solution([1], level: "hyojun", title: [地面を掘ると、重力は強くなるか], aim: [球殻の定理から、内側の質量だけで重力を書くこと。その増え方の符号を、密度の比で読むこと。], fuda: "6-1, 5-8", back: [第6巻第1節の球殻の定理と球の形をした物体、第5巻第8節の密度])[
  #plan[
    密度が中心からの距離だけで決まる球は、薄い球殻を重ねたものとみなせます。球殻の定理を使うと、穴の底を引くのは、それより内側の質量だけになります。

    $g(r)$ は「内側の質量 $M(r)$」と「距離の2乗」の割り算なので、積の微分で変わり方を調べます。(2) では、$g$ を $overline(rho)$ で書きなおすと、比べる相手が密度どうしになります。(3) は、芯の中と外の層で $M(r)$ の式が違うので、場合を分けます。
  ]
  #solve[
    #strong[(1)]　天体を、中心の同じ薄い球殻に分けます。穴の底（中心から $r$）にある質量 $m$ の物体にとって、$r$ より外側の球殻は「殻の中の点」にあたり、球殻の定理から力をおよぼしません。$r$ より内側の球殻は、どれも全質量が中心に集まったときと同じ力をおよぼします。合わせると、力は中心の向きに $G M(r) m \/ r^2$ です。これが $m g(r)$ に等しいので、両辺を $m$ で割って次の式になります。
    $ g(r) = (G M(r)) / r^2 $

    次に、$M(r)$ の変わり方を調べます。$r$ を $dif r$ だけ増やすと、面積 $4 pi r^2$、厚さ $dif r$ の薄い殻の分だけ質量が増えます。体積は $4 pi r^2 dif r$ なので、増える質量は $4 pi r^2 rho(r) dif r$ です。したがって
    $ (dif M) / (dif r) = 4 pi r^2 rho(r) $
    です。$g = G M(r) r^(-2)$ を、積の微分で $r$ について微分します。
    $ (dif g) / (dif r) = G (dif M) / (dif r) r^(-2) - 2 G M(r) r^(-3) = 4 pi G rho(r) - 2 / r times (G M(r)) / r^2 $
    最後の分数は $g(r)$ なので、問題文の式になります。
    #kotae[外側の球殻は力をおよぼさず、内側は中心に集まった質点と同じなので $g = G M(r) \/ r^2$。\ $upright(d) M \/ upright(d) r = 4 pi r^2 rho(r)$ と積の微分から $upright(d) g \/ upright(d) r = 4 pi G rho(r) - 2 g(r) \/ r$。]

    #strong[(2)]　「掘ると強くなる」とは、$r$ が減ると $g$ が増えること、つまり $upright(d) g \/ upright(d) r < 0$ のことです。符号を調べるために、$g$ も密度で書きます。平均の密度の決め方から $M(r) = (4 \/ 3) pi r^3 overline(rho)(r)$ なので
    $ (2 g(r)) / r = (2 G M(r)) / r^3 = 8 / 3 pi G overline(rho)(r) $
    です。これを (1) の式に入れて、$4 pi G$ でくくります。
    $ (dif g) / (dif r) = 4 pi G {rho(r) - 2 / 3 overline(rho)(r)} $
    $4 pi G$ は正なので、符号は波かっこの中で決まります。$rho(r) < (2 \/ 3) overline(rho)(r)$ なら $upright(d) g \/ upright(d) r < 0$ で、掘ると重力は強くなります。

    地球の表面では、内側の平均の密度は地球全体の平均の密度です。その $2 \/ 3$ 倍は約 $3.7 times 10^3 space "kg/m"^3$ で、地表の岩石の密度 $3.0 times 10^3 space "kg/m"^3$ はこれより小さいので、掘り始めると重力は強くなります。
    #kotae[$rho(r)$ が $overline(rho)(r)$ の $2 \/ 3$ 倍より小さいとき。地球では、掘り始めると強くなる。]

    #strong[(3)]　場所によって $M(r)$ の式が違うので、2つに分けて考えます。

    芯の中（$r <= R \/ 2$）では、内側はすべて密度 $3 rho_1$ なので、質量と重力の加速度は次のとおりです。
    $ M(r) = 4 / 3 pi r^3 times 3 rho_1, quad g(r) = 4 / 3 pi G rho_1 times 3 r $

    外の層の中（$R \/ 2 <= r <= R$）では、「半径 $r$ の球がすべて密度 $rho_1$ だとした質量」に、「芯の部分の余分な密度 $2 rho_1$ の質量」を足します。
    $ M(r) = 4 / 3 pi rho_1 {r^3 + 2 (R / 2)^3} = 4 / 3 pi rho_1 (r^3 + R^3 / 4), quad g(r) = 4 / 3 pi G rho_1 (r + R^3 / (4 r^2)) $
    地表 $r = R$ では、$g(r)$ のかっこの中が $R + R \/ 4 = 5 R \/ 4$ です。これが $g_R$ にあたります。

    2つの $g(r)$ を $g_R$ で割ります。$x = r \/ R$ とすると、共通の $(4 \/ 3) pi G rho_1 R$ が約されて
    $ g / g_R = 12 / 5 x quad (0 <= x <= 1 / 2), quad g / g_R = 4 / 5 (x + 1 / (4 x^2)) quad (1 / 2 <= x <= 1) $
    です。芯との境 $x = 1 \/ 2$ では、1つ目の式から $6 \/ 5$、2つ目の式から $(4 \/ 5)(1 \/ 2 + 1) = 6 \/ 5$ で、値はつながっています。

    外の層の式を $x$ で微分します。
    $ dif / (dif x) (x + 1 / (4 x^2)) = 1 - 1 / (2 x^3) $
    これは $x^3 = 1 \/ 2$ で0になり、$x$ がそれより小さいと負、大きいと正です。したがって、$x = 1 \/ root(3, 2) approx 1 \/ 1.26 approx 0.79$ で最小になります。そこでの値は、$1 \/ (4 x^3) = 1 \/ 2$ を使うと
    $ g / g_R = 4 / 5 x (1 + 1 / (4 x^3)) = 4 / 5 x times 3 / 2 = 6 / 5 x approx 1.2 / 1.26 approx 0.95 $
    です。グラフは図2になります。境 $x = 1 \/ 2$ では密度がとぶので、傾きもとんで、角ができます。
    #kotae[芯の中は $12 x \/ 5$、外の層は $(4 \/ 5){x + 1 \/ (4 x^2)}$。グラフは図2。\ 芯との境で1.2倍。外の層での最小は $r = R \/ root(3, 2) approx 0.79 R$ で、約0.95倍。]
    #zu([2], fig-g, [2層の天体の重力の加速度（青）。芯の中では $r$ に比例し、境で1.2倍になる。外の層の中では $r approx 0.79 R$ でいちばん小さく、そこから地表までは、ほとんど変わらない。灰の破線は、同じ $g_R$ をもつ一様な球の場合。])

    #strong[(4)]　最小になる場所で、内側の平均の密度を求めます。$M(r) = (4 \/ 3) pi rho_1 (r^3 + R^3 \/ 4)$ を体積 $(4 \/ 3) pi r^3$ で割ると
    $ overline(rho)(r) = rho_1 (1 + R^3 / (4 r^3)) = rho_1 (1 + 1 / (4 x^3)) $
    です。$x^3 = 1 \/ 2$ を入れると $overline(rho) = (3 \/ 2) rho_1$ で、$rho_1 = (2 \/ 3) overline(rho)$ です。たしかに (2) の境目になっています。

    掘り進むと、内側の質量が減って重力は弱くなり、同時に、中心に近づいて重力は強くなります。

    地表の近くでは、同じだけ掘っても、外れる殻が広いので、その質量が大きくなります。そのため「内側の質量が減ること」がまさります。深くなると、外れる殻は小さくなり、重い芯は減らずに残るので、「中心に近づくこと」がまさります。2つがちょうどつり合うのが、$r approx 0.79 R$ です。
    #kotae[最小の場所では $overline(rho) = (3 \/ 2) rho_1$ で、(2) の境目と一致する。\ 浅いところでは「内側の質量が減ること」、深いところでは「中心に近づくこと」がまさる。]
  ]
  #verify(
    unit: [$G rho$ の単位は $"N" dot "m"^2"/kg"^2 times "kg/m"^3 = "s"^(-2)$ です。$upright(d) g \/ upright(d) r$ も $"m/s"^2$ を m で割るので $"s"^(-2)$ で、そろいます。],
    limit: [密度がどこでも同じ（$rho = overline(rho)$）なら、(2) の式は $upright(d) g \/ upright(d) r = (4 \/ 3) pi G rho$ で一定になり、$g$ が $r$ に比例する一様な球に戻ります。天体の外（$rho = 0$）では $upright(d) g \/ upright(d) r = -2 g \/ r$ で、$1 \/ r^2$ を微分したものと合います。],
    number: [外の層の式に数を入れると、$g \/ g_R$ は、$x = 0.7$ で約0.968、$x = 0.79$ で約0.952、$x = 0.9$ で約0.967です。0.79の両側で大きくなっていて、最小の場所と合います。],
  )
  #pitfall[
    - 「球の中では重力は $r$ に比例する」を、一様でない天体にも使ってしまう誤りです。芯との境は $x = 1 \/ 2$ なので、地表の0.5倍という答えになり、本当の1.2倍と大きく違います。$r$ に比例するのは、内側の平均の密度が $r$ によらないときだけです。
    - 外の層の $M(r)$ で、芯の質量 $(4 \/ 3) pi (R \/ 2)^3 times 3 rho_1$ に、半径 $r$ の球を丸ごと密度 $rho_1$ とした質量を足してしまう誤りです。芯の場所を2回数えています。このとき境 $x = 1 \/ 2$ で、外の層の式は $16 \/ 11 approx 1.45$、芯の式は $12 \/ 11 approx 1.09$ になり、値がつながりません。境で2つの式を比べると気づけます。
    - (2) で、掘る向きと $r$ の増える向きを取りちがえる誤りです。$upright(d) g \/ upright(d) r < 0$ を「掘ると弱くなる」と読むと、地球の答えが逆になります。掘ると $r$ は減ることを、図に書きこんでおくと迷いません。
  ]
  #further[
    天体の中を、深さとともに密度が増える多くの層に分けても、(2) の式はそれぞれの層の中で使えます。地球も、密度の小さい岩石の層が、密度の大きい金属の芯を包んでいるので、岩石の層の中では重力がほとんど変わらず、芯に入ると中心に向かって弱くなっていきます。
  ]
]
