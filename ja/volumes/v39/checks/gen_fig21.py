#!/usr/bin/env python3
"""第39巻 図2.1 の定数を作る。E = 0.8 V0、κa = 1.5 の四角い壁（k = 1 の単位で κ = 0.5、a = 3）。
x < 0：φ = e^{ikx} + r e^{−ikx}、0 < x < a：φ = C cosh κx + D sinh κx、x > a：φ = t e^{ik(x−a)}。
|φ|² を描くのに使う |r|、r の偏角、|C|²、|D|²、Re(C*D)、T = |t|² を印字する。"""
import cmath, math
k, kap, a = 1.0, 0.5, 3.0
c, s = math.cosh(kap * a), math.sinh(kap * a)
t = 1 / (c + 1j * (kap**2 - k**2) / (2 * k * kap) * s)
C = t * (c - 1j * k / kap * s)
D = t * (1j * k / kap * c - s)
r = C - 1
print(f"T = {abs(t)**2:.6f}  |r| = {abs(r):.6f}  arg r = {cmath.phase(r):.6f}")
print(f"|C|^2 = {abs(C)**2:.6f}  |D|^2 = {abs(D)**2:.6f}  Re(C*D) = {(C.conjugate()*D).real:.6f}  Im(C*D) = {(C.conjugate()*D).imag:.6f}")
print(f"check 1-|r|^2 = {1-abs(r)**2:.6f}, kap*Im(C*D)/k = {kap*(C.conjugate()*D).imag/k:.6f}")
