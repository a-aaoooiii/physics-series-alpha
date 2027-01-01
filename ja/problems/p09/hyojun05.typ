#import "/template/companion.typ": *
// 本編との違い：第4節 ステップ6と確認問題4.4 は、できあがった回転行列をエルミート行列で書き直し、固有値の大きさが1だと確かめる。確認問題6.4 は級数で指数関数を求める。ここは逆に、「大きさを変えない」という条件だけから A = −iH の形を導き、その見方で、うなり（第7節 ステップ4）を複素振幅の2成分の動きとして読み直す。

#problem([5], level: "hyojun", title: [大きさを変えない変化は、どんな行列から来るか], fuda: "9-4, 9-6", time: [35分], types: ([説明],))[
  成分が複素数の $n$ 個の量を並べたベクトル $bold(z)(t)$ が
  $ bold(z)' = A bold(z) $
  に従って変わるとします（$'$ は時刻での微分）。$A$ は、時刻によらない $n$ 行 $n$ 列の複素数の行列です。$chevron.l bold(z), bold(w) chevron.r$ はエルミート内積（左のベクトルの成分の共役をとる）で、$bold(z)$ の大きさ $abs(bold(z))$ を $abs(bold(z))^2 = chevron.l bold(z), bold(z) chevron.r$ で決めます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$abs(bold(z))^2$ の時刻での微分が、次の式になることを示しなさい。
      $ (abs(bold(z))^2)' = chevron.l bold(z), (A + A^dagger) bold(z) chevron.r $],
    [(2)　「どんな $bold(z)(0)$ から始めても、$abs(bold(z))$ が時間によらない」ことと、「エルミート行列 $H$ を使って $A = -ii H$ と書ける」ことが同じであることを、両方の向きについて示しなさい。],
    [(3)　$A = -ii H$ のとき、$A$ の固有値の実部がすべて0であることと、$upright(e)^(A t) = upright(e)^(-ii H t)$ がユニタリ行列であることを示しなさい。],
    [(4)　同じ2つの振り子を、弱いばねでつなぎます。2つの基準振動の角振動数を $omega_1 < omega_2$ とし、$overline(omega) = (omega_1 + omega_2) \/ 2$、$delta = (omega_2 - omega_1) \/ 2$ とおきます。振れの角を $theta_j = op("Re") [z_j (t) upright(e)^(-ii overline(omega) t)]$（$j = 1, 2$）と書くと、ゆっくり変わる複素振幅 $z_1$、$z_2$ は、次の式に従うように選べます（使ってかまいません）。
      $ z'_1 = ii delta z_2, quad z'_2 = ii delta z_1 $
      $A = -ii H$ となる $H$ を書き、その固有値と固有ベクトルを使って、$bold(z)(0) = (theta_0, 0)$（$theta_0$ は正の数）から始まる $bold(z)(t)$ を求めなさい。$abs(z_1)^2$ と $abs(z_2)^2$ はどう変わりますか。(2) で示したことは、この動きでは何を意味しますか。],
  )
]
