#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図11.1：振動子のインパルス応答 G(t)（γ = 0.4ω0 で描く）。t = 0 に瞬間の力（赤の矢印）
#let G11(t) = if t < 0 { 0 } else {
  let w0 = 1.0
  let g = 0.4
  let w1 = calc.sqrt(w0 * w0 - g * g / 4)
  calc.exp(-g * t / 2) * calc.sin(w1 * t) / w1
}
#let fig111 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let sy = 1.1
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3 * sx, 0), (26 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.0 * sy), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((26.1 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0.15, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$G(t)$])
  fplot(G11, -2.8, 25, sx: sx, sy: sy, n: 500, stroke: (paint: c.blue, thickness: 1.1pt))
  arr((0, -0.45), (0, 0.55), color: c.red, w: 1.4pt)
  content((-0.1, 0.45), anchor: "east", lab(size: 8pt, fill: c.red)[$delta(t)$])
  let w1 = calc.sqrt(1 - 0.04)
  line((2 * calc.pi / w1 * sx * 2, -0.05), (2 * calc.pi / w1 * sx * 2, 0.05), stroke: st)
  content((2 * calc.pi / w1 * sx * 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$4 pi \/ omega_1$])
  curve(t => (sx * t, sy * calc.exp(-0.2 * t) / w1), 0, 25, n: 100, stroke: (paint: c.red, thickness: 0.5pt, dash: "dashed"))
})

