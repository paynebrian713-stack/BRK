# NS-137：真实旋流接收者的跨尺度接替与净压缩前沿

日期：2026-11-28（沿用研究日期）。基准 main b14fbcd21887b9815bd83dcd1638f163e499ed02。接续 [NS-136](NS-136-transport-hodge-multiscale-obstruction-20261128.md)、[NS-135](NS-135-heat-memory-dissipation-budget-20261128.md)。本轮有界目标：检验保留实际旋流接收者及完整带符号累计压缩后，基本能量与小旋流能否给出统一支付；进一步区分 gross signed compression 与净质量生产。结果为本轮自给解析证明，未 Lean、未数值/符号运行、未独立同行复核，未穷尽新颖性检索。

## 1. 证据与命题

定向 web 查询核对无旋流经典整体适定性与小旋流研究背景：Solving the axisymmetric Navier-Stokes equations in critical spaces (I): The case with small swirl component, JDE 314 (2022), 287–315, https://doi.org/10.1016/j.jde.2022.01.011 介绍；https://www.sciencedirect.com/science/article/pii/S0021782425001515 背景。另见 Shahmurov arXiv:2610.24142 摘要 https://arxiv.org/abs/2610.24142 ，其 actual post-cut quartic production 不同于本文 q=2 归一化接替。未逐条核查后者证明或确认首创性。小幅度背景衰减估计在下文直接推导。

实际 BRK 回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 core debts 开放、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add current=true，verifier 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b，仅五项实际径向 L² 预算。旧 periodic-probe 的软停滞信号不裁定本轨；related-debt 无匹配不证明无关。real dynamics、budget mapping、consumer binding 未建立。无生产账本写入；完整人工与模型成本未知。

统一 f=u^theta，F=f/r，U=u^r/r，N=∫f²drdz=∫F²r²drdz，D_c=∫(|grad f|²+f²/(2r²))drdz=∫(r²|grad F|²+F²/2)drdz，Gamma=rf。A=-L5，H_t=exp(-nu t A)，K=-partial_zz A^-1，U_H(t)=∫_0^t H_(t-s)K F(s)²ds，R=U-U_H。mu_F=F²r²drdz/N，S(t)=-∫_0^t∫U dmu_F ds，L_R(t)=-3∫_0^t∫R dmu_F ds。物理能量 E 用一致完整 R³ 范数。

**定理137。** 给定任意 E,T,nu,M,eta>0，存在光滑紧支撑、轴正则、散度零的初始速度及其在[0,T]上的实际光滑无外力轴对称 NS 解，初始动能恰 E、物理总耗散≤E，0<N(0)<eta、||Gamma(0)||∞<eta、nu∫_0^T D_c<eta，却 L_R(T)>M。可取非负非零旋流；还可同时令 N(T)/N(0) 小于任意给定正阈值。此为有限正规时间的真实反例族，不是同一无限首奇异历史，不否定净生产的控制。否定的是基于这些上界的统一有限累计压缩估计，不声称关于任意非单调函数依赖精确耗散数值的反例。

## 2. 单剖面：实际被动旋流的正全时间压缩

### 2.1 Gaussian 热原型

psi0=z exp(-r²-z²)，F_p0=exp(-r²-z²)。子午速度由 v0^r=-r psi0,z，v0^z=2psi0+r psi0,r 恢复。五维热流函数 psi_h=q^(-7/2) z exp[-(r²+z²)/q]，F_h=q^(-5/2) exp[-(r²+z²)/q]，q=1+4nu t，U_h=-psi_h,z=-q^(-7/2)(1-2z²/q)exp[-(r²+z²)/q]。该流函数热演化与真实三维向量热方程相容，直接用径向算子求导核对。

热归一化接收者的压缩为 -(∫U_h F_h²r²)/(∫F_h²r²)= (8/27)q^(-7/2)。计算：r²drdz 下 Gaussian 质量比为 (2/3)²，z² 在 exp(-3z²/q) 下平均 q/6，剩余因子 2/3。故全时间积分=4/(135nu)>0。(137.5)

