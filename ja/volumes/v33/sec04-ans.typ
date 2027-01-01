#import "/template/physics.typ": *

#ans-chapter([第4節　応答係数])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [ヤコビアンの入れ替え・連鎖の規則で、偏微分の関係を機械的に導けること。], back: [第32巻第2節の状態方程式])[
  #strong[(1)]　3つの偏微分をヤコビアンで書くと
  $ ((partial x) / (partial y))_z &= frac(partial(x,z),partial(y,z)) \
    ((partial y) / (partial z))_x &= frac(partial(y,x),partial(z,x))=frac(partial(x,y),partial(x,z)) \
    ((partial z) / (partial x))_y &= frac(partial(z,y),partial(x,y))=frac(partial(y,z),partial(y,x)) $
  です（上と下の両方で入れ替えると、符号は2回変わって元に戻ります）。積は、連鎖の規則で
  $ (partial(x, y)) / (partial(x, z)) (partial(x, z)) / (partial(y, z)) (partial(y, z)) / (partial(y, x)) = (partial(x, y)) / (partial(y, x)) = -1 $
  です（最後は、下の組を入れ替えると$-(partial(x, y) slash partial(x, y)) = -1$）。

  #strong[(2)]　$P = n R T slash V$、$V = n R T slash P$、$T = P V slash (n R)$から
  $ ((partial P) / (partial V))_T ((partial V) / (partial T))_P ((partial T) / (partial P))_V = (-(n R T) / V^2) frac(n R,P) frac(V,n R) = -(n R T) / (P V) = -1 $
  です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [理想気体の応答係数を求め、定理を確かめ、断熱圧縮率が等温圧縮率より小さくなる理由を説明できること。], back: [第32巻第4節の断熱圧縮とマイヤーの関係式])[
  #strong[(1)]　$V = n R T slash P$から$(partial V slash partial T)_P = n R slash P = V slash T$、$(partial V slash partial P)_T = -n R T slash P^2 = -V slash P$なので、$alpha = 1 slash T$、$kappa_T = 1 slash P$です。定理の右辺は
  $ (T V alpha^2) / kappa_T = frac(T V P,T^2) = (P V) / T = n R $
  で、マイヤーの関係式と一致します。

  #strong[(2)]　定圧熱容量は$n(c+R)$、定積熱容量は$n c$です。比を取ると$gamma=(c+R) slash c>1$なので
  $ kappa_S=frac(kappa_T,gamma)=frac(c,(c+R)P)<frac(1,P)=kappa_T $
  です。別の方法で確かめます。可逆断熱圧縮では$P V^gamma$が一定です。両辺の対数を微分すると
  $ frac(dif P,P)+gamma frac(dif V,V)=0 $
  です。$-upright(d) V slash (V dif P)$を求めると、やはり$1 slash (gamma P)$になります。

  断熱圧縮では、外からされた仕事の分だけ内部エネルギーが増え、温度が上がります。等温圧縮ではこの分の熱が外に出ます。同じ体積まで圧縮すると断熱圧縮のほうが高圧になるため、圧力の上昇幅をそろえると断熱圧縮のほうが体積の減り方は小さくなります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [熱容量からエントロピーを積分で求め、第三法則が熱容量や$(partial P slash partial T)_V$、体膨張率の低温でのふるまいを決めることを確かめること。], back: [第3節ステップ1のマクスウェルの関係式])[
  #strong[(1)]　体積一定なので$dif S = C_V dif T slash T = a T^2 dif T$です。0から$T$まで積分して
  $ S(T) - S(0) = frac(a T^3,3) = (1.9 times 10^(-3) times 10^3) / 3 "J/K" approx 0.63 "J/K" $
  です。積分は有限で、第三法則と合っています。

  #strong[(2)]　$S(T) - S(T_0) = C_0 ln(T slash T_0)$で、$T_0 -> 0$では限りなく大きくなります。温度0のエントロピーが有限の一定の値だとすると、これと合いません。第三法則が成り立つなら、熱容量は低い温度で0に近づく必要があります。

  熱容量が一定という近似は、通常の温度では使えても、温度0の近くまでは使えません。第1節の理想気体のエントロピーも、$U = n c T$を入れると$T -> 0$で限りなく小さくなるので、とても低い温度では使えない式です。

  実際の固体の熱容量も低温で0に近づき、電気を通さない固体では(1)のように温度の3乗に比例すること（金属では、温度に比例する部分が加わること）が、実験で知られています。

  #strong[(3)]　マクスウェルの関係式（第3節）から$(partial P slash partial T)_V = (partial S slash partial V)_T$です。第三法則から、温度を0に近づけると、体積を変える等温の過程でのエントロピーの変化は0に近づくので、$(partial S slash partial V)_T -> 0$、つまり$(partial P slash partial T)_V -> 0$です。さらに、確認問題4.1の関係から$(partial V slash partial T)_P = -(partial V slash partial P)_T (partial P slash partial T)_V$、つまり$alpha = kappa_T (partial P slash partial T)_V$なので、$kappa_T$が有限なら体膨張率も0に近づきます。
]
]