// 図11.2：時刻 0 と T の2回の瞬間の力（赤の矢印）への応答（破線）と、その和（青）。1次の系 G = θ(t) e^{−t/τ}/m
#let fig112 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let g1(t) = if t < 0 { 0 } else { calc.exp(-t) }
  let T = 1.2
  line((-0.6 * sx, 0), (5.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.25 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0.08, 1.7 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$v(t)$])
  fplot(g1, -0.5, 5, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(t => 0.6 * g1(t - T), -0.5, 5, sx: sx, sy: sy, n: 200, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  fplot(t => g1(t) + 0.6 * g1(t - T), -0.5, 5, sx: sx, sy: sy, n: 300, stroke: (paint: c.blue, thickness: 1.2pt))
  arr((0, -0.35), (0, 0.25), color: c.red, w: 1.2pt)
  arr((T * sx, -0.35), (T * sx, 0.05), color: c.red, w: 1.2pt)
  content((T * sx, -0.4), anchor: "north", lab(size: 8pt, fill: c.sub)[$T$])
  content((0, -0.4), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((2.6 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[2つの応答の和])
})

#opener(no: 11, title: [線形応答], subtitle: [瞬間の力への応答を、重ね合わせる])

#goals(time: [80〜100分],
  [線形な系で、力の角振動数の成分ごとに応答の成分が決まることを示し、#strong[応答関数] $chi(omega)$ を求められる],
  [瞬間の力への応答（#strong[インパルス応答]）$G(t)$ を求め、一般の力への応答が畳み込み $G * F$ になることを説明できる],
  [応答関数がインパルス応答のフーリエ変換であることを確かめ、力より前に応答が始まらないことを $G(t)$ の形で読める],
)

#prereq[第8節（デルタ関数、階段関数）、第9節（畳み込み定理）、第10節（時間のフーリエ変換）、第3巻第3節（抵抗のある運動）、第3巻第8節（減衰振動）、第3巻第9節（強制振動）、第5巻第1節（力積）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻第9節では、ばねにつながれた物体を、$F_0 cos omega t$ という1つの角振動数の力で押しました。けれども、実際に物体にはたらく力は、バットで打つような一瞬の力だったり、いろいろな角振動数が混ざった音の圧力だったりします。

このような一般の力に対して、物体がどう動くかを求めたいのです。

運動方程式が線形なら、方法が2つあります。1つは、力を角振動数の成分に分け、成分ごとに第3巻の強制振動の答えを使って、最後に足し戻す方法です。

もう1つは、力を、各時刻の瞬間の力の積み重ねと見て、瞬間の力への応答を足し合わせる方法です。

この節では、この2つが、フーリエ変換と畳み込み定理で結びついた同じ計算であることを示します。

前者の「成分ごとの倍率」を応答関数、後者の「瞬間の力への応答」をインパルス応答と呼びます。

#recall(src: [第8〜10節、第3巻第3節・第8節・第9節、第5巻第1節])[
  - 抵抗のある運動（第3巻第3節）：速さに比例する抵抗力 $-b v$ を受ける質量 $m$ の物体で、時間の目安は $tau = m \/ b$ でした。一定の力 $m g$ で落ちる速さは $v = v_t (1 - upright(e)^(-t \/ tau))$ で、$v_t = m g \/ b$ は終端速度です。
  - 減衰振動と強制振動（第3巻第8節・第9節）：ばね定数 $k$（この節の $k$ は波数ではありません）のばねと抵抗力 $-b x'$ のある振動子の運動方程式は、次の形でした（$gamma = b \/ m$、$omega_0 = sqrt(k \/ m)$、$'$ は時刻での微分）。
    $ x'' + gamma x' + omega_0^2 x = F(t) / m $
    $F = 0$ で $gamma < 2 omega_0$ なら、$x = upright(e)^(-gamma t \/ 2)(C_1 cos omega_1 t + C_2 sin omega_1 t)$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）です。$F = F_0 cos omega t$ では、複素表示 $"Re"[A upright(e)^(-ii omega t)]$ で、$A = (F_0 \/ m) \/ (omega_0^2 - omega^2 - ii gamma omega)$ でした。
  - 時間のフーリエ変換（第10節）：$tilde(f)(omega) = integral f upright(e)^(ii omega t) dif t$、$f(t) = integral tilde(f) upright(e)^(-ii omega t) dif omega \/ 2 pi$ です。$f'$ の変換は $-ii omega tilde(f)$、$delta(t)$ の変換は1です。
  - 畳み込み定理（第9節）：$(f * h)(t) = integral f(t') h(t - t') dif t'$ の変換は $tilde(f) tilde(h)$ です。時間の変換でも同じです。
  - 階段関数と力積（第8節、第5巻第1節）：$theta(t)$ は $t > 0$ で1、$t < 0$ で0です。力 $J delta(t - t_0)$ は、時刻 $t_0$ に運動量を $J$ だけ変えます。
]

#part[応答関数]

#step(1, [抵抗を受ける物体を、角振動数ごとに見る])[
  なめらかな水平面の上で、質量 $m$ の物体が一直線に動きます。右を正とした速度を $v$ とします。左へ動くときは $v < 0$ です。抵抗力 $-b v$（$b>0$）のほかに、時刻とともに変わる力 $F(t)$ を加えます。運動方程式は
  $ m v' + b v = F(t) $
  です。力と速度が遠い過去と遠い未来で0になり、変換の積分が収束するとして、両辺を時間のフーリエ変換します。$v'$ の変換は $-ii omega tilde(v)$ なので
  $ (b - ii omega m) tilde(v)(omega) = tilde(F)(omega), quad tilde(v)(omega) = 1 / (b - ii omega m) tilde(F)(omega) $
  です。微分方程式が、角振動数ごとのかけ算になりました。角振動数 $omega$ の力の成分は、$1 \/ (b - ii omega m)$ 倍されて、速度の成分になります。
]

#definition(title: [定義　応答関数])[
  線形な系で、力の成分 $tilde(F)(omega)$ と応答の成分 $tilde(x)(omega)$ が
  $ tilde(x)(omega) = chi(omega) tilde(F)(omega) $
  の関係にあるとき、角振動数ごとの倍率 $chi(omega)$ を#strong[応答関数]（response function）と呼びます。

  ステップ1では、速度の応答関数は $chi_v (omega) = 1 \/ (b - ii omega m)$ です。
]

#step(2, [振動子の応答関数])[
  ばねにつながれた振動子 $m(x'' + gamma x' + omega_0^2 x) = F(t)$ でも同じように変換すると、$x''$ の変換は $(-ii omega)^2 tilde(x) = -omega^2 tilde(x)$ なので
  $ m (-omega^2 - ii gamma omega + omega_0^2) tilde(x) = tilde(F), quad chi(omega) = 1 / (m (omega_0^2 - omega^2 - ii gamma omega)) $
  です。第3巻第9節の振幅 $A = (F_0 \/ m) \/ (omega_0^2 - omega^2 - ii gamma omega)$ は、$chi(omega) F_0$ にほかなりません。1つの角振動数の力についての答えが、どんな力にも使える形になりました。
]

#readeq[
  - #strong[意味]：$|chi(omega)|$ は、角振動数 $omega$ の力に対する振れ幅の倍率、$chi$ の偏角は、力に対する応答の位相の遅れです。$|chi|$ は $omega approx omega_0$ で大きくなります（共鳴）。
  - #strong[単位]：$chi$ の単位は、変位 ÷ 力で m/N です。分母の $m omega_0^2 = k$ の単位は N/m で、合っています。
  - #strong[確かめ]：$omega -> 0$（ゆっくり変わる力）では、$chi -> 1 \/ (m omega_0^2) = 1 \/ k$ で、ばねを静かに引いたときの伸び $F \/ k$ に戻ります。$omega = omega_0$ では $chi = ii \/ (m gamma omega_0)$ で純虚数なので、応答は力より $1 \/ 4$ 周期遅れます（第3巻第9節の $phi = pi \/ 2$）。
]

