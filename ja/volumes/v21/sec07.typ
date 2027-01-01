#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

#opener(no: 7, title: [ゲージ変換], subtitle: [同じ場を表すポテンシャルの選び方の自由度を使って、方程式を簡単にする])

#goals(time: [80〜100分],
  [#strong[ゲージ変換] $bold(A) -> bold(A) + nabla chi$、$phi -> phi - partial chi \/ partial t$ で電場と磁場が変わらないことを示し、反対に、同じ場を表す2組のポテンシャルが必ずこの形で結ばれることを説明できる],
  [#strong[クーロンゲージ]と#strong[ローレンツゲージ]で、ポテンシャルの方程式がどう簡単になるかを示し、ローレンツゲージでは $phi$ と $bold(A)$ が速さ $c$ の波動方程式に従うことを説明できる],
  [それぞれのゲージを満たすポテンシャルが選べることと、選んだあとにも残る自由度を、例で説明できる],
)

#prereq[第6節（時間変化する場のポテンシャルとその方程式）、第16巻第3・4節（ストークスの定理、渦なしの場）、第17巻第8・9節（ポテンシャルの重ね合わせ、ポアソン方程式）、第11巻第10節（3次元の波動方程式）、第4巻第6節（偏微分の順序交換）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節の終わりで、同じ電場と磁場を表すポテンシャルが1つではないことを見ました。一様な電場は、$phi = -E_0 x$、$bold(A) = bold(0)$ でも、$phi = 0$、$bold(A) = (-E_0 t, 0, 0)$ でも表せます。

この節では、この自由度がどれだけあるのかを正確に調べます。そのうえで、自由度を使ってポテンシャルに条件を1つ課し、第6節で残っていた、$phi$ と $bold(A)$ をからみ合わせる項を消します。

そうすると、ポテンシャルの方程式は、よく知っている形にまとまります。

#recall(src: [第4巻第6節、第11巻第10節、第16巻第3・4節、第17巻第8・9節、第6節])[
  - ポテンシャルで書いたマクスウェル方程式（第6節）：$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$ とすると、マクスウェル方程式は
    $ nabla^2 phi + (partial) / (partial t) op("div") bold(A) = -rho / epsilon_0 $
    $ nabla^2 bold(A) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) - nabla (op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t)) = -mu_0 bold(J) $
    と同じです。
  - 渦なしの場（第16巻第4節）：空間全体で $op("rot") bold(F) = bold(0)$ なら、ある関数 $chi$ で $bold(F) = nabla chi$ と書けます。どんな $chi$ でも $op("rot") (nabla chi) = bold(0)$ です。
  - ストークスの定理（第16巻第3節）：閉じた曲線を1周する $bold(F)$ の線積分は、その曲線を縁とする面を通る $op("rot") bold(F)$ の流束に等しいです。
  - ポアソン方程式（第17巻第8・9節）：$nabla^2 u = -f$ は、$f$ が有限の範囲にあれば、$u(bold(r)) = (1 \/ 4 pi) integral f(bold(r)') \/ abs(bold(r) - bold(r)') dif V'$ という解をもち、遠くで0に近づく解はこれだけです。
  - 3次元の波動方程式（第11巻第10節）：$nabla^2 u - (1 \/ v^2) partial^2 u \/ partial t^2 = 0$ は、速さ $v$ で伝わる波を表します。
  - 偏微分の順序交換（第4巻第6節）：なめらかな関数では、$t$ での偏微分と $x$ での偏微分の順序を入れかえてよいです。
]

#part[同じ場を表すポテンシャル]

#step(1, [勾配を足しても磁場は変わらない])[
  好きな関数 $chi(bold(r), t)$ をとり、ベクトルポテンシャルを $bold(A)' = bold(A) + nabla chi$ に変えます。$op("rot") (nabla chi) = bold(0)$ なので
  $ op("rot") bold(A)' = op("rot") bold(A) + op("rot") (nabla chi) = op("rot") bold(A) $
  で、磁場は変わりません。
]

