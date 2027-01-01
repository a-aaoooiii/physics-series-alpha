import Std

/- 物理学全巻シリーズ　自習版 04–08
   本文・演習と対応する代数的な部分を証明する。力学法則、微分方程式の
   解、幾何学的な前提は別に確認する。係数の等式は分母を払った形で表す。
   Std のみを用いる。各定理の依存公理は末尾で出力する。 -/
open Lean.Grind
namespace Study
section Ring
variable {R : Type} [CommRing R]

-- 04 A　内積と外積の大きさの関係。符号の情報は平方時に消える。
theorem v04_gram (a b x y : R) :
    (a*x + b*y)^2 + (a*y - b*x)^2 = (a^2+b^2)*(x^2+y^2) := by grind

-- 04 H　同じ3観測点を通る軌道。s=t-1 として中央付近で展開する。
theorem v04_path (s : R) :
    (s+1)*((s+1)-2)*((s+1)-1)^2 = s^4-s^2 := by grind

-- 04 K　c=cos t、s=sin t の関係を仮定。エネルギーの2倍を計算する。
theorem v04_energy (c s t : R) (circle : c^2+s^2=1) :
    (-s)^2+c^2+2*t = 1+2*t := by grind

-- 05 第10節　運動エネルギーを重心運動と相対運動に分ける。1次元で両辺に 2(m+n) を掛けた式。
theorem v05_collision (m n u v : R) :
    (m+n)*(m*u^2+n*v^2) = (m*u+n*v)^2 + m*n*(u-v)^2 := by grind

-- 05 到達5(2)　半径差 h、角度差 w。面積の2倍。原点でも r で割らない。
theorem v05_sector (r h w : R) :
    ((r+h)^2-r^2)*w = 2*r*h*w+h^2*w := by grind

-- 05 H　原点を (a,b) 移したときの角運動量の1成分。2粒子分を足し合わせる。
theorem v05_origin (x y u v a b p q j k : R) :
    ((x-a)*q-(y-b)*p)+((u-a)*k-(v-b)*j) =
    (x*q-y*p)+(u*k-v*j)-(a*(q+k)-b*(p+j)) := by grind

-- 05 L　前後で全質量と全運動量が等しい場合、速度の基準を変えた補正が相殺する。
theorem v05_frame (k₁ k₂ p₁ p₂ m v : R) (momentum : p₁=p₂) :
    (2*k₁-2*v*p₁+m*v^2)-(2*k₂-2*v*p₂+m*v^2)=2*(k₁-k₂) := by grind

-- 06 D　近点と遠点の和・差から半長軸と離心率を読む。
theorem v06_apsides (a e : R) :
    a*(1-e)+a*(1+e)=2*a ∧ a*(1+e)-a*(1-e)=2*a*e := by grind

-- 06 H　重心の条件と質量和を組み合わせる。結論の係数は整数形。
theorem v06_binary (a b total : R) (sumMass : total=a+b) (arms : 2*a=b) :
    3*a=total ∧ 3*b=2*total := by grind

-- 07 第4節・B　支点の交換。異なる支点という条件がどこに要るかを分解する。
theorem v07_factor (i m a b : R) :
    (i+m*a^2)*b - (i+m*b^2)*a = (b-a)*(i-m*a*b) := by grind

-- 07 確認8.3　x=(ωg cos λ)t³/3。w=ωg cos λ として 3x の増分を展開。
-- ここで h は時刻の増分（問題文の落下高さとは別）。極限の存在や物理モデルの導出は含めない。
theorem v07_fall (w t h : R) :
    w*(t+h)^3-w*t^3 = h*(3*w*t^2 + 3*w*t*h + w*h^2) := by grind

-- 08 第5節　2行2列の積の行列式。
theorem v08_det (a b c d e f g h : R) :
    (a*e+b*g)*(c*f+d*h)-(a*f+b*h)*(c*e+d*g) = (a*d-b*c)*(e*h-f*g) := by grind

-- 08 D　斜めの基底で長さの2乗に現れる交差項。
theorem v08_basis (s t : R) :
    (s+t)^2+t^2=s^2+2*s*t+2*t^2 := by grind

-- 08 A　同じセンサー出力を生む入力の族と、読みから確定する差。
theorem v08_sensor (x y z h : R) :
    (x+h)+(y-h)=x+y ∧ (y-h)+(z+h)=y+z ∧ (x+y)-(y+z)=x-z := by grind
end Ring

section Field
variable {K : Type} [Field K]

-- 06 第6節の例題　E=k(e²-1)/(2p), p=a(1-e²) から 2aE=-k。e²=1 を除く。
theorem v06_orbit (p a e k E : K) (ellipse : 1-e^2 ≠ 0)
    (shape : p=a*(1-e^2)) (energy : 2*p*E=k*(e^2-1)) :
    2*a*E = -k := by
  have zero : (1-e^2)*(2*a*E+k)=0 := by grind
  grind

-- 07 B　周期の2乗の等式から支点間の条件を導く。異なる距離が必要。
theorem v07_pendulum (i m a b : K) (different : b≠a)
    (period : (i+m*a^2)*b=(i+m*b^2)*a) :
    i=m*a*b := by
  have zero : (b-a)*(i-m*a*b)=0 := by grind
  grind

-- 08 G　連立方程式が非退化なら解は高々1組。存在は本文で別に確認する。
theorem v08_unique (t b x y u v : K) (nonsingular : t≠1)
    (h₁ : x+y=1) (h₂ : x+t*y=b) (h₃ : u+v=1) (h₄ : u+t*v=b) :
    x=u ∧ y=v := by
  have zero : (t-1)*(y-v)=0 := by grind
  grind
end Field

end Study

#print axioms Study.v04_gram
#print axioms Study.v04_path
#print axioms Study.v04_energy
#print axioms Study.v05_collision
#print axioms Study.v05_sector
#print axioms Study.v05_origin
#print axioms Study.v05_frame
#print axioms Study.v06_apsides
#print axioms Study.v06_binary
#print axioms Study.v07_factor
#print axioms Study.v07_fall
#print axioms Study.v08_det
#print axioms Study.v08_basis
#print axioms Study.v08_sensor
#print axioms Study.v06_orbit
#print axioms Study.v07_pendulum
#print axioms Study.v08_unique
