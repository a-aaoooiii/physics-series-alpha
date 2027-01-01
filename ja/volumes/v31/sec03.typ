#import "/template/physics.typ": *
#import "/template/figs.typ": *

#opener(no: 3, title: [電磁場テンソル], subtitle: [電場と磁場は、4行4列の1つの反対称テンソルの成分])

#goals(time: [60〜80分],
  [4元ポテンシャルから、ゲージ変換で変わらない反対称の組み合わせとして#strong[電磁場テンソル] $F^(mu nu) = partial^mu A^nu - partial^nu A^mu$を作れる],
  [$F^(mu nu)$の16個の成分を計算し、電場$bold(E) \/ c$と磁場$bold(B)$がその成分であることを示せる],
  [荷電粒子が受ける力を$K^mu = q F^(mu nu) U_nu$と書き、ローレンツ力と同じであることを確かめられる],
)

#prereq[第1・2節（4元勾配、4元ポテンシャル、ゲージ変換）、第30巻第1・2・5節（4元テンソル、添字の上げ下げ、4元速度、4元力）、第21巻第6節（ポテンシャルと場）、第19巻第2節（ローレンツ力）]

#part[なぜこれが必要？]

第2節で作った4元ポテンシャル$A^mu$のどの成分を微分すれば、電場と磁場を取り出せるでしょうか。

4通りの微分と4成分の組み合わせは16通りです。ところが電場と磁場の成分は合わせて6個です。

2つの添字を入れ替えた式を引くと、独立な成分はちょうど6個になります。ゲージ変換で加わる項も、この引き算で消えます。

#recall(src: [第1・2節、第30巻第1・2・5節、第21巻第6節、第19巻第2節])[
  - 4元勾配と4元ポテンシャル（第1・2節）：$partial^mu = (-(1 \/ c) partial \/ partial t, nabla)$、$A^mu = (phi \/ c, bold(A))$です。ゲージ変換は$A^mu -> A^mu + partial^mu chi$です。
  - 4元テンソル（第30巻第1節）：$T'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma T^(rho sigma)$と変わる量です。2つの#box[4元ベクトル]の成分の積は4元テンソルです。添字は$eta$で上げ下げします。
  - 4元速度と4元力（第30巻第2・5節）：$U^mu = gamma_u (c, bold(u))$で、$U_mu = gamma_u (-c, bold(u))$です。力$bold(F)$を受ける物体の4元力は$K^mu = gamma_u (bold(F) dot bold(u) \/ c, bold(F))$です。
  - ポテンシャルと場（第21巻第6節）：$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$です。$op("rot") bold(A)$の$z$成分は$partial A_y \/ partial x - partial A_x \/ partial y$です。
  - ローレンツ力（第19巻第2節）：電荷$q$が受ける力は$bold(F) = q (bold(E) + bold(u) times bold(B))$です。
]

#part[ゲージ変換で変わらない組み合わせ]

#step(1, [反対称にする])[
  4元勾配と4元ポテンシャルの積$partial^mu A^nu$は、4元テンソルです。しかし、ゲージ変換で$partial^mu A^nu -> partial^mu A^nu + partial^mu partial^nu chi$と変わってしまいます。

  足される$partial^mu partial^nu chi$は、$mu$と$nu$を入れかえても同じ（対称）です。そこで、添字を入れかえたものを引いた
  $ F^(mu nu) = partial^mu A^nu - partial^nu A^mu $
  を作ると、$partial^mu partial^nu chi - partial^nu partial^mu chi = 0$なので、ゲージ変換で変わりません。電場と磁場もゲージ変換で変わらない量なので、$F^(mu nu)$に入っていると期待できます。

  $F^(mu nu) = -F^(nu mu)$（反対称）で、対角の成分は0です。
]

#step(2, [成分を計算する])[
  時間と空間の成分は、$partial^0 = -(1 \/ c) partial \/ partial t$、$A^0 = phi \/ c$を使って
  $ F^(0 i) = partial^0 A^i - partial^i A^0 = -1 / c (partial A_i) / (partial t) - 1 / c (partial phi) / (partial x^i) = E_i / c $
  です。空間どうしの成分は、たとえば
  $ F^(1 2) = (partial A_y) / (partial x) - (partial A_x) / (partial y) = B_z, quad F^(2 3) = B_x, quad F^(3 1) = B_y $
  です。対角成分は0です。対角線を挟んで向かい合う成分は、符号だけが逆になります。
]

