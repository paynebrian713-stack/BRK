# NS-139：强压缩完整事件与部分耗散补偿的统一支付障碍

2026-11-28（研究日期）。数学基准 347b5ea0490441c2bac40b6df53397caf2a92850；归档基准 9e8e8bed53393d449eaaa0e25afe191b6485a748，保留 AH 并发成果。接续 [NS-138](NS-138-local-compensated-compression-20261128.md) §5、[NS-137](NS-137-receiver-succession-net-compression-20261128.md)、[NS-135](NS-135-heat-memory-dissipation-budget-20261128.md)。本轮目标实现完整真实被动单事件 J(xi)>0。结果为手工解析证明，依赖经典 Euler/NS 无旋流整体适定性、有限时间稳定性和 NS 大时间衰减；未新增 Lean 或数值执行、未独立同行复核或穷尽首创性审查。

## 1. 实际证据、对象、结论

BRK 实际回读：NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 core debts 开放、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add verified-lemma/current=true，fingerprint 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；仅五项径向 L² 预算，不覆盖本稿。delta、trajectory、stagnation、recommendation history 已刷新；旧 periodic-probe 软停滞信号不否定本轨。related-debt 无匹配，relation unknown；history、budget mapping、consumer binding 未建立；无生产账本写入，成本未知。

实际检索来源：Choi, Stability of Hill's spherical vortex, CPAM, DOI 10.1002/cpa.22134（显式有限能量行波/紧支撑相对涡量）；On the Optimal Rate of Vortex Stretching for Axisymmetric Euler Flows Without Swirl, DOI 10.1007/s00205-025-02103-1，§1.2（经典整体适定性）；Global axisymmetric solution to the 3D incompressible anisotropic Navier–Stokes equations, https://www.sciencedirect.com/science/article/pii/S0021782425001515 （经典各向同性无旋流背景）；Decay rates of small global solutions to the Navier–Stokes system in scaling invariant homogeneous Besov spaces, DOI 10.1007/s00208-026-03325-8，§1.1（Wiegner 等经典能量衰减）；Schonbek–Wiegner, On the decay of higher-order norms of the solutions of Navier–Stokes equations, DOI 10.1017/S0308210500022976（高阶衰减）。本稿只调用经典结果，不声称这些文献已证明下述新组合，未逐篇审完整证明或确认新颖性。

记 f=u^theta，F=f/r，U=u^r/r，N=∫f²drdz，D_c=∫(r²|grad F|²+F²/2)drdz，P=-∫UF²r²drdz，S=∫P/N，D_log=nu∫D_c/N；N'+2nu D_c=3P。NS-135 分解 U=U_H+R，U_H 为实际 F² 的无漂移热-Hodge 响应，L_R=-3∫∫R f²/N，Z_R=L_R-D_log。本文 HilI 速度记 v_Hill，勿与 U_H 混淆。共同角向常数抑制，物理 E 使用一致三维范数。

**定理139A**：任意 nu>0、C>0，存在光滑紧支撑无旋流轴对称三维初值、其真实全局无旋流 NS 背景及非零非负光滑紧支撑实际被动旋流初值，使对应 n(t)>0、n(t)→0、∫||U_v||∞<∞，且 nu∫_0^∞ d>C n(0)。其中 p=-∫U_v F_p²r²，n=∫F_p²r²，d=D_c(F_p)，n'+2nu d=3p。C=1 已足够实现 NS-138 正 J。

**推论139B**：任意固定 E,T,nu,M,eta>0、0≤theta<2，存在真实光滑轴对称无外力 NS 解于[0,T]，初始物理 E 精确，nu∫||grad u||²≤E，0<N0<eta、||Gamma0||∞<eta、nu∫D_c<eta，却 Z_{R,theta}(T)=L_R(T)-theta D_log(T)>M。theta=1 即原消费者。否定的是统一上界类上的控制，不否定依赖精确额外临界数据的估计；每个有限 M 用不同初值，不是无限同父 first-singular 或爆破。

## 2. 有限耗散足以完成全时符号

若 n→0 且 ∫||U_v||∞ 有限，原被动质量估计（见§5）给 n 有界、∫|p|、∫d 有限。因此
3∫_0^∞ p=2nu∫_0^∞d-n0。
若有限时间内 nu∫d>n0，则全时 3∫p>n0，NS-138 §5 的 J(xi)/xi→(3∫p-n0)/2>0；不需要控制后续 p 的符号，只需补全 n∞=0 与绝对归一化压缩可积。

## 3. 局部应变的显式耗散

