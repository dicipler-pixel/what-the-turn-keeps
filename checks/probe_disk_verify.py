"""Recheck the Gravity source insertions on the idealized optical sheet.

Run python3 probe_disk_verify.py with NumPy installed. All inputs synthetic.
The sign convention is -J e_x = e_y. Field amplitudes are relative to unit
incident electric field along x, in identical transparent surrounding media.
"""
import cmath
import random
import numpy as np

J = np.array([[0,1],[-1,0]], dtype=complex)
I = np.eye(2, dtype=complex)
rng = random.Random(137)
err = np.zeros(7)
for _ in range(2000):
    u = complex(rng.uniform(0,4), rng.uniform(-2,2))
    a = complex(rng.uniform(-4,4), rng.uniform(-u.real,u.real))
    K = (1+u)*I + a*J
    t = np.linalg.solve(K, I[:,0])
    ref = t - I[:,0]
    T = np.vdot(t,t).real
    R = np.vdot(ref,ref).real
    A = 1-T-R
    assert -1e-13 <= A <= .5+1e-13
    X,Y = [np.trace(np.linalg.solve(K,B)) for B in (I,J)]
    h = 1e-5
    Xn,Yn = [cmath.log(np.linalg.det(K+h*B)/np.linalg.det(K-h*B))/(2*h)
             for B in (I,J)]
    e = [abs(Xn-X), abs(Yn-Y), np.linalg.norm(t-.5*np.array([X,Y])),
         abs(X.real-1-T+R), abs(abs(X-1)**2+abs(Y)**2-1+2*A),
         abs(2*X/(X**2+Y**2)-1-u), abs(2*Y/(X**2+Y**2)-a)]
    err = np.maximum(err,e)
for label, value in zip(('I derivative','J derivative','field','power gap',
                         'disk','longitudinal load','Hall load'),err):
    print(label, value)
assert max(err[:2]) < 1e-8 and max(err[2:]) < 1e-12
for u,a in [(1j,0),(0,1),(0,-1),(1,0)]:
    t = np.linalg.solve((1+u)*I+a*J,I[:,0])
    r = t-I[:,0]
    T,R = np.vdot(t,t).real,np.vdot(r,r).real
    assert T == R == (.25 if u==1 else .5)
    print('u, a, transmitted field, T, R, A:',u,a,t,T,R,1-T-R)

# A linear probe only tests the average absorption. The two circular modes
# must be checked separately. Reject finite-sheet singularities at t=0.
def check_response(X,Y):
    radii = [abs(X-1+s*1j*Y) for s in (-1,1)]
    stronger = abs(X-1)**2 + abs(Y)**2 + 2*abs(((X-1)*Y.conjugate()).imag)
    assert abs(max(radii)**2-stronger) <= 1e-12*max(1.,stronger)
    assert X**2+Y**2 != 0
    u = 2*X/(X**2+Y**2)-1
    a = 2*Y/(X**2+Y**2)
    H = u*I+a*J
    hall_passive = np.linalg.eigvalsh((H+H.conj().T)/2)[0] >= 0
    assert (max(radii) <= 1) == hall_passive
    return (1-abs(X-1)**2-abs(Y)**2)/2, bool(hall_passive)

A, passive = check_response(1.5,.8j)
assert abs(A-.055)<1e-13 and not passive
print('Adversarial linear absorption:', A, 'passive for all inputs:', passive)
rng = random.Random(138)
false_accepts = 0
for _ in range(2000):
    X = 1+complex(rng.uniform(-1,1),rng.uniform(-1,1))
    Y = complex(rng.uniform(-1,1),rng.uniform(-1,1))
    A,passive = check_response(X,Y)
    false_accepts += int(A>=0 and not passive)
print('Unconstrained synthetic responses with A >= 0 failing circular tests:',false_accepts,'of 2000')
