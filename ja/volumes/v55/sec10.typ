#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：向かい合う2本の光（離調 δ = −Γ/2、弱い光）から原子が受ける力。横は kv/Γ。破線がそれぞれの光の力、青が合わせた力。v = 0 の近くで −v に比例する。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.2 * sx, 0), (3.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.28 * sy), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.32 * sy), (0, -1.25 * sy), stroke: st)
  content((0, -1.36 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((3.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k v slash Gamma$])
  content((0.08, 1.3 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[力])
  for (u, l) in ((-2, [$-2$]), (-1, [$-1$]), (1, [$1$]), (2, [$2$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    line((u * sx, -1.32 * sy), (u * sx, -1.25 * sy), stroke: st)
    content((u * sx, -1.36 * sy), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((-3.2 * sx, -1.28 * sy), (3.2 * sx, -1.28 * sy), stroke: (paint: c.sub, thickness: 0.3pt))
  let d = -0.5
  let f(x) = 1 / (1 + 4 * (d - x) * (d - x))
  let dash = (thickness: 0.8pt, dash: "dashed")
  line(..range(0, 121).map(i => { let x = -3 + 6 * i / 120; (x * sx, f(x) * sy) }), stroke: (paint: c.orange, ..dash))
  line(..range(0, 121).map(i => { let x = -3 + 6 * i / 120; (x * sx, -f(-x) * sy) }), stroke: (paint: c.orange, ..dash))
  line(..range(0, 121).map(i => { let x = -3 + 6 * i / 120; (x * sx, (f(x) - f(-x)) * sy) }), stroke: 1.1pt + c.blue)
  content((-1.2 * sx, 0.7 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$+z$向きの光の力])
  content((1.2 * sx, -0.7 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-z$向きの光の力])
  content((1.15 * sx, -1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[合わせた力])
})

// 図10.2：ドップラー冷却の到達温度 k_B T/(ℏΓ) = (Γ/|δ| + 4|δ|/Γ)/8（弱い光）。|δ| = Γ/2 で最小 ℏΓ/2。
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 2.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.25 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$abs(delta) slash Gamma$])
  content((0, 1.75 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_"B" T slash (ℏ Gamma)$])
  for (u, l) in ((0.5, [$0.5$]), (1, [$1$]), (2, [$2$]), (3, [$3$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    content((u * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  for (v, l) in ((0.5, [$0.5$]), (1, [$1$]), (1.5, [$1.5$])) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let T(y) = (1 / y + 4 * y) / 8
  line(..range(0, 141).map(i => { let y = 0.085 + (3.1 - 0.085) * i / 140; (y * sx, T(y) * sy) }), stroke: 1.1pt + c.blue)
  line((0.5 * sx, 0), (0.5 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0.5 * sx, 0.5 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((0.62 * sx, 0.42 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[最小$k_"B" T = ℏ Gamma slash 2$（ドップラー限界）])
})

#opener(no: 10, title: [レーザー冷却], subtitle: [光の運動量とドップラー効果で、原子の気体を冷やす])

#goals(time: [80〜100分],
  [光子を吸ったり出したりするときの運動量のやりとりから、原子にはたらく平均の力を求められる],
  [赤い側に離調した向かい合う光で、速さに比例する摩擦力がはたらくこと（#strong[ドップラー冷却]）を導ける],
  [光子をでたらめな向きに出すことによる加熱とのつり合いから、#strong[ドップラー限界]の温度を導ける],
)

#prereq[#box[第23巻第4節]（放射圧）、#box[第30巻第6節]（光子の4#sym.wj;元運動量）、#box[第29巻第7節]（ドップラー効果）、#box[第36巻第5節]（等分配則）、#box[第7〜9節]（アインシュタイン係数、断面積、自然幅）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第9節]で、ふつうの温度の気体では、スペクトルの線の幅がドップラー幅で決まり、それを小さくするには温度を下げるしかないことを見ました。

けれども、原子の気体をふつうの方法で冷やすと、壁にくっついたり液体や固体になったりします。そこで、光そのもので原子の気体の速さを落とす方法が考えられました。

光子は小さな運動量をもち、原子は光子を吸うたびに押されます。そこにドップラー効果を組み合わせると、動いている原子だけを動きと逆向きに押せます。この節では、その力と、到達できる温度を求めます。

#recall(src: [#box[第23巻第4節]、#box[第30巻第6節]、#box[第29巻第7節]、#box[第36巻第5節]、#box[第7〜9節]])[
  - 放射圧（#box[第23巻第4節]）：光は運動量を運び、強度$I$の光をすべて吸う面は、単位の面積あたり$I slash c$の力を受けます。
  - 光子の4#sym.wj;元運動量（#box[第30巻第6節]）：光子のエネルギーは$E = h f = ℏ omega$、運動量の大きさは$E slash c = h slash lambda = ℏ k$です。
  - ドップラー効果（#box[第29巻第7節]、#box[第9節]）：$z$の向きに進む角振動数$omega$の光を、速度の$z$#sym.wj;成分$v_z$の原子が受けると、角振動数は1#sym.wj;次で$omega (1 - v_z slash c) = omega - k v_z$です。
  - 等分配則（#box[第36巻第5節]）：温度$T$では、$chevron.l m v_z^2 slash 2 chevron.r = k_"B" T slash 2$です。
  - 断面積と自然幅（#box[第8・9節]）：誘導放出の断面積は$sigma(omega) = (lambda^2 slash 4) A_(21) g(omega)$で（$g_1 = g_2$なら弱い光の吸収も同じ）、上の準位がいちばん下の状態にだけ崩れるとき、$g$は幅$Gamma = A_(21)$のローレンツ型$(Gamma slash (2 pi)) slash ((omega - omega_0)^2 + Gamma^2 slash 4)$です。
]

#part[光が原子を押す力]

#step(1, [1~回の吸収と放出])[
  原子が光子を1~つ吸うと、光の向きに運動量$ℏ k$を受け取ります。自然放出で光子を出すと、出した向きと逆向きに$ℏ k$だけはね返ります。

  自然放出の向きはでたらめなので、はね返りは平均すると打ち消し合います。誘導放出の光子は光と同じ向きに出て$ℏ k$を返すので、残るのは、自然放出で終わる吸収の運動量です。

  1~秒あたり$R$~回、光子を吸って自然放出で出す（散乱する）なら、平均の力は
  $ F = ℏ k R $
  です。原子が1~回で変わる速さ$v_"r" = ℏ k slash m$を、はね返りの速さと呼びます。
]

#step(2, [散乱の速さ])[
  上の準位がいちばん下の状態にだけ崩れる原子（$g_1 = g_2$）に、強度$I$、角振動数$omega$の光をあてます。

  離調を$delta = omega - omega_0$とします（#box[第6節]と同じ向き）。吸収の速さは1~つの原子あたり$sigma(omega) I slash (ℏ omega)$で、山の高さでの断面積$sigma_0 = lambda^2 slash (2 pi)$を使うと
  $ sigma(omega) I / (ℏ omega) = Gamma / 2 s 1 / (1 + 4 delta^2 slash Gamma^2), quad s = I / I_"s", quad I_"s" = (ℏ omega Gamma) / (2 sigma_0) $
  です。誘導放出も同じ速さで起き、上の準位は$Gamma$で崩れるので、上の準位にいる割合$P_e$は、吸収の速さを$W$として$dif P_e slash upright(d) t = W (1 - 2 P_e) - Gamma P_e$にしたがいます。

  変わらなくなると$P_e = W slash (Gamma + 2 W)$で、散乱の速さ（scattering rate）$R = Gamma P_e$は
  $ R = Gamma / 2 s / (1 + s + 4 delta^2 slash Gamma^2) $
  です（確認問題10.2）。$s$を飽和のパラメーター（saturation parameter）、$I_"s"$を飽和の強度（saturation intensity）と呼びます。
]

#readeq[
  - #strong[頭打ち]：光を強くしても（$s -> infinity$）、$R$は$Gamma slash 2$をこえません。上の準位と下の準位に半分ずついる状態が限りで、散乱は自然放出の速さで決まります。
  - #strong[共鳴の幅]：$s << 1$では、$R$は$delta$について幅$Gamma$のローレンツ型です。$delta$が$Gamma$よりずっと大きいと、ほとんど散乱しません。
  - #strong[最大の力]：力は$ℏ k Gamma slash 2$をこえません。1~つの原子が受ける光の力の目安です。
]

#example("read-14",split:false,title: [ナトリウムの原子を止める])[
  ナトリウムのD線（$lambda = 589$~nm、$Gamma = 6.25 times 10^7$~s#super[−1]、$m = 3.82 times 10^(-26)$~kg）で、光子の運動量は$h slash lambda = 6.626 times 10^(-34) slash (589 times 10^(-9))$~#box[kg·m/s]#h(3pt)$approx 1.12 times 10^(-27)$~#box[kg·m/s]、はね返りの速さ（recoil velocity）は$v_"r" approx 2.9$~#box[cm/s]です。いちばん大きな減速は
  $ a_"max" = (ℏ k Gamma) / (2 m) = (1.12 times 10^(-27) times 6.25 times 10^7) / (2 times 3.82 times 10^(-26)) space "m/s"^2 med approx 9.2 times 10^5 space "m/s"^2 $
  で、重力の加速度の約10万倍です。この減速で速い原子を止めるのに要る光子の数・時間・距離は、確認問題10.1で求めます。

  飽和の強度は$I_"s" approx 19$~mW/cm#super[2]です（光の偏りと原子の向きをそろえると、その3分の1）。
]

#part[ドップラー冷却]

#step(3, [向かい合う2~本の光])[
  $z$#sym.wj;軸にそって、#h(1.2pt)$+z$向きと$-z$向きに進む同じ強さの光をあて、どちらも$omega_0$より少し低い角振動数にします（$delta < 0$、赤い側）。

  速度$v$（$z$#sym.wj;成分）の原子が受ける角振動数は、#h(1.2pt)$+z$向きの光では$omega - k v$、#h(1.2pt)$-z$向きの光では$omega + k v$です。

  離調はそれぞれ$delta - k v$、$delta + k v$になり、力は
  $ F(v) = ℏ k [R(delta - k v) - R(delta + k v)] $
  です（光が弱く、2~本の光の効果を足せるとします）。原子が$+z$向きに動くと、向かってくる$-z$向きの光の離調$delta + k v$が0に近づき、その光をよく吸うので、動きと逆向きに押されます（図10.1）。
]

#step(4, [速さに比例する摩擦力])[
  $k v$が$Gamma$よりずっと小さいとき、$R(delta minus.plus k v) approx R(delta) minus.plus k v R'(delta)$なので
  $ F approx -2 ℏ k^2 R'(delta) v = -beta v, quad beta = -(8 ℏ k^2 s delta) / (Gamma (1 + 4 delta^2 slash Gamma^2)^2) $
  です（$s << 1$で、$R$の分母の$s$を落としました）。$delta < 0$なら$beta > 0$で、速さに比例する摩擦力になります。原子は、ねばい液体の中を動くように速さを失います。
]

#definition(title: [定義　ドップラー冷却])[
  原子の共鳴より少し低い振動数の光を向かい合わせてあて、ドップラー効果で動きと逆向きの光をよく吸わせて、速さに比例する摩擦力で原子の運動を遅くすることを、#strong[ドップラー冷却]（Doppler cooling）と呼びます。

  3~つの軸にそって向かい合う光をあてた領域は、光の糖蜜（optical molasses）と呼ばれます。
]

#zu("10.1", fig101, [向かい合う2~本の光（$delta = -Gamma slash 2$、弱い光）から原子が受ける力。破線はそれぞれの光の力、青は合わせた力。$v = 0$の近くで、力は$-v$に比例する（縦は、それぞれの光の力の山の高さを1として描いた）。])

#part[ドップラー限界]

#step(5, [でたらめなはね返りによる加熱])[
  摩擦力だけなら、原子はいくらでも遅くなりそうです。けれども、光子を吸う向き（#h(1.2pt)$+z$か$-z$か）と、出す向きはでたらめなので、1~回の散乱ごとに、運動量は$ℏ k$ほどでたらめに変わります。

  ここでは簡単のため、吸う向きも出す向きも$plus.minus z$のどちらかとします。2~本の光で1~秒あたり$2 R$~回散乱し、1~回ごとに吸収と放出で$p^2$の平均が$2 (ℏ k)^2$ずつふえるので（$(p plus.minus ℏ k)^2$の平均は、#h(1.2pt)$plus.minus$がでたらめなら$p^2 + (ℏ k)^2$。#box[第34巻第8節]のランダムウォークと同じです）
  $ (dif chevron.l p^2 chevron.r) / (upright(d) t) = 4 R (ℏ k)^2 - (2 beta) / m chevron.l p^2 chevron.r $
  です。第2#sym.wj;項は摩擦力$-beta v$による減り方です（$dif p slash upright(d) t = -(beta slash m) p$から）。
]

#step(6, [つり合いの温度])[
  変わらなくなると$chevron.l p^2 chevron.r = 2 m R (ℏ k)^2 slash beta$で、等分配則$chevron.l p^2 chevron.r = m k_"B" T$から
  $ k_"B" T = (2 R (ℏ k)^2) / beta = ℏ / 8 (Gamma^2 + 4 delta^2) / abs(delta) = (ℏ Gamma) / 8 (Gamma / abs(delta) + (4 abs(delta)) / Gamma) $
  です（$s << 1$の$R = (Gamma s slash 2) slash (1 + 4 delta^2 slash Gamma^2)$を入れました）。#h(1.2pt)$abs(delta) = Gamma slash 2$で最小になり、$k_"B" T = ℏ Gamma slash 2$です（図10.2）。
]

#definition(title: [定義　ドップラー限界])[
  ドップラー冷却で到達できるいちばん低い温度
  $ T_"D" = (ℏ Gamma) / (2 k_"B") $
  を、#strong[ドップラー限界]（Doppler limit）と呼びます。$Gamma$は、冷やすのに使う遷移の自然幅です。
]

