#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：自己無撞着方程式m = tanh(βzJm)（h = 0）をグラフで解く。直線y = m（黒）とy = tanh(βzJm)：
// βzJ = 0.7（青、交点は原点だけ）、βzJ = 1（橙、原点で接する）、βzJ = 1.3（緑、原点のほかに ±m_0で交わる）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 1.9
  line((-1.35 * sx, 0), (1.45 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.2 * sy), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.5 * sx, 0), anchor: "west", lab(size: 8pt)[$m$])
  for k in (-1, 1) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#k])
  }
  line((-1.2 * sx, -1.2 * sy), (1.2 * sx, 1.2 * sy), stroke: 1.0pt + c.ink)
  fplot(x => calc.tanh(0.7 * x), -1.3, 1.3, sx: sx, sy: sy, n: 80, stroke: 1.2pt + c.blue)
  fplot(x => calc.tanh(1.0 * x), -1.3, 1.3, sx: sx, sy: sy, n: 80, stroke: 1.2pt + c.orange)
  fplot(x => calc.tanh(1.3 * x), -1.3, 1.3, sx: sx, sy: sy, n: 80, stroke: 1.2pt + c.green)
  let m0 = 0.7521
  for s in (1, -1) {
    circle((s * m0 * sx, s * m0 * sy), radius: 0.06, fill: c.green, stroke: none)
  }
  line((m0 * sx, m0 * sy), (m0 * sx, 0), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  content((m0 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.green)[$m_0$])
  content((1.22 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt)[$y = m$])
  for (k, (col, t)) in ((c.blue, [$beta z J = 0.7$]), (c.orange, [$beta z J = 1$]), (c.green, [$beta z J = 1.3$])).enumerate() {
    let y = (0.95 - 0.22 * k) * sy
    line((-1.3 * sx, y), (-1.1 * sx, y), stroke: 1.2pt + col)
    content((-1.06 * sx, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
})

// 図5.2：平均場近似の自発磁化m（青、h = 0、m = tanh(m T_c/T)の正の解）と、T_cの近くの近似 √(3(1 − T/T_c))（橙の破線）。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 2.3
  let msol(tau) = {
    if tau >= 1 { 0.0 } else {
      let m = 1.0
      for k in range(0, 60) {
        let th = calc.tanh(m / tau)
        m = m - (m - th) / (1 - (1 - th * th) / tau)
      }
      m
    }
  }
  line((0, 0), (1.32 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.2 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.35 * sx, 0), anchor: "west", lab(size: 8pt)[$T slash T_"c"$])
  content((0.08, 1.22 * sy), anchor: "south-west", lab(size: 8pt)[$m$])
  for (k, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.1), anchor: "north-east", lab(size: 8pt)[0])
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(t => calc.sqrt(3 * (1 - t)), 0.68, 1.0, sx: sx, sy: sy, n: 60, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(msol, 0.05, 1.0, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  line((sx, 0), (1.28 * sx, 0), stroke: 1.3pt + c.blue)
  content((0.93 * sx, 0.78 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$sqrt(3 (1 - T slash T_"c"))$])
  content((0.35 * sx, 0.82 * sy), anchor: "north", lab(size: 8pt, fill: c.blue)[自発磁化])
})

#opener(no: 5, title: [平均場近似], subtitle: [隣の向きを平均で置きかえると、そろい始める温度が現れる])

#goals(time: [80〜100分],
  [隣の向きを平均で置きかえる#strong[平均場近似]で、1つの磁気モーメントが感じる実効的な磁場を書ける],
  [向きの平均が満たす#strong[自己無撞着方程式]を立て、グラフで解ける],
  [磁場がなくても残る#strong[自発磁化]が現れる温度$k_"B" T_"c" = z J$を求め、そのすぐ下の磁化と、上の磁化率を導ける],
)

#prereq[第2節（磁化$tanh beta h$）、第3・#box[4節]（イジング模型、1~次元の結果）、第2巻第4・#box[7節]（テイラー展開、双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第4節で1~次元の鎖を厳密に解きましたが、2~次元や3~次元の模型は、厳密に解くのがとても難しくなります。けれども第3節の見積もりから、2~次元や3~次元では低温で向きがそろうはずです。

そこでこの節では、1つの磁気モーメントに注目し、そのまわりの隣の向きを、全体の平均で置きかえます。

すると問題は、第2節の「互いに影響しない磁気モーメント」と同じ形になり、手で解けるようになります。

この近似は粗いのですが、そろい始める温度があることと、そのまわりのふるまいを、はっきり示してくれます。

#recall(src: [第2節、第3・#box[4節]、第2巻第4・#box[7節]])[
  - 常磁性（第2節）：磁場がそろえる強さ$h$のもとで、互いに影響しない向きの平均は$chevron.l sigma chevron.r = tanh beta h$でした（$beta = 1 slash (k_"B" T)$）。
  - イジング模型（第3節）：$E = -J sum_(chevron.l i j chevron.r) sigma_i sigma_j - h sum_i sigma_i$（$chevron.l i j chevron.r$は隣り合う組）で、1~つの格子点の隣の数は$z$です。1~次元の鎖では、$h = 0$で磁化は0でした（第4節）。
  - テイラー展開（第2巻第4・#box[7節]）：$tanh x = x - x^3 slash 3 + dots$です。
]

#part[隣を平均で置きかえる]

#step(1, [1つの磁気モーメントが感じる磁場])[
  格子点$i$の向き$sigma_i$を含むエネルギーの項だけを集めると
  $ -sigma_i (J sum_(j "は" i "の隣") sigma_j + h) $
  です。$sigma_i$は、隣の$z$~個の向きの和に$J$をかけたものを、磁場のように感じています。隣の向き$sigma_j$は、ゆらいでいます。

  そこで、それぞれを全体の平均$m = chevron.l sigma chevron.r$で置きかえると、このエネルギーは
  $ -sigma_i (z J m + h) = -sigma_i h_"実効" $
  になります。
]

#definition(title: [定義　平均場近似])[
  1つの磁気モーメントのまわりの向きを、全体の平均$m$で置きかえ、それぞれの磁気モーメントが、実効的な磁場$h_"実効" = h + z J m$の中で互いに独立にふるまうとみなす近似を、#strong[平均場近似]（mean-field approximation）と呼びます。
]

