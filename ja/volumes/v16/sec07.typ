#import "/template/physics.typ": *

#opener(no: 7, title: [ベクトル解析の公式], subtitle: [勾配・発散・回転を組み合わせ、場を源から組み立てる])

#goals(time: [80〜100分],
  [積の微分の公式 $op("div") (f bold(E))$、$op("rot") (f bold(E))$、$op("div") (bold(E) times bold(F))$ を成分で導き、使える],
  [$op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ を成分で示し、ベクトル場のラプラシアンの意味を説明できる],
  [#strong[ヘルムホルツの定理]：遠くで十分速く0になる場が、発散（湧き出し）と回転（渦）から組み立てられることを、$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ を使って示せる],
)

#prereq[第1〜6節、第1巻第3節（積の微分）、第4巻第3節（外積、ベクトル三重積）、第6巻第1・2節（球殻の定理）、第10巻第8節（デルタ関数）、第15巻第3・4・7・8節（発散、ガウスの定理、3次元のデルタ関数、$1 \/ r$ のラプラシアン）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

電磁気学の計算では、「関数 $times$ ベクトル場」の発散や、「回転の回転」がくり返し出てきます。たとえば、電磁気の波を調べるときには、場の回転の、そのまた回転をとります。

そのたびに成分を書き下すのは大変なので、よく使う組み合わせを、公式としてまとめておきます。

この節の後半では、これまでの道具をまとめて使い、大切な定理を示します。場の発散（湧き出し）と回転（渦）が、すべての場所でわかっていれば、場そのものを組み立てられる、という#strong[ヘルムホルツの定理]です。

電荷から電場を、電流から磁場を求める電磁気学の筋道は、この定理の具体例です。

#recall(src: [第1巻第3節、第4巻第3節、第6巻第1・2節、第10巻第8節、第15巻第7・8節])[
  - 積の微分（第1巻第3節）：$(f g)' = f' g + f g'$ です。偏微分でも同じです。
  - ベクトル三重積（第4巻第3節）：$bold(a) times (bold(b) times bold(c)) = bold(b) (bold(a) dot bold(c)) - bold(c) (bold(a) dot bold(b))$ です。
  - 球殻の定理（第6巻第1・2節）：一様な球殻の外では、万有引力とそのポテンシャルは、全質量が中心に集まったときと同じです。球殻の内側では、ポテンシャルは一定で、中心での値に等しくなります。
  - デルタ関数（第10巻第8節、第15巻第7節）：$integral f(x) delta(x - a) dif x = f(a)$ です。3次元のデルタ関数は $delta^3 (bold(r)) = delta(x) delta(y) delta(z)$ で、1次元の式を3回使うと $integral f(bold(r)') delta^3 (bold(r) - bold(r)') dif V' = f(bold(r))$ です。
  - $1 \/ r$ のラプラシアン（第15巻第8節）：原点も含めて $nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ です。
]

#part[積の微分の公式]

#step(1, [関数をかけた場の発散と回転])[
  関数 $f$ とベクトル場 $bold(E)$ の積 $f bold(E)$ の発散は、各成分に積の微分を使って
  $ (partial (f E_x)) / (partial x) = f (partial E_x) / (partial x) + (partial f) / (partial x) E_x $
  などを足し合わせると、$op("div") (f bold(E)) = f op("div") bold(E) + nabla f dot bold(E)$ です。回転の $z$ 成分は
  $ (partial (f E_y)) / (partial x) - (partial (f E_x)) / (partial y) = f ((partial E_y) / (partial x) - (partial E_x) / (partial y)) + ((partial f) / (partial x) E_y - (partial f) / (partial y) E_x) $
  で、2つめの括弧は外積 $nabla f times bold(E)$ の $z$ 成分です。ほかの成分も同じなので
  $ op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E) $
  です。
]

