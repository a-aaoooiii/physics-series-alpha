#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：押す力がする仕事率の平均（P_max を1）。Q = 5。半分の高さでの幅がちょうど γ
#let pw(w, g) = (g * g * w * w) / (calc.pow(1 - w * w, 2) + g * g * w * w)
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.4, 2.4)
  let g = 0.2
  xy-axes(x0: 0, x1: 1.8, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (0.5, 1), xl: [$omega \/ omega_0$], yl: [$chevron.l P chevron.r \/ P_"max"$])
  fplot(w => pw(w, g), 0.001, 1.8, sx: sx, sy: sy, n: 260, stroke: (paint: c.red, thickness: 1.3pt))
  let wp = g / 2 + calc.sqrt(g * g / 4 + 1)
  let wm = -g / 2 + calc.sqrt(g * g / 4 + 1)
  line((wm * sx, 0.5 * sy), (wp * sx, 0.5 * sy), stroke: (paint: c.blue, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  line((0, 0.5 * sy), (wm * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((wp * sx + 0.1, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[幅 $Delta omega = gamma$])
  content((1.1 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$Q = omega_0 \/ gamma = 5$])
})

#opener(no: 10, title: [共鳴の鋭さ], subtitle: [山の幅と Q値])

#goals(time: [70〜90分],
  [振動する2つの量の積の時間平均を、#strong[複素表示の時間平均] $(1 \/ 2) op("Re") [A overline(B)]$ で求められる],
  [押す力が強制振動にする仕事の平均を求め、それが $omega = omega_0$ で最大になり、半分の高さでの幅（#strong[共鳴の幅]）が $gamma$ になることを示せる],
  [#strong[Q値] $omega_0 \/ gamma$ を、共鳴の鋭さと、減衰振動でエネルギーが失われる速さの両方から説明できる],
)

#prereq[第7節（複素表示、振動の積の注意）、第8節（減衰振動のエネルギーの減り方）、第9節（強制振動の複素振幅）、第1巻第9節（仕事 $W = integral F v dif t$）、高校の物理（仕事率）、第2巻第6節（共役な複素数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

おんさを1回たたくと、音が長く続きます。別のおんさを近くで鳴らすと、音の高さが近いときにとくに強く共鳴します。

「長く鳴ること」と「限られた振動数で強く響くこと」には、どんな関係があるのでしょうか。

第9節の図9.1では、縦軸に振幅をとりました。今度は、押す力が物体にする仕事を、単位時間あたりで調べます。1周期で平均した仕事率を縦軸にとると、山の高さが半分になる2点の角振動数の差は、ちょうど $gamma$ になります。

振幅の山で同じように測った幅は、抵抗が弱いとき、約 $1.7 gamma$ です。どうして仕事率の山では幅が $gamma$ になるのでしょう。まず、仕事率を求めるために、力と速度の積を平均する方法を用意します。

#recall(src: [第7・8・9節、第1巻第9節、第2巻第6節、高校の物理])[
  - 複素表示（第7節）：振動を $op("Re") [A upright(e)^(-ii omega t)]$ と表し、微分は $-ii omega$ をかけることです。振動どうしの積は、複素表示の積の実部にはなりません。
  - 共役な複素数（第2巻第6節）：$z = x + ii y$ の共役は $overline(z) = x - ii y$ で、$z overline(z) = |z|^2$、$z + overline(z) = 2 x$ なので $op("Re") z = (z + overline(z)) \/ 2$ です。共役は、絶対値が同じで偏角の符号を変えた数なので、極形式でかけ算を考えると $overline(z w) = overline(z) thin overline(w)$、$overline(upright(e)^(-ii omega t)) = upright(e)^(ii omega t)$ です。
  - 減衰振動のエネルギー（第8節）：抵抗が弱いとき、エネルギーはならすと $upright(e)^(-gamma t)$ で減ります。抵抗力が1秒あたりに奪うエネルギーは $b v^2$ です。
  - 強制振動（第9節）：$x'' + gamma x' + omega_0^2 x = f_0 cos omega t$（$f_0 = F_0 \/ m$。振動数ではありません）の強制振動の複素振幅は $A = f_0 \/ (omega_0^2 - omega^2 - ii gamma omega)$ です。
  - 仕事率（高校の物理、第1巻第9節）：力が物体に1秒あたりにする仕事を仕事率と呼びます（単位 W = J/s）。第1巻第9節の $W = integral F v dif t$ から、力 $F$ の仕事率は $F v$ です。
]

#part[振動の積の時間平均]

#step(1, [積を計算して、平均をとる])[
  同じ角振動数の2つの振動 $x = op("Re") [A upright(e)^(-ii omega t)]$、$y = op("Re") [B upright(e)^(-ii omega t)]$ を考えます（$A$、$B$ は複素振幅）。$op("Re") z = (z + overline(z)) \/ 2$ を使うと
  $ x y = 1 / 4 (A upright(e)^(-ii omega t) + overline(A) upright(e)^(ii omega t)) (B upright(e)^(-ii omega t) + overline(B) upright(e)^(ii omega t)) = 1 / 4 (A B upright(e)^(-2 ii omega t) + overline(A) thin overline(B) upright(e)^(2 ii omega t) + A overline(B) + overline(A) B) $
  です。1周期 $T = 2 pi \/ omega$ のあいだの平均を考えます。$upright(e)^(plus.minus 2 ii omega t) = cos 2 omega t plus.minus ii sin 2 omega t$ は、1周期でちょうど2回振動するので、平均は0です。

  残るのは時刻によらない2つの項で、$overline(A) B = overline(A overline(B))$ なので
  $ chevron.l x y chevron.r = 1 / 4 (A overline(B) + overline(A overline(B))) = 1 / 2 op("Re") [A overline(B)] $
  です。$chevron.l thin chevron.r$ は、1周期のあいだの平均（時間平均）を表します。
]

#definition(title: [定義　複素表示の時間平均])[
  同じ角振動数 $omega$ で振動する2つの量 $x = op("Re") [A upright(e)^(-ii omega t)]$、$y = op("Re") [B upright(e)^(-ii omega t)]$ の積の1周期の平均を、複素振幅から
  $ chevron.l x y chevron.r = 1 / T integral_0^T x y dif t = 1 / 2 op("Re") [A overline(B)] $
  と求めることを、#strong[複素表示の時間平均]（time average in complex representation）と呼びます。
]

#readeq[
  - #strong[意味]：積の平均は、2つの振幅の積 $|A| |B|$ の半分に、2つの位相の差の $cos$ をかけたものです。$A = |A| upright(e)^(ii alpha)$、$B = |B| upright(e)^(ii beta)$ なら、$(1 \/ 2) |A| |B| cos (alpha - beta)$ です。
  - #strong[符号]：位相がそろっていれば（$alpha = beta$）平均は正でいちばん大きく、$pi \/ 2$ ずれていれば0、$pi$ ずれていれば負です。
  - #strong[単位]：$x$ と $y$ の単位をかけたものです。
  - #strong[確かめ]：$y = x$ なら $chevron.l x^2 chevron.r = |A|^2 \/ 2$ で、$cos^2$ の平均が $1 \/ 2$ であること（第5節）と一致します。
]

#part[押す力がする仕事と、共鳴の幅]

#step(2, [仕事率の平均])[
  押す力 $F = op("Re") [F_0 upright(e)^(-ii omega t)]$ が、強制振動 $x = op("Re") [A upright(e)^(-ii omega t)]$ にする仕事率は $F v$ です。速度の複素振幅は $-ii omega A$ なので、時間平均は
  $ chevron.l P chevron.r = 1 / 2 op("Re") [F_0 overline((-ii omega A))] = 1 / 2 F_0 omega op("Re") [ii overline(A)] = 1 / 2 F_0 omega op("Im") A $
  です（$overline(-ii) = ii$、$op("Re") [ii overline(A)] = op("Im") A$ です）。第9節の $A$ の虚部 $f_0 gamma omega \/ ((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$ を入れると、$F_0 f_0 = F_0^2 \/ m$ なので
  $ chevron.l P chevron.r = F_0^2 / (2 m) (gamma omega^2) / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) $
  です。
]

押す力が物体に渡したエネルギーは、どこへ行くのでしょうか。抵抗力は単位時間あたり $b v^2$ のエネルギーを奪います（$b=m gamma$）。この平均を求めるために、ステップ1の $x$ と $y$ の両方に速度 $v$ を使います。速度の複素振幅は $-ii omega A$ なので
$ b chevron.l v^2 chevron.r = b / 2 |-ii omega A|^2 = (m gamma) / 2 omega^2 |A|^2 $
です。ここに $|A|^2 = f_0^2 \/ ((omega_0^2 - omega^2)^2 + gamma^2 omega^2)$ を入れると、上の $chevron.l P chevron.r$ とちょうど同じになります。強制振動が続いているあいだ、押す力が入れるエネルギーと、抵抗力が奪うエネルギーが、平均してつり合っています。

#readeq[
  - #strong[意味]：押す力が1秒あたりに平均して入れるエネルギーで、抵抗力が奪う分とつり合っています。
  - #strong[符号]：どの $omega$ でも $chevron.l P chevron.r > 0$ です。1周期の中で仕事が負になる時刻があっても、平均すれば押す力はエネルギーを入れる側です。
  - #strong[単位]：$F_0^2 \/ (m gamma)$ の単位は $"N"^2 \/ ("kg/s") = "N" dot "m/s" = "J/s" = "W"$ です。
  - #strong[確かめ]：$omega = omega_0$ では、速度の振幅は $omega_0 |A| = F_0 \/ (m gamma)$ で、速度は力と同じ位相です（第9節）。$cos^2$ の平均は $1 \/ 2$ なので $chevron.l P chevron.r = F_0^2 \/ (2 m gamma)$ で、上の式に $omega = omega_0$ を入れた値と一致します。
]

