#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 屋根 g(t) = A·min(t, T − t)（破線）と、その下の走り方の例 v = A t (1 − t/T)（実線）。右 速さの上限があるときの台形
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let blue = (paint: c.blue, thickness: 1.4pt)
  let roof = (paint: c.orange, thickness: 1.1pt, dash: "dashed")
  let axes(ox, w, h) = {
    line((ox - 0.15, 0), (ox + w + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.12), (ox, h + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((ox, h + 0.41), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
  }
  let tick(x, y, body, anchor: "north") = {
    line((x, y - 0.06), (x, y + 0.06), stroke: st)
    content((x, y - 0.14), anchor: anchor, lab(size: 8pt, fill: c.sub, body))
  }
  // 左：屋根と、その下の走り方
  let sx = 3.2
  let sy = 3.2
  axes(0, sx, 0.5 * sy)
  line((0, 0), (0.5 * sx, 0.5 * sy), (sx, 0), stroke: roof)
  fplot(u => u * (1 - u), 0, 1, sx: sx, sy: sy, n: 80, stroke: blue)
  tick(0.5 * sx, 0, [$T \/ 2$])
  tick(sx, 0, [$T$])
  line((0, 0.5 * sy), (0.5 * sx, 0.5 * sy), stroke: dot)
  content((-0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$A T \/ 2$])
  content((0.13 * sx, 0.24 * sy), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$A t$])
  content((0.86 * sx, 0.24 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$A (T - t)$])
  content((0.5 * sx, 0.12 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[走り方の例])
  // 右：速さの上限 V があるときの台形
  let ox = 5.4
  let h = 1.25
  axes(ox, sx, h + 0.3)
  line((ox, 0), (ox + 0.25 * sx, h), (ox + 0.75 * sx, h), (ox + sx, 0), stroke: blue)
  line((ox, h), (ox + 0.25 * sx, h), stroke: dot)
  content((ox - 0.1, h), anchor: "east", lab(size: 8pt, fill: c.sub)[$V$])
  line((ox + 0.25 * sx, 0), (ox + 0.25 * sx, h), stroke: dot)
  line((ox + 0.75 * sx, 0), (ox + 0.75 * sx, h), stroke: dot)
  tick(ox + 0.25 * sx, 0, [$V \/ A$])
  tick(ox + 0.75 * sx, 0, [$T - V \/ A$])
  tick(ox + sx, 0, [$T$], anchor: "north-west")
  content((ox + 0.5 * sx, h + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[速さ $V$ で進む])
})

#solution([4], level: "hatten", title: [加速度の上限と、いちばん早く着く走り方], aim: [「どんな走り方でも」を示すために、速度を上からおさえる不等式を作り、それを積分して時間の下限を出すこと。等号の条件から、いちばん早い走り方を決めること。], fuda: "1-4, 1-5, 1-8", back: [第5節の定積分（長方形の和）と初期条件、第4節の加速度、第8節の一定の力のもとでの運動])[
  #plan[
    (1) の $v$-$t$ グラフは三角形で、その面積が $D$ です。

    (2) では、どんな走り方でも、速度のグラフがこの三角形と同じ形の「屋根」の下にあることを示します。止まった状態から加速度 $A$ 以下で速くなるなら $v(t) <= A t$、時刻 $T$ に止まるには $v(t) <= A (T - t)$ でなければなりません。この2つを合わせて積分すると、進める距離に上限がつき、時間の下限になります。

    (3) は、屋根に速さの上限の「天井」が加わって、台形になります。$T$ の長さで場合分けします。
  ]
  #solve[
    #strong[(1)]　前半の $0 <= t <= T_0 \/ 2$ では、加速度 $A$ で速くなるので $v = A t$ です。後半は加速度 $-A$ で遅くなり、時刻 $T_0$ に止まるので $v = A (T_0 - t)$ です。$t = T_0 \/ 2$ で、どちらも $A T_0 \/ 2$ になってつながります。

    $v$-$t$ グラフは二等辺三角形で、図1の左の破線と同じ形です。進む距離はこの三角形の面積なので
    $ D = 1 / 2 dot T_0 dot (A T_0) / 2 = (A T_0^2) / 4 quad "より" quad T_0 = 2 sqrt(D / A) $
    です。いちばん大きな速さは $A T_0 \/ 2 = sqrt(A D)$ です。

    #kotae[$v$-$t$ グラフは、底辺 $T_0$、高さ $A T_0 \/ 2$ の二等辺三角形。$T_0 = 2 sqrt(D \/ A)$。]

    #strong[(2)]　$abs(a) <= A$、$v(0) = v(T) = 0$、$integral_0^T v dif t = D$ を満たす走り方を、どれか1つ考えます。まず、2つの不等式を示します。

    1つ目。時刻 $t$ の速度は、$v(0) = 0$ から $v(t) = integral_0^t a dif s$ です。区間のどこでも $a <= A$ です。定積分は長方形の和の極限なので、どの長方形も高さが $A$ 以下なら、積分も、高さをすべて $A$ にした積分以下になります。
    $ v(t) = integral_0^t a dif s <= integral_0^t A dif s = A t $

    2つ目。$t$ から $T$ までの速度の変化は $v(T) - v(t) = integral_t^T a dif s$ で、どこでも $a >= -A$ なので
    $ v(T) - v(t) >= integral_t^T (-A) dif s = -A (T - t) $
    です。ここに $v(T) = 0$ を入れ、両辺に $-1$ をかけます。不等号の向きが変わるので
    $ v(t) <= A (T - t) $
    です。

    2つを合わせると、どの時刻でも、$v(t)$ は $A t$ と $A (T - t)$ の小さいほう以下です。この小さいほうを $g(t)$ とおくと、$g$ のグラフは底辺 $T$、高さ $A T \/ 2$ の三角形の「屋根」です（図1の左）。$v <= g$ を0から $T$ まで積分すると
    $ D = integral_0^T v dif t <= integral_0^T g dif t = 1 / 2 dot T dot (A T) / 2 = (A T^2) / 4 $
    です。両辺を $A \/ 4$ で割って平方根をとると
    $ T >= 2 sqrt(D / A) $
    です。途中で後ろへ戻る（$v < 0$ になる）走り方があっても、$v <= g$ は成り立つので、この結論は変わりません。

    等号が成り立つときを考えます。$T = 2 sqrt(D \/ A)$ なら
    $ integral_0^T (g - v) dif t = (A T^2) / 4 - D = 0 $
    です。$g - v$ は切れ目なく変わり、どこでも0以上です。もし、ある時刻で $g - v > 0$ なら、切れ目なく変わることから、その時刻のまわりの短い区間でも $g - v$ はある正の数より大きく、積分は正になってしまいます。したがって、どの時刻でも $v = g$ です。

    つまり $t <= T \/ 2$ では $v = A t$、$t >= T \/ 2$ では $v = A (T - t)$ で、(1) の走り方そのものです。

    #zu([1], fig1, [左：加速度の大きさが $A$ 以下なら、どんな走り方の速度（実線は例）も、破線の三角形の「屋根」の下にある。屋根の面積 $A T^2 \/ 4$ が、進める距離の上限。右：速さの上限 $V$ もあるときの、いちばん早い走り方（台形）。])

    #kotae[どんな走り方でも $v(t)$ のグラフは三角形の「屋根」の下にあるので、$T >= 2 sqrt(D \/ A)$。等号は $v(t)$ が屋根と重なるときだけで、それは (1) の走り方。]

    #strong[(3)]　(2) の2つの不等式に、$v(t) <= V$ が加わります。どの時刻でも、$v(t)$ は $A t$、$V$、$A (T - t)$ のうちいちばん小さいもの以下です。このいちばん小さいものを $h(t)$ とおき、$T$ の長さで場合を分けます。

    $T >= 2 V \/ A$ のとき。$A t$ が $V$ に届く時刻 $V \/ A$ は、$A (T - t)$ が $V$ を下回りはじめる時刻 $T - V \/ A$ より前か、同じ時刻です。そこで、$h$ は0から $V \/ A$ までは $A t$、$T - V \/ A$ までは $V$、そのあとは $A (T - t)$ で、グラフは台形になります（図1の右）。

    台形の面積は、たて $V$、よこ $T$ の長方形から、両端の直角三角形（どちらも面積 $(1 \/ 2)(V \/ A) V$）を引いて
    $ integral_0^T h dif t = V T - V^2 / A $
    です。$D <= V T - V^2 \/ A$ を $T$ について解くと
    $ T >= D / V + V / A $
    です。

    $T < 2 V \/ A$ のとき。このときは、屋根のいちばん高いところ $A T \/ 2$ が、天井の $V$ より低くなります。速さは上限に達しないので $h = g$ で、(2) と同じく $T >= 2 sqrt(D \/ A)$ です。ところが $D >= V^2 \/ A$ なので
    $ 2 sqrt(D / A) >= 2 sqrt(V^2 / A^2) = (2 V) / A $
    で、$T >= 2 V \/ A$ となり、場合の仮定 $T < 2 V \/ A$ と合いません。したがって、この場合は起こりません。

    以上から、$D >= V^2 \/ A$ なら $T >= D \/ V + V \/ A$ です。等号が成り立つのは、(2) と同じ理由で $v = h$ のときです。加速度 $A$ で速さ $V$ まで速くなり、しばらく $V$ で進み、加速度 $-A$ で止まる走り方で、$v$-$t$ グラフは図1の右の台形です。

    数値では、$V^2 \/ A = 400$~m なので、$D = 1600$~m はこの条件を満たします。かかる時間の最小は
    $ D / V + V / A = 1600 / 20 + 20 / 1.0 = 80 + 20 = 100 "s" $
    です。速さの上限がない (1) の走り方では $T_0 = 2 sqrt(1600 \/ 1.0) = 80$~s ですが、いちばん大きな速さが $sqrt(A D) = 40$~m/s になり、上限 20 m/s をこえてしまいます。

    #kotae[$T >= D \/ V + V \/ A$。等号は、加速度 $A$、一定の速さ $V$、加速度 $-A$ と続く台形の走り方。数値では最小の時間が 100 s で、上限がない場合の 80 s より 20 s 長い。]
  ]
  #verify(
    unit: [$D \/ A$ の単位は m ÷ (m/s²) $=$ s² なので、$sqrt(D \/ A)$ は s です。$D \/ V$ も $V \/ A$ も s なので、足した $D \/ V + V \/ A$ も s で、どちらも時間です。],
    limit: [$D = V^2 \/ A$ では $D \/ V + V \/ A = 2 V \/ A = 2 sqrt(D \/ A)$ となり、(2) と (3) の答えがつながります。$A -> infinity$（すぐに速さ $V$ になれる）とすると $T >= D \/ V$ で、ずっと速さ $V$ で進む時間に戻ります。],
    number: [台形の走り方では、速くなる 20 s に 200 m、止まる 20 s に 200 m、そのあいだの 60 s に $20 times 60 = 1200$~m 進み、合計 1600 m です。三角形の走り方でも、前半と後半に $(1 \/ 2) times 40 times 40 = 800$~m ずつで、合計 1600 m です。],
  )
  #pitfall[
    - (1) の走り方で $T_0 = 2 sqrt(D \/ A)$ を計算しただけで「これが最小」とする誤り：示すべきは「どんな走り方でも」です。答案の中に、1つの走り方だけでなく、すべての走り方で成り立つ不等式（屋根の下にあること）があるかを見直すと気づけます。
    - $v(t) <= A t$ だけを積分して $D <= A T^2 \/ 2$、$T >= sqrt(2 D \/ A)$ とする誤り：正しい不等式ですが、止まる条件を使っていないので、この時間では着けません。(3) の数値なら約 57 s で、本当の最小の 80 s より短くなります。等号のときの走り方（ずっと加速度 $A$）では、時刻 $T$ に速さが約 57 m/s あり、止まっていないことで気づけます。
    - (3) で、場合分けをせずに台形の面積を使う誤り：$T < 2 V \/ A$ では、台形の平らな部分の長さ $T - 2 V \/ A$ が負になります。たとえば $A = 1.0 space "m/s"^2$、$V = 20$~m/s、$T = 30$~s では、台形の式は 200 m、三角形の屋根の面積は 225 m で食いちがいます。平らな部分の長さが0以上かを確かめると気づけます。
  ]
  #further[
    速くなるときの加速度の上限 $A$ と、止まるときの上限 $B$ が違っても、同じ考えで $T >= sqrt(2 D (1 \/ A + 1 \/ B))$ が示せます（屋根が左右で傾きの違う三角形になります。$A = B$ なら $2 sqrt(D \/ A)$ に戻ります）。
  ]
]
