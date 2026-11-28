# NS-155：真实高源的双时钟遗忘、短物理滞后必要性与全局耗散年龄障碍

日期 2026-11-29；基准 main 1477a96e28a2e4a01a1113de7ecf491b82740f09。直接源 [NS-154](NS-154-matched-threshold-memory-20261129.md) blob 90405af8e071566bfc9b5a1077b7c1795fb36a34、[NS-152](NS-152-high-amplitude-source-20261129.md) blob 8e5d9b7a838e7fd6bbfc58b9b859fd835320550b、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md)、[NS-134](NS-134-pure-swirl-compression-reversal-20261128.md)、[NS-148](NS-148-separated-source-positive-work-20261129.md)。单一目标：检查154.9的实际长耗散年龄正功是否能由粘性遗忘独立支付。结果：真实传播的物理时间/接收长度双时钟界；任何固定正物理滞后之外的全部旧源功有限；在假设首次奇异时，长耗散年龄而任意短物理滞后的signed work承担临界正功；以真实正黏性纯旋流解族构造全局耗散年龄单独衰减的no-go（真实源标签及全空间阈值接收者，非任意漂移）。手工解析候选，未Lean、未独立同行复核、未确认原创性。未构造奇异解或否定初始阈值均空、同一局部载体/无限父史内的专门遗忘命题。

## 1. 冻结对象

同一真实三维全空间无外力光滑轴对称 NS，固定nu>0，正规紧区间[a,T]，轴正则、充分高阶Sobolev正则与衰减以保证原Hodge/实际传播/加权积分。若T_*<∞首次不能续解，以下先在T<T_*推导。物理归一化 dbar x=dx/(2pi)，轴对称积分r dr dz；截面 dA=dr dz；f=u^theta，F=f/r，Gamma=r²F，U=b^r/r，eta=omega^theta，Omega=eta/r，b为真实子午漂移，L5=partial_rr+3/r partial_r+partial_zz，A5=-L5。M=||Gamma(0)||∞有限，最大值原理保持。E0=||u(0)||²_2/2，Dphys(a,t)=nu∫_a^t||grad u||²<=E0。
H_l=(F²-l²)_+、H_k=(F²-k²)_+，固定l>=k>0。真实同漂移源标签Omega_{>l}零初生于a，源partial_z H_l；其实际径向Hodge恢复U_{>l}=H(r Omega_{>l})=-partial_z A5^-1 Omega_{>l}。匹配接收者由154.1–2定义，目标 W_{l→k}(a,t)=-∫_a^t∫ U_{>l} H_k r²dA du。N=∫F²r²dA，D_c=∫(r²|grad F|²+F²/2)dA，P_c=nu∫D_c；w_q=(|F|-q)_+，D_q=∫(r²|grad w_q|²+w_q²/2)dA，P_q(a,t)=nu∫_a^t D_q。同154，假设首次奇异则P_c(a,t)→∞；固定k下P_(k/2)/P_c→1。定义m_l(s)=∫|r partial_z H_l(s)|dA=||partial_z H_l(s)||_(L¹(dbar x))，为实际源的瞬时variation；固定正规区间m_l可积。真实物理传播S_b(t,s)及其收缩/Nash估计为152B。154.8–9采用全局耗散年龄 age_k(s,t)=P_(k/2)(a,t)-P_(k/2)(a,s)，取delta=nu²/(96sqrt2)，近期(age<=delta)绝对功<=P_(k/2)/6，长龄(age>delta)真实signed work/P_c的liminf>=1/2。本文保留这些源和接收者，不能将其他标量或AH记录直接替换它们。

## 2. 定理155A：真实传播的双时钟估计

