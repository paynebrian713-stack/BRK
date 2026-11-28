# NS-141：局部自源热响应吸收、实际漂移修正与分离窗口联合预算

研究日期 2026-11-28。数学基准 main 1febf55eed1dddafadad5808c6237c39ff6a6abe，归档基准 1febf55eed1dddafadad5808c6237c39ff6a6abe。接续 [NS-140](NS-140-critical-swirl-mass-inflation-20261128.md) (blob 3dca5f12718e1c9b8ad01984a92a49c4ef184e48)、[NS-135](NS-135-heat-memory-dissipation-budget-20261128.md) (blob 7a7619a8f126f672ebce5dd27e67aa6879655491)、[NS-133](NS-133-source-memory-skew-20261128.md)。本轮单一有界目标：在实际局部接收者上区分内生源反馈与其他输入，给出非循环的局部热响应吸收及跨窗口联合估计。手工解析推导，依赖 NS-135B 的前序解析核估计；未新增 Lean、数值或独立同行核验，未确认首创性。不宣称实际漂移响应已受控或证明正则性。

## 1. 来源、证据和统一对象

实际 BRK 回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 core debts open、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add verified-lemma/current=true，fingerprint 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b，仅五项实际径向 L² 预算；不覆盖本文。delta/trajectory/stagnation/value/actions/history 已回读，旧 periodic-probe 的软停滞/churn 不裁定本轨；related debt 查询无匹配、relations unknown，history/budget mapping not-established，typed recovery 为空；无生产账本写入。完整成本未知。

实际读取 Shahmurov, Critical Compression in Axisymmetric Swirl, arXiv:2604.21213v3 https://arxiv.org/html/2604.21213v3 §1, (1.4)-(1.10), Remark 3.3, §6, §8（加权旋流余额及冻结平方源的瞬时 Hodge 符号）；Axisymmetric Navier–Stokes with Swirl: Regularity and Blow-Up Constraints, arXiv:2610.24142v1 https://arxiv.org/html/2610.24142v1 摘要/目录、§6 source–receiver 与局部截断边项、§9 关于未获统一 signed 界的讨论。后者已有实际 post-cut source-generated current、因果 source-receiver 及 quartic production；本稿 q=2 局部密度与无漂移响应吸收不同，未作全文逐条对照或确认新颖性。不采用搜索中旧版的全局正则性主张作为已证结论。

取同一真实三维全空间光滑无外力轴对称 NS 的紧正规区间 [a,T]，nu>0，f=u^theta，F=f/r，U=u^r/r，Omega=omega^theta/r，b=(u^r,u^z)，D_t=partial_t+b·grad，A=-L5=-partial_rr-3/r partial_r-partial_zz，H_t=exp(-nu t A)，K=-partial_zz A^-1。五维提升 X=(y,z), y∈R⁴, r=|y|，自然测度 r³drdz；原物理能量使用完整三维 E=||u||²_2/2；抑制共同角向常数时 Q=∫f²rdrdz≤E/π。假设轴正则、必要衰减、高阶 Sobolev 及各积分/Hodge 恢复合法。截断 chi(t,r,z)∈[0,1] 光滑、轴正则（偶径向光滑，chi_r=O(r)），满足下述积分有限和边界项消失；允许随时间变化。只讨论正规区间，不主张弱解自动满足全部条件。

## 2. 局部真实余额及源分配

N_chi=∫chi² f² drdz；D_chi=∫(|grad(chi f)|²+chi² f²/(2r²))drdz=D_c(chi F)，其中 D_c(G)=∫(r²|grad G|²+G²/2)drdz。
真实旋流方程 D_t f=nu(Delta_2 f+r^-1 f_r-f/r²)-Uf，div_2 b=-U。乘 chi² f 积分：
LHS=(1/2)N_chi'-∫chi D_t chi f²+(1/2)∫U chi² f²；
Delta_2 pairing=-∫|grad(chi f)|²+∫|grad chi|² f²；
r^-1 pairing=-∫chi chi_r/r f²+(1/2)∫chi² f²/r²（轴上 f=O(r)）；
势项 -∫chi² f²/r²。因此
N_chi'+2nu D_chi=-3∫U chi² f²+B_chi, (141.1)
B_chi=2∫chi D_t chi f²+2nu∫(|grad chi|²-chi chi_r/r)f²。
B_chi 为带符号窗口输入，不自动非正。物质截断 D_t chi=0 仅删除第一项，扩散几何项保留。

