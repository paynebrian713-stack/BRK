# 轴对称流涡量伸展的对数锐性与相位恢复障碍

v0.2 · 2026-11-29 · 可独立审阅的解析论文候选

## 摘要

对实值轴对称无散度 Schwartz 瞬时速度场，研究完整涡量伸展功在保留环量径向包络、完整方位涡量、轴向 Fourier 模长及指定范数后仍无法恢复的程度。证明三个指定 minimax 误差均为 sqrt(log K) 阶；增加全部径向平方重叠仍留下带符号障碍。显式 Gaussian 调和子午场与两尺度旋流给出相容见证，两个平方范数分别具有 mS+O(1) 渐近，Cauchy–Schwarz 比趋于1。结论属于静态场类；固定正环量上界的见证能量不统一有界。

本文是从 v0.1a、Freeze 1.0 及 NS-128/129 解析候选重建的新修订，非未取得的 v0.1b/EN 原件。完整证明尚未独立同行评审、未确认原创性、未完整 Lean 认证。来源与逐项复核见 [复核说明](manuscript-v0.2-audit-20261129.md)。

## 1. 对象、记录与主定理

在实值三维轴对称无散度Schwartz瞬时场上，使用归一化测度 dmu=r dr dz（完整物理dx/2pi），径向L²用r dr、轴向L²用dz。F=u^theta/r，Gamma=r²F，J=-F_z，Omega=omega^theta/r，U=u^r/r，V=U_z，L5=partial_rr+3/r partial_r+partial_zz。T(u)=∫u^theta(J_z U_r-J_r V)dmu。

W(r)=sup_z|Gamma(r,z)|，M=||Gamma||∞，lambda=(||F||₂||J||₂)^(1/2)，M1=(1+M)||u||₂，M0=(||J||₂+||Omega||₂)M1³。对0<eps<=1,K>1，X_(eps,K)要求旋流径向支撑[0,1/2]，Omega径向支撑[1,2]，M<=eps，lambda<=eps K，D_eps=eps(||J_r||₂+||J_z||₂)||Omega_z||₂>0。C_eps=T/D_eps。原记录
Pi=(W,Omega,|Fhat(r,k)|,N(u)),
N=(||u||₂²,M,M0,M1,lambda,||J_r||₂,||J_z||₂,||Omega_z||₂)，
Pi_Q=(Pi,(Q_R)_{R>0}), Q_R=∫_{r<R}|u^theta V|²dmu。
Fourier变换沿z，单位化。Pi包含实际完整Omega及全部指定标量，不增加位置/相位oracle。

定理1候选：存在绝对正c,C,K0（依赖一次固定的辅助剖面选择，但不依赖eps,K），对所有0<eps<=1,K>=K0，最坏恢复误差 inf_G sup_{u∈X}|C_eps(u)-G(Pi(u))|介于c sqrt(log K)与C sqrt(log K)之间；同阶结论分别对(|C_eps|,Pi)和(C_eps,Pi_Q)成立。G遍历记录像上的任意实函数。未声明(|C_eps|,Pi_Q)同阶下界。

定理2（保留原量词）：任给eta>0及固定0<eps<=1，存在K_S→∞及u_S∈X_(eps,K_S)使
|∫u_S^theta J_{S,r} V_S dmu|/(||J_{S,r}||₂ sqrt(Q_infty(u_S)))→1，
因此原liminf>=1-eta成立。这里给出的同一构造还满足上述极限为1。并有完全相同Pi_Q而T精确反号的配对见证。这加强原liminf>=1-eta的陈述，不改变原消费者。所有定理只针对瞬时场，不等于实际时间NS轨道、固定统一能量类、正则性对数判据最优性或爆破。


### 几何及符号约定

采用 omega=curl u，即 omega^theta=partial_z u^r-partial_r u^z。笛卡尔光滑轴对称场的 u^theta/r 与 u^r/r 均有轴正则延拓。由无散度条件直接计算 L5 U=Omega_z，J=-F_z。全空间分部积分给

T=∫J(omega^r U_r+omega^z U_z)dmu，omega^r=rJ，omega^z=2F+rF_r。

