#set document(title:"What the Turn Keeps", author:"Jeromie Beasley")
#let ink = rgb("#152e46")
#let sea = rgb("#006e72")
#let fire = rgb("#a33d25")
#let sans = "DejaVu Sans"
#let lab(body, col:sea) = text(font:sans, size:8.4pt, weight:"bold", fill:col, tracking:0.65pt,body)
#set page(paper:"us-letter",margin:(x:0.87in,top:.88in,bottom:.82in),
 header:context [#lab[OPTICS  /  OPERATOR GEOMETRY] #h(1fr) #lab(col:ink)[BEASLEY    ·    RESEARCH DRAFT] #v(3pt) #line(length:100%,stroke:.65pt+sea)],
 footer:context [#line(length:100%,stroke:.45pt+rgb("#bac9cc")) #v(2pt) #lab(col:ink)[WHAT THE TURN KEEPS] #h(1fr) #lab[15 DEC 2026     /     #counter(page).display("01")]])
#set text(font:"Libertinus Serif",size:11.75pt,fill:ink,lang:"en")
#set par(leading:.69em,justify:false,spacing:.78em)
#show math.equation.where(block:true):set block(above:10pt,below:10pt)
#show link:set text(fill:sea)
#let sec(n,t) = [#lab[#n] #v(6pt) #text(size:23pt,weight:"bold")[#t] #v(6pt)]
#let sub(t) = block(above:15pt,below:7pt)[#text(size:13.6pt,fill:sea,weight:"bold")[#t]]
#let note(title,body)=block(inset:10pt,width:100%,fill:rgb("#ecf5f4"),stroke:(left:2pt+sea),above:10pt,below:9pt)[#lab(title) #v(3pt) #body]
#let mini(body)=text(size:9.5pt,body)
#let th(body)=text(font:sans,size:8.7pt,weight:"bold",fill:white,body)
#let tb(..args) = table(stroke:(bottom:.35pt+rgb("#bdcfd0")),inset:5.1pt,fill:(x,y)=>if y==0 {ink} else if calc.odd(y) {rgb("#f1f6f6")},..args)
#let tr=math.op("tr")
#let Re=math.op("Re")
#let Im=math.op("Im")
#let diag=math.op("diag")
#let atan=math.op("arctan")
#let ar=math.op("arg")
#text(size:34pt,weight:"bold")[What the Turn Keeps] #v(4pt)
#text(size:16pt,fill:sea)[A sharp half-power test for the Hall response of a thin sheet] #v(8pt)
*Jeromie Beasley*  #h(8pt) #mini[Working manuscript 1.0  ·  Prepared with OpenAI assistance]

#sub[The question]
If half the light comes back and half gets through, can we tell which way the sheet turned it? A sheet with no Hall response can copy both power readings. Keep one signed polarization contrast, and the answer changes exactly where the two powers cross.

#sub[Abstract]
For a passive electric sheet between identical transparent media, we determine when a single incident polarization identifies the real antisymmetric part of the normalized sheet conductivity. Suppose absorption vanishes for that input and the transmitted diagonal contrast agrees with the ideal Hall law. At transmission $T >= 1/2$ these readings fix the real Hall component even with unknown anisotropy. For every $0<T<1/2$ we construct a lossless alternative with the same readings for both field signs. A co-polarized power fraction distinguishes the alternatives. We also give a two-beam reconstruction for complex isotropic Hall sheets and connect the result to a trace-log response and an ordered set of three analyzer readings.

#image("crossing.svg",width:100%)
#mini[*Figure 1.* In A the vacuum Hall model crosses at unit normalized conductance. In B the alternative has the same total power and signed diagonal contrast as the ideal sheet. The two give different fractions of transmitted light along the input axis. Curves are analytic.]

#note[WHAT 137 MEANS HERE][In the ideal vacuum model the balance point in conductance units is $1/alpha$. The measured coupling sets the location. The identification theorem holds without knowing its value. No experiment at 137 units or first-principles derivation of $alpha$ is claimed.]
#pagebreak()
#sec[01   /   MODEL][Which half are we measuring?]
At one frequency, take a local, infinitesimally thin electric sheet at normal incidence. There is no magnetic surface current, backing reflector or second incident beam. Use a common laboratory frame for both beams and time dependence $e^(-i omega t)$. The media on both sides have the same real positive wave impedance $Z$. The incident electric field is $e=(1,0)^⊤$ in units of its amplitude. Set
$ J=mat(0,1;-1,0), quad B=Z sigma_s/2, quad K=I+B. $
Passivity means $(B+B^dagger)/2 ⪰ 0$. It ensures $K$ is invertible since the real part of $v^dagger K v$ is at least $norm(v)^2$. The field jump in #emph[Light Keeps the Ledger] §8.7 [1], now applied to a tensor, gives
$ t=e+r, quad -r=B t, quad t=K^(-1)e. $
Write $t=(x,y)^⊤$. The power fractions are $T=norm(t)^2$, $R=norm(r)^2$ and $A=1-T-R=2 Re(t^dagger B t)$. Two further readings are
$ D=(I_(+45 degree)-I_(-45 degree))/T=(2 Re(overline(x) y))/T, quad p=abs(x)^2/T. $
Here $I_(plus.minus 45 degree)=abs(x plus.minus y)^2/2$ is relative to incident power. The sign of $D$ depends on keeping the two analyzer labels in order.
#sub[The vacuum calibration]
For $B=a J$ with real $a$, $t=(1,a)^⊤/(1+a^2)$. The polarization angle is $theta=atan a$ and
$ T=1/(1+a^2), quad R=a^2 T, quad D=2a T, quad p=T. $
For quantized sheet conductance $sigma_H=nu e_"el"^2/h$, $a=nu alpha$ in vacuum because $Z_0 e_"el"^2/(2h)=alpha$. Here $e_"el"$ is the elementary charge. This is the known thin-film Faraday law [2]. In a nonmagnetic medium of index $n$ on both sides, $a=nu alpha/n$. The crossing then shifts to $abs(nu)=n/alpha$.
#sub[Three distinct equal-power controls]
#tb(columns:(1.8fr,1fr,1fr,1fr,1fr),align:(left,center,center,center,center),th[Sheet load],th[T],th[R],th[A],th[D],
[Resistive $B=I$],[1/4],[1/4],[1/2],[0],
[Reactive $B=i I$],[1/2],[1/2],[0],[0],
[Hall $B=plus.minus J$],[1/2],[1/2],[0],[$plus.minus 1$])
The first row saturates Light’s absorption limit. The last two split power losslessly. In fact $B=i a I$ copies both Hall powers for every real $a$, with no rotation. A power sweep alone cannot distinguish them.
#pagebreak()
#sec[02   /   MAIN RESULT][A threshold for identification]
#note[THEOREM 1  /  ONE INPUT][Let $B$ be any passive complex two-by-two load in §1. Define its real Hall component by $h_R=Re(B_(12)-B_(21))/2$. Suppose $A=0$ for this input and $D^2=4T R$. If $T>=1/2$, then $h_R=D/(2T)$. For each $0<T<1/2$, these data do not in general determine $h_R$, even if the reversed sheet is the transpose and both field signs are measured.]
#sub[Proof on the transmitted side]
Continuity gives $2 Re x=1+T-R$. At zero absorption this reduces to $Re x=T$, so $p>=T$. The contrast satisfies
$ D^2 <= 4 p(1-p) <= 4T(1-T) quad "when" quad p>=T>=1/2. $
Equality forces $p=T$ and $x=T$ real. The first inequality is then sharp only when $y$ is real, giving $y=D/2$. Write $H=(B+B^dagger)/2$. Since $H ⪰ 0$ and $t^dagger H t=0$, we have $H t=0$. Taking real parts for real $t$ leaves only the real skew part of $B$ in $B t=e-t$. Thus $h_R J t=e-t$. The second component gives $h_R=y/x=D/(2T)$. This identifies one coefficient, not the whole tensor.
#sub[Counterexample on the reflected side]
Take $a=sqrt((1-T)/T)>1$, $s=plus.minus 1$, $b=1/a$, $M=1+b^2$, and $u=M sqrt(a^2-1)$. Compare
$ B_1=s a J, quad B_2=mat(i u,s b;-s b,0), quad t_2=1/(M+i u) vec(1,s b). $
Both loads are anti-Hermitian and transpose under $s mapsto -s$. Direct substitution gives $T_2=M/(M^2+u^2)=T$ and $D_2=2s b/M=2s a T=D_1$. Yet their real Hall components are $s a$ and $s/a$. Their co-polarized fractions are $p_1=T$ and $p_2=1/M=R$. The construction is at a single frequency and makes no broadband realization claim. This proves sharpness. #h(1fr) □
#sub[What to retain when the test is close]
On either side, adding $p=T$ to the zero-loss and contrast equalities restores the proof. At zero loss and $T>=1/2$, put $q=p-T$ and $epsilon=4T R-D^2$. Then $q(q+2T-1)<=epsilon/4$. At the crossing, $q<=sqrt(epsilon)/2$. This controls a power fraction. It gives no uniform error bar on an arbitrary hidden tensor. The exact theorem cannot be applied to noisy data by rounding absorption to zero.

#note[A NUMERICAL WITNESS][At 138 vacuum units, $a=1.00703465$ and $b=0.99301449$. Both sheets give $T=0.49649504$ and $D=0.99997543$ for the positive field. The extra reading is $p=0.49649504$ versus $0.50350496$. A difference of 0.701 percentage points distinguishes the pair in exact arithmetic.]
#pagebreak()
#sec[03   /   SOURCE AND RESPONSE][What the ledger leaves out]
The scalar sheet in Light supplies the boundary condition. The trace-log calculation in Gravity [3] supplies a way to interrogate the same boundary operator. FoFT [4] explains why a paired phase can disappear from a scalar sum. The following application uses a finite optical matrix. It makes no identification of gravitation with electrical conduction.

#sub[Two insertions into the same matrix]
Restrict to an isotropic Hall form $B=g I+a J$, with possibly complex coefficients. Write $b=1+g$. Choose a local logarithm and the entire spectrum in Gravity’s Theorem 26. For a perturbation $F$ the derivative of $L=log det K$ is $tr(K^(-1) F)$. In the two directions $I$ and $J$ this gives
$ X=partial_I L=(2b)/(b^2+a^2), quad Y=partial_J L=(2a)/(b^2+a^2), quad t=1/2 vec(X,Y). $
For real $g=0,a in RR$, $L=ln(1+a^2)=-ln T$. Changing $a$ to $-a$ preserves $L$ and reverses $Y$. The two eigenvalues $1 plus.minus i a$ have opposite phases. The real ledger is exactly the paired log of FoFT §6.1, with skew perturbation $a J$. For the ideal real sheet, $Y=D$. On the ideal positive branch $(dif L)/(dif ln a)=2R$, while $(dif theta)/(dif ln a)=sqrt(R T)$ peaks at the split. No continuous tuning of the Hall integer is needed to infer this derivative from the field.

#sub[One probe and all probes]
Continuity alone gives the following disk identity for $X=2x$, $Y=2y$.
$ Re X-1=T-R, quad abs(X-1)^2+abs(Y)^2=1-2A. $
Indeed, expanding the left side gives $4T-4 Re x+1$. This proves $A<=1/2$ for this geometry. For a real Hall pair the second coordinate is signed. The center is maximal absorption and the two points $(X-1,Y)=(0,plus.minus 1)$ are opposite lossless quarter turns in this disk.

For the isotropic complex model, circular polarizations diagonalize the sheet. Both modes must be passive. Their transmissions are $(X plus.minus i Y)/2$, so the stronger test is
$ abs(X-1+i Y)<=1 quad "and" quad abs(X-1-i Y)<=1. $
These inequalities follow by adding transmitted and reflected intensities for each circular input. Since the circular basis is orthonormal, they also suffice for passivity at this frequency.

#note[A FALSE POSITIVE][Take $X=1.5$, $Y=0.8i$. The linear input gives $T=0.7225$, $R=0.2225$ and $A=0.055$. One circular test has radius $1.3$, which requires gain. Positive absorption under one illumination cannot certify a passive device.]
#pagebreak()
#set par(leading:.60em)
#sec[04   /   THREE READINGS][Keep the labels on the light]
An ordered triple connects the three directions in the three-body paper, the triangle in Non-Normality, and the cubic in the vacuum disk [5–7]. The mathematical object shared by these examples is a threefold harmonic. Its physical meaning depends on what was measured.

#sub[The ordered record]
For stable illumination use three linear analyzers at $beta_j=j pi/3$, $j=0,1,2$. Denote calibrated intensities by $I_j$ and put $p_j=3 I_j/(2 sum_k I_k)$. In particular $p_0=p$ of §1. The first two normalized linear Stokes components are
$ U=2p_0-1, quad V=2/sqrt(3) (p_1-p_2)=D, quad w=U+i V. $
For a pure linear output $p_j=cos^2(theta-beta_j)$, so $w=e^(2i theta)$. For elliptical or partially polarized light $abs(w)<=1$ and these three readings alone do not recover circular polarization.

Put $q_j=2p_j-1$. Since $q_j=U cos(2beta_j)+V sin(2beta_j)$, multiplication gives
$ 4q_0 q_1 q_2 = U^3-3U V^2 = Re(w^3). $
This is the angular part of the disk’s cubic term. With the independent Bernoulli model of Atlas B103 [8], the third cumulant $sum_j p_j(1-p_j)(1-2p_j)$ equals $3 Re(w^3)/16$. For separate analyzer exposures this expression is just an algebraic contrast unless a counting model is supplied.

#sub[At the wall, the cubic is silent]
#tb(columns:(1.2fr,1fr,1fr,1fr,.8fr,.8fr),align:(left,center,center,center,center,center),th[Turn],th[0°],th[60°],th[120°],th[Cubic\*],th[D],
[+45°],[0.5000],[0.9330],[0.0670],[0],[+1],
[−45°],[0.5000],[0.0670],[0.9330],[0],[−1])
#mini[\* Cubic denotes $Re(w^3)$. Both sets of readings sort into the same list. The difference between the last two readings is largest precisely where the cubic vanishes. A zero also occurs at 15° and 75°, so the cubic cannot locate the wall by itself.]