固定正规截点 a。选平方密度分配 h_chi=chi²F²,h_out=(1-chi²)F²。实际漂移生成分量 Omega_chi 在同一 b 下满足
(partial_t+b·grad+nu A)Omega_chi=partial_z h_chi, Omega_chi(a)=0。
Omega_out 同式取 h_out，Omega_old 齐次、初值 Omega(a)。在线性方程的光滑适用域中唯一性给 Omega=Omega_old+Omega_chi+Omega_out。相应实际响应 U_l^act=-partial_z A^-1 Omega_l；局部生成的实际响应
U_chi^act=V_chi+W_chi, (141.2)
V_chi(t)=∫_a^t H_(t-s)K h_chi(s) ds,
W_chi(t)=∫_a^t H_(t-s)partial_z A^-1 (b·grad Omega_chi)(s)ds。
U=V_chi+W_chi+U_old^act+U_out^act，所有分量同一真实漂移；V_chi 是实际密度的无漂移热传播，不是完整实际源传播。W_chi 只对应同一个已分配源，不含外源/旧源的输运。须显式区分源定义：partial_z(chi² F²)=chi² partial_z(F²)+(partial_z chi²)F²；若改为 literal pointwise source restriction，必须补上交换项并重新审核。本文仅在已选平方密度分配下成立，不声称恢复唯一物理源 atom。

## 3. 局部自源吸收与首次跨阈值必要输入

调用 NS-135B (135.9)-(135.10) 于 G=chi F，按真实源时刻积分，C_H 为前序绝对常数：
∫_a^t ||V_chi||∞ ≤ C_H/nu ∫_a^t D_chi. (141.3)
因 G 的 D_c(G)=D_chi（同一个局部余额的耗散，不替换成全局待证积分），局部自热响应 work
| -3∫_a^t ∫V_chi chi² f² | ≤ 3 C_H M_chi(t)/nu ∫_a^t D_chi，
M_chi(t)=sup_[a,t]N_chi。
令 Ncrit=nu²/(3C_H) (141.4)。若 M_chi(t)≤Ncrit，自热响应最多吸收原 2nu D_chi 中的 nu D_chi。设
I_chi(a,t)=∫_a^t B_chi -3∫_a^t∫(W_chi+U_old^act+U_out^act)chi²f²。
则
N_chi(t)-N_chi(a)+nu∫_a^t D_chi ≤ I_chi(a,t). (141.5)
若 0<n0=N_chi(a)<Ncrit 且 t* 首次达到 Ncrit，则 I_chi(a,t*)≥Ncrit-n0+nu∫_a^t*D_chi. (141.6)
证毕。保留 signed I（不是仅计正部），分母无需统一正下界或归一化。Ncrit 为解析充分吸收阈值，非最优、非独立的 regularity threshold。旧/外输入和实际同源输运 W 尚未控制。局部生成热反馈在小质量阶段不能独立维持净增长，不证明整个实际同源反馈非正。

## 4. 分离窗口的全部未来热记忆和联合交叉功

NS-135 §2.1 已证五维热-Hodge kernel(H_tau K)(X-Y) 绝对值≤C(√(nu tau)+|X-Y|)^-5 (tau>0)。令 chi_i 为源窗口、chi_j 为接收窗口，假设在所有 a≤s<t≤T 的有源/接收点之间，轴向距离至少 d>0；源 Q_i(s)=∫chi_i² F²r³drdz=∫chi_i² f²r drdz。该距离保证在每一对 (s,t) 有 |X-Y|≥d；于是
||V_i(t)||_{L∞(supp chi_j(t))}≤C_K∫_a^t Q_i(s)(√(nu(t-s))+d)^-5 ds，
C_K 吸收共同 S³ 面积。若 receiver 为空取该范数0。Tonelli、时间积分上限放宽至∞：
∫_0^∞(√(nu tau)+d)^-5 d tau =2/(nu d³)∫_0^∞x/(1+x)^5 dx=1/(6nu d³)。
因此
∫_a^T||V_i(t)||_{L∞(supp chi_j(t))}dt≤C_K/(6nu d³) ∫_a^T Q_i. (141.7)
不需要预先控制全局 D_c；同一时刻分离不足以保证移动窗口的跨时刻距离。实际漂移生成的响应不适用此核，W_i 保留。对一个固定接收 slab |z-z0|≤ell，来自 |z'-z0|≥2ell 的源密度也满足同一估计（距离 ell，源 Q 为对应物理质量）；邻接源/过渡带不自动满足。

