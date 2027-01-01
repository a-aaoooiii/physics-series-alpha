#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [物質を移すときのエントロピー],kind:[例題],aim:[物質を失う側と受け取る側で物質量の変化を逆符号にしましたか。],back:[#sec-link(1, [第1節])])[
両側の$dif U$の係数はともに$1 slash T$で、内部エネルギーの変化は相殺します。右の物質量の増加を$Delta n$とすると、左では同じ量だけ減るので
$ Delta S approx frac(mu_"左"-mu_"右",T) Delta n=frac(600 times 0.010,300) "J/K"=0.020 "J/K" $
です。全体のエントロピーが増える左から右へ移ります。両側の化学ポテンシャルが等しければ1次の変化は消えます。
]

#answer("E2-0", [圧力を上げるときの自由エネルギー],kind:[例題],aim:[モル体積で積分した後に物質量を掛けましたか。],back:[#sec-link(2, [第2節])])[
温度一定では$dif mu=v dif P$です。圧力差をパスカル、モル体積を1~molあたりの立方メートル数に直すと
$ Delta mu=v Delta P=18 times 10^(-6) times 5.0 times 10^6 "J/mol"=90 "J/mol" $
です。$G=n mu$から$Delta G=180$~Jです。全体の体積36~cm³に圧力差を掛けても同じ値です。
]

#answer("E3-0", [温めると縮む液体],kind:[例題],aim:[圧力とともにエントロピーが増えるか減るかを確かめましたか。],back:[#sec-link(3, [第3節])])[
$dif G=-S dif T+V dif P$の係数をそれぞれ$P$と$T$で偏微分すると、$-(partial S slash partial P)_T=(partial V slash partial T)_P$です。したがって
$ Delta S=0.050 times 10^(-6) times 2.0 times 10^6 "J/K"=0.10 "J/K" $
です。可逆過程なので$Q=T Delta S=28$~Jです。温めると縮む液体では、等温圧縮で熱を吸収します。
]

#answer("E4-0", [2つの圧縮率から熱容量を求める],kind:[例題],aim:[どちらの圧縮率が大きいかを熱容量の大小と照らしましたか。],back:[#sec-link(4, [第4節])])[
圧縮率の比から$C_P slash C_V=kappa_T slash kappa_S=1.2$です。そこで差を$C_V$だけで表すと
$ 0.2 C_V=8.0 "J/K", quad C_V=40 "J/K", quad C_P=48 "J/K" $
です。熱容量はともに正で、等温圧縮率のほうが大きいことに対応して$C_P>C_V$です。
]

#pagebreak(weak:true)
#answer("E6-0", [液体がなくなるまでの膨張],kind:[例題],aim:[気体の物質量と気体の体積を区別しましたか。],back:[#sec-link(6, [第6節])])[
全量を液体とした体積からの増加は、気体になった物質量にモル体積の差を掛けたものです。
$ n_"気"=frac(V-n v_"液",v_"気"-v_"液")=frac(10.2-0.30,10.0-0.10) "mol"=1.0 "mol" $
液体の体積は0.20~Lで、気体の10.0~Lと合わせると元の体積です。両相が共存する間は温度で圧力が決まります。最後の液滴が消えるときの体積は$n v_"気"=30$~Lです。
]

#answer("E8-0", [栓の前後の温度差],kind:[例題],aim:[圧力の変化を出口の圧力から入口の圧力を引いて求めましたか。],back:[#sec-link(8, [第8節])])[
$dif H=0$とマクスウェルの関係式から、圧力に対する温度の変化率は
$ (partial T slash partial P)_H=frac(v,c_P)(T alpha-1)=frac(2.0 times 10^(-3) times 0.050,25) "K/Pa"=4.0 times 10^(-6) "K/Pa" $
です。$Delta P=-5.0 times 10^5$~Paを掛けると$Delta T approx -2.0$~Kです。$T alpha>1$で圧力が下がるので、冷える向きです。
]