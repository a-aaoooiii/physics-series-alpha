#!/usr/bin/env python3
"""第2巻 審査（tests）の直し方の案に入れた式と数値の検算。審査役が書き、直したあとの本文の確かめとして残す。"""
# 審査ログの直し方の案に入れた問題・数値の検算
import sympy as sp
from sympy import Rational as R, sqrt, sin, cos, exp, log, pi, asin, integrate, diff, simplify
x, t, s, a = sp.symbols('x t s a', real=True)
ok = []
def check(name, cond, info=""):
    ok.append(bool(cond)); print(("OK  " if cond else "NG  ") + name, info)
# 到達1(1) の案：f = 1/x、a = 2、h = 0.1
xp = sp.symbols('xp', positive=True)
f = 1/xp
check("案 1(1) f(2)=1/2, f'(2)=-1/4, 近似 0.475", f.subs(xp,2)==R(1,2) and diff(f,xp).subs(xp,2)==R(-1,4) and R(1,2)-R(1,4)*R(1,10)==R(475,1000))
M = diff(f, xp, 2).subs(xp, 2)
check("案 1(1) f''=2/x^3、区間[2,2.1]で最大は x=2 の 1/4", sp.simplify(diff(f,xp,2)-2/xp**3)==0 and M==R(1,4) and diff(f,xp,2).subs(xp,R(21,10)) < M)
bound = M/2*R(1,10)**2
err = float(R(1,2) - R(1,40)) - 1/2.1
check("案 1(1) 上限 0.00125、本当の値 0.476190…、ずれ 0.00119", bound==R(125,100000) and abs(1/2.1-0.476190)<1e-6 and abs(-err-0.00119)<5e-6, (float(bound), 1/2.1, -err))
# 到達4(2) の案：n = 2 の剰余
for fun in (exp(2*s), sin(3*s), log(1+s)**2 + s**4):
    X, A0 = R(7,10), R(1,5)
    lhs = fun.subs(s,X) - fun.subs(s,A0) - diff(fun,s).subs(s,A0)*(X-A0) - diff(fun,s,2).subs(s,A0)*(X-A0)**2/2
    rhs = integrate((X-s)**2/2*diff(fun,s,3), (s, A0, X))
    check(f"案 4(2) R2 = ∫(x-s)^2/2 f'''(s) ds  f={fun}", abs(float(lhs-rhs))<1e-12)
check("案 4(2) 2回目の部分積分の境界の項 [-(x-s)^2/2 f''(s)]_a^x = f''(a)(x-a)^2/2（F=-(x-s)^2/2 の s 微分は x-s）", sp.simplify(diff(-(x-s)**2/2, s) - (x-s))==0)
# 到達2(4) 解答の案：1日で実際に減る割合
lam = float(log(2))/4
check("案 2(4) 1 - e^{-λ} = 1 - 2^{-1/4} ≈ 0.16", abs((1-sp.exp(-lam).evalf()) - (1-2**(-0.25)))<1e-12 and abs((1-2**(-0.25))-0.159)<0.001, 1-2**(-0.25))
check("参考 2(4) 「毎日17%ずつ」なら4日で 0.83^4 ≈ 0.47（半分にならない）", abs(0.83**4-0.4746)<0.001, 0.83**4)
# 到達3(4) の別案：-A/2 → A/2 と A/2 → A が同じ時間
A, w = sp.symbols('A omega', positive=True)
t1 = integrate(1/(w*sqrt(A**2-x**2)), (x, -A/2, A/2))
t2 = integrate(1/(w*sqrt(A**2-x**2)), (x, A/2, A))
check("別案 3(4) -A/2→A/2 は π/(3ω)、A/2→A も π/(3ω)", sp.simplify(t1-pi/(3*w))==0 and sp.simplify(t2-pi/(3*w))==0)
check("案 3(4) 解答 arcsin は x=A まで連続で、極限が π/(2ω)", sp.limit(asin(x/A)/w, x, A, '-') == pi/(2*w))
# 到達7(3) の別案：虚部 e^{-t} sin 2t も同じ式を満たす
xt = exp(-t)*sin(2*t)
check("別案 7(3) e^{-t} sin 2t も x''+2x'+5x=0", sp.simplify(diff(xt,t,2)+2*diff(xt,t)+5*xt)==0)
# 入口テスト2(3) の別案（第1巻の確認問題6.2(1) と同じ式を避ける）
check("別案 入口2(3) ∫_0^2 t(2-t)^3 dt = 8/5", integrate(t*(2-t)**3,(t,0,2))==R(8,5))
check("別案 入口1(1)(2) ((2t^2-1)^4)' = 16t(2t^2-1)^3、(t^2/(1+t))' = t(t+2)/(1+t)^2", sp.simplify(diff((2*t**2-1)**4,t)-16*t*(2*t**2-1)**3)==0 and sp.simplify(diff(t**2/(1+t),t)-t*(t+2)/(1+t)**2)==0)
check("別案 入口2(2) ∫_0^2 t sqrt(t^2+5) dt = (27-5√5)/3", sp.simplify(integrate(t*sqrt(t**2+5),(t,0,2))-(27-5*sqrt(5))/3)==0, float((27-5*sqrt(5))/3))
# 記号と言葉の案
check("案 記号 a^x = e^{x ln a} の導関数 a^x ln a", sp.simplify(diff(exp(x*log(3)),x)-3**x*log(3))==0)
z = sp.symbols('z')
check("案 記号 cos z = (e^{iz}+e^{-iz})/2 で cos(ix) = cosh x", sp.simplify(((sp.exp(sp.I*sp.I*x)+sp.exp(-sp.I*sp.I*x))/2) - sp.cosh(x))==0)
# 到達5(3) の案（比の判定の説明）：L<q<1 で a_{N+j} ≤ a_N q^j
check("案 5(3) 等比級数との比較 a_N/(1-q) は有限（q=0.9 の例）", sp.summation(R(9,10)**sp.Symbol('j', integer=True, nonnegative=True), (sp.Symbol('j', integer=True, nonnegative=True), 0, sp.oo)) == 10)
print(f"{len(ok)} 項目、不一致 {ok.count(False)}")