对于出生时刻s，定义G_(s,t)=S_b(t,s) partial_z H_l(s)，t>s。对a.e. s，实际源在物理L¹及自然五维L²均合法（固定正规区间和正阈值；Lipschitz截断用弱链式法则）。由152B，
||G_(s,t)||₁<=m_l(s)，||G_(s,t)||∞<=C m_l(s)/(nu(t-s))^(3/2)。
Hodge核144.4适用于该真实标签；对三维|x-y|^-2核分割在距离sqrt(nu(t-s))，近项<=C sqrt(nu(t-s))||G||∞，远项<=C m_l(s)/(nu(t-s))。故
||H(rG_(s,t))||∞ <= C m_l(s)/(nu(t-s)).
同时154.8的H_k<=(4/3)w_(k/2)²、g_(k/2)=sqrt(r)w_(k/2)及Hardy给
∫ |H(rG_(s,t))| H_k(t)r²dA <=8 m_l(s) D_(k/2)(t).
令N_k^H(t)=∫H_k(t)r²dA<=N(t)。合并得
∫ |H(rG_(s,t))| H_k(t)r²dA
<= C m_l(s) min{D_(k/2)(t), N_k^H(t)/(nu(t-s))}. (155.1)
若D_(k/2)=0则接收者H_k=0。否则定义 L_k(t)²=N_k^H/D_(k/2)，双时钟比为nu(t-s)/L_k(t)²。这里L_k是全局接收者的有效二次尺度（不是空间支撑半径、实际粒子尺寸或AH热龄L），不能用它直接断言局域路径长度。

由154的m_l<=2sqrt2 D_(k/2)（l>=k），任意可测出生/接收对集合Q⊂{a<=s<t<=T}的绝对响应总量
<= (C/nu²)∫_a^T [∫_{s:(s,t)∈Q} min{1,L_k(t)²/(nu(t-s))} dP_(k/2)(a,s)] dP_(k/2)(a,t).
真实signed work用原Duhamel二重积分定义；在正规区间绝对积分由Hardy及有限P支付，Fubini及线性Hodge恢复合法（可先截断平滑源，再由能量与收缩传递）。这只是可用双时钟充分界，不提供耗散年龄衰减；不能以同一P在不同出生/接收对中被重复使用推断可消费物理容量。

## 3. 定理155B：固定正物理滞后可完全支付，短物理滞后长耗散年龄必要

固定tau0>0。若t-s>=tau0且t<T_*，则s<=T_*-tau0。记M_tau0=∫_a^(T_*-tau0)m_l(s)ds（若上端不晚于a则为0）。M_tau0有限，来自同一正规截点及实际有界时间段，不需在tau0↓0时统一有界。由155.1，
∫_{t-s>=tau0} ∫|H(rG_(s,t))| H_k(t)r²dA ds dt
<= C M_tau0/(nu tau0) ∫_a^T* N(t)dt
<= C M_tau0/(nu tau0) sqrt(2E0(T_*-a)Dphys(a,T_*)/nu)<∞. (155.2)
最后用N=∫f²dA<=||f||₂||F||₂，物理F角向梯度及时间CS。因而对同一假设奇异父解，154.9的长龄signed work中所有固定正物理滞后之外的部分（即使限制age>delta）有绝对统一上界。取delta=nu²/(96sqrt2)，对于每个固定tau0>0，
liminf_{T↑T_*} W_{ {age_k(s,t)>delta,0<t-s<tau0} }(a,T)/P_c(a,T)>=1/2. (155.3)
集合仅限实际因果出生/接收对。此为每个tau0分别的必要条件，不宣称所有实际源都在末端窗出生、存在统一正物理滞后、或某个单一空间点反复生成。证明不使用新的first-singular存在性假设。对不同tau0取极限须保留先固定tau0再T↑T_*的顺序。

## 4. 定理155C：全局耗散年龄单独衰减的真实NS障碍

