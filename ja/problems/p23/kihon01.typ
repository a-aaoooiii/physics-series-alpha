#import "/template/companion.typ": *
// 本編との違い：第1節の導出と確認問題1.1・1.3、到達テスト1(1) は、正しい法則（電荷や電流のある場合も）から波動方程式を導く。ここは変位電流の項を1つはずした法則を調べ、かたまりの電場が進めなくなることと、切れたつながりを見る。第21巻 第2節・確認問題2.3 は変位電流を導体やソレノイドの電流と比べる。ここは同じ振幅の電場で、光と 50 Hz を比べる。
#problem([1], level: "kihon", title: [もしも変位電流がなかったら], fuda: "23-1, 21-2", time: [15分], types: ([説明],))[
  電荷も電流もない真空の中で、アンペール-マクスウェルの法則から変位電流の項をはずした「もしもの法則」
  $ op("div") bold(E) = 0, quad op("div") bold(B) = 0, quad op("rot") bold(E) = -(partial bold(B)) / (partial t), quad op("rot") bold(B) = bold(0) $
  を考えます。本当の法則と違うのは最後の式だけで、本当の法則では $op("rot") bold(B) = (1 \/ c^2) partial bold(E) \/ partial t$ です。場はなめらかに変わるとします。回転の回転の公式 $op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ は、使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　もしもの法則から $nabla^2 bold(E) = bold(0)$ を導きなさい。本当の法則では、右辺は0ではなく $(1 \/ c^2) partial^2 bold(E) \/ partial t^2$ です。この違いは、導き方のどこで生まれますか。],
    [(2)　電場が $bold(E) = E_y (x, t) bold(e)_y$ の形で、どの時刻でも、$x -> infinity$ と $x -> -infinity$ の両方で $E_y -> 0$ とします。もしもの法則では、$E_y$ がどこでも0になることを示しなさい。また、本当の法則では、どんな形の関数 $f$ でも、$E_y = f(x - c t)$、$B_z = f(x - c t) \/ c$（ほかの成分は0）が解になることを確かめなさい。もしもの法則で切れたのは、電場と磁場のどのつながりですか。],
    [(3)　電場 $E_0 cos omega t$（$E_0 = 1.0 times 10^3$~V/m）の、変位電流の密度 $epsilon_0 partial E \/ partial t$ の振幅を、振動数 $5.0 times 10^14$~Hz の光と、50 Hz の交流のそれぞれについて求めなさい（$epsilon_0 = 8.85 times 10^(-12) space "C"^2\/("N·m"^2)$）。その結果を使って、ゆっくり変わる電流の実験では変位電流に気づきにくい理由を説明しなさい。],
  )
]
