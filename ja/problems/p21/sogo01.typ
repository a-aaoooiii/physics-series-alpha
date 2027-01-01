#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の例題（同軸ケーブル）・確認問題4.3・5.3 は、一定の電流が流れ続けているケーブル。ここは電池をつないだ直後で、場のある部分の先頭が進んでいく途中を扱う。矛盾、変位電流、速さ c、電流の値、エネルギー、運動量、ポテンシャルが、1つの場面で順に出てくる。

// 図1：横から見た図。右が z、上が x、手前が y。下の帯が正（x = 0）、上の帯が負（x = d）。左端に電池。先頭は z = vt
#let figq = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.5
  let L = 8.2
  let f = 5.2
  rect((0, 0), (f, d), fill: c.blue-l, stroke: none)
  line((0, 0), (L, 0), stroke: (paint: c.ink, thickness: 2.2pt))
  line((0, d), (L, d), stroke: (paint: c.ink, thickness: 2.2pt))
  rect((-0.22, 0), (0, d), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  content((-0.32, d / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[電池 $V$])
  content((-0.32, 0.02), anchor: "east", lab(size: 8.5pt)[$+$])
  content((-0.32, d - 0.02), anchor: "east", lab(size: 8.5pt)[$-$])
  line((f, -0.12), (f, d + 0.12), stroke: (paint: c.purple, thickness: 1.1pt, dash: "dashed"))
  arr((f + 0.08, d / 2), (f + 0.95, d / 2), color: c.purple, w: 1.2pt, s: 0.5)
  content((f + 1.02, d / 2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[速さ $v$])
  content((f, d + 0.16), anchor: "south", lab(size: 8.5pt, fill: c.purple)[先頭 $z = v t$])
  for x in (0.9, 2.1) {
    arr((x, 0.12), (x, d - 0.12), color: c.blue, w: 1pt, s: 0.45)
  }
  content((0.98, d / 2), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$E$])
  for x in (3.1, 4.4) {
    circle((x, d / 2), radius: 0.1, fill: white, stroke: (paint: c.green, thickness: 0.8pt))
    circle((x, d / 2), radius: 0.028, fill: c.green, stroke: none)
  }
  content((3.24, d / 2), anchor: "west", lab(size: 8.5pt, fill: c.green)[$B$])
  // 幅の矢印
  line((L - 0.35, 0.05), (L - 0.35, d - 0.05), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((L - 0.28, d / 2), anchor: "west", lab(size: 8.5pt)[$d$])
  // 座標の向き
  let ox = 9.2
  arr((ox, 0.1), (ox + 0.75, 0.1), color: c.sub, w: 0.7pt, s: 0.4)
  arr((ox, 0.1), (ox, 0.85), color: c.sub, w: 0.7pt, s: 0.4)
  circle((ox, 0.1), radius: 0.09, fill: white, stroke: (paint: c.sub, thickness: 0.7pt))
  circle((ox, 0.1), radius: 0.025, fill: c.sub, stroke: none)
  content((ox + 0.8, 0.1), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  content((ox, 0.9), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((ox - 0.1, 0.0), anchor: "north-east", lab(size: 8.5pt, fill: c.sub)[$y$])
})

#problem([1], level: "sogo", title: [長い2枚の帯に、電池をつないだ瞬間から], fuda: "21", secs: "21-1, 21-2, 21-3, 21-4, 21-5, 21-6, 21-7", time: [120分], types: ([作図], [説明]))[
  幅 $w$ の、抵抗0の長い帯が2枚、間隔 $d$（$d$ は $w$ よりずっと小さい）で平行に向かい合っています（図1）。左の端 $z = 0$ には、帯の幅いっぱいの板の形をした、起電力 $V$ の電池があります。帯にそって電池から離れる向きを $z$、正の極につながる帯（$x = 0$）から負の極につながる帯（$x = d$）への向きを $x$ とします。帯の外の場と、帯の縁の近くの乱れは無視します。

  #zu([1], figq, [横から見た図。$y$ の向きは、紙面の裏から表。])

  時刻0に電池をつなぎます。そのあとの場を、次のように仮定します。「場のある部分の先頭が、一定の速さ $v$ で $z$ の向きに進む。先頭の手前（$0 < z < v t$）では、帯のあいだの電場は $x$ の向きに $E = V \/ d$、磁場は $y$ の向きに $B$ で、どちらも一様。先頭の先（$z > v t$）では、場も、帯の電荷も電流も0」。先頭の厚みは無視します。

  数値を求める問いでは、起電力 $V$ を 12 V、帯の間隔 $d$ を 2.0 mm、帯の幅 $w$ を 2.0 cm とし、定数は次の値を使います。
  $ epsilon_0 = 8.85 times 10^(-12) space "C"^2"/(N·m"^2")", quad c = 1 / sqrt(mu_0 epsilon_0) = 3.0 times 10^8 "m/s", quad sqrt(mu_0 / epsilon_0) = 377 thin Omega $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　先頭の手前で正の帯を流れる電流が、$I = epsilon_0 V w v \/ d$ であることを、帯にたまる電荷から示しなさい。また、先頭の手前で正の帯だけを囲む閉じた曲線 $C$ をとり、$C$ を縁とする2つの面を図に描いて、変位電流のないアンペールの法則では、答えが食い違うことを説明しなさい。],
    [(2)　(1) の2つの面のうち、電流が通らないほうの面を通る変位電流が、ちょうど $I$ であることを示しなさい。],
    [(3)　先頭をまたぐ長方形を2つ選び、ファラデーの法則から $E = v B$、アンペール-マクスウェルの法則から $B = mu_0 epsilon_0 v E$ を導きなさい。これから、$v = c$ であることを示しなさい。],
    [(4)　$V \/ I = (d \/ w) sqrt(mu_0 \/ epsilon_0)$ を示し、$V \/ I$ と $I$ の値を求めなさい。電流の値が、帯の先に何がつながっているかによらない理由を説明しなさい。],
    [(5)　先頭の手前で、電場と磁場のエネルギー密度が等しいことを示し、帯の長さ 1 m あたりの場のエネルギーを求めなさい。場のエネルギーが単位時間に増える量は、電池の仕事率 $V I$ に等しいことを示しなさい。],
    [(6)　場の運動量が、単位時間に $V I \/ c$ ずつ増えることを示し、値を求めなさい。電池と帯が場から受ける力の合計は、どちら向きに、いくらですか。],
    [(7)　先頭の手前（$0 < z < c t$）の場は、$phi = 0$、$bold(A) = (-E (t - z \/ c), 0, 0)$ で表せることと、このポテンシャルがクーロンゲージとローレンツゲージの条件を両方満たすことを示しなさい。また、$chi = E x (t - z \/ c)$ のゲージ変換をしたポテンシャル $phi'$、$bold(A)'$ を求めなさい。],
    [(8)　帯を $z = 3.0$~m で切り、(4) の $V \/ I$ と同じ値の抵抗（帯の幅いっぱいの板）を、はじめから端につないでおいたとします。先頭が端に着く時刻を求め、そのあと、場も電流も変わらない理由を説明しなさい。],
  )
]