精确命题。固定nu>0。存在常数c>0及一族真实全空间无外力光滑轴对称NS正规解，初值为光滑紧支撑纯旋流；每一成员有固定阈值l_n=4k_n>0、出生区间J_n=[0,b_n]及接收区间O_n=[c_n,d_n]，0<b_n<c_n<d_n。定义真实高源时间标签（非空间指定外力）
Omega_(J_n)(t)=∫_{J_n∩[0,t]} S_b(t,s)partial_z H_{l_n}(s)ds, U_(J_n)=H(r Omega_(J_n)).
W_n=-∫_{O_n}∫ U_(J_n)H_{k_n}r²dA dt，
m_n=∫_{J_n}m_{l_n}(s)ds>0，
p_n=P_(k_n/2)(c_n,d_n)>0，
A_n=inf_{s∈J_n,t∈O_n} age_(k_n)(s,t)=P_(k_n/2)(b_n,c_n)。
则
A_n/nu²→∞，nu W_n/(m_n p_n)>=c>0. (155.5)
可指定每条的初始物理能量精确E_*>0；环量初始sup在族内同一有限值（可选择任意小正上界）、l_n/k_n=4保持。故不存在仅依赖全局耗散年龄A_n/nu²的普适趋零因子omega（即使允许固定E_*,M,nu及阈值比进入常数），使所有该适用域的真实正功 W_n <= C m_n p_n omega(A_n/nu²)/nu。未否定可依赖绝对阈值和物理时间/空间尺度的其他界；固定E版本的阈值与物理时段按自然NS缩放变化。每条解为真实有限正规父解，成员不同；不要求NS-154§7的初始高阈值区域为空，不证明同父无限反馈，不声称对长龄总功所有其他标签无抵消。

### 4.1 一个真实正的较早出生标签：先热极限，后恢复非线性

在lift R5=(y,z)，r=|y|，取轴心相隔10的两个半径1球 A,B（轴向中心0及10），取B内较小球上的光滑非负径向对称旋流比剖面 V，max V=2，在某小球V=2，支撑在B内部正距离。取A中心附近小尺度epsilon的光滑非负剖面 D_epsilon=8 d(X/epsilon)，0<=d<=1，d在小球=1，支撑在单位球内，四维y旋转对称。另取单独的钟负载剖面 L_epsilon=d(X/epsilon)（max1）。其三维向量初值为r F e_theta，光滑紧支撑、散度零，可选d与V为光滑r²,z函数。这里数字为固定基准阈值1与4的剖面单位，随后乘rho形成真实阈值。

热传播E_t=e^(nu t Delta5)。令K=-partial_zz A5^-1。五维离对角核
K_0(X,Y)=3c5 (|y-y'|²-4(z-z')²)/|X-Y|^7
在B×A严格负。E_tau K的核=-partial_zz∫_(nu tau)^∞ (4πu)^(-5/2)exp(-|X-Y|²/(4u))du，在B×A随tau↓0一致趋K_0（积分下端正距离Gaussian控制），故可先取固定T>0足够小使整个0<=tau<=T、B×A核<=-kappa<0。还令E_t V在B内某固定紧小球上>=3/2全时0<=t<=T，且B外sup E_t V<1/16；后一项由初值支撑正距离及Gaussian尾，T缩小可达。设c=T/2，d_time=T。
再选epsilon足够小，使E_t D_epsilon在A外全0<=t<=T的sup<1/16，且t>=c时全空间sup<1/16（5D L¹-L∞热界，||D_epsilon||₁=O(epsilon^5)）。L_epsilon满足同样末端小性。上述常数有余量，可取初始剖面在足够小的球，使A/B空间距离固定。最后取0<b<c/3足够小，使L_epsilon的热演化在某固定非零测度半平面小域K_L上、b<=s<=2b时>=3/4（从初始连续性），并使H_4(E_s(D_epsilon+V))在A内、0<s<b有正的时空积分。
因此热基准 F^h=E_t(D_epsilon+V) 满足：在出生J=[0,b]，H_4(F^h)支撑于A（A外D<1/16且V热最大<=2）；在接收O=[c,T]，H_(1/2)(F^h)支撑于B，且H_1(F^h)在B内一子域正。热基准钟负载E_t L_epsilon全时<=1，末端O全空间<1/16，在[b,2b]上述区域>1/2。
热模型真实平方截断响应的径向场
U_J^h(t)=∫_0^b E_(t-s) K H_4(F^h(s))ds, t∈O
严格负于B，因所有源非负、核在B×A统一负且源积分>0。故热模型的W^h=-∫_O∫ U_J^h H_1(F^h)r²dA dt>0。此时还只是热基准，不能直接当NS反例。