#step(2, [外積の発散])[
  $bold(E) times bold(F)$ の発散を成分で書き、$bold(E)$ の偏微分を含む項と、$bold(F)$ の偏微分を含む項に分けます。$bold(E)$ の偏微分を含む項は
  $ F_z ((partial E_y) / (partial x) - (partial E_x) / (partial y)) + F_x ((partial E_z) / (partial y) - (partial E_y) / (partial z)) + F_y ((partial E_x) / (partial z) - (partial E_z) / (partial x)) = bold(F) dot op("rot") bold(E) $
  です。$bold(F)$ の偏微分を含む項は、同じように $-bold(E) dot op("rot") bold(F)$ になります（外積は入れかえると符号が変わるので）。したがって
  $ op("div") (bold(E) times bold(F)) = bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F) $
  です。この式は、電磁場のエネルギーの流れを調べるときに使います。
]

#part[回転の回転]

#step(3, [成分で計算する])[
  $op("rot") (op("rot") bold(E))$ の $x$ 成分は
  $ (partial) / (partial y) ((partial E_y) / (partial x) - (partial E_x) / (partial y)) - (partial) / (partial z) ((partial E_x) / (partial z) - (partial E_z) / (partial x)) $
  です。$partial^2 E_x \/ partial x^2$ を足して引くと、偏微分の順序を入れかえて
  $ (partial) / (partial x) ((partial E_x) / (partial x) + (partial E_y) / (partial y) + (partial E_z) / (partial z)) - ((partial^2 E_x) / (partial x^2) + (partial^2 E_x) / (partial y^2) + (partial^2 E_x) / (partial z^2)) $
  とまとめられます。1つめは $op("div") bold(E)$ の $x$ での偏微分、2つめは $E_x$ のラプラシアンです。ほかの成分も同じなので
  $ op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) $
  です。ここで $nabla^2 bold(E)$ は、直交座標の成分ごとのラプラシアン $\(nabla^2 E_x, nabla^2 E_y, nabla^2 E_z\)$ です。球座標の成分 $E_r$ などのラプラシアンを並べても、$nabla^2 bold(E)$ にはなりません。

  たとえば $bold(E) = hat(bold(r))$ では、$E_r = 1$ のラプラシアンは0ですが、$nabla^2 hat(bold(r)) = -2 hat(bold(r)) \/ r^2$ です（単位ベクトルの向きが場所で変わるため）。
]

ベクトル三重積の公式 $bold(a) times (bold(b) times bold(c)) = bold(b)(bold(a) dot bold(c)) - bold(c)(bold(a) dot bold(b))$ で、$bold(a) = bold(b) = nabla$、$bold(c) = bold(E)$ とおいた形と覚えられます。ただし、$nabla$ は $bold(E)$ を微分するものなので、いつも $bold(E)$ の左に置きます。

#theorem(title: [定理　ベクトル解析の公式])[
  なめらかな関数 $f$、$g$ と、なめらかなベクトル場 $bold(E)$、$bold(F)$ について
  $ nabla (f g) = f nabla g + g nabla f, quad op("div") (f bold(E)) = f op("div") bold(E) + nabla f dot bold(E), quad op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E) $
  $ op("div") (bold(E) times bold(F)) = bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F), quad op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) $
  $ op("rot") (nabla f) = bold(0), quad op("div") (op("rot") bold(E)) = 0 $
  が成り立ちます（最後の2つは第4節）。
]

#readeq[
  - #strong[意味]：積の微分の公式は、「片方を止めて、もう片方を微分したもの」の和です。外積や内積の形は、どちらを微分するかで決まります。
  - #strong[符号]：$op("div") (bold(E) times bold(F))$ の2つめの項の負の符号は、$bold(E) times bold(F) = -bold(F) times bold(E)$ から来ます。
  - #strong[単位]：どの項も、もとの量の単位を m で割ったもの（2回微分なら m² で割ったもの）で、両辺がそろいます。
  - #strong[確かめ]：$f$ が定数なら、$nabla f = bold(0)$ なので、発散の公式は $f op("div") bold(E)$ に戻ります。$bold(E) = nabla g$ なら、回転の回転は0で、右辺も $nabla \(nabla^2 g\) - nabla^2 \(nabla g\) = bold(0)$ です。
]

#part[ヘルムホルツの定理]