#part[インパルス応答]

#step(3, [瞬間の力への応答])[
  今度は、時間の世界で考えます。ステップ1の物体に、時刻0に大きさ1の瞬間の力 $F(t) = delta(t)$ を加えます（力積は1です）。

  それより前、物体は止まっています。時刻0に運動量が1だけ増えるので、速さは0から $1 \/ m$ に飛びます。

  そのあとは力がないので、$m v' = -b v$ で減っていき、$v = (1 \/ m) upright(e)^(-t \/ tau)$（$tau = m \/ b$）です。まとめると
  $ G_v (t) = theta(t) 1 / m upright(e)^(-t \/ tau) $
  です。
]

#definition(title: [定義　インパルス応答])[
  止まっていた線形な系に、時刻0に大きさ1の瞬間の力 $delta(t)$ を加えたときの応答 $G(t)$ を、#strong[インパルス応答]（impulse response）と呼びます。
]

#step(4, [一般の力は、瞬間の力の積み重ね])[
  一般の力 $F(t)$ は、デルタ関数を使って
  $ F(t) = integral_(-infinity)^infinity F(t') delta(t - t') dif t' $
  と書けます。時刻 $t'$ の、力積 $F(t') dif t'$ の瞬間の力の積み重ねです。系の性質が時刻によらないなら、時刻 $t'$ の瞬間の力への応答は、$G$ を $t'$ だけ遅らせた $F(t') dif t' thin G(t - t')$ です。線形なので、全体の応答はその和
  $ x(t) = integral_(-infinity)^infinity G(t - t') F(t') dif t' = (G * F)(t) $
  です（図11.1）。$t' > t$では、階段関数$theta$によって$G(t - t')$は0になります。したがって、時刻$t$の応答は$t' < t$のときに受けた力だけで決まります。

  応答は、過去に受けた力の記憶を、重み $G$ で足し合わせたものです。
]

#zu("11.1", fig112, [時刻0と時刻 $T$ の2回の瞬間の力（赤の矢印）への、ステップ1の物体の速度の応答。それぞれの応答（橙と緑の破線）を足したもの（青）が全体の応答になる。])

#step(5, [応答関数は、インパルス応答のフーリエ変換])[
  ステップ1・2の式 $tilde(x) = chi tilde(F)$ に、$F = delta(t)$ を入れます。$tilde(F) = 1$ なので $tilde(x) = chi$ で、このときの $x$ はインパルス応答 $G$ そのものです。したがって
  $ chi(omega) = tilde(G)(omega) = integral_(-infinity)^infinity G(t) upright(e)^(ii omega t) dif t $
  です。すると、$tilde(x) = chi tilde(F) = tilde(G) tilde(F)$ は、畳み込み定理によって、ステップ4の $x = G * F$ を変換したものになっています。

  角振動数ごとのかけ算と、時間の世界の畳み込みは、同じ計算です。

  ステップ1・3の例で確かめます。$G_v$ を変換すると
  $ integral_0^infinity 1 / m upright(e)^(-t \/ tau) upright(e)^(ii omega t) dif t = 1 / m times 1 / (1 \/ tau - ii omega) = 1 / (m \/ tau - ii omega m) = 1 / (b - ii omega m) $
  で、$chi_v (omega)$ に一致します。
]

#theorem(title: [定理　応答関数とインパルス応答])[
  時刻によらない線形な系で、インパルス応答を $G(t)$、応答関数を $chi(omega)$ とすると
  $ chi(omega) = integral_(-infinity)^infinity G(t) upright(e)^(ii omega t) dif t, quad x(t) = integral_(-infinity)^infinity G(t - t') F(t') dif t' $
  です（1つ目は積分が収束するとき）。力より前に応答はなく、$t < 0$ で $G = 0$ です。
]

