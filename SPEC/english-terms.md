# 英語版の用語表

英語版（`en/volumes/`）で使う英語を、ここで1つに決める。決まりの本体は [english.md](english.md)。
同じ日本語の言葉には、ここに書いた英語だけを使う。`/` で区切った語は、どれも使ってよい（文の形や意味に合わせて選ぶ）。
この表は `tools/encheck.py` と `tools/enterms.py` が読む。直すときは、この表の行を直し、すでに訳した巻も直す（`python3 tools/encheck.py N` が、表と違う訳を拾う）。

- 1つの節で使う言葉だけを見るには、`python3 tools/enterms.py N 節` を使う（日本語の原稿を読んで、出てくる言葉と英語を並べる）。
- 「種類」：題＝節の題、新＝設計図の「新しく入るもの」、他＝本文が英語を添えているほかの言葉。
- 英語は、文の中での形（小文字・単数形）で書いてある。複数形や、文の始めの大文字は、文に合わせてよい。人の名前だけは大文字のまま。
- 2人の名前をつなぐときと、work–energy・energy–momentum・spin–orbit は、ハイフンではなく en ダッシュ（–）。

## 全巻で使う基本の言葉

### 本の部品と呼び名

| 日本語 | English |
|---|---|
| 本冊 | Textbook |
| 別冊解答 | Solutions book / Solutions |
| 別冊 | Solutions book |
| 巻 | Volume |
| 節 | Section |
| 部 | Part |
| この巻の地図 | Map of This Volume |
| 入口テスト | Readiness Test / Readiness Problem |
| 到達テスト | Mastery Test / Mastery Problem |
| 確認問題 | Problem |
| 例題 | Example |
| ステップ | Step |
| 図 | Figure |
| 式 | equation / expression / formula |
| 思い出そう | Recall |
| 深追い注意 | Save this for later |
| 1行まとめ | In short |
| クリア条件 | section checklist |
| 記号と言葉 | Symbols and Terms |
| SI に戻す | Converting Back to SI Units |
| 深追い | Save this for later |

### 数学の基本の語

| 日本語 | English |
|---|---|
| 原点 | origin |
| 座標 | coordinate |
| 座標軸 | coordinate axis / axis |
| 座標系 | coordinate system / frame |
| 直交座標 | Cartesian coordinates |
| 極座標 | polar coordinates |
| 円筒座標 | cylindrical coordinates |
| 球座標 | spherical coordinates |
| 方位角 | azimuthal angle |
| 天頂角 | polar angle |
| 大きさ | magnitude / size / length |
| 向き | direction |
| 符号 | sign |
| 傾き | slope |
| 切片 | intercept |
| 接線 | tangent line / tangent |
| 法線 | normal |
| 単位法線 | unit normal |
| 単位ベクトル | unit vector |
| 基本ベクトル | standard basis vector / unit vector |
| 成分 | component |
| 関数 | function |
| 変数 | variable |
| 定数 | constant |
| 係数 | coefficient |
| 項 | term |
| 次数 | order / degree |
| 左辺 | left-hand side |
| 右辺 | right-hand side |
| 両辺 | both sides |
| 分子（分数） | numerator |
| 分母 | denominator |
| 約分 | cancel |
| 平方完成 | completing the square / complete the square |
| 展開（式） | expand |
| 代入する | substitute / put in |
| 微分 | derivative / differentiation / differentiate |
| 微分する | differentiate |
| 積分 | integral / integration / integrate |
| 積分する | integrate |
| 被積分関数 | integrand |
| 不定積分 | indefinite integral |
| 増分 | increment |
| 変化の割合 | rate of change |
| 極限 | limit |
| 収束 | convergence / converge |
| 発散（級数・値） | divergence / diverge |
| 近似 | approximation |
| 誤差 | error |
| 桁 | order of magnitude / digit |
| 見積もり | estimate |
| 比例 | proportional |
| 反比例 | inversely proportional |
| 一様 | uniform |
| 一定 | constant |
| 恒等式 | identity |
| 不等式 | inequality |
| 連立方程式 | system of equations |
| 解 | solution |
| 実部 | real part |
| 虚部 | imaginary part |
| 複素共役 | complex conjugate |
| 絶対値 | absolute value / magnitude |
| 偶関数 | even function |
| 奇関数 | odd function |
| 周期 | period |
| 整数 | integer |
| 自然数 | positive integer / natural number |
| 実数 | real number |
| 長方形 | rectangle |
| 円板 | disk |
| 球 | sphere / ball |
| 球殻 | spherical shell |
| 円柱 | cylinder |
| 立方体 | cube |
| 時計回り | clockwise |
| 反時計回り | counterclockwise |
| 境界 | boundary |
| 領域 | region |
| 重ね合わせ | superposition |
| 添字 | index / subscript |
| 行 | row / line |
| 回転 | rotation / rotate |
| 列 | column |
| 単位行列 | identity matrix |

### 物理の基本の語

| 日本語 | English |
|---|---|
| 物体 | object / body |
| 質点 | point particle / particle |
| 粒子 | particle |
| 質点系 | system of particles |
| 剛体 | rigid body |
| 連続体 | continuum / continuous body |
| 質量 | mass |
| 力 | force |
| 合力 | net force |
| 重力 | gravity / gravitational force |
| 万有引力 | universal gravitation / gravitation |
| ばね | spring |
| ばね定数 | spring constant |
| おもり | weight / mass / bob |
| 糸 | string |
| 張力 | tension |
| 摩擦 | friction |
| なめらか | smooth / frictionless |
| 抵抗（空気など） | drag / resistance |
| 斜面 | incline / slope |
| 台車 | cart |
| 床 | floor |
| つり合い | balance / equilibrium |
| 速さ | speed |
| 速度 | velocity |
| 加速度 | acceleration |
| 角速度 | angular velocity |
| 角振動数 | angular frequency |
| 振動数 | frequency |
| 振幅 | amplitude |
| 波長 | wavelength |
| 波数 | wavenumber |
| 周期（時間） | period |
| ポテンシャルエネルギー | potential energy |
| 位置エネルギー | potential energy |
| 運動エネルギー | kinetic energy |
| 全エネルギー | total energy |
| 仕事率 | power |
| 保存 | conservation / conserved |
| 対称性 | symmetry |
| 電荷 | charge |
| 電気素量 | elementary charge |
| 点電荷 | point charge |
| 電流 | current |
| 導線 | wire |
| コイル | coil |
| 回路 | circuit |
| 抵抗（回路） | resistance / resistor |
| コンデンサー | capacitor |
| 電圧 | voltage |
| 電場 | electric field |
| 磁場 | magnetic field |
| 磁束密度 | magnetic field |
| 静電ポテンシャル | electrostatic potential |
| 電位 | electrostatic potential / potential |
| 真空 | vacuum |
| 光速 | speed of light |
| 慣性系 | inertial frame |
| 温度 | temperature |
| 圧力 | pressure |
| 体積 | volume |
| 気体 | gas |
| 液体 | liquid |
| 固体 | solid |
| 熱 | heat |
| 系 | system |
| 熱浴 | heat bath |
| 状態 | state |
| 平均 | mean / average |
| ゆらぎ | fluctuation |
| 分布 | distribution |
| 電子 | electron |
| 陽子 | proton |
| 中性子 | neutron |
| 原子核 | nucleus / nuclei / nuclear |
| 準位 | level |
| 縮退 | degenerate / degeneracy |
| もつれ | entanglement / entangled |

### 高校の言い方

| 日本語 | English |
|---|---|
| 高校の数学 | high school math |
| 高校の数学Ⅲ | high school calculus |
| 数学Ⅲ | high school calculus |
| 物理基礎 | high school physics |
| 高校の物理 | high school physics |

## 使わない英語

左の言い方を見つけたら、右に直す（`tools/encheck.py` が拾う）。

| 使わない | 使う |
|---|---|
| rot | curl |
| electric flux density | electric displacement |
| tunnel effect | quantum tunneling |
| state quantity | state function |
| equation of continuity | continuity equation |
| Gauss's theorem | divergence theorem |
| Gauss' theorem | divergence theorem |
| irrotational field | curl-free field |
| solenoidal field | divergence-free field |
| black-body | blackbody |
| Napier's constant | Euler's number |
| canonical equations | Hamilton's equations |
| universal gravity | universal gravitation |
| high-school | high school |
| wave number | wavenumber |
| Lorentz gauge | Lorenz gauge |
| work-energy | work–energy |
| spin-orbit | spin–orbit |
| energy-momentum | energy–momentum |
| confirmation problem | Problem |
| entrance test | Readiness Test |
| answer book | Solutions book |

## 第1部　運動と変化 → Motion and Change

### 第1巻　変化を数える：微分・積分と1次元の運動 → Measuring Change: Derivatives, Integrals, and Motion in One Dimension

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 1-1 | 位置と時間 | Position and Time | 題 |
| 1-1 | 位置の関数 | position as a function of time | 新 |
| 1-1 | 変位 | displacement | 新 |
| 1-1 | 位置 | position | 新 |
| 1-1 | 道のり | distance traveled | 新 |
| 1-1 | 原点 | origin | 他 |
| 1-1 | 時刻 | time | 他 |
| 1-2 | 速度と微分 | Velocity and Derivatives | 題 |
| 1-2 | 速度 | velocity | 新 |
| 1-2 | 微分 | differentiation | 新 |
| 1-2 | 導関数 | derivative | 新 |
| 1-2 | 平均の速度 | average velocity | 新 |
| 1-2 | 極限 | limit | 新 |
| 1-2 | 速さ | speed | 新 |
| 1-3 | 微分の計算規則 | Rules for Differentiation | 題 |
| 1-3 | 積の微分 | product rule | 新 |
| 1-3 | 商の微分 | quotient rule | 新 |
| 1-3 | 合成関数 | composite function | 新 |
| 1-3 | 合成関数の微分 | chain rule | 新 |
| 1-4 | 加速度と2階微分 | Acceleration and Second Derivatives | 題 |
| 1-4 | 加速度 | acceleration | 新 |
| 1-4 | 2階微分 | second derivative | 新 |
| 1-5 | 積分 | Integrals | 題 |
| 1-5 | 定積分 | definite integral | 新 |
| 1-5 | 微積分の基本定理 | fundamental theorem of calculus | 新 |
| 1-5 | 原始関数 | antiderivative | 新 |
| 1-5 | 初期条件 | initial condition | 新 |
| 1-5 | 不定積分 | indefinite integral | 他 |
| 1-6 | 積分の計算技術 | Techniques of Integration | 題 |
| 1-6 | 置換積分 | integration by substitution | 新 |
| 1-6 | 部分積分 | integration by parts | 新 |
| 1-7 | 運動の法則 | The Laws of Motion | 題 |
| 1-7 | 運動方程式 | equation of motion | 新 |
| 1-7 | 慣性の法則 | law of inertia | 新 |
| 1-7 | 作用反作用の法則 | law of action and reaction | 新 |
| 1-8 | 運動方程式を積分する | Integrating the Equation of Motion | 題 |
| 1-8 | 一定の力のもとでの運動 | motion under a constant force | 新 |
| 1-8 | 時間に依存する力 | time-dependent force | 新 |
| 1-9 | 仕事と運動エネルギー | Work and Kinetic Energy | 題 |
| 1-9 | 仕事 | work | 新 |
| 1-9 | 運動エネルギー | kinetic energy | 新 |
| 1-9 | 仕事と運動エネルギーの関係 | work–energy theorem | 新 |
| 1-10 | ポテンシャルエネルギーとエネルギー保存 | Potential Energy and Energy Conservation | 題 |
| 1-10 | ポテンシャルエネルギー | potential energy | 新 |
| 1-10 | 力学的エネルギー | mechanical energy | 新 |
| 1-10 | 力学的エネルギー保存則 | conservation of mechanical energy | 新 |
| 1-10 | 折り返し点 | turning point | 新 |
| 1-10 | エネルギー図 | energy diagram | 新 |
| 1-10 | 無限大までの積分 | integral to infinity | 新 |

### 第2巻　近似の技術：テイラー展開・指数関数・オイラーの公式 → The Art of Approximation: Taylor Expansion, the Exponential Function, and Euler's Formula

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 2-1 | 1次の近似 | Linear Approximation | 題 |
| 2-1 | 1次の近似 | linear approximation | 新 |
| 2-2 | 指数関数と対数関数 | Exponential and Logarithmic Functions | 題 |
| 2-2 | 指数関数 | exponential function | 新 |
| 2-2 | 自然対数 | natural logarithm | 新 |
| 2-2 | ネイピア数 | Euler's number | 新 |
| 2-3 | 三角関数の微分 | Derivatives of Trigonometric Functions | 題 |
| 2-3 | 三角関数の微分 | derivatives of trigonometric functions | 新 |
| 2-3 | 逆三角関数 | inverse trigonometric functions | 新 |
| 2-4 | テイラー展開 | Taylor Expansion | 題 |
| 2-4 | テイラー展開 | Taylor expansion | 新 |
| 2-4 | テイラー多項式 | Taylor polynomial | 他 |
| 2-4 | テイラーの定理 | Taylor's theorem | 他 |
| 2-4 | 剰余 | remainder | 他 |
| 2-5 | 級数と収束 | Series and Convergence | 題 |
| 2-5 | 級数 | series | 新 |
| 2-5 | 部分和 | partial sum | 新 |
| 2-5 | 級数の収束 | convergence of a series | 新 |
| 2-5 | 級数の発散 | divergence of a series | 新 |
| 2-5 | 等比級数 | geometric series | 新 |
| 2-5 | 比の判定 | ratio test | 新 |
| 2-5 | べき級数 | power series | 新 |
| 2-5 | 収束半径 | radius of convergence | 新 |
| 2-5 | テイラー級数 | Taylor series | 新 |
| 2-6 | 複素数と複素平面 | Complex Numbers and the Complex Plane | 題 |
| 2-6 | 複素数 | complex number | 新 |
| 2-6 | 複素平面 | complex plane | 新 |
| 2-6 | 極形式 | polar form | 新 |
| 2-6 | 偏角 | argument | 新 |
| 2-6 | 偏角の主値 | principal value of the argument | 新 |
| 2-6 | ド・モアブルの定理 | De Moivre's theorem | 新 |
| 2-6 | 回転と拡大としての積 | multiplication as rotation and scaling | 新 |
| 2-6 | 実軸 | real axis | 他 |
| 2-6 | 虚軸 | imaginary axis | 他 |
| 2-6 | 絶対値 | absolute value | 他 |
| 2-7 | オイラーの公式 | Euler's Formula | 題 |
| 2-7 | オイラーの公式 | Euler's formula | 新 |
| 2-7 | 複素指数関数 | complex exponential function | 新 |
| 2-7 | 双曲線関数 | hyperbolic functions | 新 |
| 2-8 | 物理の近似と見積もり | Approximation and Estimation in Physics | 題 |
| 2-8 | 小角近似 | small-angle approximation | 新 |
| 2-8 | 次元（物理量） | dimension (of a physical quantity) | 新 |
| 2-8 | 次元解析 | dimensional analysis | 新 |
| 2-8 | 桁の見積もり | order-of-magnitude estimate | 新 |

### 第3巻　運動方程式を解く：微分方程式と1自由度の振動 → Solving the Equation of Motion: Differential Equations and Oscillations with One Degree of Freedom

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 3-1 | 微分方程式とは | What Is a Differential Equation? | 題 |
| 3-1 | 微分方程式 | differential equation | 新 |
| 3-1 | 一般解 | general solution | 新 |
| 3-1 | 特解 | particular solution | 新 |
| 3-2 | 変数分離 | Separation of Variables | 題 |
| 3-2 | 変数分離 | separation of variables | 新 |
| 3-3 | 抵抗のある運動 | Motion with Drag | 題 |
| 3-3 | 抵抗力 | drag force | 新 |
| 3-3 | 終端速度 | terminal velocity | 新 |
| 3-4 | 1階線形微分方程式 | First-Order Linear Differential Equations | 題 |
| 3-4 | 1階線形微分方程式 | first-order linear differential equation | 新 |
| 3-4 | 積分因子 | integrating factor | 新 |
| 3-5 | 単振動 | Simple Harmonic Motion | 題 |
| 3-5 | 単振動 | simple harmonic motion | 新 |
| 3-5 | 角振動数 | angular frequency | 新 |
| 3-5 | 位相 | phase | 新 |
| 3-6 | 2階線形微分方程式 | Second-Order Linear Differential Equations | 題 |
| 3-6 | 線形同次方程式 | linear homogeneous equation | 新 |
| 3-6 | 特性方程式 | characteristic equation | 新 |
| 3-6 | 重ね合わせの原理 | principle of superposition | 新 |
| 3-7 | 複素数で解く振動 | Solving Oscillations with Complex Numbers | 題 |
| 3-7 | 複素表示（振動） | complex representation | 新 |
| 3-7 | 複素振幅 | complex amplitude | 他 |
| 3-8 | 減衰振動 | Damped Oscillations | 題 |
| 3-8 | 減衰振動 | damped oscillation | 新 |
| 3-8 | 臨界減衰 | critical damping | 新 |
| 3-8 | 過減衰 | overdamping | 新 |
| 3-8 | 減衰係数 | damping coefficient | 他 |
| 3-9 | 強制振動と共鳴 | Forced Oscillations and Resonance | 題 |
| 3-9 | 非同次方程式 | inhomogeneous equation | 新 |
| 3-9 | 強制振動 | forced oscillation | 新 |
| 3-9 | 共鳴 | resonance | 新 |
| 3-10 | 共鳴の鋭さ | The Sharpness of Resonance | 題 |
| 3-10 | Q値 | Q factor | 新 |
| 3-10 | 共鳴の幅 | resonance width | 新 |
| 3-10 | 複素表示の時間平均 | time average in the complex representation | 新 |
| 3-11 | 平衡点のまわりの小さな振動 | Small Oscillations about an Equilibrium Point | 題 |
| 3-11 | 平衡点 | equilibrium point | 新 |
| 3-11 | 平衡点の安定性 | stability of equilibrium | 新 |
| 3-11 | 微小振動の近似 | small-oscillation approximation | 新 |

### 第4巻　空間へ：ベクトル・偏微分・勾配と、仕事とエネルギー → Into Space: Vectors, Partial Derivatives, the Gradient, and Work and Energy

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 4-1 | ベクトル | Vectors | 題 |
| 4-1 | ベクトルの成分 | components of a vector | 新 |
| 4-1 | 基本ベクトル | standard basis vectors | 新 |
| 4-2 | 内積 | The Dot Product | 題 |
| 4-2 | 内積 | dot product | 新 |
| 4-2 | 直交 | orthogonal | 新 |
| 4-3 | 外積 | The Cross Product | 題 |
| 4-3 | 外積 | cross product | 新 |
| 4-3 | 右手系 | right-handed system | 新 |
| 4-3 | スカラー三重積 | scalar triple product | 新 |
| 4-3 | ベクトル三重積 | vector triple product | 新 |
| 4-4 | 位置・速度・加速度のベクトル | Position, Velocity, and Acceleration Vectors | 題 |
| 4-4 | 位置ベクトル | position vector | 新 |
| 4-4 | 速度ベクトル | velocity vector | 新 |
| 4-4 | 加速度ベクトル | acceleration vector | 新 |
| 4-4 | 等速円運動 | uniform circular motion | 新 |
| 4-4 | 角速度 | angular velocity | 新 |
| 4-5 | 3次元の運動方程式 | The Equation of Motion in Three Dimensions | 題 |
| 4-5 | 3次元の運動方程式 | equation of motion in three dimensions | 新 |
| 4-5 | 放物運動 | projectile motion | 新 |
| 4-6 | 偏微分 | Partial Derivatives | 題 |
| 4-6 | 多変数関数 | function of several variables | 新 |
| 4-6 | 偏微分 | partial derivative | 新 |
| 4-6 | 偏微分の順序交換 | interchange of the order of partial differentiation | 新 |
| 4-7 | 全微分と連鎖律 | Total Differentials and the Chain Rule | 題 |
| 4-7 | 全微分 | total differential | 新 |
| 4-7 | 多変数の1次の近似 | linear approximation of a function of several variables | 新 |
| 4-7 | 多変数の連鎖律 | chain rule for functions of several variables | 新 |
| 4-8 | 勾配 | The Gradient | 題 |
| 4-8 | 勾配 | gradient | 新 |
| 4-8 | 方向微分 | directional derivative | 新 |
| 4-8 | ナブラ | nabla | 新 |
| 4-9 | 線積分と仕事 | Line Integrals and Work | 題 |
| 4-9 | 線積分 | line integral | 新 |
| 4-9 | パラメータ表示 | parametric representation | 新 |
| 4-10 | 保存力とポテンシャル | Conservative Forces and Potential Energy | 題 |
| 4-10 | 保存力 | conservative force | 新 |
| 4-10 | ポテンシャル（3次元） | potential energy (in three dimensions) | 新 |
| 4-11 | 3次元の力学的エネルギー保存 | Conservation of Mechanical Energy in Three Dimensions | 題 |
| 4-11 | 力学的エネルギー保存則（3次元） | conservation of mechanical energy (in three dimensions) | 新 |
| 4-11 | 仕事率 | power | 新 |

