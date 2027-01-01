#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：東西のずれ（cm）と高さ（m）。北緯 60°、v0 = 49 m/s。青：投げ上げ、橙の破線：同じ高さから落とす
// 投げ上げ x = −2ω cosλ (v0 t²/2 − g t³/6)、落下 x = (1/3) ω g t³ cosλ
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 0.034)
  let w = 7.29e-5 * 0.5 * 100
  let up(t) = ((-2 * w * (49 * t * t / 2 - 9.8 * t * t * t / 6)) * sx, (49 * t - 4.9 * t * t) * sy)
  let dn(t) = ((w * 9.8 * t * t * t / 3) * sx, (122.5 - 4.9 * t * t) * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-6.8 * sx, 0), (3.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 140 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.9 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[東へのずれ（cm）])
  content((0, 140 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ（m）])
  for k in (-6, -4, -2, 2) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (50, 100) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((if k == 50 { 0.12 } else { -0.12 }, k * sy), anchor: if k == 50 { "west" } else { "east" }, lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(up, 0, 10, n: 100, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(dn, 0, 5, n: 60, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  // 向きの矢印
  arr(up(1.9), up(2.1), color: c.blue, w: 1.2pt)
  arr(up(7.9), up(8.1), color: c.blue, w: 1.2pt)
  arr(up(5), (up(5).at(0) - 0.95, up(5).at(1)), color: c.red, w: 1.2pt)
  content((up(5).at(0) - 0.5, up(5).at(1) + 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[最高点でも西向きの速度])
  circle(up(5), radius: 0.06, fill: c.ink, stroke: none)
  circle(up(10), radius: 0.06, fill: c.blue, stroke: none)
  circle(dn(5), radius: 0.06, fill: c.orange, stroke: none)
  content((up(10).at(0) - 0.1, 0.12), anchor: "south-east", lab(size: 8pt, fill: c.blue)[西へ 6.0 cm])
  content((dn(5).at(0) + 0.1, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[東へ 1.5 cm])
  content((up(8).at(0) - 0.12, up(8).at(1)), anchor: "east", lab(fill: c.blue)[投げ上げる])
  content((dn(3.6).at(0) + 0.3, dn(3.6).at(1)), anchor: "west", lab(fill: c.orange)[落とす])
})

#solution([9], level: "kihon", title: [真上に投げ上げたボールは、どこに落ちるか], aim: [コリオリ力の式を時刻で積分して、東西の速度を高さと結びつけ、はじめの速度の違いがずれの向きを変えることを読むこと。], fuda: "7-8", back: [第8節の動く物体とコリオリ力、例題「落とした物体は東へずれる」])[
  #plan[東西の加速度は、鉛直の速度 $v_z$ に比例します。$v_z$ は高さ $z$ の導関数なので、1回積分すると、$v_x$ は $z$ そのものに比例します。もう1回積分すると、ずれが出ます。(3) は、落とすときと投げ上げるときで、最高点での $v_x$ がどう違うかを比べます。]
  #solve[
    #strong[(1)]　東西にはたらく力は、コリオリ力の東向きの成分だけです。$v_y = 0$、$v_z = upright(d) z \/ upright(d) t$ なので、質量 $m$ で割ると、運動方程式は次のとおりです。
    $ (dif v_x) / (dif t) = -2 omega cos lambda (dif z) / (dif t) $
    $omega cos lambda$ は一定なので、右辺は $-2 omega z cos lambda$ の導関数です。両辺の導関数が等しいので、$v_x$ と $-2 omega z cos lambda$ の差は定数です。投げた瞬間は $v_x = 0$、$z = 0$ なので、この定数は0で
    $ v_x = -2 omega z cos lambda $
    です。この式には時刻が直接出てこないので、同じ高さなら、上りでも下りでも $v_x$ は同じです。
    #kotae[運動方程式の両辺が時刻の導関数なので、そのまま積分できる。はじめに $v_x = 0$、$z = 0$ だったことから、示す式になる。]

    #strong[(2)]　地面にもどる時刻は、$v_0 t - (1 \/ 2) g t^2 = 0$ から $T = 2 v_0 \/ g$ です。ずれは $v_x$ を0から $T$ まで積分したもので
    $ x = -2 omega cos lambda integral_0^T (v_0 t - 1 / 2 g t^2) dif t = -2 omega cos lambda (1 / 2 v_0 T^2 - 1 / 6 g T^3) $
    です。かっこの中に $T = 2 v_0 \/ g$ を入れると、$2 v_0^3 \/ g^2 - (4 \/ 3) v_0^3 \/ g^2 = (2 \/ 3) v_0^3 \/ g^2$ なので、ずれは次のようになります。
    $ x = -4 / 3 (omega v_0^3 cos lambda) / g^2 $
    負なので、西へずれます。

    数を入れます。$v_0 \/ g = 49 \/ 9.8 = 5.0$~s なので、$v_0^3 \/ g^2$ は $49 times 5.0^2 = 1225$（$"m" dot "s"$）です。$cos 60 degree = 1 \/ 2$ を使うと、ずれは次の値になります。
    $ x = -4 / 3 times 7.29 times 10^(-5) times 1225 times 1 / 2 approx -0.060 "m" $
    #kotae[西へ $(4 \/ 3) omega v_0^3 cos lambda \/ g^2$。北緯 $60 degree$、49 m/s では、西へおよそ 6.0 cm。]

    #strong[(3)]　最高点から落ちる時間は、上る時間と同じ $t_1 = v_0 \/ g$（ここでは 5.0 s）です。落とすときのずれは
    $ 1 / 3 omega g (v_0 / g)^3 cos lambda = 1 / 3 (omega v_0^3 cos lambda) / g^2 $
    で、東へおよそ 1.5 cm です。(2) のずれは、大きさがちょうど4倍で、向きが逆です。

    東向きの加速度は、落ちているあいだ、どちらのボールにも同じようにはたらいています。違うのは、落ち始めるときの東西の速度です。静かに落とすボールは $v_x = 0$ から始まるので、東へ動き出します。投げ上げたボールは、上っているあいだに西向きに加速されてきたので、最高点（高さ 122.5 m）では
    $ v_x = -2 times 7.29 times 10^(-5) times 122.5 times 1 / 2 approx -0.0089 "m/s" $
    で西へ動いています。落ちるときの東向きの加速度は、この西向きの速度を減らしていくだけで、ちょうど0になるのは、$z = 0$、つまり地面にもどった瞬間です。だから、途中で東へ動くことはなく、上りでも下りでも西へずれます（図1）。
    #kotae[大きさが4倍で、向きが逆（$-4$ 倍）。最高点で西向きの速度をもっていて、\ 落ちるあいだの東向きの加速度は、それを地面でちょうど0にするだけだから。]
  ]
  #zu([1], fig-k09a, [北緯 $60 degree$ で、49 m/s で投げ上げたボール（青）と、その最高点の高さから静かに落としたボール（橙の破線）。横は cm、縦は m なので、東西のずれを大きく引きのばして描いている。])
  #verify(
    unit: [$omega v_0^3 \/ g^2$ の単位は $(1\/"s") dot ("m/s")^3 \/ ("m/s"^2)^2 = "m"$ で、長さです。],
    limit: [北極（$cos lambda = 0$）では、ずれは0です。ボールの速度が自転の軸に平行なので、コリオリ力がはたらきません。],
    number: [下りだけのずれを別に求めます。最高点の速度のまま 5.0 s 進むと、西へおよそ 4.5 cm、そのあいだの加速度で東へ 1.5 cm もどるので、下りは西へ 3.0 cm です。上りも、同じ高さで同じ $v_x$ なので 3.0 cm で、合わせて 6.0 cm になります。],
  )
  #pitfall[
    - 「上りで西へ、下りで東へ同じだけずれるので、投げた点にもどる」→逆になるのは加速度で、速度ではありません。→(1) の式では、$z > 0$ のあいだ $v_x$ はずっと負（西向き）なので、東へもどることはないとわかります。
    - 最高点で $v_x = 0$ になると思い、下りに「落としたときの式」をそのまま使う→最高点で0になるのは $v_z$ です。→この考えだと、上りの西 3.0 cm と下りの東 1.5 cm で、合わせて西へ 1.5 cm になります。(1) の式に $z = 122.5$~m を入れると、$v_x$ が0でないことに気づけます。
  ]
  #further[慣性系から見ても、同じ式が出ます。赤道で、高さ $z$ まで上ったボールを考えると、地球の引力は中心を向くので、地軸のまわりの角運動量 $m r^2 phi'$ が変わりません（$r$ は中心からの距離、$phi'$ は角速度）。$r$ が $R$ から $R + z$ に増えると、角速度はおよそ $omega (1 - 2 z \/ R)$ に減り、地面より $2 omega z$ だけ遅れます。これが $v_x = -2 omega z$ です。]
]