#step(2, [向きの平均が、自分自身を決める])[
  平均場近似では、どの磁気モーメントも、$h_"実効"$の中の独立な磁気モーメントです。第2節の結果から、その向きの平均は$tanh beta h_"実効"$です。

  これが全体の平均$m$に等しくなければならないので、次の式が得られます。
]

#definition(title: [定義　自己無撞着方程式])[
  平均場近似で、向きの平均$m$が満たす式
  $ m = tanh (beta (z J m + h)) $
  のように、求めたい量が、その量自身で決まる場の中で計算した結果に一致するという条件を、#strong[自己無撞着方程式]（self-consistent equation）と呼びます。
]

#readeq[
  - #strong[意味]：まわりがそろっているほど$h_"実効"$が強く、それがさらに向きをそろえます。
  - #strong[単位]：$h$（$= mu B$）も$z J m$もエネルギー（J）で、$beta$をかけると単位のない数になります。
  - #strong[確かめ]：$J = 0$なら$m = tanh beta h$で、第2節の常磁性にもどります。
  - #strong[符号]：$h = 0$では、$m$が解なら$-m$も解です。上と下の向きは対等です。
]

#part[そろい始める温度]

#step(3, [磁場がないときの解])[
  $h = 0$では$m = tanh (beta z J m)$です。$y = m$の直線と$y = tanh (beta z J m)$の曲線の交点が解です（図5.1）。曲線の傾きは原点でいちばん大きい$beta z J$で、$m$が大きくなるとゆるやかになり、値は1に近づきます。

  したがって、$beta z J <= 1$なら交点は原点（$m = 0$）だけですが、$beta z J > 1$なら原点のほかに$plus.minus m_0$でも交わります。$beta z J = 1$になる温度が、そろい始める温度です。
  $ k_"B" T_"c" = z J $
  $T < T_"c"$では、$m = 0$よりも$plus.minus m_0$のほうが自由エネルギーが低いことが確かめられます（第6節）。
]