#step(2, [電場を変えないための $phi$ の変え方])[
  電場は $-nabla phi - partial bold(A) \/ partial t$ なので、$bold(A)$ だけを変えると、$-partial (nabla chi) \/ partial t$ だけ変わってしまいます。そこで、$phi$ も $phi' = phi - partial chi \/ partial t$ に変えます。$t$ と空間での微分の順序を入れかえると
  $ -nabla phi' - (partial bold(A)') / (partial t) = -nabla phi + nabla (partial chi) / (partial t) - (partial bold(A)) / (partial t) - (partial) / (partial t) nabla chi = -nabla phi - (partial bold(A)) / (partial t) $
  で、電場も変わりません。
]

#definition(title: [定義　ゲージ変換])[
  関数 $chi(bold(r), t)$ を使って、ポテンシャルを
  $ bold(A)' = bold(A) + nabla chi, quad phi' = phi - (partial chi) / (partial t) $
  に変えることを、#strong[ゲージ変換]（gauge transformation）と呼びます。ゲージ変換で、電場と磁場は変わりません。
]

#step(3, [同じ場を表すポテンシャルは、ゲージ変換で結ばれる])[
  反対に、$(phi, bold(A))$ と $(phi', bold(A)')$ が、空間全体で同じ電場と磁場を表すとします。磁場が同じなので $op("rot") (bold(A)' - bold(A)) = bold(0)$ です。

  空間全体は単連結なので、この渦なしの場は勾配の形に書け、ある関数 $chi$ で $bold(A)' - bold(A) = nabla chi$ となります。電場が同じなので
  $ -nabla (phi' - phi) - (partial) / (partial t) nabla chi = bold(0), quad "つまり" quad nabla (phi' - phi + (partial chi) / (partial t)) = bold(0) $
  です。勾配が0なので、$phi' - phi + partial chi \/ partial t$ は場所によらず、時間だけの関数 $f(t)$ です。$chi$ を $chi - integral f dif t$ に置きかえても $nabla chi$ は変わらないので、はじめからそう選んでおけば、$phi' = phi - partial chi \/ partial t$ となります。
]

#theorem(title: [定理　同じ場を表すポテンシャル])[
  2組のポテンシャルが空間全体で同じ電場と磁場を表すのは、2組がゲージ変換で結ばれるとき、そしてそのときに限ります。
]

#readeq[
  - #strong[意味]：電荷が受ける力や、場のエネルギー・運動量は、電場と磁場だけで決まるので、ゲージ変換で変わりません。このことを#emph[ゲージ不変]（gauge invariant）といいます。ポテンシャルの選び方は、計算の都合で決めてよいのです。
  - #strong[符号]：$bold(A)$ には $+nabla chi$、$phi$ には $-partial chi \/ partial t$ と、符号が逆です。電場 $-nabla phi - partial bold(A) \/ partial t$ の中で、2つの変化が打ち消し合うためです。
  - #strong[単位]：$chi$ は $"T·m"^2$（$= "V·s"$）で、$nabla chi$ は $bold(A)$ と、$partial chi \/ partial t$ は $phi$ と同じ単位になります。
  - #strong[確かめ]：$phi = -E_0 x$、$bold(A) = bold(0)$ に、$chi = -E_0 x t$ のゲージ変換をすると
    $ bold(A)' = nabla chi = (-E_0 t, 0, 0), quad phi' = -E_0 x - (partial chi) / (partial t) = 0 $
    で、第6節の2つめの表し方になります。
]

#part[クーロンゲージ]

#step(4, [$op("div") bold(A) = 0$ を課す])[
  与えられた $bold(A)$ の発散が0でなくても、ゲージ変換で $op("div") bold(A)' = op("div") bold(A) + nabla^2 chi = 0$ にできます。そのためには、各時刻に
  $ nabla^2 chi = -op("div") bold(A) $
  を満たす $chi$ を選べばよく、これはポアソン方程式なので、$op("div") bold(A)$ が有限の範囲にあれば解けます。
]

#definition(title: [定義　クーロンゲージ])[
  ベクトルポテンシャルに $op("div") bold(A) = 0$ を課す選び方を、#strong[クーロンゲージ]（Coulomb gauge）と呼びます。
]