具体地，含 J_r 的项在 r 上分部积分产生 J(2F+rF_r)V+rFJ V_r，含 J_z 的项在 z 上分部积分产生 rJ²U_r-rFJ U_rz；后两交叉项因 V_r=U_rz 消去。r=0 的边界含 r²，Schwartz 衰减支付无穷远边界。此恒等式仅用于辨认完整消费者，主定理不假定 NS 时间演化。

## 2. 调和子午场与高斯包络

固定偶C_c^infty径向rho，rho=1于|r|<=1、=0于|r|>=2。令
q(s,z)=Re exp((s+iz)^2)=exp(s²-z²)cos(2sz)，
Y(r,z)=(2/pi)∫_0^pi sin²(theta) q(r cos(theta),z)dtheta，y=rho Y。
q_ss+q_zz=0；在r>0有
Y_rr+Y_zz=-(2/pi)∫sin⁴(theta)q_ss dtheta
=(2/(pi r))∫sin³(theta) partial_theta q_s dtheta=-3Y_r/r。
故L5Y=0。端点sin³消失。角积分对r,z光滑，关于r偶；在轴邻域q的解析偶幂展开给Y为r²的光滑函数，故五维径向提升与三维限制均轴正则。径向紧支撑及对任意有限阶导数的固定多项式乘Gaussian衰减给y为Schwartz。令b^r=-ry_z,b^z=2y+ry_r；笛卡尔写作b=(-x1 y_z,-x2 y_z,2y+x1 y_x1+x2 y_x2)。于是div b=0、omega^theta/r=-L5 y=Omega、U=-y_z、V=-y_zz。Omega在r<=1及r>=2为0。若Omega≡0，自然五维测度r³ dr dz上乘y积分得∫|grad y|²r³=0，与y(0,0)=1且衰减矛盾；若Omega_z≡0，由z衰减亦推出Omega≡0。因此固定||Omega_z||₂>0。V关于z偶，U_r关于z奇。

设b=1/2（此处b为截断外端点，不是子午速度），p(z)=1/4+z²。取显式
V_*(z)=exp(1/4-z²)(2+4p(z)),
D_*(z)=(1/2)exp(1/4-z²)(12+48p(z)+16p(z)²),
R_*(z)=exp(1/4-z²)[12(1+z²)+8(1+z²)³].
在|s|<=1/2，|s+iz|²<=p(z)且|s+iz|<=1+z²。复函数exp(w²)的2、3、4阶导数分别为(2+4w²)、(12w+8w³)、(12+48w²+16w⁴)乘exp(w²)。故|q_zz|<=V_*，|q_sszz|<=2D_*，|q_ssz|<=R_*。q_zz和q_z关于s偶，q_szz(0,z)=q_sz(0,z)=0。二阶Taylor积分余项及一阶余项给
|q_zz(s,z)-q_zz(0,z)|<=s² D_*，
|q_sz(s,z)|<=|s| R_*。
rho=1于r<=b，角平均的正权总质量1，故
|V-H|<=r²D_*，|V|<=V_*，|U_r|<=r R_*，0<=r<=b，H=-q_zz(0,z)=(2-4z²)e^-z²。
这些是实际构造的点态包络；不是把V-H界当作P03前件。D_*,V_*,R_*是固定非负多项式乘Gaussian，轴向平方可积；BV_*、z²H同样。常数对delta,eps,S,sigma一致。

A(z)=e^-z²，B(z)=-2ze^-z²=A'，B'=A''=-H。所有实际A、A'、A''、H、B、B''、z²H、所用包络与其有限多项式乘积属于L²(dz)，由Gaussian尾（任意多项式乘exp(-c z²)可积）直接得。令I_n=∫z^(2n)e^-2z² dz，I_0=sqrt(pi/2)；分部积分的边界项消失给I_n=(2n-1)I_(n-1)/4。于是||A||²=||A'||²=I0，m=||H||²=4I0-16I1+16I2=3I0>0。
A_l(z)=A(z/l)，l=delta^-4>0；实际换元||A_l^(j)||²=l^(1-2j)||A^(j)||² (j=0,1,2)。
|A_l|<=1，|1-A_l|<=z² delta^8，|1-A_l²|<=2 z² delta^8（1-e^-x<=x）。
这完成128的解析实际函数与包络目标，未声称完整Lean P03/128认证。

## 3. 径向预算与对数核心