#zu("5.1", fig51, [$h = 0$の自己無撞着方程式$m = tanh (beta z J m)$をグラフで解く。$beta z J <= 1$では交点は原点だけ。$beta z J > 1$（緑）では、原点のほかに$plus.minus m_0$で交わる。])

#definition(title: [定義　自発磁化])[
  磁場をかけなくても残る磁化を、#strong[自発磁化]（spontaneous magnetization）と呼びます。

  平均場近似では、$T < T_"c"$で$m = plus.minus m_0 eq.not 0$が自発磁化です。
]

#step(4, [$T_"c"$のすぐ下の磁化])[
  $T$が$T_"c"$に近いと$m_0$は小さいので、$tanh x approx x - x^3 slash 3$を使います。$beta z J = T_"c" slash T$を入れると、自己無撞着方程式は
  $ m = (T_"c" m) / T - 1 / 3 ((T_"c" m) / T)^3, quad "つまり" quad m^2 = 3 (T / T_"c")^2 (T_"c" - T) / T_"c" $
  です（$m eq.not 0$で割り、$m^2$を求めました）。$T$が$T_"c"$に近いと$(T slash T_"c")^2 approx 1$なので
  $ m_0 approx sqrt(3 (T_"c" - T) / T_"c") $
  です。自発磁化は、$T_"c"$で0から、$(T_"c" - T)^(1 slash 2)$に比例して立ち上がります（図5.2）。
]

#zu("5.2", fig52, [平均場近似の自発磁化（青）。$T_"c"$より上では0、下では連続に立ち上がり、$T -> 0$で1になる。$T_"c"$の近くでは$sqrt(3 (1 - T slash T_"c"))$（橙の破線）に近い。])

#step(5, [$T_"c"$より上の磁化率])[
  $T > T_"c"$で弱い磁場をかけると、$m$は小さいので$tanh x approx x$として
  $ m = beta (z J m + h), quad "つまり" quad m = (beta h) / (1 - beta z J) = h / (k_"B" (T - T_"c")) $
  です。磁化率は$chi_"m" = C slash (T - T_"c")$の形になって、$T_"c"$に近づくと大きくなります（#box[キュリー-ワイス]の法則。第2節と同じく$M = n mu m$、$h = mu B$、$B approx mu_0 H$とし、$C$は第2節のキュリー定数）。

  $J = 0$なら$T_"c" = 0$で、キュリーの法則にもどります。
]

#example("read-5",split:false,title: [鉄の相互作用の強さを見積もる])[
  鉄の原子は、隣が8~つの並び方（$z = 8$）をしています。鉄をイジング模型とみなして、平均場近似の$k_"B" T_"c" = z J$に$T_"c" = 1043$~Kを入れると
  $ J = (1.381 times 10^(-23) times 1043) / 8 "J" approx 1.8 times 10^(-21) "J" approx 0.011 "eV" $
  です。第3節の#study-ref("read-3")[解説例「磁気モーメントどうしの磁場による力では足りない」]で見積もった、磁気モーメントどうしの磁場によるエネルギー（約$5.5 times 10^(-25)$~J）の3000~倍以上です。

  鉄をイジング模型とみること（第10節）も平均場近似も近似なので、この値は大きさの目安です。
]

#step(6, [近似のよしあし])[
  平均場近似では、隣の向きのゆらぎを無視しました。1~次元の鎖（$z = 2$）では$k_"B" T_"c" = 2 J$と予言しますが、第4節の厳密な結果では、そろう温度はありません。

  正方格子（$z = 4$）では$4 J$と予言しますが、オンサーガーの厳密な値は$2.269 J$です。ゆらぎがそろった状態を壊す効果を無視したので、$T_"c"$を高く見積もります。

  隣の数が多いほど、平均で置きかえる近似はよくなります。
]