#step(5, [クーロンゲージでの方程式])[
  $op("div") bold(A) = 0$ を第6節の方程式に入れると
  $ nabla^2 phi = -rho / epsilon_0, quad nabla^2 bold(A) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) = -mu_0 bold(J) + mu_0 epsilon_0 nabla (partial phi) / (partial t) $
  です。$phi$ は、各時刻の電荷から、静電場と同じポアソン方程式で決まります。遠くで0に近づく解は
  $ phi(bold(r), t) = 1 / (4 pi epsilon_0) integral (rho(bold(r)', t)) / abs(bold(r) - bold(r)') dif V' $
  で、同じ時刻 $t$ の電荷だけで決まります。第19巻で、定常電流の $bold(A)$ が自動的に $op("div") bold(A) = 0$ を満たしていたのは、クーロンゲージの $bold(A)$ を選んでいたということです。
]

#example("read-14",title: [一様な磁場の2つのベクトルポテンシャル])[
  一様な磁場 $bold(B) = (0, 0, B)$ は
  $ bold(A)_1 = B / 2 (-y, x, 0), quad bold(A)_2 = (0, B x, 0) $
  のどちらでも表せます（$op("rot") bold(A)_2$ の $z$ 成分は $partial (B x) \/ partial x = B$）。どちらも $op("div") bold(A) = 0$ で、クーロンゲージを満たします。2つの差は
  $ bold(A)_2 - bold(A)_1 = B / 2 (y, x, 0) = nabla ((B x y) / 2) $
  で、$chi = B x y \/ 2$ のゲージ変換で結ばれています。この $chi$ は $nabla^2 chi = 0$ を満たすので、クーロンゲージの条件を壊しません。

  クーロンゲージを選んでも、$nabla^2 chi = 0$ を満たす $chi$ のゲージ変換の分だけ、自由度が残ります。遠くでポテンシャルが0に近づくことを求めれば、この自由度はなくなります。

  けれども、半径 $R$ の円を1周する $bold(A)$ の線積分は、ストークスの定理から円を通る磁場の流束 $pi R^2 B$ に等しく、円の上の $abs(bold(A))$ の平均は $R B \/ 2$ 以上です。遠くほど大きくなるので、この条件は課せません。
]

#part[ローレンツゲージ]

#step(6, [からみ合う項を0にする])[
  第6節の2つめの方程式で $phi$ と $bold(A)$ をからみ合わせていたのは、$op("div") bold(A) + mu_0 epsilon_0 partial phi \/ partial t$ でした。ゲージ変換でこれを0にするには
  $ op("div") bold(A)' + mu_0 epsilon_0 (partial phi') / (partial t) = op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t) + nabla^2 chi - mu_0 epsilon_0 (partial^2 chi) / (partial t^2) = 0 $
  つまり
  $ nabla^2 chi - mu_0 epsilon_0 (partial^2 chi) / (partial t^2) = -(op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t)) $
  を満たす $chi$ を選べばよいです。これは、右辺を源とする波動方程式で、ポアソン方程式と同じように、解をもちます（解き方は、下の深追い注意に書いた巻で学びます）。
]

#definition(title: [定義　ローレンツゲージ])[
  ポテンシャルに
  $ op("div") bold(A) + mu_0 epsilon_0 (partial phi) / (partial t) = 0 $
  を課す選び方を、#strong[ローレンツゲージ]（Lorenz gauge）と呼びます。
]

#step(7, [ローレンツゲージでの方程式])[
  条件 $op("div") bold(A) = -mu_0 epsilon_0 partial phi \/ partial t$ を、第6節の1つめの方程式の $op("div") bold(A)$ に代入すると、$phi$ だけの式になります。2つめの方程式では、最後の項がちょうど0になります。
]

#theorem(title: [定理　ローレンツゲージのポテンシャルの方程式])[
  ローレンツゲージでは、$c = 1 \/ sqrt(mu_0 epsilon_0)$ として、マクスウェル方程式は
  $ nabla^2 phi - 1 / c^2 (partial^2 phi) / (partial t^2) = -rho / epsilon_0, quad nabla^2 bold(A) - 1 / c^2 (partial^2 bold(A)) / (partial t^2) = -mu_0 bold(J) $
  と同じです（ローレンツゲージの条件と合わせて）。
]

