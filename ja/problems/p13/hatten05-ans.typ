#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：V(α) = (3/2)Ω²(I2 − I1) sin²α（V0 が山の高さ）。h が山より低いと揺れ、高いと回り続ける
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9 / 90
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-118 * sx, 0), (222 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((225 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$alpha$])
  content((0, 1.8 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  for (a, l) in ((-90, [$-90 degree$]), (90, [$90 degree$]), (180, [$180 degree$])) {
    line((a * sx, -0.06), (a * sx, 0.06), stroke: st)
    content((a * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((0.08, -0.13), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  curve(a => (a * sx, sy * calc.pow(calc.sin(a * 1deg), 2)), -112, 212, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  // 揺れ
  let e1 = 0.32
  let a1 = calc.asin(calc.sqrt(e1)) / 1deg
  line((-a1 * sx, e1 * sy), (a1 * sx, e1 * sy), stroke: (paint: c.green, thickness: 1.2pt))
  content((a1 * sx + 0.18, e1 * sy - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.green)[揺れる])
  // 回り続ける
  line((-112 * sx, 1.35 * sy), (212 * sx, 1.35 * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((212 * sx, 1.35 * sy + 0.07), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[回り続ける])
  content((135 * sx + 0.12, 0.55 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$V (alpha)$])
  line((90 * sx, 0), (90 * sx, sy), stroke: dot)
  content((90 * sx + 0.08, 0.3 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$V_0$])
})

#solution([5], level: "hatten", title: [月の長い軸は、なぜ地球を向くのか], aim: [引力のポテンシャルエネルギーを、物体の大きさについてテイラー展開し、慣性モーメントで書き直すこと。時刻で動く座標のラグランジアンから、つり合いの安定と、向きを保てる条件を読むこと。], fuda: "13-3, 13-4, 13-7, 6-1", back: [第7節の慣性テンソル（ある軸のまわりの慣性モーメント）、第3節のエネルギー関数、第4節の小さな振動とつり合いの安定、第6巻第1節の万有引力])[
  #plan[
    引力の大きさは場所によってわずかに違うので、月の向きによって $U$ が変わります。その違いは、$1 \/ abs(bold(R) + bold(r)_a)$ を $bold(r)_a$ の2次まで展開すると現れます。2次の項の和は、質量に距離の2乗をかけた和なので、慣性モーメントで書き直せます。

    (2) の月の自転の角速度は、公転の $Omega$ に $dot(alpha)$ を足したものです。(3) では、時刻を含まないラグランジアンのエネルギー関数が一定であることを使い、$alpha$ の1次元の運動として、山をこえるかどうかを調べます。
  ]
  #solve[
    #strong[(1)]　$bold(R)$ の向きの単位ベクトルを $bold(n)$ とし、$bold(r)_a$ の $bold(n)$ の向きの成分を $s_a = bold(n) dot bold(r)_a$ と書きます。距離の2乗を展開し、$R^2$ でくくります。
    $ abs(bold(R) + bold(r)_a)^2 = R^2 + 2 R s_a + abs(bold(r)_a)^2 = R^2 (1 + x), quad x = (2 s_a) / R + abs(bold(r)_a)^2 / R^2 $
    必要なのは $(1 + x)^(-1 \/ 2)$ です。テイラー展開すると $(1 + x)^(-1 \/ 2) approx 1 - x \/ 2 + 3 x^2 \/ 8$ です。$x$ の中には $abs(bold(r)_a) \/ R$ の1次の項があるので、2次まで求めるには、$x^2$ の項も要ります（$x^2 approx 4 s_a^2 \/ R^2$ です）。
    $ 1 / abs(bold(R) + bold(r)_a) approx 1 / R (1 - s_a / R - abs(bold(r)_a)^2 / (2 R^2) + (3 s_a^2) / (2 R^2)) $

    これに $-G M m_a$ をかけて足し合わせます。$s_a$ の1次の項は、$sum_a m_a bold(r)_a = bold(0)$（重心を原点にとったので）から消えます。
    $ U approx -(G M m) / R + (G M) / (2 R^3) sum_a m_a (abs(bold(r)_a)^2 - 3 s_a^2) $

    #strong[慣性モーメントで書き直します]。$bold(n)$ の向きの軸のまわりの慣性モーメントを $I_n$ と書きます。軸からの距離の2乗は、三平方の定理から $abs(bold(r)_a)^2 - s_a^2$ です。
    $ I_n = sum_a m_a (abs(bold(r)_a)^2 - s_a^2), quad "つまり" quad sum_a m_a s_a^2 = sum_a m_a abs(bold(r)_a)^2 - I_n $
    これを $U$ の和に入れると、向きで変わる $s_a$ が消えて、$I_n$ だけが残ります。
    $ sum_a m_a (abs(bold(r)_a)^2 - 3 s_a^2) = 3 I_n - 2 sum_a m_a abs(bold(r)_a)^2 $
    $sum_a m_a abs(bold(r)_a)^2$ は、重心からの距離だけで決まるので、月の向きを変えても変わりません（3つの主慣性モーメントの和の半分です）。したがって、向きで変わる部分は、次の1つの項です。
    $ U = "定数" + (3 G M) / (2 R^3) I_n $

    #kotae[地球と月の重心を結ぶ線を軸とする慣性モーメント $I_n$ だけで決まり、向きで変わる部分は $(3 G M \/ (2 R^3)) I_n$。]

    #strong[(2)]　#strong[ラグランジアン]。主軸3は軌道の面に垂直なので、月は、主軸3のまわりにだけ回ります。地球と月を結ぶ線は角速度 $Omega$ で回り、主軸1はそこからさらに $alpha$ だけ進んだ向きなので、月の自転の角速度は $Omega + dot(alpha)$ です。重心の運動エネルギーは一定です。

    $I_n$ は、$bold(n)$ の主軸の成分が $(cos alpha, -sin alpha, 0)$ なので、$bold(n)^upright(T) I bold(n)$ から $I_n = I_1 cos^2 alpha + I_2 sin^2 alpha$ です。$cos^2 alpha = 1 - sin^2 alpha$ と、$G M \/ R^3 = Omega^2$ を使うと、定数を除いて、次のようになります。
    $ L = 1 / 2 I_3 (Omega + dot(alpha))^2 - V (alpha), quad V (alpha) = 3 / 2 Omega^2 (I_2 - I_1) sin^2 alpha $

    #strong[ラグランジュ方程式]。一般化運動量 $I_3 (Omega + dot(alpha))$ の時間微分は、$Omega$ が一定なので $I_3 dot.double(alpha)$ です。$sin^2 alpha$ を $alpha$ で微分すると、$2 sin alpha cos alpha$、つまり $sin 2 alpha$ です。したがって、次の式になります。
    $ I_3 dot.double(alpha) = -3 / 2 Omega^2 (I_2 - I_1) sin 2 alpha $

    #strong[つり合いと安定]。$alpha$ が一定でいられるのは $sin 2 alpha = 0$ のとき、つまり $alpha = 0 degree$、$90 degree$、$180 degree$、$270 degree$ です。$I_2 > I_1$ なので、$V$ は $0 degree$ と $180 degree$ で谷の底、$90 degree$ と $270 degree$ で山の頂上です（図2）。安定なのは、主軸1が地球を向く $0 degree$ と $180 degree$ で、主軸2が地球を向く2つは不安定です。

    #strong[小さな揺れ]。$alpha = 0$ の近くでは $sin 2 alpha approx 2 alpha$ なので、$I_3 dot.double(alpha) approx -3 Omega^2 (I_2 - I_1) alpha$ となり、角振動数は次のとおりです（$180 degree$ のまわりでも同じです）。
    $ omega_0 = Omega sqrt((3 (I_2 - I_1)) / I_3) $

    #zu([2], fig2, [$alpha$ のポテンシャルエネルギー $V (alpha)$（青）。$V_0$ は山の高さ。エネルギーが $V_0$ より低いと、谷の中で揺れる（緑）。高いと、山をこえて回り続ける（橙の破線）。])

    #strong[引力の違いによる説明]。慣性モーメントがいちばん小さい主軸1は、質量がいちばん遠くまで広がっている向き、つまり長い軸です。長い軸が、地球と月を結ぶ線から傾いているとします。地球に近い側の端は、重心より強く引かれ、遠い側の端は、重心より弱く引かれます。

    重心といっしょに動きながら見ると、近い側の端は地球のほうへ、遠い側の端は地球と反対のほうへ引かれることになります。この2つの力は、長い軸を、地球と月を結ぶ線にそろえる向きに回します。だから、長い軸が地球を向く向きが安定です。

    #kotae[$I_3 dot.double(alpha) = -(3 \/ 2) Omega^2 (I_2 - I_1) sin 2 alpha$。\ 主軸1（長い軸）が地球を向く $0 degree$、$180 degree$ は安定、$90 degree$、$270 degree$ は不安定。小さな揺れの角振動数は $Omega sqrt(3 (I_2 - I_1) \/ I_3)$。]

    #strong[(3)]　#strong[揺れの周期]。角振動数の比に数値を入れます。
    $ omega_0 / Omega = sqrt(3 times 2.3 times 10^(-4)) = sqrt(6.9) times 10^(-2) approx 2.63 times 10^(-2) $
    周期は角振動数に反比例するので、揺れの周期は公転の周期を $2.63 times 10^(-2)$ で割った $27.3 \/ 0.0263 approx 1040$ 日で、約2.8年です。

    #strong[向きを保てる条件]。$L$ は時刻をじかに含まないので、エネルギー関数 $h$ が一定です。$L$ から $h = dot(alpha) (partial L \/ partial dot(alpha)) - L$ を計算します。
    $ h = I_3 (Omega + dot(alpha)) dot(alpha) - 1 / 2 I_3 (Omega + dot(alpha))^2 + V = 1 / 2 I_3 dot(alpha)^2 + V (alpha) - 1 / 2 I_3 Omega^2 $
    最後の項は定数です。したがって $alpha$ は、$V (alpha)$ の中の1次元の運動と同じように動きます。

    $alpha = 0$ を速さ $dot(alpha)_0$ で通るとき、$V = 0$ なので、エネルギーは $(1 \/ 2) I_3 dot(alpha)_0^2$ です。これが山の高さ $V_0 = (3 \/ 2) Omega^2 (I_2 - I_1)$ より大きいと、$alpha$ は $90 degree$ をこえて増え続け（または減り続け）、月は地球に対して回り続けます。その条件は次のとおりです。
    $ 1 / 2 I_3 dot(alpha)_0^2 > 3 / 2 Omega^2 (I_2 - I_1), quad "つまり" quad abs(dot(alpha)_0) / Omega > sqrt((3 (I_2 - I_1)) / I_3) approx 0.026 $
    $dot(alpha)_0$ は、自転の角速度 $Omega + dot(alpha)_0$ と公転の角速度 $Omega$ の差です。月が同じ面を向け続けるには、主軸1が地球を向く瞬間の自転の角速度が、公転の角速度の 2.6% 以内にそろっていなければなりません。

    #kotae[揺れの周期は約 1040 日（約2.8年）。\ 自転の角速度が、公転の角速度と 2.6% より大きくずれていると、同じ面を向け続けられない。]
  ]
  #verify(
    unit: [$G M \/ R^3 = Omega^2$ は 1/s² なので、$(G M \/ R^3) I_n$ は kg·m²/s² で、エネルギーの単位です。$I_3 dot.double(alpha)$ も $Omega^2 (I_2 - I_1)$ も kg·m²/s² で、トルクの単位 N·m にそろっています。],
    limit: [$I_1 = I_2$（主軸3のまわりに対称な形）なら、$V$ は0で、どの向きでも力を受けません。揺れの周期は限りなく長くなり、地球を向く理由がなくなります。球が引力でトルクを受けないことと合っています。],
    number: [軽い棒の両端に、質量 $m'$ の点を1つずつつけます（長さ $2 r$）。2つの点の $U$ を直接足し、$r \/ R$ の2次まで近似して、2つの向きで比べます。
      $ bold(n) "の向き" quad & -(G M m') / (R + r) - (G M m') / (R - r) approx -(2 G M m') / R (1 + r^2 / R^2) \
        "垂直な向き" quad & -(2 G M m') / sqrt(R^2 + r^2) approx -(2 G M m') / R (1 - r^2 / (2 R^2)) $
      差は $3 G M m' r^2 \/ R^3$ です。(1) の式で $I_n$ を0から $2 m' r^2$ に変えた値と一致します。],
  )
  #pitfall[
    #slip([(1) で、$(1 + x)^(-1 \/ 2) approx 1 - x \/ 2$ で止める], [$x$ の中に $2 s_a \/ R$ という1次の項があるので、$x^2$ の項も、$abs(bold(r)_a) \/ R$ の2次の項を生みます。], [止めると、残るのは $abs(bold(r)_a)^2$ の和だけで、$U$ が月の向きによらなくなります。棒を縦に置いても横に置いても同じになることから気づけます。])
    #slip([同じ面を向けている月は自転していないと考え、「2.6%」を、自転の角速度そのものの上限と読む], [同じ面を地球に向けたまま1周する月は、慣性系から見ると、1周のあいだに1回自転しています。$dot(alpha) = 0$ のときの自転の角速度は $Omega$ です。], [自転していなければ $Omega + dot(alpha) = 0$、つまり $dot(alpha) = -Omega$ で、地球からは、1周のあいだに月の全部の面が見えるはずです。])
    #slip([小さな揺れで $sin 2 alpha approx alpha$ とする], [$sin$ の中は $2 alpha$ なので、$sin 2 alpha approx 2 alpha$ です。], [周期が $sqrt(2)$ 倍の約 1470 日になります。$V$ の2階微分 $3 Omega^2 (I_2 - I_1)$ を $I_3$ で割って確かめると気づけます。])
  ]
  #further[
    細長い棒の形の人工衛星（$I_1 approx 0$、$I_2 = I_3$）では、角振動数が $sqrt(3) Omega$、周期が公転の約 0.58 倍で、同じしくみで長い軸を地球に向けておけます。実際の月の軌道は円でなく楕円なので、月から見た地球の向きは、これとは別に毎月揺れます。近い側と遠い側で引力が違うことの意味は、第48巻第1節「等価原理」で、もう一度考えます。
  ]
]
