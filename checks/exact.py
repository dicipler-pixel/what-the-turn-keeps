"""An exact, dependency-free example for Theorem 1. Run with Python 3."""
from fractions import Fraction as F


def check(value, expected, label):
    if value != expected:
        raise ArithmeticError(f"{label}: {value} != {expected}")


def solve(k, u):
    """Solve (I+B)t=e_x for B=[[i*u,k],[-k,0]], k,u real rationals.

    The second row gives y=k*x. Store the real and imaginary parts of
    x=1/(1+k^2+i*u) separately to keep every step rational.
    """
    m = 1 + k*k
    denom = m*m + u*u
    xr, xi = m/denom, -u/denom
    yr, yi = k*xr, k*xi
    check((xr-u*xi+k*yr, xi+u*xr+k*yi), (1, 0), "first row")
    check((yr-k*xr, yi-k*xi), (0, 0), "second row")
    T = xr*xr + xi*xi + yr*yr + yi*yi
    R = (xr-1)**2 + xi*xi + yr*yr + yi*yi
    plus = ((xr+yr)**2 + (xi+yi)**2)/2
    minus = ((xr-yr)**2 + (xi-yi)**2)/2
    D, p = (plus-minus)/T, (xr*xr + xi*xi)/T
    check(T+R, 1, "lossless")
    check(plus+minus, T, "diagonal powers")
    return T, R, D, p


def main():
    for s in (1, -1):
        ideal = solve(s*F(5, 4), F(0))
        other = solve(s*F(4, 5), F(123, 100))
        check(ideal[:3], other[:3], "same totals and contrast")
        check(ideal, (F(16,41), F(25,41), s*F(40,41), F(16,41)), "ideal")
        check(other[3], F(25,41), "distinct original-axis fraction")
        check(ideal[2]**2, 4*ideal[0]*ideal[1], "ideal contrast")
        check(solve(F(s), F(0)), (F(1,2), F(1,2), s, F(1,2)), "boundary")
        check(solve(F(0), F(1)), (F(1,2), F(1,2), 0, 1), "reactive control")
        print(f"sign {s:+d}   T={ideal[0]}   R={ideal[1]}   D={ideal[2]}"
              f"   p={ideal[3]} versus {other[3]}")
    print("PASS  Exact counterexample, both signs and boundary controls")


if __name__ == "__main__":
    main()
