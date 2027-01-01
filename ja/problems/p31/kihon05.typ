#import "/template/companion.typ": *
// 本編との違い：本編と確認問題4.3 は双対テンソルの成分を計算し、方程式を成分で確かめる。ここは電場と磁場の入れかえを「解から別の解を作る操作」として使い、偏光の回転と、第28巻の2つの放射場の対応をまとめて説明する。
#problem([5], level: "kihon", title: [電場と磁場を入れかえても、真空の場は真空の場], fuda: "31-4, 28-7", time: [20分], types: ([説明],))[
  電荷も電流もない場所では、電磁場テンソル $F^(mu nu)$ は、次の2本の式を満たします。
  $ partial_nu F^(mu nu) = 0, quad partial_mu tilde(F)^(mu nu) = 0 $
  $tilde(F)^(mu nu)$ は双対テンソルで、$F^(mu nu)$ の表の $bold(E) \/ c$ を $bold(B)$ に、$bold(B)$ を $-bold(E) \/ c$ に置きかえたものです。どちらも反対称です。エネルギー密度は $(epsilon_0 \/ 2)(E^2 + c^2 B^2)$、ポインティングベクトルは $bold(E) times bold(B) \/ mu_0$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　置きかえを2回続けると、$-F^(mu nu)$ になることを示しなさい。また、$F^(mu nu)$ が2本の式を満たすなら、$tilde(F)^(mu nu)$ を新しい電磁場テンソルとみなしたものも、2本の式を満たすことを示しなさい。],
    [(2)　$alpha$ を定数として、新しい場
      $ bold(E)_alpha = bold(E) cos alpha + c bold(B) sin alpha, quad c bold(B)_alpha = -bold(E) sin alpha + c bold(B) cos alpha $
      を作ります。この場も2本の式を満たし、エネルギー密度もポインティングベクトルも、$alpha$ によらないことを示しなさい。また、$+z$ に進み、電場が $x$ の向きの平面電磁波（$E_x = c B_y$、ほかの成分は0）では、新しい場はどんな電磁波になりますか。],
    [(3)　原点の小さな電気双極子と小さな電流の輪が、遠くに出す放射の場は、球座標の単位ベクトルを使って、次の形になります（$f$ と $g$ は、場所と時刻で決まる数）。
      $ "電気双極子：" quad & bold(E) = f hat(bold(theta)), quad c bold(B) = f hat(bold(phi)) \
        "電流の輪：" quad & bold(E) = -g hat(bold(phi)), quad c bold(B) = g hat(bold(theta)) $
      $g = f$ のとき、2つ目は1つ目から、(2) の式で $alpha$ をいくらにすると作れますか。1つ目がマクスウェル方程式の解なら、2つ目も解だと、計算せずに言えるのはなぜですか。],
    [(4)　電荷密度 $rho$ があって電流がない場所で、(2) の新しい場の $op("div") bold(B)_alpha$ を求めなさい。この結果から、この作り方を電荷のある場所で使えないわけを説明しなさい。],
  )
]
