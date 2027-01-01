#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「ギターの弦」「ギターの弦の音」「中央をつまんではなした弦」と確認問題6.3・7.3・10.3 は、速さ・振動数・モード・音の強さを別々に求める（6.3 が問う「含まれないモード」「ずれの振幅の比」は問わず、(3) では、駒を押す力に入る倍振動の割合を問う）。ここは1本の弦の音を、張る → つまむ → 駒から胴へ逃げて減る → 空気に広がる → 壁の前で重なる、と通し、減り方の Q値、壁の前の強め合いと弱め合い、ビーズの列と曲げの硬さによる倍振動のずれまでつなぐ。

// 図1：場面の全体（縮尺は正しくない）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let L = 4.0
  // 胴
  rect((-0.35, -1.15), (L + 0.35, -0.42), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.7pt), radius: 0.12)
  content((L / 2, -0.78), lab(size: 8pt, fill: c.orange)[胴])
  // 左の留め具と、右の駒
  rect((-0.1, -0.42), (0.1, 0.06), fill: c.sub, stroke: none)
  line((L - 0.16, -0.42), (L, 0.02), (L + 0.16, -0.42), close: true, fill: c.sub, stroke: none)
  content((L + 0.22, -0.15), anchor: "west", lab(size: 8pt)[駒])
  // 弦
  line((0, 0), (L, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (L / 5, 0.62), (L, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((L / 5, 0), (L / 5, 0.58), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((L / 5 + 0.08, 0.22), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  line((0, 0.95), (L / 5, 0.95), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((L / 10, 1.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$L \/ 5$])
  content((2.6, 0.42), anchor: "south-west", lab(size: 8pt, fill: c.blue)[弦（長さ $L$）])
  // 音
  for r in (0.4, 0.65, 0.9) {
    arc((L + 0.55, -0.78), start: -38deg, stop: 38deg, radius: r, anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt))
  }
  content((6.15, -0.3), anchor: "west", lab(size: 8pt, fill: c.green)[音])
  // 耳と壁
  circle((8.3, -0.78), radius: 0.09, fill: c.red, stroke: none)
  content((8.3, -0.6), anchor: "south", lab(size: 8pt, fill: c.red)[耳])
  rect((9.5, -1.35), (9.75, 0.35), fill: c.sub.lighten(50%), stroke: none)
  content((9.62, 0.42), anchor: "south", lab(size: 8pt, fill: c.sub)[壁])
  line((L / 2, -1.45), (8.3, -1.45), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((5.2, -1.56), anchor: "north", lab(size: 8pt, fill: c.sub)[3.4 m])
  line((8.3, -1.5), (9.5, -1.5), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((8.9, -1.56), anchor: "north", lab(size: 8pt, fill: c.sub)[0.425 m])
})

#problem([1], level: "sogo", title: [はじいた弦の音が、耳に届くまで], fuda: "11", secs: "11-1, 11-2, 11-3, 11-4, 11-5, 11-6, 11-7, 11-8, 11-9, 11-10, 11-11, 3-10", time: [120分], types: ([見積もり], [長い計算]))[
  長さ $L = 0.625$~m、線密度 $rho = 1.6$~g/m の弦を楽器の胴の上に張り、基本振動の振動数を 200 Hz に合わせます。弦をはじき、音を 3.4 m 離れたところで聞きます（図1）。弦の両端は、(4) までは固定端とします。弦の傾きは小さく、張力は変わらず、重力は無視します。胴は、音を出す1つの点とみなします。空気中の音の速さは 340 m/s です。

  #zu([1], fig1, [弦のエネルギーは、駒から胴へ渡り、音になって耳に届く（縮尺は正しくない）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　弦を伝わる波の速さが $v = 250$~m/s、張力が $S = 100$~N、波のインピーダンスが $Z = 0.40$~kg/s であることを示しなさい。],
    [(2)　弦を、軽い糸に99個のビーズを間隔 $a = L \/ 100$ で通した、線密度も張力も同じ列に置きかえます。列の分散関係は $omega = (2 v \/ a) sin(k a \/ 2)$ です（使ってかまいません）。10倍振動が、弦の 2000 Hz より約 8 Hz 低くなることを示しなさい。],
    [(3)　端から $L \/ 5$ の点を高さ $h = 4.0$~mm までつまみ、静かにはなします。$n$ 番目のモードの振幅が $A_n = (25 h) \/ (2 pi^2 n^2) sin(n pi \/ 5)$ であることを示しなさい。また、弦が右端の駒を上下に押す力 $-S (partial u \/ partial x)(L, t)$ のうち、2倍振動の分の振幅は、基本振動の分の何倍ですか（$cos 36 degree approx 0.809$）。],
    [(4)　はなした弦のエネルギーが $E = 25 S h^2 \/ (8 L) = 8.0$~mJ であることを示しなさい。そのうち約44%を、基本振動がもつことも示しなさい（$n$ 番目のモードのエネルギーは $rho L omega_n^2 A_n^2 \/ 4$。$sin^2 36 degree approx 0.3455$）。],
    [(5)　弦の右端は、胴につながる駒に留めてあります。駒は、波のインピーダンスが $Z_"b" = 800$~kg/s の、どこまでも長い重い弦と同じはたらきをするとします。波が右端に1回当たるごとに、エネルギーの $4 Z \/ Z_"b" = 2.0 times 10^(-3)$ 倍が胴へ渡るとみなせることを示しなさい。],
    [(6)　左端は固定端のままとします。弦のエネルギーが $E upright(e)^(-gamma t)$、$gamma = 0.40$~1/s で減ることを示しなさい。また、$1 \/ upright(e)$ になるまでの時間と、基本振動の Q値を求めなさい。],
    [(7)　胴に渡ったエネルギーは、すべて音になって、四方へ同じように広がるとします。はなした直後の、耳の位置での音の強さが、約 $2.2 times 10^(-5) space "W/m"^2$ であることを示しなさい。],
    [(8)　胴から見て耳の真後ろ 0.425 m に、音の圧力の変化をそのままの向きではね返す硬い壁を置きます。はね返った音は、道のり 4.25 m の球面波とみなします。$n$ 倍振動の音の強さは、壁がないときの何倍ですか。$n$ が奇数のときと偶数のときに分けて求め、違いが出る理由を、壁の前の定在波の節と腹の位置からも説明しなさい。],
    [(9)　本物の弦は、曲げに少し逆らう硬さをもち、運動方程式が次の形になります。
      $ (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2) - beta (partial^4 u) / (partial x^4) quad (beta = 0.050 space "m"^4"/s"^2) $
      モードの形は $sin(n pi x \/ L)$ のままとします。分散関係を求め、10倍振動が、2000 Hz の音と毎秒約2回のうなりを作るだけ高くなることを示しなさい。群速度、位相速度、$v$ の大小も答え、ずれの向きが (2) と逆になる理由を説明しなさい。],
  )
]
