#import "/template/physics.typ": *

#ans-chapter([第7節　座標変換とヤコビアン])

#answer("s7.1", [7.1], aim: [円筒座標の体積要素 $s dif s dif phi dif z$ を使うこと。範囲が外側の変数で変わる領域を、円筒座標で表すこと。小さな部分の体積を、座標を1つずつ変えたときに動く長さから導くこと。])[
  #strong[(1)]　範囲は $0 <= s <= R$、$0 <= phi < 2 pi$、$0 <= z <= h$ です。いちばん内側の $s$ の積分は
  $ integral_0^R rho_0 (1 + s^2 / R^2) s dif s = rho_0 (R^2 / 2 + R^2 / 4) = 3 / 4 rho_0 R^2 $
  で、$phi$ と $z$ の積分で $2 pi h$ 倍されるので、質量は $(3 \/ 2) pi rho_0 R^2 h$ です。

  #strong[(2)]　高さ $z$ を決めると、$s$ は 0 から $R (1 - z \/ h)$ まで、$phi$ は 0 から $2 pi$ までです。内側の2つの積分で、断面の円の面積
  $ integral_0^(2 pi) (integral_0^(R (1 - z \/ h)) s dif s) dif phi = 2 pi times (R^2 (1 - z \/ h)^2) / 2 = pi R^2 (1 - z / h)^2 $
  が得られます。これを $z$ で積分して
  $ integral_0^h pi R^2 (1 - z / h)^2 dif z = pi R^2 [-h / 3 (1 - z / h)^3]_0^h = (pi R^2 h) / 3 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$s$ を $Delta s$ だけ増やすと、$z$ 軸から遠ざかる水平な向きに $Delta s$ だけ進みます。$phi$ を $Delta phi$ だけ増やすと、$z$ 軸を中心とする半径 $s$ の水平な円に沿って、弧の長さ $s Delta phi$ だけ進みます。$z$ を $Delta z$ だけ増やすと、真上に $Delta z$ だけ進みます。1つ目と2つ目の向きは、水平な円の半径と接線なので垂直です。3つ目の真上の向きは、水平な2つの向きのどちらとも垂直です。したがって、小さな部分は3辺が $Delta s$、$s Delta phi$、$Delta z$ のほぼ直方体で、体積は $s Delta s Delta phi Delta z$ です。ステップ2で、極座標の小片を底面とする柱として求めた体積と一致します。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [球座標の体積要素 $r^2 sin theta dif r dif theta dif phi$ を使い、3つの積分に分けて計算すること。])[
  #strong[(1)]　3つの積分に分かれて
  $ integral_0^R rho_0 (1 - r / R) r^2 dif r times integral_0^pi sin theta dif theta times integral_0^(2 pi) dif phi = rho_0 (R^3 / 3 - R^3 / 4) times 2 times 2 pi = (pi rho_0 R^3) / 3 $
  です。どこでも $rho_0$ の球の質量は $(4 \/ 3) pi R^3 rho_0$ なので、その $1 \/ 4$ 倍です。

  #strong[(2)]　$r$ の範囲を $a$ から $b$ にして
  $ integral_a^b r^2 dif r times 2 times 2 pi = 4 / 3 pi (b^3 - a^3) $
  です。外側の球の体積から内側の球の体積を引いたものになっています。

  #strong[(3)]　$z^2 = r^2 cos^2 theta$ なので
  $ integral_0^R r^4 dif r times integral_0^pi cos^2 theta sin theta dif theta times 2 pi $
  です。$theta$ の積分は、置換積分（第1巻第6節）で $u = cos theta$ とおくと $dif u = -sin theta dif theta$ で、$theta = 0$ のとき $u = 1$、$theta = pi$ のとき $u = -1$ なので、$integral_(-1)^1 u^2 dif u = 2 \/ 3$ です。

  答えは $(R^5 \/ 5) times (2 \/ 3) times 2 pi = 4 pi R^5 \/ 15$ です。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [ヤコビアンを偏微分とスカラー三重積（平面では外積）で計算し、面積の倍率になっていることを確かめること。])[
  #strong[(1)]　偏微分は
  $ (partial bold(r)) / (partial s) = (cos phi, sin phi, 0), quad (partial bold(r)) / (partial phi) = (-s sin phi, s cos phi, 0), quad (partial bold(r)) / (partial z) = (0, 0, 1) $
  です。外積は
  $ (partial bold(r)) / (partial phi) times (partial bold(r)) / (partial z) = (s cos phi, s sin phi, 0) $
  で、これと $partial bold(r) \/ partial s$ の内積は $s cos^2 phi + s sin^2 phi = s$ です。

  #strong[(2)]　$J = 2 times 3 - 1 times 1 = 5$ です。正方形の辺 $u$ 方向（$u$ が 0 から 1）は、$x y$ 平面の $(2, 1)$ に移り、$v$ 方向は $(1, 3)$ に移ります。2つの外積の $z$ 成分は $2 times 3 - 1 times 1 = 5$ なので、平行四辺形の面積は 5 で、$|J| times 1 = 5$ と一致します。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [伸ばした極座標・球座標のヤコビアンを計算し、楕円と楕円体の大きさを求めること。])[
  #strong[(1)]　$partial x \/ partial s = a cos phi$、$partial x \/ partial phi = -a s sin phi$、$partial y \/ partial s = b sin phi$、$partial y \/ partial phi = b s cos phi$ なので
  $ J = a cos phi times b s cos phi - (-a s sin phi) times b sin phi = a b s $
  です。また $x^2 \/ a^2 + y^2 \/ b^2 = s^2$ なので、楕円は $0 <= s <= 1$ に対応します。面積は
  $ integral_0^(2 pi) (integral_0^1 a b s dif s) dif phi = a b times 1 / 2 times 2 pi = pi a b $
  です。$a = b$ なら円の面積 $pi a^2$ になります。

  #strong[(2)]　3つの偏微分のベクトルは、球座標のものの $x$ 成分を $a$ 倍、$y$ 成分を $b$ 倍、$z$ 成分を $c$ 倍したものです。スカラー三重積を成分で書くと、どの項も「1つのベクトルの $x$ 成分、別のベクトルの $y$ 成分、残りのベクトルの $z$ 成分」の積なので、どの項も $a b c$ 倍になります。したがって、ヤコビアンは球座標の $r^2 sin theta$ の $a b c$ 倍で、$a b c r^2 sin theta$ です。$x^2 \/ a^2 + y^2 \/ b^2 + z^2 \/ c^2 = r^2$ なので、楕円体は $0 <= r <= 1$ に対応し、体積は
  $ a b c integral_0^1 r^2 dif r times 2 times 2 pi = 4 / 3 pi a b c $
  です。
]
]