#zu("10.2", fig102, [ドップラー冷却で到達する温度と離調（弱い光）。#h(1.2pt)$abs(delta) = Gamma slash 2$で$k_"B" T$が最小の$ℏ Gamma slash 2$になる。離調が小さすぎても大きすぎても、2~本の光を吸う回数の差の割合が小さくなり、加熱にくらべて摩擦が弱くなる。])

#readeq[
  - #strong[自然幅で決まる]：$T_"D"$は原子の質量にも光の波長にもよらず、遷移の自然幅$Gamma$だけで決まります。幅の細い遷移ほど、低い温度まで冷やせます。
  - #strong[大きさ]：ナトリウムでは、#study-ref("read-14")[解説例「ナトリウムの原子を止める」]の$Gamma$から$T_"D" approx 240$~μKです（確認問題10.3）。室温の100万分の1ほどです。
  - #strong[符号]：青い側（$delta > 0$）では$beta < 0$で、原子は速くなり、温まります。
]

#stuck[
  #qa(
    [冷やすのに、エネルギーを与えるはずの光を使うのはおかしくありませんか。],
    [原子が出す光の角振動数は、吸う光より平均して少し高くなります。速さ$v$の原子は、向かってくる光を、ドップラー効果で角振動数$omega + k v$の光として受け、同じ角振動数の光をあらゆる向きに出すからです（光が弱いとき）。その差の$ℏ k v$の分だけ、原子の運動エネルギーが光に持ち去られます。光は原子を押すだけでなく、原子の運動エネルギーを運び去る役もしています。],
  )
  #qa(
    [ドップラー限界の240~μKでは、原子はどのくらいの速さで動いていますか。],
    [$sqrt(k_"B" T slash m) = sqrt(ℏ Gamma slash (2 m)) approx 0.29$~#box[m/s]で、はね返りの速さ2.9~#box[cm/s]の10~倍ほどです。$k v approx 3 times 10^6$~s#super[−1]で、$Gamma$よりずっと小さいので、ステップ4の近似が成り立っています。],
  )
]