#step(3, [山の高さと幅])[
  $chevron.l P chevron.r$ の分母と分子を $gamma^2 omega^2$ で割ると
  $ chevron.l P chevron.r = P_"max" / (1 + ((omega_0^2 - omega^2) \/ (gamma omega))^2), quad P_"max" = F_0^2 / (2 m gamma) $
  です。分母は $omega = omega_0$ のときに最小の1になるので、仕事率の平均は、ちょうど $omega = omega_0$ で最大の $P_"max"$ になります。

  半分の $P_"max" \/ 2$ になるのは、分母が2になるとき、つまり $(omega_0^2 - omega^2) \/ (gamma omega)$ が1か $-1$ のときです。分母の $gamma omega$ を払うと、それぞれ
  $ omega^2 + gamma omega - omega_0^2 = 0, quad omega^2 - gamma omega - omega_0^2 = 0 $
  です。解の公式で正の解を求め、根号の外の $1 \/ 2$ を根号の中に入れると、それぞれ
  $ omega_- = sqrt(omega_0^2 + gamma^2 / 4) - gamma / 2, quad omega_+ = sqrt(omega_0^2 + gamma^2 / 4) + gamma / 2 $
  で、その差はちょうど $omega_+ - omega_- = gamma$ です。
]

#definition(title: [定義　共鳴の幅])[
  押す力がする仕事率の平均が、最大値の半分以上になる角振動数の範囲の幅 $Delta omega$ を、#strong[共鳴の幅]（resonance width）と呼びます。

  減衰係数 $gamma$ の強制振動では、$Delta omega = gamma$ です。
]