#sub[When three really are needed]
With unknown brightness, pure linear polarization and no angle prior, two fixed linear analyzers cannot guarantee recovery. Invert their two independent projection rows on the two choices of relative amplitude sign. In general the two answers give different polarization lines. For example, brightness 1 at $+30 degree$ and brightness 3 at $-60 degree$ both yield $(0.75,0.75)$ at 0° and 60°. At 120° they give 0 and 3. The three labeled readings recover the brightness and the line modulo 180°. With known total power, just the diagonal pair suffices to read $D$.
#sub[Why a change of basis matters]
A related control uses a balanced two-path interferometer. For relative field $z$ and phase bias $phi$, the signed port contrast is $2 Re(e^(i phi)z)/(1+abs(z)^2)$. At $z=i$, zero bias gives 0 and a quarter-wave bias gives $-1$. Preserving the port order matters as much as measuring the magnitude. This is a separate apparatus with the same loss of a quadrature.
#pagebreak()
#set par(leading:.69em)
#sec[05   /   COMPLEX RESPONSE][One more look at the reflected beam]
Full polarization of the transmitted light need not settle the sign of a complex Hall response. A second beam can supply the missing reference. Here the output fields are coherent Jones vectors. The reflected and transmitted analyzers must use the same lab axes, common incident normalization and a consistent convention for circular polarization.

