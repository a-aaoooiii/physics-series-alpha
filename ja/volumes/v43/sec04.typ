#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：水素原子の n = 2 の準位（4つの状態）が、一様な電場 ℰ で分かれる様子（1次の摂動）。
// (ψ_200 ∓ ψ_210)/√2 が ±3eℰa_0、m = ±1 の2つは動かない。横軸は ℰ、縦軸は E − E_2 を 3ea_0ℰ_1 を単位に描く。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6
  let sy = 1.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1.25 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (1.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.15 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$cal(E)$])
  content((0, 1.38 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E - E_2$])
  line((0, 0), (1 * sx, 1 * sy), stroke: 1.2pt + c.orange)
  line((0, 0), (1 * sx, -1 * sy), stroke: 1.2pt + c.blue)
  line((0, 0.04), (1 * sx, 0.04), stroke: 1.2pt + c.green)
  line((0, -0.04), (1 * sx, -0.04), stroke: 1.2pt + c.green)
  content((1 * sx + 0.1, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$+3 e cal(E) a_0$：$(psi_(2 0 0) - psi_(2 1 0)) slash sqrt(2)$])
  content((1 * sx + 0.1, 0.25), anchor: "west", lab(size: 8pt, fill: c.green)[$0$：$psi_(2 1 1)$、$psi_(2 1, -1)$])
  content((1 * sx + 0.1, -1 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$-3 e cal(E) a_0$：$(psi_(2 0 0) + psi_(2 1 0)) slash sqrt(2)$])
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
})

