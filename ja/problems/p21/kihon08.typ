#import "/template/companion.typ": *
// 本編との違い：確認問題7.2 は、φ = 0 で始まる一様な電荷密度の場を、与えられた χ で移す。到達テスト7(4) は電荷のない場所。ここは止まった点電荷で、χ も自分で求め、原点の電荷がポテンシャルの方程式のどこに現れるかを、A の流束で確かめる。
#problem([8], level: "kihon", title: [止まった電荷を、$phi = 0$ で書く], fuda: "21-6, 21-7", time: [15分], types: ([説明],))[
  原点に、点電荷 $q$ が止まっています。まわりの場は、原点からの距離を $r$、原点から外へ向かう単位ベクトルを $hat(bold(r))$ として
  $ bold(E) = q / (4 pi epsilon_0 r^2) hat(bold(r)), quad bold(B) = bold(0) $
  です。電場と磁場は、ポテンシャルから $bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$ で求まります。ふつうは、この場を $phi = q \/ (4 pi epsilon_0 r)$、$bold(A) = bold(0)$ で表します。この問題では、同じ場を、$phi = 0$ のままで表します。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$phi = 0$ とし、時刻0では $bold(A) = bold(0)$ とします。上の電場を表す $bold(A)$ を求めなさい。求めた $bold(A)$ から、電場と磁場を計算し直して、もとの場にもどることも確かめなさい。],
    [(2)　ふつうのポテンシャルから (1) のポテンシャルへ移るゲージ変換
      $ bold(A)' = bold(A) + nabla chi, quad phi' = phi - (partial chi) / (partial t) $
      の $chi$ を求めなさい。],
    [(3)　ガウスの法則をポテンシャルで書くと、$nabla^2 phi + partial (op("div") bold(A)) \/ partial t = -rho \/ epsilon_0$ です。原点を囲む閉じた面を通る $bold(A)$ の流束を求め、この式が、電荷のある原点も含めて成り立つことを確かめなさい。また、$bold(A)$ の大きさは時間とともに増え続けます。何も変わらない場を表しているのに、これで困らない理由を説明しなさい。],
  )
]