### 第5巻　保存則：運動量・角運動量と質点系、重積分 → Conservation Laws: Momentum, Angular Momentum, Systems of Particles, and Multiple Integrals

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 5-1 | 運動量と力積 | Momentum and Impulse | 題 |
| 5-1 | 運動量 | momentum | 新 |
| 5-1 | 力積 | impulse | 新 |
| 5-1 | 運動量保存則 | conservation of momentum | 新 |
| 5-2 | 衝突 | Collisions | 題 |
| 5-2 | 弾性衝突 | elastic collision | 新 |
| 5-2 | 非弾性衝突 | inelastic collision | 新 |
| 5-2 | 反発係数 | coefficient of restitution | 新 |
| 5-2 | 完全非弾性衝突 | perfectly inelastic collision | 他 |
| 5-3 | 質点系と重心 | Systems of Particles and the Center of Mass | 題 |
| 5-3 | 重心 | center of mass | 新 |
| 5-3 | 内力と外力 | internal and external forces | 新 |
| 5-3 | 内力 | internal force | 他 |
| 5-3 | 外力 | external force | 他 |
| 5-4 | 角運動量とトルク | Angular Momentum and Torque | 題 |
| 5-4 | 角運動量 | angular momentum | 新 |
| 5-4 | トルク | torque | 新 |
| 5-5 | 中心力と角運動量保存 | Central Forces and Conservation of Angular Momentum | 題 |
| 5-5 | 中心力 | central force | 新 |
| 5-5 | 角運動量保存則 | conservation of angular momentum | 新 |
| 5-5 | 面積速度 | areal velocity | 新 |
| 5-6 | 重積分 | Multiple Integrals | 題 |
| 5-6 | 重積分 | multiple integral | 新 |
| 5-6 | 累次積分 | iterated integral | 新 |
| 5-6 | 体積積分 | volume integral | 新 |
| 5-6 | 極座標 | polar coordinates | 新 |
| 5-6 | 面積要素 | area element | 他 |
| 5-7 | 座標変換とヤコビアン | Change of Coordinates and the Jacobian | 題 |
| 5-7 | 円筒座標 | cylindrical coordinates | 新 |
| 5-7 | 球座標 | spherical coordinates | 新 |
| 5-7 | ヤコビアン | Jacobian | 新 |
| 5-7 | 体積要素 | volume element | 新 |
| 5-8 | 連続体の質量と重心 | Mass and Center of Mass of Continuous Bodies | 題 |
| 5-8 | 密度 | density | 新 |
| 5-8 | 連続体の重心 | center of mass of a continuous body | 新 |
| 5-8 | 連続体 | continuum | 他 |
| 5-8 | 線密度 | linear density | 他 |
| 5-8 | 面密度 | surface density | 他 |
| 5-9 | 慣性モーメント | Moment of Inertia | 題 |
| 5-9 | 回転の運動エネルギー | rotational kinetic energy | 新 |
| 5-9 | 慣性モーメント | moment of inertia | 新 |
| 5-9 | 平行軸の定理 | parallel axis theorem | 新 |
| 5-10 | 重心運動と相対運動 | Center-of-Mass Motion and Relative Motion | 題 |
| 5-10 | 重心運動と相対運動の分離 | separation into center-of-mass and relative motion | 新 |

### 第6巻　惑星の軌道：中心力とケプラー問題 → Planetary Orbits: Central Forces and the Kepler Problem

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 6-1 | 万有引力 | Universal Gravitation | 題 |
| 6-1 | 万有引力の法則 | law of universal gravitation | 新 |
| 6-1 | 球殻の定理 | shell theorem | 新 |
| 6-2 | 重力ポテンシャル | Gravitational Potential Energy | 題 |
| 6-2 | 重力ポテンシャルエネルギー | gravitational potential energy | 新 |
| 6-2 | 脱出速度 | escape velocity | 新 |
| 6-3 | 2体問題と換算質量 | The Two-Body Problem and Reduced Mass | 題 |
| 6-3 | 2体問題 | two-body problem | 新 |
| 6-3 | 換算質量 | reduced mass | 新 |
| 6-4 | 極座標の運動方程式 | The Equation of Motion in Polar Coordinates | 題 |
| 6-4 | 極座標の速度と加速度 | velocity and acceleration in polar coordinates | 新 |
| 6-5 | 有効ポテンシャル | The Effective Potential | 題 |
| 6-5 | 有効ポテンシャル | effective potential | 新 |
| 6-6 | 軌道の方程式 | The Orbit Equation | 題 |
| 6-6 | 軌道の方程式 | orbit equation | 新 |
| 6-6 | 円錐曲線 | conic section | 新 |
| 6-6 | 離心率 | eccentricity | 他 |
| 6-6 | 長半径 | semimajor axis | 他 |
| 6-6 | 短半径 | semiminor axis | 他 |
| 6-6 | 近点 | periapsis | 他 |
| 6-6 | 遠点 | apoapsis | 他 |
| 6-7 | ケプラーの法則 | Kepler's Laws | 題 |
| 6-7 | ケプラーの法則 | Kepler's laws | 新 |
| 6-8 | 円軌道の安定性 | Stability of Circular Orbits | 題 |
| 6-8 | 円軌道の安定性 | stability of circular orbits | 新 |
| 6-8 | 近日点移動の入口 | first look at perihelion precession | 新 |
| 6-8 | 近日点 | perihelion | 他 |

### 第7巻　回る世界：剛体の回転と非慣性系 → The Rotating World: Rotation of Rigid Bodies and Noninertial Frames

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 7-1 | 固定軸のまわりの回転とつり合い | Rotation about a Fixed Axis and Equilibrium | 題 |
| 7-1 | 固定軸の回転の運動方程式 | equation of motion for rotation about a fixed axis | 新 |
| 7-1 | 剛体のつり合い | equilibrium of a rigid body | 新 |
| 7-1 | 剛体 | rigid body | 他 |
| 7-1 | 角加速度 | angular acceleration | 他 |
| 7-2 | 転がり運動 | Rolling Motion | 題 |
| 7-2 | 転がり運動 | rolling motion | 新 |
| 7-2 | 転がり抵抗 | rolling resistance | 他 |
| 7-3 | 角速度ベクトル | The Angular Velocity Vector | 題 |
| 7-3 | 角速度ベクトル | angular velocity vector | 新 |
| 7-4 | 実体振り子とこま | The Physical Pendulum and the Spinning Top | 題 |
| 7-4 | 実体振り子 | physical pendulum | 新 |
| 7-4 | 歳差運動 | precession | 新 |
| 7-5 | ガリレイ変換と相対性 | Galilean Transformations and Relativity | 題 |
| 7-5 | 慣性系 | inertial frame | 新 |
| 7-5 | ガリレイ変換 | Galilean transformation | 新 |
| 7-5 | ニュートン力学の相対性原理 | principle of relativity in Newtonian mechanics | 新 |
| 7-5 | 座標系 | reference frame | 他 |
| 7-6 | 加速する座標系 | Accelerating Frames of Reference | 題 |
| 7-6 | 慣性力 | inertial force | 新 |
| 7-7 | 回転座標系 | Rotating Frames | 題 |
| 7-7 | 回転座標系 | rotating frame | 新 |
| 7-7 | 遠心力 | centrifugal force | 新 |
| 7-7 | コリオリ力 | Coriolis force | 新 |
| 7-8 | 地球の上の運動 | Motion on the Earth | 題 |
| 7-8 | フーコーの振り子 | Foucault pendulum | 新 |
| 7-9 | 散乱と断面積 | Scattering and Cross Sections | 題 |
| 7-9 | 衝突径数 | impact parameter | 新 |
| 7-9 | 散乱角 | scattering angle | 新 |
| 7-9 | 散乱断面積 | scattering cross section | 新 |
| 7-10 | ラザフォード散乱 | Rutherford Scattering | 題 |
| 7-10 | 立体角 | solid angle | 新 |
| 7-10 | 微分断面積 | differential cross section | 新 |
| 7-10 | ラザフォードの散乱公式 | Rutherford scattering formula | 新 |

## 第2部　振動から場へ → From Oscillations to Fields

### 第8巻　線形代数Ⅰ：ベクトル空間と行列 → Linear Algebra I: Vector Spaces and Matrices

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 8-1 | 連立1次方程式と行列 | Systems of Linear Equations and Matrices | 題 |
| 8-1 | 行列 | matrix | 新 |
| 8-1 | 掃き出し法 | Gauss–Jordan elimination | 新 |
| 8-1 | 係数行列 | coefficient matrix | 他 |
| 8-2 | 行列の積と線形変換 | Matrix Products and Linear Transformations | 題 |
| 8-2 | 行列の積 | matrix product | 新 |
| 8-2 | 線形変換 | linear transformation | 新 |
| 8-2 | 回転行列 | rotation matrix | 新 |
| 8-2 | 転置 | transpose | 新 |
| 8-2 | 単位行列 | identity matrix | 他 |
| 8-3 | ベクトル空間 | Vector Spaces | 題 |
| 8-3 | ベクトル空間 | vector space | 新 |
| 8-3 | 線形結合 | linear combination | 新 |
| 8-4 | 1次独立と基底 | Linear Independence and Bases | 題 |
| 8-4 | 1次独立 | linear independence | 新 |
| 8-4 | 基底 | basis | 新 |
| 8-4 | 次元（ベクトル空間） | dimension (of a vector space) | 新 |
| 8-4 | 1次従属 | linearly dependent | 他 |
| 8-4 | 標準基底 | standard basis | 他 |
| 8-4 | 無限次元 | infinite-dimensional | 他 |
| 8-5 | 行列式 | Determinants | 題 |
| 8-5 | 行列式 | determinant | 新 |
| 8-5 | サラスの方法 | rule of Sarrus | 他 |
| 8-6 | 逆行列 | Inverse Matrices | 題 |
| 8-6 | 逆行列 | inverse matrix | 新 |
| 8-6 | 階数 | rank | 新 |
| 8-6 | 不静定 | statically indeterminate | 他 |
| 8-7 | 内積空間と直交基底 | Inner Product Spaces and Orthogonal Bases | 題 |
| 8-7 | 内積空間 | inner product space | 新 |
| 8-7 | 正規直交基底 | orthonormal basis | 新 |
| 8-7 | グラム-シュミットの直交化 | Gram–Schmidt orthogonalization | 新 |
| 8-7 | クロネッカーのデルタ | Kronecker delta | 新 |
| 8-8 | 基底の取り替え | Change of Basis | 題 |
| 8-8 | 基底変換 | change of basis | 新 |
| 8-8 | 直交行列 | orthogonal matrix | 新 |
| 8-9 | 複素ベクトルとユニタリ行列 | Complex Vectors and Unitary Matrices | 題 |
| 8-9 | エルミート内積 | Hermitian inner product | 新 |
| 8-9 | エルミート共役 | Hermitian conjugate | 新 |
| 8-9 | ユニタリ行列 | unitary matrix | 新 |
| 8-9 | 複素ベクトル空間 | complex vector space | 他 |
| 8-10 | 関数のベクトル空間 | Vector Spaces of Functions | 題 |
| 8-10 | 関数の内積 | inner product of functions | 新 |
| 8-10 | 直交関数 | orthogonal functions | 新 |

### 第9巻　線形代数Ⅱ：固有値・対角化と基準振動 → Linear Algebra II: Eigenvalues, Diagonalization, and Normal Modes

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 9-1 | 固有値と固有ベクトル | Eigenvalues and Eigenvectors | 題 |
| 9-1 | 固有値 | eigenvalue | 新 |
| 9-1 | 固有ベクトル | eigenvector | 新 |
| 9-1 | 固有方程式 | characteristic equation | 新 |
| 9-2 | 対角化 | Diagonalization | 題 |
| 9-2 | 対角化 | diagonalization | 新 |
| 9-2 | トレース | trace | 新 |
| 9-3 | 実対称行列 | Real Symmetric Matrices | 題 |
| 9-3 | 実対称行列の対角化 | diagonalization of a real symmetric matrix | 新 |
| 9-3 | 固有値の縮退 | degenerate eigenvalues | 新 |
| 9-3 | 実対称行列 | real symmetric matrix | 他 |
| 9-4 | エルミート行列 | Hermitian Matrices | 題 |
| 9-4 | エルミート行列 | Hermitian matrix | 新 |
| 9-5 | 2次形式 | Quadratic Forms | 題 |
| 9-5 | 2次形式 | quadratic form | 新 |
| 9-5 | 主軸変換 | principal axis transformation | 新 |
| 9-5 | 正定値 | positive definite | 新 |
| 9-6 | 連立微分方程式と行列 | Systems of Differential Equations and Matrices | 題 |
| 9-6 | 連立線形微分方程式 | system of linear differential equations | 新 |
| 9-6 | 行列の指数関数 | matrix exponential | 新 |
| 9-7 | 連成振動 | Coupled Oscillations | 題 |
| 9-7 | 連成振動 | coupled oscillation | 新 |
| 9-7 | 基準振動 | normal mode | 新 |
| 9-7 | うなり | beats | 新 |
| 9-8 | 基準座標 | Normal Coordinates | 題 |
| 9-8 | 基準座標 | normal coordinates | 新 |
| 9-9 | たくさんの質点の振動 | Vibrations of Many Particles | 題 |
| 9-9 | 格子振動の基準振動 | normal modes of lattice vibrations | 新 |
| 9-9 | 分散関係 | dispersion relation | 新 |
| 9-9 | 格子 | lattice | 他 |
| 9-10 | 連成系の強制振動 | Forced Oscillations of Coupled Systems | 題 |
| 9-10 | 連成系の共鳴 | resonance in coupled systems | 新 |
| 9-10 | 動吸振器 | dynamic vibration absorber | 他 |

### 第10巻　フーリエ解析：波を成分に分ける → Fourier Analysis: Splitting Waves into Components

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 10-1 | 波形を成分に分ける | Splitting a Waveform into Components | 題 |
| 10-1 | 周期関数 | periodic function | 新 |
| 10-2 | フーリエ級数 | Fourier Series | 題 |
| 10-2 | フーリエ級数 | Fourier series | 新 |
| 10-2 | フーリエ係数 | Fourier coefficients | 新 |
| 10-2 | 波数 | wavenumber | 新 |
| 10-2 | 区分的になめらか | piecewise smooth | 新 |
| 10-3 | 複素フーリエ級数 | Complex Fourier Series | 題 |
| 10-3 | 複素フーリエ級数 | complex Fourier series | 新 |
| 10-3 | 離散フーリエ変換 | discrete Fourier transform | 新 |
| 10-4 | 収束とパーセバルの等式 | Convergence and Parseval's Identity | 題 |
| 10-4 | ギブス現象 | Gibbs phenomenon | 新 |
| 10-4 | パーセバルの等式 | Parseval's identity | 新 |
| 10-4 | 係数の小さくなり方 | decay of the coefficients | 新 |
| 10-5 | フーリエ変換 | The Fourier Transform | 題 |
| 10-5 | フーリエ変換 | Fourier transform | 新 |
| 10-5 | フーリエ逆変換 | inverse Fourier transform | 他 |
| 10-6 | フーリエ変換の性質 | Properties of the Fourier Transform | 題 |
| 10-6 | フーリエ変換の性質 | properties of the Fourier transform | 新 |
| 10-6 | 積分記号下の微分 | differentiation under the integral sign | 新 |
| 10-7 | ガウス関数と幅 | Gaussian Functions and Widths | 題 |
| 10-7 | ガウス積分 | Gaussian integral | 新 |
| 10-7 | 幅の反比例関係 | inverse relation between widths | 新 |
| 10-7 | ガンマ関数 | gamma function | 新 |
| 10-8 | デルタ関数 | The Delta Function | 題 |
| 10-8 | デルタ関数 | delta function | 新 |
| 10-8 | 階段関数 | step function | 新 |
| 10-8 | デルタ関数の変数変換 | change of variables in a delta function | 新 |
| 10-9 | 畳み込み | Convolution | 題 |
| 10-9 | 畳み込み | convolution | 新 |
| 10-9 | 畳み込み定理 | convolution theorem | 新 |
| 10-10 | 時間と振動数 | Time and Frequency | 題 |
| 10-10 | 時間のフーリエ変換 | Fourier transform in time | 新 |
| 10-10 | スペクトル | spectrum | 新 |
| 10-11 | 線形応答 | Linear Response | 題 |
| 10-11 | 応答関数 | response function | 新 |
| 10-11 | インパルス応答 | impulse response | 新 |

### 第11巻　粒子から場へ：弦の波動方程式と波の性質 → From Particles to Fields: The Wave Equation of a String and the Properties of Waves

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 11-1 | 格子から弦へ | From a Lattice to a String | 題 |
| 11-1 | 波動方程式 | wave equation | 新 |
| 11-1 | 連続極限 | continuum limit | 新 |
| 11-1 | 差分近似 | finite-difference approximation | 新 |
| 11-2 | 張られた弦 | A Stretched String | 題 |
| 11-2 | 弦の運動方程式 | equation of motion of a string | 新 |
| 11-3 | ダランベールの解 | D'Alembert's Solution | 題 |
| 11-3 | ダランベールの解 | d'Alembert's solution | 新 |
| 11-3 | 進行波 | traveling wave | 新 |
| 11-4 | 正弦波 | Sinusoidal Waves | 題 |
| 11-4 | 正弦波 | sinusoidal wave | 新 |
| 11-4 | 位相速度 | phase velocity | 新 |
| 11-5 | 定在波と境界条件 | Standing Waves and Boundary Conditions | 題 |
| 11-5 | 定在波 | standing wave | 新 |
| 11-5 | 境界条件 | boundary condition | 新 |
| 11-5 | 節 | node | 他 |
| 11-5 | 腹 | antinode | 他 |
| 11-5 | 基本振動 | fundamental | 他 |
| 11-5 | 倍振動 | harmonic | 他 |
| 11-6 | 弦の振動をモードに分ける | Splitting String Vibrations into Modes | 題 |
| 11-6 | 変数分離法（偏微分方程式） | separation of variables (for partial differential equations) | 新 |
| 11-6 | モード展開 | mode expansion | 新 |
| 11-7 | 波のエネルギー | The Energy of a Wave | 題 |
| 11-7 | 波のエネルギー密度 | energy density of a wave | 新 |
| 11-7 | 波のエネルギーの流れ | energy flux of a wave | 新 |
| 11-8 | 反射と透過 | Reflection and Transmission | 題 |
| 11-8 | 反射率 | reflectance | 新 |
| 11-8 | 透過率 | transmittance | 新 |
| 11-8 | 波のインピーダンス | wave impedance | 新 |
| 11-9 | 分散と群速度 | Dispersion and Group Velocity | 題 |
| 11-9 | 群速度 | group velocity | 新 |
| 11-9 | 波束 | wave packet | 新 |
| 11-9 | 包絡線 | envelope | 他 |
| 11-10 | 3次元の波 | Waves in Three Dimensions | 題 |
| 11-10 | 3次元の波動方程式 | wave equation in three dimensions | 新 |
| 11-10 | 平面波 | plane wave | 新 |
| 11-10 | 波数ベクトル | wave vector | 新 |
| 11-10 | 球面波 | spherical wave | 新 |
| 11-11 | 干渉 | Interference | 題 |
| 11-11 | 干渉 | interference | 新 |

### 第12巻　解析力学Ⅰ：変分法と最小作用の原理 → Analytical Mechanics I: The Calculus of Variations and the Principle of Least Action

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 12-1 | 一般化座標 | Generalized Coordinates | 題 |
| 12-1 | 一般化座標 | generalized coordinates | 新 |
| 12-1 | 自由度 | degrees of freedom | 新 |
| 12-1 | 拘束 | constraint | 新 |
| 12-2 | 汎関数と変分 | Functionals and Variations | 題 |
| 12-2 | 汎関数 | functional | 新 |
| 12-2 | 変分 | variation | 新 |
| 12-2 | 停留 | stationary | 新 |
| 12-2 | 停留点 | stationary point | 他 |
| 12-3 | オイラー-ラグランジュ方程式 | The Euler–Lagrange Equation | 題 |
| 12-3 | オイラー-ラグランジュ方程式 | Euler–Lagrange equation | 新 |
| 12-4 | 変分法の例 | Examples of the Calculus of Variations | 題 |
| 12-4 | 最速降下線 | brachistochrone | 新 |
| 12-4 | 最小回転面 | minimal surface of revolution | 新 |
| 12-4 | 第一積分 | first integral | 新 |
| 12-4 | サイクロイド | cycloid | 他 |
| 12-5 | 作用とラグランジアン | The Action and the Lagrangian | 題 |
| 12-5 | ラグランジアン | Lagrangian | 新 |
| 12-5 | 作用 | action | 新 |
| 12-5 | 最小作用の原理 | principle of least action | 新 |
| 12-6 | ラグランジュ方程式を使う | Using Lagrange's Equations | 題 |
| 12-6 | ラグランジュ方程式 | Lagrange's equations | 新 |
| 12-7 | 一般化運動量 | Generalized Momentum | 題 |
| 12-7 | 一般化運動量 | generalized momentum | 新 |
| 12-7 | 循環座標 | cyclic coordinate | 新 |
| 12-8 | 拘束と未定乗数 | Constraints and Lagrange Multipliers | 題 |
| 12-8 | ラグランジュの未定乗数法 | method of Lagrange multipliers | 新 |
| 12-8 | 拘束力 | constraint force | 新 |
| 12-8 | 懸垂線 | catenary | 新 |
| 12-9 | 回転座標系のラグランジアン | The Lagrangian in a Rotating Frame | 題 |
| 12-9 | 回転系のラグランジアン | Lagrangian in a rotating frame | 新 |
| 12-10 | 2重振り子 | The Double Pendulum | 題 |
| 12-10 | 2重振り子 | double pendulum | 新 |

