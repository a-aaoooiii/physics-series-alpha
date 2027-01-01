#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：水素原子の n = 2（a）と n = 3（b）の微細構造。破線はボーアの準位（E_n）。
// ずれ（μeV）：n = 2 は j = 1/2 が −56.6、j = 3/2 が −11.3。n = 3 は j = 1/2 が −20.1、3/2 が −6.7、5/2 が −2.2。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(x0, sy, levels, ticks, name, top) = {
    line((x0, 0.25), (x0, -top), stroke: st)
    for t in ticks {
      line((x0 - 0.05, -t * sy), (x0 + 0.05, -t * sy), stroke: st)
      content((x0 - 0.1, -t * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#if t == 0 [0] else [$-#t$]])
    }
    line((x0 + 0.3, 0), (x0 + 2.0, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    content((x0 + 2.05, 0.03), anchor: "south-west", lab(size: 7.5pt, fill: c.sub)[#name])
    for (y, l) in levels {
      line((x0 + 0.3, -y * sy), (x0 + 2.0, -y * sy), stroke: 1.2pt + c.blue)
      content((x0 + 2.05, -y * sy), anchor: "west", lab(size: 7.5pt, fill: c.blue, l))
    }
  }
  panel(0, 0.045, ((56.6, [2s#sub[1/2]、2p#sub[1/2]]), (11.3, [2p#sub[3/2]])), (0, 20, 40, 60), [$n = 2$（ボーア）], 2.85)
  content((-1.3, 0.0), anchor: "east", lab(size: 7pt, fill: c.ink)[(a)])
  line((1.15, -11.3 * 0.045 - 0.04), (1.15, -56.6 * 0.045 + 0.04), stroke: 0.6pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((1.2, -34 * 0.045), anchor: "west", lab(size: 7.5pt, fill: c.orange)[10.9~GHz])
  panel(6.2, 0.12, ((20.1, [3s#sub[1/2]、3p#sub[1/2]]), (6.7, [3p#sub[3/2]、3d#sub[3/2]]), (2.2, [3d#sub[5/2]])), (0, 5, 10, 15, 20), [$n = 3$（ボーア）], 2.6)
  content((5.2, 0.0), anchor: "east", lab(size: 7pt, fill: c.ink)[(b)])
  content((-0.55, 0.3), anchor: "south-east", lab(size: 7.5pt, fill: c.sub)[μeV])
  content((5.65, 0.3), anchor: "south-east", lab(size: 7.5pt, fill: c.sub)[μeV])
})

// 図1.2：n = 2 の3つの準位での補正の内訳（単位 u = |E_2|α²/16 ≈ 1.13e-5 eV）。
// 2s1/2：相対論 −13、ダーウィン項 +8、合計 −5。2p1/2：相対論 −7/3、スピン軌道 −8/3、合計 −5。2p3/2：相対論 −7/3、スピン軌道 +4/3、合計 −1。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.15
  let w = 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (7.0, 0), stroke: st)
  line((-0.3, -14 * sy), (-0.3, 9 * sy), stroke: st)
  for t in (5, 0, -5, -10) {
    line((-0.35, t * sy), (-0.25, t * sy), stroke: st)
    content((-0.4, t * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#if t > 0 [$+#t$] else if t == 0 [0] else [$#t$]])
  }
  let groups = (
    (0.4, [2s#sub[1/2]], ((-13, c.blue, none), (8, c.sub, "dashed"), (-5, c.green, none))),
    (2.8, [2p#sub[1/2]], ((-7 / 3, c.blue, none), (-8 / 3, c.orange, none), (-5, c.green, none))),
    (5.2, [2p#sub[3/2]], ((-7 / 3, c.blue, none), (4 / 3, c.orange, none), (-1, c.green, none))),
  )
  for (x, name, bars) in groups {
    for (i, (v, col, ds)) in bars.enumerate() {
      let xa = x + i * (w + 0.08)
      if ds == none {
        rect((xa, 0), (xa + w, v * sy), fill: col, stroke: none)
      } else {
        rect((xa, 0), (xa + w, v * sy), fill: c.gray-l, stroke: (paint: col, thickness: 0.7pt, dash: ds))
      }
    }
    content((x + 0.75, 1.35), anchor: "south", lab(size: 7pt, fill: c.ink, name))
  }
  let lg = ((c.blue, [相対論の補正]), (c.orange, [スピン軌道相互作用]), (c.green, [合計]))
  for (i, (col, t)) in lg.enumerate() {
    let xl = (0.2, 2.3, 5.1).at(i)
    rect((xl, -2.55), (xl + 0.2, -2.35), fill: col, stroke: none)
    content((xl + 0.25, -2.45), anchor: "west", lab(size: 7.5pt, fill: c.ink, t))
  }
  rect((0.2, -3.0), (0.48, -2.72), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((0.53, -2.86), anchor: "west", lab(size: 7.5pt, fill: c.ink)[ダーウィン項（深追い注意）])
})

#opener(no: 1, title: [微細構造], subtitle: [相対論の補正とスピン軌道相互作用で、準位が$j$ごとに分かれる])

#goals(time: [90〜110分],
  [水素原子の電子の速さが光の速さの$alpha$~倍ほどであることを見積もり、微細構造の大きさが$alpha^2$~倍になることを説明できる],
  [運動エネルギーの相対論による補正を、1#sym.wj;次の摂動として求められる],
  [スピン軌道相互作用の補正と合わせ、水素原子の#strong[微細構造]の準位が$n$と$j$だけで決まることを導ける],
)

#prereq[#box[第41巻第5〜7節]（動径方程式、水素原子のエネルギー準位と波動関数）、#box[第43巻第1・3・5節]（1#sym.wj;次の摂動、縮退のある摂動論、スピン軌道相互作用）、#box[第30巻第3節]（エネルギー運動量関係）、#box[第42巻第5節]（角運動量の合成）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水素原子のエネルギーは主量子数$n$だけで決まり、$l$にもスピンの向きにもよりませんでした（#box[第41巻]）。

けれども、水素の光を細かく分光すると、1~本に見えた線が、何本かに分かれています。分かれ方は、もとの線の間隔の1万分の1ほどで、とても小さいので微細構造と呼ばれます。

この節では、その原因が、電子の運動の相対論の効果と、スピン軌道相互作用の2~つであることを、1#sym.wj;次の摂動で確かめます。

2~つを足すと、準位が$n$と、合成した角運動量$j$だけで決まるという、きれいな結果になります。

#recall(src: [#box[第41巻第5〜7節]、#box[第43巻第1・3・5節]、#box[第30巻第3節]、#box[第42巻第5節]])[
  - 水素原子（#box[第41巻第5〜7節]）：エネルギーは$E_n = -E_"R" slash n^2$で
    $ E_"R" = (m_e e^4) / (2 (4 pi epsilon_0)^2 ℏ^2) = e^2 / (8 pi epsilon_0 a_0) approx 13.6 "eV", quad a_0 = (4 pi epsilon_0 ℏ^2) / (m_e e^2) $
    です（$a_0$はボーア半径）。1sでは$chevron.l V chevron.r = -2 E_"R"$、運動エネルギーの期待値は$E_"R"$でした。動径関数は$u = r R$とおくと
    $ -ℏ^2 / (2 m_e) u'' + ((ℏ^2 l (l + 1)) / (2 m_e r^2) + V) u = E u $
    を満たし、$E = -E_"R" slash (n_r + l + 1)^2$です（$n_r = 0, 1, 2, dots$）。
  - 1#sym.wj;次の摂動（#box[第43巻第1・3節]）：$hat(H)_0$の固有状態$|psi chevron.r$のエネルギーは、小さな$hat(H)'$で$chevron.l psi|hat(H)'|psi chevron.r$だけずれます。縮退した状態では、$hat(H)_0$とも$hat(H)'$とも交換する演算子の固有値で区別できる状態を出発点に選ぶと、$hat(H)'$が対角になり、同じ式が使えます。
  - スピン軌道相互作用（#box[第43巻第5節]）：
    $ hat(H)_"SO" = xi(r) hat(bold(L)) dot hat(bold(S)), quad xi = 1 / (2 m_e^2 c^2) 1 / r (dif V) / (upright(d) r) $
    で、水素原子では$xi = e^2 slash (8 pi epsilon_0 m_e^2 c^2 r^3)$です。$hat(bold(L)) dot hat(bold(S)) = (hat(J)^2 - hat(L)^2 - hat(S)^2) slash 2$で、2pは2p#sub[3/2]と2p#sub[1/2]に$4.5 times 10^(-5)$~eVだけ分かれました（$xi$の$1 slash 2$はトーマス因子）。
  - エネルギー運動量関係（#box[第30巻第3節]）：質量$m$、運動量$p$の粒子のエネルギーは$E = sqrt(p^2 c^2 + m^2 c^4)$です。
  - 角運動量の合成（#box[第42巻第5節]）：軌道$l$とスピン$1 slash 2$を合成すると、$j = l + 1 slash 2$と$j = l - 1 slash 2$（$l >= 1$）です。
]

#part[補正の大きさ]

#step(1, [電子の速さは、光の速さの$alpha$~倍])[
  1sの電子の運動エネルギーの期待値は$E_"R"$です。$m_e chevron.l v^2 chevron.r slash 2 = E_"R"$から、速さの2#sym.wj;乗の平均は$2 E_"R" slash m_e$です。$E_"R"$の式を書き直すと
  $ E_"R" = (m_e e^4) / (2 (4 pi epsilon_0)^2 ℏ^2) = 1 / 2 m_e c^2 (e^2 / (4 pi epsilon_0 ℏ c))^2 = 1 / 2 alpha^2 m_e c^2, quad alpha = e^2 / (4 pi epsilon_0 ℏ c) $
  です。$alpha$は単位のない数で、値は
  $ alpha = (1.602 times 10^(-19))^2 / (4 pi times 8.854 times 10^(-12) times 1.055 times 10^(-34) times 2.998 times 10^8) approx 7.29 times 10^(-3) approx 1 / 137 $
  です。これを使うと$chevron.l v^2 chevron.r = alpha^2 c^2$で、1sの電子の速さは光の速さの約1/137です。速さが光に比べて小さいので、非相対論の量子力学がよく合いますが、$(v slash c)^2 approx alpha^2 approx 5 times 10^(-5)$の程度の補正が残ります。
]

#definition(title: [定義　微細構造])[
  原子のエネルギー準位が、相対論による運動エネルギーの補正とスピン軌道相互作用のために、同じ$n$の中で、$alpha^2$ほどの割合で分かれることを、#strong[微細構造]（fine structure）と呼びます。単位のない数
  $ alpha = e^2 / (4 pi epsilon_0 ℏ c) approx 1 / 137 $
  を、微細構造定数（fine-structure constant）と呼びます。
]

#step(2, [運動エネルギーの相対論の補正])[
  運動エネルギーは、エネルギー運動量関係から静止エネルギー$m_e c^2$を引いたものです。$x = p^2 slash (m_e^2 c^2)$とおき、#h(1.2pt)$sqrt(1 + x) = 1 + x slash 2 - x^2 slash 8 + dots$（#box[第2巻第4節]）から
  $ sqrt(p^2 c^2 + m_e^2 c^4) - m_e c^2 = m_e c^2 (sqrt(1 + x) - 1) = p^2 / (2 m_e) - p^4 / (8 m_e^3 c^2) + dots $
  です。はじめの項が、これまで使ってきた運動エネルギーです。次の項を摂動とみなして
  $ hat(H)_"rel" = -(hat(p)^4) / (8 m_e^3 c^2) $
  とおきます。$p^2 slash (2 m_e)$との比は$p^2 slash (4 m_e^2 c^2)$で、$(v slash c)^2$の程度、つまり$alpha^2$の程度です。
]

#step(3, [縮退した状態のどれから出発するか])[
  $n$を決めた状態は、$l$、$m_l$、$m_s$の組み合わせで$2 n^2$~個あり、すべて同じエネルギーです。$hat(H)_"rel"$は回転させても変わらず、スピンにもよらないので、$hat(bold(L))$と$hat(bold(S))$のどの成分とも交換します。

  $hat(H)_"SO"$は$hat(J)^2$、$hat(J)_z$、$hat(L)^2$、$hat(S)^2$と交換します。そこで、#box[第43巻第5節]と同じく、$l$と$j$と$m_j$を決めた状態$|n, l, j, m_j chevron.r$を出発点に選びます。

  これらは$hat(H)_0$とも、2~つの摂動とも交換する演算子の組の固有値ですべて区別できるので、2~つの摂動はどちらも対角になり、1#sym.wj;次の補正はそれぞれの期待値です。
]

#part[相対論の補正]

#step(4, [$hat(p)^4$の期待値を、ポテンシャルで書く])[
  $hat(H)_0 = hat(p)^2 slash (2 m_e) + V$なので、$hat(H)_0$の固有状態では$hat(p)^2 |psi chevron.r = 2 m_e (E_n - V) |psi chevron.r$です。$hat(p)^2$はエルミートなので
  $ chevron.l psi|hat(p)^4|psi chevron.r = chevron.l hat(p)^2 psi|hat(p)^2 psi chevron.r = 4 m_e^2 chevron.l psi|(E_n - V)^2|psi chevron.r $
  です。よって、1#sym.wj;次の補正は
  $ E_"rel" = -1 / (8 m_e^3 c^2) times 4 m_e^2 chevron.l (E_n - V)^2 chevron.r = -1 / (2 m_e c^2) (E_n^2 - 2 E_n chevron.l V chevron.r + chevron.l V^2 chevron.r) $
  です。$V = -k slash r$（$k = e^2 slash (4 pi epsilon_0)$）なので、$chevron.l 1 slash r chevron.r$と$chevron.l 1 slash r^2 chevron.r$がわかれば計算できます。
]

#step(5, [パラメータで微分して、期待値を求める])[
  ハミルトニアンがパラメータ$lambda$をふくみ、$hat(H)(lambda) |psi chevron.r = E(lambda) |psi chevron.r$（$chevron.l psi|psi chevron.r = 1$）とします。$E = chevron.l psi|hat(H)|psi chevron.r$を$lambda$で微分すると、#h(1.2pt)$|psi chevron.r$の変化の項は$E times (upright(d) slash upright(d) lambda) chevron.l psi|psi chevron.r = 0$にまとまるので、ヘルマン-ファインマンの定理（Hellmann-Feynman theorem）
  $ (dif E) / (upright(d) lambda) = chevron.l psi|(partial hat(H)) / (partial lambda)|psi chevron.r $
  です。水素原子で$k$をパラメータとみます。$E_"R" = m_e k^2 slash (2 ℏ^2)$なので
  $ E_n = -(m_e k^2) / (2 ℏ^2 n^2), quad (partial hat(H)) / (partial k) = -1 / r, quad chevron.l 1 / r chevron.r = -(dif E_n) / (upright(d) k) = (m_e k) / (ℏ^2 n^2) = 1 / (n^2 a_0) $
  です（$a_0 = ℏ^2 slash (m_e k)$）。次に、動径方程式の$l$をパラメータとみます。$n_r$を決めたまま$l$を変えると
  $ E = -(m_e k^2) / (2 ℏ^2 (n_r + l + 1)^2), quad (partial hat(H)) / (partial l) = (ℏ^2 (2 l + 1)) / (2 m_e r^2) $
  です。$n = n_r + l + 1$として
  $ (m_e k^2) / (ℏ^2 n^3) = (ℏ^2 (2 l + 1)) / (2 m_e) chevron.l 1 / r^2 chevron.r, quad chevron.l 1 / r^2 chevron.r = 1 / (n^3 (l + 1 slash 2) a_0^2) $
  です（$l$は整数ですが、動径方程式とその解は$l$を連続な数にしても同じ形なので、微分できます）。
]

#step(6, [相対論の補正の結果])[
  $E_n = -k slash (2 n^2 a_0)$なので、ステップ5の結果から
  $ chevron.l V chevron.r = -k / (n^2 a_0) = 2 E_n, quad chevron.l V^2 chevron.r = k^2 / (n^3 (l + 1 slash 2) a_0^2) = (4 n) / (l + 1 slash 2) E_n^2 $
  です。ステップ4の式に入れると、かっこの中は$E_n^2 - 4 E_n^2 + 4 n E_n^2 slash (l + 1 slash 2)$なので
  $ E_"rel" = -(E_n^2) / (2 m_e c^2) ((4 n) / (l + 1 slash 2) - 3) $
  です。いつも負で、$l$が小さいほど大きく下がります。原子核の近くまで来る$l$の小さい状態ほど、速い電子の割合が大きいからです。
]

#part[スピン軌道相互作用を合わせる]

#step(7, [$1 slash r^3$の期待値])[
  スピン軌道相互作用には、$1 slash r^3$の期待値が要ります。$l >= 1$では、$u = r R$は原点で$r^(l + 1)$のように0になります。動径方程式を
  $ u'' = (2 m_e) / ℏ^2 (V_"eff" - E) u, quad V_"eff" = (ℏ^2 l (l + 1)) / (2 m_e r^2) - k / r $
  と書き、両辺に$u'$をかけて$0$から$infinity$まで積分します。左辺は$[u'^2 slash 2]_0^infinity = 0$です（$l >= 1$では$u'(0) = 0$）。

  右辺は、$u u' = (u^2)' slash 2$として部分積分すると、両端の項が0なので、#h(1.2pt)$-(m_e slash ℏ^2) integral u^2 V'_"eff" dif r$です。よって$V'_"eff"$の期待値は0で
  $ chevron.l -(ℏ^2 l (l + 1)) / (m_e r^3) + k / r^2 chevron.r = 0, quad chevron.l 1 / r^3 chevron.r = (m_e k) / (ℏ^2 l (l + 1)) chevron.l 1 / r^2 chevron.r = 1 / (n^3 l (l + 1 slash 2)(l + 1) a_0^3) $
  です。2pでは$1 slash (8 times 1 times (3 slash 2) times 2 thin a_0^3) = 1 slash (24 a_0^3)$で、#box[第43巻]の値と同じです。
]

#step(8, [スピン軌道相互作用の補正])[
  #box[第43巻第5節]の結果は
  $ E_"SO" = chevron.l xi chevron.r ℏ^2 / 2 (j (j + 1) - l (l + 1) - 3 / 4), quad chevron.l xi chevron.r = k / (2 m_e^2 c^2) chevron.l 1 / r^3 chevron.r $
  です。$ℏ^2 = m_e k a_0$と$k^2 slash a_0^2 = 4 n^4 E_n^2$を使うと
  $ chevron.l xi chevron.r ℏ^2 = (k ℏ^2) / (2 m_e^2 c^2 n^3 l (l + 1 slash 2)(l + 1) a_0^3) = (2 n E_n^2) / (m_e c^2 l (l + 1 slash 2)(l + 1)) $
  です。$j = l + 1 slash 2$では$j (j + 1) - l (l + 1) - 3 slash 4 = l$なので
  $ E_"SO" = (n E_n^2) / (m_e c^2 (l + 1 slash 2)(l + 1)) quad (j = l + 1 slash 2, med l >= 1) $
  です。$j = l - 1 slash 2$では、かっこの中が$-(l + 1)$なので、$E_"SO" = -n E_n^2 slash (m_e c^2 l (l + 1 slash 2))$です。
]

#step(9, [足すと、$l$が消える])[
  $l >= 1$の$j = l + 1 slash 2$で2~つを足します。#h(1.2pt)$-E_n^2 slash (2 m_e c^2)$でくくると
  $ E_"rel" + E_"SO" = -(E_n^2) / (2 m_e c^2) ((4 n) / (l + 1 slash 2) - (2 n) / ((l + 1 slash 2)(l + 1)) - 3) $
  です。かっこの中のはじめの2~つの項を通分すると
  $ (4 n (l + 1) - 2 n) / ((l + 1 slash 2)(l + 1)) = (4 n (l + 1 slash 2)) / ((l + 1 slash 2)(l + 1)) = (4 n) / (l + 1) $
  なので
  $ E_"rel" + E_"SO" = -(E_n^2) / (2 m_e c^2) ((4 n) / (l + 1) - 3) $
  です。$l + 1 = j + 1 slash 2$なので、結果は$j$だけで書けます。$j = l - 1 slash 2$でも同じ形になります（確認問題1.2）。$E_n^2 slash (2 m_e c^2) = abs(E_n) alpha^2 slash (4 n^2)$を使って書き直すと、次の定理になります。
]

#theorem(title: [定理　水素原子の微細構造])[
  相対論による運動エネルギーの補正とスピン軌道相互作用を1#sym.wj;次の摂動で足すと、水素原子の$l >= 1$の準位は
  $ E_(n j) = E_n [1 + alpha^2 / n^2 (n / (j + 1 slash 2) - 3 / 4)] $
  です。準位は$n$と$j$だけで決まり、$l$にはよりません。
]

#readeq[
  - #strong[大きさ]：補正は$E_n$の$alpha^2 slash n^2$~倍ほどで、$n$が大きいほど急に小さくなります。
  - #strong[$j$による違い]：$j$が大きいほど$n slash (j + 1 slash 2)$が小さく、下がり方が小さいので、$j$の大きい準位が上にあります。
  - #strong[残る縮退]：$j$が同じなら$l$が違っても同じ高さです。たとえば2s#sub[1/2]と2p#sub[1/2]は同じ準位です（図1.1、図1.2）。
  - #strong[$l = 0$]：s状態では$E_"SO" = 0$で、$E_"rel"$だけでは定理の式になりません。ダーウィン項（Darwin term）と呼ばれるもう1~つの小さな項を足すと、$j = 1 slash 2$として定理の式になります（深追い注意）。
]

#zu("1.1", fig11, [水素原子の(a) $n = 2$と(b) $n = 3$の微細構造。破線はボーアの準位$E_n$、青は定理の準位で、縦は$E_n$からのずれ（μeV）。目盛りは(a)と(b)で違う。$j$が同じ準位は、$l$が違っても同じ高さにある。])

#example("read-1",split:false,title: [水素の$n = 2$の微細構造])[
  $E_2 = -3.40$~eV、$alpha^2 approx 5.33 times 10^(-5)$なので、$E_2 alpha^2 slash 4 approx -4.53 times 10^(-5)$~eVです。定理の式から
  $ j = 1 / 2 : E_2 alpha^2 / 4 (2 - 3 / 4) approx -5.66 times 10^(-5) "eV", quad j = 3 / 2 : E_2 alpha^2 / 4 (1 - 3 / 4) approx -1.13 times 10^(-5) "eV" $
  だけ、ボーアの準位から下がります。2p#sub[3/2]と、2s#sub[1/2]・2p#sub[1/2]の間隔は$4.53 times 10^(-5)$~eVで、振動数$Delta E slash h approx 1.09 times 10^10$~Hz（約11~GHz）のマイクロ波に当たります。

  これは#box[第43巻]のスピン軌道相互作用だけで求めた2pの分かれ幅と同じです。相対論の補正は2p#sub[3/2]と2p#sub[1/2]で同じだけ下げるので、2~つの差は変わらないからです。図1.2は、3~つの準位の補正の内訳です。
]

#zu("1.2", fig12, [水素の$n = 2$の3~つの準位での補正の内訳。単位は$abs(E_2) alpha^2 slash 16 approx 1.13 times 10^(-5)$~eV。2p#sub[1/2]では相対論の補正$-7 slash 3$とスピン軌道相互作用$-8 slash 3$の和が$-5$、2s#sub[1/2]では相対論の補正$-13$にダーウィン項$+8$を足して$-5$になり、2~つは同じ高さになる。])

#stuck[
  #qa(
    [2~つの補正を、別々に計算して足してよいのですか。],
    [1#sym.wj;次の摂動では、補正は摂動の期待値なので、摂動が2~つの和なら、補正もそれぞれの期待値の和です。ただし、2~つの摂動がどちらも対角になる共通の出発点（#h(1.2pt)$|n, l, j, m_j chevron.r$）を選んでおくことが必要です（ステップ3）。],
  )
  #qa(
    [ステップ5で、整数の$l$で微分してよいのですか。],
    [動径方程式は、$l (l + 1)$を、ただの数のパラメータとしてふくむ方程式です。その数を連続に変えても、解と固有値$-m_e k^2 slash (2 ℏ^2 (n_r + l + 1)^2)$の形は変わりません。微分の結果を整数の$l$で使えば、期待値が求まります。2pで確かめると、$chevron.l 1 slash r^2 chevron.r = 1 slash (12 a_0^2)$になります（確認問題1.2）。],
  )
]

#misread[
  「微細構造は、スピン軌道相互作用だけで決まる」というのは誤りです。相対論による運動エネルギーの補正も同じ$alpha^2$の大きさで、2~つを足して初めて、準位が$n$と$j$だけで決まる形になります。

  2p#sub[3/2]と2p#sub[1/2]の差だけを見ると、相対論の補正は消えるので、スピン軌道相互作用だけで決まるように見えます。
]

#summary[相対論の補正とスピン軌道相互作用は、どちらも水素の低い準位では結合エネルギーの$alpha^2$~倍程度です。$alpha approx 1 slash 137$です。\ 2~つを足すと、水素原子の準位は$n$と$j$だけで決まります。]

#part[確認問題]

#exercise("s1.1", [1.1])[
  微細構造定数と、補正の大きさを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$a_0 = ℏ slash (alpha m_e c)$を示し、$m_e c^2 = 511$~keVと$ℏ c = 197.3$~#box[eV·nm]から$a_0$を求めなさい。また、$a_0$の範囲にいる電子の運動量を$ℏ slash a_0$ほどとみて、電子の速さが光の速さの$alpha$~倍ほどになることを確かめなさい。],
    [(2)　1sの相対論の補正$E_"rel"$を、$alpha^4 m_e c^2$の何倍か答え、eVで求めなさい。],
    [(3)　ヘリウムのイオン$"He"^+$（電子1~つ、原子核の電荷$2 e$）では、$k$が$2 e^2 slash (4 pi epsilon_0)$になります。定理の補正$E_(n j) - E_n$は、水素の何倍になりますか。$"He"^+$の2p#sub[3/2]と2p#sub[1/2]の間隔を振動数で答えなさい。],
  )
]

