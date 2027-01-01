#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：放射減衰する振動子の変位（上）と、出す光のスペクトル（下）。見やすいように γ/ω₀ = 0.08と大きくしている。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 0.08
  // 上：減衰振動
  let sx = 0.065
  let sy = 0.8
  let oy = 2.3
  line((-0.2, oy), (6.9, oy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.95, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, oy + 0.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, oy - 0.95), (0, oy + 0.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  curve(tv => (tv * sx, oy + sy * calc.exp(-g * tv / 2) * calc.cos(tv)), 0, 100, n: 600, stroke: 1pt + c.blue)
  curve(tv => (tv * sx, oy + sy * calc.exp(-g * tv / 2)), 0, 100, n: 60, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((3.2, oy + 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[$ee^(-gamma t \/ 2)$])
  // 下：スペクトル（ローレンツ形）
  let kx = 5.5
  let ky = 1.4
  let cx = 3.3
  line((0.6, 0), (6.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  curve(u => (cx + u * kx, ky * (g * g / 4) / (u * u + g * g / 4)), -0.5, 0.5, n: 400, stroke: 1.2pt + c.blue)
  line((cx, -0.06), (cx, 0.06), stroke: 0.5pt + c.sub)
  content((cx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_0$])
  arr((cx - g / 2 * kx - 0.5, ky / 2), (cx - g / 2 * kx, ky / 2), color: c.red, w: 0.8pt, s: 0.4)
  arr((cx + g / 2 * kx + 0.5, ky / 2), (cx + g / 2 * kx, ky / 2), color: c.red, w: 0.8pt, s: 0.4)
  content((cx + g / 2 * kx + 0.55, ky / 2), anchor: "west", lab(size: 8pt, fill: c.red)[幅$gamma$])
})

#opener(no: 8, title: [放射の反作用], subtitle: [光を出す電荷は、その分だけ振動が弱まっていく])

#goals(time: [80〜100分],
  [エネルギーの釣り合いから、放射の反作用の力$m tau dot(bold(a))$を導き、時間$tau$の大きさを見積もれる],
  [振動する電子が#strong[放射減衰]で弱まる割合$gamma = omega_0^2 tau$を導き、光を出し続ける時間を見積もれる],
  [放射減衰から、スペクトルの線の幅が波長によらず$Delta lambda = (4 pi \/ 3) r_e$になることを導ける],
)

#prereq[第5節（ラーモアの公式、古典電子半径）、第1巻第6節（部分積分）、第3巻第8節（減衰振動）、第3巻第10節（Q値）、第10巻第10節（スペクトル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節で、加速する電荷は放射でエネルギーを失うことを見ました。エネルギーが保存するなら、電荷の運動にも、その分だけ逆らう力がはたらいているはずです。

この節では、その力の形を求め、原子の中で振動する電子が、どれだけの時間で光を出し終えるか、出す光の波長がどれだけ広がるかを計算します。

#recall(src: [第5節、第1巻第6節、第3巻第8・10節、第10巻第10節])[
  - ラーモアの公式（第5節）：$P = q^2 a^2 \/ (6 pi epsilon_0 c^3)$です。電子の古典電子半径は$r_e = e^2 \/ (4 pi epsilon_0 m c^2) approx 2.82 times 10^(-15)$~mです。
  - 部分積分（第1巻第6節）：$integral_(t_1)^(t_2) f' g dif t = [f g]_(t_1)^(t_2) - integral_(t_1)^(t_2) f g' dif t$です。
  - 減衰振動（第3巻第8節）：$gamma << omega_0$のとき
    $ dot.double(x) + gamma dot(x) + omega_0^2 x = 0 quad -> quad x approx A dot ee^(-gamma t \/ 2) cos(omega_0 t - phi) $
    で、エネルギーは$ee^(-gamma t)$で減ります。
  - Q値（第3巻第10節）：$Q = omega_0 \/ gamma$です。
  - スペクトル（第10巻第10節）：$ee^(-gamma t \/ 2) cos omega_0 t$の形で減る振動のスペクトルは、$omega_0$に山があり、高さが半分以上の幅は$gamma$です。
]

#part[放射の反作用の力]

#step(1, [失うエネルギー])[
  質量$m$、電荷$q$の粒子が、光よりずっと遅い速さで動いているとします。ラーモアの公式を
  $ P = m tau a^2, quad tau = q^2 / (6 pi epsilon_0 m c^3) $
  と書きます。$tau$は時間の次元をもつ量です。放射でエネルギーが出ていくなら、粒子には、それを補う仕事をする力$bold(F)_"rad"$がはたらくはずです。時刻$t_1$から$t_2$までで
  $ integral_(t_1)^(t_2) bold(F)_"rad" dot bold(v) dif t = -integral_(t_1)^(t_2) m tau bold(a) dot bold(a) dif t $
  となるように、$bold(F)_"rad"$を決めます。
]

#step(2, [部分積分で、速度との内積の形にする])[
  $bold(a) = dot(bold(v))$なので、部分積分で
  $ integral_(t_1)^(t_2) bold(a) dot bold(a) dif t = [bold(v) dot bold(a)]_(t_1)^(t_2) - integral_(t_1)^(t_2) bold(v) dot dot(bold(a)) dif t $
  です。振動の1周期のように、$t_1$と$t_2$で運動の状態が同じなら、$[bold(v) dot bold(a)]$は0です。すると、ステップ1の条件は
  $ integral_(t_1)^(t_2) (bold(F)_"rad" - m tau dot(bold(a))) dot bold(v) dif t = 0 $
  となります。これを満たすいちばん簡単な力は
  $ bold(F)_"rad" = m tau dot(bold(a)) $
  です。放射の反作用の力（radiation reaction force）と呼ばれ、アブラハム-ローレンツの力とも呼ばれます。
]

#block(breakable:false)[
#step(3, [時間$tau$の大きさ])[
  電子では、古典電子半径を使って
  $ tau = e^2 / (6 pi epsilon_0 m c^3) = 2 / 3 r_e / c = 2 / 3 times (2.82 times 10^(-15)) / (3.00 times 10^8) "s" approx 6.27 times 10^(-24) "s" $
  です。光が$r_e$を横切るほどの、とても短い時間です。原子の中の電子の振動の周期（可視光で$10^(-15)$~sほど）に比べてずっと短いので、原子の電子にとって、放射の反作用は小さな補正です。
]
]

