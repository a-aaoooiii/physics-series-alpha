#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：1~次元の帯 E = ε0 − (W/2) cos ka（青）と、帯の底（k = 0）・上の端（k = ±π/a）で接する放物線（橙の破線）。
// 単位は横 ka/π、縦 (E − ε0)/(W/2)。底では −1 + (πt)²/2（m* > 0）、上の端では 1 − (π(t ∓ 1))²/2（m* < 0）。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.9
  let x0 = -1.2 * sx
  line((x0, -1.3 * sy), (1.25 * sx, -1.3 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((1.25 * sx + 0.06, -1.3 * sy), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k$])
  line((x0, -1.3 * sy), (x0, 1.45 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((x0, 1.45 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$E$])
  for (t, s) in ((-1, [$-pi slash a$]), (0, [$0$]), (1, [$pi slash a$])) {
    line((t * sx, -1.3 * sy - 0.05), (t * sx, -1.3 * sy + 0.05), stroke: 0.5pt + c.sub)
    content((t * sx, -1.3 * sy - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  let dsh = (paint: c.orange, thickness: 0.8pt, dash: "dashed")
  curve(t => (t * sx, -calc.cos(calc.pi * t) * sy), -1, 1, n: 120, stroke: 1.1pt + c.blue)
  curve(t => (t * sx, (-1 + calc.pow(calc.pi * t, 2) / 2) * sy), -0.6, 0.6, n: 60, stroke: dsh)
  curve(t => (t * sx, (1 - calc.pow(calc.pi * (t - 1), 2) / 2) * sy), 0.48, 1, n: 40, stroke: dsh)
  curve(t => (t * sx, (1 - calc.pow(calc.pi * (t + 1), 2) / 2) * sy), -1, -0.48, n: 40, stroke: dsh)
  content((0.27 * sx, -0.98 * sy), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$m^* > 0$])
  content((1.0 * sx, 1.08 * sy), anchor: "south", lab(size: 7.5pt, fill: c.orange)[$m^* < 0$])
  for x in (-1, 1) { line((x * sx, -1.3 * sy), (x * sx, 1.05 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
})

// 図7.2：ほとんど埋まった帯の上の端（E = −ck²、青）。電子の入った状態（青の点）のうち、k_e = 2 の状態だけが空いている（白い丸）。
// 力 F（> 0）で、すべての状態の波数が同じだけ右へずれるので、空いた状態も右へ動く（灰の破線の丸と矢印）。横は波数（任意の単位）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 0.16
  let E = k => -calc.pow(k, 2)
  curve(t => (t * sx, E(t) * sy), -4.6, 4.6, n: 120, stroke: 1.0pt + c.blue)
  // それぞれの状態の波数が、少しあとに 0.5 だけ右へずれるようすを、短い矢印で示す
  for k in range(-4, 5) {
    let col = if k == 2 { c.blue } else { c.sub }
    let yy = E(k) * sy + (if k <= 0 { 0.2 } else { -0.2 })
    arr((k * sx - 0.08, yy), ((k + 0.5) * sx, yy), color: col, w: 0.5pt, s: 0.3)
  }
  for k in range(-4, 5) {
    if k == 2 {
      circle((k * sx, E(k) * sy), radius: 0.09, fill: white, stroke: 0.8pt + c.blue)
    } else {
      circle((k * sx, E(k) * sy), radius: 0.09, fill: c.blue, stroke: none)
    }
  }
  content((2 * sx + 0.15, E(2) * sy + 0.22), anchor: "west", lab(size: 8pt, fill: c.blue)[空いた状態$k_e$])
  arr((-1.6, 0.75), (-0.6, 0.75), color: c.red, w: 0.8pt, s: 0.5)
  content((-1.65, 0.75), anchor: "east", lab(size: 7.5pt, fill: c.red)[力$F$])
  content((0, 0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[すべての$k$が右へずれる])
  line((-4.8 * sx, 0.45), (4.8 * sx, 0.45), stroke: 0.4pt + c.sub)
  content((4.8 * sx + 0.06, 0.45), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$k$])
})

#opener(no: 7, title: [有効質量と正孔], subtitle: [帯の端の電子は質量をかえた粒子、空いた状態は正の電荷の粒子])

#goals(time: [80〜100分],
  [帯の底の近くを$E approx E_0 + ℏ^2 (k - k_0)^2 slash (2 m^*)$と展開して#strong[有効質量]を定義し、準古典的な運動方程式から、電子が$m^* upright(d) v slash upright(d) t = F$で動くことを導ける],
  [帯の上の端では有効質量が負になることと、ほとんど埋まった帯の空いた状態（#strong[正孔]）が、電荷$+e$と正の有効質量をもつ粒子のように動くことを説明できる],
  [強束縛近似やほとんど自由な電子の近似の帯から有効質量を求め、電子比熱の係数$gamma$が有効質量に比例することを使って、測定とくらべられる],
)

#prereq[#box[第45巻]#sym.wj;#box[第4・5節]（縮退フェルミ気体、電子比熱）、#box[第52巻]#sym.wj;#box[第6節]（準粒子）、#box[第53巻]#sym.wj;#box[第3〜6節]（すき間の近くの帯、強束縛近似、価電子帯、準古典的な運動方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第6節]で、結晶の中の電子の速度は帯の傾きで決まり、力は波数を変えることを見ました。けれども、帯の形$E(bold(k))$をそのまま使って運動を調べるのは手間がかかります。

半導体の電子のように、帯の底や上の端の近くだけを使う場合には、帯を放物線で近似すると、電子は「質量の値がちがう自由な粒子」のように扱えます。

#box[第3節]と#box[第4節]で予告した、その質量を定義します。さらに、ほとんど埋まった帯では、たくさんの電子の運動を、空いた1~つの状態の運動として扱えることを示します。

#recall(src: [#box[第45巻]#sym.wj;#box[第4・5節]、#box[第52巻]#sym.wj;#box[第6節]、#box[第53巻]#sym.wj;#box[第3〜6節]])[
  - 電子比熱（#box[第45巻]#sym.wj;#box[第4・5節]）：低温の金属の電子の熱容量は$C = gamma T$で、係数は$gamma = (pi^2 slash 3) g(epsilon_"F") k_"B"^2$です。$g(epsilon_"F")$はフェルミエネルギーでの状態密度で、$N$~個（数密度$n$）の自由な電子では$epsilon_"F" prop n^(2 slash 3) slash m$、$g(epsilon_"F") = 3 N slash (2 epsilon_"F")$です。銅の$gamma$は、自由な電子の値が$5.0 times 10^(-4)$~#box[J/(mol·K²)]、測った値が$6.95 times 10^(-4)$~#box[J/(mol·K²)]でした。
  - 準粒子（#box[第52巻]#sym.wj;#box[第6節]）：たくさんの粒子が結びついた系の集団の運動を量子化して現れ、決まったエネルギーと、運動量のようにふるまう量をもって、粒子のようにふるまうものを準粒子と呼びました。フォノンがその例です。
  - すき間の近くの帯（#box[第3節]）：境目から$Delta$離れた2~本の帯は、$epsilon_Delta = ℏ^2 Delta^2 slash (2 m)$として
    $ E_plus.minus approx E_1 plus.minus abs(V_G) + epsilon_Delta (1 plus.minus (2 E_1) / abs(V_G)) $
    でした（$E_1$は境目の自由な電子のエネルギー、すき間は$2 abs(V_G)$）。
  - 強束縛近似と価電子帯（#box[第4・5節]）：1~次元の帯は$E(k) = epsilon_0 - (W slash 2) cos k a$（幅$W = 4 t$）です。ちょうど埋まったいちばん上の帯を価電子帯と呼びました。
  - 準古典的な運動方程式（#box[第6節]）：$bold(v) = (1 slash ℏ) nabla_(bold(k)) E$、$ℏ upright(d) bold(k) slash upright(d) t = -e (bold(E) + bold(v) times bold(B))$です。
]

#part[有効質量]

#step(1, [帯の底を放物線で近似する])[
  1~次元の帯が$k = k_0$で最小$E_0$をもつとします。そのまわりでテイラー展開すると、1#sym.wj;次の項は0なので
  $ E(k) approx E_0 + 1 / 2 ((upright(d)^2 E) / (upright(d) k^2))_(k_0) (k - k_0)^2 $
  です。これを自由な電子（質量$m = m_e$）の$ℏ^2 k^2 slash (2 m)$とくらべ、$m$のかわりに
  $ 1 / m^* = 1 / ℏ^2 (upright(d)^2 E) / (upright(d) k^2) $
  とおくと、$E(k) approx E_0 + ℏ^2 (k - k_0)^2 slash (2 m^*)$と、自由な電子と同じ形になります。
]

#step(2, [ニュートンの法則の形になる])[
  #box[第6節]の式から、速度は$v = (1 slash ℏ) upright(d) E slash upright(d) k = ℏ (k - k_0) slash m^*$です。これを時間で微分し、外からの力$F$の式$ℏ upright(d) k slash upright(d) t = F$（#box[第6節]）を使うと
  $ (upright(d) v) / (upright(d) t) = ℏ / m^* (upright(d) k) / (upright(d) t) = F / m^*, quad m^* (upright(d) v) / (upright(d) t) = F $
  です。帯の底の近くの電子は、格子の周期的な力をすべて$m^*$に押しこめて、外からの力$F$だけを受ける質量$m^*$の粒子のように動きます。
]

#definition(title: [定義　有効質量])[
  帯の極小や極大の近くで
  $ 1 / m^* = 1 / ℏ^2 (upright(d)^2 E) / (upright(d) k^2) $
  で決まる$m^*$を、#strong[有効質量]（effective mass）と呼びます。3~次元では
  $ (1 / m^*)_(i j) = 1 / ℏ^2 (partial^2 E) / (partial k_i partial k_j) $
  という行列になり、向きによって値がちがうことがあります。
]

#step(3, [強束縛近似の帯の有効質量])[
  $E(k) = epsilon_0 - (W slash 2) cos k a$では$upright(d)^2 E slash upright(d) k^2 = (W a^2 slash 2) cos k a$です。帯の底$k = 0$では
  $ m^* = (2 ℏ^2) / (W a^2) $
  で、帯が細いほど重くなります。帯の上の端$k = plus.minus pi slash a$では$cos k a = -1$なので、$m^* = -2 ℏ^2 slash (W a^2)$と負になります（図7.1）。

  負の有効質量の電子は、力と逆向きに加速されます。#box[第6節]のブロッホ振動で、電子が帯の上半分で押し戻されたのは、このためです。
]