#definition(title: [定義　電磁場テンソル])[
  4元ポテンシャルから作った反対称な4元テンソル（行が$mu$、列が$nu$）
  $ F^(mu nu) = partial^mu A^nu - partial^nu A^mu = mat(0, E_x \/ c, E_y \/ c, E_z \/ c; -E_x \/ c, 0, B_z, -B_y; -E_y \/ c, -B_z, 0, B_x; -E_z \/ c, B_y, -B_x, 0) $
  を、#strong[電磁場テンソル]（electromagnetic field tensor）と呼びます。
]

#readeq[
  - #strong[成分の数]：反対称なので独立な成分は6個で、電場と磁場の3成分ずつです。
  - #strong[単位]：$E \/ c$の単位は#box[(V/m)/(m/s)] = V·s/m² = Tで、磁場と同じです。
  - #strong[下つき添字]：$F_(mu nu) = eta_(mu rho) eta_(nu sigma) F^(rho sigma)$では、時間の添字が1つあるところだけ符号が変わり、$F_(0 i) = -E_i \/ c$、$F_(i j) = F^(i j)$です。
  - #strong[電場と磁場は別々の4元ベクトルではない]：$bold(E)$と$bold(B)$は、1つのテンソルの別々の成分です。そのため、ローレンツ変換で、電場と磁場はまざります（第5節）。
]

#part[ローレンツ力を4元ベクトルで書く]

#step(3, [電磁場テンソルと4元速度を組む])[
  電荷$q$の粒子の4元速度$U_nu = gamma_u (-c, bold(u))$と組んだ$K^mu = q F^(mu nu) U_nu$を計算します。空間成分（たとえば$x$成分）は
  $ q F^(1 nu) U_nu &= q (F^(1 0) U_0 + F^(1 2) U_2 + F^(1 3) U_3) \
  &= q ((-E_x / c)(-gamma_u c) + B_z gamma_u u_y + (-B_y) gamma_u u_z) \
  &= q gamma_u (E_x + u_y B_z - u_z B_y) $
  で、$q gamma_u (bold(E) + bold(u) times bold(B))_x$です。時間成分は、$F^(0 0) = 0$なので
  $ q F^(0 nu) U_nu = q (E_x / c gamma_u u_x + E_y / c gamma_u u_y + E_z / c gamma_u u_z) = (gamma_u (q bold(E) dot bold(u))) / c $
  です。これは、ローレンツ力$bold(F) = q (bold(E) + bold(u) times bold(B))$の4元力$gamma_u (bold(F) dot bold(u) \/ c, bold(F))$と同じです（磁場の力は$bold(u)$と垂直なので、$bold(F) dot bold(u) = q bold(E) dot bold(u)$）。
]

#example("read-4",split:false,title: [速度選別器])[
  $y$の向きの電場$E_y = 1.5 times 10^3$~V/mと、$z$の向きの磁場$B_z = 1.0 times 10^(-5)$~Tがある場所を、電荷$q$の粒子が$x$の向きに速さ$u$で進みます。

  0でない成分は$F^(0 2) = E_y \/ c$と$F^(1 2) = B_z$（と反対称のもの）なので、4元力の$y$成分は
  $ K^2 = q (F^(2 0) U_0 + F^(2 1) U_1) = q gamma_u (E_y - u B_z) $
  です。$u = E_y \/ B_z = 1.5 times 10^8$~m/sの粒子だけは力を受けず、まっすぐ進みます。ほかの速さの粒子は曲げられるので、決まった速さの粒子だけを取り出せます。

  光の速さに近い粒子でも、第19巻第2節の速度選別器と同じ条件です。
]