#sub[Reconstruction without an absolute optical phase]
For $B=g I+a J$ define the two within-beam correlations
$ C_t=overline(x)y, quad C_r=overline((x-1)) y, quad P=abs(y)^2. $
Each correlation is obtained from its diagonal and circular analyzer differences. For a Jones pair $(u,v)$ the real and imaginary parts of $overline(u)v$ are, respectively, the differences of $abs(u plus.minus v)^2$ and $abs(u minus.plus i v)^2$ divided by four, taking the upper sign first. No interference between separate beams is required.

*Proposition 2.* If $P>0$, the two correlations determine the complex transmitted vector, and thereby the sheet coefficients, provided the sheet model holds.
$ y=C_t-C_r, quad x=overline((C_t)/y), quad g=x/(x^2+y^2)-1, quad a=y/(x^2+y^2). $
*Proof.* The crossed field is continuous across the boundary. The two co-polarized fields differ by the incident amplitude 1. Subtraction therefore recovers $y$ in the incident phase convention. Solving $(I+B)t=e$ gives the stated inverse. The denominator is a sum of complex squares, distinct from the power $T$. The finite model requires $x^2+y^2 != 0$. At $P=0$ the phase recovery divides by zero. Near that limit it is sensitive to measurement errors.

#sub[An exact passive pair]
For sign $s=plus.minus 1$ take $g=(5-4i s)/3$ and $a=(2s+4i)/3$. Both are passive since $Re g>=abs(Im a)$. Direct substitution gives
$ x=(2+i s)/5, quad y=(-s+2i)/10, quad T=1/4, quad R=9/20, quad A=3/10. $
The entire transmitted polarization record agrees, with $P=1/20$ and $C_t=i/10$. Yet $Re a=2s/3$. One additional reflected quadrature distinguishes them because $C_r=(s-i)/10$.