// 図4.2：(ψ_200 ± ψ_210)/√2 の確率密度を、z 軸を含む面（−16a_0 ≤ x, z ≤ 16a_0）で描いたもの（濃さは |ψ|²、それぞれの最大値でそろえる）。
// 「+」は −z の側に、「−」は +z の側に大きく張り出す。⟨z⟩ はそれぞれ −3a_0、+3a_0。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.6
  let n = 30
  let R = 16.0
  let dens(x, z, sg) = {
    let r = calc.sqrt(x * x + z * z)
    calc.pow(1 - r / 2 + sg * z / 2, 2) * calc.exp(-r)
  }
  let panel(ox, sg, title) = {
    let vals = ()
    for i in range(n) {
      for j in range(n) {
        let x = -R + (i + 0.5) * 2 * R / n
        let z = -R + (j + 0.5) * 2 * R / n
        vals.push(dens(x, z, sg))
      }
    }
    let vmax = calc.max(..vals)
    for i in range(n) {
      for j in range(n) {
        let v = calc.pow(vals.at(i * n + j) / vmax, 0.5)
        rect((ox + i * S / n, j * S / n), (ox + (i + 1) * S / n, (j + 1) * S / n), fill: color.mix((c.blue, v * 100%), (white, (1 - v) * 100%)), stroke: none)
      }
    }
    rect((ox, 0), (ox + S, S), stroke: 0.6pt + c.sub)
    line((ox + S / 2, 0), (ox + S / 2, S), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((ox, S / 2), (ox + S, S / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((ox + S + 0.05, S / 2), anchor: "west", lab(size: 8pt)[$x$])
    content((ox + S / 2, S + 0.05), anchor: "south", lab(size: 8pt)[$z$])
    content((ox + S / 2, -0.08), anchor: "north", lab(size: 8pt)[#title])
  }
  panel(0, 1, [$(psi_(2 0 0) + psi_(2 1 0)) slash sqrt(2)$])
  panel(3.8, -1, [$(psi_(2 0 0) - psi_(2 1 0)) slash sqrt(2)$])
})

#opener(no: 4, title: [シュタルク効果], subtitle: [電場で原子の準位が動き、縮退した準位は1次で分かれる])

#goals(time: [80〜100分],
  [電場の摂動を書き、パリティから基底状態の1~次の補正が0になることを示せる],
  [$n = 2$の準位が3~本に分かれること（#strong[シュタルク効果]）を導ける],
  [基底状態の2~次の補正から分極率を定め、上と下からはさんで見積もれる],
)

#prereq[#box[第3節]（縮退のある摂動論）、#box[第2節]（2~次の摂動）、#box[第41巻]#box[第4・6・7節]（パリティ、ボーア半径、水素原子の波動関数）、#box[第22巻]#box[第1節]（分極率）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子に電場をかけると、スペクトルの線が動いたり分かれたりします。1913年にシュタルクが水素で見つけたこの現象は、電場が電子の状態をどう変えるかを直接に示します。

電場が誘起する双極子の大きさ（分極率）は、気体の屈折率や、分子どうしにはたらく力の強さも決めます。

この節では、#box[第1〜3節]の摂動論を水素原子に当てはめ、縮退していない準位と縮退した準位で、ふるまいがまったく違うことを見ます。

#recall(src: [#box[第2・3節]、#box[第41巻]#box[第4・6・7節]、#box[第22巻]#box[第1節]])[
  - 縮退のある摂動論（#box[第3節]）：縮退した状態の中で$W_(b a) = chevron.l b|hat(H)'|a chevron.r$を対角化し、固有値を1~次の補正とします。摂動と交換する演算子の固有値が違う状態どうしの$W$は0です。
  - 2~次の摂動（#box[第2節]）：縮退していない状態$|n chevron.r$の2~次の補正は、ほかの状態$|k chevron.r$についての$abs(chevron.l k|hat(H)'|n chevron.r)^2 slash (E_n^((0)) - E_k^((0)))$の和で、基底状態ではいつも0以下です。
  - 水素原子（#box[第41巻]#box[第6・7節]）：$E_n = -E_"R" slash n^2$（$E_"R" = e^2 slash (8 pi epsilon_0 a_0)$）、$psi_(n l m) = R_(n l) Y_(l m)$で、$rho = r slash a_0$として、動径関数は次のとおりです（どれも$a_0^(-3 slash 2)$をかける）。
    $ R_(1 0) = 2 ee^(-rho), quad R_(2 0) = 1 / sqrt(2) (1 - rho / 2) ee^(-rho slash 2), quad R_(2 1) = 1 / (2 sqrt(6)) rho ee^(-rho slash 2) $
  - パリティ（#box[第41巻]#box[第4節]）：$bold(r) -> -bold(r)$で$Y_(l m)$は$(-1)^l$~倍です。$Y_(0 0) = 1 slash sqrt(4 pi)$、$Y_(1 0) = sqrt(3 slash (4 pi)) cos theta$です。
  - 分極率（#box[第22巻]#box[第1節]）：電場$cal(E)$が誘起する双極子モーメントを$p = alpha cal(E)$と書き、$alpha$を分極率と呼びました（単位はC·m²/V）。
]

#part[電場の中の水素原子]

#step(1, [摂動を書く])[
  $z$の向きの一様な電場の強さを$cal(E)$と書きます（この節では、エネルギー$E$と区別するため筆記体にします）。

  静電ポテンシャルは$phi = -cal(E) z$なので、電荷$-e$の電子のポテンシャルエネルギーは$(-e) phi$で
  $ hat(H)' = e cal(E) z = e cal(E) r cos theta $
  です。陽子は重いので、その位置を原点に固定して考えます。
]

#definition(title: [定義　シュタルク効果])[
  一様な電場によって、原子のエネルギー準位が動いたり分かれたりする現象を、#strong[シュタルク効果]（Stark effect）と呼びます。

  準位の変化が電場の強さに比例するものを1~次のシュタルク効果、強さの2乗に比例するものを2~次のシュタルク効果と呼びます。
]