取 psi0,F_p0 的光滑非负径向球截断（psi0 本身变号，截断非负），半径趋∞，子午初值保持散度零和轴上光滑。初始 v0 及其一阶导数一致受控，v0 的 L¹ 和 C¹ 有界；由热核估计 ||grad exp(nu t Delta_3)v0||∞≤C(1+t)^-2。轴上除法 ||U_h||∞≤||grad v_h||∞。固定时刻热流函数及接收者收敛；例如接收者 f_h=r F_h 的 L²(dr dz) 收敛由物理 H¹ 连续性 ∫f²drdz≤(∫f²r)^(1/2)(∫f²/r)^(1/2) 得到，第二项由角向梯度控制。热接收者非零（注入性）。支配收敛保留严格正性。以下固定一个截断后的紧支撑光滑原型，记 s_heat>0，不再要求精确 Gaussian 值。

### 2.2 小幅度真实无旋流背景

取 v^delta(0)=delta v0，delta>0。经典无旋流整体光滑适定性保证真实解。小幅度估计可直接由 Duhamel 得出：令 X(t) 为 [0,t] 上 sup[(1+s)^(3/4)||v(s)||₂+(1+s)^(3/2)||v(s)||∞+(1+s)^2||grad v(s)||∞]。对 Leray 投影 P 与 j≥1，partial^j exp(nu tau Delta) P 的卷积核 L¹、L²、L∞ 范数分别≤C tau^(-j/2)、C tau^(-3/4-j/2)、C tau^(-3/2-j/2)（nu 固定）。由 Gaussian 核加上 partial^j partial_i partial_j ∫_(nu tau)^∞ G_s ds 的表示，积分可直接验证。对于 t≥2，早期 [0,t/2] 用 ||v⊗v||₁≤X²(1+s)^-3/2，积分有限，分别给 L² O(X²t^-5/4)、L∞ O(X²t^-2)、梯度 L∞ O(X²t^-5/2)；近期 [t/2,t] 用核 L¹ 的 (t-s)^-1/2 与 ||v⊗v||₂≤X²(1+s)^-9/4、||v⊗v||∞≤X²(1+s)^-3，梯度将一阶导数放在乘积上，||grad(v⊗v)||∞≤2X²(1+s)^-7/2。分别积分得 O(X²t^-7/4)、O(X²t^-5/2)、O(X²t^-3)，均足够。t≤2 用近期方法及有界初值范数。初值热项≤C delta。故 X≤C delta+C X²；连续性、小性闭合给 X≤C' delta，Duhamel 差 v^delta-delta v_h 在同一全时间范数中 O(delta²)。特别地
∫_0^∞||U_delta-delta U_h||∞dt=O(delta²)，||U_delta(t)||∞≤C delta(1+t)^-2。

### 2.3 真实被动旋流

在该固定真实无旋流背景 b_v 上，F_p,t+b_v·grad F_p=nu L5F_p-2U_vF_p。物理 azimuthal w=f_p e_theta 为 NS 的一阶线性化：w_t-nu Delta w+P[(v·grad)w+(w·grad)v]=0，两个交互和仍是纯旋流散度零场。标准线性 Sobolev 能量在每个紧时间区间给光滑解及稳定性；初值 F_p0 非负非零，强最大值原理保证 n(t)>0。固定每个 T 时 delta→0，w 在 C_t H^k 中趋向热纯旋流，故 F_p 接收者在 L²(r²drdz) 中趋热接收者；U_delta/delta→U_h。以 ||U_delta||∞/delta≤C(1+t)^-2 支配，S_delta^passive(∞)/delta→s_heat>0。固定足够小 delta，令 v=v_delta、p(t)=-∫U_vF_p²r²drdz、n(t)=∫F_p²r²，得 s_*:=∫p/n>0 且 C_U:=∫||U_v||∞<∞。

自然 lifted 质量 Q_p=∫F_p²r³drdz；div_5 b_v=2U_v，故 (1/2)Q_p'+nu∫|grad F_p|²r³=-∫U_v F_p²r³。临界余额 n'+2nu D_c(F_p)=3p。所有积分在紧时间区间由轴上正则、Sobolev 正规性及截断极限合法。Gronwall 给 sup Q_p<∞、sup n<∞、∫_0^∞D_c(F_p)<∞。又 n≤Q_p^(2/3)(∫F_p²drdz)^(1/3)，且 ∫F_p²drdz≤2D_c，故 liminf n=0。n exp[-3∫||U_v||∞] 单调不增、指数有正下界，故 n(t)→0。这一衰减来自实际方程，不人为清除接收者。

## 3. 归一化接替引理（完整 signed 积分）