恢复真NS：取rho>0充分小，真实基准纯旋流初值rho r(D_epsilon+V)e_theta，及单独负载真实初值rho r L_epsilon e_theta。由固定时间高阶Sobolev mild contraction（同134§4），两者在[0,T]存在真实正规解，u^rho/rho→线性三维热解于C_t H^m_3（取m足够大≥6），子午漂移b^rho=O(rho²)于该空间。F^rho/rho→相应5D热F于C_t C¹全空间及C_t L²_5；前者用轴正则径向除r的积分公式/Sobolev，后者∫F²r³dA=物理f²。阈值取k=rho,l=4rho。严格振幅余量给：基准的H_l出生仅在A，H_(k/2)接收时段仅在B，接收H_k仍非零；负载全时|F_L|<2rho<l，末端O的sup |F_L|<rho/8，并在[b,2b]的某小域保持|F_L|> (2/3)rho。可通过减小rho与略缩K_L实现，不令rho随后随复制数变化。

令G^rho=Omega_J^rho/rho²。实际零初生方程
G_t+b^rho·grad G-nu L5 G=1_J partial_z H_4(F^rho/rho)。
由H_4在有界区Lipschitz及F收敛，源密度收敛于L²_t L²_5（也可用固定支撑A）。热基准G^h由同一源密度极限生成，G^h∈L²_t H¹_5。对差用自然5D能量，∂z的源密度差由分部积分/Young，漂移差b^rho·grad G^h趋零于L²，lift div5 b^rho=2U^rho有界且趋零；得G^rho→G^h于C_t L²_5。真实Hodge恢复满足 ||U^rho_J/rho²-U^h_J||_(L²_3)<=C||G^rho-G^h||_(L²_5)，因为eta=rG、物理curl–gradient恒等式和|v^r/r|<=|grad v|（固定衰减/齐次H¹ Hodge分支）；等价地可用5D梯度界与四维径向Hardy。故用接收密度r H_1(F^rho/rho)在固定B的L²收敛得到真实W^rho/rho^4→W^h>0。固定一个足够小的非零rho，保留真实基准u^B与负载u^L，真实W_B>0。真实平方源截断的轴向导数弱链式法则足够，未假定阈值面光滑；源密度能量差避免导数的强一致收敛要求。这个基准允许出生初值已有高源；不是154的初始阈值空事件。

### 4.2 在同一真实有限父解内增加与该源无关的全局耗散年龄

对每个有限整数n，先固定n，再将n个u^L沿同一轴平移，取间隔D_sep→∞的中心 z_i=iD_sep（i=1,...,n），与基准u^B分离。近似解 u_app=u^B+∑_i u^L(t,r,z-z_i)，初值为其精确和。不可将u_app当真NS。其Leray方程误差R=P_Leray∑_{i≠j}(u_i·grad)u_j。固定n时各正则剖面的C_t H^m紧像可一致以紧支撑光滑函数逼近；不同平移乘积在H^{m-1}趋0，因此 ||R||_(L²_t H^{m-1})→0；sup ||u_app||_Hm≤C_n不依赖间隔。
对真实解与u_app差的高阶能量用标准H^m乘积、Young及Gronwall，初差0、误差小给 sup_[0,T]||u-u_app||_Hm→0，并以连续性/强解延拓保证整个[0,T]存在。具体可取差的平方能量 y，dy/dt<=C_(nu,m,n)(y+y²+||R||²_(H^{m-1}))，在y<=1 bootstrap即得；固定n后选足够大间隔，不声称高阶范数或间隔对n统一。所有向量初值纯旋流、光滑紧支撑、轴对称，实际解由唯一性保持轴对称。真实解记u^(n,D_sep)。

