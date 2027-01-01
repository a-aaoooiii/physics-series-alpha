#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [磁石を出たあとのビーム],kind:[例題],aim:[磁石の中と外で、鉛直速度はどう変わりますか。],back:[#sec-link(1, [第1節ステップ3])、#study-ref("read-1")[解説例「銀の原子のビームが分かれる幅」]])[
上に曲がる原子を追います。力は$mu_z partial B_z slash partial z=5.0 times 10^(-21)$~Nで、質量で割ると加速度は$a=2.5 times 10^4$~m/s²です。磁石を通る時間は$t=0.040 slash 400$~s $=1.0 times 10^(-4)$~sです。

出口では高さが$a t^2 slash 2$、鉛直速度が$a t$です。外ではその速度を保ち、さらに$2t$だけ飛びます。下に曲がる原子も同じ距離だけずれるので、間隔は
$ 2 (frac(a t^2,2)+a t dot 2t)=5 a t^2=1.25 times 10^(-3) "m" $
です。有効数字を2桁にすると1.3~mmです。
]

#answer("E2-0", [符号を変えると見分けられるか],kind:[例題],aim:[どの成分の測定に相対位相が現れますか。],back:[#sec-link(2, [第2節ステップ1・3])、#study-ref("qs2.2")[確認問題2.2]])[
$sigma_y$は成分$(a,b)$を$(-ii b,ii a)$に移します。最初の状態はそのまま、次の状態は全体が$-1$~倍になります。したがって$S_y$を測れば、順に$+ℏ slash 2$と$-ℏ slash 2$が確実に出ます。

$z$基底ではどちらも各成分の絶対値の2乗が$1 slash 2$です。$+x$の状態との内積は$(1 plus.minus ii) slash 2$で、これも絶対値の2乗は$1 slash 2$です。$x,z$のどちらの測定でも結果の分布は同じです。
]

#answer("E3-0", [最初の山から磁場のずれを読む],kind:[例題],aim:[最大値とその時刻から、何が別々に分かりますか。],back:[#sec-link(3, [第3節ステップ5])、#study-ref("qs3.2")[確認問題3.2]])[
$Omega=sqrt(Delta^2+omega_1^2)$とおくと、下が出る確率は
$ P_arrow.b=frac(omega_1^2,Omega^2) sin^2 (frac(Omega t,2)) $
です。最初の山では$Omega t=pi$なので、$Omega=2000 pi$~rad/sです。

山の高さから$omega_1 slash Omega=sqrt(0.36)=0.60$です。残りは$abs(Delta) slash Omega=sqrt(1-0.36)=0.80$です。よって$omega_1=1200 pi$~rad/s、$abs(Delta)=1600 pi$~rad/sです。式に現れるのは$Delta$の2乗だけなので、符号は決まりません。
]

#answer("E4-0", [片方の測定結果を選ぶ],kind:[例題],aim:[確率を求めてから残った状態を規格化しましたか。],back:[#sec-link(4, [第4節ステップ4])、#study-ref("qs4.3")[確認問題4.3]])[
粒子1が上の項を残すと、粒子2の成分は$(2,ii) slash sqrt(6)$です。長さの2乗$(4+1) slash 6=5 slash 6$が粒子1で上が出る確率です。

この長さで割ると、粒子2の状態は$(2,ii) slash sqrt(5)$です。下が出る条件付き確率は$abs(ii slash sqrt(5))^2=1 slash 5$です。初めの全組に対する割合は
$ frac(5,6) times frac(1,5)=frac(1,6) $
で、元の第2成分の絶対値の2乗と一致します。
]

#answer("E6-0", [軌道とスピンのどちらが下がるか],kind:[例題],aim:[下げる前と後で規格化を確かめましたか。],back:[#sec-link(6, [第6節ステップ3])、#study-ref("qs6.1")[確認問題6.1]])[
最上端は$|2 chevron.r lr(|arrow.t chevron.r)$です。左のケットは軌道の$m$を表します。$hat(J)_-=hat(L)_-+hat(S)_-$を作用させると、軌道を下げる係数は$2 ℏ$、スピンを下げる係数は$ℏ$です。

一方、全体を下げる係数は$sqrt(5) ℏ$です。両辺をこれで割ると
$ |5 slash 2,3 slash 2 chevron.r=frac(2 |1 chevron.r lr(|arrow.t chevron.r)+|2 chevron.r lr(|arrow.b chevron.r),sqrt(5)) $
です。確率の和は$(4+1) slash 5=1$で、下向きの確率は$1 slash 5$です。
]

#answer("E7-0", [同じ結果の割合から角度を知る],kind:[例題],aim:[相関の符号と角度の対応を確かめましたか。],back:[#sec-link(7, [第7節ステップ2])、#study-ref("read-7")[解説例「直線の模型と1重項」]])[
同じ結果なら積は$+1$、違えば$-1$です。積の平均は
$ E=frac(3,4)-frac(1,4)=frac(1,2) $
です。1重項では$E=-cos theta$なので、$cos theta=-1 slash 2$から$theta=120 degree$です。

1重項では両方の符号を反転しても確率は変わりません。同じ結果のうち半分が両方とも正なので、求める確率は$3 slash 8$です。角度が直角を超え、同じ結果のほうが多いこととも合います。
]