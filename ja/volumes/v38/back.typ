#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。$ℏ = 1.055 times 10^(-34)$~J·s、$h c = 1240$~eV·nm、電子の質量$m = 9.11 times 10^(-31)$~kg、1~eV $= 1.60 times 10^(-19)$~J、$c = 3.00 times 10^8$~m/sとします。
]

#exercise("out1", [1], kind: [到達テスト])[
  ある金属に光を当て、阻止電圧を測りました。波長250~nmで2.46~V、350~nmで1.04~Vでした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　冒頭の$h c$を使わずに、2つの測定値からプランク定数と金属の仕事関数をそれぞれJ·sとeVで求めなさい。],
    [(2)　250~nmの光で飛び出す、いちばん速い電子のド・ブロイ波長を求めなさい。],
    [(3)　光子1~個が電子1~個にエネルギーを渡すとします。光を強くしても波長600~nmの光では電子が出ないことを、光子の考え方で説明しなさい。光を波と考えると何が説明できないかも、1~つ挙げなさい。],
    [(4)　水素原子の中を回る電子は、古典物理ではどうなるはずですか。実際の原子とくらべなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  $|x| < a$で$psi = A (a^2 - x^2)$、$|x| >= a$で$psi = 0$の波動関数を考えます（$a$、$A$は正）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　規格化して$A$を求めなさい。],
    [(2)　粒子が区間$|x| < a slash 2$に見つかる確率を求めなさい。],
    [(3)　電子の二重スリット実験で、スクリーンの狭い範囲では振幅の大きさが一定で、$|psi_1| = 2 |psi_2|$です。そこにできる縞の確率密度の最大と最小は$|psi_2|^2$の何#sym.wj;倍ですか。スリットを1~つずつ開けたときの和ともくらべなさい。],
    [(4)　無限遠で確率流が0になるとして、時間がたっても規格化が保たれることを、確率の連続の式から示しなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  ポテンシャルが0の領域を右に進む、運動エネルギー10~eVの電子を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波数$k$、角振動数$omega$（$E = ℏ omega$）、位相速度、群速度を求めなさい。],
    [(2)　この電子が、ポテンシャルエネルギー6.0~eVの場所に入ったときの波長を求めなさい。また、14~eVの領域が右にどこまでも続くとき、確率密度が境界の値の$1 slash ee$になるまでの距離を求めなさい。],
    [(3)　平面波の微分から自由な粒子のシュレディンガー方程式を導き、それが時刻について1~階で$ii$を含む意味を、拡散方程式とくらべて説明しなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  $x = 0$でポテンシャルエネルギーが下がる段に、左から粒子が来ます。時間の因子を省き、$x < 0$で$psi = ee^(ii k x) + r ee^(-ii k x)$、$x > 0$で$psi = t ee^(ii k' x)$、$k' = 3 k$、$r = (k - k') slash (k + k')$、$t = 2 k slash (k + k')$とします（$t$は振幅）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x < 0$と$x > 0$の確率流を求め、等しいことを確かめなさい。],
    [(2)　はね返る割合と、通り抜ける割合を求めなさい。],
    [(3)　$x < 0$の確率密度は場所で波打つのに、確率流はどこでも同じです。その理由を説明しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  幅$L = 0.50$~nmの無限井戸に電子を入れます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギー固有値$E_1$、$E_2$、$E_3$をeVで求めなさい。],
    [(2)　$n = 2$の状態から$n = 1$の状態に移るときに出る光の波長を求めなさい。],
    [(3)　$n = 1$と$n = 2$の状態で、粒子が真ん中の3分の1（$L slash 3 < x < 2 L slash 3$）に見つかる確率を、それぞれ求めなさい。],
    [(4)　この井戸の電子のエネルギーが0にならず、とびとびになる理由を、境界条件から説明しなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  ばねのポテンシャル$V = m omega^2 x^2 slash 2$を考え、$alpha = m omega slash (2 ℏ)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$phi_1 = x ee^(-alpha x^2)$が、$E = 3 ℏ omega slash 2$のエネルギー固有関数になることを示しなさい。],
    [(2)　$phi_0 = ee^(-alpha x^2)$（$E_0 = ℏ omega slash 2$）と$phi_1$を規格化して同じ割合で重ね合わせると、確率密度がどんな角振動数で振動するかを答え、古典的なばねの振動とくらべなさい。],
    [(3)　$E = ℏ omega$のような中間の値では、規格化できる解がない理由を説明しなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  幅$L$の無限井戸で、$t = 0$の波動関数が$psi = A sin(pi x slash L) (sqrt(3) + 2 cos(pi x slash L))$（$A > 0$）の粒子を考えます。$integral_0^L phi_1 x phi_2 dif x = -16 L slash (9 pi^2)$を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi$を$phi_1$、$phi_2$で展開して$A$を求め、エネルギーの期待値を$E_1$で表しなさい。],
    [(2)　時刻$t$の波動関数と、位置の期待値$chevron.l x chevron.r$を求めなさい。],
    [(3)　運動量の期待値の最大値を、$ℏ$と$L$で表しなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  自由電子の初めの波動関数は$ee^(-x^2 slash (4 sigma^2)) ee^(ii k_0 x)$に比例し、$sigma = 0.50$~nmです。電子は運動エネルギー100~eVにあたる平均の波数$k_0$で進みます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動量表示を使って、運動量の期待値と標準偏差を求めなさい。],
    [(2)　波束の幅が初めの2~倍になるまでの時間と、そのあいだに波束の中心が進む距離を求めなさい。],
    [(3)　$V = lambda x^4$（$lambda > 0$）の中で、ある時刻の確率密度が中心$X$、標準偏差$s$のガウス型だとします。$chevron.l -upright(d) V slash upright(d) x chevron.r$と、$X$での力$-4 lambda X^3$の差の割合を、$X = 1.0$~nm、$s = 0.050$~nmで求めなさい。波束が広がると、この差はどうなりますか。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([光電効果], [$K_"max" = h f - W$（$W$：仕事関数）], [第1節]),
  ([ド・ブロイ波長], [運動量$p$の粒子の波長$lambda = h slash p$], [第1節]),
  ([波動関数$psi$], [粒子の状態を表す、複素数の値の関数$psi(x, t)$], [第2節]),
  ([確率解釈], [$|psi|^2 dif x$が、幅$dif x$の中に粒子が見つかる確率], [第2節]),
  ([規格化], [$integral |psi|^2 dif x = 1$となるように定数を決めること], [第2節]),
  ([共役$psi^*$], [$psi$の複素共役（第2巻の$overline(psi)$）。$|psi|^2 = psi^* psi$], [第2節]),
  ([ド・ブロイの関係], [$p = ℏ k$、$E = ℏ omega$（$ℏ = h slash (2 pi)$）], [第3節]),
  ([物質波の群速度], [$v_"g" = upright(d) omega slash upright(d) k$。自由な粒子では$p slash m$], [第3節]),
  ([シュレディンガー方程式], [$ii ℏ partial psi slash partial t = -(ℏ^2 slash (2 m)) partial^2 psi slash partial x^2 + V psi$], [第4節]),
  ([確率流], [$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$], [第5節]),
  ([確率の連続の式], [$partial |psi|^2 slash partial t + partial j slash partial x = 0$], [第5節]),
  ([定常状態], [$phi(x) ee^(-ii E t slash ℏ)$の形の解。$|psi|^2$が時刻によらない], [第6節]),
  ([エネルギー固有値], [定常状態の方程式が、規格化できる解をもつ$E$], [第6節]),
  ([無限井戸（幅$L$）], [$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$、$phi_n = sqrt(2 slash L) sin(n pi x slash L)$], [第7節]),
  ([基底状態], [いちばん低いエネルギーの状態], [第7節]),
  ([量子力学の重ね合わせ], [$psi = sum c_n phi_n$、$c_n = integral phi_n^* psi dif x$], [第8節]),
  ([時間発展], [$psi(x, t) = sum c_n phi_n ee^(-ii E_n t slash ℏ)$], [第8節]),
  ([演算子], [関数に作用する操作。$hat(p) = -ii ℏ partial slash partial x$], [第9節]),
  ([量子力学の期待値], [$chevron.l A chevron.r = integral psi^* hat(A) psi dif x$], [第9節]),
  ([ハミルトニアン演算子], [$hat(H) = hat(p)^2 slash (2 m) + V$。$ii ℏ partial psi slash partial t = hat(H) psi$], [第9節]),
  ([運動量表示], [$tilde(psi)(k) = integral psi ee^(-ii k x) dif x$。確率は$|tilde(psi)|^2 dif k slash (2 pi)$], [第10節]),
  ([波束の広がり], [ガウス型では$sigma_t = sigma sqrt(1 + (t slash t_0)^2)$、$t_0 = 2 m sigma^2 slash ℏ$], [第10節]),
  ([エーレンフェストの定理], [$m upright(d) chevron.l x chevron.r slash upright(d) t = chevron.l p chevron.r$、$upright(d) chevron.l p chevron.r slash upright(d) t = chevron.l -upright(d) V slash upright(d) x chevron.r$], [第10節]),
)
