#!/usr/bin/env python3
"""Reproduce Hall-sheet balances and intensity/polarization inversion.

Python 3.9+, standard library. Run python3 -B sheet_verify.py. Uses synthetic
fields only. Fixed lab x,y for both beams. No files, network, or optimization.
"""
import math
from random import Random

AINV = 137.035999177  # CODATA 2022, a measured input
SEED = 271828
N = 10000


def require(cond, label):
    if not cond:
        raise ArithmeticError(label)


def power(z):
    return (z.conjugate() * z).real


def forward(g, a):
    # Circular eigenchannel calculation. J(x,y)=(y,-x).
    tp, tm = 1/(1+g+1j*a), 1/(1+g-1j*a)
    return (tp+tm)/2, 1j*(tp-tm)/2


def readings(x, y):
    # Analyze powers along x, y, diagonal and circular axes.
    def stokes(u, v):
        d = (power(u+v) - power(u-v))/4
        c = (power(u-1j*v) - power(u+1j*v))/4
        return power(u)+power(v), complex(d,c)
    T, Ct = stokes(x, y)
    R, Cr = stokes(x-1, y)
    return T, R, power(y), Ct, Cr


def inverse(T, R, Y, Ct, Cr):
    # Re x from total powers. Resolve Im x by a signed reflected quadrature.
    if Y == 0:
        raise ValueError("Zero crossed power. Cannot resolve the diagonal phase.")
    x = complex((1+T-R)/2, (Ct*Cr.conjugate()).imag/Y)
    y = Ct-Cr
    den = x*x + y*y
    return x, y, x/den - 1, y/den


def main():
    for nu in (1, 136, 137, AINV, 138, -137):
        a = nu/AINV
        x, y = forward(0, a)
        T, R, Y, Ct, Cr = readings(x, y)
        require(abs(T+R-1)<1e-14 and abs(R/T-a*a)<1e-13, "ideal balance")
        print(f"nu={nu:13} R={R:.12f} T={T:.12f} theta={math.degrees(math.atan2(y.real, x.real)):+.9f} deg")
    for g,a in ((0,1),(1j,0),(.6,.8)):
        x,y = forward(g,a)
        T,R,*_ = readings(x,y)
        require(abs(R-T)<1e-14, "equal power controls")
        print(f"balance control g={g} a={a} R={R:.6f} T={T:.6f} A={1-R-T:.6f}")
    for s in (-1,1):
        g, a = (5-4j*s)/3, (2*s+4j)/3
        x, y = forward(g, a)
        m = readings(x, y)
        target = (.25,.45,.05,.1j,(s-1j)/10)
        require(g.real>=abs(a.imag), "passivity")
        require(max(abs(u-v) for u,v in zip(m,target))<1e-14, "same transmitted record")
        require(max(abs(u-v) for u,v in zip(inverse(*m),(x,y,g,a)))<1e-13, "opposite Hall sign")
        print(f"s={s:+d} T={m[0]:.3f} R={m[1]:.3f} Ct={m[3]:.3f} Cr={m[4]:.3f} Re a={a.real:+.6f}")
    rng = Random(SEED)
    real_err = closure_err = phase_err = coeff_err = 0.
    for k in range(N):
        # Real responses, then passive complex ones.
        g, a = rng.uniform(0,2), rng.uniform(-3,3)
        x,y = forward(g,a)
        T,R,Y,Ct,Cr = readings(x,y)
        A = 1-T-R
        real_err = max(real_err, abs(A/(2*T)-g), abs((1+A/(2*T))*Ct.real/(T-Y)-a),
                       abs(4*R*T-A*A-4*T*T*a*a))
        a += 1j*rng.uniform(-g,g)
        g += 1j*rng.uniform(-2,2)
        x,y = forward(g,a)
        T,R,Y,Ct,Cr = readings(x,y)
        require(T+R<=1+1e-14, "passive energy check")
        D = T-Y-((1+T-R)/2)**2
        closure_err = max(closure_err, abs(D-x.imag**2),
                          abs(abs(Ct-Cr)**2-Y),
                          abs((Ct*Cr.conjugate()).imag**2-D*Y*Y))
        X, B, G, H = inverse(T,R,Y,Ct,Cr)
        phase_err = max(phase_err, abs(X-x),abs(B-y))
        coeff_err = max(coeff_err, abs(G-g),abs(H-a))
    print(f"seed={SEED} real={N} complex={N}")
    print(f"max errors real={real_err:.3g} closure={closure_err:.3g} fields={phase_err:.3g} coefficients={coeff_err:.3g}")
    require(max(real_err,closure_err,phase_err,coeff_err)<1e-10, "numerical residual")
    print("PASS (synthetic checks only, no experimental inference)")


if __name__ == "__main__":
    main()
