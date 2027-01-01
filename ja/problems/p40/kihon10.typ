#import "/template/companion.typ": *
// 本編との違い：確認問題10.1・10.3 と到達テスト8 は、1つのコヒーレント状態の期待値と広がりを求める。ここは ⟨N⟩ のそろった3種類の状態を並べ、何が ⟨x⟩ を動かすのかを、となりどうしの準位の重ね合わせから見きわめる。
#problem([10], level: "kihon", title: [期待値がそろった3つの振動子], fuda: "40-9, 40-10", time: [20分], types: ([作図], [説明]), newpage: true)[
  質量 $m$、角振動数 $omega$ の調和振動子（$ell = sqrt(ℏ \/ (m omega))$）を3つ用意し、時刻0に、それぞれ次の状態にします。$hat(a)$ は消滅演算子、$hat(N) = hat(a)^dagger hat(a)$ は数演算子です。
  - A：数の固有状態 $|3 chevron.r$（$hat(N) |3 chevron.r = 3 |3 chevron.r$）
  - B：コヒーレント状態 $|alpha chevron.r$（$hat(a) |alpha chevron.r = alpha |alpha chevron.r$、$alpha = sqrt(3)$）
  - C：重ね合わせ $(|0 chevron.r + |6 chevron.r) \/ sqrt(2)$

  時刻 $t$ の期待値は、$hat(a)$ を $hat(a) ee^(-ii omega t)$ に置きかえて、はじめの状態で計算できます。次の2つの式を使ってかまいません。
  $ hat(x) = ell / sqrt(2) (hat(a) + hat(a)^dagger), quad hat(x)^2 = ell^2 / 2 (hat(a)^2 + (hat(a)^dagger)^2 + 2 hat(N) + 1) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つの状態のそれぞれで、数演算子 $hat(N)$ の期待値と標準偏差 $sigma_n$ を求めなさい。],
    [(2)　3つの状態のそれぞれで、$chevron.l x chevron.r_t$ と $chevron.l x^2 chevron.r_t$ を求めなさい。また、$chevron.l x^2 chevron.r_t$ を1周期で平均した値をくらべなさい。],
    [(3)　横軸を時刻（1周期）、縦軸を $x \/ ell$ として、$chevron.l x chevron.r_t$ のまわりに、上下に標準偏差 $sigma_x$ ずつの幅をもつ帯を、3つの状態で描きなさい。],
    [(4)　「エネルギーの期待値が $ℏ omega$ にくらべて大きければ、粒子は古典的なばねのように往復する」という考えの、どこがおかしいですか。$chevron.l x chevron.r$ が動くために必要なことを、$hat(x)$ が $|n chevron.r$ をどこへ移すかから説明しなさい。],
  )
]