### 第13巻　解析力学Ⅱ：ネーターの定理、微小振動、剛体 → Analytical Mechanics II: Noether's Theorem, Small Oscillations, and Rigid Bodies

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 13-1 | 対称性と保存則 | Symmetry and Conservation Laws | 題 |
| 13-1 | 対称性と保存則 | symmetry and conservation laws | 新 |
| 13-1 | 対称性 | symmetry | 他 |
| 13-2 | ネーターの定理 | Noether's Theorem | 題 |
| 13-2 | ネーターの定理 | Noether's theorem | 新 |
| 13-2 | 微小変換 | infinitesimal transformation | 他 |
| 13-3 | エネルギーの保存 | Conservation of Energy | 題 |
| 13-3 | エネルギー関数 | energy function | 新 |
| 13-4 | 微小振動の一般論 | General Theory of Small Oscillations | 題 |
| 13-4 | 微小振動の一般論 | general theory of small oscillations | 新 |
| 13-4 | 質量行列 | mass matrix | 新 |
| 13-4 | 多変数のテイラー展開 | Taylor expansion in several variables | 新 |
| 13-5 | 分子の振動 | Vibrations of Molecules | 題 |
| 13-5 | 分子の基準振動 | normal modes of a molecule | 新 |
| 13-6 | オイラー角 | Euler Angles | 題 |
| 13-6 | オイラー角 | Euler angles | 新 |
| 13-6 | 3次元の回転行列 | rotation matrix in three dimensions | 新 |
| 13-6 | 節線 | line of nodes | 新 |
| 13-6 | 四元数 | quaternion | 他 |
| 13-7 | 慣性テンソル | The Inertia Tensor | 題 |
| 13-7 | 慣性テンソル | inertia tensor | 新 |
| 13-7 | 主慣性モーメント | principal moments of inertia | 新 |
| 13-7 | 2階のテンソル | second-rank tensor | 新 |
| 13-7 | 慣性乗積 | product of inertia | 他 |
| 13-7 | 主軸 | principal axes | 他 |
| 13-8 | オイラーの運動方程式 | Euler's Equations of Motion | 題 |
| 13-8 | オイラーの運動方程式 | Euler's equations of motion | 新 |
| 13-8 | 自由回転の安定性 | stability of free rotation | 新 |
| 13-9 | 対称こま | The Symmetric Top | 題 |
| 13-9 | 対称こま | symmetric top | 新 |
| 13-9 | 章動 | nutation | 新 |

### 第14巻　解析力学Ⅲ：ハミルトン形式と相空間 → Analytical Mechanics III: Hamiltonian Mechanics and Phase Space

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 14-1 | ルジャンドル変換 | The Legendre Transform | 題 |
| 14-1 | ルジャンドル変換 | Legendre transform | 新 |
| 14-2 | ハミルトニアンと正準方程式 | The Hamiltonian and Hamilton's Equations | 題 |
| 14-2 | ハミルトニアン | Hamiltonian | 新 |
| 14-2 | 正準方程式 | Hamilton's equations | 新 |
| 14-3 | 相空間 | Phase Space | 題 |
| 14-3 | 相空間 | phase space | 新 |
| 14-3 | 相空間の軌道 | phase-space trajectory | 新 |
| 14-3 | セパラトリクス | separatrix | 新 |
| 14-4 | ポアソン括弧 | Poisson Brackets | 題 |
| 14-4 | ポアソン括弧 | Poisson bracket | 新 |
| 14-4 | ヤコビの恒等式 | Jacobi identity | 新 |
| 14-4 | ポアソンの定理 | Poisson's theorem | 新 |
| 14-5 | 正準変換 | Canonical Transformations | 題 |
| 14-5 | 相空間の作用 | phase-space action | 新 |
| 14-5 | 正準変換 | canonical transformation | 新 |
| 14-5 | 母関数 | generating function | 新 |
| 14-6 | リウヴィルの定理 | Liouville's Theorem | 題 |
| 14-6 | リウヴィルの定理 | Liouville's theorem | 新 |
| 14-7 | ハミルトン-ヤコビ方程式 | The Hamilton–Jacobi Equation | 題 |
| 14-7 | ハミルトン-ヤコビ方程式 | Hamilton–Jacobi equation | 新 |
| 14-7 | ハミルトンの主関数 | Hamilton's principal function | 新 |
| 14-8 | 作用変数と断熱不変量 | Action Variables and Adiabatic Invariants | 題 |
| 14-8 | 作用変数 | action variable | 新 |
| 14-8 | 断熱不変量 | adiabatic invariant | 新 |
| 14-9 | 回転の生成子 | Generators of Rotations | 題 |
| 14-9 | 生成子 | generator | 新 |
| 14-9 | 回転の生成子 | generator of rotations | 新 |
| 14-9 | 角運動量のポアソン括弧 | Poisson brackets of angular momentum | 新 |

## 第3部　電場と磁場 → Electric and Magnetic Fields

### 第15巻　ベクトル解析Ⅰ：流束と発散、ガウスの定理 → Vector Calculus I: Flux, Divergence, and the Divergence Theorem

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 15-1 | 場 | Fields | 題 |
| 15-1 | スカラー場 | scalar field | 新 |
| 15-1 | ベクトル場 | vector field | 新 |
| 15-1 | 流線 | field line | 新 |
| 15-1 | 等高面 | level surface | 新 |
| 15-1 | 一様な場 | uniform field | 新 |
| 15-1 | 場 | field | 他 |
| 15-2 | 流束 | Flux | 題 |
| 15-2 | 流束 | flux | 新 |
| 15-2 | 面の法線ベクトル | normal vector to a surface | 新 |
| 15-2 | 閉じた面 | closed surface | 新 |
| 15-2 | 正味の流束 | net flux | 新 |
| 15-2 | 法線ベクトル | normal vector | 他 |
| 15-3 | 発散 | Divergence | 題 |
| 15-3 | 発散 | divergence | 新 |
| 15-4 | ガウスの定理 | The Divergence Theorem | 題 |
| 15-4 | ガウスの定理 | divergence theorem | 新 |
| 15-4 | 発散定理 | divergence theorem | 他 |
| 15-5 | 曲がった面の面積分 | Surface Integrals over Curved Surfaces | 題 |
| 15-5 | 面積分 | surface integral | 新 |
| 15-5 | 面のパラメータ表示 | parametric representation of a surface | 新 |
| 15-5 | 面要素 | surface element | 新 |
| 15-6 | 対称な場の発散 | The Divergence of Symmetric Fields | 題 |
| 15-6 | 球対称な場 | spherically symmetric field | 新 |
| 15-6 | 軸対称な場 | axially symmetric field | 新 |
| 15-6 | 球対称な場の発散 | divergence of a spherically symmetric field | 新 |
| 15-6 | 軸対称な場の発散 | divergence of an axially symmetric field | 新 |
| 15-7 | 逆2乗の場と点の湧き出し | The Inverse-Square Field and Point Sources | 題 |
| 15-7 | 逆2乗の場 | inverse-square field | 新 |
| 15-7 | 3次元のデルタ関数 | three-dimensional delta function | 新 |
| 15-8 | ラプラシアン | The Laplacian | 題 |
| 15-8 | ラプラシアン | Laplacian | 新 |
| 15-8 | 調和関数 | harmonic function | 新 |
| 15-9 | 連続の式と拡散方程式 | The Continuity Equation and the Diffusion Equation | 題 |
| 15-9 | 連続の式 | continuity equation | 新 |
| 15-9 | 流れの密度 | current density | 新 |
| 15-9 | フーリエの法則 | Fourier's law | 新 |
| 15-9 | 熱伝導率 | thermal conductivity | 新 |
| 15-9 | 拡散方程式 | diffusion equation | 新 |
| 15-9 | 熱拡散率 | thermal diffusivity | 新 |
| 15-9 | 熱伝導方程式 | heat equation | 他 |

### 第16巻　ベクトル解析Ⅱ：回転とストークスの定理、曲線座標 → Vector Calculus II: Curl, Stokes' Theorem, and Curvilinear Coordinates

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 16-1 | 循環 | Circulation | 題 |
| 16-1 | 循環 | circulation | 新 |
| 16-2 | 回転 | Curl | 題 |
| 16-2 | 回転 | curl | 新 |
| 16-3 | ストークスの定理 | Stokes' Theorem | 題 |
| 16-3 | ストークスの定理 | Stokes' theorem | 新 |
| 16-3 | グリーンの定理 | Green's theorem | 新 |
| 16-4 | 渦なしの場と湧き出しなしの場 | Curl-Free Fields and Divergence-Free Fields | 題 |
| 16-4 | 渦なしの場 | curl-free field | 新 |
| 16-4 | 湧き出しなしの場 | divergence-free field | 新 |
| 16-4 | ベクトルポテンシャル | vector potential | 新 |
| 16-4 | ベクトルポテンシャルの存在 | existence of a vector potential | 新 |
| 16-4 | 単連結 | simply connected | 新 |
| 16-5 | 曲線座標の勾配と発散 | Gradient and Divergence in Curvilinear Coordinates | 題 |
| 16-5 | スケール因子 | scale factor | 新 |
| 16-5 | 曲線座標の勾配 | gradient in curvilinear coordinates | 新 |
| 16-5 | 曲線座標の発散 | divergence in curvilinear coordinates | 新 |
| 16-5 | 直交曲線座標 | orthogonal curvilinear coordinates | 他 |
| 16-6 | 曲線座標の回転とラプラシアン | Curl and Laplacian in Curvilinear Coordinates | 題 |
| 16-6 | 曲線座標の回転 | curl in curvilinear coordinates | 新 |
| 16-6 | 曲線座標のラプラシアン | Laplacian in curvilinear coordinates | 新 |
| 16-7 | ベクトル解析の公式 | Vector Calculus Identities | 題 |
| 16-7 | ベクトル解析の公式 | vector calculus identities | 新 |
| 16-7 | ヘルムホルツの定理 | Helmholtz theorem | 新 |

### 第17巻　静電場Ⅰ：ガウスの法則とポテンシャル → Electrostatics I: Gauss's Law and the Potential

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 17-1 | クーロンの法則 | Coulomb's Law | 題 |
| 17-1 | クーロンの法則 | Coulomb's law | 新 |
| 17-1 | 電荷保存 | charge conservation | 新 |
| 17-1 | 電荷の量子化 | quantization of electric charge | 新 |
| 17-1 | 力の重ね合わせ | superposition of forces | 新 |
| 17-1 | 電荷 | electric charge | 他 |
| 17-1 | 電気素量 | elementary charge | 他 |
| 17-1 | 真空の誘電率 | permittivity of vacuum | 他 |
| 17-1 | 重ね合わせ | superposition | 他 |
| 17-2 | 電場 | The Electric Field | 題 |
| 17-2 | 電場 | electric field | 新 |
| 17-2 | 電荷密度 | charge density | 新 |
| 17-2 | 電気力線 | electric field line | 新 |
| 17-3 | 電場の計算 | Calculating Electric Fields | 題 |
| 17-3 | 線電荷の電場 | electric field of a line charge | 新 |
| 17-3 | 面電荷の電場 | electric field of a surface charge | 新 |
| 17-4 | ガウスの法則 | Gauss's Law | 題 |
| 17-4 | ガウスの法則 | Gauss's law | 新 |
| 17-5 | ガウスの法則の使い方 | Using Gauss's Law | 題 |
| 17-5 | 対称性による電場の計算 | finding the electric field from symmetry | 新 |
| 17-6 | ガウスの法則の微分形 | Gauss's Law in Differential Form | 題 |
| 17-6 | ガウスの法則の微分形 | differential form of Gauss's law | 新 |
| 17-6 | 電場の法線成分の跳び | jump in the normal component of the electric field | 新 |
| 17-7 | 静電ポテンシャル | The Electrostatic Potential | 題 |
| 17-7 | 静電ポテンシャル | electrostatic potential | 新 |
| 17-7 | 静電ポテンシャルの差 | potential difference | 新 |
| 17-7 | 等ポテンシャル面 | equipotential surface | 新 |
| 17-7 | 電子ボルト | electronvolt | 新 |
| 17-7 | 電場の接線成分の連続 | continuity of the tangential component of the electric field | 新 |
| 17-8 | ポテンシャルの計算 | Calculating Potentials | 題 |
| 17-8 | ポテンシャルの重ね合わせ | superposition of potentials | 新 |
| 17-9 | ポアソン方程式 | Poisson's Equation | 題 |
| 17-9 | ポアソン方程式 | Poisson's equation | 新 |
| 17-9 | ラプラス方程式 | Laplace's equation | 新 |
| 17-9 | 解の一意性 | uniqueness of the solution | 新 |
| 17-9 | グリーンの恒等式 | Green's identity | 新 |
| 17-10 | 電気双極子 | The Electric Dipole | 題 |
| 17-10 | 電気双極子 | electric dipole | 新 |
| 17-10 | 双極子モーメント | dipole moment | 新 |

### 第18巻　静電場Ⅱ：導体、静電エネルギー、多重極 → Electrostatics II: Conductors, Electrostatic Energy, and Multipoles

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 18-1 | 導体 | Conductors | 題 |
| 18-1 | 導体 | conductor | 新 |
| 18-1 | 静電遮蔽 | electrostatic shielding | 新 |
| 18-1 | 静電平衡 | electrostatic equilibrium | 他 |
| 18-2 | 静電容量 | Capacitance | 題 |
| 18-2 | 静電容量 | capacitance | 新 |
| 18-2 | コンデンサー | capacitor | 他 |
| 18-3 | 静電エネルギー | Electrostatic Energy | 題 |
| 18-3 | 静電エネルギー | electrostatic energy | 新 |
| 18-3 | 電場のエネルギー密度 | energy density of the electric field | 新 |
| 18-4 | 導体にはたらく力 | Forces on Conductors | 題 |
| 18-4 | 導体表面にはたらく力 | force on the surface of a conductor | 新 |
| 18-4 | 仮想仕事の方法 | method of virtual work | 新 |
| 18-5 | 鏡像法 | The Method of Images | 題 |
| 18-5 | 境界値問題 | boundary value problem | 新 |
| 18-5 | 鏡像法 | method of images | 新 |
| 18-6 | ラプラス方程式の解の性質 | Properties of Solutions of Laplace's Equation | 題 |
| 18-6 | 平均値の性質 | mean value property | 新 |
| 18-6 | アーンショーの定理 | Earnshaw's theorem | 新 |
| 18-6 | 緩和法 | relaxation method | 新 |
| 18-7 | 多重極展開 | The Multipole Expansion | 題 |
| 18-7 | 多重極展開 | multipole expansion | 新 |
| 18-7 | 4重極 | quadrupole | 新 |
| 18-7 | 4重極モーメント | quadrupole moment | 他 |
| 18-8 | 一様電場の中の導体球 | A Conducting Sphere in a Uniform Electric Field | 題 |
| 18-8 | 一様電場中の導体球 | conducting sphere in a uniform electric field | 新 |

### 第19巻　静磁場：電流がつくる磁場 → Magnetostatics: Magnetic Fields Made by Currents

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 19-1 | 電流 | Electric Current | 題 |
| 19-1 | 電流 | electric current | 新 |
| 19-1 | 電流密度 | current density | 新 |
| 19-1 | 定常電流 | steady current | 新 |
| 19-1 | 電気伝導度 | electrical conductivity | 新 |
| 19-1 | オームの法則の局所形 | local form of Ohm's law | 新 |
| 19-2 | ローレンツ力 | The Lorentz Force | 題 |
| 19-2 | 磁場 | magnetic field | 新 |
| 19-2 | ローレンツ力 | Lorentz force | 新 |
| 19-2 | サイクロトロン運動 | cyclotron motion | 新 |
| 19-3 | 電流にはたらく力 | The Force on a Current | 題 |
| 19-3 | 電流にはたらく力 | force on a current | 新 |
| 19-3 | ホール効果 | Hall effect | 新 |
| 19-4 | ビオ-サバールの法則 | The Biot–Savart Law | 題 |
| 19-4 | ビオ-サバールの法則 | Biot–Savart law | 新 |
| 19-4 | 真空の透磁率 | permeability of vacuum | 新 |
| 19-5 | 磁場の計算 | Calculating Magnetic Fields | 題 |
| 19-5 | 円電流の磁場 | magnetic field of a circular current loop | 新 |
| 19-5 | ソレノイドの磁場 | magnetic field of a solenoid | 新 |
| 19-5 | ソレノイド | solenoid | 他 |
| 19-6 | 磁場の発散 | The Divergence of the Magnetic Field | 題 |
| 19-6 | 磁場の発散が0 | zero divergence of the magnetic field | 新 |
| 19-7 | アンペールの法則 | Ampère's Law | 題 |
| 19-7 | アンペールの法則 | Ampère's law | 新 |
| 19-7 | 外積の回転の公式 | formula for the curl of a cross product | 新 |
| 19-8 | アンペールの法則の使い方 | Using Ampère's Law | 題 |
| 19-8 | 対称性による磁場の計算 | finding the magnetic field from symmetry | 新 |
| 19-8 | 面電流密度 | surface current density | 新 |
| 19-8 | トロイダルコイル | toroidal coil | 新 |
| 19-8 | 面電流 | surface current | 他 |
| 19-9 | ベクトルポテンシャル | The Vector Potential | 題 |
| 19-9 | ベクトルポテンシャルのポアソン方程式 | Poisson's equation for the vector potential | 新 |
| 19-9 | 磁束 | magnetic flux | 新 |
| 19-10 | 磁気双極子 | The Magnetic Dipole | 題 |
| 19-10 | 磁気双極子 | magnetic dipole | 新 |
| 19-10 | 磁気モーメント | magnetic moment | 新 |

### 第20巻　電磁誘導：ファラデーの法則とインダクタンス → Electromagnetic Induction: Faraday's Law and Inductance

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 20-1 | 運動起電力 | Motional EMF | 題 |
| 20-1 | 起電力 | electromotive force (emf) | 新 |
| 20-1 | 運動起電力 | motional emf | 新 |
| 20-2 | ファラデーの法則 | Faraday's Law | 題 |
| 20-2 | 誘導電場 | induced electric field | 新 |
| 20-2 | ファラデーの電磁誘導の法則 | Faraday's law of induction | 新 |
| 20-2 | 準定常電流 | quasi-steady current | 新 |
| 20-3 | ファラデーの法則の微分形 | Faraday's Law in Differential Form | 題 |
| 20-3 | ファラデーの法則の微分形 | differential form of Faraday's law | 新 |
| 20-3 | 微分形 | differential form | 他 |
| 20-4 | レンツの法則と渦電流 | Lenz's Law and Eddy Currents | 題 |
| 20-4 | レンツの法則 | Lenz's law | 新 |
| 20-4 | 渦電流 | eddy current | 新 |
| 20-5 | インダクタンス | Inductance | 題 |
| 20-5 | 相互インダクタンス | mutual inductance | 新 |
| 20-5 | ノイマンの式 | Neumann formula | 新 |
| 20-5 | 自己インダクタンス | self-inductance | 新 |
| 20-5 | 時定数 | time constant | 新 |
| 20-6 | 磁場のエネルギー | The Energy of the Magnetic Field | 題 |
| 20-6 | 磁場のエネルギー密度 | energy density of the magnetic field | 新 |
| 20-7 | 回路の振動 | Oscillations in Circuits | 題 |
| 20-7 | RLC回路 | RLC circuit | 新 |
| 20-7 | インピーダンス | impedance | 新 |

### 第21巻　マクスウェル方程式の完成：変位電流、エネルギーの流れ、ゲージ → Completing Maxwell's Equations: Displacement Current, Energy Flow, and Gauge

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 21-1 | アンペールの法則の矛盾 | A Contradiction in Ampère's Law | 題 |
| 21-1 | アンペールの法則と電荷保存の矛盾 | contradiction between Ampère's law and charge conservation | 新 |
| 21-2 | 変位電流 | The Displacement Current | 題 |
| 21-2 | 変位電流 | displacement current | 新 |
| 21-2 | アンペール-マクスウェルの法則 | Ampère–Maxwell law | 新 |
| 21-3 | マクスウェル方程式 | Maxwell's Equations | 題 |
| 21-3 | マクスウェル方程式 | Maxwell's equations | 新 |
| 21-3 | ガウス単位系 | Gaussian units | 他 |
| 21-4 | ポインティングの定理 | Poynting's Theorem | 題 |
| 21-4 | ポインティングの定理 | Poynting's theorem | 新 |
| 21-4 | ポインティングベクトル | Poynting vector | 新 |
| 21-5 | 電磁場の運動量 | The Momentum of the Electromagnetic Field | 題 |
| 21-5 | 電磁場の運動量 | momentum of the electromagnetic field | 新 |
| 21-6 | ポテンシャルで書く | Writing the Fields with Potentials | 題 |
| 21-6 | 時間変化する場のポテンシャル | potentials for time-varying fields | 新 |
| 21-6 | スカラーポテンシャル | scalar potential | 他 |
| 21-7 | ゲージ変換 | Gauge Transformations | 題 |
| 21-7 | ゲージ変換 | gauge transformation | 新 |
| 21-7 | ゲージ不変 | gauge invariant | 新 |
| 21-7 | ローレンツゲージ | Lorenz gauge | 新 |
| 21-7 | クーロンゲージ | Coulomb gauge | 新 |