由高阶轴上除r公式，F与近似和一致C¹逼近；各单个F(t)在全时C¹及空间无穷远一致趋零（由高阶H^m时间紧像及轴正则），所以对固定n，通过增大间隔可使其他剖面在任一剖面邻域贡献任意小。更具体，取沿轴互不重叠的各个大slab覆盖各主支撑，其他剖面在该slab的尾各小于预先margin/n，所有slab外同样。严格阈值余量于是确保：在J时真实H_l仅支撑在原A（负载全时低于l，基准在A外低于l且有严格余量）；在O时真实H_(k/2)仅支撑在原B（所有负载均已低于k/2，基准在B外有余量）。即使扩散/压力具有非局部尾，也不是直接删除它们，而是由真解稳定性及阈值严格余量保证这些高区支撑。
在固定基准A/B，F^(n,D_sep)→F_B in C¹；因此实际出生密度H_l收敛于L²_(t,5)，其总variation m_n<=m^*（固定A、C¹一致界）。在接收O，P_(k/2)(O)<=p^*，固定B内C¹界、有限时间和r²权及阈值链式规则即可；同时P>0。常数m^*,p^*只依赖已经固定的基准（允许间隔按n选）。
实际标签的传播也要恢复：在基准自然5D能量空间比较Omega_J^(n,D_sep)与Omega_J^B。差方程的强迫是实际H_l密度差的∂z及 -(b^(n,D_sep)-b_B)·grad Omega_J^B；固定n时后者由局部一致收敛、漂移的全空间统一C_n界、grad Omega_J^B∈L²_(t,5)支配收敛趋0。自然5D能量中div5 b=2U的C_n界可用于合法性，不要求它跨n一致。得到C_t L²_5差趋零，再经Hodge L²_3界及实际接收rH_k在固定B的L²收敛，W_(n,D_sep)→W_B>0。故可为每个n选足够大的间隔，使W_n>=W_B/2，m_n<=m^*，p_n<=p^*。m_n>0、p_n>0也由正work及155.1保证。此处保留真实同一父漂移和整个实际高源出生密度，不是仅对局部指定外源造反例。

同时，每个负载在[b,2b]的平移K_L上，实际F^(n,D_sep)仍> (例如3/5)rho>k/2；K_L可取r>0且固定正截面面积。真实D_(k/2)>=∫w_(k/2)²dA/2，各K_L严格不交；因2b<c，可保证
A_n=P_(k/2)(b,c)>= n a_*，a_*>0
与n无关。钟负载不是高源标签，且接收时已经低于阈值，但其真实中间耗散仍计入全局age。于是nu W_n/(m_n p_n)>=nu W_B/(2m^*p^*)>0，完成155.5的未缩放版本，固定阈值与时间，但物理总能量随n增大。

### 4.3 固定物理能量和环量，保持全部临界比值

初值支持按大间隔严格不交，故初始能量E_n=E_B+n E_L，初始Gamma sup恰为基准/负载的最大值M_0（n>=1），可由rho选择任意小正上界；在真实NS演化中最大值原理保持该上界。指定E_*>0，令lambda_n=E_n/E_*，进行真实NS自然缩放
u'_n(t,x)=lambda_n u_n(lambda_n²t,lambda_n x).
相应k'_n=lambda_n² k,l'_n=lambda_n² l，J'_n=lambda_n^-2 J，O'_n=lambda_n^-2 O。E'_n=E_*精确，Gamma sup不变，源variation m_n、P_q（阈值同步）、signed W及age皆临界不变。故155.5在固定E_*和M_0、阈值比4的版本仍成立。未证明固定绝对阈值+固定能量同时下的反例；真实起始H_l非零，且远处负载总耗散不能认作当前接收者的局部耗散。该构造仅排除全局age作为统一遗忘时钟，不排除有实际局域carrier、初始阈值空或first-hit结构的更强PDE定理。

## 5. 真实遗忘的准确债务