#step(6, [振動子のインパルス応答])[
  振動子 $m(x'' + gamma x' + omega_0^2 x) = F$ に、時刻0に力 $delta(t)$ を加えます（$gamma < 2 omega_0$）。瞬間の力は、運動量を1だけ変えますが、位置はまだ変わらないので、時刻0の直後は $x = 0$、$x' = 1 \/ m$ です。

  そのあとは減衰振動 $x = upright(e)^(-gamma t \/ 2)(C_1 cos omega_1 t + C_2 sin omega_1 t)$ で、$x(0) = 0$ から $C_1 = 0$、$x'(0) = C_2 omega_1 = 1 \/ m$ から $C_2 = 1 \/ (m omega_1)$ です。したがって
  $ G(t) = theta(t) 1 / (m omega_1) upright(e)^(-gamma t \/ 2) sin omega_1 t $
  です（図11.2）。この $G$ の変換が $chi(omega)$ になることを確かめます。オイラーの公式から $sin omega_1 t = (upright(e)^(ii omega_1 t) - upright(e)^(-ii omega_1 t)) \/ (2 ii)$ なので
  $ tilde(G)(omega) = 1 / (2 ii m omega_1) [1 / (gamma \/ 2 - ii (omega + omega_1)) - 1 / (gamma \/ 2 - ii (omega - omega_1))] $
  です。通分すると、分子は $2 ii omega_1$、分母は $(gamma \/ 2 - ii omega)^2 + omega_1^2 = omega_0^2 - omega^2 - ii gamma omega$ になる（$omega_1^2 = omega_0^2 - gamma^2 \/ 4$）ので
  $ tilde(G)(omega) = 1 / (m (omega_0^2 - omega^2 - ii gamma omega)) = chi(omega) $
  で、ステップ2の応答関数に一致します。
]

#zu("11.2", fig111, [振動子のインパルス応答 $G(t)$（青）。時刻0の瞬間の力（赤の矢印）で動き出し、角振動数 $omega_1$ で振動しながら、振れ幅 $upright(e)^(-gamma t \/ 2) \/ (m omega_1)$（赤の破線）で小さくなる。$t < 0$ では0。])

#example("read-21",title: [一定の力を加え始めたときの応答])[
  ステップ1の物体に、時刻0から一定の力 $F_0$ を加え続けます（$F(t) = F_0 theta(t)$）。$t > 0$ で、畳み込みの積分は $0 < t' < t$ の部分だけが残るので
  $ v(t) = integral_0^t 1 / m upright(e)^(-(t - t') \/ tau) F_0 dif t' = F_0 / m [tau upright(e)^(-(t - t') \/ tau)]_(t' = 0)^(t' = t) = (F_0 tau) / m (1 - upright(e)^(-t \/ tau)) = F_0 / b (1 - upright(e)^(-t \/ tau)) $
  です。$F_0 = m g$ とおくと、$F_0 \/ b = m g \/ b$ は終端速度 $v_t$ で、第3巻第3節の、抵抗を受けて落ちる物体の速さの式に一致します。

  微分方程式を解かずに、インパルス応答を重ね合わせるだけで、同じ答えが出ました。
]

#misread[
  「応答は、その時刻の力の大きさだけで決まる」は誤りです。インパルス応答との畳み込みの式 $x(t) = integral G(t - t') F(t') dif t'$ のとおり、応答は、過去の力を重み $G(t - t')$ で足し合わせたものです。

  振動子なら、力をやめたあとも、それまでに受けた力の分だけ、しばらく振動が続きます。応答が「今の力」だけで決まるのは、$G$ がデルタ関数に比例する（記憶の時間が0の）ときだけです。
]

#stuck[
  #qa(
    [ステップ6で、瞬間の力を加えた直後に $x = 0$ のままなのはなぜですか。],
    [瞬間の力は、時間の幅0のあいだに運動量を1だけ変えます。速さは $1 \/ m$ になりますが、幅0の時間のあいだに進む距離は0なので、位置はまだ変わりません。運動方程式を時刻0の前後で積分すると、$m x'$ が1だけ飛び、$x$ は連続のままであることがわかります。],
  )
]

#summary[線形な系では、成分ごとに $tilde(x) = chi tilde(F)$、時間では $x = G * F$ で、$chi$ は $G$ のフーリエ変換です。$G(t)$ は $t < 0$ で0で、応答は過去の力だけで決まります。]

#exercise("E11-0", [2回たたいて止める],kind:[例題])[
静止した物体が $m v' + b v = F$ に従います。$m,b>0$、$tau=m \/ b$ です。時刻0に力積 $J>0$ を与え、時刻 $T>0$ にもう1回たたきます。

直後に止めるには、2回目の力積をいくつにしますか。ほかに外力 $F$ はありません。
]

#part[確認問題]