a=1/4,b=1/2。选固定实偶光滑chi，0<=chi<=1、=1于|r|<=a、=0于|r|>=b。C0>=||chi||∞，C1>=||chi'||∞，0<delta<=a；S=-log delta。定义
f=chi/(r²+delta²)，g=-chi log(r²+delta²)/2，
e=g'+rf=-chi' log(r²+delta²)/2。
此处f,g仅是径向辅助函数，非原物理旋流记号。所有固定delta的因子光滑紧径向支撑；正半轴乘积空间中的L²归属合法。NS-127实际checked theorem只认证五项径向L²归属和预算：
delta⁴||f'||²<=2C0²+3C1²/16，
||e||²<=3C1²/8，
||r³f||²<=C0²/64，
delta^16||rf||²<=C0²/64，
||rg||²<=C0²/8。
直接解析复算见FREEZE §7.1；例如首项拆f'=chi'/(r²+delta²)-2rchi/(r²+delta²)²，平方和2倍及∫0^b4r³/(r²+delta²)^4<=delta^-4；e支撑[a,b]且|e|<=2C1；r³|f|<=C0r；delta^8|rf|<=C0 delta^6 r；r|g|<=C0 r|log r|<=C0。以上正半轴rdr界与真实回执规格一致。若在全实轴使用通用乘积引理，负半轴径向因子置零，radial测度不变。