#step(2, [パリティで消える行列要素])[
  $z$は$bold(r) -> -bold(r)$で符号が変わります。パリティが同じ2~つの状態のあいだの$chevron.l psi|z|psi' chevron.r$は、積分の中身が奇関数になるので0です。

  とくに、どの状態でも$chevron.l psi_(n l m)|z|psi_(n l m) chevron.r = 0$なので、縮退していない基底状態$psi_(1 0 0)$のエネルギーは、1~次では変わりません。

  また、$z$は$hat(L)_z$と交換する（$z$軸のまわりに回しても変わらない）ので、$m$の違う状態のあいだの行列要素も0です。
]

#part[$n = 2$の準位：1~次のシュタルク効果]

#step(3, [4~つの状態の中の行列])[
  $n = 2$には$psi_(2 0 0)$（$l = 0$、パリティ$+$）と、$psi_(2 1 m)$（$m = 1, 0, -1$、パリティ$-$）の4~つの状態が縮退しています（電場はスピンにはたらかないので、スピンは書きません）。

  ステップ2から、0でない可能性があるのは、パリティが違い$m$が等しい$psi_(2 0 0)$と$psi_(2 1 0)$のあいだだけです。

  角度の積分は$integral Y_(0 0) cos theta thin Y_(1 0) dif Omega = 1 slash sqrt(3)$、動径の積分は、$integral_0^infinity rho^j ee^(-rho) dif rho = j!$を使って
  $ integral_0^infinity R_(2 0) R_(2 1) r^3 dif r = a_0 / (4 sqrt(3)) integral_0^infinity (1 - rho / 2) rho^4 ee^(-rho) dif rho = a_0 / (4 sqrt(3)) (4! - (5!) / 2) = -3 sqrt(3) a_0 $
  なので、$chevron.l psi_(2 0 0)|z|psi_(2 1 0) chevron.r = -3 a_0$です。
]

#step(4, [対角化する])[
  $W$は、$psi_(2 0 0)$と$psi_(2 1 0)$の組で1~行目$(0, -3 e cal(E) a_0)$、2~行目$(-3 e cal(E) a_0, 0)$で、ほかは0です。固有値と出発点の状態は
  $ E^((1)) = -3 e cal(E) a_0 : (psi_(2 0 0) + psi_(2 1 0)) / sqrt(2), quad E^((1)) = +3 e cal(E) a_0 : (psi_(2 0 0) - psi_(2 1 0)) / sqrt(2) $
  で、$psi_(2 1 1)$と$psi_(2 1, -1)$は0のままです。4~つの状態の準位は3~本に分かれ、ずれは電場に比例します（図4.1）。
]

#zu("4.1", fig41, [水素原子の$n = 2$の準位が、電場$cal(E)$で3~本に分かれる様子（1~次のシュタルク効果）。$m = plus.minus 1$の2~つの状態は動かない。])

#readeq[
  - #strong[永久双極子]：$(psi_(2 0 0) + psi_(2 1 0)) slash sqrt(2)$では$chevron.l z chevron.r = -3 a_0$で、電子は$-z$の側に寄っています（図4.2）。双極子モーメント$-e chevron.l bold(r) chevron.r$は$+z$の向きに$3 e a_0$で、電場をかける前から決まった向きの双極子をもつ状態です。そのエネルギー$-p cal(E) = -3 e a_0 cal(E)$（#box[第17巻]#box[第10節]）が、1~次の補正です。
  - #strong[縮退があるから1~次]：縮退していない準位では、パリティのある状態の$chevron.l z chevron.r$は0なので、永久双極子はなく、1~次のずれもありません。水素の$n = 2$では、$l = 0$と$l = 1$が同じエネルギーなので、混ぜてパリティのない状態を作れます。
]

#zu("4.2", fig42, [$(psi_(2 0 0) plus.minus psi_(2 1 0)) slash sqrt(2)$の確率密度（$z$軸を含む面、1辺$32 a_0$。裾まで見えるように、濃さは確率密度の平方根）。左は$-z$の側に、右は$+z$の側に張り出す。])

