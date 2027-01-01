#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：体積一定の理想気体のUとS（U = U₀ exp(S/C_V)、SはC_Vを単位、UはU₀ を単位）。
// S = 0.8と1.8での接線（傾き＝温度）。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 0.42
  let U(s) = calc.exp(s)
  xy-axes(x0: 0, x1: 2.4, y0: 0, y1: 9.5, sx: sx, sy: sy, xl: [$S$], yl: [$U$])
  fplot(U, 0, 2.2, sx: sx, sy: sy, n: 100, stroke: 1.3pt + c.blue)
  for (s0, col, name) in ((0.8, c.green, [$T_1$]), (1.8, c.orange, [$T_2$])) {
    let u0 = U(s0)
    line(((s0 - 0.35) * sx, (u0 - 0.35 * u0) * sy), ((s0 + 0.35) * sx, (u0 + 0.35 * u0) * sy), stroke: 1.0pt + col)
    circle((s0 * sx, u0 * sy), radius: 0.055, fill: c.ink, stroke: none)
    content(((s0 + 0.35) * sx + 0.06, (u0 + 0.35 * u0) * sy - 0.04), anchor: "north-west", lab(size: 8pt, fill: col)[傾き #name])
  }
  content((0.25 * sx, 8.6 * sy), anchor: "west", lab(size: 8pt)[体積$V$は一定])
})

#opener(no: 10, title: [基本関係式], subtitle: [内部エネルギーの変化を、状態量だけで書く])

#goals(time: [70〜90分],
  [第一法則とエントロピーから、#strong[熱力学の基本関係式] $dif U = T dif S - P dif V$を導き、不可逆な変化でも成り立つ理由を説明できる],
  [$U$を$S$と$V$の関数と見て、温度と圧力を偏微分$T = (partial U slash partial S)_V$、$P = -(partial U slash partial V)_S$で表せる],
  [基本関係式を使って、熱容量やエントロピーの変化を計算できる],
)

#prereq[第3・4・8・9節（第一法則、熱容量、エントロピー、エントロピー増大則）、第4巻第7節（全微分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第一法則$dif U = upright(d)' Q + upright(d)' W$の右辺の2つは、どちらも状態量の変化ではなく、過程によって変わる量でした。エントロピーを使うと、可逆な変化の熱は$T dif S$と表せます。

そうすると、第一法則は、状態量$U$、$S$、$V$の変化だけを結ぶ式になり、過程によらずに使えるようになります。

この式から温度と圧力を求めます。最後に、2つの系の間で熱の移動が止まる条件を導きます。

#recall(src: [第3・4・8・9節、第4巻第7節、第1巻第5節])[
  - 正の関数を体積の小さい方から大きい方まで積分すると、積分の値は正です。
  - 第一法則（第3節）：$dif U = upright(d)' Q + upright(d)' W$（$upright(d)' Q$は系に入る熱、$upright(d)' W$は外から系にする仕事）です。仕事が体積の変化によるものだけなら、準静的過程では$upright(d)' W = -P dif V$です。定積熱容量は$C_V = (partial U slash partial T)_V$で、理想気体では$dif U = C_V dif T$です（第4節）。
  - エントロピー（第8節）：状態量で、可逆な変化では$dif S = upright(d)' Q_"rev" slash T$です。$C_V$が一定の理想気体では$S(T, V) = C_V ln T + n R ln V + med "定数"$です。
  - エントロピー増大則（第9節）：断熱された系のエントロピーは減らず、不可逆な過程では増えます。
  - 全微分（第4巻第7節）：関数$f(x, y)$の小さな変化$dif f$は、$x$の変化による分と$y$の変化による分の和で、次のように書けます（右下の文字は、一定に保った変数です）。
    $ dif f = ((partial f) / (partial x))_y dif x + ((partial f) / (partial y))_x dif y $
]

#part[基本関係式]

#step(1, [可逆な変化で、熱と仕事を書き直す])[
  近い2つの平衡状態のあいだを、可逆に変えるとします。熱は$upright(d)' Q_"rev" = T dif S$、仕事は$upright(d)' W = -P dif V$なので、第一法則は
  $ dif U = T dif S - P dif V $
  になります。右辺の$T$、$S$、$P$、$V$はどれも状態量です。
]

#step(2, [不可逆な変化でも成り立つ])[
  同じ2つの平衡状態のあいだを、不可逆な過程で移るとします。$dif U$、$dif S$、$dif V$は状態量の変化なので、過程によらず、始めと終わりの状態だけで決まります。

  そのため、可逆な変化で導いた$dif U = T dif S - P dif V$は、不可逆な過程で移るときも成り立ちます。ただし、不可逆な過程では、入る熱$upright(d)' Q$が$T dif S$と、される仕事$upright(d)' W$が$-P dif V$と、それぞれ等しいとは限りません。

  いつも等しいのは、和$upright(d)' Q + upright(d)' W$と$T dif S - P dif V$です。
]