另外I2^r=∫r(g')²、I3^r=∫r³ f²。在0<=r<=a有g'=-rf，两个积分共享核心
∫_0^a r³/(r²+delta²)² dr
=S+log a-1/2+(1/2)(log(1+x)+x/(1+x)), x=delta²/a²。
余项0<=...<=x<=1；环带[a,b]上f、g'一致有界，故分别I2^r=S+O(1)、I3^r=S+O(1)，两者不依赖待证残差。另有∫r⁵ f²<=C0²∫_0^b r dr=C0²/8。
||f||²<=C0²/(2delta²)；||g||²<=C0²∫_0^b r(log r)²dr<∞（对delta一致）。本稿独立复算核心积分与环带，不把历史126回执标成今天current。

## 4. 对齐残差与两个独立平方范数

gamma=c0 eps（c0>0固定，稍后选），sigma=±1，
F^sigma=gamma(f A_l+sigma g B)，u^theta=rF^sigma。
完整u=b_meridional+u^theta e_theta，旋流笛卡尔为(-x2 F,x1 F,0)，由偶径向chi/f/g及轴正则Schwartz；div=0，实际Omega保持§2固定对象。J=-F_z，j=J_r=gamma(-f' A_l'+sigma g'H)，h=u^theta V。实际恒等式
G=(j+sigma h)/gamma
=-f'A_l'+sigma eH+sigma rf A_l(V-H)+sigma rf(A_l-1)H+rg BV。
第五项无sigma。r>b各项全为0。五个实际逐点非负包络乘积：
(delta²|f'|,delta^-2|A_l'|)，(|e|,|H|)，(r³|f|,D_*)，(delta^8 r|f|,z²|H|)，(r|g|,|B|V_*)。
第一项重新分配delta²不改变乘积，轴向平方范数||delta^-2 A_l'||²=||A'||²。各因子真实L²，连续/可测，Tonelli与有限平方和界给实际G∈L²及
||j+sigma h||²<=gamma² C_R, (129.1)
C_R=5[(2C0²+3C1²/16)||A'||²+(3C1²/8)m+(C0²/64)||D_*||²+(C0²/64)||z²H||²+(C0²/8)||BV_*||²]。
这是原125.3有限乘积范数公式的实际解析实例；没有新的Lean调用或接受，不能把已经证得的通用引理自动当作实例形式证明。

独立j平方范数：A_l'奇、H偶，交叉项积分0，所以
||j||²/gamma²=||f'||²||A_l'||²+m I2^r=mS+O(1), (129.2)
第一项有界由delta⁴||f'||²预算及||A_l'||²=delta⁴||A'||²；第二项单独用§3核心与环带。

独立h平方范数：A_l,V偶，B奇，交叉项积分0，故
||h||²/gamma²=∫r³ f²[∫ A_l² V² dz]dr+∫r³g²[∫ B² V² dz]dr。
对r<=b，|∫A_l²V²-m| <= ∫|V-H|(|V|+|H|)+∫(1-A_l²)H² <= r²∫D_*(V_*+|H|)+2delta^8∫z²H²。
右侧固定积分有限。乘r³ f²后由∫r⁵ f²=O(1)、delta^8 I3^r=O(1)得第一项=mS+O(1)。第二项<=||rg||²||BV_*||²=O(1)。因此
||h||²=gamma²(mS+O(1)). (129.3)
两项独立O(1)加性误差，未从残差范数三角不等式产生O(sqrt(S))误差。所有常数对delta,eps,sigma一致。

## 5. 完整伸展与近饱和

极化 -2sigma<j,h>=||j||²+||h||²-||j+sigma h||² 给
-sigma<j,h>=gamma²(mS+O(1))。
对J及J_z分别由实际导数、||f||²=O(delta^-2)、||g||²=O(1)、||A_l'||²=delta^4 I0、||A_l''||²=delta^12 m及||B''||²有限，得到||J||₂+||J_z||₂=O(gamma)。对F有||F||²<=2gamma²(||f||²||A_l||²+||g||²||B||²)=O(gamma² delta^-6)。因此lambda<=C gamma delta^-3/2。
r²|f|<=C0、r²|g|<=C0 r²|log r|一致有界；A_l<=1、B有界，选足够小固定c0使M<=eps。Omega_z非零固定，且S充分大时||j||²>=gamma²mS/2>0。

完整T=∫u^theta J_z U_r dmu-<j,h>。由§2的|U_r|/r<=R_*在旋流支撑，或P02全空间||U_r/r||₂<=||Omega_z||₂/sqrt(8)，
|∫u^theta J_z U_r|<=M||J_z||₂||U_r/r||₂=O(eps gamma)=O(gamma²)
（c0固定）。故 T(u^sigma)=sigma gamma²(mS+O(1)) (129.4)。不能忽略第二方向伸展。Q_infty=||h||²；由独立渐近和残差得对充分大S
1-C/S<=|<j,h>|/(||j||₂ sqrt(Q_infty))<=1 (129.5)。
例如分子>=gamma²(mS-C1')，分母<=gamma²(mS+C2')，正分母由两独立渐近保证。定理2原任意eta版本随即成立，实际极限为1。

## 6. 三类恢复误差的上下界

上界对任意原X而非只对见证。对k≠0，v=Uhat(·,k)，A_k=partial_rr+r^-1 partial_r-k²，轴上v_r(0)=0，Schwartz边界。L5U=Omega_z。真实分部积分给
||A_k v+2v_r/r||_(rdr)²=||A_k v||²+8∫|v_r|²dr/r+2k²|v(0)|²。
故||A_kv||<=|k|||Omegahat||、||U_r/r||₂<=||Omega_z||₂/sqrt(8)（Plancherel）。
零阶 Hankel 取 H0v(s)=∫v(r)J0(rs)r dr，逆变换同型，故在 L²(rdr) 与 L²(sds) 间为等距；H0(A_kv)=-(s²+k²)H0v。由逆变换及CS：
|k v(r)|²<=k²||A_k v||²∫_0^∞ J_0(rs)² s/(s²+k²)² ds<=||A_k v||²/2。
其中核积分<=1/(2k²)，先得到 |kv(r)|²<=||A_kv||²/2<=k²||Omegahat||²/2；再轴向Plancherel给sup_r||V(r,·)||₂<=||Omega_z||₂/sqrt(2)；k=0对V无贡献。沿z FTC给∫ W²dr/r³<=2||F||||J||=2lambda²；分割r<=1/K及1/K<r<=1，得∫_0^1 W²dr/r<=eps²(2+log K)。由于旋流支撑r<=1/2，
|T|<=eps [sqrt((2+log K)/2)||J_r||+||J_z||/sqrt(8)]||Omega_z||。
故原三个归一化消费者均有G=0的C sqrt(log K)上界（K>=K0>1）。

对下界选S=(2/3)log K-C_*，delta=e^-S。C_*固定足够大使C c0 exp(-3C_*/2)<=1；K0固定足够大使delta<=a、S>=所有渐近阈值且S与log K同阶。对所有0<eps<=1均满足lambda<=eps K及M<=eps，D_eps正。|T|>=gamma²mS/2，D_eps<=C eps gamma sqrt(S)，故|C_eps|>=c sqrt(log K)，c独立eps,K。

反射见证F^-(r,z)=F^+(r,-z)但固定同一子午速度。W、Omega完全相同；实值Fourier反射给|Fhat^-|=|Fhat^+|逐径向频率；各实际范数不变，物理||u||²为子午和旋流正交平方和，故N全部相同。V偶给每个R的Q_R同值。J^-=-J^+(r,-z)，J_z^-=J_z^+(r,-z)，J_r^-=-J_r^+(r,-z)，U_r奇V偶，所以T^-=-T^+精确（不是只渐近）。Pi_Q完全相同，D_eps相同。任一G在同记录处至少一方误差>=|C_eps^+|；同时Pi是更粗记录，得到两种signed下界。

绝对值消费者另取F_L(r,z)=F^+(r,z-L)，固定同一子午速度。轴向平移保持全部Pi（真实空间范数、Fourier模、W不变，Omega固定），满足原X。固定delta及eps后，改变变量z→z+L，真实V,U_r随L→∞趋零，因r紧支撑及F及导数Schwartz可支配收敛，T_L→0。D_eps不变。选L足够大使|C_eps,L|<=|C_eps,+|/2，则同Pi的两绝对值差>=|C_eps,+|/2，任意G的最坏误差>=|C_eps,+|/4。Q_R不保证在平移下相同，所以不宣称(|C_eps|,Pi_Q)同阶下界。定理1三类上下界完成解析组合候选。

预算边界：固定eps下旋流物理能量||u^theta||²≥gamma² I3^r ||A_l||²（奇偶交叉为零），约gamma² delta^-4 S，随S增大不统一；M0也会增长。缩eps可以改变此物理预算，但归一化锐性不自动给固定eps、统一物理能量类的下界。此为静态相容场，不是同一真实NS父历史。本稿未宣称已有Palasek正则性对数指数最佳；原论文给出的自包含上界有经典先例，本文构造及指定记录的minimax下界仍待完整文献审查。


## 7. 文献定位与结论范围

[Palasek, arXiv:2610.29012v1](https://arxiv.org/html/2610.29012v1)，Lemma 3.2 与 4.1 已给柱面迹和 sqrt(log K) 伸展上界。本稿不主张该上界新颖；贡献候选是指定完整记录下、相容静态场中的定量恢复下界。

[Zhou, arXiv:2610.31435v1](https://arxiv.org/html/2610.31435v1)，§2 Lemma 3、§4 研究专门迹与平方旋流界；该稿自标研究证明草稿。它并不构成本稿三个 minimax 命题的外部认证。

[Bendory–Beinert–Eldar, arXiv:1705.09590v3](https://arxiv.org/html/1705.09590v3)，§3.1 讨论 Fourier 模长的平移与共轭反射歧义。这里逐径向的连续实值情形直接由 Fourier 公式证明；新颖性候选限于与完整伸展、全记录及对数级尺度的结合。

[Wei, arXiv:1508.03318v1](https://arxiv.org/html/1508.03318)，Lemma 2.1 为 U 的经典椭圆控制背景；其时间正则性结论不由本静态下界否定。

本稿只建立所声明静态对象与三个消费者的解析候选结果，不推出统一 M0 类锐性、abs+Pi_Q 下界、真实同父 NS 历史、5/4 判据最优性或 NS 奇异性结论。因旋流与 Omega 支撑分离，-4∫FJ Omega dmu=0，联合能量的另一项未被同时饱和。文献核查是定向比较，尚不足以确认原创性。

## 附录 形式证据的边界

NS-127 的五径向预算是当前局部形式证书，task lean_be87643e2483405aa942262b831b4add；其范围止于所列五个径向 L² 预算。NS-128/129 尚无完整形式接受，两次 Gaussian 目标准备分别因 Mathlib.olean 和 GaussianIntegral.olean 缺失停止。这是依赖构建阻塞，不是数学反例；本稿未创建替代假设或将通用乘积引理冒充完整实例证书。BRK 当前生产契约仍为周期瞬时场，不能与本整空间场类自动绑定。

显式误差常数、完整伸展与近饱和的统一尺度阈值见[补充推导](manuscript-v0.2-explicit-constants-20261129.md)。该补充不改变本文命题或证据等级。

P02 对原对象全类的轴端及 Hankel 规范化、P03 的解析径向展开与五维轴正则，详见[轴端复核](manuscript-v0.2-p02-p03-axis-audit-20261129.md)。这是内部解析补充，未替代外部同行审阅。