#exercise("s1.2", [1.2])[
  期待値の公式と、$j = l - 1 slash 2$の場合を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2pの動径関数$R_(2 1) = a_0^(-3 slash 2) rho ee^(-rho slash 2) slash (2 sqrt(6))$（$rho = r slash a_0$）を使って、$chevron.l 1 slash r chevron.r = 1 slash (4 a_0)$、$chevron.l 1 slash r^2 chevron.r = 1 slash (12 a_0^2)$を確かめなさい。],
    [(2)　$j = l - 1 slash 2$のとき、$E_"rel" + E_"SO" = -(E_n^2 slash (2 m_e c^2))(4 n slash (j + 1 slash 2) - 3)$になることを示しなさい。],
    [(3)　$n = 3$の準位3s#sub[1/2]、3p#sub[1/2]、3p#sub[3/2]、3d#sub[3/2]、3d#sub[5/2]のボーアの準位からのずれを、μeVで求めなさい。],
  )
]

#exercise("s1.3", [1.3])[
  水素の赤い線（$n = 3$から$n = 2$への遷移、波長656~nm）の微細構造を調べます。電気双極子遷移では$Delta l = plus.minus 1$に加えて、$Delta j = 0, plus.minus 1$が必要です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$n = 3$の準位から$n = 2$の準位への、許される遷移をすべて挙げなさい。],
    [(2)　(1)の遷移で出る光のエネルギーは、何通りありますか。いちばん高いものといちばん低いものの差を、μeVとGHzで求めなさい。],
    [(3)　(2)の差は、光のエネルギー（1.89~eV）の何倍ですか。$alpha^2$とくらべなさい。],
  )
]