#note[CHECK THE INSTRUMENT FIRST][Require both measured crossed powers to equal $abs(C_t-C_r)^2$, check $2 Re x=1+T-R$, and test both circular modes from §3. A failed check can signal unequal calibration, a substrate, depolarization or an invalid sheet model. Do not assign it to a change in the fundamental constant.]
#pagebreak()
#sec[06   /   A SCALE TEST][The constants that survive a moved wall]
The location of the crossing and the shape of the response are different questions. In the ideal vacuum model, the low-energy CODATA 2022 value $1/alpha=137.035999177(21)$ [9] gives the following calculation. No row represents a new measurement.
#tb(columns:(1.25fr,1.1fr,1.1fr,1.2fr,1.1fr),align:(left,center,center,center,center),th[Hall units],th[Returned],th[Passed],th[Turn],th[Contrast D],
[136],[49.6206%],[50.3794%],[44.7826°],[0.99997121],
[*137*],[*49.9869%*],[*50.0131%*],[*44.9925°*],[*0.99999997*],
[Continuous wall],[50%],[50%],[45°],[1],
[138],[50.3505%],[49.6495%],[45.2008°],[0.99997543])
At 137 the sign contrast is nearly maximal, but its slope vanishes at balance. Keep $T-R=0.00026273319$ to register the small miss. The continuous wall is an interpolation parameter. Integer Hall steps do not attain it.