#part[放射減衰]

#step(4, [振動する電子])[
  ばねの力$-m omega_0^2 x$で振動する電子に、放射の反作用を加えると、運動方程式は
  $ m dot.double(x) = -m omega_0^2 x + m tau dot.triple(x) $
  です（$dot.triple(x)$は$x$の3階微分）。反作用がなければ$x = A cos(omega_0 t - phi)$で、そのときは$dot.triple(x) = -omega_0^2 dot(x)$です。$omega_0 tau << 1$で反作用は小さな補正なので、右辺の$dot.triple(x)$をこれで置きかえると
  $ dot.double(x) + omega_0^2 tau dot(x) + omega_0^2 x = 0 $
  となり、減衰係数が$gamma = omega_0^2 tau$の減衰振動の式です。
]

#definition(title: [定義　放射減衰])[
  振動する電荷が、放射でエネルギーを失って振動が弱まることを、#strong[放射減衰]（radiation damping）と呼びます。角振動数$omega_0$の電子では、減衰係数は
  $ gamma = omega_0^2 tau = (e^2 omega_0^2) / (6 pi epsilon_0 m c^3) $
  で、振動のエネルギーは$ee^(-gamma t)$で減ります。
]

#readeq[
  - #strong[符号]：$tau > 0$なので、$bold(F)_"rad" approx -m omega_0^2 tau bold(v)$は速度と逆向きで、振動を弱めます。
  - #strong[確かめ]：振れ幅$A$の振動のエネルギーと、ラーモアの公式の時間平均は
    $ E = 1 / 2 m omega_0^2 A^2, quad chevron.l P chevron.r = m tau chevron.l a^2 chevron.r = 1 / 2 m tau omega_0^4 A^2 $
    なので、$upright(d) E \/ upright(d) t = -chevron.l P chevron.r = -omega_0^2 tau E$で、同じ$gamma$です。
  - #strong[比べる]：Q値は$Q = omega_0 \/ gamma = 1 \/ (omega_0 tau)$です。可視光では$10^7$を超え、電子はおよそ$10^7$回振動してから光を出し終えます。
  - #strong[単位]：$omega_0^2 tau$は$"s"^(-2) times "s" = "s"^(-1)$で、減衰係数の単位です。
]

