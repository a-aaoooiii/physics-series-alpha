#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])



#exercise("out1", [1], kind: [到達テスト])[
  場 $bold(E) = (-y^3, x^3 + x, 0)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(E)$ を求めなさい。],
    [(2)　$x y$ 平面の上の、原点を中心とする半径 $R$ の円 $C$（反時計回り）にそった循環を、ストークスの定理で求めなさい。$C$ を縁とする面なら、円板でも半球でも同じ値になる理由も答えなさい。],
    [(3)　(2) の循環を、線積分で直接求めて確かめなさい。],
    [(4)　面積あたりの循環 $Gamma \/ (pi R^2)$ を求め、$R -> 0$ の極限が、原点での回転の $z$ 成分に一致することを確かめなさい。$bold(E)$ を流れの速度とみると、原点に浮かべた小さな羽根車は、どの向きに、どんな角速度で回りますか。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　曲線 $x = a cos^3 t$、$y = a sin^3 t$（$0 <= t <= 2 pi$、$a > 0$）が囲む面積を、グリーンの定理から出る面積の式で求めなさい。],
    [(2)　同じ曲線を時計回りにたどると、(1) の式の値はどうなりますか。理由も答えなさい。],
    [(3)　原点を中心とする半径1と2の円にはさまれた円環 $D$ にグリーンの定理を使うとき、境界の2つの円を、それぞれどの向きにたどればよいですか。],
    [(4)　渦の場 $bold(E) = (-y, x, 0) \/ (x^2 + y^2)$ について、$D$ の中で回転が0であることと (3) から、外側の円と内側の円の反時計回りの循環が等しいことを示しなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  場 $bold(E) = (2 x z + y, thin x, thin x^2 + 2 z)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(E) = bold(0)$ を確かめなさい。],
    [(2)　$bold(E) = -nabla phi$ となる $phi$ を、座標軸に平行な道の線積分で求めなさい。],
    [(3)　原点から点 $(1, 1, 1)$ への線分 $bold(r)(t) = (t, t, t)$ にそった線積分を計算し、$phi$ の差と比べなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  場 $bold(B) = (y, z, x)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("div") bold(B) = 0$ を確かめなさい。],
    [(2)　$A_z = 0$ とおき、$z$ について積分して $bold(B) = op("rot") bold(A)$ となる $bold(A)$ を作り（基準の点は原点）、確かめなさい。],
    [(3)　$x y$ 平面の上の正方形 $0 <= x <= 1$、$0 <= y <= 1$ を、$z$ 軸の正の向きに貫く $bold(B)$ の流束を、面積分で求めなさい。],
    [(4)　(3) を、正方形の縁（反時計回り）にそった $bold(A)$ の循環として求めなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  $r > 0$ で $Phi = cos theta \/ r^2$ とします（球座標の角 $phi$ と区別して、大文字で書きます）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) = -nabla Phi$ を、球座標の成分で求めなさい。],
    [(2)　$op("div") bold(E)$ を球座標の式で計算し、0であることを確かめなさい。],
    [(3)　$nabla^2 Phi$ を球座標の式で直接計算し、(2) と比べなさい。],
    [(4)　原点を中心とする半径 $R$ の球面から外へ出ていく $bold(E)$ の流束を求めなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  円筒座標で、$0<s<a$ では $bold(B) = (k s \/ a^2) hat(bold(phi))$、$s >= a$ では $bold(B) = (k \/ s) hat(bold(phi))$ とします（$a$、$k$ は正の定数）。軸上では $bold(B)=bold(0)$ とします。円は $z$ 軸に垂直で、正の側から見ます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("rot") bold(B)$ を、$s < a$ と $s > a$ のそれぞれで、円筒座標の式で求めなさい。],
    [(2)　$z$ 軸を中心とする半径 $s$ の円（反時計回り）の循環を、$s < a$ と $s > a$ で求めなさい。],
    [(3)　$s > a$ の円で、(2) の結果を、円板の上の回転の面積分として確かめなさい。],
    [(4)　$s > a$ の領域では回転が0なのに、$z$ 軸を囲む円の循環が0でない理由を、領域の形から説明しなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  $f$、$g$ はなめらかな関数とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$op("div") (f nabla f) = |nabla f|^2 + f nabla^2 f$ を示しなさい。],
    [(2)　$op("rot") (f nabla g) = nabla f times nabla g$ を示し、それを使って $op("div") (nabla f times nabla g) = 0$ を示しなさい。],
    [(3)　ベクトル場 $bold(E)$ について、$op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ の $z$ 成分を、成分で計算して示しなさい。$nabla^2 bold(E)$ が何を表すかも説明しなさい。],
    [(4)　空間全体で $op("div") bold(E) = 0$、$op("rot") bold(E) = bold(0)$ で、遠くで十分速く0になる場は何ですか。一様な場がこの答えと矛盾しない理由も答えなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  長さは一定の単位で測り、角度は何周回っても続けて数えます。円筒座標で、$s > 0$ の流れ $bold(v) = (q hat(bold(s)) + kappa hat(bold(phi))) \/ (2 pi s)$ を考えます（$q$、$kappa$ は正の定数）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$s > 0$ で $op("div") bold(v) = 0$、$op("rot") bold(v) = bold(0)$ を、円筒座標の式で確かめなさい。],
    [(2)　$z$ 軸を中心とする半径 $s$、高さ1の円柱の側面から出ていく流束と、半径 $s$ の円（反時計回り）の循環を求めなさい。],
    [(3)　$bold(v) = -nabla Phi$ となる $Phi$ を、$s$ と $phi$ で書きなさい。$Phi$ が位置だけでは1つに決まらない理由を答えなさい。],
    [(4)　流線が $s = s_0 ee^(q phi \/ kappa)$（$s_0$ は正の定数）であることを確かめなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([循環 $Gamma$], [向きを決めた閉じた道 $C$ にそった線積分 $integral.cont_C bold(E) dot dif bold(r)$], [第1節]),
  ([回転 $op("rot") bold(E) = nabla times bold(E)$], [小さな道の面積あたりの循環を3成分に並べたもの。$z$ 成分は $partial E_y \/ partial x - partial E_x \/ partial y$。英語では curl], [第2節]),
  ([ストークスの定理], [縁 $C$ の循環が、面 $S$ の上の $integral_S (op("rot") bold(E)) dot hat(bold(n)) dif S$ に等しい。縁の向きと面の法線 $hat(bold(n))$ は右手の関係], [第3節]),
  ([グリーンの定理], [平面の領域 $D$ と境界 $C$（内側を左に見る向き）で、$integral.cont_C (P dif x + Q dif y) = integral.double_D (partial Q \/ partial x - partial P \/ partial y) dif x dif y$], [第3節]),
  ([渦なしの場、\ 湧き出しなしの場], [領域のどこでも $op("rot") bold(E) = bold(0)$ の場と、どこでも $op("div") bold(B) = 0$ の場], [第4節]),
  ([単連結], [領域の中のどんな閉じた曲線も、領域から出ずに1点まで縮められること。平面なら穴のない領域], [第4節]),
  ([ベクトルポテンシャル $bold(A)$], [$bold(B) = op("rot") bold(A)$ となる場。勾配 $nabla chi$ を足しても同じ $bold(B)$ を与える], [第4節]),
  ([直交曲線座標、\ スケール因子 $h_i$], [単位ベクトル $bold(e)_i$ がたがいに直交する座標。$dif bold(r) = sum_i h_i dif u_i thin bold(e)_i$。円筒座標で $(1, s, 1)$、球座標で $(1, r, r sin theta)$], [第5節]),
  ([$hat(bold(phi))$、$hat(bold(theta))$], [$phi$、$theta$ が増える向きの単位ベクトル。$hat(bold(s))$（第15巻）、$hat(bold(r))$（第4巻）と同じく、場所によって向きが変わる], [第5節]),
  ([曲線座標の勾配], [$nabla f = sum_i (1 \/ h_i)(partial f \/ partial u_i) bold(e)_i$], [第5節]),
  ([曲線座標の発散], [$op("div") bold(E) = (1 \/ (h_1 h_2 h_3)) sum_i partial (h_j h_k E_i) \/ partial u_i$。$i$、$j$、$k$ は 1、2、3 を順に回したもの], [第5節]),
  ([曲線座標の回転], [$bold(e)_3$ 成分は $(1 \/ (h_1 h_2))(partial (h_2 E_2) \/ partial u_1 - partial (h_1 E_1) \/ partial u_2)$。ほかの成分は添字を順に回す], [第6節]),
  ([曲線座標の\ ラプラシアン], [$nabla^2 f = (1 \/ (h_1 h_2 h_3)) sum_i (partial \/ partial u_i)((h_j h_k \/ h_i) partial f \/ partial u_i)$。勾配の発散で、$i$、$j$、$k$ は発散と同じ], [第6節]),
  ([ベクトル解析の公式], [$op("div") (f bold(E))$、$op("rot") (f bold(E))$、$op("div") (bold(E) times bold(F))$、$op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E)$ など], [第7節]),
  ([ヘルムホルツの定理], [遠くで十分速く0になる場は、発散と回転から $bold(E) = -nabla phi + op("rot") bold(A)$ と組み立てられる], [第7節]),
  ([$nabla'$、$op("div")'$、$op("rot")'$], [積分の中の点 $bold(r)'$ について微分する $nabla$、$op("div")$、$op("rot")$], [第7節]),
)
