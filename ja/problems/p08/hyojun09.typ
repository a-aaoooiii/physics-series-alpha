#import "/template/companion.typ": *
// 本編との違い：確認問題10.1 は、1 と x の内積・大きさと、直交する組の作り方を扱う。ここは関数のなす角を決め、x^n と x^(n+1) の角が n とともに小さくなることを式で出して、基底の良し悪し（係数がデータのずれに弱いか強いか）を見る。コーシー-シュワルツの不等式は第7節の深追い注意に名前と式だけがあり、ここで示す。

#problem([9], level: "hyojun", title: [高い次数の $x^n$ どうしは、ほとんど平行], fuda: "8-4, 8-7, 8-10", time: [35分], types: ([見積もり], [説明]))[
  区間 $0 <= x <= 1$ で連続な実数の関数を考え、内積を $chevron.l f, g chevron.r = integral_0^1 f(x) g(x) dif x$、大きさを $abs(f) = sqrt(chevron.l f\, f chevron.r)$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$g$ を零ベクトルでない関数とし、$f$ を、$g$ の向きの部分と、$g$ に直交する残り $h$ に分けます。$abs(h)^2$ を $abs(f)$、$abs(g)$、$chevron.l f, g chevron.r$ で表し、それを使って $abs(chevron.l f\, g chevron.r) <= abs(f) abs(g)$ を示しなさい。等号が成り立つのはどんなときですか。また、零ベクトルでない2つの関数のなす角 $theta$（$0 degree <= theta <= 180 degree$）を、$cos theta = chevron.l f, g chevron.r \/ (abs(f) abs(g))$ で決めてよい理由を説明しなさい。],
    [(2)　$n$ を0以上の整数とします。$x^n$ と $x^(n + 1)$ のなす角を $theta_n$ とするとき、$sin theta_n$ を $n$ の簡単な式で表しなさい。また、関数 $1$ と $x$ のなす角 $theta_0$ を求め、$x$ を「$1$ の向きの部分」と「残り」に分けたようすを、3つの大きさを辺とする直角三角形に描きなさい。],
    [(3)　$x^9$ と $x^10$ のなす角は、およそ何度ですか（1 rad $approx 57.3 degree$、小さい角では $sin theta approx theta$ とします）。関数 $alpha x^9 + beta x^10$ の係数 $alpha$ を1だけ増やし、$beta$ を1だけ減らすと、関数は $x^9 - x^10$ だけ変わります。その大きさ $abs(x^9 - x^10)$ は、$abs(x^9)$ の約何%ですか（$sqrt(210) approx 14.5$ とします）。],
    [(4)　測ったデータに合うように、$alpha x^9 + beta x^10$ の $alpha$ と $beta$ を決めるとします。$alpha$ も $beta$ も、大きさは1くらいです。データの読みに、$abs(x^9)$ の10%くらいの大きさのずれがあるとき、決めた $alpha$ と $beta$ はどれくらい信用できますか。同じ関数を、$x^9$ と $x^10$ から作った正規直交基底 $e_1$、$e_2$ を使って $c_1 e_1 + c_2 e_2$ と書くことにすると、何がよくなりますか。理由をつけて説明しなさい。],
  )
]