#deepdive[
  ステップ9で$l = 0$を除いたのは、s状態でもう1~つ、ダーウィン項と呼ばれる項が加わるからです。

  ディラック方程式を非相対論の極限まで近似すると、運動エネルギーの補正とスピン軌道相互作用（トーマス因子もふくめて）とともに、原子核の位置での確率密度に比例する項が出てきます（#box[第50巻第6節]「非相対論極限」）。

  水素の$n s$では、その大きさは$E_n^2 slash (2 m_e c^2) times 4 n$で、$E_"rel"$に足すと定理の式（$j = 1 slash 2$）になります。ディラック方程式を水素原子で厳密に解くと、定理の式をさらに高い次まで正しくした結果が得られ、やはり$n$と$j$だけで決まります（ゾンマーフェルトは1916~年、古い量子論で同じ式を出していました）。

  ところが、1947~年にラムとレザフォードは、2s#sub[1/2]が2p#sub[1/2]より約1058~MHzだけ高いことをマイクロ波で測りました（ラムシフト）。

  これは、電磁場そのものの量子のゆらぎによるもので、量子電磁力学で説明されます（#box[第51巻第5節]「光子」の深追い注意）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電子の速さが光の$alpha$~倍ほどで、補正が$alpha^2$の大きさになることを説明できる], [ステップ1・2、定義（微細構造）、確認問題1.1(1)]),
  ([相対論の補正を1#sym.wj;次の摂動で求められる], [ステップ3〜6、手が止まりやすいところ、確認問題1.1(2)・1.2(1)]),
  ([スピン軌道相互作用と合わせ、準位が$n$と$j$で決まることを導ける], [ステップ7〜9、定理、式を読む、#study-ref("read-1")[解説例「水素の$n = 2$の微細構造」]、図1.1・1.2、よくある誤解、確認問題1.1(3)・1.2(2)(3)・1.3]),
)

#nextsec([第2節　超微細構造])[
  原子核のスピンがつくる磁気モーメントと電子のスピンの相互作用で、準位がさらに細かく分かれることを調べ、水素の21~cmの電波を導きます。
]
]