#theorem(title: [熱力学の基本関係式])[
  一定量の物質の、近い2つの平衡状態の間で
  $ dif U = T dif S - P dif V $
  が成り立ちます。これを、#strong[熱力学の基本関係式]（fundamental thermodynamic relation）と呼びます。過程が可逆か不可逆かによりません。
]

#step(3, [温度と圧力を、$U$の偏微分で書く])[
  基本関係式は、$U$を$S$と$V$の関数$U(S, V)$と見たときの全微分の形をしています。全微分
  $ dif U = ((partial U) / (partial S))_V dif S + ((partial U) / (partial V))_S dif V $
  と、$dif S$と$dif V$は別々に変えられるので、係数を比べると
  $ T = ((partial U) / (partial S))_V, quad P = -((partial U) / (partial V))_S $
  です。体積一定で$U$を$S$の関数として描くと、接線の傾きが温度です。図10.1で確かめてください。一方、エントロピー一定で$U$を$V$の関数として描くと、接線の傾きは圧力に負号を付けた値です。
]

#zu("10.1", fig101, [体積を一定にしたときの理想気体の$U$と$S$。各点の接線の傾きが温度$T = (partial U slash partial S)_V$で、$U$が大きいほど温度も高い。])

#readeq[
  - #strong[意味]：$U(S, V)$がわかれば、温度も圧力も、偏微分だけで求まります。
  - #strong[符号と単位]：$T dif S$の単位はK $times$~J/K $=$~J、$P dif V$の単位はPa $times$~m³ $=$~Jで、$dif U$と同じです。体積を一定にしてエントロピーを増やすと、$T > 0$なので$U$は増えます。
  - #strong[確かめ]：可逆な断熱変化では$dif S = 0$なので$dif U = -P dif V$で、第4節の、断熱過程でされた仕事がそのまま内部エネルギーの変化になる関係に戻ります。
]

#example("read-16",split:false,title: [理想気体の$U(S, V)$から、状態方程式を取り出す])[
  $C_V$が一定の理想気体では、第8節から$S - S_0 = C_V ln(T slash T_0) + n R ln(V slash V_0)$（$S_0$は状態$(T_0, V_0)$のエントロピー）です。$T$について解くと
  $ T = T_0 (V_0 / V)^(n R slash C_V) exp((S - S_0) / C_V) $
  なので、$U = C_V T$（足す定数は$U$の基準の選び方で決まるので、0にします）は
  $ U(S, V) = C_V T_0 (V_0 / V)^(n R slash C_V) exp((S - S_0) / C_V) $
  です。これを偏微分すると
  $ ((partial U) / (partial S))_V = U / C_V = T, quad -((partial U) / (partial V))_S = frac(n R U,C_V V) = (n R T) / V $
  です。2つ目の式の左辺は圧力です。第8節で$S$を求めるときに使った状態方程式$P V = n R T$が、$U(S,V)$の偏微分から再び得られました。
]

#stuck[
  #qa(
    [ステップ2で、不可逆な過程のとき$upright(d)' Q$と$T dif S$が等しいとは限らないのなら、どちらが大きいのですか。],
    [第9節の不等式から、熱を渡す熱源の温度を$T_"e"$として$dif S >= upright(d)' Q slash T_"e"$です。系と熱源の温度がほぼ等しければ、$upright(d)' Q <= T dif S$で、熱は$T dif S$以下で、その分、仕事$upright(d)' W$は$-P dif V$以上になります。たとえば真空への膨張では、$upright(d)' Q = 0$、$upright(d)' W = 0$ですが、$T dif S = P dif V > 0$です。],
  )
  #qa(
    [$U$を$S$と$V$の関数と見るのは、なぜですか。$T$と$V$の関数のほうが自然では。],
    [$U(T, V)$でもかまいませんが、偏微分から圧力は出てきません。たとえば理想気体では$U = C_V T$で、$V$で微分すると0です。$U(S, V)$と見ると、#study-ref("read-16")[解説例「理想気体の$U(S, V)$から、状態方程式を取り出す」]のように、温度も圧力も（状態方程式も）偏微分だけで出てきます。どの変数で見るかは目的によります。],
  )
]

#misread[
  「基本関係式$dif U = T dif S - P dif V$はどんな過程でも成り立つので、入る熱はいつも$T dif S$だ」は誤りです。可逆な変化なら入る熱は$T dif S$ですが、不可逆な変化では、そうとは限りません。

  基本関係式が過程によらないのは、熱と仕事の和が$T dif S - P dif V$に等しいからで、熱と仕事を1つずつ見ると、過程によって違います。
]

#part[基本関係式を使う]