#zu("7.1", fig71, [1~次元の帯（青）と、帯の底と上の端で接する放物線（橙の破線）。底の放物線は上に開き（$m^* > 0$）、上の端の放物線は下に開く（$m^* < 0$）。])

#step(4, [すき間の近くの有効質量])[
  #box[第3節]の、境目のすき間の近くの2~本の帯は、$epsilon_Delta = ℏ^2 Delta^2 slash (2 m)$の係数が$1 plus.minus 2 E_1 slash abs(V_G)$なので、有効質量は
  $ m^* / m = 1 / (1 plus.minus 2 E_1 slash abs(V_G)) approx plus.minus abs(V_G) / (2 E_1) $
  です（近似は$abs(V_G) << E_1$のとき）。すき間の上の帯は正の、下の帯は負の、どちらも小さな有効質量をもち、#strong[すき間が小さいほど有効質量は小さく]なります。

  すき間が0.17~eVと小さいアンチモン化インジウム（InSb）では、伝導帯の底の電子の有効質量は約$0.014 m_e$です。
]

#example("read-8",split:false,title: [帯の幅と有効質量、銅の電子比熱])[
  #strong[帯の幅から]　$W = 2.0$~eV、$a = 0.30$~nmの1~次元の帯では、底の有効質量は
  $ m^* = (2 ℏ^2) / (W a^2) = (2 times (1.055 times 10^(-34))^2) / (2.0 times 1.602 times 10^(-19) times (0.30 times 10^(-9))^2) "kg" med approx 7.7 times 10^(-31) "kg" med approx 0.85 m_e $
  です。上の端では$-0.85 m_e$です。

  #strong[電子比熱から]　有効質量$m^*$の放物線の帯では、同じ数密度で$epsilon_"F" prop 1 slash m^*$、状態密度$g(epsilon_"F") = 3 N slash (2 epsilon_"F") prop m^*$なので、$gamma prop m^*$です。銅では、測った$gamma$が自由な電子の値の$6.95 slash 5.0 approx 1.4$~倍なので、フェルミ面の電子の有効質量は約$1.4 m_e$です。この値には、帯の形のほか、電子と原子の振動の相互作用の効果も入っています。
]