### 第22巻　物質中の電磁場：分極・磁化と D・H → Electromagnetic Fields in Matter: Polarization, Magnetization, D, and H

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 22-1 | 分極 | Polarization | 題 |
| 22-1 | 誘電体 | dielectric | 新 |
| 22-1 | 分極率 | polarizability | 新 |
| 22-1 | 分極 | polarization | 新 |
| 22-1 | 極性分子 | polar molecule | 他 |
| 22-2 | 分極電荷 | Polarization Charge | 題 |
| 22-2 | 分極電荷 | polarization charge | 新 |
| 22-2 | 縛られた | bound | 他 |
| 22-3 | 電束密度 | The Electric Displacement | 題 |
| 22-3 | 自由な電荷 | free charge | 新 |
| 22-3 | 電束密度 | electric displacement | 新 |
| 22-3 | 電気感受率 | electric susceptibility | 新 |
| 22-3 | 誘電率 | permittivity | 新 |
| 22-3 | 比誘電率 | relative permittivity | 新 |
| 22-4 | 境界条件（電場） | Boundary Conditions for the Electric Field | 題 |
| 22-4 | 境界条件（電場） | boundary conditions (electric field) | 新 |
| 22-4 | 一様電場中の誘電体球 | dielectric sphere in a uniform electric field | 新 |
| 22-5 | 誘電体とエネルギー | Dielectrics and Energy | 題 |
| 22-5 | 誘電体中の静電エネルギー | electrostatic energy in a dielectric | 新 |
| 22-6 | 磁化 | Magnetization | 題 |
| 22-6 | 磁化 | magnetization | 新 |
| 22-6 | 磁化電流 | magnetization current | 新 |
| 22-7 | 磁場の強さ H | The Magnetic Field Strength H | 題 |
| 22-7 | 自由な電流 | free current | 新 |
| 22-7 | 磁場の強さ H | magnetic field strength | 新 |
| 22-7 | 磁化率 | magnetic susceptibility | 新 |
| 22-7 | 透磁率 | permeability | 新 |
| 22-7 | 比透磁率 | relative permeability | 新 |
| 22-7 | 磁性体の分類 | classification of magnetic materials | 新 |
| 22-7 | 常磁性 | paramagnetism | 新 |
| 22-7 | 反磁性 | diamagnetism | 新 |
| 22-7 | 強磁性 | ferromagnetism | 新 |
| 22-8 | 物質中のマクスウェル方程式 | Maxwell's Equations in Matter | 題 |
| 22-8 | 分極電流 | polarization current | 新 |
| 22-8 | 物質中のマクスウェル方程式 | Maxwell's equations in matter | 新 |
| 22-8 | 構成方程式 | constitutive relation | 新 |
| 22-8 | 境界条件（磁場） | boundary conditions (magnetic field) | 新 |

### 第23巻　電磁波Ⅰ：波動方程式、平面波、偏光 → Electromagnetic Waves I: The Wave Equation, Plane Waves, and Polarization

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 23-1 | 電磁波の波動方程式 | The Wave Equation for Electromagnetic Waves | 題 |
| 23-1 | 電磁波の波動方程式 | wave equation for electromagnetic waves | 新 |
| 23-1 | 光速 | speed of light | 新 |
| 23-1 | 電磁波 | electromagnetic wave | 他 |
| 23-2 | 平面電磁波 | Plane Electromagnetic Waves | 題 |
| 23-2 | 平面電磁波 | plane electromagnetic wave | 新 |
| 23-2 | 横波 | transverse wave | 新 |
| 23-3 | 偏光 | Polarization of Light | 題 |
| 23-3 | 偏光 | polarization | 新 |
| 23-3 | 円偏光 | circular polarization | 新 |
| 23-3 | 直線偏光 | linear polarization | 他 |
| 23-3 | 楕円偏光 | elliptical polarization | 他 |
| 23-3 | 偏光板 | polarizer | 他 |
| 23-3 | 1/4波長板 | quarter-wave plate | 他 |
| 23-4 | エネルギーと運動量の輸送 | Transport of Energy and Momentum | 題 |
| 23-4 | 電磁波の強度 | intensity of an electromagnetic wave | 新 |
| 23-4 | 放射圧 | radiation pressure | 新 |
| 23-5 | 物質中の電磁波 | Electromagnetic Waves in Matter | 題 |
| 23-5 | 屈折率 | refractive index | 新 |
| 23-5 | 誘電体中の電磁波 | electromagnetic waves in a dielectric | 新 |
| 23-6 | 分散と吸収 | Dispersion and Absorption | 題 |
| 23-6 | ローレンツ模型 | Lorentz model | 新 |
| 23-6 | 複素誘電率 | complex permittivity | 新 |
| 23-6 | 光の分散 | dispersion of light | 新 |
| 23-6 | 複素屈折率 | complex refractive index | 他 |
| 23-6 | 正常分散 | normal dispersion | 他 |
| 23-6 | 異常分散 | anomalous dispersion | 他 |
| 23-7 | 光のパルス | Pulses of Light | 題 |
| 23-7 | 光の群速度 | group velocity of light | 新 |
| 23-7 | 群屈折率 | group index | 他 |

### 第24巻　電磁波Ⅱ：反射・屈折・干渉・回折と導体中の波 → Electromagnetic Waves II: Reflection, Refraction, Interference, Diffraction, and Waves in Conductors

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 24-1 | 反射と屈折の法則 | The Laws of Reflection and Refraction | 題 |
| 24-1 | 反射の法則 | law of reflection | 新 |
| 24-1 | スネルの法則 | Snell's law | 新 |
| 24-1 | 入射面 | plane of incidence | 新 |
| 24-2 | フレネルの式 | The Fresnel Equations | 題 |
| 24-2 | 電磁波のインピーダンス | wave impedance | 新 |
| 24-2 | s偏光 | s-polarized light | 新 |
| 24-2 | p偏光 | p-polarized light | 新 |
| 24-2 | フレネルの式 | Fresnel equations | 新 |
| 24-2 | s 偏光 | s-polarized light | 他 |
| 24-2 | p 偏光 | p-polarized light | 他 |
| 24-3 | ブルースター角と全反射 | Brewster's Angle and Total Internal Reflection | 題 |
| 24-3 | ブルースター角 | Brewster's angle | 新 |
| 24-3 | 臨界角 | critical angle | 新 |
| 24-3 | 全反射 | total internal reflection | 新 |
| 24-3 | エバネッセント波 | evanescent wave | 新 |
| 24-4 | 光の干渉 | Interference of Light | 題 |
| 24-4 | 光の干渉 | interference of light | 新 |
| 24-4 | 光の波の列の長さ | coherence length | 新 |
| 24-4 | 薄膜干渉 | thin-film interference | 新 |
| 24-5 | 回折 | Diffraction | 題 |
| 24-5 | 回折 | diffraction | 新 |
| 24-5 | フラウンホーファー回折 | Fraunhofer diffraction | 新 |
| 24-6 | 回折格子 | Diffraction Gratings | 題 |
| 24-6 | 回折格子 | diffraction grating | 新 |
| 24-6 | 分解能 | resolving power | 新 |
| 24-6 | レイリーの条件 | Rayleigh criterion | 新 |
| 24-7 | 導体中の電磁波 | Electromagnetic Waves in Conductors | 題 |
| 24-7 | 導体中の電磁波 | electromagnetic waves in a conductor | 新 |
| 24-7 | 表皮効果 | skin effect | 新 |
| 24-7 | 表皮の深さ | skin depth | 他 |
| 24-8 | 導波管 | Waveguides | 題 |
| 24-8 | 導波管 | waveguide | 新 |
| 24-8 | 遮断振動数 | cutoff frequency | 新 |
| 24-8 | TE 波 | transverse electric (TE) wave | 他 |

## 第4部　複素関数・放射・相対論 → Complex Functions, Radiation, and Relativity

### 第25巻　複素関数論：正則関数と留数、平面の場と振動への応用 → Complex Analysis: Holomorphic Functions and Residues, with Applications to Plane Fields and Oscillations

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 25-1 | 複素平面 | The Complex Plane | 題 |
| 25-1 | 複素平面の幾何 | geometry of the complex plane | 新 |
| 25-2 | 複素関数 | Complex Functions | 題 |
| 25-2 | 複素関数 | complex function | 新 |
| 25-2 | 写像としての複素関数 | complex functions as mappings | 新 |
| 25-2 | 写像 | mapping | 新 |
| 25-2 | 像 | image | 新 |
| 25-2 | 多価関数 | multivalued function | 新 |
| 25-2 | 1価関数 | single-valued function | 新 |
| 25-2 | 分岐点 | branch point | 新 |
| 25-3 | 正則関数 | Holomorphic Functions | 題 |
| 25-3 | 複素微分 | complex derivative | 新 |
| 25-3 | 微分可能（複素関数） | complex differentiable | 新 |
| 25-3 | 領域 | domain | 新 |
| 25-3 | 正則関数 | holomorphic function | 新 |
| 25-3 | コーシー-リーマンの関係式 | Cauchy–Riemann equations | 新 |
| 25-3 | ヤコビ行列 | Jacobian matrix | 新 |
| 25-3 | 正則 | holomorphic | 他 |
| 25-4 | 正則関数と平面の場 | Holomorphic Functions and Fields in the Plane | 題 |
| 25-4 | 複素ポテンシャル | complex potential | 新 |
| 25-4 | 共役調和関数 | harmonic conjugate | 新 |
| 25-4 | 流れ関数 | stream function | 新 |
| 25-5 | べき級数と初等関数 | Power Series and Elementary Functions | 題 |
| 25-5 | 複素べき級数 | complex power series | 新 |
| 25-5 | 絶対収束 | absolute convergence | 新 |
| 25-5 | 収束円 | circle of convergence | 新 |
| 25-5 | 対数関数の主値 | principal value of the logarithm | 新 |
| 25-5 | 切れ目 | branch cut | 新 |
| 25-5 | 主値 | principal value | 他 |
| 25-6 | 複素積分 | Complex Integrals | 題 |
| 25-6 | 複素積分 | complex integral | 新 |
| 25-7 | コーシーの積分定理 | Cauchy's Integral Theorem | 題 |
| 25-7 | コーシーの積分定理 | Cauchy's integral theorem | 新 |
| 25-7 | 積分路 | contour | 新 |
| 25-7 | 積分路の変形 | contour deformation | 新 |
| 25-8 | コーシーの積分公式 | Cauchy's Integral Formula | 題 |
| 25-8 | 周回積分 | closed contour integral | 新 |
| 25-8 | コーシーの積分公式 | Cauchy's integral formula | 新 |
| 25-8 | 導関数の公式 | integral formula for derivatives | 新 |
| 25-8 | 特異点 | singularity | 新 |
| 25-8 | 正則関数のテイラー展開 | Taylor expansion of a holomorphic function | 新 |
| 25-8 | 解析的 | analytic | 新 |
| 25-8 | 有界 | bounded | 新 |
| 25-8 | リウヴィルの定理（複素関数） | Liouville's theorem (for complex functions) | 新 |
| 25-9 | ローラン展開と特異点 | Laurent Expansions and Singularities | 題 |
| 25-9 | 円環 | annulus | 新 |
| 25-9 | ローラン展開 | Laurent expansion | 新 |
| 25-9 | 主要部 | principal part | 新 |
| 25-9 | 孤立特異点 | isolated singularity | 新 |
| 25-9 | 極 | pole | 新 |
| 25-9 | 単純な極 | simple pole | 新 |
| 25-9 | 零点 | zero | 新 |
| 25-9 | 特異点の分類 | classification of singularities | 新 |
| 25-9 | 除去可能な特異点 | removable singularity | 新 |
| 25-9 | 真性特異点 | essential singularity | 新 |
| 25-9 | 一意性 | uniqueness | 他 |
| 25-10 | 留数定理 | The Residue Theorem | 題 |
| 25-10 | 留数 | residue | 新 |
| 25-10 | 留数定理 | residue theorem | 新 |
| 25-11 | 留数で解く実積分 | Solving Real Integrals with Residues | 題 |
| 25-11 | 実積分への応用 | application to real integrals | 新 |
| 25-11 | ジョルダンの補題 | Jordan's lemma | 新 |
| 25-12 | 振動とフーリエ積分 | Oscillations and Fourier Integrals | 題 |
| 25-12 | 因果律 | causality | 新 |
| 25-12 | 因果律と極の位置 | causality and the location of poles | 新 |
| 25-12 | 遅延グリーン関数 | retarded Green's function | 新 |
| 25-12 | クラマース-クローニッヒの関係 | Kramers–Kronig relations | 他 |
| 25-13 | 等角写像 | Conformal Maps | 題 |
| 25-13 | 等角写像 | conformal map | 新 |

### 第26巻　偏微分方程式Ⅰ：変数分離とルジャンドル多項式 → Partial Differential Equations I: Separation of Variables and Legendre Polynomials

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 26-1 | 物理の偏微分方程式 | Partial Differential Equations in Physics | 題 |
| 26-1 | 偏微分方程式の分類 | classification of partial differential equations | 新 |
| 26-1 | ディリクレ条件 | Dirichlet condition | 新 |
| 26-1 | ノイマン条件 | Neumann condition | 新 |
| 26-1 | 双曲型 | hyperbolic | 他 |
| 26-1 | 放物型 | parabolic | 他 |
| 26-1 | 楕円型 | elliptic | 他 |
| 26-1 | 特性線 | characteristics | 他 |
| 26-2 | 拡散方程式を解く | Solving the Diffusion Equation | 題 |
| 26-2 | 拡散方程式の変数分離 | separation of variables for the diffusion equation | 新 |
| 26-3 | 無限に長い棒の拡散 | Diffusion along an Infinitely Long Rod | 題 |
| 26-3 | 熱核 | heat kernel | 新 |
| 26-4 | 長方形のラプラス方程式 | Laplace's Equation in a Rectangle | 題 |
| 26-4 | 長方形領域のラプラス方程式 | Laplace's equation in a rectangular region | 新 |
| 26-5 | 円の中のラプラス方程式 | Laplace's Equation in a Disk | 題 |
| 26-5 | 極座標の変数分離 | separation of variables in polar coordinates | 新 |
| 26-6 | 球座標の変数分離 | Separation of Variables in Spherical Coordinates | 題 |
| 26-6 | 球座標の変数分離 | separation of variables in spherical coordinates | 新 |
| 26-6 | 天頂角 | polar angle | 他 |
| 26-7 | ルジャンドル多項式 | Legendre Polynomials | 題 |
| 26-7 | 級数解法 | series solution | 新 |
| 26-7 | ルジャンドル方程式 | Legendre's equation | 新 |
| 26-7 | ルジャンドル多項式 | Legendre polynomial | 新 |
| 26-8 | ルジャンドル多項式の性質 | Properties of Legendre Polynomials | 題 |
| 26-8 | ルジャンドル多項式の直交性 | orthogonality of Legendre polynomials | 新 |
| 26-8 | ルジャンドル多項式の母関数 | generating function of the Legendre polynomials | 新 |
| 26-9 | 軸対称な静電場 | Axially Symmetric Electrostatic Fields | 題 |
| 26-9 | 軸対称なラプラス方程式の一般解 | general solution of Laplace's equation with axial symmetry | 新 |
| 26-10 | 多重極展開の一般形 | The General Form of the Multipole Expansion | 題 |
| 26-10 | ルジャンドル多項式による多重極展開 | multipole expansion in Legendre polynomials | 新 |
| 26-10 | 単極 | monopole | 他 |
| 26-10 | 8重極 | octupole | 他 |

### 第27巻　偏微分方程式Ⅱ：特殊関数とグリーン関数 → Partial Differential Equations II: Special Functions and Green's Functions

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 27-1 | 球面調和関数 | Spherical Harmonics | 題 |
| 27-1 | ルジャンドル陪関数 | associated Legendre function | 新 |
| 27-1 | 球面調和関数 | spherical harmonics | 新 |
| 27-1 | 球面調和関数の加法定理 | addition theorem for spherical harmonics | 新 |
| 27-1 | 多重極モーメント | multipole moment | 新 |
| 27-2 | スツルム-リウヴィル問題 | Sturm–Liouville Problems | 題 |
| 27-2 | スツルム-リウヴィル問題 | Sturm–Liouville problem | 新 |
| 27-2 | エルミート演算子 | Hermitian operator | 新 |
| 27-2 | 固有関数の直交性 | orthogonality of eigenfunctions | 新 |
| 27-2 | 固有関数 | eigenfunction | 他 |
| 27-2 | 重み | weight | 他 |
| 27-3 | ベッセル関数 | Bessel Functions | 題 |
| 27-3 | ベッセルの方程式 | Bessel's equation | 新 |
| 27-3 | ベッセル関数 | Bessel function | 新 |
| 27-3 | 球ベッセル関数 | spherical Bessel function | 新 |
| 27-4 | エルミート多項式 | Hermite Polynomials | 題 |
| 27-4 | エルミート多項式 | Hermite polynomial | 新 |
| 27-4 | エルミートの方程式 | Hermite's equation | 他 |
| 27-5 | グリーン関数の考え方 | The Idea of a Green's Function | 題 |
| 27-5 | グリーン関数 | Green's function | 新 |
| 27-6 | ポアソン方程式のグリーン関数 | The Green's Function of Poisson's Equation | 題 |
| 27-6 | ポアソン方程式のグリーン関数 | Green's function of Poisson's equation | 新 |
| 27-7 | 波動方程式のグリーン関数 | The Green's Function of the Wave Equation | 題 |
| 27-7 | 波動方程式の遅延グリーン関数 | retarded Green's function of the wave equation | 新 |
| 27-7 | 3次元のフーリエ変換 | three-dimensional Fourier transform | 新 |
| 27-8 | 固有関数展開 | Eigenfunction Expansions | 題 |
| 27-8 | 固有関数の完全性 | completeness of eigenfunctions | 新 |
| 27-8 | 固有関数展開 | eigenfunction expansion | 新 |

### 第28巻　放射：動く電荷が光を出すしくみ → Radiation: How Moving Charges Emit Light

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 28-1 | 遅延ポテンシャル | Retarded Potentials | 題 |
| 28-1 | 遅延ポテンシャル | retarded potentials | 新 |
| 28-2 | 振動する電気双極子 | An Oscillating Electric Dipole | 題 |
| 28-2 | 振動双極子 | oscillating dipole | 新 |
| 28-2 | 近くの領域 | near zone | 新 |
| 28-2 | 遠くの領域 | far zone | 新 |
| 28-3 | 双極子放射の場 | The Field of Dipole Radiation | 題 |
| 28-3 | 放射場 | radiation field | 新 |
| 28-3 | 双極子放射 | dipole radiation | 新 |
| 28-4 | 放射電力 | Radiated Power | 題 |
| 28-4 | 放射電力 | radiated power | 新 |
| 28-5 | ラーモアの公式 | The Larmor Formula | 題 |
| 28-5 | ラーモアの公式 | Larmor formula | 新 |
| 28-5 | 古典電子半径 | classical electron radius | 新 |
| 28-6 | 散乱 | Scattering | 題 |
| 28-6 | トムソン散乱 | Thomson scattering | 新 |
| 28-6 | レイリー散乱 | Rayleigh scattering | 新 |
| 28-7 | 磁気双極子放射とアンテナ | Magnetic Dipole Radiation and Antennas | 題 |
| 28-7 | 磁気双極子放射 | magnetic dipole radiation | 新 |
| 28-7 | 放射抵抗 | radiation resistance | 新 |
| 28-8 | 放射の反作用 | Radiation Reaction | 題 |
| 28-8 | 放射減衰 | radiation damping | 新 |
| 28-8 | 反作用の力 | radiation reaction force | 他 |
| 28-9 | 動く点電荷のポテンシャル | The Potentials of a Moving Point Charge | 題 |
| 28-9 | リエナール-ヴィーヒェルトポテンシャル | Liénard–Wiechert potentials | 新 |

### 第29巻　特殊相対論Ⅰ：ローレンツ変換と時空図 → Special Relativity I: The Lorentz Transformation and Spacetime Diagrams

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 29-1 | 光速不変の原理 | The Constancy of the Speed of Light | 題 |
| 29-1 | 光速不変の原理 | principle of the constancy of the speed of light | 新 |
| 29-1 | 特殊相対性原理 | principle of relativity | 新 |
| 29-2 | 同時性の相対性 | The Relativity of Simultaneity | 題 |
| 29-2 | できごと | event | 新 |
| 29-2 | 同時性の相対性 | relativity of simultaneity | 新 |
| 29-3 | ローレンツ変換 | The Lorentz Transformation | 題 |
| 29-3 | ローレンツ変換 | Lorentz transformation | 新 |
| 29-3 | ローレンツ因子 | Lorentz factor | 新 |
| 29-4 | 時間の遅れと長さの縮み | Time Dilation and Length Contraction | 題 |
| 29-4 | 時間の遅れ | time dilation | 新 |
| 29-4 | 長さの縮み | length contraction | 新 |
| 29-4 | 固有時 | proper time | 新 |
| 29-5 | 時空図 | Spacetime Diagrams | 題 |
| 29-5 | 時空図 | spacetime diagram | 新 |
| 29-5 | 世界線 | world line | 新 |
| 29-5 | 光円錐 | light cone | 新 |
| 29-6 | 不変間隔 | The Invariant Interval | 題 |
| 29-6 | 不変間隔 | invariant interval | 新 |
| 29-6 | ミンコフスキー計量 | Minkowski metric | 新 |
| 29-6 | 双子のパラドックス | twin paradox | 他 |
| 29-7 | 速度の合成とドップラー効果 | Velocity Addition and the Doppler Effect | 題 |
| 29-7 | 相対論的速度の合成 | relativistic velocity addition | 新 |
| 29-7 | 相対論的ドップラー効果 | relativistic Doppler effect | 新 |
| 29-7 | 赤方偏移 | redshift | 新 |
| 29-7 | 横ドップラー効果 | transverse Doppler effect | 新 |

### 第30巻　特殊相対論Ⅱ：4元ベクトルと相対論的な力学 → Special Relativity II: Four-Vectors and Relativistic Mechanics

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 30-1 | 4元ベクトル | Four-Vectors | 題 |
| 30-1 | 4元ベクトル | four-vector | 新 |
| 30-1 | 添字の上げ下げ | raising and lowering indices | 新 |
| 30-1 | 和の規約 | summation convention | 新 |
| 30-1 | 4元テンソル | four-tensor | 新 |
| 30-2 | 4元速度と4元運動量 | Four-Velocity and Four-Momentum | 題 |
| 30-2 | 4元速度 | four-velocity | 新 |
| 30-2 | 4元運動量 | four-momentum | 新 |
| 30-3 | 静止エネルギー | Rest Energy | 題 |
| 30-3 | 静止エネルギー | rest energy | 新 |
| 30-3 | エネルギー運動量関係 | energy–momentum relation | 新 |
| 30-4 | 衝突と崩壊 | Collisions and Decays | 題 |
| 30-4 | 不変質量 | invariant mass | 新 |
| 30-4 | 4元運動量保存 | conservation of four-momentum | 新 |
| 30-5 | 相対論的な運動方程式 | The Relativistic Equation of Motion | 題 |
| 30-5 | 4元力 | four-force | 新 |
| 30-5 | 双曲線運動 | hyperbolic motion | 新 |
| 30-6 | 光子とコンプトン散乱 | Photons and Compton Scattering | 題 |
| 30-6 | 光子 | photon | 新 |
| 30-6 | 光子の4元運動量 | four-momentum of a photon | 新 |
| 30-6 | コンプトン散乱 | Compton scattering | 新 |

