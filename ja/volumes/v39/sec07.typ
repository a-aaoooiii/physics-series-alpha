#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：クローニッヒ-ペニー模型（P = mλa/ℏ² = 3）の右辺f(ka) = cos ka + P sin(ka)/(ka)（青）。横はka（0〜4π）、縦は −2〜4。
// 灰色の破線は ±1。|f| ≤ 1となるka（許容帯）を横軸の上の太い緑の線で示す：[1.9765, π]、[4.3493, 2π]、[7.0843, 3π]、[10.0073, 4π]。
#let kpf(x) = calc.cos(x) + 3 * calc.sin(x) / x
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.52
  let sy = 0.62
  line((0, 0), (13.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((13.25 * sx, 0), anchor: "west", lab(size: 8pt)[$k a$])
  line((0, -2.2 * sy), (0, 4.3 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for (v, t) in ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$]), (3 * calc.pi, [$3 pi$]), (4 * calc.pi, [$4 pi$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt)[#t])
  }
  for (v, t) in ((1, [$1$]), (-1, [$-1$]), (3, [$3$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for v in (1, -1) { line((0, v * sy), (12.9 * sx, v * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  for (a, b) in ((1.9765, calc.pi), (4.3493, 2 * calc.pi), (7.0843, 3 * calc.pi), (10.0073, 4 * calc.pi)) {
    line((a * sx, 0), (b * sx, 0), stroke: 3.0pt + c.green)
  }
  fplot(x => kpf(x), 0.02, 4 * calc.pi, sx: sx, sy: sy, n: 600, stroke: 1.3pt + c.blue)
  content((5.6 * sx, 2.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$cos k a + P (sin k a) slash (k a)$])
  content((8.25 * sx, -1.45 * sy), anchor: "north", lab(size: 8pt, fill: c.green)[許容帯])
})

// 図7.2：P = 3のエネルギーEとKの関係（1番目と2番目の帯）。縦はE/E0（E0 = ℏ²/(2ma²)）でE = (ka)² E0、横はKa（0〜2π）。
// 1番目の帯：ka = 1.9765〜π でKa = arccos f(ka)。2番目の帯：ka = 4.3493〜2π でKa = 2π − arccos f(ka)。
// 灰色の破線は自由な粒子E = (Ka)² E0。Ka = π で、E = π² ≈ 9.87から4.3493² ≈ 18.9までが禁制帯（灰色の帯）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.12
  rect((0, calc.pi * calc.pi * sy), (6.5 * sx, 4.3493 * 4.3493 * sy), fill: c.gray-l, stroke: none)
  line((0, 0), (6.7 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.75 * sx, 0), anchor: "west", lab(size: 8pt)[$K a$])
  line((0, 0), (0, 42 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 42.5 * sy), anchor: "south", lab(size: 8pt)[$E slash E_0$])
  for (v, t) in ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt)[#t])
    line((v * sx, 0), (v * sx, 40 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  for v in (10, 20, 30, 40) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
  }
  fplot(q => q * q, 0, 6.4, sx: sx, sy: sy, n: 200, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  let cl(v) = calc.max(-1.0, calc.min(1.0, v))
  line(..range(0, 201).map(i => { let x = 1.9765 + (calc.pi - 1.9765) * i / 200; (calc.acos(cl(kpf(x))) / 1rad * sx, x * x * sy) }), stroke: 1.4pt + c.blue)
  line(..range(0, 201).map(i => { let x = 4.3493 + (2 * calc.pi - 4.3493) * i / 200; ((2 * calc.pi - calc.acos(cl(kpf(x))) / 1rad) * sx, x * x * sy) }), stroke: 1.4pt + c.blue)
  content((5.0 * sx, 16 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[禁制帯])
  content((6.5 * sx, 37 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[自由な粒子])
})

#opener(no: 7, title: [周期ポテンシャル], subtitle: [規則正しく並んだ壁の中で、エネルギーが帯に分かれる])

#goals(time: [80〜100分],
  [となりの区間の波の係数を結ぶ#strong[波動関数の転送行列]を作り、行列式が1になることを示せる],
  [転送行列の固有値から、#strong[クローニッヒ-ペニー模型]で、とれるエネルギーの条件を導ける],
  [#strong[許容帯と禁制帯]を図から読み、帯のすき間が$k a = n pi$の近くで開くことを説明できる],
)

#prereq[第6節（デルタ関数ポテンシャル）、第8巻第5節（行列式）、第9巻第1・#box[2節]（固有値、トレース）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

結晶の中では、原子が規則正しく並んでいます。電子が感じるポテンシャルは、原子の間隔$a$ごとに同じ形をくり返します。

このような周期的なポテンシャルの中で、電子のエネルギーはどうなるでしょうか。

井戸1~つなら、束縛状態のエネルギーはとびとびでした。自由な粒子なら、どんなエネルギーもとれました。

結晶の中の電子は、その中間で、エネルギーが「とれる帯」と「とれない帯」に分かれます。金属が電気をよく通し、ダイヤモンドが通さない理由は、この帯の埋まり方で説明されます。

この節では、第6節のデルタ関数の壁を等しい間隔で並べた、いちばん簡単なモデルで、帯ができるしくみを確かめます。

#recall(src: [第6節、第8巻第5節、第9巻第1・#box[2節]])[
  - デルタ関数ポテンシャル（第6節）：$V = lambda delta(x)$（第6節の$alpha$を$-lambda$と書いた形）では、$phi$はつながり、傾きが$(2 m lambda slash ℏ^2) phi(0)$だけとびます（$lambda > 0$なら斥力の壁）。
  - 行列式（第8巻第5節）：1行目が$a$、$b$、2行目が$c$、$d$の2行2列の行列$M$の行列式は$det M = a d - b c$です。
  - 固有値（第9巻第1・#box[2節]）：$M bold(v) = mu bold(v)$となる$mu$は、$mu^2 - (op("tr") M) mu + det M = 0$の解です（$op("tr") M = a + d$はトレース）。2~つの固有値の積は$det M$、和は$op("tr") M$です。
]

#part[区間から区間へ]

#step(1, [1~つの区間の波])[
  $x = n a$（$n$は整数）に、強さ$lambda > 0$のデルタ関数の壁を並べた$V = lambda sum_n delta(x - n a)$を考えます。壁のあいだ（$n a < x < (n + 1) a$、$n$番目の区間と呼びます）では$V = 0$なので、$E > 0$の定常状態は、$k = sqrt(2 m E) slash ℏ$として
  $ phi(x) = A_n ee^(ii k (x - n a)) + B_n ee^(-ii k (x - n a)) $
  と書けます。係数$A_n$、$B_n$は区間ごとに違ってかまいません。
]

#step(2, [壁を越えて係数を移す])[
  壁$x = n a$の左（$n - 1$番目の区間の右端）と右（$n$番目の区間の左端）では
  $ "左" thick phi = A_(n - 1) ee^(ii k a) + B_(n - 1) ee^(-ii k a), quad phi' = ii k (A_(n - 1) ee^(ii k a) - B_(n - 1) ee^(-ii k a)) $
  $ "右" thick phi = A_n + B_n, quad phi' = ii k (A_n - B_n) $
  です。$phi$がつながり、傾きが$(2 m lambda slash ℏ^2) phi$だけとぶ条件を$g = m lambda slash (ℏ^2 k)$で解くと
  $ vec(A_n, B_n) = M vec(A_(n - 1), B_(n - 1)), quad M = mat((1 - ii g) ee^(ii k a), -ii g ee^(-ii k a); ii g ee^(ii k a), (1 + ii g) ee^(-ii k a)) $
  です（確認問題7.1）。
]

#definition(title: [定義　波動関数の転送行列])[
  周期的なポテンシャルで、となり合う区間の波の係数を
  $ vec(A_n, B_n) = M vec(A_(n - 1), B_(n - 1)) $
  と結ぶ行列$M$を、#strong[波動関数の転送行列]（transfer matrix）と呼びます。

  $n$区間先の係数は$M^n$で決まります。第37巻第4節の転送行列は、イジング模型の分配関数を作るための別の行列で、名前が同じでも中身は違います。
]

#step(3, [行列式は1])[
  $M$の行列式は
  $ det M = (1 - ii g)(1 + ii g) - (-ii g)(ii g) = 1 + g^2 - g^2 = 1 $
  です。$M$は右下が左上の、左下が右上の複素共役なので、区間を1~つ進むと$|A|^2 - |B|^2$は$det M$~倍になります。

  行列式が1なので、正の向きの確率流（第1節）$(ℏ k slash m)(|A_n|^2 - |B_n|^2)$はどの区間でも同じです（確率の保存）。トレースは
  $ op("tr") M = (1 - ii g) ee^(ii k a) + (1 + ii g) ee^(-ii k a) = 2 cos k a + 2 g sin k a $
  です。
]

#part[帯に分かれる]

#step(4, [固有値で決まる])[
  $M$の固有ベクトルから出発すると、区間を1~つ進むごとに係数が固有値$mu$~倍になります。固有値の積は$det M = 1$なので、2~つの固有値は$mu$と$1 slash mu$です。

  $|op("tr") M| <= 2$のときは、$mu^2 - (op("tr") M) mu + 1 = 0$の解は共役な複素数で、絶対値は1です。$mu = ee^(plus.minus ii K a)$（$K$は実数）と書けて、$mu + 1 slash mu = 2 cos K a = op("tr") M$です。

  波は、どこまで進んでも大きくならずに伝わります。$|op("tr") M| > 2$のときは、2~つの解は実数で、片方の絶対値は1より大きいので、どちらかの向きに限りなく大きくなります。

  どこまでも続く結晶では、そのような解は使えず、そのエネルギーはとれません。$g = P slash (k a)$（$P = m lambda a slash ℏ^2$）と書くと、とれるエネルギーの条件は
  $ cos K a = cos k a + (P (sin k a)) / (k a) $
  の右辺が、$-1$と$1$のあいだに入ることです（図7.1）。
]

#definition(title: [定義　クローニッヒ-ペニー模型、許容帯と禁制帯])[
  等しい間隔$a$で並んだ壁（ここではデルタ関数$lambda sum_n delta(x - n a)$）で、結晶の中の電子を表すモデルを、#strong[クローニッヒ-ペニー模型]（Kronig-Penney model）と呼びます。

  エネルギー$E = ℏ^2 k^2 slash (2 m)$は、$|cos k a + P sin(k a) slash (k a)| <= 1$のときだけとれて、そのとき$cos K a$がこの値に等しくなります。とれるエネルギーの範囲を#strong[許容帯]（allowed band）、とれない範囲を#strong[禁制帯]（forbidden band、band gap）と呼びます。
]

#zu("7.1", fig71, [$P = 3$のクローニッヒ-ペニー模型の右辺$cos k a + P sin(k a) slash (k a)$（青）。灰色の破線$plus.minus 1$のあいだに入る$k a$（緑の太線）が許容帯で、$k a = pi, 2 pi, dots$のすぐ上に禁制帯が開く。])

#readeq[
  - #strong[壁がないとき]：$P = 0$なら$cos K a = cos k a$で、$K = k$です。どんなエネルギーもとれ、自由な粒子に戻ります。
  - #strong[すき間の位置]：$k a = n pi$では$cos k a = plus.minus 1$、$sin k a = 0$なので、右辺はちょうど$plus.minus 1$で、許容帯の端です。そのすぐ上では、$P > 0$だと右辺の絶対値が1を超え、禁制帯になります。$k a = n pi$は、往復の道のり$2 a$が波長$2 pi slash k$の$n$~倍で、壁ではね返る波がすべて同じ位相で重なる条件です。強く反射されるので、そのすぐ上では波が伝わりません。
  - #strong[壁が強いとき]：$P -> infinity$では、右辺が$plus.minus 1$に入るのは$sin k a approx 0$の近くだけで、許容帯は$k a = n pi$、つまり幅$a$の無限井戸のエネルギーに縮みます。区間がばらばらの井戸になるからです。
]

#step(5, [エネルギーと$K$の関係])[
  許容帯の中では、$k a$を動かすと$K a$が0から$pi$まで（またはその逆に）変わります。$E = ℏ^2 k^2 slash (2 m)$を$K$に対して描くと、自由な粒子の放物線$E = ℏ^2 K^2 slash (2 m)$に近い形ですが、$K a = pi$のところで切れて、エネルギーにすき間ができます（図7.2）。

  $K$は、区間を1~つ進むと波の係数が$ee^(ii K a)$~倍になることを表す波数で、結晶の中の電子の運動を表すのに使います。
]

#zu("7.2", fig72, [$P = 3$のエネルギー$E$と$K$の関係（$E_0 = ℏ^2 slash (2 m a^2)$）。2番目の許容帯は、$K a$を$2 pi - K a$にかえても固有値の組$ee^(plus.minus ii K a)$が同じなので、$pi$から$2 pi$に描いた。灰色の破線は自由な粒子。$K a = pi$で切れて、灰色の範囲（禁制帯）のエネルギーはとれない。])

#example("read-8",split:false,title: [間隔0.30~nmの壁の中の電子])[
  間隔$a = 0.30$~nm、$P = 3$の場合を考えます。エネルギーの目盛りは
  $ E_0 = ℏ^2 / (2 m a^2) = (1.055 times 10^(-34))^2 / (2 times 9.11 times 10^(-31) times (0.30 times 10^(-9))^2) "J" approx 6.8 times 10^(-20) "J" approx 0.42 "eV" $
  です。右辺が$plus.minus 1$になる点を数値で求めると、1番目の許容帯は$k a = 1.98$から$pi$まで、2番目は$4.35$から$2 pi$までです（図7.1）。

  $E = (k a)^2 E_0$なので、1番目の帯は1.7〜4.2~eV、禁制帯は4.2〜8.0~eV、2番目の帯は8.0〜16.7~eVです。

  数eVのすき間は、絶縁体の結晶で実際に見られる大きさです。
]

#stuck[
  #qa(
    [$|op("tr") M| > 2$のエネルギーでも、有限の大きさの結晶なら、解があるのではありませんか。],
    [有限の結晶では、端の条件しだいで、そのような解が表面の近くだけに現れることがあります（表面の状態）。けれども、結晶の中を伝わる波としては、どちらかの向きに指数関数で大きくなってしまうので、結晶の内部の電子のエネルギーとしてはとれません。結晶が大きいほど、許容帯の中のエネルギーは細かく詰まって並び、帯に見えるようになります。],
  )
]