#readeq[
  - #strong[意味]：$phi$ と $bold(A)$ の4つの成分が、どれも同じ形の、源のある波動方程式に従い、互いにからみ合いません。源のない場所では、速さ $c$ で伝わる波の方程式です。電荷や電流の変化は、速さ $c$ で伝わってポテンシャルを変えます。
  - #strong[比べる]：電荷が動くと、クーロンゲージの $phi$ は同じ時刻に変わりますが、ローレンツゲージの $phi$ は、その変化が光の速さで伝わってから変わります。どちらのゲージでも、電場と磁場は同じです。
  - #strong[符号]：$nabla^2$ の項と $-(1 \/ c^2) partial^2 \/ partial t^2$ の項の符号が逆なのが、波動方程式の特徴です。同じ符号なら、$c t$ を4つめの座標とみた、4次元のラプラス方程式になり、波を表しません。たとえば $cos k x$ に $t$ の関数をかけた形の解は、$t$ について振動せず、$ee^(c k t)$ や $ee^(-c k t)$ のように増えるか減ります。
  - #strong[単位]：条件の2つの項は、どちらも T です。$op("div") bold(A)$ は T·m を m で割ったもので、$mu_0 epsilon_0 partial phi \/ partial t$ の単位は
    $ "s"^2 / "m"^2 times "V" / "s" = "V·s" / "m"^2 = "T" $
    です。
  - #strong[確かめ]：何も時間とともに変わらなければ、条件は $op("div") bold(A) = 0$ となり、2つの式は $nabla^2 phi = -rho \/ epsilon_0$、$nabla^2 bold(A) = -mu_0 bold(J)$ で、第17巻と第19巻の式です。
  - #strong[名前]：1867年にこの条件を使った、デンマークのローレンツ（L. V. Lorenz）にちなむ名前で、ローレンツ力のオランダのローレンツ（H. A. Lorentz）とは別の人です。英語でも、2人を混同して Lorentz gauge と書かれることがよくあります。
]

#example("read-15",title: [ローレンツゲージで残る自由度])[
  ローレンツゲージを満たすポテンシャルでは、ステップ6の $chi$ の方程式の右辺が0です。そのため、さらにゲージ変換をしても条件が保たれるのは、$chi$ が
  $ nabla^2 chi - 1 / c^2 (partial^2 chi) / (partial t^2) = 0 $
  を満たすときです。たとえば、一様な電場の2つの表し方 $phi = -E_0 x$、$bold(A) = bold(0)$ と、$phi' = 0$、$bold(A)' = (-E_0 t, 0, 0)$ は、どちらも $op("div") bold(A) = 0$ で $partial phi \/ partial t = 0$ なので、ローレンツゲージの条件を満たします。

  2つを結ぶ $chi = -E_0 x t$ は、$nabla^2 chi = 0$、$partial^2 chi \/ partial t^2 = 0$ で、たしかに上の式を満たします。
]

#misread[
  「クーロンゲージでは $phi$ が同じ時刻の電荷で決まるので、電荷が動くと、その影響が遠くまで一瞬で伝わる」は誤りです。

  $phi$ は測れる量ではなく、測れるのは電場と磁場です。電場と磁場はゲージによらず、ローレンツゲージの波動方程式から、その変化は光の速さで伝わります。

  クーロンゲージでは、電場 $-nabla phi - partial bold(A) \/ partial t$ の $bold(A)$ の部分にも一瞬で伝わる部分（ステップ5の $mu_0 epsilon_0 nabla partial phi \/ partial t$ の項から生まれる部分）が含まれていて、$phi$ の部分とちょうど打ち消し合うのです。
]

#stuck[
  #qa(
    [ゲージ変換で電場と磁場が変わらないなら、ポテンシャルの違いには何の意味もないのですか。],
    [古典物理の範囲では、測れる結果はすべて電場と磁場で決まり、ゲージの選び方によりません。それでもポテンシャルは、方程式を簡単にする計算の道具として役に立ちます。量子力学と素粒子物理では、ゲージ変換がもっと深い意味をもちます（下の深追い注意）。],
  )
]

#summary[ゲージ変換 $bold(A) -> bold(A) + nabla chi$、$phi -> phi - partial chi \/ partial t$ は、電場と磁場を変えません。\ ローレンツゲージでは、$phi$ と $bold(A)$ が、源のある速さ $c$ の波動方程式に従います。]

