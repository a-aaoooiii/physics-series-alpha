#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：打った直後（少しあと）の形。(a) 下を打つ：上のおもりは動かず、下の棒だけが傾く。(b) 上を打つ：下のおもりは動かず、2本の棒が折れる
#let fig-after = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hatch(x) = {
    line((x - 0.7, 0), (x + 0.7, 0), stroke: (paint: c.sub, thickness: 1pt))
    for k in range(6) { line((x - 0.6 + k * 0.24, 0), (x - 0.48 + k * 0.24, 0.14), stroke: (paint: c.sub, thickness: 0.4pt)) }
  }
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  let l = 1.5
  // (a)
  let x = 0
  hatch(x)
  line((x, 0), (x, -2 * l), stroke: dash)
  let q = (x + 0.42, -l - calc.sqrt(l * l - 0.42 * 0.42))
  line((x, 0), (x, -l), stroke: (paint: c.ink, thickness: 1.2pt))
  line((x, -l), q, stroke: (paint: c.ink, thickness: 1.2pt))
  circle((x, -l), radius: 0.13, fill: c.blue, stroke: none)
  circle(q, radius: 0.13, fill: c.orange, stroke: none)
  arr((q.at(0) + 0.16, q.at(1)), (q.at(0) + 1.1, q.at(1)), color: c.red, w: 1.1pt)
  content((q.at(0) + 1.16, q.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$J \/ m_2$])
  content((x + 0.22, -l), anchor: "west", lab(size: 8pt, fill: c.blue)[動き出さない])
  content((x + 0.4, -2 * l - 0.35), anchor: "north", lab(size: 8.5pt)[(a) 下を打った直後])
  // (b)
  let x = 5.4
  hatch(x)
  line((x, 0), (x, -2 * l), stroke: dash)
  let q = (x + 0.42, -calc.sqrt(l * l - 0.42 * 0.42))
  line((x, 0), q, stroke: (paint: c.ink, thickness: 1.2pt))
  let yb = q.at(1) - calc.sqrt(l * l - 0.42 * 0.42)
  line(q, (x, yb), stroke: (paint: c.ink, thickness: 1.2pt))
  circle(q, radius: 0.13, fill: c.blue, stroke: none)
  circle((x, yb), radius: 0.13, fill: c.orange, stroke: none)
  arr((q.at(0) + 0.16, q.at(1)), (q.at(0) + 1.1, q.at(1)), color: c.red, w: 1.1pt)
  content((q.at(0) + 1.16, q.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$J \/ m_1$])
  content((x + 0.22, yb), anchor: "west", lab(size: 8pt, fill: c.orange)[動き出さない])
  content((x + 0.4, -2 * l - 0.35), anchor: "north", lab(size: 8.5pt)[(b) 上を打った直後])
})