#stuck[
  #qa(
    [ステップ1で、隣の$sigma_j$を平均$m$で置きかえるのに、$sigma_i$自身は置きかえないのはなぜですか。],
    [$sigma_i$の確率の分布を計算したいからです。注目する1~つは$plus.minus 1$のままにし、まわりだけを平均にしたので、第2節と同じ計算ができます。],
  )
]

#misread[
  「平均場近似で$T_"c"$が出たのだから、どの次元でも同じように向きがそろう」は誤りです。平均場近似は次元を区別せず、隣の数$z$だけで$T_"c"$を決めます。1~次元では、その予言は外れます。
]

#summary[平均場近似の$m = tanh (beta (z J m + h))$から、$k_"B" T_"c" = z J$の下で自発磁化が現れます。\ $T_"c"$の下で$m_0 prop (T_"c" - T)^(1 slash 2)$、上で磁化率は$1 slash (T - T_"c")$に比例します。]

#exercise("E5-0", [磁化率のグラフから隣の影響を読む],kind:[例題])[
隣が4つのイジング模型を平均場近似で扱います。転移温度より高い領域で、弱い磁場に対する磁化率$chi_"m"$の逆数が350~Kで200、450~Kで600でした。

温度に対して直線になるとして、転移温度、キュリー定数、隣どうしの結合$J slash k_"B"$を求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $h = 0$の自己無撞着方程式$m = tanh (m T_"c" slash T)$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T = 0.5 T_"c"$の正の解を、$m = 1$から始めて右辺に入れることをくり返して、2~桁まで求めなさい。],
    [(2)　$T = 0.9 T_"c"$の正の解を、$m - tanh (m T_"c" slash T)$の符号が変わる範囲を$m = 0.50$と$0.55$から狭めていって、2~桁まで求めなさい。ステップ4の近似式の値とくらべなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ある強磁性体の磁化率を、キュリー温度より上で測ると、700~Kで$1.0 times 10^(-3)$、770~Kで$5.0 times 10^(-4)$でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁化率が$C slash (T - theta)$の形に従うとして、$theta$と$C$を求めなさい。],
    [(2)　平均場近似で、$theta$は何を表していますか。],
  )
]

#exercise("s5.3", [5.3])[
  $T = T_"c"$で弱い磁場$h$をかけます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1つの磁気モーメントが感じる実効的な磁場を書いて自己無撞着方程式を立て、$tanh x approx x - x^3 slash 3$で展開して、$m approx (3 h slash (k_"B" T_"c"))^(1 slash 3)$を導きなさい（$m$にくらべて$beta h$は小さいとします）。],
    [(2)　$T > T_"c"$のときの$m prop h$とくらべて、$T_"c"$での磁場への応答の特徴を述べなさい。],
  )
]

#deepdive[
  ワイスは1907年に、鉄の中の磁気モーメントが、まわりのモーメントのつくる大きな「分子場」を感じると考えて、強磁性を説明しました。

  平均場近似はその考えを式にしたものです。正方格子では、オンサーガーの厳密な$T_"c"$は平均場の値の約0.57~倍、立方格子では計算機による値$k_"B" T_"c" approx 4.51 J$が平均場の$6 J$の約0.75~倍です。

  空間の次元が4より大きいと、平均場近似の予言のうち、$T_"c"$のまわりのふるまいが正しくなります（第10節）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平均場近似で、実効的な磁場を書ける], [ステップ1、定義（平均場近似）、手が止まりやすいところ、確認問題5.3]),
  ([自己無撞着方程式を立て、グラフで解ける], [ステップ2・3、定義（自己無撞着方程式）、式を読む、図5.1、確認問題5.1]),
  ([自発磁化が現れる温度を求め、そのすぐ下の磁化と、上の磁化率を導ける], [ステップ3〜6、定義（自発磁化）、図5.2、#study-ref("read-5")[解説例「鉄の相互作用の強さを見積もる」]、入口テスト1、確認問題5.2・5.3]),
)

#nextsec([第6節　自発的対称性の破れ])[
  上と下が対等な模型から、なぜ一方の向きだけがそろうのかを考えます。
]
]