#part[正孔]

#step(5, [ほとんど埋まった帯])[
  価電子帯から電子が1~つだけ抜け、波数$k_e$の状態が空いているとします。ちょうど埋まった帯では、$k$と$-k$が組になって電流（#box[第5節]）も結晶運動量の和も0なので、空いた状態がある帯の電流は、「波数$k_e$の電子がもし入っていたら運ぶ電流」の符号をかえたものです。

  その電子の電流は$-e v(k_e)$なので、帯全体の電流は
  $ j = 0 - (-e v(k_e)) = +e v(k_e) $
  で、電荷$+e$の粒子が速度$v(k_e)$で動くのと同じです。同じく、帯全体の結晶運動量は$-ℏ k_e$です。
]

#step(6, [空いた状態の運動])[
  力$F = -e E$がはたらくと、帯のすべての電子の波数が$ℏ upright(d) k slash upright(d) t = -e E$で同じだけずれるので、空いた状態の波数$k_e$も同じ式で動きます（図7.2）。

  空いた状態はふつう帯の上の端の近くにあり、そこでは電子の有効質量$m^*$が負です。速さの変わり方は
  $ (upright(d) v(k_e)) / (upright(d) t) = (-e E) / m^* = (+e E) / abs(m^*) $
  で、電荷$+e$、正の質量$m_h = -m^* = abs(m^*)$の粒子の運動方程式と同じです。磁場の力についても、#h(1.2pt)$-e bold(v) times bold(B)$を同じように書きかえて、電荷$+e$の粒子の形になります。
]

