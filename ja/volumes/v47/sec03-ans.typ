#import "/template/physics.typ": *

#ans-chapter([第3節　曲面の幾何])

#answer("s3.1", [3.1], aim: [円すいの第一基本形式を求め、平面の極座標に書きかえて、中から見ると平らに見える理由と、頂点のまわりの円の周の長さを確かめられること。], back: [#box[第3節]ステップ1・2の接ベクトルと線要素])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(r)_rho = (sin alpha cos phi, sin alpha sin phi, cos alpha)$、$bold(r)_phi = (-rho sin alpha sin phi, rho sin alpha cos phi, 0)$です。$E = sin^2 alpha + cos^2 alpha = 1$、$F = 0$、$G = rho^2 sin^2 alpha$なので
  $ dif s^2 = upright(d) rho^2 + rho^2 sin^2 alpha dif phi^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif psi = sin alpha dif phi$なので、$dif s^2 = upright(d) rho^2 + rho^2 dif psi^2$で、平面の極座標と同じ形です。$phi$が0から$2 pi$まで動くので、$psi$は0から$2 pi sin alpha$までの値をとります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$rho$を一定にして$phi$を1~周させると、$C = rho sin alpha times 2 pi = 2 pi rho sin alpha$で、$2 pi rho$より短くなります。切り開くと、半径が母線（頂点から紙の縁まで面に沿って測った長さ）で、中心角が$2 pi sin alpha$の扇形になります。頂点以外では平らで、足りない角$2 pi (1 - sin alpha)$が、頂点に集まっています。
  ]
]

#answer("s3.2", [3.2], aim: [球面の一部の面積を第一基本形式で計算し、平面の円の面積とのちがいを、近似と数で確かめられること。], back: [#study-ref("qin5")[入口テスト5]のテイラー展開、#study-ref("read-3")[解説例「地球の上の円」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　面積要素$a^2 sin theta dif theta dif phi$を積分して
  $ A = integral_0^(2 pi) integral_0^(theta_0) a^2 sin theta dif theta dif phi = 2 pi a^2 (1 - cos theta_0) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta_0 = rho slash a$で、$cos theta_0 = 1 - theta_0^2 slash 2 + theta_0^4 slash 24 - dots.c$なので
  $ A / (pi rho^2) = (2 (1 - cos theta_0)) / (theta_0^2) = 1 - (theta_0^2) / 12 + dots.c = 1 - (rho^2) / (12 a^2) + dots.c $
  です。最初に余弦を4~次まで展開したのは、比をとるときに$theta_0^2$で割るからです。2~次で止めると比は1になり、平面との違いが見えません。円の周の比（$1 - rho^2 slash (6 a^2)$）より、ずれは半分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta_0 = 0.15696$で、$1 - cos theta_0 = 0.012293$なので
  $ A = 2 pi times 6371^2 times 0.012293 space "km"^2 approx 3.1351 times 10^6 space "km"^2 $
  です。$pi rho^2 = 3.1416 times 10^6$~km²より0.2%ほど小さく、$rho^2 slash (12 a^2) = 0.0021$と合います。
  ]
]

#answer("s3.3", [3.3], aim: [トーラスの第一基本形式を求め、面積と円の長さを計算できること。], back: [#box[第3節]ステップ3の面積要素])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$bold(r)_u = (-(R + b cos v) sin u, (R + b cos v) cos u, 0)$、$bold(r)_v = (-b sin v cos u, -b sin v sin u, b cos v)$です。$E = (R + b cos v)^2$、$F = 0$、$G = b^2$なので
  $ dif s^2 = (R + b cos v)^2 dif u^2 + b^2 dif v^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif A = sqrt(E G - F^2) dif u dif v = b (R + b cos v) dif u dif v$です。$u$と$v$をどちらも0から$2 pi$まで積分すると、$cos v$の積分は0なので、$A = b R times 2 pi times 2 pi = 4 pi^2 R b$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v$を一定にすると$dif s = (R + b cos v) dif u$なので、長さは$2 pi (R + b cos v)$です。外側（$v = 0$）は$2 pi (R + b)$、内側（$v = pi$）は$2 pi (R - b)$です。
  ]
]
