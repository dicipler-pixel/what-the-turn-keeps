"""Numerical cross-checks for What the Turn Keeps. No external data access."""
import numpy as np
import mpmath as mp
from math import pi,sqrt,atan,degrees,cos,sin
from itertools import product
J=np.array([[0.,1.],[-1.,0.]])
I=np.eye(2)
e=I[:,0]
N=137.035999177
def measure(B):
    # Unit input along x. Same transverse frame on both sides.
    t=np.linalg.solve(I+B,e)
    r=t-e
    T=np.vdot(t,t).real
    R=np.vdot(r,r).real
    p=abs(t[0])**2/T
    D=(abs(t.sum())**2-abs(t[0]-t[1])**2)/(2*T)
    return np.array([T,R,D,p])
def twin(a):
    b=1/a
    return b*J+np.diag([1j*(1+b*b)*sqrt((a-1)*(a+1)),0])
def check():
    err=0
    for n in (1,136,137,N,138,-137):
        a=n/N
        T,R,D,p=measure(a*J)
        print('nu, T, R, D, p, degrees',n,*[f'{v:.12f}' for v in (T,R,D,p,degrees(atan(a)))])
        assert abs(T-R-(1-a*a)/(1+a*a))<1e-14
        assert np.max(abs(measure(1j*a*I)[:2]-[T,R]))<1e-14
    for a,s in product([*np.geomspace(1.000001,100,1000),138/N],(-1,1)):
        T=1/(1+a*a)
        for B,p in [(s*a*J,T),(twin(a) if s==1 else twin(a).T,1-T)]:
            assert np.max(abs(B+B.conj().T))==0
            err=max(err,max(abs(measure(B)-[T,1-T,2*s*a*T,p])))
    print('4004 ideal/twin solves, max error',err)
    assert err<2e-14
    # Random lossless tensors allow arbitrary symmetric reactance and real skew.
    rng=np.random.default_rng(1371)
    count=0
    for j in range(10000):
        M=rng.normal(size=(2,2))
        B=1j*(M+M.T)/2+rng.normal()*J
        T,R,D,p=measure(B)
        assert abs(R+T-1)<1e-13 and p>=T-1e-13
        if T>=.5:
            count+=1
            q=p-T
            assert q*(q+2*T-1)<=(4*T*R-D**2)/4+1.e-13
    print('bound trials with T>=0.5',count)
    th=np.deg2rad(np.arange(-8999,9000)/100)
    p=np.cos(th[:,None]-np.arange(3)*pi/3)**2
    X=2*p[:,0]-1
    Y=2*(p[:,1]-p[:,2])/sqrt(3)
    z=X+1j*Y
    er=max(abs(4*np.prod(2*p-1,axis=1)-(z**3).real))
    assert er<1e-13 and max(abs(np.angle(z)/2-th))<1e-13
    print('17999 angle tests, max cubic error',er)
    # Same paired-log magnitude, opposite signed contrasts. A second probe
    # rotated by pi/2 resolves the first probe's blind quadrature.
    for sign in (-1,1):
        z=sign*1j
        ports=lambda phase: (abs(1+phase*z)**2-abs(1-phase*z)**2)/(2*(1+abs(z)**2))
        assert ports(1)==0 and ports(1j)==-sign
        assert np.allclose(measure(sign*J), [.5,.5,sign,.5], rtol=0, atol=1e-14)
    assert np.allclose(measure(I), [.25,.25,0,1])
    assert np.allclose(measure(1j*I), [.5,.5,0,1])
    print('Port signs and three equal-power controls passed')
    mp.mp.dps=44
    def entropy(x):
        t=1/(1+x*x)
        r=x*x*t
        return -t*mp.log(t)-r*mp.log(r)
    # Integrate in the independent dial s, from zero to the scale-specific wall.
    for n,p in product([137,mp.mpf('137.035999177'),200],[mp.mpf('0.5'),1,2]):
        wall=mp.power(n,1/p)
        g=mp.quad(lambda s: mp.atan(s**p/n)/s,[0,wall])
        h=mp.quad(lambda s: entropy(s**p/n)/s,[0,wall])
        print('sweep',n,p,mp.nstr(g,13),mp.nstr(h,13))
        assert abs(p*g-mp.catalan)<1e-18 and abs(p*h-mp.pi**2/12)<1e-18
    print('ratio',mp.nstr(mp.pi**2/(12*mp.catalan),14))
    print('graphene ideal T',1/(1+pi/(2*N))**2)
    print('PASS')
if __name__=='__main__':
    check()