#step(4, [場を、ラプラシアンの形に書く])[
  ステップ3の公式が使えるように、遠くで十分速く0になるなめらかな場 $bold(E)$ を、$bold(E) = -nabla^2 bold(Z)$ の形に書きます。ここでは遠くで、場の大きさは $C\/r^2$ 以下、各成分の1階偏微分の大きさは $D\/r^3$ 以下とします（$C,D$ は正の定数）。これは十分な条件の1つです。

  まず、観測点 $bold(r)$ を含む、原点を中心とする半径 $R$ の球の中だけで、成分ごとに
  $ bold(Z)(bold(r)) = 1 / (4 pi) integral (bold(E)(bold(r)')) / (|bold(r) - bold(r)'|) dif V' $
  を作ります。$bold(Z)$ 自体は $R$ を大きくすると発散することがあります。$R$ を固定したまま微分し、ステップ6で $phi$ と $bold(A)$ に書き直してから $R$ を限りなく大きくします。

  

  $bold(r)$ について $nabla^2$ をとると、$1 \/ abs(bold(r) - bold(r)')$ は $1 \/ r$ を $bold(r)'$ だけずらしたものなので、$nabla^2 (1 \/ abs(bold(r) - bold(r)')) = -4 pi delta^3 (bold(r) - bold(r)')$ です。積分記号の中で微分して
  $ nabla^2 bold(Z) = 1 / (4 pi) integral bold(E)(bold(r)') (-4 pi delta^3 (bold(r) - bold(r)')) dif V' = -bold(E)(bold(r)) $
  です。
]

#step(5, [回転の回転の公式で、2つに分ける])[
  ステップ3の公式を $bold(Z)$ に使うと、$-nabla^2 bold(Z) = op("rot") (op("rot") bold(Z)) - nabla (op("div") bold(Z))$ なので
  $ bold(E) = -nabla phi + op("rot") bold(A), quad phi = op("div") bold(Z), quad bold(A) = op("rot") bold(Z) $
  と書けます。1つめは渦なしの場（第4節ステップ1）、2つめは湧き出しなしの場（第4節ステップ2）です。
]

#step(6, [$phi$ と $bold(A)$ を、発散と回転で書く])[
  $bold(E)(bold(r)')$ は $bold(r)$ によらないので、$op("div") bold(Z)$ を積分記号の中で計算すると、微分されるのは $1 \/ abs(bold(r) - bold(r)')$ だけです。これは差 $bold(r) - bold(r)'$ で決まるので、$bold(r)$ で微分しても $bold(r)'$ で微分しても、符号が違うだけです（$nabla'$ などは $bold(r)'$ での微分）。
  $ phi = op("div") bold(Z) & = -1 / (4 pi) integral bold(E)(bold(r)') dot nabla' 1 / (|bold(r) - bold(r)'|) dif V' \
  & = -1 / (4 pi) integral op("div")' (bold(E) / (|bold(r) - bold(r)'|)) dif V' + 1 / (4 pi) integral (op("div")' bold(E)) / (|bold(r) - bold(r)'|) dif V' $
  2行めでは、ステップ1の発散の公式を、$f = 1 \/ abs(bold(r) - bold(r)')$ として $bold(r)'$ について使い、$bold(E) dot nabla' f = op("div")' (f bold(E)) - f op("div")' bold(E)$ と置きかえました。1つめの積分にガウスの定理を使う前に、分母が0になる点のまわりを半径 $epsilon$ の球でくり抜きます。内側の面では場は有限で、$1\/epsilon$ に面積 $4pi epsilon^2$ をかけるので、$epsilon$ を0に近づけるとこの面積分は0に近づきます。

  次は外側の面です。

  この面を半径 $R$ の球面にとると、$bold(E)$ は $1 \/ R^2$ 程度か、それより小さいので、面積分は $\(1 \/ R^2\) \(1 \/ R\) \(4 pi R^2\)$、つまり $1 \/ R$ 程度か、それより小さく、$R$ を大きくすると0に近づきます。観測点 $bold(r)$ で微分すると、距離の逆数が逆2乗に変わるので、外側の面での積分の大きさは $1\/R^2$ 程度以下になり、0に近づきます。$bold(A)$ でも同じです。

  2つめの積分では、遠い球殻での積分値の絶対値は、定数を除いて $1\/r'^3$ と $1\/r'$ と $r'^2 dif r'$ の積以下です。$integral_1^infinity dif r' \/ r'^2$ は収束します。観測点でさらに微分しても、遠くでは分母の距離の逆数が逆2乗に変わるので収束します。したがって
  $ phi(bold(r)) = 1 / (4 pi) integral (op("div")' bold(E)(bold(r)')) / (|bold(r) - bold(r)'|) dif V' $
  です。$bold(A)$ も、ステップ1の回転の公式を同じように使って（回転の体積積分も、どんな場 $bold(G)$ でも $(op("rot") bold(G))_x = op("div") \(0, G_z, -G_y\)$ のように、成分ごとに発散の形に書けるので、遠くの面の積分になって消えます）、$op("div")'$ を $op("rot")'$ に置きかえた形になります（確認問題7.4）。
]

#theorem(title: [定理　ヘルムホルツの定理（Helmholtz#"'"s theorem）])[
  全空間でなめらかで、遠くでステップ4の条件を満たす場 $bold(E)$ は
  $ bold(E) = -nabla phi + op("rot") bold(A), quad phi(bold(r)) = 1 / (4 pi) integral (op("div")' bold(E)(bold(r)')) / (|bold(r) - bold(r)'|) dif V', quad bold(A)(bold(r)) = 1 / (4 pi) integral (op("rot")' bold(E)(bold(r)')) / (|bold(r) - bold(r)'|) dif V' $
  と、渦なしの部分と湧き出しなしの部分に分けて書けます。場の発散と回転がすべての場所でわかれば、場を組み立てられます。
]

