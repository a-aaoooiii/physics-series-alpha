#import "/template/companion.typ": *

#solution([8], level: "hyojun", title: [光が電子を前へ押すしくみ], aim: [電子の速度と電場の位相のずれから、波が電子に渡すエネルギーと運動量を求めること。放射の反作用が、散乱のエネルギーのつじつまを合わせていることを知ること。], fuda: "28-6, 28-8, 23-4", back: [第6節のトムソン散乱、第8節の放射の反作用の力、第23巻第4節の電磁波の運動量])[
  #plan[
    電場がする仕事率は $-e bold(E) dot bold(v)$ なので、速度のうち、電場の力 $-e bold(E)$ と同じ位相で変わる部分だけが、平均で仕事を受けとります。反作用がないときの速度は、電場と $90 degree$ ずれています。反作用は小さな補正なので、反作用のないときの運動を反作用の式に入れて、速度の補正を求めます。磁場の力は、$bold(B)$ が $bold(E)$ と同じ位相なので、仕事率と同じ計算になります。
  ]
  #solve[
    #strong[(1)]　運動方程式は $m dot(v)_x = -e E_0 cos omega t$ です。時間で積分して、振動する部分をとると
    $ v_x = -(e E_0) / (m omega) sin omega t $
    です。電場がする仕事率は $-e E_x v_x$ で、$sin omega t cos omega t = (sin 2 omega t) \/ 2$ から
    $ -e E_x v_x = (e^2 E_0^2) / (2 m omega) sin 2 omega t $
    です。時間平均は0です。磁場の力の $z$ 成分は、$bold(e)_x times bold(e)_y = bold(e)_z$ と $B_y = E_x \/ c$ から
    $ -e v_x B_y = (-e E_x v_x) / c $
    です。これは、どの瞬間にも仕事率を $c$ で割ったものなので、時間平均はやはり0です。

    ところが、電子は波を散乱し、毎秒 $sigma_upright(T) I$ のエネルギーを四方へ出しています。波から受けとるエネルギーの平均が0では、このエネルギーの出どころがありません。
    #kotae[$v_x = -(e E_0 \/ m omega) sin omega t$。仕事率も力の $z$ 成分も、平均は0。散乱で出ていく $sigma_upright(T) I$ を、だれも電子に渡していないことになる。]

    #strong[(2)]　反作用の力には $dot(a) = dot.double(v)$ が入ります。小さな補正なので、(1) の速度を入れてかまいません。$dot.double(v)_x = -omega^2 v_x$ なので
    $ m tau dot.double(v)_x = m tau omega^2 (e E_0) / (m omega) sin omega t = e E_0 omega tau sin omega t $
    です。この力がつくる速度の補正 $v_1$ は、$m dot(v)_1 = e E_0 omega tau sin omega t$ を積分して
    $ v_1 = -(e E_0 tau) / m cos omega t $
    です。合わせた速度は $v_x = -(e E_0 \/ m omega) (sin omega t + omega tau cos omega t)$ で、電場の力と同じ位相の部分が、わずかに生まれました。

    仕事率の平均に残るのは $v_1$ の分だけです。$cos^2 omega t$ の平均は $1 \/ 2$ なので
    $ chevron.l -e E_x v_1 chevron.r = (e^2 E_0^2 tau) / m chevron.l cos^2 omega t chevron.r = (e^2 E_0^2 tau) / (2 m) $
    です。$e^2 = 4 pi epsilon_0 m c^2 r_e$ と $tau = 2 r_e \/ (3 c)$ を入れます。
    $ (e^2 E_0^2 tau) / (2 m) = (4 pi) / 3 epsilon_0 c r_e^2 E_0^2 = (8 pi) / 3 r_e^2 times (c epsilon_0 E_0^2) / 2 = sigma_upright(T) I $
    波が電子にする仕事が、散乱される電力とちょうど同じになりました。
    #kotae[$v_x = -(e E_0 \/ m omega) (sin omega t + omega tau cos omega t)$。仕事率の平均は $e^2 E_0^2 tau \/ (2 m) = sigma_upright(T) I$。]

    #strong[(3)]　(1) で見たとおり、磁場の力の $z$ 成分は、どの瞬間にも（電場がする仕事率）÷ $c$ です。この関係は、速度がどんな式でも成り立ちます。したがって、(2) の結果を $c$ で割って
    $ chevron.l -e v_x B_y chevron.r = (sigma_upright(T) I) / c $
    です。向きは波の進む $+z$ の向きです。

    運動量で考えます。エネルギー $U$ を運ぶ平面波は、進む向きに運動量 $U \/ c$ を運びます。電子は、毎秒 $sigma_upright(T) I$ のエネルギーを波から取り出すので、いっしょに $sigma_upright(T) I \/ c$ の運動量も受けとります。

    散乱された光も運動量をもちますが、その強さは、電場の向き（$x$ 軸）からの角 $Theta$ で $sin^2 Theta$ と決まり、ある向きと反対の向きで等しくなります。合わせると、運び去る運動量は0です。波から受けとった運動量は、すべて電子に残ります。毎秒の運動量の変化が力なので、力は $sigma_upright(T) I \/ c$ です。
    #kotae[$+z$ の向きに $sigma_upright(T) I \/ c$。波から受けとる運動量は毎秒 $sigma_upright(T) I \/ c$ で、散乱された光は前後に同じだけ出るので、運動量を運び去らない。]

    #strong[(4)]　力の平均と加速度は
    $ (sigma_upright(T) I) / c = (6.65 times 10^(-29) times 1.0 times 10^18) / (3.00 times 10^8) approx 2.2 times 10^(-19) "N" $
    $ (2.2 times 10^(-19)) / (9.11 times 10^(-31)) approx 2.4 times 10^11 space "m/s"^2 $
    です。横にゆすられる加速度の振れ幅は
    $ (e E_0) / m = (1.60 times 10^(-19) times 2.7 times 10^10) / (9.11 times 10^(-31)) approx 4.7 times 10^21 space "m/s"^2 $
    で、前へ押す加速度は、その約 $5 times 10^(-11)$ 倍しかありません。それでも、時間とともに効果がたまるのは、前へ押す力のほうです。横の力は、平均すると0です。磁場の力も、瞬間の値は (1) のように前後にゆれますが、平均は0にならず、前向きの分が残ります。
    #kotae[力は約 $2.2 times 10^(-19)$~N、加速度は約 $2.4 times 10^11$~m/s²。横のゆれの加速度（約 $4.7 times 10^21$~m/s²）の約 $5 times 10^(-11)$ 倍。]
  ]
  #verify(
    unit: [$sigma_upright(T) I \/ c$ は、m² に W/m² をかけて m/s で割るので W·s/m、つまり J/m = N です。],
    limit: [$tau -> 0$ とすると、仕事率も前向きの力も0になり、(1) に戻ります。電荷が小さく、ほとんど放射しない粒子は、光に押されません。],
    number: [波長 1.0 μm の光の角振動数は $omega = 2 pi c \/ lambda approx 1.9 times 10^15$~rad/s で、電子の速さの振れ幅は $e E_0 \/ (m omega) approx 2.5 times 10^6$~m/s です。光の速さの1%より遅いので、使った近似は合っています。$omega tau approx 1.2 times 10^(-8)$ も、1よりずっと小さい値です。],
  )
  #pitfall[
    #slip([「磁場の力は小さいので、前へ押す力は0とみてよい」と考える], [電場の力に比べて小さいのは確かですが、電場の力は平均すると0です。平均で残るものを比べなければなりません。], [その考えでは、波から取り出した運動量 $sigma_upright(T) I \/ c$ の行き先がなくなります。])
    #slip([光がはね返るときと同じように、力を $2 sigma_upright(T) I \/ c$ とする], [2倍になるのは、光がすべて真うしろへ返る鏡の場合です。電子は、前にもうしろにも同じだけ散乱します。], [磁場の力を直接平均した (3) の値の2倍、$4.4 times 10^(-19)$~N になって合いません。])
    #slip([反作用の力の符号を逆にし、$-m tau dot(bold(a))$ とする], [$dot(bold(a)) = -omega^2 bold(v)$ なので、正しい $m tau dot(bold(a))$ は速度と逆向きの力です。], [仕事率の平均が $-sigma_upright(T) I$ と負になり、電子が、光を散らしながら波にエネルギーを渡すことになります。])
  ]
  #further[
    ばねにつながれた電子でも、同じ考え方で、前へ押す力は（断面積）×（強度）÷ $c$ です。共鳴では断面積が $3 lambda_0^2 \/ (2 pi)$ まで大きくなるので、力も桁違いに強くなります。これを使って原子を止めるのが、第55巻第10節「レーザー冷却」です。自由な電子を押す力 $sigma_upright(T) I \/ c$ は、天体の明るさの上限を決める話に出てきます（第58巻第8節「ブラックホールと降着」）。
  ]
]
