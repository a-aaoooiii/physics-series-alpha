#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": wire, inductor, capacitor, acsource
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節 ステップ4・5 は、1つの輪の RLC回路で、電源の仕事は抵抗で熱になる。第9巻 第9節は、おもりの列の自由な振動。ここは、回路を限りなくつなぎ、自分自身を含む式でインピーダンスを決め、抵抗がないのに電源の仕事率の平均が0でなくなる振動数の範囲と、そのエネルギーのゆくえを調べる。

// 図1：はしご形の回路。コイルを直列に、コンデンサーを上下の導線のあいだに、交互につなぐ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.7
  let w = 2.15
  acsource((0, 0), (0, H))
  content((-0.34, H / 2), anchor: "east", lab(size: 8.5pt)[$cal(E)_0 cos omega t$])
  for n in range(3) {
    let x = n * w
    inductor((x, H), (x + w, H), len: 0.95)
    capacitor((x + w, H), (x + w, 0), h: 0.46)
    wire((x, 0), (x + w, 0))
    content((x + w / 2, H + 0.28), anchor: "south", lab(size: 8.5pt)[$L$])
    content((x + w + 0.3, H / 2), anchor: "west", lab(size: 8.5pt)[$C$])
    circle((x + w, H), radius: 0.045, fill: c.ink, stroke: none)
    circle((x + w, 0), radius: 0.045, fill: c.ink, stroke: none)
    line((x + 0.1, H - 0.22), (x + 0.6, H - 0.22), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
    content((x + 0.66, H - 0.22), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$I_#(n + 1)$])
  }
  let x = 3 * w
  wire((x, H), (x + 0.75, H))
  wire((x, 0), (x + 0.75, 0))
  content((x + 1.05, H), lab(size: 10pt)[$dots.c$])
  content((x + 1.05, 0), lab(size: 10pt)[$dots.c$])
  // 1段のしるし
  line((0.04, -0.28), (w - 0.04, -0.28), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((w / 2, -0.34), anchor: "north", lab(size: 8.5pt, fill: c.sub)[1段目])
  line((w + 0.04, -0.28), (2 * w - 0.04, -0.28), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((1.5 * w, -0.34), anchor: "north", lab(size: 8.5pt, fill: c.sub)[2段目])
})

#problem([5], level: "hatten", title: [コイルとコンデンサーのはしご], fuda: "20-5, 20-6, 20-7, 9-9", time: [75分], types: ([長い計算], [説明]))[
  自己インダクタンス $L$ のコイルと、静電容量 $C$ のコンデンサーを、図1のように交互に限りなくつないだ、はしご形の回路があります。左の端に、起電力 $cal(E)_0 cos omega t$ の交流の電源をつなぎます。抵抗はどこにもありません。コイルどうしの相互インダクタンスは無視し、電流は準定常電流とします。

  電源をつないでから十分時間がたち、どの段の電流も角振動数 $omega$ で振動しているとします。数値が要るときは、$L = 10$~mH、$C = 1.0$~μF、$cal(E)_0 = 10$~V とします。

  #zu([1], fig1, [コイル1つとコンデンサー1つの組を「1段」と数える。$n$ 段目のコイルの電流を $I_n$ とし、右向きを正とする。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電源から見たインピーダンス $Z$ を求めます。先頭に1段を足しても、限りなく長いはしごであることは変わりません。このことから $Z$ の満たす式を立てなさい。電源がする仕事率の平均が0でないのは、$omega$ がどの範囲にあるときですか。その範囲での $Z$ を求め、$omega = 1.2 times 10^4$~rad/s のときの電流 $I_1$ の振幅と、電源の仕事率の平均を求めなさい。],
    [(2)　となりあう段の電流 $I_n$ と $I_(n + 1)$ の振幅と位相は、どのような関係にありますか。(1) の範囲の中と外に分けて求め、電流が先の段へどのように伝わるかを説明しなさい。$omega = 1.2 times 10^4$~rad/s と $omega = 2.5 times 10^4$~rad/s の場合も答えなさい。],
    [(3)　実際のはしごは、どこかで終わります。100段で終わるはしごの端のコンデンサーに、抵抗を並列につなぎます。振動数が低いとき、段の数によらず、入口のインピーダンスがこの抵抗と（$omega$ の1次まで）同じになるようにするには、抵抗を何 $Omega$ にすればよいですか。このとき、電源で起こしたゆっくりした電流の変化は、何秒で端に届きますか。また、限りなく長いはしごでは、抵抗がないのに、電源のした仕事はどこへ行くのかを説明しなさい。],
  )
]
