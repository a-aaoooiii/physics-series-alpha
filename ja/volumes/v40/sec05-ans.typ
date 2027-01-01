#import "/template/physics.typ": *

#ans-chapter([第5節　スペクトル分解])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [射影演算子を縦ベクトルと横ベクトルの積で行列にし、スペクトル分解と測定の確率・測ったあとの状態を計算できること。], back: [第4節ステップ1の行列要素、第5節ステップ1・6])[
  #strong[(1)]　$|chi_plus.minus chevron.r$の成分は$(1, plus.minus 1) slash sqrt(2)$なので、縦ベクトルと横ベクトルの積で
  $ hat(P)_+ = 1 / 2 mat(1, 1; 1, 1), quad hat(P)_- = 1 / 2 mat(1, -1; -1, 1) $
  です。足すと単位行列です。積は
  $ hat(P)_+ hat(P)_- = 1 / 4 mat(1 - 1, -1 + 1; 1 - 1, -1 + 1) = 0 $
  です。

  #strong[(2)]　(1)の行列を引いて$b$をかけると
  $ hat(B) = b mat(0, 1; 1, 0) $
  です。スペクトル分解の形から、固有値は$b$（固有ケット$|chi_+ chevron.r$）と$-b$（固有ケット$|chi_- chevron.r$）です。

  #strong[(3)]　$chevron.l 1|hat(P)_+|1 chevron.r$は$hat(P)_+$の$(1, 1)$成分で$1 slash 2$、同じく$chevron.l 1|hat(P)_-|1 chevron.r = 1 slash 2$です。$b$と$-b$が、確率$1 slash 2$ずつで出ます。$b$が出たとき、$hat(P)_+ |1 chevron.r = |chi_+ chevron.r chevron.l chi_+|1 chevron.r = |chi_+ chevron.r slash sqrt(2)$を$sqrt(1 slash 2)$で割って、直後の状態は$|chi_+ chevron.r$です。$-b$が出たときは$|chi_- chevron.r$です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [2行2列のハミルトニアンのスペクトル分解を確かめ、固有値を関数に入れて、演算子の関数を計算できること。], back: [#study-ref("qin2")[入口テスト2]の指数関数、第5節ステップ5])[
  #strong[(1)]　$|class("unary", plus.minus) chevron.r$の成分は$(1, plus.minus 1) slash sqrt(2)$で、射影演算子の行列は確認問題5.1(1)と同じです。
  $ (E_0 - Delta) / 2 mat(1, 1; 1, 1) + (E_0 + Delta) / 2 mat(1, -1; -1, 1) = mat(E_0, -Delta; -Delta, E_0) $
  で、ハミルトニアンの行列に一致します。

  #strong[(2)]　スペクトル分解では、固有値を2乗して
  $ hat(H)^2 = (E_0 - Delta)^2 / 2 mat(1, 1; 1, 1) + (E_0 + Delta)^2 / 2 mat(1, -1; -1, 1) = mat(E_0^2 + Delta^2, -2 E_0 Delta; -2 E_0 Delta, E_0^2 + Delta^2) $
  です。行列の積では、1~行目と1~列目で$E_0^2 + Delta^2$、1~行目と2~列目で$-E_0 Delta - Delta E_0 = -2 E_0 Delta$と、同じ行列になります。

  #strong[(3)]　$f(E) = (E - E_0)^2$を2~つの固有値に入れると、どちらも$(minus.plus Delta)^2 = Delta^2$です。したがって
  $ (hat(H) - E_0)^2 = Delta^2 (|class("unary", +) chevron.r chevron.l +| + |class("unary", -) chevron.r chevron.l -|) = Delta^2 hat(1) $
  です。2~つの固有値が$E_0$から同じ距離$Delta$だけ離れているので、2乗するとどちらの固有ケットにも同じ数がかかり、何もしない演算子の$Delta^2$~倍になります。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [縮退した固有値を測ったとき、該当する項をまとめて取り出し、続けて別の量を測ったときの結果を予想できること。], back: [#study-ref("read-5")[解説例「縮退したエネルギーを測る」]の縮退した固有値への射影])[
  #strong[(1)]　エネルギーは$p_n^2 slash (2 m)$です。出る値は、$n = 0$の0（確率$1 slash 4$）、$n = plus.minus 1$の$E_1$（確率$1 slash 4 + 1 slash 4 = 1 slash 2$）、$n = 2$の$E_2 = 4 E_1$（確率$1 slash 4$）です。

  #strong[(2)]　$hat(P)_(E_1) |psi chevron.r = (|1 chevron.r + |class("unary", -)1 chevron.r) slash 2$を$sqrt(1 slash 2)$で割って、直後の状態は$(|1 chevron.r + |class("unary", -)1 chevron.r) slash sqrt(2)$です。波動関数は、$theta = 2 pi x slash L$として
  $ 1 / sqrt(2) (ee^(ii theta) + ee^(-ii theta)) / sqrt(L) = sqrt(2 / L) cos (2 pi x slash L) $
  です。

  #strong[(3)]　$cos$は偶関数なので、この状態はパリティ$+1$の固有関数です。パリティを測ると、確率1で$+1$が出ます。$|1 chevron.r$と$|class("unary", -)1 chevron.r$が同じ重みで、位相の差がない組み合わせが取り出されたからです。
]
]