#sub[Two integrals from one sweep]
Use an independent continuous positive dial $s$ with $x=abs(a)=c s^m$, $c,m>0$, and stop at $s_★ = c^(-1/m)$. Write $H=-T ln T-R ln R$ for the entropy in nats of the two power fractions. No thermodynamic or entanglement interpretation is needed.
$ integral_0^(s_★) abs(theta) dif s/s = G/m, quad integral_0^(s_★) H dif s/s = pi^2/(12m). $
*Proof.* Substitute $dif s/s=dif x/(m x)$. FoFT Appendix D, Eq. 18 gives $integral_0^1 (atan x)/x dif x=G$, Catalan’s constant. Set $L=ln(1+x^2)$. Then $H=L-2R ln x$ and $dif L=2R dif x/x$. Integration by parts cancels the boundary term and gives
$ integral_0^1 H dif x/x = 2 integral_0^1 L dif x/x = sum_(k>=1) (-1)^(k+1)/k^2 = pi^2/12. $
The integrated series is absolutely summable. This argument differs from FoFT Eq. 10, which uses a spectral weight. The two values coincide under different measures. Replacing the inverse coupling by 137, 137.035999177 or 200 moves the balance point while leaving both integrated records unchanged at fixed exponent.

#note[A TEST THAT CAN FAIL][The ratio of the entropy integral to the absolute turn integral is $pi^2/(12G) approx 0.8979235013$, independent of scale and exponent. A finite sweep needs a lower-tail estimate. Defining the dial from $sqrt(R/T)$ would build part of the answer into the test. A discrete sequence of Hall plateaus is not a continuous sweep.]
#pagebreak()
#sec[07   /   EVIDENCE][How to try to break the result]
#sub[What existing measurements can resolve]
Nair et al. [10] report visible transmission of about 97.7% for suspended graphene, accurate to about 0.1 percentage point. For the scalar optical conductivity $e_"el"^2/(4 ℏ)$, the Light boundary law gives $T=(1+pi alpha/2)^(-2)=0.97746293$. Replacing the inverse coupling by exactly 137 moves $T$ by just 0.00000582. This experiment checks the scale of a scalar sheet response. Its quoted accuracy cannot distinguish those two inputs.

