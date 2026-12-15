"""Reproduce the saved values without external access. Energies in eV.
Source: Periodic Table of Elemental Peels v3.0, response-data, rows for charges Z-2, Z-1.
Row convention = charge, energy, quoted uncertainty, grade, source reference.
Both ionization thresholds for each element carry T (theoretical).
"""
from math import sqrt,pi
from itertools import product
N=137.035999177
H=27.211386245981
data={12:[[10,1761.8049,.001,'T','L21139'],[11,1962.663889,.000007,'T','L19200']],
      13:[[11,2085.97693,.00016,'T','L21139'],[12,2304.140359,.000012,'T','L19200']],
      14:[[12,2437.65805,.00017,'T','L21139'],[13,2673.177958,.000017,'T','L19200']]}
for z,(lo,hi) in data.items():
    b,h=lo[1]/H,hi[1]/H
    sigma=z-sqrt(2*b)
    hd=z*z/(1+sqrt(1-(z/N)**2))
    d=(h-b)/z-sigma
    dd=(hd-b)/z-sigma
    bounds=[(hi[1]+s*hi[2])/H/(z-sqrt(2*(lo[1]+t*lo[2])/H)) for s,t in product([-1,1],repeat=2)]
    assert abs((2*hd-z*z)-(hd/N)**2)<1e-12
    assert abs(2*z*d-(2*h-z*z-sigma*sigma))<1e-12
    print(z,h/sigma,'signed diff',d,'Dirac substitution',dd,'energy endpoints',min(bounds),max(bounds))
    if z==13:
        assert min(bounds)>N and d<0<dd
        print('Al offset ppm',1e6*(h/sigma/N-1))
    if z==14: assert d>0
def T(x):return (1+pi/(2*x))**-2
print('Graphene T and absolute shift',T(N),abs(T(N)-T(137)))
print('PASS')