### 第31巻　電磁気学の共変形式：電場と磁場はひとつのもの → Covariant Electromagnetism: Electric and Magnetic Fields as One

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 31-1 | 4元電流 | The Four-Current | 題 |
| 31-1 | 4元電流 | four-current | 新 |
| 31-1 | 4元勾配 | four-gradient | 新 |
| 31-2 | 4元ポテンシャル | The Four-Potential | 題 |
| 31-2 | 4元ポテンシャル | four-potential | 新 |
| 31-2 | ダランベール演算子 | d'Alembert operator | 新 |
| 31-3 | 電磁場テンソル | The Electromagnetic Field Tensor | 題 |
| 31-3 | 電磁場テンソル | electromagnetic field tensor | 新 |
| 31-4 | 共変形のマクスウェル方程式 | Maxwell's Equations in Covariant Form | 題 |
| 31-4 | 共変形のマクスウェル方程式 | covariant form of Maxwell's equations | 新 |
| 31-4 | 完全反対称記号 | totally antisymmetric symbol | 新 |
| 31-4 | 双対テンソル | dual tensor | 新 |
| 31-4 | ブースト | boost | 他 |
| 31-5 | 電場と磁場の変換 | Transformation of Electric and Magnetic Fields | 題 |
| 31-5 | 電磁場のローレンツ変換 | Lorentz transformation of the electromagnetic field | 新 |
| 31-5 | 電磁場の不変量 | invariants of the electromagnetic field | 新 |
| 31-6 | 動く点電荷の場 | The Field of a Moving Point Charge | 題 |
| 31-6 | 等速運動する電荷の場 | field of a uniformly moving charge | 新 |
| 31-7 | 荷電粒子のラグランジアン | The Lagrangian of a Charged Particle | 題 |
| 31-7 | 荷電粒子のラグランジアン | Lagrangian of a charged particle | 新 |
| 31-8 | 場のラグランジアン密度 | The Lagrangian Density of a Field | 題 |
| 31-8 | ラグランジアン密度 | Lagrangian density | 新 |
| 31-8 | 場のオイラー-ラグランジュ方程式 | Euler–Lagrange equation for a field | 新 |
| 31-8 | エネルギー運動量テンソル | energy–momentum tensor | 新 |
| 31-9 | 電磁場のラグランジアン | The Lagrangian of the Electromagnetic Field | 題 |
| 31-9 | 電磁場のラグランジアン密度 | Lagrangian density of the electromagnetic field | 新 |
| 31-9 | 電磁場のエネルギー運動量テンソル | energy–momentum tensor of the electromagnetic field | 新 |

## 第5部　熱と統計 → Heat and Statistics

### 第32巻　熱力学Ⅰ：第一法則・第二法則・エントロピー → Thermodynamics I: The First Law, the Second Law, and Entropy

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 32-1 | 熱平衡と温度 | Thermal Equilibrium and Temperature | 題 |
| 32-1 | 熱平衡 | thermal equilibrium | 新 |
| 32-1 | 状態量 | state function | 新 |
| 32-1 | 熱力学第0法則 | zeroth law of thermodynamics | 新 |
| 32-2 | 状態方程式 | Equations of State | 題 |
| 32-2 | 状態方程式 | equation of state | 新 |
| 32-2 | 理想気体 | ideal gas | 新 |
| 32-3 | 第一法則 | The First Law | 題 |
| 32-3 | 熱力学第一法則 | first law of thermodynamics | 新 |
| 32-3 | 内部エネルギー | internal energy | 新 |
| 32-3 | 準静的過程 | quasi-static process | 新 |
| 32-4 | 熱容量と断熱過程 | Heat Capacity and Adiabatic Processes | 題 |
| 32-4 | 熱容量 | heat capacity | 新 |
| 32-4 | ジュールの法則 | Joule's law | 新 |
| 32-4 | マイヤーの関係式 | Mayer's relation | 新 |
| 32-4 | 断熱過程 | adiabatic process | 新 |
| 32-4 | 比熱比 | heat capacity ratio | 他 |
| 32-5 | カルノーサイクル | The Carnot Cycle | 題 |
| 32-5 | カルノーサイクル | Carnot cycle | 新 |
| 32-5 | 熱効率 | thermal efficiency | 新 |
| 32-5 | 可逆過程 | reversible process | 新 |
| 32-6 | 第二法則 | The Second Law | 題 |
| 32-6 | 熱力学第二法則 | second law of thermodynamics | 新 |
| 32-6 | 不可逆過程 | irreversible process | 新 |
| 32-7 | 熱力学的温度 | Thermodynamic Temperature | 題 |
| 32-7 | カルノーの定理 | Carnot's theorem | 新 |
| 32-7 | 熱力学的温度 | thermodynamic temperature | 新 |
| 32-8 | エントロピー | Entropy | 題 |
| 32-8 | クラウジウスの不等式 | Clausius inequality | 新 |
| 32-8 | エントロピー | entropy | 新 |
| 32-9 | エントロピー増大則 | The Law of Increasing Entropy | 題 |
| 32-9 | エントロピー増大則 | law of increasing entropy | 新 |
| 32-10 | 基本関係式 | The Fundamental Relation | 題 |
| 32-10 | 熱力学の基本関係式 | fundamental thermodynamic relation | 新 |

### 第33巻　熱力学Ⅱ：熱力学関数と相平衡 → Thermodynamics II: Thermodynamic Functions and Phase Equilibrium

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 33-1 | エントロピーを基本にする | Starting from Entropy | 題 |
| 33-1 | エントロピー表示 | entropy representation | 新 |
| 33-1 | 示量変数 | extensive variable | 新 |
| 33-1 | 示強変数 | intensive variable | 新 |
| 33-1 | 化学ポテンシャル | chemical potential | 新 |
| 33-1 | エネルギー表示 | energy representation | 他 |
| 33-2 | 自由エネルギー | Free Energies | 題 |
| 33-2 | ヘルムホルツの自由エネルギー | Helmholtz free energy | 新 |
| 33-2 | ギブスの自由エネルギー | Gibbs free energy | 新 |
| 33-2 | エンタルピー | enthalpy | 新 |
| 33-2 | ギブス-デュエムの関係式 | Gibbs–Duhem relation | 新 |
| 33-3 | マクスウェルの関係式 | Maxwell Relations | 題 |
| 33-3 | マクスウェルの関係式 | Maxwell relations | 新 |
| 33-4 | 応答係数 | Response Coefficients | 題 |
| 33-4 | 応答係数 | response coefficient | 新 |
| 33-4 | ヤコビアンを使った変数変換 | change of variables with Jacobians | 新 |
| 33-4 | 熱力学第三法則 | third law of thermodynamics | 新 |
| 33-5 | 平衡の条件と安定性 | Conditions for Equilibrium and Stability | 題 |
| 33-5 | 平衡条件 | conditions for equilibrium | 新 |
| 33-5 | 熱力学的安定性 | thermodynamic stability | 新 |
| 33-6 | 相平衡と相図 | Phase Equilibrium and Phase Diagrams | 題 |
| 33-6 | 相 | phase | 新 |
| 33-6 | 相平衡 | phase equilibrium | 新 |
| 33-6 | 共存曲線 | coexistence curve | 新 |
| 33-6 | 相図 | phase diagram | 新 |
| 33-6 | 三重点 | triple point | 新 |
| 33-6 | 臨界点 | critical point | 新 |
| 33-7 | クラウジウス-クラペイロンの式 | The Clausius–Clapeyron Equation | 題 |
| 33-7 | クラウジウス-クラペイロンの式 | Clausius–Clapeyron equation | 新 |
| 33-7 | 潜熱 | latent heat | 新 |
| 33-7 | 蒸気圧 | vapor pressure | 新 |
| 33-8 | ファン・デル・ワールス気体 | The Van der Waals Gas | 題 |
| 33-8 | ファン・デル・ワールスの状態方程式 | van der Waals equation of state | 新 |
| 33-8 | 等面積則 | equal-area rule | 新 |
| 33-8 | ジュール-トムソン効果 | Joule–Thomson effect | 新 |
| 33-8 | 逆転温度 | inversion temperature | 新 |

### 第34巻　確率と統計：ばらつきの数学 → Probability and Statistics: The Mathematics of Randomness

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 34-1 | 確率 | Probability | 題 |
| 34-1 | 試行 | trial | 新 |
| 34-1 | 事象 | event | 新 |
| 34-1 | 排反 | mutually exclusive | 新 |
| 34-1 | 確率 | probability | 新 |
| 34-1 | 条件付き確率 | conditional probability | 新 |
| 34-1 | 独立 | independent | 新 |
| 34-1 | 全事象 | sample space | 他 |
| 34-2 | 確率変数と分布 | Random Variables and Distributions | 題 |
| 34-2 | 確率変数 | random variable | 新 |
| 34-2 | 確率密度関数 | probability density function | 新 |
| 34-2 | 指数分布 | exponential distribution | 新 |
| 34-2 | 分布 | distribution | 他 |
| 34-3 | 期待値と分散 | Expectation Value and Variance | 題 |
| 34-3 | 期待値 | expectation value | 新 |
| 34-3 | 分散 | variance | 新 |
| 34-3 | 標準偏差 | standard deviation | 新 |
| 34-4 | 二項分布 | The Binomial Distribution | 題 |
| 34-4 | 二項分布 | binomial distribution | 新 |
| 34-5 | ポアソン分布 | The Poisson Distribution | 題 |
| 34-5 | ポアソン分布 | Poisson distribution | 新 |
| 34-6 | ガウス分布 | The Gaussian Distribution | 題 |
| 34-6 | スターリングの公式 | Stirling's formula | 新 |
| 34-6 | ガウス分布 | Gaussian distribution | 新 |
| 34-7 | 中心極限定理 | The Central Limit Theorem | 題 |
| 34-7 | 特性関数 | characteristic function | 新 |
| 34-7 | 中心極限定理 | central limit theorem | 新 |
| 34-7 | ローレンツ型の分布 | Lorentzian distribution | 他 |
| 34-7 | コーシー分布 | Cauchy distribution | 他 |
| 34-8 | ランダムウォーク | The Random Walk | 題 |
| 34-8 | ランダムウォーク | random walk | 新 |
| 34-8 | 拡散係数 | diffusion coefficient | 新 |
| 34-9 | 誤差の伝播 | Propagation of Errors | 題 |
| 34-9 | 共分散 | covariance | 新 |
| 34-9 | 相関係数 | correlation coefficient | 新 |
| 34-9 | 誤差の伝播 | propagation of errors | 新 |
| 34-10 | 最小二乗法 | The Method of Least Squares | 題 |
| 34-10 | 最小二乗法 | method of least squares | 新 |

### 第35巻　統計力学Ⅰ：等重率とエントロピーの正体 → Statistical Mechanics I: Equal Probabilities and What Entropy Really Is

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 35-1 | 微視状態と巨視状態 | Microstates and Macrostates | 題 |
| 35-1 | 微視状態 | microstate | 新 |
| 35-1 | 巨視状態 | macrostate | 新 |
| 35-1 | 状態数 | number of states | 新 |
| 35-2 | 等重率の原理 | The Principle of Equal A Priori Probabilities | 題 |
| 35-2 | 等重率の原理 | principle of equal a priori probabilities | 新 |
| 35-2 | ミクロカノニカル分布 | microcanonical distribution | 新 |
| 35-2 | エルゴード仮説 | ergodic hypothesis | 他 |
| 35-3 | 相空間で数える | Counting in Phase Space | 題 |
| 35-3 | 相空間での状態数 | number of states in phase space | 新 |
| 35-4 | ボルツマンのエントロピー | The Boltzmann Entropy | 題 |
| 35-4 | ボルツマンのエントロピー | Boltzmann entropy | 新 |
| 35-4 | ボルツマン定数 | Boltzmann constant | 新 |
| 35-4 | アボガドロ定数 | Avogadro constant | 新 |
| 35-5 | 温度の統計的な意味 | The Statistical Meaning of Temperature | 題 |
| 35-5 | 統計力学的温度 | statistical temperature | 新 |
| 35-6 | 理想気体を数える | Counting the States of an Ideal Gas | 題 |
| 35-6 | 高次元球の体積 | volume of a high-dimensional sphere | 新 |
| 35-6 | 理想気体のエントロピー | entropy of an ideal gas | 新 |
| 35-7 | ギブスのパラドックス | The Gibbs Paradox | 題 |
| 35-7 | ギブスのパラドックス | Gibbs paradox | 新 |
| 35-7 | サッカー-テトロードの式 | Sackur–Tetrode equation | 新 |
| 35-7 | 混合のエントロピー | entropy of mixing | 新 |
| 35-8 | 2準位系と負の温度 | Two-Level Systems and Negative Temperature | 題 |
| 35-8 | 2準位系 | two-level system | 新 |
| 35-8 | 負の温度 | negative temperature | 新 |

### 第36巻　統計力学Ⅱ：分配関数と理想気体 → Statistical Mechanics II: The Partition Function and the Ideal Gas

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 36-1 | カノニカル分布 | The Canonical Distribution | 題 |
| 36-1 | カノニカル分布 | canonical distribution | 新 |
| 36-1 | ボルツマン因子 | Boltzmann factor | 新 |
| 36-1 | 熱浴 | heat bath | 他 |
| 36-2 | 分配関数 | The Partition Function | 題 |
| 36-2 | 分配関数 | partition function | 新 |
| 36-3 | 理想気体の分配関数 | The Partition Function of an Ideal Gas | 題 |
| 36-3 | 理想気体の分配関数 | partition function of an ideal gas | 新 |
| 36-4 | エネルギーのゆらぎ | Energy Fluctuations | 題 |
| 36-4 | エネルギーのゆらぎ | energy fluctuation | 新 |
| 36-4 | ゆらぎと応答の関係 | relation between fluctuations and response | 新 |
| 36-5 | 等分配則 | The Equipartition Theorem | 題 |
| 36-5 | 等分配則 | equipartition theorem | 新 |
| 36-5 | 調和振動子の分配関数 | partition function of a harmonic oscillator | 新 |
| 36-6 | 比熱 | Specific Heat | 題 |
| 36-6 | デュロン-プティの法則 | Dulong–Petit law | 新 |
| 36-6 | 等分配則の破れ | breakdown of equipartition | 新 |
| 36-7 | 気体分子運動論 | The Kinetic Theory of Gases | 題 |
| 36-7 | マクスウェル分布 | Maxwell distribution | 新 |
| 36-7 | 気体分子運動論 | kinetic theory of gases | 新 |
| 36-8 | 輸送とブラウン運動 | Transport and Brownian Motion | 題 |
| 36-8 | 平均自由行程 | mean free path | 新 |
| 36-8 | 輸送係数 | transport coefficient | 新 |
| 36-8 | アインシュタインの関係式 | Einstein relation | 新 |
| 36-8 | ブラウン運動 | Brownian motion | 他 |
| 36-8 | 粘性率 | viscosity | 他 |
| 36-9 | グランドカノニカル分布 | The Grand Canonical Distribution | 題 |
| 36-9 | グランドカノニカル分布 | grand canonical distribution | 新 |
| 36-9 | 大分配関数 | grand partition function | 新 |
| 36-9 | ラングミュアの吸着等温式 | Langmuir isotherm | 他 |

### 第37巻　相転移：相互作用と秩序 → Phase Transitions: Interactions and Order

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 37-1 | 実在気体 | Real Gases | 題 |
| 37-1 | ビリアル展開 | virial expansion | 新 |
| 37-1 | マイヤー関数 | Mayer function | 他 |
| 37-1 | ボイル温度 | Boyle temperature | 他 |
| 37-2 | 常磁性 | Paramagnetism | 題 |
| 37-2 | キュリーの法則 | Curie's law | 新 |
| 37-3 | イジング模型 | The Ising Model | 題 |
| 37-3 | イジング模型 | Ising model | 新 |
| 37-4 | 1次元イジング模型 | The One-Dimensional Ising Model | 題 |
| 37-4 | 転送行列 | transfer matrix | 新 |
| 37-5 | 平均場近似 | The Mean-Field Approximation | 題 |
| 37-5 | 平均場近似 | mean-field approximation | 新 |
| 37-5 | 自己無撞着方程式 | self-consistent equation | 新 |
| 37-5 | 自発磁化 | spontaneous magnetization | 新 |
| 37-6 | 自発的対称性の破れ | Spontaneous Symmetry Breaking | 題 |
| 37-6 | 自発的対称性の破れ | spontaneous symmetry breaking | 新 |
| 37-6 | 秩序変数 | order parameter | 新 |
| 37-7 | ランダウ理論 | Landau Theory | 題 |
| 37-7 | ランダウ理論 | Landau theory | 新 |
| 37-8 | 1次転移と2次転移 | First-Order and Second-Order Transitions | 題 |
| 37-8 | 1次転移 | first-order transition | 新 |
| 37-8 | 2次転移 | second-order transition | 新 |
| 37-8 | 三重臨界点 | tricritical point | 他 |
| 37-8 | 連続転移 | continuous transition | 他 |
| 37-8 | 準安定 | metastable | 他 |
| 37-9 | 臨界指数 | Critical Exponents | 題 |
| 37-9 | 臨界指数 | critical exponent | 新 |
| 37-9 | スケーリング関係 | scaling relation | 他 |
| 37-10 | ゆらぎと普遍性 | Fluctuations and Universality | 題 |
| 37-10 | 相関関数 | correlation function | 新 |
| 37-10 | 相関長 | correlation length | 新 |
| 37-10 | 普遍性 | universality | 新 |
| 37-10 | 臨界タンパク光 | critical opalescence | 他 |
| 37-10 | 普遍性のクラス | universality class | 他 |
| 37-10 | 上部臨界次元 | upper critical dimension | 他 |

## 第6部　量子の世界 → The Quantum World

### 第38巻　量子力学Ⅰ：波動関数とシュレディンガー方程式 → Quantum Mechanics I: The Wave Function and the Schrödinger Equation

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 38-1 | 古典物理の破れ | The Breakdown of Classical Physics | 題 |
| 38-1 | 光電効果 | photoelectric effect | 新 |
| 38-1 | ド・ブロイ波長 | de Broglie wavelength | 新 |
| 38-2 | 確率解釈 | The Probability Interpretation | 題 |
| 38-2 | 波動関数 | wave function | 新 |
| 38-2 | 確率解釈 | probability interpretation | 新 |
| 38-2 | 規格化 | normalization | 新 |
| 38-3 | ド・ブロイの関係 | The de Broglie Relations | 題 |
| 38-3 | ド・ブロイの関係 | de Broglie relations | 新 |
| 38-3 | 物質波の群速度 | group velocity of matter waves | 新 |
| 38-4 | シュレディンガー方程式 | The Schrödinger Equation | 題 |
| 38-4 | シュレディンガー方程式 | Schrödinger equation | 新 |
| 38-5 | 確率の保存 | Conservation of Probability | 題 |
| 38-5 | 確率流 | probability current | 新 |
| 38-5 | 確率の連続の式 | continuity equation for probability | 新 |
| 38-6 | 定常状態 | Stationary States | 題 |
| 38-6 | 定常状態 | stationary state | 新 |
| 38-6 | エネルギー固有値 | energy eigenvalue | 新 |
| 38-7 | 無限に深い井戸 | The Infinite Square Well | 題 |
| 38-7 | 無限井戸 | infinite square well | 新 |
| 38-7 | 基底状態 | ground state | 新 |
| 38-8 | 重ね合わせと時間発展 | Superposition and Time Evolution | 題 |
| 38-8 | 量子力学の重ね合わせ | superposition in quantum mechanics | 新 |
| 38-8 | 時間発展 | time evolution | 新 |
| 38-8 | 再生 | revival | 他 |
| 38-9 | 演算子と期待値 | Operators and Expectation Values | 題 |
| 38-9 | 演算子 | operator | 新 |
| 38-9 | 量子力学の期待値 | expectation value in quantum mechanics | 新 |
| 38-9 | ハミルトニアン演算子 | Hamiltonian operator | 新 |
| 38-10 | 運動量表示と波束 | Momentum Representation and Wave Packets | 題 |
| 38-10 | 運動量表示 | momentum representation | 新 |
| 38-10 | 波束の広がり | spreading of a wave packet | 新 |
| 38-10 | エーレンフェストの定理 | Ehrenfest's theorem | 新 |

### 第39巻　量子力学Ⅱ：1次元の問題と不確定性 → Quantum Mechanics II: One-Dimensional Problems and Uncertainty

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 39-1 | 階段ポテンシャル | The Step Potential | 題 |
| 39-1 | 階段ポテンシャル | step potential | 新 |
| 39-1 | 量子的な反射 | quantum reflection | 新 |
| 39-2 | トンネル効果 | Quantum Tunneling | 題 |
| 39-2 | トンネル効果 | quantum tunneling | 新 |
| 39-3 | 有限の深さの井戸 | The Finite Square Well | 題 |
| 39-3 | 有限井戸 | finite square well | 新 |
| 39-3 | 束縛状態 | bound state | 新 |
| 39-4 | 束縛状態の性質 | Properties of Bound States | 題 |
| 39-4 | パリティ | parity | 新 |
| 39-4 | 節定理 | node theorem | 新 |
| 39-5 | 調和振動子 | The Harmonic Oscillator | 題 |
| 39-5 | 量子調和振動子 | quantum harmonic oscillator | 新 |
| 39-5 | 零点エネルギー | zero-point energy | 新 |
| 39-6 | デルタ関数ポテンシャル | The Delta-Function Potential | 題 |
| 39-6 | デルタ関数ポテンシャル | delta-function potential | 新 |
| 39-7 | 周期ポテンシャル | Periodic Potentials | 題 |
| 39-7 | 波動関数の転送行列 | transfer matrix for a wave function | 新 |
| 39-7 | クローニッヒ-ペニー模型 | Kronig–Penney model | 新 |
| 39-7 | 許容帯と禁制帯 | allowed and forbidden bands | 新 |
| 39-7 | 許容帯 | allowed band | 他 |
| 39-7 | 禁制帯 | forbidden band | 他 |
| 39-8 | 不確定性関係 | The Uncertainty Relation | 題 |
| 39-8 | 不確定性関係 | uncertainty relation | 新 |