五维坐标 X=(y,z)，r=|y|，考虑 B=(-y,2z)，U=-1，扩散系数1；G_t+B·grad G=Delta_5 G+2G。这是局部模型，非有限能量 NS 背景。
G0=exp(-r²/(4R0)-z²/(4Q0))，G=a(t)exp(-r²/(4R)-z²/(4Q))，
R=1/2+(R0-1/2)e^(-2t)，Q=(Q0+1/4)e^(4t)-1/4，
a=(R0/R)^2(Q0/Q)^(1/2)。
直接代入：R'=1-2R，Q'=1+4Q，a'/a=2-2/R-1/(2Q)。
n_G=∫G²r²drdz，d_G=∫(r²|grad G|²+G²/2)drdz；
n_G/n_G0=(R0/R)^(5/2)(Q0/Q)^(1/2)，d_G/n_G=5/(4R)+1/(4Q)（r² 加权平均 r²=3R，z² 平均 Q，∫G²/∫r²G²=1/R）。固定任意 finite T_*≥1，R0=e^(2T_*)/2，Q0=1/4。在[T_*-1,T_*]，R≤(e²+1)/2，Q≤e^(4T_*)/2，故
∫_0^T_* d_G/n_G0 ≥ 5 e^(3T_*)/[2 sqrt(2)(e²+1)^(7/2)]。
T_*=5 时此界>4（用 2<e<3、sqrt2<2、10^(7/2)<4000 即足够）；一般可任意大。为任意指定 C 选有充分严格余量的有限 T_*。先选择有限紧子区域 K away from r=0，其耗散积分已>所需阈值（非负积分穷尽）。截断 Gaussian 初值为非负光滑紧支撑旋转不变 G0，初始 n 收敛；自然五维 L² 能量和线性漂移散度常数控制 C_tL²∩L²_tH¹ 差，故在 K 恢复严格耗散余量。对时变 a_E(t) 接近 -1 的线性漂移 (a_E y,-2a_E z)、势 -2a_E，采用同样差分估计：强迫由系数差乘 |X|grad G、G 控制，参考常应变解在有限时间 Schwartz。故存在所需 eta>0，sup|a_E+1|<eta 时在 K 保留严格余量。

## 4. 真实强压缩背景恢复

### 4.1 Hill 显式 Euler 行波与轴线轨道

令 c=2/3，s=r²+(z-ct)²，psi_Hill=5/6-s/2 (s≤1)，=(1/3)s^(-3/2) (s≥1)。v^r=-r psi_z，v^z=2psi+r psi_r，Omega=-L5 psi=5 1_(s<1)。两侧 psi 与一阶导数匹配，速度连续且分段导数有界，因此全局 Lipschitz、有限物理 L²（远场 O(|x|^-3)），无界面 Dirac 涡量。内部 zeta=z-ct，U_Hill=zeta，v^z-c=1-2r²-zeta²；相对法向 r v^r+zeta(v^z-c)=zeta(1-s)，故界面物质输运，Omega_t+v·grad Omega=0 分布成立，恢复无旋流 Euler（等价涡量方程及衰减 Hodge）。这是幅度5的经典 Hill 涡旋。轴线 r=0 的 zeta'=1-zeta²；初始 zeta=-1+eps0 使固定[0,T_*]上 zeta 任意接近 -1，同时每个固定 eps0>0 的轨道始终严格在内球，具有正最小边界距离。绝不在界面上直接读取梯度。

### 4.2 光滑逼近：必须恢复一阶速度梯度

取 0≤Omega_j≤5 的光滑球形相对涡量，等于5 于 |x|≤1-1/j，等于0 于 |x|≥1+1/j，趋 5 1_B。初始 psi_j 为五维 Newton 势，球径 rho 的导数 psi'_j(rho)=-rho^-4∫_0^rho Omega_j(s)s^4 ds；显式积分、轴正则与远场 O(rho^-3) 给初始 v_j→v_Hill 于物理 L²。每个 v_j 光滑 H^k、无旋流、紧支撑涡量，经典无旋流 Euler 全局适定性适用。

在固定[0,T_*]，相对能量 d||v_j-v_Hill||²/dt≤2||grad v_Hill||∞||v_j-v_Hill||²，分部积分由 Lipschitz、有限能量与实际 Euler 方程合法，故 C_t L² 收敛。为获得统一速度空间模量：Omega_j 的物理 L¹,L∞ 因输运不变；设 S_j(t) 为涡量支撑的包围球半径，则 ||omega_j||₁≤S_j||Omega_j||₁，||omega_j||∞≤S_j||Omega_j||∞。三维 Biot–Savart 的近远分割给 ||v_j||∞≤C||omega_j||₁^(1/3)||omega_j||∞^(2/3)≤C S_j，故 S_j(t)≤S_j(0)e^(Ct)，固定时段统一。omega_j L^p 均统一；CZ 梯度 L^p (p>3) 和 Morrey 给统一 Hölder 控制，结合 L² 收敛得 C_t L∞ 收敛。Hill 同样 Lipschitz。流映射及逆的统一接近由与 Lipschitz Hill 的轨道差 Gronwall（正向/反向）给出。