固定有限轴向窗口，中心 z_1<...<z_m，相邻间距≥4ell，chi_i(t) 支撑 |z-z_i|≤ell；固定空间 slab 即使内部 cutoff 随时间变化仍有跨时刻距离 d_ij≥2ell |i-j|。V_i=∫ H K(chi_i²F²)，W_ji=-3∫_a^T∫V_i chi_j²f²（带符号实际接收者 work）。若 sup_(i,t)N_i≤M，则
|W_ji|≤C_K M/(2nu d_ij³)∫Q_i。
逐源求和 Σ_(j≠i)d_ij^-3≤2/(2ell)^3 Σ_(k≥1)k^-3=zeta(3)/(4ell³)。
得
Σ_i Σ_(j≠i)|W_ji|≤C_K zeta(3) M/(8nu ell³) ∫_a^T Σ_i Q_i. (141.8)
支撑互不相交且 chi_i≤1，ΣQ_i≤Q≤E(a)/π。联合交叉功上界不直接含 m，不把每个接收者都计入同一份完整源预算；由可求和距离核确保。若源/接收尺度不同、运动距离无法保证、近邻重叠，则必须另证求和，不可直接援用。此为物理热响应预算，非 AH Hall 或实际漂移联合支付证书。

## 5. 精确局部耗散记账与组合必要输入

若包含补集的一族光滑平方分解 Σ_(j=0)^m chi_j²=1（显式要求光滑，不假定任意平方根补集光滑），则 Σchi_j grad chi_j=0，Σchi_j D_t chi_j=0，Σchi_j chi_j,r=0。平方展开得
ΣD_chi_j=D_c(F)+∫f² Σ|grad chi_j|², (141.9)
ΣB_chi_j=2nu∫f² Σ|grad chi_j|²。
求和恢复原全空间真实余额，截断成本相消；只保留部分窗口则不可把其 D_i 直接认成独立物理耗散。源分配和时刻截点均须登记，不能对 overlapping causal histories 再次全额收费。

对§4的固定分离窗口，设 R_J=U-Σ_i V_i，包含所有未分配源、旧源和全部真实输运修正。若 M≤Ncrit，在共同[a,T]对每个窗口应用(141.3)对角吸收，再对交叉功求和，得
Σ_j[N_j(T)-N_j(a)]+nu Σ_j∫_a^T D_j
≤Σ_j∫_a^T B_j -3∫_a^T∫R_J Σ_j chi_j² f²
+C_K zeta(3) M/(8nu ell³)∫_a^T Σ_i Q_i. (141.10)
所有项为同一解、同一源分配及同一时间截点。NS 缩放 M invariant、ell→ell/λ、∫Q_i dt→λ^-3∫Q_i dt，末项尺度一致。若仅用固定全空间能量及 T-a~ell²/nu，粗界因子 E/(nu² ell) 仍可能随尺度收缩而增长；未证明统一局部/first-singular 容量。边界输入和实际漂移修正仍可主导增长。不得把 R_J 作为已经由 E 支付的误差。 

## 6. 裁定及下一项

保留 NS-140 的全局 N 膨胀与局部质量分离：本稿只证明小局部质量下，同源无漂移响应的累计绝对 work 不够支付原局部耗散，并得到固定分离窗口交叉热响应联合预算；没有否定真实局部同源 W_chi 的正反馈。下一径向候选 NS-142：在同一实际源分量 Omega_chi 上，只查 W_chi 的实际 signed pairing -3∫ W_chi chi² f²；用 div_5 b=2U、source/receiver causal adjoint 或实际漂移传播子，优先检验是否可在非循环局部几何/漂移前件下得到相对于 D_chi 的可吸收界。严格区分常轴向平移（应使用共同移动坐标）与实际变形；不把大尺度绝对速度当成实际变形预算。若需 collar/外源或旧源额外前件则保留，不重做 gross compression no-go 或无物理绑定的抽象账本。适用域中成功标准为明确实际符号/尺度一致估计或真实反例；仅重复 Duhamel 不算成功。NS-128—129 论文验收仍开放。

跨轨五维：Object=真实轴对称正规解、局部 q=2 接收者和约定平方密度源；Recovery=真实同漂移分量、局部边界与 V/W 的精确分解成立，AH 原生 physical-window/source-fibre mapping 未绑定；Budget=对角使用同一个 D_chi、交叉使用可求和物理质量、平方分解显式截断成本，未付 W/边界/邻接源/旧源，临界缩放下粗全局 E 界有尺度损失；History=同一正规截点真实历史，所有未来热核尾部可计但未绑定无限 first-singular；Uniformity=阈值、距离核及有限固定分离窗口求和常数与数量/尺度无关，移动或接近的窗口须新增跨时刻条件。保持 AH XI-FIRST-SINGULAR-FIBER-LOAD-01（隶属 HALL-DUAL/MARGIN），无核心债务结算。 