#zu("7.2", fig72, [ほとんど埋まった帯の上の端。電子の入った状態（青の点）のうち、1~つだけが空いている（白い丸）。力$F$ですべての状態の波数が同じだけずれる（矢印）ので、空いた状態も同じ向きに動く。])

#definition(title: [定義　正孔])[
  ほとんど埋まった帯の空いた状態を、電荷$+e$、有効質量$m_h = -m^*$（帯の上の端の電子の有効質量$m^*$の符号をかえたもの）をもつ粒子とみなしたものを、#strong[正孔]（hole）と呼びます。

  正孔の結晶運動量は$ℏ k_h = -ℏ k_e$（正孔の波数$k_h = -k_e$）、エネルギーは、空いた状態が帯の上の端から下にあるほど高くなります。

  正孔は、帯を埋めるたくさんの電子の運動を、1~つの空いた状態の運動として書きなおしたもので、決まったエネルギーと結晶運動量をもって粒子のようにふるまいます。

  集団の振動を量子化して現れるフォノンとは成り立ちがちがいますが、この点で準粒子の仲間とみなします。
]

#readeq[
  - #strong[有効質量は帯の曲がり方]：帯が強く曲がるほど（帯が広いほど、すき間が小さいほど）有効質量は小さくなります。
  - #strong[正孔のエネルギー]：上の端から深い状態の電子を取り去るほど、多くのエネルギーが要ります。正孔のエネルギーは下向きに増え、正の質量の粒子と同じ形$ℏ^2 k_h^2 slash (2 m_h)$になります（確認問題7.2）。
  - #strong[2~種類の運び手]：半導体では、伝導帯の底の電子（電荷$-e$）と、価電子帯の上の正孔（電荷$+e$）の両方が電流を運びます（#box[第8節]）。弱磁場のドルーデ模型では、ホール係数の符号は$p mu_h^2 - n mu_e^2$の符号です。$p,n$は正孔と電子の数密度、$mu_h,mu_e$はそれぞれの移動度です（#box[第10節]）。
]

#stuck[
  #qa(
    [正孔は、本当にある粒子なのですか。],
    [正孔は、電子の集まりの運動を、空いた1~つの状態の運動として書きなおしたもので、準粒子の仲間です。けれども、その電荷$+e$と有効質量は、測ることのできる量です。ホール効果の電圧の向き（#box[第10節]）や、磁場の中で円運動する向きと振動数は、正の電荷の粒子と同じになり、測定で確かめられます。],
  )
]

#misread[
  「電子と正孔は、同じ大きさの有効質量をもつ」というのは誤りです。電子の有効質量は伝導帯の底の曲がり方で、正孔の有効質量は価電子帯の上の端の曲がり方で決まり、ふつうはちがいます。

  ヒ化ガリウムでは、伝導帯の底の電子は約$0.067 m_e$、価電子帯の上の正孔は約$0.5 m_e$です。
]