标准缩放 v_lambda=lambda v(lambda²t,lambda x)，f_p,lambda=lambda f_p(lambda²t,lambda r,lambda z)，则 n_lambda=n(lambda²t)，p_lambda=lambda²p(lambda²t)，E(v_lambda)=E(v)/lambda。有限个完全空间分离剖面、正权 A_i、尺度 lambda_i 的代数极限模型：
N_m(t)=Σ A_i n(lambda_i²t)，P_m=Σ A_i lambda_i²p(lambda_i²t)，S_m(T)=∫P_m/N_m。
没有把不同轨道的归一化作用量直接相加。

令 B=N_m(0)>0。加一个权 A 的新尺度 lambda，固定 A 后 lambda→∞，旧贡献由 n(lambda²t)→0 及 |P_m/N_m|≤Σ_i lambda_i²||U_v(lambda_i²t)||∞ 支配收敛回 S_m(T)；新贡献换元 tau=lambda²t，分母 N_m(tau/lambda²)+A n(tau)→B+A n(tau)，绝对值≤|p(tau)|/n(tau)≤||U_v(tau)||∞，在整个时间半轴支配。因此
lim_(lambda→∞) S_(m+1)(T)=S_m(T)+∫_0^∞ A p(tau)/(B+A n(tau)) d tau。(137.8)
再令 A→∞，新增积分→s_*>0。先定足够大有限 A，再定足够大有限 lambda，得到 S_(m+1)≥S_m+s_*/2，同时可使新子午能量<E/2^(m+3)。第一块直接选择 lambda 大使 S_1≥s_*/2、E(v_lambda)<E/4。有限归纳使 S_m(T)>任意指定值，子午能量总和<E/2。所有参数有限；这是归一化的接收者质量接替，不要求接收者跨远距离迁移。

附加任意质量下降阈值：最后一次加块时 N_(m+1)(T)/N_(m+1)(0)→N_m(T)/(B+A n(0))，A 可同时选得足够大，lambda 后选，保持正新增积分、使质量比任意小。全体 |S_m|≤m C_U，故固定有限 m 后可让最终负对数质量比超过全部压缩上界；亦可用严格余量在真实恢复中保持。这里未断言任何中间时刻补偿作用量的上确界小。

## 4. 恢复为一条真实 NS 轨道

固定有限 m、A_i、lambda_i 以及严格目标余量（例如 S_m>M/3+2）。每个实际块初值 v_lambda_i(0)+eps sqrt(A_i) f_p,lambda_i(0)e_theta。固定 [0,T] 的无旋流光滑背景；有限时强解稳定性由差分高阶 Sobolev 能量/Gronwall 和连续性闭合给真实带旋流解 u_i^eps=v_lambda_i+eps sqrt(A_i)w_lambda_i+O(eps²)，于 C_t H^k。二阶余项可由减去线性化方程后强迫为扰动平方 O(eps²) 及同样能量估计得到。常数允许依赖所有已固定剖面和 T。U-map 连续 H^k→L∞（k≥4、轴上积分公式），物理 f-map 连续 H¹→L²(dr dz)，所以 N_i^eps/eps²→A_i n_i，P_i^eps/eps²→A_i lambda_i²p_i，一致 t。P_i^eps=-∫U_i^eps f_i²drdz。固定有限剖面的 N_m 在[0,T]有严格正最小值；因此实际块联合比值的时间积分趋 S_m(T)。

以足够小 eps 固定各块，补一个实际无旋流能量储备块，紧支撑初值幅度令能量 E_res=E-ΣE(u_i^eps(0))>0（物理子午与旋流逐点正交，eps小）。沿同一轴平移全部剖面 L z_i，z_i 两两不同；大 L 令初始支撑不交，初值为其和，动能精确 E。不能把速度和当成实际解；沿用 NS-136 §5 的有限剖面论证。V_L=Σ u_i,L^eps+reserve，方程误差为 Leray 投影后的异源乘积和，C_t H^k 中趋零（各固定解的紧时间 H^(k+1) 像以有限紧支撑光滑函数逼近）。真实解同初值，局部强解稳定性在整个固定 [0,T] 上闭合，||u_L-V_L||_(C_t H^k)→0；这里带旋流的情形用正规基准近似与连续性保证该有限区间，不调用未知整体正则性。