选定轴线轨道的一个有正厚度的紧管道，闭包在移动球内且与界面正距离。Hill 逆流映射在该紧管道的初值像离单位球边界正距离。对 j 大，逆流接近保证同一管道内 Omega_j=5，因此 omega_j=omega_Hill（物理 omega=r Omega e_theta）。速度差无散度、无旋度，逐时空间调和；在略小管道的内部椭圆估计 ||grad(v_j-v_Hill)||∞≤C_K||v_j-v_Hill||₂ 给 C¹ 恢复。实际 v_j 轴线轨道随流映射接近，轴上 U=partial_x1 v_1，故沿轨道 U_j→U_Hill 一致。固定足够精确 j；初始 psi_j 的远场幂次衰减允许以大半径光滑球截断流函数，在任意固定 H^k 中逼近初始速度，保持散度零、轴正则、无旋流，取得真正 C_c^∞ 物理初值。标准光滑 Euler 有限时间连续依赖（在固定高阶正则轨道上差分能量）保持 C¹ 与轴线轨道。于是得到实际光滑 Euler v^E，sup_[0,T_*]|a_E+1|<eta，a_E=U_E(t,0,z_E(t))。

### 4.3 正黏性和真实被动接收者

同初值的无旋流 NS v^mu，mu>0，全局光滑。固定 Euler 正规区间，标准高阶差分能量（强迫 mu Delta v^E，黏性非正，Euler 高阶界固定）给 v^mu→v^E 于 C_tH^k（k 可取足够大），故真实轴线轨道 z_mu→z_E，梯度一致收敛。先固定 Euler 初值再令 mu→0，不能交换与 j/eps0/T_* 的极限。

在该实际 v^mu 上解被动 F_t+b·grad F=mu L5 F-2UF，初值 F_p^mu(0,r,z)=G0(r/sqrt(mu),(z-z_mu(0))/sqrt(mu))。其旋流速度 rF_p e_theta 光滑紧支撑，线性方程全局逐紧时段 Sobolev 解。移动扩散坐标 G_mu(t,y,Z)=F_p^mu(t,sqrt(mu)|y|,z_mu(t)+sqrt(mu)Z)。扩散变为 Delta_5；漂移 B_mu=(v^r/sqrt(mu)e_y,(v^z-dot z_mu)/sqrt(mu))，势 -2U_mu。轴上 v^r=0、partial_r v^z=0、partial_z v^z=-2U；故在紧空间区域一致 B_mu→(a_E(t)y,-2a_E(t)Z)，U_mu→a_E(t)。全局 |B_mu|≤C|X|（轴线中心速度相减与统一 C¹），div_5 B_mu=2U_mu 与势一致有界。设 G_E 为该时变线性漂移极限的解、同固定 G0，其有限时间 Schwartz 性由线性变化坐标及 Gaussian 卷积可见。差分方程的强迫 -(B_mu-B_E)·grad G_E-2(U_mu-a_E)G_E 在时空自然 L² 趋零（线性增长统一界，支配收敛）。自然 L² 能量估计在截断取极限后给差 C_tL²∩L²_tH¹→0。线性增长漂移的截断边界项由 L² 尾部消去。只在先选的紧 K away from axis 使用 r² 与 r³ 测度可比得到耗散恢复；不声称全空间奇异权重强收敛。非负积分给全域下界。

实际 n^mu(0)=mu² n_G0，mu∫_0^T_*d^mu=mu²∫d_{G_mu}，故严格余量恢复 nu 所需比值：对 T_*=5 可得 mu∫d^mu>2n^mu0，一般选更大 T_* 得 >C n0。最终给定 nu>0，固定已选 mu，取 c0=nu/mu，v^nu(t,x)=c0 v^mu(c0 t,x)，F_p^nu(t,x)=F_p^mu(c0 t,x)。直接代入保持 NS 与被动方程、紧支撑初值、轴正则，且 nu∫_0^(T_*/c0)d^nu=mu∫_0^T_*d^mu，n0 不变。这是黏性/时间幅度换算，不是假设 nu 可取零。

## 5. 全时尾部与正 J

对固定的紧支撑光滑无旋流 NS 初值，经典 Wiegner L¹∩L² 能量衰减 ||v||₂=O(t^-3/4) 与 Schonbek–Wiegner 高阶衰减 ||D^k v||₂=O(t^-3/4-k/2) 适用；大时间常数允许依赖固定强初值。利用 Fourier 分割/插值 ||grad v||∞≤C||D²v||₂^(1/2)||D³v||₂^(1/2) 得 O(t^-2)。轴上除法 ||U||∞≤||grad v||∞，故 C_U=∫_0^∞||U||∞<∞。引用见§1；不使用对强数据一致的衰减常数。

