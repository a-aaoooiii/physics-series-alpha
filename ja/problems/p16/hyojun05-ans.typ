#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：北極の真上から見た、2本の緯線にはさまれた帯。(a) 北向きの風、(b) 東向きの風
#let fig-band = {
  let (r1, r2) = (1.05, 1.6)
  let panel(body) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((0, 0), radius: r2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
    circle((0, 0), radius: r1, fill: white, stroke: (paint: c.blue, thickness: 1pt))
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    content((0, -0.1), anchor: "north", lab(size: 8pt)[北極])
    body
  })
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 6pt, align: center,
    panel({
      for i in range(16) {
        let u = i * 22.5deg
        arr(((r2 + 0.42) * calc.cos(u), (r2 + 0.42) * calc.sin(u)), ((r2 + 0.02) * calc.cos(u), (r2 + 0.02) * calc.sin(u)), color: c.orange, w: 1pt)
      }
      for i in range(10) {
        let u = i * 36deg + 18deg
        arr((r1 * calc.cos(u), r1 * calc.sin(u)), ((r1 - 0.4) * calc.cos(u), (r1 - 0.4) * calc.sin(u)), color: c.orange, w: 1pt)
      }
    }),
    panel({
      for (r, n) in ((r2, 14), (r1, 9)) {
        for i in range(n) {
          let u = i * 360deg / n
          arr((r * calc.cos(u), r * calc.sin(u)), (r * calc.cos(u) - 0.4 * calc.sin(u), r * calc.sin(u) + 0.4 * calc.cos(u)), color: c.orange, w: 1pt)
        }
      }
    }),
    [(a) 北向きの風], [(b) 東向きの風],
  )
}

