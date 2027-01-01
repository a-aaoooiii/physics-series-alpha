#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 向きの印（⊙：紙面の裏から表、⊗：表から裏）
#let odot(p, r: 0.1, col: c.green) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.1, col: c.green) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}

// 図1：軸の正の側から見た断面。ソレノイド（半径 a、電流は反時計回り）と管（半径 b、電流は時計回り）。
// 電場はどこでも時計回り（青の破線）。磁場は中で ⊙、すき間で ⊗。S は中で内向き、すき間で外向き（赤）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.25
  let b = 2.75
  circle((0, 0), radius: b, stroke: (paint: c.ink, thickness: 2.4pt))
  circle((0, 0), radius: a, stroke: (paint: c.orange, thickness: 2.0pt))
  // 電場（時計回り）
  for (rr, s0) in ((0.72, 70deg), (2.0, 62deg)) {
    arc((0, 0), start: s0, stop: s0 - 48deg, radius: rr, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    arc((0, 0), start: s0 + 180deg, stop: s0 + 132deg, radius: rr, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  }
  content((2.0 * calc.cos(38deg) + 0.1, 2.0 * calc.sin(38deg) + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
  // 磁場
  odot((0, 0), r: 0.11)
  odot((-0.5, 0.42), r: 0.11)
  odot((0.42, -0.62), r: 0.11)
  for th in (105deg, 165deg, 285deg, 345deg) {
    otimes((2.0 * calc.cos(th), 2.0 * calc.sin(th)), r: 0.11)
  }
  content((2.0 * calc.cos(105deg) - 0.14, 2.0 * calc.sin(105deg)), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  content((0.14, 0.02), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  // ポインティングベクトル
  for th in (135deg, 0deg, 268deg) {
    arr((calc.cos(th) * (a + 0.12), calc.sin(th) * (a + 0.12)), (calc.cos(th) * (a + 0.95), calc.sin(th) * (a + 0.95)), color: c.red, w: 1.1pt, s: 0.5)
  }
  for th in (180deg, 90deg, 322deg) {
    arr((calc.cos(th) * (a - 0.1), calc.sin(th) * (a - 0.1)), (calc.cos(th) * (a - 0.6), calc.sin(th) * (a - 0.6)), color: c.red, w: 1.1pt, s: 0.5)
  }
  content((a + 0.62, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.red)[$bold(S)$])
  content((-a + 0.36, -0.08), anchor: "north", lab(size: 8.5pt, fill: c.red)[$bold(S)$])
  // 電流の向き（円の外に添える）
  arc((0, 0), start: 205deg, stop: 232deg, radius: a + 0.17, anchor: "origin", stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content(((a + 0.32) * calc.cos(214deg), (a + 0.32) * calc.sin(214deg)), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[$I$])
  arc((0, 0), start: 40deg, stop: 22deg, radius: b + 0.2, anchor: "origin", stroke: (paint: c.ink, thickness: 1pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content(((b + 0.32) * calc.cos(31deg), (b + 0.32) * calc.sin(31deg)), anchor: "west", lab(size: 8.5pt)[管の電流（大きさ $abs(K)$）])
  content((b * calc.cos(222deg) - 0.1, b * calc.sin(222deg) - 0.1), anchor: "north-east", lab(size: 8.5pt)[管（半径 $b$）])
  line((a * calc.cos(305deg), a * calc.sin(305deg)), (3.1, -2.05), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.15, -2.05), anchor: "west", lab(size: 8.5pt)[ソレノイド（半径 $a$）])
})

#solution([1], level: "hatten", title: [磁場のない場所を、エネルギーはどう渡るか], aim: [電場と磁場が別々の電流からできている場所で、ポインティングベクトルを組み立て、エネルギーの出どころから行き先までを、もれなく数えること。], fuda: "21-2, 21-3, 21-4, 19-8", back: [第4節のポインティングベクトルと、閉じた面を通るエネルギーの出入り、第3節のファラデーの法則の積分の形、第19巻第8節の面電流密度とソレノイドの磁場])[
  #plan[
    管の電流は、管を「もう1つのソレノイド」にします。まず、2つのソレノイドの磁場を重ね合わせて、3つの場所の磁場を $K$ で書きます。次に、ファラデーの法則から電場を出し、$K = g E_phi$ に戻して $K$ を決めます。$K$ が時間によらないので、磁場が変わるのはソレノイドの中だけです。

    エネルギーの流れは $bold(E) times bold(B) \/ mu_0$ で求めます。すき間では、電場はソレノイドの変わる磁場から、磁場は管の電流から来ます。(3) は、巻き線のすぐ内側とすぐ外側でポインティングベクトルを比べると、仕事の分かれ方が読めます。
  ]
  #solve[
    #strong[(1)]　軸の向きを $z$ とし、$I$ の向きと右手の関係にとります。軸を囲む向きの単位ベクトルを $bold(e)_phi$、軸から離れる向きの単位ベクトルを $bold(e)_s$ と書きます。

    #strong[磁場]　長さあたりの電流が $n I$ の長いソレノイドの磁場は、中で $mu_0 n I$、外で0でした。管も、長さあたり $K$ の電流が軸を囲む長い筒なので、同じように、管の中に $mu_0 K$、管の外に0の磁場をつくります。電場が時間によらない（下で確かめます）ので、変位電流はなく、2つの電流の磁場をそのまま重ね合わせられます。
    $ B_z = mu_0 (n I + K) quad (s < a), quad B_z = mu_0 K quad (a < s < b), quad B_z = 0 quad (s > b) $

    #strong[電場]　$K$ は一定なので、時間とともに変わる磁場は、ソレノイドの中の $mu_0 n I$ の部分だけです。その変わる割合は $mu_0 n alpha$ です。軸を中心とする半径 $s$ の円で、ファラデーの法則を使います。左辺は $2 pi s E_phi$、右辺は、円を通る磁束の変わる割合に負の符号をつけたものです。$s < a$ では
    $ 2 pi s E_phi = -mu_0 n alpha times pi s^2 quad "より" quad E_phi = -(mu_0 n alpha s) / 2 $
    です。$s > a$ では、磁束が変わるのは面積 $pi a^2$ の部分だけなので
    $ 2 pi s E_phi = -mu_0 n alpha times pi a^2 quad "より" quad E_phi = -(mu_0 n alpha a^2) / (2 s) $
    です。2つめの式は、すき間でも管の外でも同じです。負の符号は、$I$ と逆向きに回ることを表します。どちらも時間によらないので、変位電流はたしかに0です。

    #strong[管の電流]　管は $s = b$ にあるので
    $ K = g E_phi (b) = -(g mu_0 n alpha a^2) / (2 b) $
    です。右辺は定数で、「管の電流が一定」とも合っています。管の電流は、$I$ と逆向きに流れます。

    #kotae[
      $K = -g mu_0 n alpha a^2 \/ (2 b)$（$I$ と逆向き）。
      - $s < a$：$E_phi = -mu_0 n alpha s \/ 2$、$B_z = mu_0 (n I + K)$
      - $a < s < b$：$E_phi = -mu_0 n alpha a^2 \/ (2 s)$、$B_z = mu_0 K$
      - $s > b$：$E_phi = -mu_0 n alpha a^2 \/ (2 s)$、$B_z = 0$
    ]

    #strong[(2)]　$bold(e)_phi times bold(e)_z = bold(e)_s$ なので、ポインティングベクトルは軸から離れる向きの成分だけをもち、$S_s = E_phi B_z \/ mu_0$ です。すき間では、$B_z = mu_0 K$ から
    $ S_s = E_phi (s) K = (-(mu_0 n alpha a^2) / (2 s)) K $
    です。$E_phi$ も $K$ も負なので、$S_s$ は正で、エネルギーは外へ向かいます（図1）。半径 $s$、長さ1の円筒の側面（面積 $2 pi s$）を通る量は
    $ 2 pi s S_s = -pi mu_0 n alpha a^2 K $
    です。$S_s$ の $1 \/ s$ と側面の面積の $s$ が打ち消し合い、すき間のどこで数えても同じです。

    管で出る熱を求めます。単位面積あたりの仕事率は、（面電流密度）×（電場）で $K E_phi (b)$ です。長さあたりの面積は $2 pi b$ なので
    $ 2 pi b K E_phi (b) = 2 pi b K times (-(mu_0 n alpha a^2) / (2 b)) = -pi mu_0 n alpha a^2 K $
    で、すき間を通ってくるエネルギーと等しくなります。(1) の $K$ を入れると、次の値です。
    $ -pi mu_0 n alpha a^2 K = (pi g (mu_0 n alpha a^2)^2) / (2 b) $

    #zu([1], fig1, [$z$ 軸の正の側から見た断面。電場（青の破線）は、どこでも $I$ と逆向きに回る。磁場（緑）は、中では手前向き、すき間では向こう向き。ポインティングベクトル（赤）は、巻き線から内側と外側の両方へ向かう。])

    エネルギーが流れるには、同じ場所に電場と磁場の両方が要ります。すき間の電場は、ソレノイドの中の変わる磁場のまわりにできたもので、管がなくてもあります。足りないのは磁場です。

    管を置くと、その電場が管に電流 $K$ を流し、この電流がすき間に磁場 $mu_0 K$ をつくります。ソレノイドの磁場は、すき間ではいまも0です。つまり、エネルギーを受けとる管が、自分の電流の磁場で、すき間に通り道を作っています。管の外では2つの電流の磁場がどちらも0なので、エネルギーは管で止まります。

    #kotae[長さあたり $-pi mu_0 n alpha a^2 K = pi g (mu_0 n alpha a^2)^2 \/ (2 b)$ で、$s$ によらず、管で出る熱に等しい。\ 通り道を作っているのは、管の電流がすき間につくる磁場 $mu_0 K$。]

    #strong[(3)]　巻き線の場所の電場は $E_phi (a) = -mu_0 n alpha a \/ 2$ で、電流と逆向きです。電場は、巻き線の電流に、単位面積あたり $n I E_phi (a)$（負）の仕事率で仕事をします。巻き線には抵抗がないので、電源は、これをちょうど打ち消すだけの仕事をして、電流を流し続けなければなりません。長さあたりの面積 $2 pi a$ をかけると、電源の仕事率 $P$ は次のとおりです。
    $ P = -2 pi a times n I E_phi (a) = pi a^2 mu_0 n^2 alpha I $

    次に、この仕事の行き先を、巻き線のすぐ内側とすぐ外側のポインティングベクトルから調べます。$E_phi$ は $s = a$ でつながっていて、磁場だけが違います。

    #strong[内側]　$S_s = E_phi (a) (n I + K)$ です。$E_phi (a) < 0$、$n I + K > 0$ なので負で、エネルギーは軸の側へ向かいます。その量は
    $ -2 pi a E_phi (a) (n I + K) = pi a^2 mu_0 n alpha (n I + K) $
    です。ソレノイドの中の、長さあたりの磁場のエネルギーは $U_"in" = pi a^2 B_z^2 \/ (2 mu_0)$ で、$B_z = mu_0 (n I + K)$ の変わる割合は $mu_0 n alpha$ なので
    $ (upright(d) U_"in") / (upright(d) t) = (pi a^2) / mu_0 B_z (upright(d) B_z) / (upright(d) t) = pi a^2 mu_0 n alpha (n I + K) $
    です。内側へ出た分は、すべて中の磁場のエネルギーになります（電場は時間によらないので、電場のエネルギーは変わりません）。

    #strong[外側]　$S_s = E_phi (a) K$ で、正です。その量は $2 pi a E_phi (a) K = -pi a^2 mu_0 n alpha K$ で、(2) で求めた、管の熱と同じです。すき間の磁場 $mu_0 K$ は一定なので、すき間にはたまりません。

    2つを足すと
    $ pi a^2 mu_0 n alpha (n I + K) - pi a^2 mu_0 n alpha K = pi a^2 mu_0 n^2 alpha I = P $
    で、電源の仕事率とちょうど同じです。

    #kotae[$P = pi a^2 mu_0 n^2 alpha I$。\ 内側へ $pi a^2 mu_0 n alpha (n I + K)$ が出て、中の磁場のエネルギーになる。\ 外側へ $-pi a^2 mu_0 n alpha K$ が出て、管の熱になる。]
  ]
  #verify(
    unit: [$mu_0 n alpha$ は磁場の変わる割合で T/s です。$mu_0 n alpha a^2 \/ b$ は $"T·m/s" = "V/m"$ なので、$g$（S）をかけた $K$ は A/m です。$mu_0 n alpha a^2 K$ は $("T·m"^2"/s") times ("A/m") = "V·A/m" = "W/m"$ で、長さあたりの仕事率になっています。],
    limit: [$g -> 0$（電流の流れない管）とすると、$K -> 0$ で、すき間の磁場もエネルギーの流れも熱も0になり、管のないソレノイドに戻ります。そのとき、電源の仕事はすべて中の磁場のエネルギーになります。],
    number: [半径 $a = 2.0$~cm と $b = 4.0$~cm、巻き数 $n = 1.0 times 10^3$~/m、電流の増え方 $alpha = 1.0 times 10^3$~A/s、管の $g = 6.0 times 10^4$~S とします（$mu_0 = 1.257 times 10^(-6) space "N/A"^2$）。管を1周する起電力の大きさは $1.6 times 10^(-3)$~V、$abs(K) = 3.8 times 10^2$~A/m、すき間の磁場は $4.7 times 10^(-4)$~T です。熱は、管の 1 m あたり、（1周の起電力）×（$abs(K)$）$= 0.60$~W で、(2) の式の値と一致します。],
  )
  #pitfall[
    - 「長いソレノイドの外の磁場は0」を、管を置いたあとも使う誤り：すき間で $bold(S) = bold(0)$ となり、上の数値の管は 0.60 W/m の熱を出しているのに、届くエネルギーが0になります。(2) の2つの量が合わないことで気づけます。
    - 管の場所の電場を、半径 $b$ の円の全体で磁場が変わるとして $E_phi = -mu_0 n alpha b \/ 2$ とする誤り：$K$ が $b^2 \/ a^2$ 倍（上の数値では4倍の $1.5 times 10^3$~A/m）になります。すき間の電場も $s$ に比例することになり、$2 pi s S_s$ が $s$ によって変わってしまうことで気づけます。
    - (3) で、中の磁場を $mu_0 n I$ のまま（$K$ を忘れて）計算する誤り：磁場のエネルギーの増える割合だけで、電源の仕事率 $pi a^2 mu_0 n^2 alpha I$ を使いきります。管の熱を足すと、出ていく量が仕事率をこえることで気づけます。
  ]
  #further[
    $S_s = g E_phi (b) E_phi (s)$ と書くと、2つの電場はいつも同じ符号なので、電流を減らすとき（$alpha < 0$）も、エネルギーは外向きに流れて管を温めます。変圧器で、2次コイルに電流が流れているときだけエネルギーが渡るのも、同じしくみです。また、管の電流が一定になるまでの時間の目安は $mu_0 g b \/ 2$ で、上の数値では $1.5 times 10^(-3)$~s です。
  ]
]
