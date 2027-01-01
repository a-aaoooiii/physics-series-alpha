#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：⟨x⟩ ± σ_x の帯。左 A・C（⟨x⟩ = 0、σ = √3.5 = 1.871）、右 B（⟨x⟩ = √6 cos ωt、σ = 1/√2 = 0.707）。横は ωt（0〜2π）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.72, 0.5)
  let tp = 2 * calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, f, s, col, fil, ttl) = {
    let up = range(0, 101).map(i => { let q = tp * i / 100; (ox + q * sx, (f(q) + s) * sy) })
    let dn = range(0, 101).map(i => { let q = tp * (100 - i) / 100; (ox + q * sx, (f(q) - s) * sy) })
    line(..up, ..dn, close: true, fill: fil, stroke: none)
    line((ox - 0.1, 0), (ox + tp * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -3.6 * sy), (ox, 3.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line(..up, stroke: (paint: col, thickness: 0.6pt))
    line(..dn, stroke: (paint: col, thickness: 0.6pt))
    line(..range(0, 101).map(i => { let q = tp * i / 100; (ox + q * sx, f(q) * sy) }), stroke: (paint: col, thickness: 1.4pt))
    for k in (-2, 2) {
      line((ox - 0.05, k * sy), (ox + 0.05, k * sy), stroke: st)
      content((ox - 0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    content((ox - 0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
    line((ox + tp * sx, -0.06), (ox + tp * sx, 0.06), stroke: st)
    line((ox + tp / 2 * sx, -0.06), (ox + tp / 2 * sx, 0.06), stroke: st)
    content((ox + tp * sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((ox + tp * sx, -3.45 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$T$])
    content((ox + tp / 2 * sx, -3.45 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$T \/ 2$])
    line((ox + tp * sx, -3.35 * sy), (ox + tp * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((ox + tp / 2 * sx, -3.35 * sy), (ox + tp / 2 * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((ox, 3.95 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$x \/ ell$])
    content((ox + tp / 2 * sx, 3.95 * sy), anchor: "south", lab(size: 8.5pt, fill: col, ttl))
  }
  panel(0, q => 0, calc.sqrt(3.5), c.blue, c.blue-l, [A・C])
  panel(6.3, q => calc.sqrt(6) * calc.cos(q), 1 / calc.sqrt(2), c.orange, c.orange-l, [B])
})

#solution([10], level: "kihon", title: [期待値がそろった3つの振動子], aim: [位置の期待値を動かすのはエネルギーの大きさではなく、となりどうしの準位の重ね合わせであることを見きわめること。], fuda: "40-9, 40-10", back: [第9節の生成消滅演算子と位置の行列要素、第10節のコヒーレント状態])[
  #plan[$hat(a)$ は $n$ を1つ、$hat(a)^2$ は2つ下げます。A では、下げた状態がもとの状態と直交するので、どちらの期待値も0です。C では、$|0 chevron.r$ と $|6 chevron.r$ が6段も離れているので、1段や2段の移動ではつながりません。B は $hat(a)$ の固有状態なので、$hat(a)$ を数 $alpha$ に置きかえるだけです。]
  #solve[
    #strong[(1)]　A では $n = 3$ が確実に出るので、期待値3、標準偏差0です。B の $n$ はポアソン分布で、期待値は $|alpha|^2 = 3$、標準偏差は $|alpha| = sqrt(3)$ です。C では0と6が半分ずつ出るので、期待値は3、ずれはどちらも3なので、標準偏差も3です。
    #kotae[$chevron.l N chevron.r$ はどれも3。$sigma_n$ は、A が0、B が $sqrt(3)$、C が3。]

    #strong[(2)]　#strong[A とC。]A では、$hat(a) |3 chevron.r$ は $|2 chevron.r$ の、$hat(a)^2 |3 chevron.r$ は $|1 chevron.r$ の数倍で、どちらも $|3 chevron.r$ と直交します。C でも、$hat(a)$ をかけると $|5 chevron.r$、$hat(a)^2$ をかけると $|4 chevron.r$ の数倍になり、$|0 chevron.r$ とも $|6 chevron.r$ とも直交します。そこで $chevron.l a chevron.r = chevron.l a^2 chevron.r = 0$ で、共役の $hat(a)^dagger$、$(hat(a)^dagger)^2$ の期待値も0です。残るのは $2 hat(N) + 1$ だけなので
    $ chevron.l x chevron.r_t = 0, quad chevron.l x^2 chevron.r_t = ell^2 / 2 (2 times 3 + 1) = 7 / 2 ell^2 $
    で、時間によりません。

    #strong[B。]$chevron.l a chevron.r_t = sqrt(3) ee^(-ii omega t)$、$chevron.l a^2 chevron.r_t = 3 ee^(-2 ii omega t)$ です。共役を足すと、それぞれ $2 sqrt(3) cos omega t$、$6 cos 2 omega t$ なので
    $ chevron.l x chevron.r_t = ell / sqrt(2) dot 2 sqrt(3) cos omega t = sqrt(6) ell cos omega t $
    $ chevron.l x^2 chevron.r_t = ell^2 / 2 (6 cos 2 omega t + 7) = ell^2 (1 / 2 + 6 cos^2 omega t) $
    です（$cos 2 omega t = 2 cos^2 omega t - 1$）。$cos^2 omega t$ の1周期の平均は $1 \/ 2$ なので、$chevron.l x^2 chevron.r_t$ の平均は $ell^2 (1 \/ 2 + 3) = 7 ell^2 \/ 2$ で、A・C と同じです。
    #kotae[A・C：$chevron.l x chevron.r_t = 0$、$chevron.l x^2 chevron.r_t = 7 ell^2 \/ 2$。\ B：$chevron.l x chevron.r_t = sqrt(6) ell cos omega t$、$chevron.l x^2 chevron.r_t = ell^2 (1 \/ 2 + 6 cos^2 omega t)$。1周期の平均はどれも $7 ell^2 \/ 2$。]

    #strong[(3)]　標準偏差は $sigma_x^2 = chevron.l x^2 chevron.r_t - chevron.l x chevron.r_t^2$ から求めます。A・C では $sigma_x = sqrt(7 \/ 2) ell approx 1.9 ell$ です。B では $6 cos^2 omega t$ が打ち消し合って、$sigma_x = ell \/ sqrt(2) approx 0.71 ell$ です。どれも時間によりません。
    #zu([1], fig-k10, [$chevron.l x chevron.r_t$（太い線）と、上下に $sigma_x$ ずつの帯。左はA・C、右はB。])
    #kotae[図1。A・C は $plus.minus 1.9 ell$ の動かない帯。\ B は $plus.minus 0.71 ell$ の細い帯が、$plus.minus sqrt(6) ell approx plus.minus 2.4 ell$ のあいだを往復する。]

    #strong[(4)]　3つの状態のエネルギーの期待値は、どれも $3.5 ℏ omega$ です。同じエネルギーなのに、往復するのは B だけなので、エネルギーの大きさだけでは決まりません。

    $hat(x)$ は、$|n chevron.r$ を $|n - 1 chevron.r$ と $|n + 1 chevron.r$ にだけ移します。状態を $sum_n c_n |n chevron.r$ と書くと、$chevron.l x chevron.r$ に残るのは、となりどうしの係数の積 $c_n^* c_(n + 1)$ をふくむ項だけです。この項には、2つの準位の位相の差 $ee^(-ii omega t)$ がかかるので、角振動数 $omega$ で振動します。となりどうしの $n$ がそろって入っている組が1つもなければ、$chevron.l x chevron.r$ は0のままです。

    A は1つの準位だけ、C は6段離れた2つの準位だけなので、となりどうしの組がありません。B には、いろいろな $n$ が続けて入っていて、となりどうしの組がたくさんあります。
    #kotae[同じ $3.5 ℏ omega$ でも、A・C は往復しない。\ $hat(x)$ は $n$ を1つしか変えないので、$chevron.l x chevron.r$ が動くには、となりどうしの $n$ の組が要る。]
  ]
  #verify(
    limit: [B の $|alpha|$ を大きくすると、振幅は $sqrt(2) |alpha| ell$ と大きくなりますが、帯の幅は $0.71 ell$ のままです。帯は細い線に見え、古典的なばねにつけた、点のようなおもりの動きに近づきます。],
    number: [零点エネルギーをのぞいた $3 ℏ omega$ をもつ古典的なばねの振幅を $x_0$ とすると、$m omega^2 x_0^2 \/ 2 = 3 ℏ omega$ から $x_0 = sqrt(6) ell$ で、B の振幅と一致します。また、B では $chevron.l x^2 chevron.r_t$ が $t = 0$ で $6.5 ell^2$、$T \/ 4$ で $0.5 ell^2$ となり、まんなかを通るときには、広がりの分だけが残ります。],
  )
  #pitfall[
    #slip([C も2つの準位の重ね合わせなので、$chevron.l x chevron.r$ が角振動数 $6 omega$ で振動すると考える], [位相の差はたしかに $6 omega t$ ですが、$chevron.l 0|hat(x)|6 chevron.r = 0$ なので、その項は $chevron.l x chevron.r$ に入りません。], [C は偶関数どうしの重ね合わせです。確率密度はいつも左右対称なので、$chevron.l x chevron.r$ は0でなければなりません。])
    #slip([B の帯の幅を、時間平均した $chevron.l x^2 chevron.r$ から $sqrt(7 \/ 2) ell$ とする], [標準偏差は、同じ時刻の $chevron.l x^2 chevron.r_t - chevron.l x chevron.r_t^2$ で決まります。時間平均には、往復の動きの分 $3 ell^2$ がまざっています。], [基底状態の広がりは $ell \/ sqrt(2)$ で、コヒーレント状態はそれを広げずに動かした波束です。$1.9 ell$ では大きすぎます。])
  ]
  #further[C の波も、止まっているわけではありません。確率密度には $phi_0 phi_6 cos 6 omega t$ の項があり、1周期に6回、同じ形にもどります。ただし、$hat(x)^k$ は $n$ を多くても $k$ 段しか変えないので、$chevron.l x^5 chevron.r$ までの期待値には、動きがまったく現れません。期待値と標準偏差が止まっていても、状態が止まっているとは言えません。]
]