Wu et al. [11] infer $1/alpha approx 137.9$ from combined Faraday and Kerr data under their film geometry. That is a different inversion at lower filling factors. Existing complex conductivity retrieval in circular channels [12] also supplies a benchmark. None of these results measures a crossing between 137 and 138 units. We do not assume a material can reach those plateaus in the required regime.

#sub[A near miss from the last two electrons]
Elemental Peels [13] defines $S=(h-b)/Z$ and $sigma=Z-sqrt(2b)$, with $Z$ now atomic number and $h,b$ the last two binding energies in hartrees. Hence $2Z(S-sigma)=2h-Z^2-sigma^2$. In a point-nucleus, infinite-mass Dirac ground-state model, $h_D=Z^2/(1+sqrt(1-(Z alpha)^2))$ gives $2h_D-Z^2=(alpha h_D)^2$. At a positive crossing in that approximation $h_D/sigma=1/alpha$.

The archived aluminium ratio $h/sigma=137.038384$ misses the CODATA inverse by 17.4 parts per million. With the tabulated $b$ held fixed, replacing $h_D$ by the table value changes $S-sigma$ from $+0.00000585$ to $-0.00117707$. Silicon gives $+0.00346508$ in the table. Both inputs for each element are theoretical. The residual changes which side aluminium occupies. These values cannot independently determine $alpha$.

#sub[A proposed optical check]
+ Calibrate the empty path, detector gains, incident power, analyzer angle and handedness in both beams. Record substrate, frequency, field and uncertainty before inversion.
+ Capture $R,T$ and labeled analyzer powers for both field directions. Use a scalar reactive control, a dissipative control and a deliberately anisotropic sample. Retain the circular readings for the complex test.
+ Test energy closure and both circular passivity bounds. Compare the ideal and alternative predictions for $p$ before using it to select either. Report residuals with propagated uncertainties, including all inconclusive cases.