### 第40巻　量子力学Ⅲ：状態ベクトルと演算子 → Quantum Mechanics III: State Vectors and Operators

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 40-1 | 観測量とエルミート演算子 | Observables and Hermitian Operators | 題 |
| 40-1 | 観測量 | observable | 新 |
| 40-2 | 測定 | Measurement | 題 |
| 40-2 | 測定の公理 | measurement postulate | 新 |
| 40-2 | 交換子 | commutator | 新 |
| 40-3 | ディラック記法 | Dirac Notation | 題 |
| 40-3 | ケットとブラ | kets and bras | 新 |
| 40-3 | ディラック記法 | Dirac notation | 新 |
| 40-3 | ケット | ket | 他 |
| 40-3 | ブラ | bra | 他 |
| 40-4 | 演算子と行列 | Operators and Matrices | 題 |
| 40-4 | 演算子の行列表示 | matrix representation of an operator | 新 |
| 40-4 | 演算子のエルミート共役 | Hermitian conjugate of an operator | 新 |
| 40-4 | 行列表示 | matrix representation | 他 |
| 40-4 | 行列要素 | matrix element | 他 |
| 40-5 | スペクトル分解 | Spectral Decomposition | 題 |
| 40-5 | スペクトル分解 | spectral decomposition | 新 |
| 40-5 | 射影演算子 | projection operator | 新 |
| 40-6 | 位置表示と運動量表示 | Position and Momentum Representations | 題 |
| 40-6 | 位置表示 | position representation | 新 |
| 40-6 | 連続固有値の規格化 | normalization for continuous eigenvalues | 新 |
| 40-7 | 交換関係 | Commutation Relations | 題 |
| 40-7 | 正準交換関係 | canonical commutation relation | 新 |
| 40-7 | 同時固有状態 | simultaneous eigenstate | 新 |
| 40-7 | 一般の不確定性関係 | generalized uncertainty relation | 新 |
| 40-8 | 時間発展の描像 | Pictures of Time Evolution | 題 |
| 40-8 | 時間発展演算子 | time-evolution operator | 新 |
| 40-8 | シュレディンガー描像 | Schrödinger picture | 新 |
| 40-8 | ハイゼンベルク描像 | Heisenberg picture | 新 |
| 40-9 | 生成消滅演算子 | Creation and Annihilation Operators | 題 |
| 40-9 | 生成消滅演算子 | creation and annihilation operators | 新 |
| 40-9 | 数演算子 | number operator | 新 |
| 40-9 | 消滅演算子 | annihilation operator | 他 |
| 40-9 | 生成演算子 | creation operator | 他 |
| 40-10 | コヒーレント状態 | Coherent States | 題 |
| 40-10 | コヒーレント状態 | coherent state | 新 |

### 第41巻　量子力学Ⅳ：角運動量と水素原子 → Quantum Mechanics IV: Angular Momentum and the Hydrogen Atom

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 41-1 | 3次元の箱 | The Three-Dimensional Box | 題 |
| 41-1 | 3次元の箱 | three-dimensional box | 新 |
| 41-2 | 角運動量演算子 | Angular Momentum Operators | 題 |
| 41-2 | 角運動量演算子 | angular momentum operator | 新 |
| 41-2 | 角運動量の交換関係 | angular momentum commutation relations | 新 |
| 41-3 | 角運動量の固有値 | Eigenvalues of Angular Momentum | 題 |
| 41-3 | 昇降演算子 | ladder operators | 新 |
| 41-3 | 角運動量の固有値 | eigenvalues of angular momentum | 新 |
| 41-4 | 軌道角運動量の固有関数 | Eigenfunctions of Orbital Angular Momentum | 題 |
| 41-4 | 軌道角運動量の固有関数 | eigenfunctions of orbital angular momentum | 新 |
| 41-4 | 軌道角運動量 | orbital angular momentum | 他 |
| 41-5 | 中心力と動径方程式 | Central Forces and the Radial Equation | 題 |
| 41-5 | 動径方程式 | radial equation | 新 |
| 41-5 | 遠心力ポテンシャル | centrifugal potential | 新 |
| 41-6 | 水素原子のエネルギー | Energy Levels of the Hydrogen Atom | 題 |
| 41-6 | 水素原子のエネルギー準位 | energy levels of the hydrogen atom | 新 |
| 41-6 | ボーア半径 | Bohr radius | 新 |
| 41-6 | 主量子数 | principal quantum number | 新 |
| 41-7 | 水素原子の波動関数 | Wave Functions of the Hydrogen Atom | 題 |
| 41-7 | 水素原子の波動関数 | wave functions of the hydrogen atom | 新 |
| 41-7 | ラゲール陪多項式 | associated Laguerre polynomial | 他 |
| 41-8 | 3次元の調和振動子 | The Three-Dimensional Harmonic Oscillator | 題 |
| 41-8 | 3次元調和振動子 | three-dimensional harmonic oscillator | 新 |
| 41-9 | 磁場中の荷電粒子 | A Charged Particle in a Magnetic Field | 題 |
| 41-9 | 最小結合 | minimal coupling | 新 |
| 41-9 | 磁場中のシュレディンガー方程式 | Schrödinger equation in a magnetic field | 新 |
| 41-9 | ランダウ準位 | Landau level | 新 |
| 41-10 | 回転と角運動量 | Rotations and Angular Momentum | 題 |
| 41-10 | 回転演算子 | rotation operator | 新 |

### 第42巻　量子力学Ⅴ：スピン、角運動量の合成、もつれ → Quantum Mechanics V: Spin, Addition of Angular Momenta, and Entanglement

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 42-1 | スピン | Spin | 題 |
| 42-1 | スピン | spin | 新 |
| 42-1 | シュテルン-ゲルラッハの実験 | Stern–Gerlach experiment | 新 |
| 42-1 | ボーア磁子 | Bohr magneton | 新 |
| 42-1 | g因子 | g-factor | 新 |
| 42-2 | パウリ行列 | Pauli Matrices | 題 |
| 42-2 | パウリ行列 | Pauli matrices | 新 |
| 42-2 | 反交換子 | anticommutator | 新 |
| 42-2 | スピン状態 | spin state | 新 |
| 42-3 | 磁場中のスピン | Spin in a Magnetic Field | 題 |
| 42-3 | スピンの歳差 | spin precession | 新 |
| 42-3 | 磁気共鳴 | magnetic resonance | 新 |
| 42-3 | 磁気回転比 | gyromagnetic ratio | 他 |
| 42-4 | 2粒子の状態 | Two-Particle States | 題 |
| 42-4 | テンソル積 | tensor product | 新 |
| 42-4 | 2粒子系 | two-particle system | 新 |
| 42-5 | 角運動量の合成 | Addition of Angular Momenta | 題 |
| 42-5 | 角運動量の合成 | addition of angular momenta | 新 |
| 42-5 | 3重項と1重項 | triplet and singlet | 新 |
| 42-5 | 3重項 | triplet | 他 |
| 42-5 | 1重項 | singlet | 他 |
| 42-6 | クレブシュ-ゴルダン係数 | Clebsch–Gordan Coefficients | 題 |
| 42-6 | クレブシュ-ゴルダン係数 | Clebsch–Gordan coefficient | 新 |
| 42-7 | もつれ | Entanglement | 題 |
| 42-7 | もつれ | entanglement | 新 |
| 42-7 | ベルの不等式 | Bell's inequality | 新 |
| 42-7 | もつれた状態 | entangled state | 他 |
| 42-7 | 局所性 | locality | 他 |
| 42-7 | 隠れた変数 | hidden variable | 他 |

### 第43巻　量子力学Ⅵ：摂動論と近似法 → Quantum Mechanics VI: Perturbation Theory and Approximation Methods

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 43-1 | 摂動論 | Perturbation Theory | 題 |
| 43-1 | 摂動論 | perturbation theory | 新 |
| 43-1 | 1次の摂動 | first-order perturbation | 新 |
| 43-1 | 漸近級数 | asymptotic series | 他 |
| 43-2 | 2次の摂動 | Second-Order Perturbation | 題 |
| 43-2 | 2次の摂動 | second-order perturbation | 新 |
| 43-2 | 非調和振動子の摂動 | perturbation of the anharmonic oscillator | 新 |
| 43-3 | 縮退のある摂動論 | Degenerate Perturbation Theory | 題 |
| 43-3 | 縮退のある摂動論 | degenerate perturbation theory | 新 |
| 43-4 | シュタルク効果 | The Stark Effect | 題 |
| 43-4 | シュタルク効果 | Stark effect | 新 |
| 43-5 | スピン軌道相互作用 | Spin–Orbit Interaction | 題 |
| 43-5 | スピン軌道相互作用 | spin–orbit interaction | 新 |
| 43-5 | トーマス因子 | Thomas factor | 他 |
| 43-6 | ゼーマン効果 | The Zeeman Effect | 題 |
| 43-6 | ゼーマン効果 | Zeeman effect | 新 |
| 43-6 | ランデのg因子 | Landé g-factor | 新 |
| 43-7 | 変分法 | The Variational Method | 題 |
| 43-7 | 量子力学の変分法 | variational method in quantum mechanics | 新 |
| 43-8 | ヘリウム原子 | The Helium Atom | 題 |
| 43-8 | ヘリウム原子の変分計算 | variational calculation for the helium atom | 新 |
| 43-9 | WKB近似と接続公式 | The WKB Approximation and Connection Formulas | 題 |
| 43-9 | WKB近似 | WKB approximation | 新 |
| 43-9 | エアリー関数 | Airy function | 新 |
| 43-9 | 接続公式 | connection formula | 新 |
| 43-10 | WKB近似の応用 | Applications of the WKB Approximation | 題 |
| 43-10 | ボーア-ゾンマーフェルトの量子化 | Bohr–Sommerfeld quantization | 新 |
| 43-10 | WKB近似の透過率 | transmission probability in the WKB approximation | 新 |
| 43-11 | 断熱近似 | The Adiabatic Approximation | 題 |
| 43-11 | 量子力学の断熱定理 | adiabatic theorem in quantum mechanics | 新 |
| 43-11 | ベリー位相 | Berry phase | 新 |
| 43-11 | 瞬間ごとの固有状態 | instantaneous eigenstate | 他 |

### 第44巻　量子力学Ⅶ：遷移、同種粒子、散乱 → Quantum Mechanics VII: Transitions, Identical Particles, and Scattering

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 44-1 | 時間に依存する摂動論 | Time-Dependent Perturbation Theory | 題 |
| 44-1 | 時間に依存する摂動論 | time-dependent perturbation theory | 新 |
| 44-1 | 遷移確率 | transition probability | 新 |
| 44-2 | フェルミの黄金律 | Fermi's Golden Rule | 題 |
| 44-2 | フェルミの黄金律 | Fermi's golden rule | 新 |
| 44-2 | 状態密度 | density of states | 新 |
| 44-2 | 寿命 | lifetime | 新 |
| 44-3 | 光の吸収と放出 | Absorption and Emission of Light | 題 |
| 44-3 | 双極子遷移 | electric dipole transition | 新 |
| 44-3 | 選択則 | selection rule | 新 |
| 44-3 | 誘導放出 | stimulated emission | 新 |
| 44-3 | 自然放出 | spontaneous emission | 新 |
| 44-4 | 同種粒子 | Identical Particles | 題 |
| 44-4 | 同種粒子 | identical particles | 新 |
| 44-4 | ボース粒子 | boson | 新 |
| 44-4 | フェルミ粒子 | fermion | 新 |
| 44-5 | パウリの排他原理 | The Pauli Exclusion Principle | 題 |
| 44-5 | パウリの排他原理 | Pauli exclusion principle | 新 |
| 44-5 | スレーター行列式 | Slater determinant | 新 |
| 44-5 | 電子配置 | electron configuration | 新 |
| 44-5 | 核電荷の遮蔽 | screening of the nuclear charge | 新 |
| 44-6 | 交換相互作用 | The Exchange Interaction | 題 |
| 44-6 | 交換相互作用 | exchange interaction | 新 |
| 44-6 | フントの規則 | Hund's rules | 新 |
| 44-7 | 散乱の設定 | Setting Up the Scattering Problem | 題 |
| 44-7 | 散乱振幅 | scattering amplitude | 新 |
| 44-8 | ボルン近似 | The Born Approximation | 題 |
| 44-8 | 外向き球面波のグリーン関数 | Green's function for outgoing spherical waves | 新 |
| 44-8 | ボルン近似 | Born approximation | 新 |
| 44-9 | 部分波展開 | The Partial Wave Expansion | 題 |
| 44-9 | 部分波展開 | partial wave expansion | 新 |
| 44-9 | 位相のずれ | phase shift | 新 |
| 44-9 | 部分波 | partial wave | 他 |
| 44-9 | 散乱長 | scattering length | 他 |
| 44-10 | 光学定理と共鳴 | The Optical Theorem and Resonances | 題 |
| 44-10 | 光学定理 | optical theorem | 新 |
| 44-10 | 共鳴散乱 | resonant scattering | 新 |
| 44-10 | 共鳴の幅と寿命の関係 | relation between resonance width and lifetime | 新 |

### 第45巻　量子統計：フェルミ粒子とボース粒子 → Quantum Statistics: Fermions and Bosons

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 45-1 | 占有数で数える | Counting by Occupation Numbers | 題 |
| 45-1 | 占有数表示 | occupation number representation | 新 |
| 45-1 | 占有数 | occupation number | 他 |
| 45-2 | フェルミ分布とボース分布 | The Fermi and Bose Distributions | 題 |
| 45-2 | フェルミ-ディラック分布 | Fermi–Dirac distribution | 新 |
| 45-2 | ボース-アインシュタイン分布 | Bose–Einstein distribution | 新 |
| 45-3 | 自由粒子の状態密度 | The Density of States of Free Particles | 題 |
| 45-3 | 自由粒子の状態密度 | density of states of free particles | 新 |
| 45-4 | 縮退フェルミ気体 | The Degenerate Fermi Gas | 題 |
| 45-4 | フェルミエネルギー | Fermi energy | 新 |
| 45-4 | 縮退フェルミ気体 | degenerate Fermi gas | 新 |
| 45-5 | 電子比熱 | The Electronic Specific Heat | 題 |
| 45-5 | ゾンマーフェルト展開 | Sommerfeld expansion | 新 |
| 45-5 | 電子比熱 | electronic specific heat | 新 |
| 45-6 | 縮退圧と白色矮星 | Degeneracy Pressure and White Dwarfs | 題 |
| 45-6 | 縮退圧 | degeneracy pressure | 新 |
| 45-6 | チャンドラセカール限界 | Chandrasekhar limit | 新 |
| 45-7 | ボース-アインシュタイン凝縮 | Bose–Einstein Condensation | 題 |
| 45-7 | ボース-アインシュタイン凝縮 | Bose–Einstein condensation | 新 |
| 45-8 | 黒体放射 | Blackbody Radiation | 題 |
| 45-8 | 黒体放射 | blackbody radiation | 新 |
| 45-8 | プランク分布 | Planck distribution | 新 |
| 45-9 | 放射の法則 | The Radiation Laws | 題 |
| 45-9 | ステファン-ボルツマンの法則 | Stefan–Boltzmann law | 新 |
| 45-9 | ウィーンの変位則 | Wien's displacement law | 新 |
| 45-9 | 温室効果 | greenhouse effect | 他 |
| 45-10 | 分子の比熱 | The Specific Heat of Molecules | 題 |
| 45-10 | 自由度の凍結 | freezing of degrees of freedom | 新 |
| 45-10 | 回転の特性温度 | characteristic temperature | 他 |
| 45-11 | 固体の比熱 | The Specific Heat of Solids | 題 |
| 45-11 | アインシュタイン模型 | Einstein model | 新 |
| 45-11 | デバイ模型 | Debye model | 新 |
| 45-12 | 古典極限 | The Classical Limit | 題 |
| 45-12 | 熱的ド・ブロイ波長 | thermal de Broglie wavelength | 新 |
| 45-12 | 統計力学の古典極限 | classical limit of statistical mechanics | 新 |

## 第7部　発展編 → Advanced Topics

### 第46巻　群と表現：対称性の数学 → Groups and Representations: The Mathematics of Symmetry

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 46-1 | 対称性と群 | Symmetry and Groups | 題 |
| 46-1 | 群 | group | 新 |
| 46-1 | 部分群 | subgroup | 新 |
| 46-1 | ラグランジュの定理 | Lagrange's theorem | 新 |
| 46-1 | 単位元 | identity | 他 |
| 46-1 | 逆元 | inverse | 他 |
| 46-1 | 群の位数 | order | 他 |
| 46-2 | 群の表現 | Representations of Groups | 題 |
| 46-2 | 群の表現 | representation of a group | 新 |
| 46-2 | 既約表現 | irreducible representation | 新 |
| 46-2 | 表現 | representation | 他 |
| 46-2 | 可約 | reducible | 他 |
| 46-2 | 同値 | equivalent | 他 |
| 46-3 | 指標 | Characters | 題 |
| 46-3 | 指標 | character | 新 |
| 46-3 | シューアの補題 | Schur's lemma | 新 |
| 46-3 | 類 | class | 他 |
| 46-3 | 指標の表 | character table | 他 |
| 46-4 | リー群とリー代数 | Lie Groups and Lie Algebras | 題 |
| 46-4 | リー群 | Lie group | 新 |
| 46-4 | リー代数 | Lie algebra | 新 |
| 46-5 | SO(3) と SU(2) | SO(3) and SU(2) | 題 |
| 46-5 | 回転群 SO(3) | rotation group SO(3) | 新 |
| 46-5 | 特殊ユニタリ群 SU(2) | special unitary group SU(2) | 新 |
| 46-6 | 回転群の既約表現 | Irreducible Representations of the Rotation Group | 題 |
| 46-6 | 回転群の既約表現 | irreducible representations of the rotation group | 新 |
| 46-7 | 対称性と選択則 | Symmetry and Selection Rules | 題 |
| 46-7 | 既約テンソル演算子 | irreducible tensor operator | 新 |
| 46-7 | ウィグナー-エッカルトの定理 | Wigner–Eckart theorem | 新 |
| 46-7 | 換算行列要素 | reduced matrix element | 新 |
| 46-7 | 射影定理 | projection theorem | 新 |
| 46-8 | SU(3) と多重項 | SU(3) and Multiplets | 題 |
| 46-8 | 特殊ユニタリ群 SU(3) | special unitary group SU(3) | 新 |
| 46-8 | ゲルマン行列 | Gell-Mann matrices | 新 |
| 46-8 | 表現の直積の分解 | decomposition of a tensor product of representations | 新 |
| 46-8 | ウェイト | weight | 新 |

### 第47巻　テンソルと曲がった空間：計量・共変微分・曲率 → Tensors and Curved Space: The Metric, Covariant Derivatives, and Curvature

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 47-1 | テンソル | Tensors | 題 |
| 47-1 | 一般の座標変換のテンソル | tensor under general coordinate transformations | 新 |
| 47-1 | 共変と反変 | covariant and contravariant | 新 |
| 47-1 | 反変ベクトル | contravariant vector | 他 |
| 47-2 | 計量テンソル | The Metric Tensor | 題 |
| 47-2 | 計量テンソル | metric tensor | 新 |
| 47-2 | 光円柱 | light cylinder | 他 |
| 47-3 | 曲面の幾何 | The Geometry of Surfaces | 題 |
| 47-3 | 第一基本形式 | first fundamental form | 新 |
| 47-4 | 共変微分 | The Covariant Derivative | 題 |
| 47-4 | 共変微分 | covariant derivative | 新 |
| 47-4 | クリストッフェル記号 | Christoffel symbol | 新 |
| 47-5 | 曲がった空間の体積と発散 | Volume and Divergence in Curved Space | 題 |
| 47-5 | 不変体積要素 | invariant volume element | 新 |
| 47-5 | 共変発散 | covariant divergence | 新 |
| 47-6 | 平行移動と測地線 | Parallel Transport and Geodesics | 題 |
| 47-6 | 平行移動 | parallel transport | 新 |
| 47-6 | 測地線 | geodesic | 新 |
| 47-7 | 曲率 | Curvature | 題 |
| 47-7 | リーマン曲率テンソル | Riemann curvature tensor | 新 |
| 47-7 | ガウス曲率 | Gaussian curvature | 新 |
| 47-8 | リッチテンソル | The Ricci Tensor | 題 |
| 47-8 | リッチテンソル | Ricci tensor | 新 |
| 47-8 | スカラー曲率 | scalar curvature | 新 |
| 47-8 | 局所的に平らな座標 | locally flat coordinates | 新 |
| 47-8 | ビアンキの恒等式 | Bianchi identity | 新 |

