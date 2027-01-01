#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]

#exercise("TA", [A],kind:[初見問題])[
周長$L$のリング上で、運動量演算子は$-ii ℏ frac(dif,dif x)$です。周期境界条件を満たす滑らかな関数について、この演算子がエルミートになる理由を示してください。規格化された状態$psi(x)=(2+ii ee^(-4 pi ii x slash L)) slash sqrt(5 L)$で運動量を理想的に測ると、負の値が出る確率と、その直後の状態はどうなりますか。
]

#exercise("TB", [B],kind:[初見問題])[
正規直交基底で成分が$(1,2 ii) slash sqrt(5)$のケットを$|u chevron.r$とします。$hat(P)=|u chevron.r chevron.l u|$、$hat(A)=3 hat(P)-hat(1)$です。$hat(P)$の行列を書き、スペクトル分解から$hat(A)^4$の行列を求めてください。演算子はすべて無次元です。
]

#exercise("TC", [C],kind:[初見問題])[
直線上の規格化された状態の運動量表示は$g(p)=C ee^(-p^2 slash (4 s^2)) ee^(ii b p^2 slash (2 ℏ))$です。$C>0$は規格化定数、$s>0$は運動量、実数$b$は長さを運動量で割った次元をもちます。運動量表示で$[hat(x),hat(p)]$を求め、$sigma_x sigma_p$が不確定性関係の下限に達する$b$をすべて求めてください。
]

#pagebreak()
#part[問題D〜F]

測定する時刻と、状態を用意した時刻を書き分けてください。演算子をかけて新しい状態を作ったときは、確率を求める前に、その状態の大きさも確かめましょう。各問の最後に、結果を確かめる計算を1つ書き添えてください。

#exercise("TD", [D],kind:[初見問題])[
直線上の自由粒子の質量は$m$です。ハイゼンベルク描像で、時刻0と時刻$T>0$の位置の交換子をこの順で求めてください。途中で測定せず、同じ初期状態から別々に求めた位置の標準偏差が両時刻で同じ値$d$でした。一般の不確定性関係から$d$の下限を求めてください。
]

#exercise("TE", [E],kind:[初見問題])[
調和振動子の数演算子の固有状態$|3 chevron.r$に位置演算子$hat(x)$をかけ、結果を規格化して新しい状態を作ります。新しい状態で数演算子を測るとき、出る値と確率、平均を求めてください。基底状態は$|0 chevron.r$です。
]

#exercise("TF", [F],kind:[初見問題])[
調和振動子のコヒーレント状態$|alpha chevron.r$で$|alpha|^2=2$です。$hat(a)^dagger |alpha chevron.r$の大きさを求め、規格化したあとで数演算子を測って1が出る確率を求めてください。新しい状態もコヒーレント状態ですか。
]

#pagebreak()
#part[問題G〜I]


#exercise("TG", [G],kind:[初見問題])[
正規直交基底$|u chevron.r, |v chevron.r$で、無次元の観測量$hat(B)$は$hat(B)|u chevron.r=2|u chevron.r+ii |v chevron.r$を満たし、行列の対角成分の和は5です。行列と固有値を求め、規格化された状態での期待値の範囲を答えてください。
]

#exercise("TH", [H],kind:[初見問題])[
正規直交基底$|1 chevron.r,|2 chevron.r,|3 chevron.r$がそれぞれエネルギー$E,E,2 E$に対応します。$E>0$です。状態$(|1 chevron.r+ii |2 chevron.r+2|3 chevron.r) slash sqrt(6)$でエネルギーだけを理想的に測り、続けて$|u chevron.r=(|1 chevron.r-ii |2 chevron.r) slash sqrt(2)$への射影を測ります。最初に$E$が出る確率と、その場合に次の測定で1が出る条件付き確率を求めてください。
]

#exercise("TI", [I],kind:[初見問題])[
直線上で、規格化された波束$f(x)$は$|x|<a$の外で0です。$d>2 a>0$とし、$psi(x)=C(f(x)+f(x-d))$とします。$C>0$を決め、$f$の運動量表示$g(p)$を使って$psi$の運動量の確率密度を書いてください。2つの項の位相差が$pi$になる最小の正の運動量も求めてください。変換の指数は$-ii p x slash ℏ$です。
]

#pagebreak()
#part[問題J〜L]

#exercise("TJ", [J],kind:[初見問題])[
直線上の粒子のハミルトニアンは$hat(H)=hat(p)^2 slash (2 m)+c hat(x)^4$で、$c>0$です。初めに位置の平均は0、3乗の平均は$-d^3$です。$d>0$は長さです。交換子から運動量の平均の初めの変化率を求め、平均位置での力と比べてください。必要な期待値はすべて存在します。
]

#exercise("TK", [K],kind:[初見問題])[
質量$m$、角振動数$omega$の調和振動子で、$ell=sqrt(ℏ slash (m omega))$とします。数演算子の固有状態を使い、$chevron.l 4|hat(x)|2 chevron.r$と$chevron.l 4|hat(x)^2|2 chevron.r$を求めてください。さらに、状態$(|2 chevron.r-|4 chevron.r) slash sqrt(2)$での位置の分散を求めてください。
]

#exercise("TL", [L],kind:[初見問題])[
角振動数$omega$の調和振動子を$t=0$に$alpha=1+ii$のコヒーレント状態に用意します。途中で測定せず、位置の平均が初めの値に戻る最初の正の時刻を求めてください。その時刻に初めの状態への射影を測ると、1が出る確率はいくらですか。
]