#zu("10.1", fig101, [押す力がする仕事率の平均（最大値を1とする）。$omega = omega_0$ で最大になり、最大の半分以上になる範囲の幅（青の矢印）は、ちょうど $gamma$。図は $gamma = 0.2 omega_0$（$Q = 5$）の場合。])

#part[Q値]

#definition(title: [定義　Q値])[
  強制振動の共鳴の鋭さを、$omega_0$ と共鳴の幅の比で表した数
  $ Q = omega_0 / (Delta omega) = omega_0 / gamma $
  を、#strong[Q値]（Q factor）と呼びます。
]

Q値は、2つの見方で読めます。1つ目は共鳴の鋭さです。共鳴の幅は $omega_0$ の $1 \/ Q$ で、Q値が大きいほど山は細くなります。

第9節で見たように、$omega = omega_0$ での振幅は、ゆっくり押したときの振幅の $omega_0 \/ gamma = Q$ 倍です。

2つ目は、押すのをやめたときの減衰の遅さです。第8節で見たように、抵抗が弱いときのエネルギーは $upright(e)^(-gamma t)$ で減ります。

1周期 $T = 2 pi \/ omega_0$ のあいだに失われる割合は、$1 - upright(e)^(-gamma T) approx gamma T = 2 pi \/ Q$ です。つまり
$ Q approx 2 pi times ("たくわえられているエネルギー") / ("1周期に失われるエネルギー") $
です。エネルギーが $1 \/ upright(e)$ になる時間は $1 \/ gamma = Q \/ omega_0$ で、その間に振動する回数は $Q \/ (2 pi)$ です。共鳴が鋭い振動ほど、長く鳴り続けます。

#exercise("E10-8", [おんさの Q値],kind:[例題])[
抵抗がなければ 440 Hz で振動するおんさをたたきました。減衰は弱く、1周期で平均した振動のエネルギーが初めの $1 \/ upright(e)$ に減るまでに 10 秒かかりました。