非负非零被动初值由最大值原理保持 n>0。自然 Q_p=∫F_p²r³，Q_p'/2+nu∫|grad F_p|²r³=-∫UF_p²r³；临界 n'+2nu d=3p。Gronwall 得 sup Q_p、sup n 有限，∫d 有限，∫|p|≤sup n C_U<∞。n≤Q_p^(2/3)(∫F_p²drdz)^(1/3)，且 ∫F_p²≤2d；故 liminf n=0，n exp(-3∫||U||∞) 单调不增且指数有正下界，故 n→0。∫|p|/n≤C_U。完整前件全部满足，非把不利尾部删掉。于是 3∫p=2nu∫d-n0，C=2 的构造给 3∫p>3n0，J(xi)>0 对充分小有限 xi 成立。定理139A 成立。

## 6. 放大桥与全部部分补偿系数

对固定 0≤theta<2，完全空间分离被动混合 Z_m,theta=3(1-theta/2) S_m+(theta/2)log(N_m/N_m0)。由 NS-137 (137.8) 及新增快块权 A=xi N_m0、n(lambda²T)→0，完整增量
J_theta(xi)=3(1-theta/2)∫_0^∞ xi p/(1+xi n) -(theta/2)log(1+xi n0)。
J_theta(xi)/xi→(2-theta)nu∫d-n0（∫|p| 有限），用定理139A 选 C>1/(2-theta) 得严格正 J_theta。每次固定 A 后选足够大有限 lambda，保持增量≥J_theta/2 且新增 E(v)/lambda 可和；基准块可先缩放使其 E<E/4，终端 Z 有限。有限归纳使 Z_m,theta(T) 任意大，子午总能量<E/2。

真实恢复使用 NS-137 §4/NS-138 §5：固定全部有限块，选小旋流 eps sqrt(A_i) f_pi；标准有限时强解线性化给 u_i^eps=v_i+eps sqrt(A_i)w_i+O(eps²) 于 C_tH^k，w_i 为实际被动旋流。补远离的无旋流能量储备并沿共同轴分离，初始支撑不交且 E 精确；由有限剖面交叉误差与强解稳定性恢复同一实际带旋流正规轨道。分母在固定有限模型紧时间有正下界（无须对 m 或尺度统一）；S 与 log(N(T)/N0) 按顺序恢复。D_c=O(eps²)（NS-137 的轴近处 H³ 估计），误差可取 o(eps)，小 N0/Gamma0/绝对 D_c 及 NS-135B 保证 3∫∫U_H dmu_F 任意小。实际 Z_R,theta=3(1-theta/2)S+(theta/2)log(N/N0)+3∫∫U_H dmu_F，故严格目标恢复；物理能量等式给耗散≤E。证明推论139B。所有量词按有限 T_*→局部剖面/光滑背景→正 mu→完整事件 xi→有限接替规模→小旋流→大分离，未提供同时极限或无限轨道。

theta=2 时 J_2=-log(1+xi n0)<0，无论强弱；完整快速衰减接替不产生终端净质量对数增长。实际热余项仍须保留。该结论不排除中途暂态放大、有限尺度相互作用或其他再生，也不证明 general NS 净生产有界。NS-138 的弱背景吸收依然成立，不可升级到任意强背景。

## 7. 裁定及下一步

停止仅靠基本能量与小旋流上界统一支付任意固定部分补偿 Z_R,theta (theta<2)；已构造实际正规反例族。全扣除时保留的真实对象是 log(N/N0)，而不是已取得独立耗散预算；不得把恒等式当闭合。NS-140 候选：检查真正的净质量再生/暂态放大及相应尺度条件，优先分离可任意大相对放大与绝对临界质量突破，检查有限尺度接替是否可能产生正终端净增长；明确所需的独立物理预算，若仅依赖已有正则性假设则停止该支路。不要继续调整固定扣除系数。NS-128—129 论文验收仍开放。
跨轨五维：Object=真实无旋流背景与被动旋流、及有限真实带旋流正规解；Recovery=实际轴线梯度、局部耗散、完整衰减、有限接替、真实分母已解析绑定，AH 原生查询未绑定；Budget=强事件绝对初始旋流小但归一化收益与相对耗散大，基本能量上界不足以控制部分补偿；History=每个有限族一个真实父解，跨 M 初值不同，空间可远隔，不是首次奇异无限历史；Uniformity=固定 E,T,nu,小性上界的 no-go，恢复参数依赖有限数据，无统一临界稳定性。保持 AH XI-FIRST-SINGULAR-HALL-DUAL-01，不结清 NS、Gate P、Xi、Hall 或 BRK 根债务。