#solution([5], level: "hyojun", title: [2重振り子をたたく：2つの一般化運動量の意味], display: [2重振り子をたたく：\ 2つの一般化運動量の意味], aim: [一般化運動量の中身を、その座標を動かしたとき何が動くかから読むこと。打撃を、一般化運動量の変わり方として扱うこと。], fuda: "12-7, 12-10, 5-1", back: [第7節の一般化運動量、第10節の2重振り子と基準振動、第5巻第1節の力積])[
  #plan[
    打つ時間は短いので、位置は変わらず、速度だけが変わります。ラグランジュ方程式 $dot(p)_j = partial L \/ partial theta_j$ を打つあいだだけ積分すると、$p_1$ と $p_2$ がどれだけ増えるかがわかります。(1) で $p_1$、$p_2$ を $v_1$、$v_2$ の式にしておけば、そこから打った直後の速度が決まります。

    打ったあとは外から力を加えないので、2つの基準振動の重ね合わせです。係数は、打った直後の角（どちらも0）と角速度で決めます。
  ]
  #solve[
    #strong[(1)]　$L$ を $dot(theta)_1$、$dot(theta)_2$ で偏微分します。
    $ p_1 &= (m_1 + m_2) ell_1^2 dot(theta)_1 + m_2 ell_1 ell_2 dot(theta)_2 cos(theta_1 - theta_2) \
      p_2 &= m_2 ell_2^2 dot(theta)_2 + m_2 ell_1 ell_2 dot(theta)_1 cos(theta_1 - theta_2) $
    $x_1$、$x_2$ を時刻で微分して $theta_1 = theta_2 = 0$ とすると、おもりの水平な速度は $v_1 = ell_1 dot(theta)_1$、$v_2 = ell_1 dot(theta)_1 + ell_2 dot(theta)_2$ です。上の2式に $cos 0 = 1$ を入れて、$m_1$ の項と $m_2$ の項にまとめると、次のようになります。
    $ p_1 &= ell_1 (m_1 ell_1 dot(theta)_1 + m_2 (ell_1 dot(theta)_1 + ell_2 dot(theta)_2)) = ell_1 (m_1 v_1 + m_2 v_2) \
      p_2 &= ell_2 m_2 (ell_1 dot(theta)_1 + ell_2 dot(theta)_2) = ell_2 m_2 v_2 $

    上のおもりの、支点のまわりの角運動量は $ell_1 m_1 v_1$ です。$p_1$ には、そのほかに下のおもりの分 $ell_1 m_2 v_2$ が入っています。$theta_2$ を止めて $theta_1$ だけを動かすと、下の棒は傾きを変えずに平行に動き、2つのおもりが#strong[どちらも] $ell_1 dif theta_1$ だけ水平に動くからです。$p_1$ は、$theta_1$ を動かすといっしょに動くもの全部の運動量に、動く割合 $ell_1$ をかけたものです。
    #kotae[$p_1 = ell_1 (m_1 v_1 + m_2 v_2)$、$p_2 = ell_2 m_2 v_2$。$theta_1$ を動かすと2つのおもりがどちらも動くので、$p_1$ には下のおもりの運動量も入る。]

    #strong[(2)]　下のおもりを打つときは、$L$ に $F(t) x_2 = F(t)(ell_1 sin theta_1 + ell_2 sin theta_2)$ を足します。打つあいだは $theta_1 = theta_2 = 0$ なので、$partial L \/ partial theta_1$ と $partial L \/ partial theta_2$ のうち、$sin$ のかかる項（重力の項と、$dot(theta)_1 dot(theta)_2$ の項）はどれも0です。残るのは、足した項だけです。
    $ dot(p)_1 = F(t) ell_1 cos 0 = F(t) ell_1, quad dot(p)_2 = F(t) ell_2 $
    打つあいだ積分すると、$integral F dif t = J$ なので、$p_1$ は $J ell_1$、$p_2$ は $J ell_2$ だけ増えます。はじめは止まっていて、どちらも0でした。(1) の式から
    $ m_1 v_1 + m_2 v_2 = J, quad m_2 v_2 = J $
    です。2つ目から $v_2 = J \/ m_2$、これを1つ目に入れて $v_1 = 0$ です。

    上のおもりを打つときは、足すのは $F(t) x_1 = F(t) ell_1 sin theta_1$ です。$theta_2$ を含まないので、$p_1$ だけが $J ell_1$ 増え、$p_2$ は0のままです。
    $ m_1 v_1 + m_2 v_2 = J, quad m_2 v_2 = 0 $
    したがって $v_2 = 0$、$v_1 = J \/ m_1$ です。

    打たれなかったおもりを水平に動かせるものは、棒の力だけです。軽い棒の両端のつなぎ目はなめらかなので、棒の力は棒に沿った向きにしかはたらきません。打つあいだ棒は鉛直なので、棒の力も鉛直で、水平の成分がありません。そのため、もう1つのおもりは動き出しません（図2）。
    #kotae[下を打つと $v_1 = 0$、$v_2 = J \/ m_2$。上を打つと $v_1 = J \/ m_1$、$v_2 = 0$。\ 鉛直な棒は、水平の力を伝えられないから。]

    #zu([2], fig-after, [打った少しあとの形（傾きは大きく描いた）。破線は打つ前の位置。(a) 下を打つと、上のおもりは止まったまま、下の棒だけが傾き始める。(b) 上を打つと、下のおもりは止まったまま、2本の棒が逆の向きに傾き始める。])

    #strong[(3)]　打った直後は $theta_1 = theta_2 = 0$ です。2つの基準振動の $theta_1$ の分は、$theta_1 = 0$ から和が0、$theta_2 = 0$ から差も0なので、どちらも0です。$t = 0$ で0になる単振動は $sin$ の形なので、$A$、$B$ を定数として、2つの基準振動を次のように重ねます。
    $ theta_1 &= A sin omega_- t + B sin omega_+ t \
      theta_2 &= sqrt(2) A sin omega_- t - sqrt(2) B sin omega_+ t $
    次に角速度です。(2) から $v_1 = 0$、$v_2 = J \/ m = u$ なので、打った直後は $dot(theta)_1 = 0$、$dot(theta)_2 = u \/ ell$ です。上の2式を微分して $t = 0$ とすると
    $ A omega_- + B omega_+ = 0, quad sqrt(2) (A omega_- - B omega_+) = u / ell $
    です。1つ目から $B omega_+ = -A omega_-$ で、2つ目に入れると $2 sqrt(2) A omega_- = u \/ ell$ です。したがって
    $ A = u / (2 sqrt(2) ell omega_-), quad B = - u / (2 sqrt(2) ell omega_+) $
    で、もとの式に戻すと次のとおりです。
    $ theta_1 &= u / (2 sqrt(2) ell) ((sin omega_- t) / omega_- - (sin omega_+ t) / omega_+) \
      theta_2 &= u / (2 ell) ((sin omega_- t) / omega_- + (sin omega_+ t) / omega_+) $
    #kotae[$theta_1 = (u \/ (2 sqrt(2) ell)) ((sin omega_- t) \/ omega_- - (sin omega_+ t) \/ omega_+)$ \ $theta_2 = (u \/ (2 ell)) ((sin omega_- t) \/ omega_- + (sin omega_+ t) \/ omega_+)$]

    #strong[(4)]　$z = omega t$ が小さいとき、$(sin omega t) \/ omega approx t - omega^2 t^3 \/ 6$ です。$theta_1$ では引き算なので $t$ の項が消え、$t^3$ の項が残ります。
    $ theta_1 approx u / (2 sqrt(2) ell) dot (omega_+^2 - omega_-^2) / 6 t^3 $
    問題文の2つの角振動数から $omega_+^2 - omega_-^2 = (2 + sqrt(2)) omega_0^2 - (2 - sqrt(2)) omega_0^2 = 2 sqrt(2) omega_0^2$ なので、$2 sqrt(2)$ が約分されて、次の式になります。
    $ theta_1 approx (u omega_0^2) / (6 ell) t^3 $

    $t$ の項の係数は、打った直後の角速度 $dot(theta)_1$ です。(2) のとおり上のおもりは動き出さないので、0です。$t^2$ の項の係数は、打った直後の $dot.double(theta)_1$ の半分です。打った直後は、まだ2本の棒が鉛直で、上のおもりに水平の力がはたらかないので、これも0です。

    下の棒が傾いて初めて、上のおもりは横に引かれます。下の棒の傾きは $theta_2 approx (u \/ ell) t$ と $t$ に比例して増えるので、上のおもりの加速度も $t$ に比例し、2回積分した $theta_1$ は $t^3$ に比例します。
    #kotae[$t^3$ に比例し、$theta_1 approx (u omega_0^2 \/ (6 ell)) t^3$。打った直後は、上のおもりの速度も、上のおもりにはたらく水平の力も0なので、$t$ と $t^2$ の項がない。]
  ]
  #verify(
    unit: [$J$ は N·s = kg·m/s なので、$u = J \/ m$ は m/s です。$u omega_0^2 t^3 \/ ell$ は（m/s）×（1/s²）× s³ ÷ m で単位がなくなり、角（rad）として合います。],
    limit: [下を打った直後の $dot(theta)_2 = J \/ (m_2 ell_2)$ には、$m_1$ も $ell_1$ も入っていません。長さ $ell_2$ のふつうの振り子を打ったときと同じ式です。上のおもりが動き出さず、支点の代わりをしていることと合います。],
    other: [(4) を、力から出してみます。はじめのうち、下の棒の張力はほぼ $m g$ で、その水平の成分はほぼ $m g theta_2 approx m g (u \/ ell) t$ です。上のおもりの運動方程式 $m ell dot.double(theta)_1 approx m g (u \/ ell) t$ を2回積分すると、$theta_1 approx g u t^3 \/ (6 ell^2) = u omega_0^2 t^3 \/ (6 ell)$ で、一致します。],
  )
  #pitfall[
    #slip([$p_1$ を上のおもりの角運動量 $ell_1 m_1 v_1$ だとして、下を打った直後を求める。], [$p_1$ には下のおもりの分 $ell_1 m_2 v_2$ も入っています。], [$v_1 = J \/ m_1$、$v_2 = J \/ m_2$ となり、水平の運動量の和が $2 J$ です。棒が鉛直なら支点は水平の力を出せないので、和は、与えた力積 $J$ と等しいはずです。])
    #slip([打ったのは下のおもりだから、変わるのは $p_2$ だけだとする。], [$x_2$ は $theta_1$ も含むので、下への力は $p_1$ も変えます。], [$m_1 v_1 + m_2 v_2 = 0$ から $v_1 = -J \/ m_1$ となり、上のおもりが、打った向きと逆に動き出すことになります。])
    #slip([上を打ったとき、下は動き出さないから $dot(theta)_2 = 0$ だとする。], [動き出さないのは下のおもり（$v_2 = 0$）で、下の棒の角ではありません。], [$dot(theta)_2 = 0$ なら $v_2 = ell_1 dot(theta)_1 = v_1$ で、下のおもりも動いてしまいます。正しくは $dot(theta)_2 = -v_1 \/ ell_2$ で、図2 (b) のように棒が折れます。])
  ]
  #further[
    $p_1 + p_2 = ell_1 m_1 v_1 + (ell_1 + ell_2) m_2 v_2$ は、2つのおもりの支点のまわりの角運動量の和です。$theta_1$ と $theta_2$ を同じだけ増やすと、全体が支点のまわりに回るからです。重力がなければ、この和は一定に保たれます。座標のずらし方と、一定に保たれる量の関係は、第13巻第1節「対称性と保存則」で一般の形になります。
  ]
]
