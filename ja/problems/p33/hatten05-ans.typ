#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 液体の占める割合 1/2 − ε/(4√|τ|)、右 3本の管（|τ| = 0.010 での液面と、動く向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 400
  let sy = 3.2
  let X(t) = (t + 0.0112) * sx
  let phi(e, t) = 0.5 - e / (4 * calc.sqrt(-t))
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.12, 0), (X(0) + 0.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(0) + 0.81, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$tau$])
  content((-0.35, sy + 0.5), anchor: "south-west", lab(size: 8pt, fill: c.sub)[液体の占める割合])
  line((0, sy), (X(0), sy), stroke: dot)
  line((X(0), 0), (X(0), sy), stroke: dot)
  line((X(-0.0025), 0), (X(-0.0025), sy), stroke: dot)
  for (t, tx) in ((-0.01, [$-0.010$]), (-0.0025, [$-0.0025$]), (0, [$0$])) {
    line((X(t), -0.06), (X(t), 0.06), stroke: st)
    content((X(t), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (y, tx) in ((0, [$0$]), (0.5, [$1 \/ 2$]), (1, [$1$])) {
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  let cs = (paint: c.blue, thickness: 1.4pt)
  curve(t => (X(t), phi(-0.1, t) * sy), -0.01, -0.0025, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (X(t), phi(0.1, t) * sy), -0.01, -0.0025, stroke: (paint: c.red, thickness: 1.4pt))
  line((X(-0.01), 0.5 * sy), (X(0), 0.5 * sy), stroke: (paint: c.ink, thickness: 1.4pt))
  circle((X(-0.0025), sy), radius: 0.07, fill: c.blue, stroke: none)
  circle((X(-0.0025), 0), radius: 0.07, fill: c.red, stroke: none)
  circle((X(0), 0.5 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((X(-0.0074), 0.91 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[$epsilon = -0.10$])
  content((X(-0.0074), 0.57 * sy), anchor: "center", lab(size: 8pt)[$epsilon = 0$])
  content((X(-0.0074), 0.09 * sy), anchor: "center", lab(size: 8pt, fill: c.red)[$epsilon = +0.10$])
  // 管
  let tube(x, f, dir, col, name, note) = {
    let w = 0.62
    rect((x, 0), (x + w, f * sy), fill: c.blue-l, stroke: none)
    line((x, f * sy), (x + w, f * sy), stroke: (paint: c.blue, thickness: 1.1pt))
    rect((x, 0), (x + w, sy), stroke: (paint: c.sub, thickness: 1pt), radius: 0.08)
    if dir != 0 { arr((x + w / 2, f * sy), (x + w / 2, f * sy + dir * 0.62), color: c.orange, w: 1.3pt) }
    content((x + w / 2, -0.14), anchor: "north", lab(size: 8pt, fill: col, name))
    content((x + w / 2, sy + 0.1), anchor: "south", lab(size: 8pt, note))
  }
  tube(6.6, 0.75, 1, c.blue, [$-0.10$], [天井へ])
  tube(8.0, 0.5, 0, c.ink, [$0$], [動かない])
  tube(9.4, 0.25, -1, c.red, [$+0.10$], [底へ])
  content((6.45, -0.14), anchor: "north-east", lab(size: 8pt)[$epsilon =$])
})

#solution([5], level: "hatten", title: [封じた管を、臨界点まで温める], aim: [2つの相の割合を、物質量と体積の保存から決めること。体積一定で温めるときの熱を、相の割合と中身の変化まで含めて数えること。], fuda: "33-3, 33-6, 33-7, 33-8", back: [第6節の相平衡（液体と気体の割合）、第3節のエネルギーの式、第7節のクラウジウス-クラペイロンの式、第8節のファン・デル・ワールス気体の臨界点])[
  #plan[
    管の体積と物質量は変わりません。温度を決めると、液体と気体の 1 mol あたりの体積が決まるので、2つの割合が決まります。

    (2) では、内部エネルギーを $T$ と $v$ の式にし、2つの相で足し合わせてから、温度で微分します。$1 \/ v$ の平均が要るので、$omega$ の2次まで残します。1次の項は、体積の保存から0になるからです。(3) では、$T_"c"$ の上と下のグラフの傾きを比べます。
  ]
  #solve[
    #strong[(1)]　#strong[割合を求める]　液体の物質量の割合を $x$ とします。管の体積は、液体の分と気体の分の和です。
    $ v_"c" (1 + epsilon) = x v_"c" (1 + omega_"液") + (1 - x) v_"c" (1 + omega_"気") $
    両辺を $v_"c"$ で割って1を引くと、$epsilon = x omega_"液" + (1 - x) omega_"気"$ です。$omega_"液" = -2 sqrt(abs(tau))$、$omega_"気" = 2 sqrt(abs(tau))$ を入れます。
    $ epsilon = 2 sqrt(abs(tau)) (1 - 2 x), quad "つまり" quad x = 1 / 2 - epsilon / (4 sqrt(abs(tau))) $
    液体が占める#strong[体積]の割合は $x (1 + omega_"液") \/ (1 + epsilon)$ で、いちばん低い次数では $x$ と同じです（近似しないで求めても、$epsilon = 0$、$abs(tau) = 0.010$ では 0.49 です）。

    #strong[3本の管]　$abs(tau) = 0.010$ では $sqrt(abs(tau)) = 0.10$ なので、割合は $1 \/ 2 - 2.5 epsilon$ です。$epsilon = -0.10$、$0$、$+0.10$ の順に、0.75、0.50、0.25 です。温めると $abs(tau)$ が小さくなり、2つ目の項が大きくなります（図1）。

    #zu([1], fig1, [左：温めたときの、液体の占める割合。右：$tau = -0.010$ での3本の管の液面と、温めたときに動く向き。])

    - $epsilon = 0$：液面は真ん中のまま動きません。$T_"c"$ に着くと、液体と気体の体積の差 $4 sqrt(abs(tau))$ が0になり、2つの相の区別がなくなって、液面は#strong[真ん中で]消えます。
    - $epsilon = -0.10$（物質を多めに封じた管）：液面は上がり、割合が1になると、#strong[天井に着いて]消えます。管は液体だけになります。
    - $epsilon = +0.10$（少なめに封じた管）：液面は下がり、割合が0になると、#strong[底に着いて]消えます。管は気体だけになります。

    あとの2つで液面が消えるのは、$abs(epsilon) \/ (4 sqrt(abs(tau))) = 1 \/ 2$ のときです。
    $ sqrt(abs(tau)) = abs(epsilon) / 2 = 0.050, quad abs(tau) = 0.0025 $
    二酸化炭素なら、$T_"c"$ より $304 times 0.0025 = 0.76$~K 低い温度です。このとき、2つの相の体積にはまだ差があります。区別がなくなって消えるのは、$epsilon = 0$ の管だけです。

    #kotae[割合は $1 \/ 2 - epsilon \/ (4 sqrt(abs(tau)))$（図1）。$epsilon = 0$ は、液面が真ん中のまま、$T_"c"$ で区別がなくなって消える。$epsilon = -0.10$ は天井に、$+0.10$ は底に着いて消え、どちらも $T_"c"$ より 0.76 K 低い。]

    #strong[(2)]　#strong[内部エネルギー]　1 mol あたりの内部エネルギー $u(T, v)$ を求めます。温度一定で体積を変えたときの変化は、状態方程式から決まります。
    $ ((partial u) / (partial v))_T = T ((partial P) / (partial T))_v - P = (R T) / (v - b) - ((R T) / (v - b) - a / v^2) = a / v^2 $
    $v$ で積分します。体積を決めたときの熱容量が一定の $c$ なので、$u = c T - a \/ v + "定数"$ です。

    2つの相が共存する管では、液体の分と気体の分を、物質量の割合で足します。どちらも温度は同じなので、平均が要るのは $1 \/ v$ だけです。平均を $overline(1 \/ v)$ のように上線で書きます。
    $ overline(u) = c T - a overline(1 \/ v) + "定数", quad overline(1 \/ v) = x / v_"液" + (1 - x) / v_"気" $

    #strong[$1 \/ v$ の平均]　$v = v_"c" (1 + omega)$ なので、$omega$ の2次まで展開します。
    $ 1 / v = 1 / (v_"c" (1 + omega)) approx 1 / v_"c" (1 - omega + omega^2) $
    $omega$ の平均は、(1) の体積の保存から $epsilon = 0$ です。$omega^2$ は、液体でも気体でも $4 abs(tau)$ です。
    $ overline(1 \/ v) approx (1 + 4 abs(tau)) / v_"c" $

    #strong[温度で微分する]　$abs(tau) = 1 - T \/ T_"c"$ なので、$dif abs(tau) \/ upright(d) T = -1 \/ T_"c"$ です。$T_"c"$ のすぐ下の、1 mol あたりの定積熱容量は次のとおりです。
    $ (dif overline(u)) / (dif T) = c - a / v_"c" dot 4 dot (-1 / T_"c") = c + (4 a) / (v_"c" T_"c") $
    $T_"c"$ のすぐ上では、相は1つで、$v = v_"c"$ のままなので、定積熱容量は $c$ です。差に、臨界点の値を入れます。
    $ (4 a) / (v_"c" T_"c") = (4 a) / (3 b) dot (27 R b) / (8 a) = 9 / 2 R approx 37 "J/(mol·K)" $

    #kotae[$T_"c"$ のすぐ下のほうが $9 R \/ 2 approx 37$~J/(mol·K) だけ大きい（下は $c + 9 R \/ 2$、上は $c$）。]

    #strong[(3)]　#strong[圧力のグラフ]　$T_"c"$ より下では、圧力は共存する圧力 $P^* = P_"c" (1 + 4 tau)$ です。$tau$ は $T$ が $T_"c"$ だけ変わると1変わるので、グラフの傾きは $4 P_"c" \/ T_"c"$ です。$T_"c"$ より上では1つの相で、体積は $v_"c" = 3 b$ のままなので、状態方程式に入れます。
    $ P = (R T) / (2 b) - a / (9 b^2) $
    こちらの傾きは $R \/ (2 b)$ です。2つを比べます。
    $ (4 P_"c") / T_"c" = 4 dot a / (27 b^2) dot (27 R b) / (8 a) = R / (2 b) $
    傾きは同じで、$T_"c"$ での値はどちらも $P_"c"$ です。グラフは1本のまっすぐな線のように続き、折れ目はありません。

    #strong[蒸発熱]　クラウジウス-クラペイロンの式 $dif P^* \/ upright(d) T = L \/ (T Delta v)$ を $L$ について解きます。体積の差は $Delta v = v_"c" (omega_"気" - omega_"液") = 4 v_"c" sqrt(abs(tau))$ です。いちばん低い次数では、かかっている $T$ を $T_"c"$ としてかまいません。
    $ L approx T_"c" dot 4 v_"c" sqrt(abs(tau)) dot (4 P_"c") / T_"c" = 16 P_"c" v_"c" sqrt(abs(tau)) = 6 R T_"c" sqrt(abs(tau)) $
    最後の等号では、$P_"c" v_"c" = a \/ (9 b) = (3 \/ 8) R T_"c"$ を使いました。$T_"c"$ に近づくと、$L$ は $sqrt(abs(tau))$ に比例して0に近づきます。二酸化炭素の1%下では $sqrt(abs(tau)) = 0.10$ です。
    $ L approx 6 times 8.314 times 304 times 0.10 "J/mol" approx 1.5 times 10^3 "J/mol" $

    #strong[姿を変えたのか]　そうみるのは、言いすぎです。理由は2つあります。

    1つ目。$L$ は $T_"c"$ でいきなりなくなるのではなく、近づくにつれて0になります。$T_"c"$ をまたぐ瞬間に、一度に入る熱はありません。もし、残っていた熱がそこで姿を変えるなら、内部エネルギーがとぶはずですが、$overline(u)$ は $T_"c"$ でつながっています。

    2つ目。熱容量のとびがもたらす熱の量も、$L$ とは違います。共存している管を、$T_"c"$ より $abs(tau)$ だけ低い温度から $T_"c"$ まで温めるのに、相が1つのときより余分に要る熱は、$(9 \/ 2) R T_"c" abs(tau)$ です。二酸化炭素の1%下からなら約 $1.1 times 10^2$~J/mol で、$L$ の10分の1もありません。$abs(tau)$ への比例のしかたも違います。

    $T_"c"$ の下では、温めるあいだずっと、液体はふくらみ、気体は濃くなって、中身が少しずつ入れかわります。引き合う効果のエネルギー $-a \/ v$ は、液体で増える分のほうが、気体で減る分より大きいので、その差だけ余分に熱が要ります。$T_"c"$ をこえると、この入れかえが終わります。熱容量のとびは、その区切りです。

    #kotae[折れ目はない（両側とも傾き $R \/ (2 b)$）。$L approx 6 R T_"c" sqrt(abs(tau))$ で0に近づき、二酸化炭素の1%下では $1.5 times 10^3$~J/mol。\ 「姿を変えた」は言いすぎ。$T_"c"$ で一度に入る熱はなく、とびは、$T_"c"$ の下で温めるあいだずっと、中身を入れかえる熱が要ることの表れ。]
  ]
  #verify(
    unit: [$a \/ (v_"c" T_"c")$ は (Pa·m⁶/mol²) ÷ (m³/mol) ÷ K $=$ Pa·m³/(mol·K) $=$ J/(mol·K) で、熱容量の単位です。$P_"c" v_"c"$ は Pa·m³/mol $=$ J/mol で、蒸発熱の単位です。],
    limit: [$a -> 0$（引き合う効果がない）とすると、$T_"c" -> 0$ となり、共存する温度の範囲がなくなります。(1) で $epsilon -> 0$ とすると、液面の消える温度 $abs(tau) = epsilon^2 \/ 4$ は0に近づき、$epsilon = 0$ の管につながります。],
    number: [$abs(tau) = 0.0025$ では $omega_"液" = -0.10$、$omega_"気" = +0.10$ です。$epsilon = -0.10$ の管は、全体の体積がちょうど液体の体積に、$epsilon = +0.10$ の管は、ちょうど気体の体積になっています。液面が天井と底で消えることと合います。],
  )
  #pitfall[
    #slip([「温めれば液体は減るから、液面はどの管でも下がる」とする], [温めると、液体は蒸発しますが、ふくらみもします。体積が決まった管では、多めに封じるとふくらむほうが勝ちます。], [$epsilon = -0.10$ の管は、$T_"c"$ では体積が $v_"c"$ より小さく、液体の側の状態です。気体だけになって終わるはずがありません。])
    #slip([(2) で、$1 \/ v$ を $omega$ の1次までしか展開しない], [1次の項の平均は、体積の保存から0です。温度で変わるのは2次の項です。], [熱容量の差が0になります。(1) のように2つの相の体積が動いているのに、内部エネルギーに何も現れないのはおかしいと気づけます。])
    #slip([$L$ が0に近づくことから、$T_"c"$ では $dif P^* \/ upright(d) T$ も0になるとする], [$Delta v$ も同じ $sqrt(abs(tau))$ に比例して0に近づくので、比 $L \/ (T Delta v)$ は残ります。], [傾きは $4 P_"c" \/ T_"c"$ で、二酸化炭素（$P_"c" = 7.38 times 10^6$~Pa）では $9.7 times 10^4$~Pa/K もあります。])
  ]
  #further[
    重さによる圧力の違いを入れると、臨界点の近くでは、管の下のほうほど物質が濃くなります。また、実際の物質で体積の差が0に近づく速さは $sqrt(abs(tau))$ とは少し違い、第37巻第9節「臨界指数」で調べます。
  ]
]