### 第48巻　一般相対論Ⅰ：等価原理と測地線 → General Relativity I: The Equivalence Principle and Geodesics

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 48-1 | 等価原理 | The Equivalence Principle | 題 |
| 48-1 | 慣性質量 | inertial mass | 新 |
| 48-1 | 重力質量 | gravitational mass | 新 |
| 48-1 | 等価原理 | equivalence principle | 新 |
| 48-1 | 潮汐力 | tidal force | 新 |
| 48-2 | 重力と時間 | Gravity and Time | 題 |
| 48-2 | 重力赤方偏移 | gravitational redshift | 新 |
| 48-3 | 曲がった時空 | Curved Spacetime | 題 |
| 48-3 | 時空の計量 | spacetime metric | 新 |
| 48-4 | 自由落下は測地線 | Free Fall Is a Geodesic | 題 |
| 48-4 | 時空の測地線方程式 | geodesic equation in spacetime | 新 |
| 48-5 | ニュートン極限 | The Newtonian Limit | 題 |
| 48-5 | ニュートン極限 | Newtonian limit | 新 |
| 48-6 | シュヴァルツシルト時空 | Schwarzschild Spacetime | 題 |
| 48-6 | シュヴァルツシルト計量 | Schwarzschild metric | 新 |
| 48-6 | シュヴァルツシルト半径 | Schwarzschild radius | 新 |
| 48-7 | 近日点移動 | Perihelion Precession | 題 |
| 48-7 | 近日点移動 | perihelion precession | 新 |
| 48-8 | 光の曲がり | The Bending of Light | 題 |
| 48-8 | ヌル測地線 | null geodesic | 新 |
| 48-8 | アフィンパラメータ | affine parameter | 新 |
| 48-8 | 光の曲がり | bending of light | 新 |
| 48-8 | 光子球 | photon sphere | 新 |
| 48-8 | 重力レンズ | gravitational lensing | 新 |
| 48-9 | 衛星の時計 | Clocks on Satellites | 題 |
| 48-9 | GPSの相対論補正 | relativistic corrections for GPS | 新 |

### 第49巻　一般相対論Ⅱ：アインシュタイン方程式、ブラックホール、重力波 → General Relativity II: The Einstein Equation, Black Holes, and Gravitational Waves

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 49-1 | 物質のエネルギー運動量テンソル | The Energy–Momentum Tensor of Matter | 題 |
| 49-1 | 完全流体のエネルギー運動量テンソル | energy–momentum tensor of a perfect fluid | 新 |
| 49-1 | 曲がった時空の保存の式 | conservation equation in curved spacetime | 新 |
| 49-1 | ちり | dust | 他 |
| 49-1 | 完全流体 | perfect fluid | 他 |
| 49-2 | アインシュタイン方程式 | The Einstein Equation | 題 |
| 49-2 | アインシュタインテンソル | Einstein tensor | 新 |
| 49-2 | アインシュタイン方程式 | Einstein equation | 新 |
| 49-3 | シュヴァルツシルト解 | The Schwarzschild Solution | 題 |
| 49-3 | シュヴァルツシルト解の導出 | derivation of the Schwarzschild solution | 新 |
| 49-3 | バーコフの定理 | Birkhoff's theorem | 新 |
| 49-4 | ブラックホール | Black Holes | 題 |
| 49-4 | 事象の地平線 | event horizon | 新 |
| 49-4 | ブラックホール | black hole | 新 |
| 49-5 | 線形化した重力 | Linearized Gravity | 題 |
| 49-5 | 線形化重力 | linearized gravity | 新 |
| 49-6 | 重力波 | Gravitational Waves | 題 |
| 49-6 | 重力波 | gravitational wave | 新 |
| 49-6 | トレースが0 | traceless | 他 |
| 49-7 | 重力波の放射と検出 | Emission and Detection of Gravitational Waves | 題 |
| 49-7 | 重力の4重極放射 | gravitational quadrupole radiation | 新 |
| 49-7 | 重力波干渉計 | gravitational-wave interferometer | 新 |
| 49-8 | 一様等方な宇宙 | A Homogeneous and Isotropic Universe | 題 |
| 49-8 | FLRW計量 | Friedmann–Lemaître–Robertson–Walker (FLRW) metric | 新 |
| 49-8 | 宇宙のスケール因子 | scale factor of the universe | 新 |
| 49-8 | 共動座標 | comoving coordinates | 新 |
| 49-8 | 宇宙論的赤方偏移 | cosmological redshift | 新 |
| 49-8 | 膨張率 | expansion rate | 新 |
| 49-9 | フリードマン方程式 | The Friedmann Equation | 題 |
| 49-9 | フリードマン方程式 | Friedmann equation | 新 |
| 49-9 | 臨界密度 | critical density | 新 |

### 第50巻　場の量子論入門Ⅰ：相対論的な波動方程式 → Introduction to Quantum Field Theory I: Relativistic Wave Equations

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 50-1 | クライン-ゴルドン方程式 | The Klein–Gordon Equation | 題 |
| 50-1 | 自然単位系 | natural units | 新 |
| 50-1 | 微細構造定数 | fine-structure constant | 新 |
| 50-1 | クライン-ゴルドン方程式 | Klein–Gordon equation | 新 |
| 50-2 | 負のエネルギーの問題 | The Problem of Negative Energies | 題 |
| 50-2 | 負エネルギー解の問題 | problem of negative-energy solutions | 新 |
| 50-3 | ディラック方程式 | The Dirac Equation | 題 |
| 50-3 | ディラック方程式 | Dirac equation | 新 |
| 50-3 | ガンマ行列 | gamma matrices | 新 |
| 50-3 | ディラック表示 | Dirac representation | 他 |
| 50-3 | スピノル | spinor | 他 |
| 50-4 | ディラック方程式の解 | Solutions of the Dirac Equation | 題 |
| 50-4 | ディラックスピノル | Dirac spinor | 新 |
| 50-5 | 電磁場との結合 | Coupling to the Electromagnetic Field | 題 |
| 50-5 | ディラック方程式の g=2 | g = 2 from the Dirac equation | 新 |
| 50-6 | 非相対論極限 | The Nonrelativistic Limit | 題 |
| 50-6 | パウリ方程式 | Pauli equation | 新 |
| 50-6 | ダーウィン項 | Darwin term | 新 |
| 50-7 | 反粒子 | Antiparticles | 題 |
| 50-7 | 反粒子 | antiparticle | 新 |
| 50-7 | 荷電共役 | charge conjugation | 新 |
| 50-7 | ディラックの海 | Dirac sea | 他 |
| 50-7 | 陽電子 | positron | 他 |
| 50-7 | 対生成 | pair creation | 他 |
| 50-7 | 対消滅 | pair annihilation | 他 |

### 第51巻　場の量子論入門Ⅱ：場の量子化と粒子 → Introduction to Quantum Field Theory II: Quantizing Fields, and Particles

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 51-1 | 場のラグランジアン | The Lagrangian of a Field | 題 |
| 51-1 | スカラー場のラグランジアン密度 | Lagrangian density of a scalar field | 新 |
| 51-2 | 振動子の集まりとしての場 | A Field as a Collection of Oscillators | 題 |
| 51-2 | 場の基準振動 | normal modes of a field | 新 |
| 51-3 | スカラー場の量子化 | Quantizing the Scalar Field | 題 |
| 51-3 | 場の量子化 | field quantization | 新 |
| 51-4 | フォック空間 | Fock Space | 題 |
| 51-4 | フォック空間 | Fock space | 新 |
| 51-4 | 真空 | vacuum | 新 |
| 51-4 | 第二量子化 | second quantization | 新 |
| 51-5 | 光子 | Photons | 題 |
| 51-5 | 電磁場の量子化 | quantization of the electromagnetic field | 新 |
| 51-6 | フェルミ場 | The Fermion Field | 題 |
| 51-6 | 反交換関係 | anticommutation relation | 新 |
| 51-7 | 経路積分 | The Path Integral | 題 |
| 51-7 | 経路積分 | path integral | 新 |

### 第52巻　物性物理Ⅰ：結晶と格子振動 → Condensed Matter Physics I: Crystals and Lattice Vibrations

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 52-1 | 結晶と格子 | Crystals and Lattices | 題 |
| 52-1 | ブラベ格子 | Bravais lattice | 新 |
| 52-1 | 単位胞 | unit cell | 新 |
| 52-1 | 基本構造 | basis | 他 |
| 52-1 | 慣用の単位胞 | conventional unit cell | 他 |
| 52-1 | 単純立方格子 | simple cubic lattice | 他 |
| 52-1 | 体心立方格子 | body-centered cubic lattice | 他 |
| 52-1 | 面心立方格子 | face-centered cubic lattice | 他 |
| 52-2 | 逆格子 | The Reciprocal Lattice | 題 |
| 52-2 | 逆格子 | reciprocal lattice | 新 |
| 52-2 | ミラー指数 | Miller indices | 他 |
| 52-3 | X線回折 | X-Ray Diffraction | 題 |
| 52-3 | ブラッグ条件 | Bragg condition | 新 |
| 52-3 | ラウエ条件 | Laue condition | 新 |
| 52-3 | 構造因子 | structure factor | 他 |
| 52-4 | ブリルアンゾーン | Brillouin Zones | 題 |
| 52-4 | ブリルアンゾーン | Brillouin zone | 新 |
| 52-4 | 第1ブリルアンゾーン | first Brillouin zone | 他 |
| 52-4 | ウィグナー-ザイツ胞 | Wigner–Seitz cell | 他 |
| 52-5 | 格子振動 | Lattice Vibrations | 題 |
| 52-5 | 音響モード | acoustic mode | 新 |
| 52-5 | 光学モード | optical mode | 新 |
| 52-6 | フォノン | Phonons | 題 |
| 52-6 | フォノン | phonon | 新 |
| 52-6 | 準粒子 | quasiparticle | 新 |
| 52-7 | 格子比熱と熱伝導 | Lattice Specific Heat and Heat Conduction | 題 |
| 52-7 | 格子熱伝導 | lattice heat conduction | 新 |
| 52-7 | ノーマル過程 | normal process | 新 |
| 52-7 | ウムクラップ過程 | umklapp process | 新 |
| 52-8 | 結晶の結合 | Bonding in Crystals | 題 |
| 52-8 | 凝集エネルギー | cohesive energy | 新 |
| 52-8 | マーデルング定数 | Madelung constant | 新 |
| 52-8 | ファン・デル・ワールス力 | van der Waals force | 他 |

### 第53巻　物性物理Ⅱ：電子とバンド、半導体 → Condensed Matter Physics II: Electrons, Bands, and Semiconductors

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 53-1 | 自由電子模型と電気伝導 | The Free Electron Model and Electrical Conduction | 題 |
| 53-1 | 自由電子模型 | free electron model | 新 |
| 53-1 | ドルーデ模型 | Drude model | 新 |
| 53-1 | 緩和時間 | relaxation time | 他 |
| 53-1 | ヴィーデマン-フランツの法則 | Wiedemann–Franz law | 他 |
| 53-2 | ブロッホの定理 | Bloch's Theorem | 題 |
| 53-2 | ブロッホの定理 | Bloch's theorem | 新 |
| 53-2 | ブロッホ関数 | Bloch function | 他 |
| 53-2 | 空の格子 | empty lattice | 他 |
| 53-3 | バンドギャップ | Band Gaps | 題 |
| 53-3 | ほとんど自由な電子の近似 | nearly free electron approximation | 新 |
| 53-3 | バンドギャップ | band gap | 新 |
| 53-4 | 強束縛近似 | The Tight-Binding Approximation | 題 |
| 53-4 | 強束縛近似 | tight-binding approximation | 新 |
| 53-4 | ブロッホ和 | Bloch sum | 他 |
| 53-5 | 金属と絶縁体 | Metals and Insulators | 題 |
| 53-5 | 金属と絶縁体の区別 | distinction between metals and insulators | 新 |
| 53-5 | 価電子帯 | valence band | 新 |
| 53-5 | 伝導帯 | conduction band | 新 |
| 53-5 | 金属 | metal | 他 |
| 53-5 | 絶縁体 | insulator | 他 |
| 53-6 | 結晶中の電子の運動 | The Motion of Electrons in a Crystal | 題 |
| 53-6 | 結晶運動量 | crystal momentum | 新 |
| 53-6 | 準古典的な運動方程式 | semiclassical equation of motion | 新 |
| 53-6 | ブロッホ振動 | Bloch oscillation | 他 |
| 53-7 | 有効質量と正孔 | Effective Mass and Holes | 題 |
| 53-7 | 有効質量 | effective mass | 新 |
| 53-7 | 正孔 | hole | 新 |
| 53-8 | 半導体 | Semiconductors | 題 |
| 53-8 | 真性半導体 | intrinsic semiconductor | 新 |
| 53-8 | 不純物半導体 | extrinsic semiconductor | 新 |
| 53-8 | 有効状態密度 | effective density of states | 他 |
| 53-8 | ドナー | donor | 他 |
| 53-8 | アクセプター | acceptor | 他 |
| 53-9 | pn接合 | The pn Junction | 題 |
| 53-9 | pn接合 | pn junction | 新 |
| 53-9 | 空乏層 | depletion layer | 新 |
| 53-9 | 拡散電位 | built-in potential | 新 |
| 53-9 | 移動度 | mobility | 新 |
| 53-9 | pn 接合 | pn junction | 他 |
| 53-9 | 拡散長 | diffusion length | 他 |
| 53-10 | ホール効果 | The Hall Effect | 題 |
| 53-10 | ホール係数 | Hall coefficient | 新 |

### 第54巻　物性物理Ⅲ：磁性と超伝導の入口 → Condensed Matter Physics III: A First Look at Magnetism and Superconductivity

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 54-1 | 原子と電子の磁性 | The Magnetism of Atoms and Electrons | 題 |
| 54-1 | 有効磁気モーメント | effective magnetic moment | 新 |
| 54-1 | ラーモア反磁性 | Larmor diamagnetism | 新 |
| 54-1 | パウリ常磁性 | Pauli paramagnetism | 新 |
| 54-1 | 軌道角運動量の凍結 | quenching | 他 |
| 54-2 | 強磁性 | Ferromagnetism | 題 |
| 54-2 | ハイゼンベルク模型 | Heisenberg model | 新 |
| 54-2 | キュリー温度 | Curie temperature | 新 |
| 54-2 | 磁区 | magnetic domain | 他 |
| 54-2 | 反強磁性 | antiferromagnetism | 他 |
| 54-2 | フェリ磁性 | ferrimagnetism | 他 |
| 54-2 | ネール温度 | Néel temperature | 他 |
| 54-3 | スピン波 | Spin Waves | 題 |
| 54-3 | マグノン | magnon | 新 |
| 54-3 | スピン波 | spin wave | 他 |
| 54-3 | スピン波の硬さ | spin-wave stiffness | 他 |
| 54-4 | 超伝導の現象 | The Phenomena of Superconductivity | 題 |
| 54-4 | 超伝導 | superconductivity | 新 |
| 54-4 | マイスナー効果 | Meissner effect | 新 |
| 54-4 | 完全導体 | perfect conductor | 他 |
| 54-4 | 臨界磁場 | critical field | 他 |
| 54-4 | 凝縮エネルギー | condensation energy | 他 |
| 54-4 | 同位体効果 | isotope effect | 他 |
| 54-4 | エネルギーのすき間 | energy gap | 他 |
| 54-5 | ロンドン方程式 | The London Equations | 題 |
| 54-5 | ロンドン方程式 | London equations | 新 |
| 54-5 | 侵入長 | penetration depth | 新 |
| 54-6 | ギンツブルグ-ランダウ理論 | Ginzburg–Landau Theory | 題 |
| 54-6 | ギンツブルグ-ランダウ理論 | Ginzburg–Landau theory | 新 |
| 54-6 | コヒーレンス長 | coherence length (of a superconductor) | 新 |
| 54-6 | 第2種の超伝導体 | type II superconductor | 他 |
| 54-7 | クーパー対と磁束の量子化 | Cooper Pairs and Flux Quantization | 題 |
| 54-7 | クーパー対 | Cooper pair | 新 |
| 54-7 | 磁束量子化 | flux quantization | 新 |
| 54-7 | 磁束量子 | flux quantum | 他 |

### 第55巻　原子・分子・光の物理 → Atomic, Molecular, and Optical Physics: The Fine Details of Energy Levels, and the Absorption and Emission of Light

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 55-1 | 微細構造 | Fine Structure | 題 |
| 55-1 | 微細構造 | fine structure | 新 |
| 55-1 | ヘルマン-ファインマンの定理 | Hellmann–Feynman theorem | 他 |
| 55-2 | 超微細構造 | Hyperfine Structure | 題 |
| 55-2 | 超微細構造 | hyperfine structure | 新 |
| 55-2 | 核スピン | nuclear spin | 他 |
| 55-2 | 核磁子 | nuclear magneton | 他 |
| 55-2 | 接触相互作用 | contact interaction | 他 |
| 55-2 | 間隔の規則 | interval rule | 他 |
| 55-3 | 多電子原子 | Many-Electron Atoms | 題 |
| 55-3 | 中心力場近似 | central-field approximation | 新 |
| 55-3 | 周期表の量子論 | quantum theory of the periodic table | 新 |
| 55-3 | 量子欠損 | quantum defect | 新 |
| 55-3 | 項 | term | 他 |
| 55-4 | 分子の結合 | Bonding in Molecules | 題 |
| 55-4 | ボルン-オッペンハイマー近似 | Born–Oppenheimer approximation | 新 |
| 55-4 | 分子軌道 | molecular orbital | 新 |
| 55-4 | 共有結合 | covalent bond | 新 |
| 55-4 | 結合次数 | bond order | 他 |
| 55-5 | 分子のスペクトル | The Spectra of Molecules | 題 |
| 55-5 | 回転スペクトル | rotational spectrum | 新 |
| 55-5 | 振動スペクトル | vibrational spectrum | 新 |
| 55-5 | 回転定数 | rotational constant | 他 |
| 55-5 | R 枝 | R branch | 他 |
| 55-6 | 2準位原子と光 | A Two-Level Atom and Light | 題 |
| 55-6 | ラビ振動 | Rabi oscillation | 新 |
| 55-6 | 回転波近似 | rotating-wave approximation | 他 |
| 55-6 | 離調 | detuning | 他 |
| 55-6 | ラビ角振動数 | Rabi frequency | 他 |
| 55-7 | アインシュタイン係数 | Einstein Coefficients | 題 |
| 55-7 | アインシュタイン係数 | Einstein coefficient | 新 |
| 55-8 | レーザー | Lasers | 題 |
| 55-8 | 反転分布 | population inversion | 新 |
| 55-8 | レーザー | laser | 新 |
| 55-8 | 利得 | gain | 他 |
| 55-8 | 共振器 | resonator | 他 |
| 55-8 | 発振 | lasing | 他 |
| 55-9 | スペクトル線の幅 | The Width of Spectral Lines | 題 |
| 55-9 | 自然幅 | natural linewidth | 新 |
| 55-9 | ドップラー幅 | Doppler width | 新 |
| 55-9 | 均一な広がり | homogeneous broadening | 他 |
| 55-9 | 不均一な広がり | inhomogeneous broadening | 他 |
| 55-10 | レーザー冷却 | Laser Cooling | 題 |
| 55-10 | ドップラー冷却 | Doppler cooling | 新 |
| 55-10 | ドップラー限界 | Doppler limit | 新 |
| 55-10 | 散乱の速さ | scattering rate | 他 |
| 55-10 | 飽和のパラメータ | saturation parameter | 他 |
| 55-10 | 飽和の強度 | saturation intensity | 他 |
| 55-10 | はね返りの速さ | recoil velocity | 他 |
| 55-10 | 光の糖蜜 | optical molasses | 他 |
| 55-11 | 光の量子性 | The Quantum Nature of Light | 題 |
| 55-11 | 光子統計 | photon statistics | 新 |
| 55-11 | 幾何分布 | geometric distribution | 他 |

### 第56巻　原子核物理 → Nuclear Physics: Binding and Decay in the Quantum Mechanics of Protons and Neutrons

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 56-1 | 原子核の大きさと構成 | The Size and Composition of Nuclei | 題 |
| 56-1 | 核子 | nucleon | 新 |
| 56-1 | 原子核の半径 | nuclear radius | 新 |
| 56-1 | 形状因子 | form factor | 新 |
| 56-1 | モットの式 | Mott formula | 他 |
| 56-2 | 結合エネルギー | Binding Energy | 題 |
| 56-2 | 結合エネルギー | binding energy | 新 |
| 56-2 | 質量公式 | semi-empirical mass formula | 新 |
| 56-2 | 質量欠損 | mass defect | 他 |
| 56-2 | 液滴模型 | liquid drop model | 他 |
| 56-2 | 核物質 | nuclear matter | 他 |
| 56-3 | 核力 | The Nuclear Force | 題 |
| 56-3 | 核力 | nuclear force | 新 |
| 56-3 | 湯川ポテンシャル | Yukawa potential | 新 |
| 56-4 | 重陽子 | The Deuteron | 題 |
| 56-4 | 重陽子 | deuteron | 新 |
| 56-4 | テンソル力 | tensor force | 新 |
| 56-5 | 殻模型 | The Shell Model | 題 |
| 56-5 | 殻模型 | shell model | 新 |
| 56-5 | 魔法数 | magic number | 新 |
| 56-6 | 放射能と崩壊の法則 | Radioactivity and the Decay Law | 題 |
| 56-6 | 放射能 | activity | 新 |
| 56-6 | 半減期 | half-life | 新 |
| 56-6 | 放射平衡 | radioactive equilibrium | 新 |
| 56-6 | 崩壊定数 | decay constant | 他 |
| 56-7 | α崩壊 | Alpha Decay | 題 |
| 56-7 | α崩壊 | alpha decay | 新 |
| 56-7 | ガイガー-ヌッタルの法則 | Geiger–Nuttall law | 他 |
| 56-8 | β崩壊とニュートリノ | Beta Decay and the Neutrino | 題 |
| 56-8 | β崩壊 | beta decay | 新 |
| 56-8 | ニュートリノ | neutrino | 新 |
| 56-8 | 電子捕獲 | electron capture | 他 |
| 56-8 | キュリー・プロット | Kurie plot | 他 |
| 56-9 | γ崩壊 | Gamma Decay | 題 |
| 56-9 | γ崩壊 | gamma decay | 新 |
| 56-9 | 核異性体 | nuclear isomer | 新 |
| 56-9 | 内部転換 | internal conversion | 新 |
| 56-10 | 核分裂と核融合 | Fission and Fusion | 題 |
| 56-10 | 核分裂 | nuclear fission | 新 |
| 56-10 | 核融合 | nuclear fusion | 新 |
| 56-10 | ガモフの窓 | Gamow window | 新 |
| 56-10 | 増倍率 | multiplication factor | 他 |
| 56-10 | 臨界 | criticality | 他 |