#misread[
  「光の圧力で原子を止めるのだから、光をできるだけ強く、共鳴の振動数ぴったりにすれば、いちばんよく冷える」というのは誤りです。

  共鳴ぴったり（$delta = 0$）では$beta = 0$で、摩擦力がはたらかず、はね返りの加熱だけが残ります。冷やすには、赤い側にずらすことが欠かせません。

  光を強くしすぎると、$R$が頭打ちになり、2~本の光の効果も足せなくなります。
]

#summary[赤い側に離調した向かい合う光は、速さに比例する摩擦力を生みます。\ 到達できる温度の最小は、ドップラー限界$ℏ Gamma slash (2 k_"B")$です。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  光の力の大きさを調べます。ナトリウムのD線で$lambda=589$~nm、$Gamma=6.25 times 10^7$~s#super[−1]、$m=3.82 times 10^(-26)$~kgです。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　はね返りの速さ$v_"r" = h slash (m lambda)$を求め、速さ500~#box[m/s]の原子を止めるのに必要な光子の数を求めなさい。],
    [(2)　いちばん大きな減速が続くとして（遅くなる原子に、光の振動数をいつも共鳴するように合わせます）、500~#box[m/s]の原子が止まるまでの時間と距離を求めなさい。],
    [(3)　自然放出のはね返りが、平均すると力を生まない理由を説明しなさい。],
  )
]

