#import "/template/physics.typ": *

#ans-chapter([第6節　リウヴィルの定理])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [自由な物体の運動の写像のヤコビアンが1であることを確かめ、点の集まりの形が変わっても面積と密度が変わらないことを、数で見ること。])[
  #strong[(1)]　正準方程式から $p$ は一定で、$q$ は速さ $p \/ m$ で増えるので
  $ q' = q + p / m t, quad p' = p $
  です。ヤコビアンは
  $ (partial (q', p')) / (partial (q, p)) = 1 dot 1 - t / m dot 0 = 1 $
  です。

  #strong[(2)]　$p t \/ m = 3.0 p$ なので、$(q, p) -> (q + 3.0 p, p)$ です。4つの角は
  $ (0, 0) -> (0, 0), quad (1, 0) -> (1, 0), quad (1, 2) -> (7, 2), quad (0, 2) -> (6, 2) $
  に移り、長方形は平行四辺形になります。底辺は 1 m、高さは 2 kg·m/s なので、面積は 2 J·s で、もとの長方形の面積 $1 times 2 = 2$~J·s と同じです。

  運動量の大きい点ほど速く進むので、形は横に傾きます。点の数も面積も変わらないので、一様に散らばった点の密度も変わりません（ステップ6）。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [単振動の解が表す写像のヤコビアンを計算し、時間を進める操作が面積を保つ正準変換であることを確かめること。])[
  $q$ と $p$ を、$q_0$ と $p_0$ で偏微分すると
  $ (partial q) / (partial q_0) = cos omega t, quad (partial q) / (partial p_0) = (sin omega t) / (m omega), quad (partial p) / (partial q_0) = -m omega sin omega t, quad (partial p) / (partial p_0) = cos omega t $
  なので
  $ (partial (q, p)) / (partial (q_0, p_0)) = cos^2 omega t - (sin omega t) / (m omega) (-m omega sin omega t) = cos^2 omega t + sin^2 omega t = 1 $
  です。1自由度ではヤコビアンはポアソン括弧 ${q, p}$（$q_0$、$p_0$ で計算したもの）と同じなので、${q, p} = 1$ で、時間を進める写像は正準変換です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [抵抗のある振動で $"tr" A < 0$ となり、面積が $ee^(-gamma t)$ の割合で縮むことを計算し、リウヴィルの定理があてはまらない理由を説明すること。抵抗がなければ $"tr" A = 0$ に戻ることを確かめること。])[
  #strong[(1)]　$dot(q) = p \/ m$、$dot(p) = -k q - (b \/ m) p$ の右辺を $q$ と $p$ で偏微分して並べると
  $ A = mat(0, 1 \/ m; -k, -b \/ m) $
  で、$"tr" A = -b \/ m = -0.20 "1/s"$ です。

  #strong[(2)]　$gamma = 0.20 "1/s"$ なので、$ee^(-gamma t) = ee^(-0.20 times 10) = ee^(-2) approx 0.14$ 倍です。

  #strong[(3)]　抵抗力の項 $-(b \/ m) p$ があるので、$q$ と $p = m dot(q)$ で書いたこの運動の式は、どんなハミルトニアンの正準方程式にもなりません。$"tr" A = -gamma != 0$ で、正準方程式で成り立った $"tr" A = 0$ が成り立たないからです。

  #strong[(4)]　$H = p^2 \/ (2 m) + U(q)$ では $partial^2 H \/ partial q partial p = 0$、$partial^2 H \/ partial p^2 = 1 \/ m$、$partial^2 H \/ partial q^2 = U''(q)$ なので、(1) と同じ手順で作る行列は
  $ A = mat(0, 1 \/ m; -U''(q), 0) $
  で、対角成分はどちらも0です。$U$ が何でも $"tr" A = 0$ で、面積は保たれます。(1) の $-b \/ m$ は、抵抗力の項 $-(b \/ m) p$ から入ったものでした。
]
]