#example("read-13",split:false,title: [ナトリウムの黄色い光])[
  ナトリウムの出す黄色い光（波長589~nm）を、$omega_0 = 2 pi c \/ lambda$で振動する電子とみなします。
  $ omega_0 = (2 pi times 3.00 times 10^8) / (5.89 times 10^(-7)) "rad/s" approx 3.20 times 10^15 "rad/s", quad gamma = omega_0^2 tau approx 6.4 times 10^7 space "s"^(-1) $
  です。エネルギーが$1 \/ ee$になるまでの時間は$1 \/ gamma approx 16$~nsで、Q値は$omega_0 \/ gamma approx 5.0 times 10^7$です。この時間は、ナトリウムの原子が光を出し終える時間として実際に測られた値（約16~ns）に近くなっています。
]

#part[スペクトルの線の幅]

#step(5, [出す光の広がり])[
  遠くの放射場は$dot.double(x) approx -omega_0^2 x$に比例するので、$ee^(-gamma t \/ 2) cos omega_0 t$の形で減る波です。そのスペクトルは、$omega_0$に山があり、高さが半分以上の幅は$Delta omega = gamma$です（図8.1）。

  波長で言いかえると、$lambda = 2 pi c \/ omega$から$abs(upright(d) lambda) = (2 pi c \/ omega^2) abs(upright(d) omega)$なので
  $ Delta lambda = (2 pi c) / omega_0^2 gamma = 2 pi c tau = (4 pi) / 3 r_e approx 1.2 times 10^(-14) "m" $
  です。$omega_0$が消え、どの波長の光でも、幅は同じになります。
]

#zu("8.1", fig81, [上：放射減衰する電子の変位（青）と、振れ幅$ee^(-gamma t \/ 2)$（赤の破線）。下：出す光のスペクトル。$omega_0$に山があり、高さが半分になる幅は$gamma$。見やすいように$gamma \/ omega_0 = 0.08$と大きくした（ナトリウムの黄色い光では$2 times 10^(-8)$）。])

#readeq[
  - #strong[意味]：線の幅は、振動が続く時間$1 \/ gamma$で決まります。長く続く振動ほど、振動数がよく決まり、線は細くなります。
  - #strong[比べる]：589~nmの線では$Delta lambda \/ lambda approx 2 times 10^(-8)$で、$1 \/ Q$と同じです。とても細い線です。
]

#stuck[
  #qa(
    [ステップ2で、力が1つに決まらないのでは。],
    [そのとおりです。1周期の平均でエネルギーが合うことしか使っていないので、平均で仕事をしない力を足しても条件は満たされます。いちばん簡単な形を選びました。電荷そのものがつくる場から、電荷が受ける力をていねいに計算しても、速さが光よりずっと遅いときには同じ形になることが知られています。],
  )
  #qa(
    [ステップ4で、$dot.triple(x)$を$-omega_0^2 dot(x)$に置きかえてよいのはなぜですか。],
    [反作用の項は、ばねの力の$omega_0 tau approx 10^(-8)$倍ほどの小さな補正です。小さな補正の中では、$x$を補正のない運動で置きかえても、誤差は補正のさらに小さな割合になります。確認問題8.2で、置きかえずに解いても同じ$gamma$になることを確かめます。],
  )
]