減衰係数 $gamma$ と Q値を求めましょう。次に、このおんさを周期的な力で押します。押す力の平均の仕事率が最大値の半分以上になる範囲を考えます。この共鳴の幅を、角振動数の幅（rad/s）と振動数の幅（Hz）の両方で答えてください。
]

#misread[
  「Q値が大きいほど、どんな振動数の力にも大きく揺れる」は誤りです。Q値が大きいと、$omega_0$ ちょうどの近くでは大きく揺れますが、$omega_0$ から共鳴の幅 $omega_0 \/ Q$ の何倍も離れた角振動数では、共鳴のときよりずっと小さくしか揺れません。

  また、臨界減衰（$gamma = 2 omega_0$）は $Q = 1 \/ 2$ にあたり、$Q <= 1 \/ 2$ では押すのをやめても振動しません。Q値は、振動のしやすさと、選り好みの強さを同時に表す数です。
]

#summary[積の時間平均は $(1 \/ 2) op("Re") [A overline(B)]$。仕事率の平均は $omega = omega_0$ で最大、幅は $gamma$ です。\ $Q = omega_0 \/ gamma$ は共鳴の鋭さで、1周期に失われるエネルギーの割合は $2 pi \/ Q$ です。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  複素表示の時間平均を使って、次の平均を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l cos^2 omega t chevron.r$　　(2)　$chevron.l cos omega t sin omega t chevron.r$　　(3)　$chevron.l cos omega t cos (omega t - phi) chevron.r$],
  )
]

#exercise("s10.2", [10.2])[
  質量 0.20 kg の物体が、$omega_0 = 10$~rad/s、$gamma = 2.0$~1/s の強制振動をしています。押す力の振幅は $F_0 = 0.10$~N です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　仕事率の平均の最大値 $P_"max"$ と Q値を求めなさい。],
    [(2)　仕事率の平均が $P_"max" \/ 2$ になる2つの角振動数を求め、その差が $gamma$ であることを確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  小さく振れる振り子を振らせたところ、20 回振動するあいだに、振れ幅が半分になりました。抵抗は弱く、周期は $T = 2 pi \/ omega_0$ とみなせるとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この振り子の Q値を求めなさい（$ln 2 approx 0.693$）。],
    [(2)　この振り子を周期的な力で押すとき、共鳴の幅は $omega_0$ の何分の1ですか。また、ちょうど $omega = omega_0$ で押したときの振幅は、ゆっくり押したときの何倍ですか。],
  )
]

#exercise("s10.4", [10.4])[
  仕事率の平均が $P_"max" \/ 2$ になる角振動数では、変位の遅れの角 $phi$ が $pi \/ 4$ か $3 pi \/ 4$ であることを、$tan phi = gamma omega \/ (omega_0^2 - omega^2)$ から示しなさい。
]

#deepdive[
  原子が出す光のスペクトル線は、細いけれども幅をもっています。その幅が、原子の中の振動の減衰（Q値）と結びついていることは、第55巻第9節「スペクトル線の幅」で扱います。

  電磁波が運ぶエネルギーの平均も、この節の複素表示の時間平均で計算します。それは第23巻第4節「エネルギーと運動量の輸送」で使います。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([振動の積の時間平均を、複素表示で求められる], [ステップ1、複素表示の時間平均の定義、式を読む、確認問題10.1]),
  ([押す力がする仕事率の平均を求め、エネルギーのつり合いを説明できる], [ステップ2とそのあとの段落、確認問題10.2(1)]),
  ([共鳴の幅が $gamma$ になることを示せる], [ステップ3、共鳴の幅の定義、図10.1、確認問題10.2(2)・10.4]),
  ([Q値を、共鳴の鋭さと減衰の遅さの両方から説明できる], [Q値の定義とそのあとの段落、#study-ref("qE10-8")[例題「おんさの Q値」]、よくある誤解、確認問題10.2(1)・10.3]),
)

#nextsec([第11節　平衡点のまわりの小さな振動])[
  この巻では、ばねや振り子のように、もとへ戻す力が位置に比例する振動を調べてきました。けれども、物体を引き戻す力は、いつも位置に比例するわけではありません。

  最後の節では、ポテンシャルエネルギーの谷の底の近くで、どんな力も、テイラー展開でばねの力の形になることを示します。

  単振動が、なぜこれほどあちこちに現れるのかが、そこでわかります。
]