#summary[有効質量$1 slash m^* = (1 slash ℏ^2) upright(d)^2 E slash upright(d) k^2$を使うと、$m^* upright(d) v slash upright(d) t = F$です。\ ほとんど埋まった帯の空いた状態は、電荷$+e$、正の質量の正孔として動きます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  有効質量を求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$E(k) = epsilon_0 - (W slash 2) cos k a$の帯で、$v = (1 slash ℏ) upright(d) E slash upright(d) k$と$ℏ upright(d) k slash upright(d) t = F$から$upright(d) v slash upright(d) t = F slash m^*$を導き、$1 slash m^*$を$k$の関数として求めなさい。$m^*$が無限大になる波数と、そこで有効質量の考えが使えない理由を答えなさい。],
    [(2)　$W = 1.0$~eV、$a = 0.40$~nmの帯の底の有効質量を、$m_e$の何倍か求めなさい。],
    [(3)　#box[第3節]の近似で$abs(V_G) = 0.20 E_1$のとき、すき間の上と下の帯の$m^* slash m$を求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  正孔を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ちょうど埋まった帯から波数$k_e$の電子を取り去ると、帯全体の結晶運動量が$-ℏ k_e$になることを、$sum ℏ k = 0$から示しなさい。],
    [(2)　価電子帯の上の端の電子の有効質量が$-0.85 m_e$のとき、電場$1.0 times 10^3$~#box[V/m]の中の正孔の加速度の大きさと向きを求めなさい。],
    [(3)　価電子帯の上の端を$E(k) = E_v - ℏ^2 k^2 slash (2 m_h)$とします。波数$k_e$の電子を取り去るのに要るエネルギーが、上の端の電子を取り去るときより$ℏ^2 k_e^2 slash (2 m_h)$多いことを示し、正孔のエネルギーが下向きに増えることを説明しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  有効質量と状態密度を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　有効質量$m^*$の放物線の帯で、数密度$n$を決めたとき、$g(epsilon_"F")$が$m^*$に比例することを示しなさい。],
    [(2)　#box[第45巻]#sym.wj;#box[第5節]の確認問題5.2のナトリウムの電子比熱の係数（自由な電子の値$1.09$~#box[mJ/(mol·K²)]、測った値$1.38$~#box[mJ/(mol·K²)]）を、有効質量で読みなおしなさい。],
    [(3)　ケイ素の伝導帯の底は、$m_l = 0.98 m_e$、$m_t = 0.19 m_e$として
    $ E = ℏ^2 / 2 (k_x^2 / m_l + (k_y^2 + k_z^2) / m_t) $
    の形の谷が6~つあります。状態密度が、質量$(m_l m_t^2)^(1 slash 3)$の放物線の帯6~つ分と同じになることを示し、状態密度で測った有効質量$6^(2 slash 3) (m_l m_t^2)^(1 slash 3)$を求めなさい。],
  )
]

#deepdive[
  有効質量は、磁場の中で電子が回る角振動数$omega_c = e B slash m^*$に電磁波を共鳴させて、直接測れます（サイクロトロン共鳴。1953~年にゲルマニウムで観測されました）。

  回る向きから、運び手が電子か正孔かもわかります。満ちた帯の空いた状態を正の電荷の粒子とみなす考えは、ディラックが負のエネルギーの電子の海の穴として陽電子を考えたのと同じ形です（#box[第50巻]#sym.wj;#box[第7節]「反粒子」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([有効質量を定義し、$m^* upright(d) v slash upright(d) t = F$を導ける], [ステップ1・2、定義（有効質量）、確認問題7.1(1)]),
  ([負の有効質量と、正孔の電荷と質量を説明できる], [ステップ3・5・6、図7.1・7.2、定義（正孔）、式を読む、手が止まりやすいところ、よくある誤解、確認問題7.2]),
  ([帯から有効質量を求め、電子比熱とくらべられる], [ステップ3・4、#study-ref("read-8")[解説例「帯の幅と有効質量、銅の電子比熱」]、確認問題7.1(2)(3)・7.3]),
)

#nextsec([第8節　半導体])[
  伝導帯の電子と価電子帯の正孔の数を、フェルミ分布から求めます。不純物を加えると電子や正孔の数が大きく変わり、半導体の性質を自由に調節できることを見ます。
]
]