#part[基底状態：2~次のシュタルク効果]

#step(5, [2~次の補正と分極率])[
  基底状態の補正は2~次からで、ほかの固有状態$psi_k$（エネルギー$E_k$。束縛されていない状態も含む）について$z_k = chevron.l psi_k|z|psi_(1 0 0) chevron.r$と書くと
  $ E_1^((2)) = e^2 cal(E)^2 sum_k abs(z_k)^2 / (E_1 - E_k) = -1 / 2 alpha cal(E)^2, quad alpha = 2 e^2 sum_k abs(z_k)^2 / (E_k - E_1) $
  です。1~次の状態の補正で$chevron.l -e z chevron.r$を計算すると、ちょうど$alpha cal(E)$になるので、この$alpha$は、電場が誘起する双極子の分極率です（確認問題4.3）。
]

#example("read-3",split:false,title: [水素原子の分極率をはさむ])[
  和のすべての項は正なので、$psi_(2 1 0)$の項だけをとると、$alpha$より小さい値が出ます。$z_(2 1 0) = (128 sqrt(2) slash 243) a_0 approx 0.745 a_0$、$E_2 - E_1 = 3 E_"R" slash 4 = (3 slash 8) e^2 slash (4 pi epsilon_0 a_0)$から
  $ alpha > 2 e^2 times (0.745 a_0)^2 times 8 / 3 times (4 pi epsilon_0 a_0) / e^2 approx 2.96 times 4 pi epsilon_0 a_0^3 $
  です（$z_(2 1 0)$は確認問題4.1(3)）。一方、どの$k$でも$E_k - E_1 >= E_2 - E_1$なので、分母をすべて$E_2 - E_1$に置きかえると大きい値が出ます。

  $sum_k abs(z_k)^2 = chevron.l z^2 chevron.r - chevron.l z chevron.r^2 = a_0^2$（完全性）を使うと
  $ alpha < 2 e^2 a_0^2 times 8 / 3 times (4 pi epsilon_0 a_0) / e^2 = 16 / 3 times 4 pi epsilon_0 a_0^3 approx 5.33 times 4 pi epsilon_0 a_0^3 $
  です。正確な値は$4.5 times 4 pi epsilon_0 a_0^3 approx 7.4 times 10^(-41)$~C·m²/Vで、この間にあります。
]

#stuck[
  #qa(
    [$n = 2$の準位が1~次で分かれるなら、ほかの原子でも、励起状態はふつう1~次のシュタルク効果を示すのですか。],
    [いいえ。1~次のずれが出るのは、パリティの違う準位が同じエネルギーのときだけです。水素の$l = 0$と$l = 1$が同じエネルギーなのはクーロン引力に特有のことで（#box[第41巻]#box[第6節]）、ほかの原子では$l$によってエネルギーが違うので、ずれは2~次になります（深追い注意）。],
  )
]

#misread[
  「電場をかけると、原子の基底状態のエネルギーは電場に比例して下がる」は誤りです。水素の基底状態は縮退していないので、ずれは$-alpha cal(E)^2 slash 2$で、電場の2乗に比例します。電場の向きを逆にしても、同じだけ下がります。
]

