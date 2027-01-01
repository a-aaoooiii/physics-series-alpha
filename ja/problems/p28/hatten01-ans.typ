#import "/template/companion.typ": *

#solution([1], level: "hatten", title: [自分の出した光に、引きもどされる], aim: [遅延ポテンシャルを源の近くで展開し、遅れのどの次数が生き残るかを電荷の保存から見分けて、放射の反作用の力を、場そのものから導くこと。], fuda: "28-1, 28-2, 28-8", back: [第1節の遅延ポテンシャルと連続の式、第2節の $bold(A)$ と $dot(bold(p))$ の関係、第8節の部分積分と反作用の力])[
  #plan[
    遠くの場ではなく、源の中の場を求めます。源の中では遅れ $R \/ c$ がとても短いので、遅れた時刻の値を、今の時刻の値とその時間微分で書けます。$phi$ では、$R$ の何乗が残るかに注目すると、電荷の保存が使える項が見えます。

    電場は $-nabla phi - partial bold(A) \/ partial t$ なので、$phi$ と $bold(A)$ の両方から、$1 \/ c$ の同じ次数の項を集めます。$mu_0 = 1 \/ (epsilon_0 c^2)$ なので、$bold(A)$ には、はじめから $1 \/ c^2$ がかかっていることに気をつけます。

    最後に、求めた電場が電流にする仕事を計算し、放射電力と比べます。
  ]
  #solve[
    #strong[(1)]　遅延ポテンシャルの $rho(bold(r)', t - R \/ c)$ を、$R \/ c$ についてテイラー展開します。$bold(r)'$ を止めて時刻だけで展開するので、$t$ での微分が次々に現れます。
    $ rho(bold(r)', t - R / c) = rho - R / c (partial rho) / (partial t) + 1 / 2 (R / c)^2 (partial^2 rho) / (partial t^2) - 1 / 6 (R / c)^3 (partial^3 rho) / (partial t^3) + dots.c $
    右辺の $rho$ は、すべて今の時刻 $t$ の値です。これを $phi = (1 \/ 4 pi epsilon_0) integral rho(bold(r)', t - R \/ c) \/ R dif V'$ に入れます。1次の項では、展開の $R$ と、分母の $R$ が約分されます。
    $ phi_1 = -1 / (4 pi epsilon_0 c) integral (partial rho) / (partial t) dif V' = -1 / (4 pi epsilon_0 c) (dif Q) / (dif t) = 0 $
    2つめの等号では、積分の範囲が時刻によらないので、時間の微分を積分の外に出しました。最後の等号は、全電荷 $Q$ が一定だからです。

    言葉で言うと、次のとおりです。遅れの1次の効果は、遠くの電荷ほど古い値を使うことから出ます。ところが、古い値を使うことによるずれは $R$ に比例し、ポテンシャルは $1 \/ R$ に比例するので、どの場所の電荷も同じ重みで加わります。同じ重みで足すと、全電荷の変わる割合になり、電荷が保存するかぎり0です。

    #kotae[$phi_1 = -(1 \/ 4 pi epsilon_0 c) thin upright(d) Q \/ upright(d) t = 0$。1次の項では $R$ が約分され、全電荷の変わる割合だけが残るから。]

    #strong[(2)]　#strong[電流の積分]　$x$ 成分を調べます。双極子モーメントの $x$ 成分を時刻で微分し、連続の式 $partial rho \/ partial t = -op("div")' bold(J)$ を使います。
    $ dot(p)_x = integral x' (partial rho) / (partial t) dif V' = -integral x' op("div")' bold(J) dif V' $
    積の微分の公式 $op("div")' (x' bold(J)) = x' op("div")' bold(J) + J_x$ を使うと、右辺は次のように分かれます。
    $ dot(p)_x = -integral op("div")' (x' bold(J)) dif V' + integral J_x dif V' $
    第1項は、ガウスの定理で、源を囲む面を通る $x' bold(J)$ の流束になります。源の外では $bold(J) = bold(0)$ なので、0です。$y$、$z$ 成分も同じで、$integral bold(J) dif V' = dot(bold(p))$ です。

    #strong[どの次数を集めるか]　$phi$ の $n$ 次の項には $1 \/ c^n$ がかかります。$bold(A)$ の $n$ 次の項には、$mu_0 \/ c^n = 1 \/ (epsilon_0 c^(n + 2))$ がかかります。$phi$ の1次の項は0だったので、奇数次で最も低いのは、$phi$ の3次の項と $bold(A)$ の1次の項です。どちらも $1 \/ c^3$ の大きさです。

    #strong[$phi$ の3次の項]　3次の項では、$R^3$ と分母の $R$ から $R^2$ が残ります。
    $ phi_3 = -1 / (24 pi epsilon_0 c^3) (dif^3) / (dif t^3) integral rho(bold(r)', t) R^2 dif V' $
    $R^2 = abs(bold(r) - bold(r)')^2 = r^2 - 2 bold(r) dot bold(r)' + r'^2$ と展開すると、積分は3つに分かれます。
    $ integral rho R^2 dif V' = r^2 Q - 2 bold(r) dot bold(p) + integral rho r'^2 dif V' $
    $Q$ は一定なので、第1項は時刻で微分すると消えます。第3項は、$bold(r)$ によらない時刻だけの関数です。これを $g(t)$ とまとめて書くと、次のようになります。
    $ phi_3 = 1 / (12 pi epsilon_0 c^3) bold(r) dot dot.triple(bold(p)) + g(t) $

    #strong[$bold(A)$ の1次の項]　$phi$ と同じく $R$ が約分され、$integral bold(J) dif V' = dot(bold(p))$ が使えます。
    $ bold(A)_1 = -mu_0 / (4 pi c) (dif) / (dif t) integral bold(J) dif V' = -mu_0 / (4 pi c) dot.double(bold(p)) = -1 / (4 pi epsilon_0 c^3) dot.double(bold(p)) $

    #strong[電場と磁場]　$bold(r) dot dot.triple(bold(p))$ の勾配は $dot.triple(bold(p))$ で、$g(t)$ の勾配は0です。
    $ bold(E)_"奇" = -nabla phi_3 - (partial bold(A)_1) / (partial t) = (-1 / 12 + 1 / 4) dot.triple(bold(p)) / (pi epsilon_0 c^3) = dot.triple(bold(p)) / (6 pi epsilon_0 c^3) $
    右辺には $bold(r)$ がありません。源の中とすぐまわりでは、どこでも同じ向き、同じ大きさの、一様な電場です。磁場は $op("rot") bold(A)_1$ で、$bold(A)_1$ が場所によらないので、この次数では0です。

    次に残るのは $phi$ の5次と $bold(A)$ の3次の項です。どちらも $1 \/ c^5$ で、ここで求めた電場の $(a omega \/ c)^2$ 倍くらいなので、源が波長よりずっと小さければ無視できます。

    #kotae[$integral bold(J) dif V' = dot(bold(p))$。$bold(E)_"奇" = dot.triple(bold(p)) \/ (6 pi epsilon_0 c^3)$、磁場は0（どちらも $1 \/ c^3$ まで）。\ $bold(E)_"奇"$ は源の中の場所によらず、一様。]

    #strong[(3)]　#strong[仕事率]　電場が電流にする仕事率は、$bold(J) dot bold(E)$ の体積積分です。$bold(E)_"奇"$ は場所によらないので、積分の外に出せます。
    $ integral bold(J) dot bold(E)_"奇" dif V = bold(E)_"奇" dot integral bold(J) dif V = (dot(bold(p)) dot dot.triple(bold(p))) / (6 pi epsilon_0 c^3) $
    1周期で平均します。部分積分で、$dot.triple(bold(p))$ の微分を1つ $dot(bold(p))$ の側へ移すと
    $ integral dot(bold(p)) dot dot.triple(bold(p)) dif t = [dot(bold(p)) dot dot.double(bold(p))] - integral dot.double(bold(p)) dot dot.double(bold(p)) dif t $
    となります。1周期の始めと終わりでは運動の状態が同じなので、角かっこの項は0です。$1 \/ (epsilon_0 c^3) = mu_0 \/ c$ も使うと、平均の仕事率は次の式になります。
    $ lr(chevron.l integral bold(J) dot bold(E)_"奇" dif V chevron.r) = -(mu_0 chevron.l abs(dot.double(bold(p)))^2 chevron.r) / (6 pi c) $
    右辺は、双極子が出す放射電力 $mu_0 abs(dot.double(bold(p)))^2 \/ (6 pi c)$ の平均に、マイナスをつけたものです。源の電流は、自分のつくった電場から、放射で出ていくエネルギーとちょうど同じだけ、負の仕事をされています。

    #strong[1つの粒子]　位置 $bold(r)_q$ にある粒子では $bold(p) = q bold(r)_q$ なので、$dot.triple(bold(p)) = q dot(bold(a))$ です（$bold(a)$ は加速度）。磁場は0なので、力は電場からだけです。
    $ q bold(E)_"奇" = (q^2 dot(bold(a))) / (6 pi epsilon_0 c^3) = m tau dot(bold(a)), quad tau = q^2 / (6 pi epsilon_0 m c^3) $
    エネルギーの釣り合いから決めた、放射の反作用の力と同じ式です。

    #strong[この方法でわかること]　エネルギーの釣り合いが決めるのは、1周期で合わせた仕事だけです。平均で仕事をしない力を足しても条件は満たされるので、力は1つに決まりませんでした。また、何が粒子を押しているのかも、わかりません。

    この方法では、各時刻の電場が、向きも大きさも決まります。押しているのは、少し前の時刻の源そのものがつくった場です。その場は、源の中の1か所の動きではなく、源全体の双極子モーメント $bold(p)$ で決まり、源の中のすべての電荷に同じようにはたらきます。

    #kotae[仕事率の平均は $-mu_0 chevron.l abs(dot.double(bold(p)))^2 chevron.r \/ (6 pi c)$ で、放射電力の平均と大きさが同じ。粒子が受ける力は $m tau dot(bold(a))$。\ この方法では、各時刻の力が決まり、押しているのが源自身の少し前の場だとわかる。]
  ]
  #verify(
    unit: [$dot.triple(bold(p))$ の単位は C·m/s³、$epsilon_0 c^3$ の単位は (F/m)(m/s)³ $=$ F·m²/s³ です。割ると C/(F·m) $=$ V/m で、電場の単位です（C/F $=$ V）。],
    limit: [$c -> infinity$（影響が一瞬で伝わる）とすると、$bold(E)_"奇"$ は0になり、放射電力 $mu_0 abs(dot.double(bold(p)))^2 \/ (6 pi c)$ も0になります（$mu_0 = 1 \/ (epsilon_0 c^2)$）。反作用も放射も、遅れがあるから生まれます。角振動数 $omega$ の振動では $bold(E)_"奇"$ は $omega^3$ に比例し、ゆっくりした変化では0に近づきます。],
    number: [両端に球のある長さ 0.50 m のアンテナに、振れ幅 2.0 A、10 MHz の電流を流すと、$dot(p)$ の振れ幅は $2.0 times 0.50 = 1.0$~A·m です。$dot.triple(p) = -omega^2 dot(p)$ なので、$E_"奇"$ は電流と逆向きで、振れ幅は $mu_0 omega^2 times 1.0 \/ (6 pi c) approx 0.88$~V/m です。仕事率の平均の大きさ $(1 \/ 2) times 0.88 times 0.50 times 2.0 = 0.44$~W は、放射抵抗 0.22~Ω から求めた放射電力 $(1 \/ 2) times 0.22 times 2.0^2 = 0.44$~W と同じです。],
  )
  #pitfall[
    #slip([$phi$ の1次の項が0なので、$phi$ からの分はないとして、$bold(A)_1$ だけで電場を求める], [$bold(A)_1$ は $1 \/ c^3$ の大きさで、同じ大きさの項が $phi$ の3次にもあります。], [電場が $dot.triple(bold(p)) \/ (4 pi epsilon_0 c^3)$ と、1.5倍になります。(2) だけでは気づけませんが、(3) で、される仕事の大きさが放射電力の1.5倍になり、合いません。])
    #slip([$phi_3$ の符号を1つ落とし、2つの電場を同じ向きに足す], [$-1 \/ 24$ と $-2 bold(r) dot bold(p)$ で符号が2回変わって $phi_3$ は正になり、$-nabla$ でもう1回変わります。], [$1 \/ 12 + 1 \/ 4 = 1 \/ 3$ から電場が $dot.triple(bold(p)) \/ (3 pi epsilon_0 c^3)$ になり、(3) の仕事が放射電力の2倍になります。])
    #slip([源の場所の電場として、放射場 $mu_0 dot.double(p) sin theta \/ (4 pi r)$ を使う], [放射場は、$k r >> 1$ の遠くで残る項です。源の中は、近くの領域です。], [$r -> 0$ で限りなく大きくなります。また $dot.double(bold(p))$ に比例する電場では、$chevron.l dot(bold(p)) dot dot.double(bold(p)) chevron.r = 0$ なので、平均の仕事が0になってしまいます。])
  ]
  #further[
    波長よりずっと狭い範囲で、$N$ 個の電子が同じ位相でそろって振動すると、$bold(E)_"奇"$ は $N$ 倍になり、電子1個が受ける反作用の力も $N$ 倍です。そろった振動は、電子が1個だけのときの $N$ 倍の速さで弱まります。放射電力が $N^2$ 倍、振動のエネルギーが $N$ 倍になることとも合っています。
  ]
]