### 第57巻　素粒子物理 → Particle Physics: Organizing Matter and Forces with Symmetry and the Gauge Principle

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 57-1 | 素粒子と相互作用 | Elementary Particles and Interactions | 題 |
| 57-1 | クォーク | quark | 新 |
| 57-1 | レプトン | lepton | 新 |
| 57-1 | 4つの相互作用 | four fundamental interactions | 新 |
| 57-1 | ハドロン | hadron | 他 |
| 57-2 | 崩壊と寿命 | Decays and Lifetimes | 題 |
| 57-2 | 崩壊幅 | decay width | 新 |
| 57-2 | 分岐比 | branching ratio | 新 |
| 57-2 | 部分幅 | partial width | 他 |
| 57-3 | 離散的な対称性 | Discrete Symmetries | 題 |
| 57-3 | パリティ変換 | parity transformation | 新 |
| 57-3 | Cパリティ | C-parity | 新 |
| 57-3 | 時間反転 | time reversal | 新 |
| 57-4 | アイソスピンとフレーバー | Isospin and Flavor | 題 |
| 57-4 | アイソスピン | isospin | 新 |
| 57-4 | フレーバー対称性 | flavor symmetry | 新 |
| 57-4 | ストレンジネス | strangeness | 新 |
| 57-5 | ゲージ原理 | The Gauge Principle | 題 |
| 57-5 | ゲージ原理 | gauge principle | 新 |
| 57-5 | 局所ゲージ不変性 | local gauge invariance | 新 |
| 57-6 | 非可換ゲージ理論 | Non-Abelian Gauge Theory | 題 |
| 57-6 | 非可換ゲージ理論 | non-abelian gauge theory | 新 |
| 57-7 | 粒子の交換と伝搬関数 | Particle Exchange and Propagators | 題 |
| 57-7 | 伝搬関数 | propagator | 新 |
| 57-7 | 仮想粒子 | virtual particle | 新 |
| 57-8 | ファインマン図 | Feynman Diagrams | 題 |
| 57-8 | ファインマン図 | Feynman diagram | 新 |
| 57-8 | 結合定数 | coupling constant | 新 |
| 57-8 | 交差 | crossing | 他 |
| 57-9 | 強い相互作用 | The Strong Interaction | 題 |
| 57-9 | 色荷 | color charge | 新 |
| 57-9 | 漸近的自由 | asymptotic freedom | 新 |
| 57-9 | 閉じ込め | confinement | 新 |
| 57-10 | 弱い相互作用 | The Weak Interaction | 題 |
| 57-10 | 弱い相互作用 | weak interaction | 新 |
| 57-10 | W・Zボソン | W and Z bosons | 新 |
| 57-10 | ヘリシティ | helicity | 新 |
| 57-10 | フェルミ定数 | Fermi constant | 他 |
| 57-11 | ヒッグス機構 | The Higgs Mechanism | 題 |
| 57-11 | 南部-ゴールドストーン粒子 | Nambu–Goldstone boson | 新 |
| 57-11 | ヒッグス機構 | Higgs mechanism | 新 |
| 57-12 | 標準模型とその先 | The Standard Model and Beyond | 題 |
| 57-12 | 標準模型 | Standard Model | 新 |
| 57-12 | ニュートリノ振動 | neutrino oscillation | 新 |

### 第58巻　宇宙物理・天体物理 → Astrophysics and Cosmology: The Lives of Stars and the History of the Universe, Read with the Tools of This Series

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 58-1 | 天体の観測量 | Observable Quantities of Celestial Objects | 題 |
| 58-1 | 等級 | magnitude | 新 |
| 58-1 | 年周視差 | annual parallax | 新 |
| 58-1 | 距離指数 | distance modulus | 他 |
| 58-2 | 星の静水圧平衡 | Hydrostatic Equilibrium in Stars | 題 |
| 58-2 | 静水圧平衡 | hydrostatic equilibrium | 新 |
| 58-2 | 自由落下時間 | free-fall time | 他 |
| 58-3 | ビリアル定理 | The Virial Theorem | 題 |
| 58-3 | ビリアル定理 | virial theorem | 新 |
| 58-3 | ケルビン-ヘルムホルツの時間 | Kelvin–Helmholtz time | 他 |
| 58-4 | 星の中のエネルギー輸送 | Energy Transport inside Stars | 題 |
| 58-4 | 放射輸送 | radiative transfer | 新 |
| 58-4 | 不透明度 | opacity | 新 |
| 58-4 | 対流 | convection | 他 |
| 58-5 | 星のエネルギー源 | The Energy Source of Stars | 題 |
| 58-5 | pp連鎖 | pp chain | 新 |
| 58-5 | CNOサイクル | CNO cycle | 新 |
| 58-6 | 星の進化 | The Evolution of Stars | 題 |
| 58-6 | HR図 | Hertzsprung–Russell (HR) diagram | 新 |
| 58-6 | 主系列 | main sequence | 新 |
| 58-7 | 白色矮星と中性子星 | White Dwarfs and Neutron Stars | 題 |
| 58-7 | 中性子星 | neutron star | 新 |
| 58-8 | ブラックホールと降着 | Black Holes and Accretion | 題 |
| 58-8 | 降着円盤 | accretion disk | 新 |
| 58-8 | エディントン光度 | Eddington luminosity | 新 |
| 58-9 | 膨張する宇宙 | The Expanding Universe | 題 |
| 58-9 | ハッブルの法則 | Hubble's law | 新 |
| 58-9 | 宇宙の年齢 | age of the universe | 新 |
| 58-10 | 宇宙背景放射 | The Cosmic Background Radiation | 題 |
| 58-10 | 宇宙マイクロ波背景放射 | cosmic microwave background | 新 |
| 58-10 | 再結合 | recombination | 新 |
| 58-10 | サハの式 | Saha equation | 新 |
| 58-11 | ビッグバン元素合成 | Big Bang Nucleosynthesis | 題 |
| 58-11 | ビッグバン元素合成 | Big Bang nucleosynthesis | 新 |
| 58-12 | 暗黒物質と暗黒エネルギー | Dark Matter and Dark Energy | 題 |
| 58-12 | 銀河の回転曲線 | rotation curve of a galaxy | 新 |
| 58-12 | 暗黒物質 | dark matter | 新 |
| 58-12 | 暗黒エネルギー | dark energy | 新 |

### 第59巻　流体と連続体 → Fluids and Continuous Media: Writing Flow and Deformation in the Language of Fields

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 59-1 | 連続体の記述と質量保存 | Describing a Continuum and Conservation of Mass | 題 |
| 59-1 | オイラー表示 | Eulerian description | 新 |
| 59-1 | 物質微分 | material derivative | 新 |
| 59-1 | 流体の連続の式 | continuity equation of a fluid | 新 |
| 59-1 | ラグランジュ表示 | Lagrangian description | 他 |
| 59-2 | 応力テンソル | The Stress Tensor | 題 |
| 59-2 | 応力テンソル | stress tensor | 新 |
| 59-2 | 体積力 | body force | 他 |
| 59-2 | 応力ベクトル | stress vector | 他 |
| 59-2 | せん断応力 | shear stress | 他 |
| 59-3 | 完全流体の運動方程式 | The Equation of Motion of a Perfect Fluid | 題 |
| 59-3 | 流体のオイラー方程式 | Euler equation of fluid motion | 新 |
| 59-4 | ベルヌーイの定理 | Bernoulli's Theorem | 題 |
| 59-4 | ベルヌーイの定理 | Bernoulli's theorem | 新 |
| 59-5 | 渦度と循環定理 | Vorticity and the Circulation Theorem | 題 |
| 59-5 | 渦度 | vorticity | 新 |
| 59-5 | ケルビンの循環定理 | Kelvin's circulation theorem | 新 |
| 59-6 | ポテンシャル流 | Potential Flow | 題 |
| 59-6 | ポテンシャル流 | potential flow | 新 |
| 59-6 | 揚力 | lift | 新 |
| 59-6 | 速度ポテンシャル | velocity potential | 他 |
| 59-6 | 抗力 | drag | 他 |
| 59-7 | ナビエ-ストークス方程式 | The Navier–Stokes Equation | 題 |
| 59-7 | 粘性 | viscosity | 新 |
| 59-7 | ナビエ-ストークス方程式 | Navier–Stokes equation | 新 |
| 59-7 | ニュートン流体 | Newtonian fluid | 他 |
| 59-7 | 動粘性率 | kinematic viscosity | 他 |
| 59-7 | すべりなし条件 | no-slip condition | 他 |
| 59-8 | レイノルズ数 | The Reynolds Number | 題 |
| 59-8 | レイノルズ数 | Reynolds number | 新 |
| 59-8 | 相似則 | similarity law | 新 |
| 59-8 | 抗力係数 | drag coefficient | 他 |
| 59-9 | 粘性流の解 | Solutions for Viscous Flow | 題 |
| 59-9 | ポアズイユ流 | Poiseuille flow | 新 |
| 59-9 | ストークスの抵抗法則 | Stokes' drag law | 新 |
| 59-9 | 境界層 | boundary layer | 新 |
| 59-10 | 乱流 | Turbulence | 題 |
| 59-10 | 乱流 | turbulence | 新 |
| 59-10 | コルモゴロフの法則 | Kolmogorov's law | 新 |
| 59-10 | 層流 | laminar flow | 他 |
| 59-11 | 弾性体 | Elastic Bodies | 題 |
| 59-11 | ひずみテンソル | strain tensor | 新 |
| 59-11 | 連続体のフックの法則 | Hooke's law for a continuum | 新 |
| 59-11 | 弾性定数 | elastic constant | 新 |
| 59-12 | 音波 | Sound Waves | 題 |
| 59-12 | 音波 | sound wave | 新 |

### 第60巻　プラズマ物理 → Plasma Physics: Reading an Ionized Gas with Electromagnetism, Statistics, and Fluids

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 60-1 | デバイ遮蔽 | Debye Shielding | 題 |
| 60-1 | プラズマ | plasma | 新 |
| 60-1 | デバイ遮蔽 | Debye shielding | 新 |
| 60-1 | デバイの長さ | Debye length | 他 |
| 60-1 | デバイ球 | Debye sphere | 他 |
| 60-2 | プラズマ振動 | Plasma Oscillations | 題 |
| 60-2 | プラズマ角振動数 | plasma angular frequency | 新 |
| 60-2 | プラズマ振動 | plasma oscillation | 他 |
| 60-3 | プラズマ中の電磁波 | Electromagnetic Waves in a Plasma | 題 |
| 60-3 | プラズマ中の電磁波の分散 | dispersion of electromagnetic waves in a plasma | 新 |
| 60-4 | 荷電粒子のドリフト | The Drift of Charged Particles | 題 |
| 60-4 | E×Bドリフト | E×B drift | 新 |
| 60-4 | 磁気ミラー | magnetic mirror | 新 |
| 60-4 | ピッチ角 | pitch angle | 他 |
| 60-4 | ロスコーン | loss cone | 他 |
| 60-4 | ミラー比 | mirror ratio | 他 |
| 60-5 | 磁気流体力学とアルヴェン波 | Magnetohydrodynamics and Alfvén Waves | 題 |
| 60-5 | 磁気流体力学 | magnetohydrodynamics (MHD) | 新 |
| 60-5 | 磁気圧 | magnetic pressure | 新 |
| 60-5 | 磁束の凍結 | frozen-in flux | 新 |
| 60-5 | アルヴェン波 | Alfvén wave | 新 |
| 60-5 | 磁気レイノルズ数 | magnetic Reynolds number | 他 |
| 60-6 | ブラソフ方程式 | The Vlasov Equation | 題 |
| 60-6 | ブラソフ方程式 | Vlasov equation | 新 |
| 60-7 | ランダウ減衰 | Landau Damping | 題 |
| 60-7 | ランダウ減衰 | Landau damping | 新 |
| 60-7 | 主値積分 | principal value integral | 新 |
| 60-7 | ランダウの積分路 | Landau contour | 新 |
| 60-7 | 解析接続 | analytic continuation | 新 |

### 第61巻　非線形力学とカオス → Nonlinear Dynamics and Chaos: Reading Bifurcations and Chaos with the Geometry of Phase Space

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 61-1 | 力学系 | Dynamical Systems | 題 |
| 61-1 | 力学系 | dynamical system | 新 |
| 61-1 | 固定点 | fixed point | 新 |
| 61-1 | 自励系 | autonomous system | 他 |
| 61-2 | 固定点の分類 | Classification of Fixed Points | 題 |
| 61-2 | 固定点の分類 | classification of fixed points | 新 |
| 61-2 | 鞍点 | saddle point | 他 |
| 61-2 | 結節点 | node | 他 |
| 61-2 | 渦状点 | spiral point | 他 |
| 61-2 | 渦心点 | center | 他 |
| 61-3 | リミットサイクル | Limit Cycles | 題 |
| 61-3 | リミットサイクル | limit cycle | 新 |
| 61-4 | 分岐 | Bifurcations | 題 |
| 61-4 | 分岐 | bifurcation | 新 |
| 61-4 | 3つ又のフォーク分岐 | pitchfork bifurcation | 他 |
| 61-5 | 写像とロジスティック写像 | Maps and the Logistic Map | 題 |
| 61-5 | ポアンカレ断面 | Poincaré section | 新 |
| 61-5 | ロジスティック写像 | logistic map | 新 |
| 61-5 | 周期倍分岐 | period-doubling bifurcation | 新 |
| 61-5 | ファイゲンバウム定数 | Feigenbaum constant | 他 |
| 61-6 | カオス | Chaos | 題 |
| 61-6 | カオス | chaos | 新 |
| 61-6 | リアプノフ指数 | Lyapunov exponent | 新 |
| 61-7 | ストレンジアトラクタ | Strange Attractors | 題 |
| 61-7 | ストレンジアトラクタ | strange attractor | 新 |
| 61-7 | フラクタル次元 | fractal dimension | 新 |
| 61-8 | ハミルトン系のカオス | Chaos in Hamiltonian Systems | 題 |
| 61-8 | 可積分系 | integrable system | 新 |
| 61-8 | KAM定理 | KAM theorem | 新 |

### 第62巻　量子情報 → Quantum Information: Building Computation and Communication from Qubits

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 62-1 | 量子ビット | Qubits | 題 |
| 62-1 | 量子ビット | qubit | 新 |
| 62-1 | ブロッホ球 | Bloch sphere | 新 |
| 62-1 | 計算の基底 | computational basis | 他 |
| 62-1 | 確率振幅 | probability amplitude | 他 |
| 62-1 | ブロッホベクトル | Bloch vector | 他 |
| 62-2 | 量子ゲート | Quantum Gates | 題 |
| 62-2 | 量子ゲート | quantum gate | 新 |
| 62-2 | 量子回路 | quantum circuit | 他 |
| 62-2 | アダマールゲート | Hadamard gate | 他 |
| 62-3 | もつれと2量子ビット | Entanglement and Two Qubits | 題 |
| 62-3 | CNOTゲート | controlled-NOT (CNOT) gate | 新 |
| 62-3 | ベル状態 | Bell state | 新 |
| 62-3 | 超高密度符号化 | superdense coding | 他 |
| 62-4 | 密度行列 | The Density Matrix | 題 |
| 62-4 | 密度行列 | density matrix | 新 |
| 62-4 | 混合状態 | mixed state | 新 |
| 62-4 | 純粋状態 | pure state | 他 |
| 62-5 | 部分系の状態とエントロピー | The State of a Subsystem and Entropy | 題 |
| 62-5 | 部分トレース | partial trace | 新 |
| 62-5 | 縮約密度行列 | reduced density matrix | 新 |
| 62-5 | フォン・ノイマン・エントロピー | von Neumann entropy | 新 |
| 62-6 | 量子テレポーテーション | Quantum Teleportation | 題 |
| 62-6 | 量子テレポーテーション | quantum teleportation | 新 |
| 62-7 | 複製不可能定理と量子鍵配送 | The No-Cloning Theorem and Quantum Key Distribution | 題 |
| 62-7 | 複製不可能定理 | no-cloning theorem | 新 |
| 62-7 | 量子鍵配送 | quantum key distribution | 新 |
| 62-7 | BB84 | BB84 protocol | 新 |
| 62-7 | CHSH不等式 | CHSH inequality | 新 |
| 62-8 | 量子アルゴリズム | Quantum Algorithms | 題 |
| 62-8 | 量子アルゴリズム | quantum algorithm | 新 |
| 62-8 | グローバーのアルゴリズム | Grover's algorithm | 新 |
| 62-8 | オラクル | oracle | 新 |
| 62-8 | 位相のキックバック | phase kickback | 新 |
| 62-8 | ドイチュの問題 | Deutsch's problem | 新 |
| 62-9 | 量子フーリエ変換 | The Quantum Fourier Transform | 題 |
| 62-9 | 量子フーリエ変換 | quantum Fourier transform | 新 |
| 62-9 | ショアのアルゴリズム | Shor's algorithm | 新 |
| 62-10 | デコヒーレンス | Decoherence | 題 |
| 62-10 | デコヒーレンス | decoherence | 新 |
| 62-10 | 位相緩和時間 | dephasing time | 他 |
| 62-10 | エネルギー緩和時間 | energy relaxation time | 他 |
| 62-11 | 量子誤り訂正 | Quantum Error Correction | 題 |
| 62-11 | 量子誤り訂正 | quantum error correction | 新 |

### 第63巻　実験と誤差、計算物理 → Experiments, Errors, and Computational Physics: Estimating the Uncertainty of Data and Solving Equations on a Computer

| 節 | 日本語 | English | 種類 |
|---|---|---|---|
| 63-1 | 測定と不確かさ | Measurement and Uncertainty | 題 |
| 63-1 | 系統誤差 | systematic error | 新 |
| 63-1 | 偶然誤差 | random error | 新 |
| 63-1 | 不確かさ | uncertainty | 新 |
| 63-2 | 不確かさの合成 | Combining Uncertainties | 題 |
| 63-2 | タイプAとタイプBの評価 | Type A and Type B evaluation | 新 |
| 63-2 | 合成標準不確かさ | combined standard uncertainty | 新 |
| 63-2 | 拡張不確かさ | expanded uncertainty | 新 |
| 63-3 | 実験の記録と図 | Recording Experiments and Making Graphs | 題 |
| 63-3 | 有効数字の扱い | handling of significant figures | 新 |
| 63-3 | グラフの作法 | good practice for graphs | 新 |
| 63-4 | データの当てはめ | Fitting Data | 題 |
| 63-4 | 重みつき最小二乗法 | weighted least-squares method | 新 |
| 63-4 | 最尤法 | maximum likelihood method | 新 |
| 63-4 | カイ2乗 | chi-squared | 新 |
| 63-5 | 数値計算の基本 | Basics of Numerical Calculation | 題 |
| 63-5 | 浮動小数点 | floating point | 新 |
| 63-5 | 丸め誤差 | rounding error | 新 |
| 63-5 | 計算機イプシロン | machine epsilon | 他 |
| 63-5 | 桁落ち | cancellation | 他 |
| 63-5 | 打ち切り誤差 | truncation error | 他 |
| 63-6 | 数値微分と数値積分 | Numerical Differentiation and Integration | 題 |
| 63-6 | 台形則 | trapezoidal rule | 新 |
| 63-6 | シンプソン則 | Simpson's rule | 新 |
| 63-7 | 常微分方程式の数値解法 | Numerical Methods for Ordinary Differential Equations | 題 |
| 63-7 | オイラー法 | Euler method | 新 |
| 63-7 | ルンゲ-クッタ法 | Runge–Kutta method | 新 |
| 63-7 | シンプレクティック積分 | symplectic integration | 新 |
| 63-7 | 速度ベルレ法 | velocity Verlet method | 他 |
| 63-8 | 偏微分方程式の数値解法 | Numerical Methods for Partial Differential Equations | 題 |
| 63-8 | 差分法 | finite-difference method | 新 |
| 63-8 | 数値安定性 | numerical stability | 新 |
| 63-8 | 増幅率 | amplification factor | 他 |
| 63-9 | 固有値の数値計算 | Numerical Computation of Eigenvalues | 題 |
| 63-9 | 数値固有値計算 | numerical eigenvalue computation | 新 |
| 63-10 | モンテカルロ積分 | Monte Carlo Integration | 題 |
| 63-10 | モンテカルロ法 | Monte Carlo method | 新 |
| 63-10 | 重点サンプリング | importance sampling | 他 |
| 63-10 | 累積分布 | cumulative distribution | 他 |
| 63-10 | 擬似乱数 | pseudorandom number | 他 |
| 63-11 | メトロポリス法 | The Metropolis Method | 題 |
| 63-11 | マルコフ連鎖 | Markov chain | 新 |
| 63-11 | 詳細つり合い | detailed balance | 新 |
| 63-11 | メトロポリス法 | Metropolis method | 新 |
| 63-12 | 高速フーリエ変換 | The Fast Fourier Transform | 題 |
| 63-12 | 高速フーリエ変換 | fast Fourier transform (FFT) | 新 |
| 63-12 | エイリアシング | aliasing | 他 |
| 63-12 | ナイキスト振動数 | Nyquist frequency | 他 |