#summary[電場の摂動$e cal(E) z$は、縮退していない基底状態を2~次で、$alpha cal(E)^2 slash 2$だけ下げます。\ 縮退した$n = 2$では、$psi_(2 0 0)$と$psi_(2 1 0)$が混ざり、$plus.minus 3 e cal(E) a_0$の1~次のずれが出ます。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  行列要素を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l psi_(2 1 0)|z|psi_(2 1 0) chevron.r = 0$を、パリティを使って示しなさい。],
    [(2)　$[hat(L)_z, z] = 0$を使って、$m != m'$なら$chevron.l psi_(n l m)|z|psi_(n' l' m') chevron.r = 0$であることを示しなさい。],
    [(3)　水素原子で$rho=r slash a_0$、$psi_(1 0 0)=ee^(-rho) slash sqrt(pi a_0^3)$、$psi_(2 1 0)=rho ee^(-rho slash 2) cos theta slash sqrt(32pi a_0^3)$とします。$z_(2 1 0)=chevron.l psi_(2 1 0)|z|psi_(1 0 0) chevron.r$を、$integral_0^infinity rho^j ee^(-beta rho) dif rho = j! slash beta^(j + 1)$を使って求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  大きさを見積もります（$e = 1.60 times 10^(-19)$~C、$a_0 = 5.29 times 10^(-11)$~m）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$cal(E) = 1.0 times 10^7$~V/mのとき、$n = 2$の準位の1~次のずれ$3 e cal(E) a_0$をeVで求めなさい。],
    [(2)　$alpha = 7.4 times 10^(-41)$~C·m²/Vとして、同じ電場での基底状態のずれ$-alpha cal(E)^2 slash 2$をeVで求め、(1)と比べなさい。],
    [(3)　$(psi_(2 0 0) - psi_(2 1 0)) slash sqrt(2)$の$chevron.l z chevron.r$を求め、この状態のエネルギーが上がる理由を、双極子の向きから説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  分極率の式を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次の状態の補正$psi approx psi_(1 0 0) + sum_k c_k psi_k$（$c_k = e cal(E) z_k slash (E_1 - E_k)$）で、$chevron.l -e z chevron.r$を$cal(E)$の1~次まで求め、$alpha cal(E)$になることを示しなさい（$z_k$は実数としてよい）。],
    [(2)　基底状態で$chevron.l r^2 chevron.r = 3 a_0^2$を示し、球対称なので$chevron.l z^2 chevron.r = a_0^2$であることを説明しなさい。],
    [(3)　$4pi epsilon_0 a_0^3$を分極率の単位とします。下限の見積もり2.96と上限の見積もり5.33は、正確な値4.5からそれぞれ#box[#set text(cjk-latin-spacing: none);何%]ずれているか求めなさい。],
  )
]

#deepdive[
  実際の水素の$n = 2$は#box[第5節]のスピン軌道相互作用などで約$4.5 times 10^(-5)$~eVの幅に分かれていて、この節の結果は、$3 e cal(E) a_0$がそれよりずっと大きい（$cal(E) >> 3 times 10^5$~V/m）ときのものです。

  分極率の正確な値$9 slash 2$は、1~次の状態の補正が満たす微分方程式を直接解いて求められます（ダルガルノ-ルイスの方法）。

  強い電場では、電子が原子核から引き離されるトンネル効果（電場によるイオン化）も起こり、#box[第10節]のWKB近似の透過率で見積もれます。

  ほかの原子で$l$によってエネルギーが違うのは、内側の電子が原子核の電荷をさえぎる程度が$l$で違うためです（#box[第8節]、#box[第44巻]#box[第5節]「パウリの排他原理」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電場の中の水素原子の摂動を書き、パリティから、基底状態の1~次の補正が0であることを示せる], [ステップ1・2、定義、よくある誤解、確認問題4.1]),
  ([$n = 2$の4~つの状態の中で摂動の行列を作り、準位が3~本に分かれることを導ける], [ステップ3・4、図4.1・4.2、式を読む、手が止まりやすいところ、確認問題4.1・4.2]),
  ([基底状態の2~次の補正から分極率を定め、その値を上と下からはさんで見積もれる], [ステップ5、#study-ref("read-3")[解説例「水素原子の分極率をはさむ」]、確認問題4.1〜4.3]),
)

#nextsec([第5節　スピン軌道相互作用])[
  電子から見ると原子核が回っていて、その電流がつくる磁場がスピンの磁気モーメントにはたらきます。このスピン軌道相互作用を導き、角運動量の合成を使って、水素原子の準位の細かい分かれ方を求めます。
]
]
