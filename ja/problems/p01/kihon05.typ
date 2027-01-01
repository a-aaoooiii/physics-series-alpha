#import "/template/companion.typ": *
// 本編との違い：例題「部分積分を使う」・確認問題6.2・到達テスト4(2) は、被積分関数が t ×（1次式）^n で、部分積分の F' がそのまま積分できる。ここは F' = t√(1 + t²) の原始関数を置換積分で作ってから部分積分に入る2段の組み合わせで、置換の側も t³ = t²·t と分けて、t² を u で書き直す。
#problem([5], level: "kihon", title: [部分積分で解き、置換積分で確かめる], fuda: "1-6", time: [15分])[
  定積分
  $ I = integral_0^1 t^3 sqrt(1 + t^2) dif t $
  を、2つの方法で計算します。部分積分の式
  $ integral_a^b F'(t) G(t) dif t = [F(t) G(t)]_a^b - integral_a^b F(t) G'(t) dif t $
  は、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$t^3 sqrt(1 + t^2) = t^2 dot t sqrt(1 + t^2)$ と分けて、$G = t^2$、$F' = t sqrt(1 + t^2)$ として、部分積分で $I$ を求めなさい。$F$ は、$u = 1 + t^2$ とおく置換積分で見つけなさい。],
    [(2)　はじめから $u = 1 + t^2$ と置換して $I$ を求め、(1) と一致することを確かめなさい。$t^2 = u - 1$ を使います。],
  )
]