#exercise("s10.2", [10.2])[
  散乱の速さを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ2の$dif P_e slash upright(d) t = W (1 - 2 P_e) - Gamma P_e$から、変わらなくなったときの$R = Gamma P_e$が、$R = (Gamma slash 2) s slash (1 + s + 4 delta^2 slash Gamma^2)$になることを示しなさい（$W = (Gamma s slash 2) slash (1 + 4 delta^2 slash Gamma^2)$）。],
    [(2)　$sigma_0 = lambda^2 slash (2 pi)$から、ナトリウムの飽和の強度$I_"s"$を求めなさい。$s = 1$、$delta = 0$での散乱の速さはいくらですか。],
    [(3)　ステップ4の$beta$を、$R$を$delta$で微分して導きなさい（$s << 1$）。$delta > 0$では何が起きますか。],
  )
]

#exercise("s10.3", [10.3])[
  ドップラー限界を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の式で$chevron.l p^2 chevron.r$が変わらなくなる条件と等分配則から、ステップ6の$k_"B" T$を導きなさい。それが$abs(delta) = Gamma slash 2$で最小になり、その値が$ℏ Gamma slash 2$であることを示しなさい。],
    [(2)　ルビジウムのD2線（$Gamma slash (2 pi) = 6.07$~MHz）のドップラー限界を求めなさい。],
    [(3)　ナトリウムの気体がドップラー限界の温度になったとき、D線のドップラー幅（#box[第9節]）を振動数で求め、自然幅9.9~MHzとくらべなさい（$k_"B" T slash (m c^2)$は$ℏ Gamma slash (2 m c^2)$です）。],
  )
]