#solution([5], level: "hyojun", title: [地球の上では、同じ速さの風も集まり、回る], aim: [曲線座標の発散と回転の式の中で、スケール因子が何をしているかを、緯線の長さとして読むこと。発散から上昇の速さを、回転から羽根車の角速度を見積もること。], fuda: "16-5, 16-6", back: [第5節の球座標の発散、第6節の球座標の回転、第2節の羽根車])[
  #plan[
    風の成分は、$hat(bold(theta))$ か $hat(bold(phi))$ の1つだけです。球座標の発散と回転の式に入れると、$sin theta$ の微分だけが残ります。この $sin theta$ は、緯線の長さ $2 pi R sin theta$ から来ています。

    (2) は、小さな空気の柱について、横から出入りする量と、上から抜ける量をつり合わせます。(4) は、ストークスの定理を球面の一部で確かめる計算です。
  ]
  #solve[
    #strong[(1)]　球座標の発散の式で、0でない成分は $v_theta = -V$ だけです。層の中では $r = R$ とみなします。
    $ op("div") bold(v) = 1 / (R sin theta) (partial (sin theta times (-V))) / (partial theta) = -(V cos theta) / (R sin theta) = -V / (R tan theta) $
    北半球では $tan theta > 0$ なので、発散は負です。空気は、どこでも集まってきます。

    理由を、$theta$ と $theta + Delta theta$ の2本の緯線にはさまれた帯で見ます（図2(a)）。風は北へ吹くので、空気は南の緯線から入り、北の緯線から出ます。緯線の長さは $2 pi R sin theta$ で、北へ行くほど短くなります。速さが同じなら、長い南の緯線から入る量のほうが、短い北の緯線から出る量より多くなるのです。

    高さ1あたり、1秒あたりに出る量から入る量を引くと、次のようになります。
    $ 2 pi R V sin theta - 2 pi R V sin(theta + Delta theta) approx -2 pi R V cos theta thin Delta theta $
    これを帯の面積 $2 pi R sin theta times R thin Delta theta$ で割ると、上の発散と一致します。
    #kotae[$op("div") bold(v) = -V \/ (R tan theta)$。空気が入る南の緯線が、出ていく北の緯線より長いから。]

    #zu([2], fig-band, [北極の真上から見た、2本の緯線にはさまれた帯（青）。どの矢印も同じ長さ（同じ速さ）で、同じ間隔で描いた。])

    #strong[(2)]　地面の小さな面積 $Delta S$ の上に立つ、高さ $H$ の空気の柱を考えます。密度が一定で変わらないので、柱に入る空気の体積と、出る空気の体積は等しくなります。
    - 横の面から出る量は、1秒あたり $(op("div") bold(v)) times H Delta S$ です。負なので、実際には入ってきます。
    - 上の面から出る量は、1秒あたり $w thin Delta S$ です。
    - 地面からの出入りはありません。
    合計を0とおき、$Delta S$ で割って $w$ について解きます。
    $ H op("div") bold(v) + w = 0, quad w = -H op("div") bold(v) = (H V) / (R tan theta) $

    北緯 $45 degree$ では、北極から測った角も $theta = 90 degree - 45 degree = 45 degree$ で、$tan theta = 1$ です。
    $ w = (1.0 times 10^3 times 10) / (6.4 times 10^6) approx 1.6 times 10^(-3) "m/s" $
    1日は $8.64 times 10^4$~s です。丸める前の $w$ をかけると、1日に上る高さは次のとおりです。
    $ (1.0 times 10^4) / (6.4 times 10^6) times 8.64 times 10^4 = 135 approx 1.4 times 10^2 "m" $
    横の風が 10 m/s でも、上への動きは毎秒 1.6 mm しかありません。
    #kotae[$w = H V \/ (R tan theta)$。北緯 $45 degree$ で約 $1.6 times 10^(-3)$~m/s、1日に約 $1.4 times 10^2$~m。]

    #strong[(3)]　球座標の回転の $hat(bold(r))$ 成分の式に、$v_theta = 0$、$v_phi = V$ を入れます。
    $ (op("rot") bold(v))_r = 1 / (R sin theta) (partial (sin theta times V)) / (partial theta) = V / (R tan theta) $
    北緯 $45 degree$ では、$10 \/ (6.4 times 10^6) approx 1.6 times 10^(-6) space "s"^(-1)$ です。羽根車の角速度は、軸の向きの回転の成分の半分です。
    $ 1 / 2 times 10 / (6.4 times 10^6) approx 7.8 times 10^(-7) "rad/s" $
    軸の向き $hat(bold(r))$（鉛直上向き）の成分が正なので、上から見て反時計回りに回ります。
    #kotae[$(op("rot") bold(v))_r = V \/ (R tan theta)$。羽根車は、上から見て反時計回りに、約 $7.8 times 10^(-7)$~rad/s。]

    #strong[(4)]　$theta = theta_0$ の緯線の長さは $2 pi R sin theta_0$ です。風はいつも進む向きに速さ $V$ で吹くので、循環は
    $ Gamma = 2 pi R V sin theta_0 $
    です。東向きに1周する道は、上から見て反時計回りなので、右手の関係にある法線は $hat(bold(r))$ です。球面の面要素は $R^2 sin theta dif theta dif phi$ なので、面積分は次のようになります。
    $ integral_0^(2 pi) integral_0^(theta_0) (V cos theta) / (R sin theta) times R^2 sin theta dif theta dif phi = 2 pi R V integral_0^(theta_0) cos theta dif theta = 2 pi R V sin theta_0 $
    2つは一致します。回転の $hat(bold(r))$ 成分は、北極に近づくと限りなく大きくなりますが、面要素の $sin theta$ と打ち消し合うので、面積分は決まった値になります。北極を囲む小さな緯線の循環も、緯線の長さとともに0に近づきます。除いた北極の点に、渦が集まっていることはありません。

    $v_phi$ が $theta$ によるときの $hat(bold(r))$ 成分は、$(1 \/ (R sin theta)) dif (sin theta thin v_phi) \/ upright(d) theta$ です。これがどこでも0になるのは、$sin theta thin v_phi$ が一定のときです。
    $ v_phi = C / (sin theta) quad (C #text[ は定数]) $
    風の速さは、地軸からの距離 $R sin theta$ に反比例します。これは、軸のまわりの渦の場と同じ決まりです。どの緯線の循環も $2 pi R C$ で同じになり、回転は、除いた北極の点に集まっています。
    #kotae[循環は $2 pi R V sin theta_0$ で、面積分と一致する。$hat(bold(r))$ 成分がどこでも0になるのは、$v_phi$ が $1 \/ sin theta$ に比例するとき（地軸からの距離に反比例する、渦の場と同じ形）。]
  ]
  #verify(
    unit: [$V \/ R$ は（m/s）÷ m で 1/s となり、発散と回転の単位です。$H V \/ R$ は、それに m をかけた m/s です。],
    limit: [赤道（$theta -> pi \/ 2$）では $1 \/ tan theta$ が0に近づき、発散も回転の $hat(bold(r))$ 成分も0になります。赤道の近くでは、となりの緯線と長さがほとんど同じだからです。$R$ を限りなく大きくしても、どちらも0になり、平らな面の一様な風に戻ります。],
    number: [北緯 $45 degree$ と $46 degree$ の緯線の長さは、$sin 45 degree approx 0.7071$ と $sin 44 degree approx 0.6947$ に比例します。長さのちがいは、割合にして $0.0176$ です。この割合に 10 m/s をかけ、2本の間隔（約 $1.12 times 10^5$~m）で割ると約 $1.6 times 10^(-6) space "s"^(-1)$ で、(2) と (3) に使った $V \/ R$ の値と合います。],
  )
  #pitfall[
    #slip([速さがどこでも同じだから、発散も回転も0だとする], [球座標の成分が一定でも、単位ベクトルの向きと緯線の長さは場所で変わります。成分だけを $theta$ で微分すると、$sin theta$ が微分の中に入ることを見落とします。], [図2の帯で、外側と内側の円の矢印の数を比べます。(a) では、入る矢印が出る矢印より多くなります。(b) では、外側の円の循環が内側の円の循環より大きくなります。])
    #slip([$theta$ に緯度を入れる], [球座標の $theta$ は北極から測った角で、緯度とは、足して $90 degree$ になる関係です。], [北緯 $45 degree$ ではどちらも $45 degree$ なので、気づけません。北緯 $60 degree$ で比べると、正しい値は $V \/ (R tan 30 degree) approx 1.7 V \/ R$、誤りは約 $0.58 V \/ R$ です。緯線は北へ行くほど急に短くなるので、発散の大きさは、北緯 $45 degree$ での $V \/ R$ より大きいはずです。])
    #slip([(3) で、回転の値 $1.6 times 10^(-6)$ をそのまま羽根車の角速度とする], [回転は、直角な2本の腕の角速度の和です。羽根車は、その平均で回ります。], [剛体の回転では、回転が角速度の2倍になることを思い出すと、2倍大きいことに気づけます。])
  ]
  #further[
    地球は自転しているので、宇宙から見た空気の速度は、地球の回転の速度と風の速度の和です。北緯 $45 degree$ では、自転による回転の $hat(bold(r))$ 成分は約 $1.0 times 10^(-4) space "s"^(-1)$ で、(3) の風の分より約66倍も大きくなります。このため、地球くらいの大きさで広がる風や海の流れには、自転の影響が強く表れます。
  ]
]
