import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as p
import numpy as np
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'svg.fonttype':'path','axes.spines.top':False,'axes.spines.right':False, 'axes.edgecolor':'#b4c4c8','xtick.color':'#425265','ytick.color':'#425265','axes.labelcolor':'#243955','axes.titlecolor':'#142b45'})
teal='#006e72';rust='#b54024';navy='#142b45'
f,(l,r)=p.subplots(1,2,figsize=(8.7,2.95),gridspec_kw={'width_ratios':[1,1.15]})
for ax in [l,r]:
 ax.grid(axis='y',color='#e1e9e9')
 ax.set_axisbelow(True);ax.tick_params(length=0,pad=5)
l.set_title('A    Where the powers cross',loc='left',weight='bold',fontsize=11,pad=9)
r.set_title('B    What distinguishes the sheets',loc='left',weight='bold',fontsize=11,pad=9)
x=np.linspace(0,2.5,401);T=1/(1+x*x)
l.plot(x,T,lw=2.7,color=teal);l.plot(x,1-T,lw=2.7,color=rust)
l.set_xlim(0,2.5);l.set_ylim(0,1);l.set_xticks([0,.5,1,1.5,2,2.5]);l.set_yticks([0,.25,.5,.75,1],['0','25%','50%','75%','100%'])
l.vlines(1,0,0.5,lw=1,ls='--',color=navy);l.scatter([1],[.5],color=navy,s=28,zorder=3)
l.text(1.35,.87,'Reflected',color=rust,weight='bold');l.text(1.25,.105,'Transmitted',color=teal,weight='bold')
l.set_xlabel(r'Hall magnitude  $|a|$')
r.set_xlim(0,1);r.set_ylim(0,1);r.set_yticks([0,.25,.5,.75,1],['0','25%','50%','75%','100%'])
r.plot([0,1],[0,1],lw=2.7,color=teal)
r.plot([0,.5],[1,.5],lw=2.7,color=rust,ls='--')
r.scatter([.5],[.5],color=navy,s=28,zorder=3)
r.text(.052,.58,'Twin',color=rust,weight='bold');r.text(.55,.305,'Ideal Hall',color=teal,weight='bold')
r.set_xlabel('Total transmission  T')
r.set_ylabel('Co-polarized fraction  p')
f.subplots_adjust(bottom=.22,top=.85,left=.069,right=.98,wspace=.44)
p.savefig('crossing.svg')