#misread[
  「結晶の中の電子は、原子の1~つに束縛されていて、動けない」は誤りです。許容帯のエネルギーでは$|mu| = 1$で、波は結晶全体に広がって伝わります。

  区間ごとに変わるのは位相$ee^(ii K a)$だけで、確率は、どの区間でも同じ大きさで見つかります。
]

#summary[固有値が$ee^(plus.minus ii K a)$のときだけ波が伝わり、エネルギーは許容帯と禁制帯に分かれます。\ すき間は、はね返る波がそろう$k a = n pi$の近くで開きます。]

#exercise("E7-0", [壁の強さと帯の端],kind:[例題])[
正の強さ$lambda$のデルタ関数の壁が間隔$a$で無限に並んでいます。質量$m$の粒子の壁の間での波数が$k a=pi slash 2$を満たします。

このエネルギーが許容帯に入るように、$P=m lambda a slash ℏ^2$の範囲を決めてください。帯の端も含めます。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  強さ$lambda$のデルタ関数の壁を間隔$a$で並べます。第$n$区間の波を$A_n ee^(ii k (x-n a))+B_n ee^(-ii k (x-n a))$とし、$g=m lambda slash (ℏ^2 k)$、$P=g k a$とおきます。転送行列$M$は左隣の区間の係数をこの区間の係数に移します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x=n a$で$phi$は連続で、傾きのとびは$2 k g phi(n a)$です。この条件から$A_n = (1 - ii g) A_(n - 1) ee^(ii k a) - ii g B_(n - 1) ee^(-ii k a)$を導きなさい。],
    [(2)　$det M = 1$と、$op("tr") M = 2 cos k a + 2 g sin k a$を確かめなさい。],
    [(3)　$P = 0$のとき、$M$の固有値と、その固有値を$ee^(plus.minus ii K a)$と書いたときの$K$の一例を求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  $P = 3$のクローニッヒ-ペニー模型を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正の整数$n$について、$k a = n pi$が必ず許容帯の端になることを示しなさい。],
    [(2)　$k a = pi slash 2$と$k a = 3 pi slash 2$は、許容帯と禁制帯のどちらにありますか。],
    [(3)　$P$を限りなく大きくすると、許容帯のエネルギーが幅$a$の無限井戸のエネルギーに近づくことを説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  引力のデルタ関数の列（$lambda < 0$、$P < 0$）では、$E < 0$の許容帯もあります。$kappa = sqrt(-2 m E) slash ℏ$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$k = ii kappa$とおくと、条件が$cos K a = cosh kappa a + P sinh(kappa a) slash (kappa a)$になることを示しなさい。],
    [(2)　間隔が広く$kappa a >> 1$のとき、この帯は$kappa a approx -P$の近くにあることを示しなさい。],
    [(3)　(2)の$kappa$が、第6節のデルタ関数1~つの束縛状態の$kappa = m abs(lambda) slash ℏ^2$と一致することを確かめ、その意味を説明しなさい。],
  )
]

#deepdive[
  帯の端でトレースが$2$か$-2$になると、固有方程式は重解をもちます。

  このときも固有ベクトルは少なくとも1つあります。対応する波は、1周期進むと元に戻るか符号だけが変わります。2つの独立な固有ベクトルがあるとは限りません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([波動関数の転送行列を作り、行列式が1になることを示せる], [ステップ1〜3、定義（波動関数の転送行列）、確認問題7.1]),
  ([固有値から、クローニッヒ-ペニー模型のエネルギーの条件を導ける], [ステップ4、定義（クローニッヒ-ペニー模型、許容帯と禁制帯）、手が止まりやすいところ、確認問題7.1・7.3]),
  ([許容帯と禁制帯を図から読み、すき間が開く場所を説明できる], [図7.1・7.2、式を読む、ステップ5、#study-ref("read-8")[解説例「間隔0.30~nmの壁の中の電子」]、よくある誤解、確認問題7.2]),
)

#nextsec([第8節　不確定性関係])[
  位置と運動量の広がりの積に、下限があることを導きます。
]
]