分母与带符号积分恢复：各块 f 的 C_t L²(dr dz) 紧时间像具有统一轴向尾部，异源平移内积趋零；U_i 有一致 L∞ 且在 |z|→∞ 时一致趋零（由 C_t H^k 紧像、C¹_0 嵌入和轴上积分公式）。故 ∫U_{j,L} f_{i,L}²drdz→0 for i≠j；含 f_i f_j 的所有交叉项同样趋零（局部尾部 Cauchy–Schwarz），包含能量储备。真实场与 V_L 差在加权 f 和 U 范数中趋零。固定 eps 后分母下界正，因此真实 S(T)→∫ΣP_i^eps/ΣN_i^eps，按先固定足够小 eps 再取足够大有限 L 选择，使严格 S 目标和质量比目标均成立。

D_c 连续控制于物理旋流 H³ 平方：r≥1 用物理 H¹，r<1 用 H²(R²_xy;L²_z)→L∞(R²_xy;L²_z) 控制 f_r,f_z 的 L²_z 一致范数及 f/r=∫_0^1 f_r(theta r,z)dtheta。各实际块旋流 C_t H³=O(eps)，固定有限块后合计亦 O(eps)，分离误差可选 o(eps)。故 ∫D_c=O(eps²)，可任意小；初始 N、Gamma 最大值亦随 eps²、eps 趋零，因支撑不交。非负非零 Gamma 初值使正规区间分母正（最大值原理）。由 NS-135B，∫||U_H||∞≤C_H/nu ∫D_c，且
L_R(T)=3 S(T)+3∫_0^T∫U_H dmu_F dt。
选择 eps、L 使误差足够小，得到 L_R(T)>M、nu∫D_c<eta 等全部严格目标。实际基本能量等式给物理总耗散≤E。至此定理137完成。量词顺序：固定有限事件数、权重、尺度，再选 eps，最后轴向分离。没有 m→∞ 时的单解紧性、首奇异性、统一扰动控制或实际局部临界事件密集结论。

## 5. 净生产与改进条件吸收

精确余额
log(N(t)/N(0))=L_R(t)-2 D_log(t)-3∫_0^t∫U_H dmu_F ds，D_log(t)=nu∫_0^t D_c/N ds。(137.10)
本反例可有 L_R 很大、绝对 D_c 任意小，却最终 N(T)/N(0) 任意小；不能推出净正收益或不受控的全时间 compensated supremum。

定义 Z_R=L_R-D_log，Y=e^(-Z_R) N。精确式
Y'+nu e^(-Z_R)D_c=-3Y∫U_H dmu_F。
若 sup_[0,T]Z_R≤K0（K0≥0）且 N(0)e^K0≤nu²/(12C_H)，则
sup N≤e^K0 N(0)，nu∫D_c≤2e^K0 N(0)。(137.11)
证明：在 sup Y≤2N0 的连续性区间，右端累计≤6C_H N0/nu∫D_c≤(nu/2)e^-K0∫D_c，且 e^-Z_R≥e^-K0；所以 Y+(nu/2)e^-K0∫D_c≤N0，排除首次达到2N0。预扣原黏性一半，剩余黏性的一半吸收无漂移源反馈，不重复计费。阈值较 NS-136 收紧，但可容许大的 gross L_R 被相对耗散抵消。若对逼近终时的统一 K0 及小性成立，可接 NS-132 B²/联合涡量条件闭合。未证明 Z_R 的独立预算。

## 6. 研究裁定及下一步

停止仅凭基本能量、初始小旋流及绝对临界耗散上界控制 gross signed L_R 的搜索；真实接收者可通过衰减接替而非物理长程迁移获取任意大累计压缩。不能把本文升级为净增长反例。NS-138 候选：直接检查补偿量 Z_R=L_R-nu∫D_c/N 的上确界，区分单剖面背景能否产生正补偿、有限接替族能否使它无界且保持小性、以及是否存在非循环的临界支付。优先给明确符号定理、统一界或有作用域的反例，保留归一化黏性 debit。若只能导出已知先验正则性条件，原样保留，不继续仅改写消费者。NS-128—129 论文债务仍开放。

跨轨五维：Object=真实轴对称有限正规轨道与实际旋流概率接收者；Recovery=有限接替同父解恢复成立，未与 AH 原生 pair-work/记录绑定；Budget=基本能量和绝对 D_c 上界不足以控制 gross L_R，D_log 相对损失不受此限制；History=各有限 m 同一父解，跨 m 初值变化，无无限同父 first-singular 记录，空间可远隔；Uniformity=统一 E,nu,T,小性上界而 L_R 无界，补偿控制仍未知。保持 AH 当前 XI-FIRST-SINGULAR-HALL-DUAL-01（隶属 HALL-MARGIN）目标，不结清 NS、Gate P、Xi 或 BRK 根债务。