If loss, anisotropy or unequal embedding invalidates an assumption, fit or test that broader model separately. A failed sheet model is not evidence for a varying fundamental constant.
#pagebreak()
#sec[08   /   RECORD][Sources and reproducibility]
#sub[Checks in the companion package]
#tb(columns:(1.15fr,2.7fr),align:left,th[Program],th[Scope and observed result],
[`wall.py`],[4,004 ideal and alternative sheet solutions, maximum residual $4.45 times 10^(-16)$ or smaller. Also 10,000 random lossless tensors, 17,999 polarization angles and nine scale sweeps.],
[`sheet_verify.py`],[10,000 real and 10,000 complex tests. Maximum complex coefficient error below $4 times 10^(-14)$. Includes the two passive sign alternatives.],
[`probe_disk_verify.py`],[2,000 passive sheets plus 2,000 unconstrained trials. Of the latter, 337 passed the mean absorption test while failing a circular bound. This count depends on the sampling distribution.],
[`atom.py`],[Printed atomic inputs, assumed conversion, the signed correction and comparison to the inverse coupling.])
#mini[Run `python run.py` from the extracted source folder with the dependencies in `requirements.txt`. The numerical checks exercise the formulas on synthetic cases and saved inputs. They are not experimental validation. No Lean certification of these extensions or literature-priority claim is made.]

#sub[Primary sources and prior work]
#let ref(n,url,txt) = block(above:4.2pt,below:4.2pt)[#grid(columns:(24pt,1fr),text(size:9.65pt,fill:sea,weight:"bold")[#n],text(size:9.85pt)[#link(url,txt)])]
#let zen(n,id,txt)=ref(n,"https://zenodo.org/records/"+id,[#txt · Zenodo #id])
#zen(1,"23043570")[J. Beasley. Light Keeps the Ledger, research ed. 7.2, §§8.6–8.7, Eqs. 8.10–8.14.]
#ref(2,"https://arxiv.org/abs/1108.3858")[W.-K. Tse and A. H. MacDonald. Magneto-Optical Faraday and Kerr Effects in Topological Insulator Films and in Other Layered Quantized Hall Systems, Eqs. 26–31. arXiv:1108.3858.]
#zen(3,"22959910")[J. Beasley. The Ledger Outlives the Metric, ed. 6, §16, Thm. 26, Eq. 27 and §17.]
#zen(4,"21860370")[J. Beasley. Foundational Operator Field Theory on Stratified Manifolds, v2, Thm. 6.2, Remark 6.3 and Appendix D, Eq. 18.]
#zen(5,"22080702")[J. Beasley. The Three-Body Problem, Operator-First, Eq. 1.]
#zen(6,"23787997")[J. Beasley. Non-Normality Is Connection Energy, §8, Eqs. 55–58.]
#zen(7,"24040319")[J. Beasley. Decay and Direction on the Vacuum Disk, §3, Thm. 2.]
#zen(8,"23590925")[J. Beasley. The Operator-First Atlas, card B103, independent transmission model.]
#ref(9,"https://physics.nist.gov/cuu/Constants/Table/allascii.txt")[NIST. 2022 CODATA recommended values, inverse fine-structure constant and Hartree energy.]
#ref(10,"https://arxiv.org/abs/0803.3718")[R. R. Nair et al. Universal Dynamic Conductivity and Quantized Visible Opacity of Suspended Graphene, p. 3. arXiv:0803.3718.]
#ref(11,"https://arxiv.org/abs/1603.04317")[L. Wu et al. Quantized Faraday and Kerr rotation and axion electrodynamics of a 3D topological insulator, Eq. 5. arXiv:1603.04317.]
#ref(12,"https://arxiv.org/abs/1904.08028")[B. Cheng et al. Magnetoterahertz Response and Faraday Rotation from Massive Dirac Fermions, supplementary notes 1–2. arXiv:1904.08028.]
#zen(13,"25167943")[J. Beasley. Periodic Table of Elemental Peels, last-two-electron comparison. Numerical inputs from the saved v3.0 table.]
#v(3pt)
#mini[*Provenance.* Research direction and earlier works by Jeromie Beasley. OpenAI assistants helped develop the extensions, draft the text and check calculations. Author review and outside verification remain pending. No claim of priority is intended.]
