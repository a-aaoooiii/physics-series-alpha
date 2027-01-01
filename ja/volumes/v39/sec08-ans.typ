#import "/template/physics.typ": *

#ans-chapter([第8節　不確定性関係])

#answer("s8.1", [8.1], aim: [ガウス型の広がりを第10巻の幅の反比例関係と結びつけ、いろいろな状態で広がりを計算し、積が$ℏ slash 2$以上で、等号はガウス型に限られることを確かめられること。], back: [第10巻第7節のガウス関数の変換、#study-ref("qin5")[入口テスト5]の標準偏差])[
  #strong[(1)]　第10巻第7節の定理から、$ee^(-x^2 slash (2 b^2))$の変換は$b sqrt(2 pi) ee^(-b^2 k^2 slash 2)$です。2乗した$ee^(-x^2 slash b^2) = ee^(-x^2 slash (2 (b slash sqrt(2))^2))$は正規分布の形なので$sigma_x = b slash sqrt(2)$、同じように$ee^(-b^2 k^2)$から$sigma_k = 1 slash (sqrt(2) b)$です。$sigma_x sigma_k = 1 slash 2$で、$sigma_p = ℏ sigma_k$から$sigma_x sigma_p = ℏ slash 2$です。第10巻では$psi$そのものの山の幅$b$と$1 slash b$で測ったので積が1でした。2乗すると山の幅がどちらも$1 slash sqrt(2)$~倍になり、積は$1 slash 2$になります。

  #strong[(2)]　第6節の確認問題6.1から$sigma_x^2 = chevron.l x^2 chevron.r = 1 slash (2 kappa^2)$です。$|psi'|^2 = kappa^2 dot kappa ee^(-2 kappa abs(x))$なので、ステップ1から$sigma_p^2 = ℏ^2 kappa^2 integral kappa ee^(-2 kappa abs(x)) dif x = ℏ^2 kappa^2$です（$chevron.l p chevron.r = 0$）。積は$sigma_x sigma_p = ℏ slash sqrt(2) approx 0.707 ℏ$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$phi_n$は偶関数か奇関数なので、$|phi_n|^2$は偶関数で、$chevron.l x chevron.r = 0$です。また、$phi_n$は実数なので$chevron.l p chevron.r = 0$です。第5節から$sigma_x^2 = (n + 1 slash 2) ell^2 = (n + 1 slash 2) ℏ slash (m omega)$で、$chevron.l K chevron.r = E_n slash 2$から$sigma_p^2 = 2 m chevron.l K chevron.r = (n + 1 slash 2) m ℏ omega$です。
  $ sigma_x^2 sigma_p^2 = (n + 1 / 2)^2 ℏ^2, quad sigma_x sigma_p = (n + 1 / 2) ℏ $
  です。$n = 0$（ガウス型）だけが下限$ℏ slash 2$にとどきます。
  ]
]

#answer("s8.2", [8.2], aim: [位置をずらすことと、平面波の因子をかけることが、それぞれ平均だけを動かし、広がりを変えないことを示し、$I(lambda) >= 0$から下限を導けること。], back: [第38巻第9節の期待値、第8節ステップ2〜4])[
  #strong[(1)]　$u = x + x_0$とおくと
  $ chevron.l x chevron.r_2 = integral x |psi(x + x_0)|^2 dif x = integral (u - x_0) |psi(u)|^2 dif u = chevron.l x chevron.r - x_0 $
  です。分布は形を変えずに平行移動するだけなので、平均からのずれの2乗の平均$sigma_x^2$は変わりません。

  #strong[(2)]　$psi'_3 = ee^(-ii p_0 x slash ℏ) (psi' - (ii p_0 slash ℏ) psi)$なので
  $ chevron.l p chevron.r_3 = integral psi^* (-ii ℏ) (psi' - (ii p_0) / ℏ psi) dif x = chevron.l p chevron.r - p_0 $
  です。

  #strong[(3)]　$chevron.l p chevron.r = -ii ℏ integral psi^* psi' dif x$が実数なので、$integral psi^* psi' dif x = ii chevron.l p chevron.r slash ℏ$です。複素共役をとると$integral psi psi^*' dif x = -ii chevron.l p chevron.r slash ℏ$です。ステップ1の式で$|psi'_3|^2$を展開すると
  $ chevron.l p^2 chevron.r_3 = ℏ^2 integral |psi' - (ii p_0) / ℏ psi|^2 dif x = chevron.l p^2 chevron.r - 2 p_0 chevron.l p chevron.r + p_0^2 $
  です。したがって
  $ sigma_(p, 3)^2 = chevron.l p^2 chevron.r_3 - (chevron.l p chevron.r - p_0)^2 = chevron.l p^2 chevron.r - chevron.l p chevron.r^2 = sigma_p^2 $
  で、変わりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$lambda$で微分した$-1 + 2 lambda sigma_p^2 slash ℏ^2$が0になる$lambda = ℏ^2 slash (2 sigma_p^2)$で、$I$はいちばん小さくなります（$lambda^2$の係数が正）。そこでの値は
  $ I = sigma_x^2 - ℏ^2 / (2 sigma_p^2) + ℏ^2 / (4 sigma_p^2) = sigma_x^2 - ℏ^2 / (4 sigma_p^2) >= 0 $
  なので、$sigma_x sigma_p >= ℏ slash 2$です（ステップ4と同じ結果）。
  ]
]

#block(width:100%,breakable:false)[
#answer("s8.3", [8.3], aim: [不確定性関係から、電子とちりの運動量と速度の広がりを見積もり、量子力学の効果の大きさを比べられること。], back: [第8節ステップ6と#study-ref("read-9")[解説例「原子と原子核の中の運動エネルギー」]])[
  #strong[(1)]　$sigma_p >= ℏ slash (2 sigma_x) = 1.055 times 10^(-34) slash (2.0 times 10^(-10))$~kg·m/s $approx 5.3 times 10^(-25)$~kg·m/sです。運動エネルギーは
  $ chevron.l K chevron.r >= sigma_p^2 / (2 m) = (5.275 times 10^(-25))^2 / (2 times 9.11 times 10^(-31)) "J" approx 1.527 times 10^(-19) "J" approx 0.95 "eV" $
  以上です。

  #strong[(2)]　質量は$m = 1.0 times 10^(-6)$~kgなので
  $ sigma_v = sigma_p / m >= ℏ / (2 m sigma_x) = (1.055 times 10^(-34)) / (2.0 times 10^(-12)) "m/s" approx 5.3 times 10^(-23) "m/s" $
  です。

  #strong[(3)]　電子では、原子の大きさに閉じこめるだけでeVほどの運動エネルギーが生まれ、原子の性質を決めます。一方、ちりは質量が大きく、位置の広がりも大きいので、速度の広がりの下限は$10^(-23)$~m/s程度です。実際の速度のばらつきは、この下限より大きくなり得ます。
]
]