#misread[
  「放射の反作用は、速度に比例する摩擦の力」は誤りです。力は加速度の変わる割合$dot(bold(a))$に比例します。

  振動では$dot(bold(a)) approx -omega_0^2 bold(v)$なので、たまたま速度に比例する抵抗と同じはたらきをします（ステップ4）。
]

#summary[放射の反作用の力は$m tau dot(bold(a))$で、電子では$tau = (2 \/ 3) r_e \/ c approx 6.27 times 10^(-24)$~sです。\ 振動は$gamma = omega_0^2 tau$で弱まり（放射減衰）、線の幅は$Delta lambda = (4 pi \/ 3) r_e$です。]

#exercise("E8-0", [振れ幅から減衰係数を求める],kind:[例題])[
真空中で$x$軸に沿って振動する電荷が、放射の反作用だけでゆっくりとエネルギーを失います。時刻0から振れ幅が半分になるまでに12~nsかかりました。

減衰係数$gamma$を毎秒の値で求め、振動のエネルギーが初めの8分の1になる時刻を求めてください。$ln 2 approx 0.693$とします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$tau = q^2 \/ (6 pi epsilon_0 m c^3)$が、電子では$(2 \/ 3) r_e \/ c$になることを示しなさい。],
    [(2)　陽子の$tau$は、電子の何倍ですか。値も求めなさい（陽子の質量は電子の1836倍）。],
    [(3)　等速円運動では$dot(bold(a)) = -omega^2 bold(v)$、$bold(v) dot bold(a) = 0$です。$bold(F)_"rad" dot bold(v) = -P$がどの時刻でも成り立つことを示しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  ステップ4の運動方程式$dot.double(x) = -omega_0^2 x + tau dot.triple(x)$を、置きかえをせずに調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = ee^(s t)$とおき、$s$がしたがう式$tau s^3 - s^2 - omega_0^2 = 0$を導きなさい。],
    [(2)　$s = ii omega_0 + delta$とおき、$tau$の1次までの近似で$delta = -omega_0^2 tau \/ 2$を示しなさい。振れ幅とエネルギーの減り方を答えなさい。],
    [(3)　この式には、$s approx 1 \/ tau$の実数の解もあることを示しなさい。その解が表す運動がおかしい理由を説明しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  水素原子が出す紫外線（波長122~nm）を、振動する電子とみなします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$gamma$と$1 \/ gamma$を求めなさい。],
    [(2)　線の幅$Delta lambda$と、$Delta lambda \/ lambda$を求めなさい。589~nmの線と比べなさい。],
  )
]

#deepdive[
  放射の反作用の力$m tau dot(bold(a))$を含む運動方程式は、時間について3階なので、ふつうの力学にない困った解をもちます。

  外からエネルギーを入れないのに加速度が$ee^(t \/ tau)$でふくらむ解（確認問題8.2(3)）や、力がはたらく前に加速を始める解です。

  この式は、$tau$ほどの短い時間で変わる運動には使えず、小さな補正として使うときだけ意味をもちます。

  原子が光を出すしくみは、本当は量子力学で扱い、励起された状態が光を出して下の状態に移る割合（第55巻第7節「アインシュタイン係数」）から、スペクトルの線の幅が決まります（第55巻第9節「スペクトル線の幅」）。

  この節の古典的な値は、強い線ではその結果と同じ程度になります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([放射の反作用の力を、エネルギーの釣り合いから導ける], [ステップ1〜3、手が止まりやすいところ、よくある誤解、確認問題8.1]),
  ([放射減衰の減衰係数$gamma = omega_0^2 tau$を導き、光を出す時間を見積もれる], [ステップ4、定義、式を読む、#study-ref("read-13")[解説例「ナトリウムの黄色い光」]、確認問題8.2・8.3(1)]),
  ([スペクトルの線の幅$Delta lambda = (4 pi \/ 3) r_e$を導ける], [ステップ5、図8.1、確認問題8.3]),
)

#nextsec([第9節　動く点電荷のポテンシャル])[
  これまでは、電荷が光よりずっと遅いとしてきました。最後に、速さによらない、動く点電荷の正確なポテンシャルを求めます。
]
]