#example("read-13",title: [一様に湧き出す球])[
  遠くで十分速く0になり、半径 $a$ の球の中で $op("div") bold(E) = c$（一定）、球の外で $op("div") bold(E) = 0$、球の内外で $op("rot") bold(E) = bold(0)$ とします。場は球面をまたいで連続とします。発散は球面で跳びますが、内外に分けると球面の積分は法線が逆で打ち消し合います。ヘルムホルツの定理の式を使うと、$bold(E) = -nabla phi$ で
  $ phi(bold(r)) = c / (4 pi) integral_("球") (dif V') / (|bold(r) - bold(r)'|) $
  です。この積分は、密度 $c$ の一様な球がつくる重力のポテンシャルと同じ形です。球の外（$r >= a$）では、球殻の定理から、全体が中心に集まったときと同じで、積分は（球の体積）$\/ r = 4 pi a^3 \/ (3 r)$ です。したがって
  $ phi = (c a^3) / (3 r), quad bold(E) = -nabla phi = (c a^3) / (3 r^2) hat(bold(r)) $
  です。ガウスの定理からも確かめられます。半径 $r$ の球面の流束 $4 pi r^2 E_r$ が、中の湧き出しの総量 $c times 4 pi a^3 \/ 3$ に等しいからです。

  
]

#misread[
  「発散と回転を決めれば、どんな場合でも場はただ1つに決まる」は誤りです。定理は、空間全体で考えた、遠くで十分速く0になる場についてのものです。

  一様な場は、発散も回転も0なのに0ではありません。遠くで0にならないからです。限られた領域の中だけで考えるときは、発散と回転のほかに、境界での条件が要ります。
]

#stuck[
  #qa(
    [ステップ4で、$nabla^2$ を積分記号の中に入れてよいのはなぜですか。$1 \/ abs(bold(r) - bold(r)')$ は、$bold(r)' = bold(r)$ で無限大になります。],
    [そこは本当は注意が要るところです。$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ という式そのものが、原点の無限大の扱いをデルタ関数にまとめたもので、第15巻第7・8節で、原点を囲む小さな球面の流束から導きました。ステップ4は、その結果を、$bold(E)(bold(r)')$ をかけた積分の中で使っています。$bold(E)$ がなめらかなら、この使い方が正しいことを、点 $bold(r)' = bold(r)$ のまわりの小さな球を除いて計算し、球を縮める方法で確かめられます。],
  )
]