#step(4, [エントロピーの変化を計算する])[
  基本関係式を$dif S$について解くと
  $ dif S = 1 / T dif U + P / T dif V $
  です。たとえば、理想気体では$dif U = C_V dif T$なので、$dif S = C_V dif T slash T + n R dif V slash V$となり、第8節の結果がすぐに出ます。また、体積一定で温めるときは$upright(d)' Q = upright(d) U = T dif S$なので、定積熱容量は
  $ C_V = ((partial U) / (partial T))_V = T ((partial S) / (partial T))_V $
  とも書けます。
]

#step(5, [熱をやり取りする2つの系の平衡])[
  体積が一定の2つの系1、2を、透熱壁で触れ合わせ、外側を断熱壁で囲みます。系どうしは熱だけをやり取りするので、全体の内部エネルギー$U_1 + U_2$は一定です。

  系1の内部エネルギーが$dif U_1$増えると、系2は$dif U_1$減ります。体積が一定なので、ステップ4から、全体のエントロピーの変化は
  $ dif S = (dif U_1) / T_1 - (dif U_1) / T_2 = (1 / T_1 - 1 / T_2) dif U_1 $
  です。エントロピー増大則から$dif S >= 0$なので、$T_1 < T_2$なら$dif U_1 > 0$で、エネルギーは温度の高い系2から低い系1へ移ります。

  全体のエントロピーがそれ以上増えなくなる平衡状態では、$dif U_1$の係数が0で、$T_1 = T_2$です。第1節で、触れ合わせた2つの系の変化が止まった状態を熱平衡と呼びましたが、それは、2つの系の熱力学的温度が等しい状態です。
]

#summary[熱力学の基本関係式$dif U = T dif S - P dif V$は、過程によらず成り立ちます。\ $U(S, V)$の偏微分が、温度$T$と圧力$P$を与えます。]

#exercise("E10-0", [エントロピーから圧力を読む],kind:[例題])[
物質量が一定の系で、$S=S_0+A ln(U/U_0)+B ln(V/V_0)$です。$A,B,U_0,V_0$は正の定数です。$T$と$P$を$U,V$で表し、$U$を変えずに体積を2倍にしたときの圧力とエントロピーの変化を求めてください。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　体積一定で、温度の高い熱源から熱を受け取る（不可逆な）ときも$upright(d)' Q = T dif S$となることを基本関係式から示し、$C_V = T (partial S slash partial T)_V$を導いてください。],
    [(2)　理想気体の$S(T, V) = C_V ln T + n R ln V + med "定数"$から、(1)の式で$C_V$が出てくることを確かめてください。],
  )
]

#exercise("s10.2", [10.2])[
  空洞の中の電磁波（熱放射）の内部エネルギーは、定数$b$を使って、$U(S, V) = b S^(4 slash 3) V^(-1 slash 3)$と書けることが知られています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　温度$T$と圧力$P$を、$S$と$V$で表してください。],
    [(2)　$P = U slash (3 V)$であることを示してください。],
    [(3)　1~m³あたりの内部エネルギー$U slash V$が、$T^4$に比例することを示してください。],
  )
]

#exercise("s10.3", [10.3])[
  ステップ4の式から、$(partial S slash partial V)_U = P slash T$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　断熱壁の中で、気体が真空へ広がる過程（自由膨張）では、$U$が変わらないことを、第一法則から説明してください。],
    [(2)　(1)と$(partial S slash partial V)_U = P slash T$を使って、理想気体に限らず、圧力が正のどんな気体でも、自由膨張でエントロピーが増えることを説明してください。],
  )
]

#deepdive[
  この巻では$U$を$S$と$V$の関数と見ましたが、第33巻第1節「エントロピーを基本にする」では、逆に$S$を$U$と$V$（と物質量）の関数と見て、熱力学を組み立て直します。

  また、$1 slash T = (partial S slash partial U)_V$という関係は、統計力学で温度を定義し直すときの出発点になります（第35巻第5節「温度の統計的な意味」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([基本関係式を導き、不可逆な変化でも成り立つ理由を説明できる], [ステップ1・2、定理、手が止まりやすいところ、よくある誤解、確認問題10.1]),
  ([温度と圧力を、$U(S, V)$の偏微分で表せる], [ステップ3、図10.1、式を読む、#study-ref("read-16")[解説例「理想気体の$U(S, V)$から、状態方程式を取り出す」]、確認問題10.2]),
  ([基本関係式で、熱容量やエントロピーの変化を計算できる], [ステップ4・5、第4節ステップ1、第8節ステップ5、確認問題10.1・10.3]),
)

#nextsec([第33巻　熱力学Ⅱ])[
  エントロピーを基本の関数に置き直し、温度や圧力を変数にした関数（自由エネルギー）を作って、平衡の条件と、相転移の熱力学を調べます。
]
]
