#import "/template/companion.typ": *
// 本編との違い：本編 第3節 ステップ6・図3.2、確認問題3.3、到達テスト4(3) は、N 個の点の値から成分を求め、区別できない形があることを見る。ここは、くり返さない関数を限りなく並ぶ点で読み取り、波数の側をフーリエ級数に分けて、とびとびの値だけから完全に戻せる条件を求める。
#problem([3], level: "hatten", title: [とびとびの値から、全体を取り戻す], fuda: "10-3, 10-4, 10-5, 10-9", time: [75分], types: ([説明],))[
  連続な関数 $f(x)$ と、そのフーリエ変換 $tilde(f)(k)$ が、変換と逆変換の式で結ばれています。
  $ tilde(f)(k) = integral_(-infinity)^infinity f(x) upright(e)^(-ii k x) dif x, quad f(x) = integral_(-infinity)^infinity tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) $
  $tilde(f)(k)$ は連続で区分的になめらかで、$abs(k) >= K$ では0だとします（$K$ は正の定数）。つまり、$f$ には、波数の大きさが $K$ 以上の成分が含まれていません。この $f$ の値を、等間隔に並んだ点
  $ x_n = (n pi) / K quad (n "はすべての整数") $
  だけで読み取ります。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　読み取った値 $f(x_n)$ だけから、すべての $x$ での $f(x)$ が決まることを示し、$f(x)$ を $f(x_n)$ を使った級数で表しなさい。],
    [(2)　読み取った値で、幅 $pi \/ K$ の長方形の和を作ります。
      $ pi / K sum_(n = -infinity)^infinity f(x_n), quad pi / K sum_(n = -infinity)^infinity abs(f(x_n))^2 $
      これらは、積分 $integral f dif x$、$integral abs(f)^2 dif x$（$-infinity$ から $infinity$ まで）から、それぞれどれだけずれていますか。また、$f(x) = (sin x \/ x)^2$（$x = 0$ では1）の変換を、四角い山どうしの畳み込みを使って求め、$integral (sin x \/ x)^2 dif x$ の値を答えなさい。この値を、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots.c = pi^2 \/ 8$ を使って、長方形の和でも確かめなさい。],
    [(3)　$K$ をこえる波数が混ざると、どうなるでしょうか。$0 < q < K$ として、$cos (K + q) x$ と $cos (K - q) x$ を、点 $x_n$ の上で比べなさい。次に、$x$ を時刻に、波数を角振動数に読みかえます。20 kHz より低い音だけでできた音を、とびとびの時刻の値だけで残さず記録するには、1秒に何回読み取ればよいですか。その回数で読み取る装置に 30 kHz の音が混ざると、何が起こるかを説明しなさい。],
  )
]