对任何已停止出生的实际标签G（在b后齐次Omega方程），在物理L²测度下有
(1/2)(||G||₂²)' +nu(||grad G||₂²+∫|G(0,z)|²dz)=0.
若其范数在[b,t]非零，可定义自身衰减钟
C_G(b,t)=nu∫_b^t (||grad G||₂²+∫|G(0,z)|²dz)/||G||₂² ds，
则||G(t)||₂=||G(b)||₂ exp(-C_G(b,t))；若范数达零后则齐次唯一性给后续零。仅是标签自身的精确粘性余额。HLS及实际接收者给
∫|H(rG)| H_k r²dA <= C ||G||₂ ||f||₃||F||₂。
不能以全局P_(k/2)(b,t)/nu²下界C_G而不检查共同carrier；155C正说明全局耗散年龄可以被已消失的非源非接收者增加。也不能只证明标签L²变小就推出所有source birth cohorts总功有界，需要初生L²成本、真实相位和跨时间重复使用的预算。下一步应明确实际接收者所在区域与源标签之间的联合coercivity，而非替换为另一个全局时钟。

文献核查：本轮实际web检索 Gallay–Šverák, Remarks on the Cauchy problem for the axisymmetric Navier-Stokes equations, DOI10.5802/cml.25, https://cml.centre-mersenne.org/articles/10.5802/cml.25/（经典无旋流L¹机制）；Bahouri–Gallagher, On the stability in weak topology of the set of global solutions to the Navier-Stokes equations, https://webusers.imj-prg.fr/~isabelle.gallagher/armaNS.pdf 的检索文本§1.4为正交profile近似解/稳定性先例。本文仅使用固定有限复制数的高阶强解稳定性并给出残差证明，不声称完整profile theorem或复制法原创；未穷尽本轮带符号阈值和age反例先例。实际热核符号、阈值、稳定性和标签恢复构造需独立专家复核。

## 6. 证据、量纲、下一步

实际BRK state/contract/frontier同head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision1，19 candidates，五根未单独认证，consumers/payments/verified_results空。related-debt文本无匹配、joint-budget unknown无证书边、history real dynamics/infinite scale及mathematical bound mapping未建立。旧周期分支delta/stagnation仅启发。本轮未提交Lean/生产契约、未结清债务，完整成本未知。保留Ξ v0.13主桥XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01、当前XI-FIRST-SINGULAR-DISJOINT-GROWTH-01及真正PDE义务XI-SOURCE-ARRIVAL-TO-FIRST-HIT-COERCIVITY-01；中性NS151/AH适配no-go保持。本文不产生actual AH F_n crossing、M_n、B_n、L_n、reciprocal-Xi下界或统一Hall。静态128/129仍开放。

NS自然缩放F,k,l scale lambda²；m_l(s) scale lambda²（时间积分不变），N_k^H,P_c,P_k,W,age不变，D_q scale lambda²，L_k scale lambda^-1，t-s scale lambda^-2，E,Dphys scale lambda^-1；155.1/3/5量纲一致。固定正规a,T的所有临界耗散有限是合法性，不假设T_*极限有限。
五维：Object同一实际source birth label与全空间匹配阈值接收者；Recovery双时钟上界、固定物理滞后有限、真实正功no-go；Budget物理N时积分已支付，长龄短滞后未支付，全局age非共同carrier的独立耗散；History条件first-singular必要性与有限不同父解反例严格分开；Uniformity真实有限反例固定E、环量和阈值比例，绝对阈值同步缩放，未否定局部/initial-empty/cofinal的coercivity。手工解析未独立验收，不升级为Clay证明。

NS-156建议：不再寻找只依赖全局P的遗忘函数。固定实际高源时间标签和原H_k消费者，检查能否把源—接收者之间实际空间连接、局部接收耗散与标签自身粘性损失建立共同carrier的相对coercivity，或通过真实带符号反馈的局部能量取消实现独立物理上界。须能排除155C的远端负载，而非用新全局范数重写；明确初始阈值空及同父首次奇异的量词，不免费重切旧历史。若只能得到已知Serrin前件、纯代数账本或新未付范数，应停止并复审150—155，优先独立检查154.2/5、152B及本155C实际标签恢复，不将源到达与AH first-hit视为同一对象。
