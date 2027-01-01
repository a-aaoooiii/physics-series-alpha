#import "/template/physics.typ": *

#ans-chapter([第6節　比熱])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [デュロン-プティの法則から1~gあたりの熱容量を予言し、逆に熱容量の測定から原子の質量を見積もれること。])[
  #strong[(1)]　1~molあたり$3 R approx 24.94$~#box[J/(mol·K)]を、1~molの質量で割ります。
  $ "金"：(24.94 "J/(mol·K)") / (197.0 "g/mol") approx 0.127 "J/(g·K)", quad "アルミニウム"：24.94 / 26.98 "J/(g·K)" approx 0.924 "J/(g·K)" $
  です。実測（298~K）は、金が0.129~#box[J/(g·K)]、アルミニウムが0.897~#box[J/(g·K)]で、よく合います。

  #strong[(2)]　$M = 3 R slash c = 24.94 slash 0.235$~g/mol $approx 106$~g/molです。銀（107.9~g/mol）に近い値です。19世紀には、この方法で原子の質量が見積もられました。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [混ざった気体のモル熱容量を等分配則で予言し、比熱比を求められること。], back: [第32巻第4節のマイヤーの関係式と比熱比（入口テスト3）])[
  #strong[(1)]　2~原子分子（窒素と酸素）は$2.5 R$、アルゴンは$1.5 R$なので、分子の数の割合で平均して
  $ c_V = (0.99 times 2.5 + 0.01 times 1.5) R approx 2.49 R, quad c_P = c_V + R approx 3.49 R $
  です。

  #strong[(2)]　$gamma = 3.49 slash 2.49 approx 1.40$です。単原子の気体では$c_V = 1.5 R$、$c_P = 2.5 R$なので、$gamma = 5 slash 3 approx 1.67$です。空気の$gamma = 1.40$は、断熱変化や音の速さの計算で使う値です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [とびとびのエネルギーの振動の熱容量の式で、温度による熱容量の変化を見積もり、実測とくらべられること。], back: [第2節の確認問題2.2])[
  #strong[(1)]　$x = epsilon slash (k_"B" T)$は、300~Kで$3390 slash 300 approx 11.3$、800~Kで$3390 slash 800 approx 4.24$です。$C slash k_"B" = x^2 ee^x slash (ee^x - 1)^2$は（300~Kでは$ee^x >> 1$なので$x^2 ee^(-x)$に近い）
  $ 300 "K"：approx x^2 ee^(-x) approx 127.7 times 1.24 times 10^(-5) approx 1.6 times 10^(-3), quad 800 "K"：(4.24^2 times 69.4) / 68.4^2 approx 0.27 $
  です。300~Kでは振動の分の熱容量はほとんど0です。800~Kでは等分配則の値の約4~分の1になります。

  #strong[(2)]　並進と回転の$2.5$に足して、$c_V slash R$は300~Kで2.50、800~Kで約2.77です。実測の2.50と2.78に、よく合います。
]
]
