#import "/template/physics.typ": *

#ans-chapter([第5節　パウリの排他原理])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [スレーター行列式を書き、入れかえで符号が変わることと、2~粒子で#box[第4節]の形になることを確かめられること。], back: [#box[第8巻]#box[第5節]の行列式、#box[第4節]ステップ3の反対称な状態])[
  #strong[(1)]　3~つの状態を$a = 1 upright(s) arrow.t$、$b = 1 upright(s) arrow.b$、$c = 2 upright(s) arrow.t$とすると
  $ psi = 1 / sqrt(6) det mat(phi_a (x_1), phi_a (x_2), phi_a (x_3); phi_b (x_1), phi_b (x_2), phi_b (x_3); phi_c (x_1), phi_c (x_2), phi_c (x_3)) $
  です。

  #strong[(2)]　$A_(i j) = phi_(a_i) (x_j)$と書いて、サラスの方法（#box[第8巻]#box[第5節]）で展開すると
  $ A_(11) A_(22) A_(33) + A_(12) A_(23) A_(31) + A_(13) A_(21) A_(32) - A_(13) A_(22) A_(31) - A_(11) A_(23) A_(32) - A_(12) A_(21) A_(33) $
  です。$x_1$と$x_2$の入れかえは1~列目と2~列目の入れかえなので、1~つめと6~つめ、2~つめと5~つめ、3~つめと4~つめの、符号の違う項どうしが入れかわり、全体の符号が変わります。

  #strong[(3)]　$N = 2$では
  $ 1 / sqrt(2) det mat(phi_a (x_1), phi_a (x_2); phi_b (x_1), phi_b (x_2)) = 1 / sqrt(2) (phi_a (x_1) phi_b (x_2) - phi_a (x_2) phi_b (x_1)) $
  で、#box[第4節]の$psi_-$です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [殻に入る電子の数を数え、詰める順から電子配置を書いて、周期表の性質と結びつけられること。], back: [#box[第41巻]#box[第6節]の量子数の範囲])[
  #strong[(1)]　$l = 0, dots, n - 1$のそれぞれに$2 (2 l + 1)$~個なので
  $ sum_(l = 0)^(n - 1) 2 (2 l + 1) = 2 (2 dot (n (n - 1)) / 2 + n) = 2 n^2 $
  です。

  #strong[(2)]　ステップ5の順に詰めると
  $ "N" : 1 upright(s)^2 2 upright(s)^2 2 upright(p)^3, quad "Na" : 1 upright(s)^2 2 upright(s)^2 2 upright(p)^6 3 upright(s)^1 $
  $ "K" : 1 upright(s)^2 2 upright(s)^2 2 upright(p)^6 3 upright(s)^2 3 upright(p)^6 4 upright(s)^1, quad "Fe" : 1 upright(s)^2 2 upright(s)^2 2 upright(p)^6 3 upright(s)^2 3 upright(p)^6 4 upright(s)^2 3 upright(d)^6 $
  です。

  #strong[(3)]　リチウム（3）、ナトリウム（11）、カリウム（19）です（水素は、内側に貴ガスの配置をもちません）。図5.2では、どれも、その前の貴ガスのすぐあとで、イオン化エネルギーが急に下がった谷です（5.39、5.14、4.34~eV）。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [イオン化エネルギーから有効核電荷を見積もり、同じ$n$でsがpより低いことを、しみこみの考え方で説明できること。])[
  #strong[(1)]　$5.14 = Z_"eff"^2 times 13.6 slash 9$から、$Z_"eff" = sqrt(5.14 times 9 slash 13.6) approx 1.84$です。

  #strong[(2)]　同じく$Z_"eff" = sqrt(3.04 times 9 slash 13.6) approx 1.42$です。

  #strong[(3)]　内側の電子が原子核の電荷を完全にさえぎれば、外側の電子は$+e$だけを感じて$Z_"eff" = 1$のはずです。けれども3sも3pも、図5.1のように原子核の近くにしみこむ部分をもち、そこでは内側の電子の雲の内側に入って、さえぎられない大きな電荷を感じます。そのため、平均すると1より大きな電荷を感じます。原子核のすぐ近く（図の左の端）にいる割合は3sのほうが大きいので、3sの$Z_"eff"$のほうが高く、エネルギーも低くなります。
]
]