#stuck[
  #qa(
    [$K^mu = q F^(mu nu) U_nu$で、$U$の添字が下なのはなぜですか。],
    [和の規約では、和をとる添字は上と下に1回ずつです。$F^(mu nu)$の$nu$が上なので、$U$は下つきの$U_nu$と組みます。$U_nu$の時間成分は$-gamma_u c$で、この符号が、$F^(i 0) = -E_i \/ c$の符号と合わさって、電場の力の正しい向きになります。],
  )
  #qa(
    [$F^(0 i)$に$1 \/ c$がつくのはなぜですか。],
    [時間の座標を$c t$にとったからです。$partial^0$と$A^0$に$1 \/ c$が1つずつ入り、$F^(0 i)$は$bold(E) \/ c$になります。こうすると、16個の成分の単位がそろいます。],
  )
]

#misread[
  「電場には時間成分を足して$(E^0, bold(E))$という4元ベクトルを作れる」は誤りです。電場は、電磁場テンソルの$F^(0 i)$という成分で、ローレンツ変換では磁場の成分とまざります。

  $bold(E)$に1つ数を足しても、4元ベクトルの変わり方にはなりません。
]

#summary[電場と磁場は、反対称な電磁場テンソル$F^(mu nu) = partial^mu A^nu - partial^nu A^mu$の成分です。\ ローレンツ力の4元力は$K^mu = q F^(mu nu) U_nu$と書けます。]

#exercise("E3-0", [電場が粒子にする仕事],kind:[例題])[
正の電荷$q$が$+x$向きに$0.60c$で動いています。その点の電磁場テンソルで、上三角の成分のうち0でないのは$F^(0 1)=2b$と$F^(1 2)=b$だけです。

$b>0$として、4元力と、電磁場が粒子にする仕事率を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$F_(mu nu) = eta_(mu rho) eta_(nu sigma) F^(rho sigma)$を行列で書きなさい。],
    [(2)　$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$であることを確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  一様な磁場$B$（$z$の向き）を表す2つの4元ポテンシャル
  $ A^mu = (0, -B y \/ 2, B x \/ 2, 0), quad A'^mu = (0, 0, B x, 0) $
  を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　どちらからも、電磁場テンソルの0でない成分が$F^(1 2) = -F^(2 1) = B$だけであることを確かめなさい。],
    [(2)　$A'^mu = A^mu + partial^mu chi$となる関数$chi$を見つけなさい。],
  )
]

#exercise("s3.3", [3.3])[
  電場は$E_y=1.5 times 10^3$~V/m、磁場は$B_z=1.0 times 10^(-5)$~Tで、ほかの成分は0です。電荷$1.6 times 10^(-19)$~Cの粒子が、$x$の向きに$u = 1.0 times 10^8$~m/sで進むとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　粒子が受ける力の$y$成分を求めなさい。],
    [(2)　4元力の時間成分$K^0$が0であることを、$F^(0 nu) U_nu$から確かめ、その意味を説明しなさい。],
  )
]

#deepdive[
  電磁場テンソルは、ローレンツ変換だけでなく、もっと一般の座標の取りかえでも、反対称な2階のテンソルとして変わります。

  この見方は、第47巻第1節「テンソル」で広げます。また、量子力学では、電場も磁場もない場所を通る粒子に、ポテンシャル$A^mu$が干渉縞の位置に影響することがあります（アハラノフ-ボーム効果。第41巻第9節「磁場中の荷電粒子」で触れます）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ゲージ変換で変わらない反対称の組み合わせとして$F^(mu nu)$を作れる], [ステップ1、確認問題3.2、第2節の確認問題2.1]),
  ([$F^(mu nu)$の成分を計算し、電場と磁場がその成分であることを示せる], [ステップ2、定義、式を読む、手が止まりやすいところ、よくある誤解、確認問題3.1・3.2、第30巻第1節]),
  ([ローレンツ力を$K^mu = q F^(mu nu) U_nu$と書ける], [ステップ3、#study-ref("read-4")[解説例「速度選別器」]、確認問題3.3]),
)

#nextsec([第4節　共変形のマクスウェル方程式])[
  マクスウェル方程式の4本の式が、電磁場テンソルを使った2本の式にまとまります。
]
]