#exercise("s11.1", [11.1])[
  時刻0まで静止していた物体（$m v' + b v = F$、$tau = m \/ b$）に、$0 < t < T$ のあいだだけ一定の力 $F_0 > 0$ を加えます。$m,b,T$ は正で、ほかの時刻には $F = 0$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$0 < t < T$ での速度 $v(t)$ を求めなさい。],
    [(2)　$t > T$ での速度を、畳み込みの積分で求め、$t = T$ でつながっていることを確かめなさい。],
  )
]

#exercise("s11.2", [11.2])[
  振動子の応答関数 $chi(omega) = 1 \/ (m (omega_0^2 - omega^2 - ii gamma omega))$ について、$m,omega_0,gamma$ は正で、$gamma$ は $omega_0$ より十分小さいとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega$ が $omega_0$ に近いとき、$omega_0^2 - omega^2 approx 2 omega_0 (omega_0 - omega)$、$gamma omega approx gamma omega_0$ と近似して、$|chi(omega)|^2$ の近似の式を求めなさい。],
    [(2)　(1) の $|chi|^2$ が、最大値の半分になる角振動数の幅を求め、第10節の減衰振動のスペクトルの幅と比べなさい。同じ幅になる理由を、応答関数とインパルス応答の関係から説明しなさい。],
    [(3)　振動子の速度 $x'$ を応答とみたときの応答関数を、$chi(omega)$ を使って書きなさい。$omega = omega_0$ では正の実数になることを確かめ、その意味を答えなさい。],
  )
]

#exercise("s11.3", [11.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$m > 0$、$0 < gamma < 2 omega_0$、$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$ とします。$G(t)$ は $t < 0$ で0、$t >= 0$ で $upright(e)^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$ です。この $G$ が、$t > 0$ で $G'' + gamma G' + omega_0^2 G = 0$ を満たし、$G(0) = 0$、力を加えた直後の傾き $G'(0^+) = 1 \/ m$ であることを確かめなさい。$t < 0$ で $G(t) = 0$ であることは、何を表していますか。],
    [(2)　$gamma -> 0$ のとき、$G(t)$ はどうなりますか。瞬間の力でたたかれた、抵抗のない振動子の運動として説明しなさい。],
  )
]

#exercise("s11.4", [11.4])[
  つり合いの位置に静止していた抵抗のない振動子（$gamma = 0$、$k = m omega_0^2$）に、時刻0から一定の力 $F_0$ を加え続けます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　次のインパルス応答との畳み込みで、$t > 0$ では $x(t) = (F_0 \/ k)(1 - cos omega_0 t)$ になることを示しなさい。
      $ G(t) = theta(t) (sin omega_0 t) / (m omega_0) $],
    [(2)　ばねの伸びの最大値は、力 $F_0$ で静かに引いたときの伸び $F_0 \/ k$ の何倍ですか。],
  )
]

#deepdive[
  抵抗のある振動子（$0 < gamma < 2 omega_0$）で、$G(t)$ が $t < 0$ で0になる（因果律）ことは、応答関数 $chi(omega)$ を複素数の $omega$ に広げたとき、$chi$ の分母が0になる点が、すべて複素平面の下半分にあることと結びついています。

  その理由と、$chi$ から $G$ を留数で計算する方法は、第25巻第12節「振動とフーリエ積分」で扱います。

  点の力への応答を重ね合わせる考え方は、空間の点の源（点電荷など）への応答（グリーン関数）として、第27巻第5節「グリーン関数の考え方」で、偏微分方程式に広げます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([力の成分ごとに応答の成分が決まることを示し、応答関数を求められる], [ステップ1・2、応答関数の定義、式を読む、確認問題11.2]),
  ([インパルス応答を求め、一般の力への応答が畳み込みになることを説明できる], [ステップ3・4・6、インパルス応答の定義、図11.1・11.2、#study-ref("read-21")[解説例「一定の力を加え始めたときの応答」]、よくある誤解、手が止まりやすいところ、確認問題11.1・11.3・11.4]),
  ([応答関数がインパルス応答のフーリエ変換であることを確かめ、力より前に応答が始まらないことを $G(t)$ の形で読める], [ステップ5・6、定理「応答関数とインパルス応答」、確認問題11.2・11.3]),
)

#nextsec([第11巻　粒子から場へ：弦の波動方程式と波の性質])[
  この巻では、波形を成分に分ける道具（フーリエ級数・フーリエ変換）と、点の入力への応答を重ね合わせる考え方を作りました。

  第11巻では、第9巻の質点の列の数を限りなく増やして、弦の波動方程式を導きます。両端を固定した弦の振動は、第2節の $sin$ だけのフーリエ級数で部品に分けて解き、長い弦を伝わる波の束は、第7節の波数の広がりで調べます。
]
]