#summary[積の微分の公式と $op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ を成分で示しました。\ 遠くで十分速く0になる場は、発散と回転から $-nabla phi + op("rot") bold(A)$ と組み立てられます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$f = x^2 + y^2 + z^2$、$bold(E) = (-y, x, 0)$ のとき、$op("rot") (f bold(E))$ を、公式と、$f bold(E)$ を直接微分する方法の両方で求め、一致することを確かめなさい。],
    [(2)　$bold(E) = (y, z, x)$、$bold(F) = (x, 0, 0)$ のとき、$op("div") (bold(E) times bold(F))$ を、公式と直接の計算の両方で求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = \(0, 0, x^2 + y^2\)$ について、$op("rot") (op("rot") bold(E))$ を直接計算し、$nabla (op("div") bold(E)) - nabla^2 bold(E)$ と一致することを確かめなさい。],
    [(2)　ある領域で $op("div") bold(E) = 0$ かつ $op("rot") bold(E) = bold(0)$ なら、その領域で $bold(E)$ の直交座標の各成分のラプラシアンが0になることを示しなさい。],
  )
]

#exercise("s7.3", [7.3])[
  原点を中心とする半径 $a>0$ の球から一様に湧き出す場です。$c$ を定数として、$phi=(c \/ (4 pi)) integral_("球") dif V' \/ abs(bold(r)-bold(r)')$、$bold(E)=-nabla phi$ とし、球の外では $phi=c a^3 \/ (3r)$ です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　球を、中心からの距離 $r'$ の薄い球殻に分けます。球殻の定理を使って、$r < a$ で $integral_("球") dif V' \/ abs(bold(r) - bold(r)') = 2 pi a^2 - (2 pi \/ 3) r^2$ を示しなさい。],
    [(2)　$r < a$ での $phi$ と $bold(E)$ を求め、$op("div") bold(E) = c$ を確かめなさい。],
    [(3)　$r = a$ で、内側と外側の $bold(E)$ が一致することを確かめなさい。],
  )
]

#exercise("s7.4", [7.4])[
  遠くで大きさが $C/r^2$ 以下、各成分の1階偏微分の大きさが $D/r^3$ 以下のなめらかな場 $bold(E)$ を考えます（$C,D>0$）。$f=1/abs(bold(r)-bold(r)')$ とし、原点を中心とする半径 $R>abs(bold(r))$ の球内で
  $ bold(Z)_R=1/(4 pi) integral f bold(E)(bold(r)') dif V', quad bold(A)_R=op("rot") bold(Z)_R $
  とします。$R$ を限りなく大きくすると $bold(A)_R$ が全空間の積分 $1/(4 pi) integral f op("rot")' bold(E)(bold(r)') dif V'$ に近づくことを示しなさい。プライムは積分変数 $bold(r)'$ についての微分です。外側の球面の面積分と、残る体積積分の収束も確かめてください。
]

#deepdive[
  場が発散と回転でただ1つに決まること（一意性）は、境界での条件が要る場合も含めて、第17巻第9節「ポアソン方程式」で示します。

  静電場では、$op("div") bold(E) = rho \/ epsilon_0$、$op("rot") bold(E) = bold(0)$ なので、ヘルムホルツの定理の $phi$ は、電荷密度 $rho$ から作るクーロンのポテンシャルそのものです（第17巻）。

  静磁場では、$op("div") bold(B) = 0$、$op("rot") bold(B) = mu_0 bold(J)$（$bold(J)$ は電流密度）なので、$bold(A)$ が電流から作るベクトルポテンシャルになり、その回転はビオ-サバールの法則の形です。

  第19巻第9節「ベクトルポテンシャル」では、逆に、ビオ-サバールの法則からこの $bold(A)$ を作ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([積の微分の公式を成分で導き、使える], [ステップ1・2、ベクトル解析の公式、式を読む、確認問題7.1]),
  ([回転の回転の公式を成分で示し、ベクトル場のラプラシアンを説明できる], [ステップ3、ベクトル三重積との対応、確認問題7.2]),
  ([ヘルムホルツの定理を、$nabla^2 (1 \/ r) = -4 pi delta^3$ から示せる], [ステップ4〜6、定理、#study-ref("read-13")[解説例「一様に湧き出す球」]、よくある誤解、手が止まりやすいところ、確認問題7.3・7.4]),
)

#nextsec([第17巻　静電場Ⅰ])[
  この巻で、ベクトル場を微分し、積分する道具がそろいました。第17巻からは、これを電場に使います。

  電荷がつくる電場の発散と回転を、クーロンの法則から求め、ガウスの法則と静電ポテンシャルにまとめます。
]
]