#exercise("E7-0", [電場を残して書き方を変える],kind:[例題])[
$phi=0$、$bold(A)=k t (y,x,0)$ とします（$k$ は定数）。ゲージ変換で $bold(A)'=bold(0)$ とする関数 $chi$ を1つ見つけ、$phi'$ を求めてください。変換の前後で、電場と磁場を比べましょう。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  一様な磁場 $bold(B) = (0, 0, B)$ を表すベクトルポテンシャルとして、次の2つを考えます。
  $ bold(A)_3 = (-B y, 0, 0), quad bold(A)_2 = (0, B x, 0) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A)_3$ が、たしかにこの磁場を表すことを確かめなさい。],
    [(2)　$bold(A)_2 = bold(A)_3 + nabla chi$ となる $chi$ を求めなさい。],
    [(3)　その $chi$ が $nabla^2 chi = 0$ を満たすことを確かめ、(2) のゲージ変換でクーロンゲージの条件が保たれる理由を説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  ポテンシャル $phi = 0$、$bold(A) = (k x t, 0, 0)$（$k$ は正の定数）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　電場と磁場を求め、ガウスの法則から電荷密度 $rho$ を求めなさい。],
    [(2)　このポテンシャルが、ローレンツゲージの条件を満たさないことを確かめなさい。],
    [(3)　$chi = -k t x^2 \/ 2$ でゲージ変換したポテンシャルを求め、ローレンツゲージの条件を満たすこと、(1) と同じ電場と磁場を表すことを確かめなさい。],
    [(4)　(3) のポテンシャルが、ローレンツゲージの方程式を満たすことを確かめなさい。],
  )
]

#exercise("s7.3", [7.3])[
  電荷も電流もない領域に、空間的に一様な磁場 $bold(B) = (0, 0, B(t))$ があります。$B(t)=B_0+k t$ とし、$B_0$、$k$ は定数で $k != 0$ とします。この磁場を$bold(A)_2 = (0, B(t) x, 0)$ で表します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$phi = 0$ として電場を求めなさい。同じ磁場を別の組（$phi = 0$、$bold(A)_1 = (B(t) \/ 2)(-y, x, 0)$）で表したときの電場も求め、比べなさい。],
    [(2)　2つの電場が違うのはなぜですか。$bold(A)_2$ を使って$phi=0$、$bold(A)_1$ の組と同じ電場を表すには、$phi$ をどう選べばよいですか。],
  )
]

#deepdive[
  「ゲージ」は、物差しの目盛りを意味する言葉です。1918年にワイルが、場所ごとに物差しの目盛りを変えても物理が変わらない、という考えを電磁気学に結びつけようとしたことから、この名前が残りました。

  その考えはそのままの形では成り立ちませんでしたが、量子力学ができると、物差しの目盛りの代わりに波動関数の位相を場所ごとに変える、という形で生まれ変わりました（1929年。第41巻第9節「磁場中の荷電粒子」）。

  素粒子物理では、この考えが、力の法則を組み立てる出発点になっています（第57巻第5節「ゲージ原理」）。

  ステップ6の方程式の解き方は、第28巻第1節「遅延ポテンシャル」で学びます。ローレンツゲージの条件は、相対論で見ると、時空の4次元の発散が0という形をしていて、どの慣性系でも同じ形になります（第31巻第2節「4元ポテンシャル」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ゲージ変換で電場と磁場が変わらないことと、同じ場を表すポテンシャルがゲージ変換で結ばれることを示せる], [ステップ1〜3、定義、定理、式を読む、手が止まりやすいところ、確認問題7.1・7.3]),
  ([クーロンゲージとローレンツゲージで、ポテンシャルの方程式がどう簡単になるかを示せる], [ステップ4〜7、定義（2つ）、定理、式を読む、よくある誤解、確認問題7.2]),
  ([ゲージを満たすポテンシャルが選べることと、残る自由度を例で説明できる], [ステップ4・6、#study-ref("read-14")[解説例「一様な磁場の2つのベクトルポテンシャル」]、#study-ref("read-15")[解説例「ローレンツゲージで残る自由度」]、確認問題7.1〜7.3]),
)

#nextsec([第22巻　物質中の電磁場])[
  この巻では、真空の中の電荷と電流について、電場と磁場の法則を完成させました。物質の中では、原子の中の電荷が電場で少しずれ、原子の小さな電流が磁場の向きにそろいます。

  第22巻では、無数の原子のこの応答を平均して、物質の中のマクスウェル方程式を、自由に動ける電荷と電流だけで書く方法を学びます。
]
]