#deepdive[
  1985~年にチューらが光の糖蜜で原子を冷やし、1988~年にフィリップスらは、温度がドップラー限界より低いことを見つけました。

  光の偏りが場所によって変わることを使う、ドップラー冷却とは別のしくみ（偏光勾配冷却）がはたらいていたのです。

  この2人とコーエン-タヌージの3人が、1997~年のノーベル物理学賞を受けました。さらに、熱いものから逃がす蒸発冷却で100 nKほどまで冷やして、1995~年にボース-アインシュタイン凝縮（#box[第45巻第7節]「ボース-アインシュタイン凝縮」）が実現しました。

  止まった原子は、原子時計や、原子1~つ1~つを光で並べる量子コンピュータ（量子計算は#box[第62巻]「量子情報」）にも使われています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動量のやりとりから、原子にはたらく平均の力を求められる], [ステップ1・2、式を読む（1~つめ）、#study-ref("read-14")[解説例「ナトリウムの原子を止める」]、確認問題10.1・10.2(1)(2)]),
  ([赤い側の向かい合う光で、速さに比例する摩擦力がはたらくことを導ける], [ステップ3・4、定義（ドップラー冷却）、図10.1、よくある誤解、確認問題10.2(3)]),
  ([加熱とのつり合いから、ドップラー限界の温度を導ける], [ステップ5・6、定義（ドップラー限界）、図10.2、式を読む（2~つめ）、手が止まりやすいところ、確認問題10.3]),
)

#nextsec([第11節　光の量子性])[
  ここまで光は古典的な波として扱いました。光の1~つのモードを調和振動子として量子化し、レーザーの光と熱の光で、光子の数の分布がどう違うかを調べます。
]
]
