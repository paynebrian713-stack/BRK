# NS-136：真实输运-Hodge 余项的多尺度基本能量支付障碍

2026-11-28（沿用本研究日期）。基准 main 48ad2bdce3cf7c3834b2283cb7349778edebbfc0。接续 [NS-135](NS-135-heat-memory-dissipation-budget-20261128.md) 与 [NS-132](NS-132-route-audit-20261128.md)。本轮唯一目标：检验真实 transport-Hodge correction 的全空间累计负部是否可由基本能量及物理总耗散上界统一支付。结果为解析反例与条件闭合修订，不是奇异性构造、完整论文验收或生产根债务结算。未新增 Lean、数值、独立同行复核；未穷尽首创性检索。

## 1. 来源及实际证据

重新读取 NS-135 的 §3—5：旋流平方源的无漂移热-Hodge 全未来响应预算，与真实子午输运余项的精确分解。沿用 NS-135B，而不假定实际漂移已受该热预算控制。标准无旋流轴对称 NS 的光滑整体适定性使用 Ladyzhenskaya、Ukhovskii–Yudovich 经典结果。文献定向核查：Solving the axisymmetric Navier-Stokes equations in critical spaces (I): The case with small swirl component, JDE (2022), https://doi.org/10.1016/j.jde.2022.01.011 的介绍；以及 Global axisymmetric solution to the 3D incompressible anisotropic Navier–Stokes equations 的背景段 https://www.sciencedirect.com/science/article/pii/S0021782425001515 。这些文献仅用于已知无旋流整体适定性背景，不声称其中有本文多尺度反例，也未独立复核完整经典证明。

实际 BRK 回读：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 个 core debts 开放、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add 仍 verified-lemma/current=true，指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b；作用域是五项径向 L² 预算，不覆盖本稿。旧 periodic-probe delta/trajectory/stagnation 仅为旧冻结域软信号；related-debt 无匹配不证明无关。real dynamics、budget mapping、consumer binding 未建立。无生产账本写入。完整人工与模型成本未知。

## 2. 精确对象与否证目标

在 R³ 上取轴对称、无外力、正黏性 nu 的足够光滑解，记 f=u^theta，F=f/r，U=u^r/r，Omega=omega^theta/r，Gamma=rf，A=-L5=-partial_rr-3/r partial_r-partial_zz，H_t=exp(-nu t A)，K=-partial_zz A^-1，b=(u^r e_y,u^z) 为五维提升的实际子午漂移（r=|y|, y∈R⁴）。抑制共同角向常数。物理能量可用完整 R³ 范数或统一抑制 2π 的 r dr dz 范数；全文 E 只需使用一致归一化。q=2 的 N=∫f²drdz，D_c=∫(|grad f|²+f²/(2r²))drdz。

由 div_5 b=2U 得 b·grad Omega=div_5(b Omega)-2U Omega。(136.1)
真实提升涡量方程 Omega_t+nu A Omega=partial_z(F²)-b·grad Omega。Hodge 恢复 U=-partial_z A^-1 Omega。正规区间上精确分解
U_H(t)=∫_0^t H_(t-s)K F(s)²ds，
R_tr(t)=∫_0^t H_(t-s)partial_z A^-1 (b·grad Omega)(s)ds，
R=H_t U(0)+R_tr=U-U_H。
沿用 NS-135 合法性条件。负部 v_- = max(-v,0)。本文否定的是仅凭 E,nu,T 以及基本物理总耗散的上界对 ∫||R_-||∞ 或 ∫||(R_tr)_-||∞ 的统一控制，而非 actual receiver 的带符号压缩上界。

**定理136A。** 对任意 E,T,nu>0、M>0，存在光滑紧支撑轴对称无旋流初值和相应全局光滑真实 NS 解，在同一轨道上
1/2||u(0)||²=E，nu∫_0^T||grad u||²dt≤E，
∫_0^T||(R_tr)_-||∞dt>M，∫_0^T||R_-||∞dt>M。(136.2—136.3)
量词是对每个有限 M 选择一条不同的光滑轨道，不是存在一条具有无限事件且同一首次奇异终时的解。结论不依赖虚构压力、外力、任意指定漂移。可增强为任意小非零旋流下有限正规区间版本，见 §6。

## 3. 单个真实负响应事件

选实光滑径向截断 rho(s)，rho=1 于 s≤4、rho=0 于 s≥9，s=r²+z²。取 psi0=rho(s)e^-s，
v0^r=-r psi0,z，v0^z=2psi0+r psi0,r，v0^theta=0。
psi0 偶径向光滑，故 v0 为 Cartesian 光滑紧支撑散度零场；无旋流经典整体理论给真实解 v。核心区 U0=2z e^-s，Omega0=-L5psi0=(10-4s)e^-s，
g0=b0·grad Omega0=2z(8s-28)e^-2s。
g0(1,1)=-24e^-4≠0。完整 g0 是光滑紧支撑五维提升函数。Phi=A^-1g0 取五维 Newton 势；非零且对每个固定 r 在 z→±∞ 时衰减为零。若 partial_z Phi 在所有 r>0,z 非负，则对每个 r 的单调性和两端零极限迫使 Phi=0；非正情形同理。故存在 r_*>0,z_* 使 q0=partial_z Phi<0。因 U_H=0，R_tr=U-H_t U0；真实方程在初时刻给 R_tr,t(0)=q0。可由 Hodge 方程和唯一衰减分支直接核对：A(U_t+nu A U)|_0=partial_z g0，二者属自然 lifted L²（由物理 u^r 的 L² 对应；Newton 导数低频奇性在五维可积），差的调和 L² 解为零。光滑时间可微及轴上除法合法。

另在 (r,z)=(1,-1) 有 U0<0。选足够小的 0<a<b（可取 b=2a），固定 gamma>0，两个固定 r>0 的观测点 x_*、x_dagger，使 [a,b] 上
R_tr,v(t,x_*)≤-gamma，U_v(t,x_dagger)≤-gamma。
这是真实同一无旋流解上的两个负响应观测，不要求同一空间点。

## 4. 多尺度事件与精确能量预算

标准 NS 缩放 v_lambda(t,x)=lambda v(lambda²t,lambda x)，nu 不变。U_lambda=lambda²U_v(lambda²t,lambda x)，R_tr,lambda 同阶（热传播在提升空间满足相同缩放）；无旋流 R_lambda=U_lambda。I_lambda=[a/lambda²,b/lambda²] 上各负部累计下界 gamma(b-a)；能量 E(v_lambda)=lambda^-1 E(v)。
取 q>sqrt(b/a)，lambda_j=Lambda q^j, j=1,...,m。Lambda 足够大使所有 I_j⊂(0,T]，两两不交，且 Σ E(v_lambda_j)≤E(v)/(Lambda(q-1))<E/2。固定任意有限 m。补一个紧支撑光滑无旋流子午场作能量储备，其幅度选择令能量正好 E-ΣE(v_lambda_j)，以无旋流定理产生其真实全局解；将它也纳入剖面族。储备不是外力或后续能量注入。

## 5. 同一真实父解的有限剖面恢复

记 v_i 为全部固定缩放解及储备解。取彼此不同的固定实数 z_i，v_i,L(t,x)=v_i(t,x-L z_i e_z)，V_L=Σ_i v_i,L。只沿同一对称轴平移，不破坏轴对称。足够大有限 L 时所有初始紧支撑互不相交，E(V_L(0))=E 精确成立。V_L 本身是近似解，不冒称真实解；Leray 投影方程的误差
E_L=P_Leray Σ_(i≠j) (v_i,L·grad)v_j,L。
对任意固定整数 k≥4，sup_[0,T]||E_L||H^k→0。详细理由：每一 v_i:[0,T]→H^(k+1) 连续，紧时间像可由有限个紧支撑光滑函数统一任意精度逼近；远离平移时这些近似函数的异源乘积为零。H^k Sobolev 乘积界控制原乘积误差，P_Leray 在 H^k 有界。常数依赖全部有限剖面与 T，不依赖 L。无需压力紧支撑。

取真实 u_L(0)=V_L(0)；光滑无旋流解全局存在。w=u_L-V_L，w(0)=0，差分方程
w_t-nu Delta w+P_Leray[(V_L·grad)w+(w·grad)V_L+(w·grad)w]=-E_L。
在 ||w||H^k≤1 的连续性区间，高阶能量估计、H^k 代数性质及黏性 Young 吸收给
d/dt ||w||H^k² ≤ C_(nu,k,B)(||w||H^k²+||E_L||H^k²)，
B=sup_L sup_[0,T]||V_L||H^(k+1)<∞（固定有限剖面）。例如用 H^k 乘积界和散度形式将一阶导数交给 grad w 的黏性项；P_Leray 与导数交换。Gronwall 及连续性闭合得 sup_[0,T]||w||H^k→0。(136.6)
轴对称向量场的 U-map 由 u^r/r=∫_0^1 (partial_r u^r)(theta r,z)dtheta 及 H^k→C_b¹ 连续入 L∞；故 U_uL 与 Σ U_vi,L 一致接近。初值热项完全线性且 H_t(U_i(0))=(exp(nu t Delta_3)v_i(0))^r/r（径向向量热方程提升），可逐剖面恢复。固定每个 i 的 v_i 和物理热初值的紧时间 H^k 像，均在远离空间中心时 C¹ 一致趋零（用紧集的 C¹_0 逼近），所以其 U 和热 U 在其他剖面的固定正半径观测点趋零。也可直接使用除以固定 r_j>0 的点值收敛。对每个 j 在 I_j 及其相应缩放/平移观测点，选同一个充分大 L，使真实 R_tr 或 U 的误差小于 gamma lambda_j²/2（有限多个窗口，两个观测点；无需对 m 一致）。
于是各区间分别给 ∫_(I_j)||(R_tr)_-||∞≥gamma(b-a)/2，∫_(I_j)||R_-||∞≥同一常数。时间窗口不交，合计≥m gamma(b-a)/2。取 m 足够大即证两条严格下界。实际基本能量等式成立，初始能量 E，物理总耗散≤E。这是每个固定 m 的一条真实父解；m 变化意味着初值变化，不能据此称为无限历史或首次奇异性。

## 6. 任意小非零旋流的有限正规区间加强

给定额外任意 eta_N,eta_Gamma>0，先按136A选择固定有严格余量（例如两下界均>2M）的基准无旋流轨道。选固定非零非负光滑紧支撑旋流 f_* e_theta（支撑离轴也可）。初值取 u^eps(0)=sqrt(1-eps² E(f_*e_theta)/E) u^0(0)+eps f_*e_theta，eps 足够小。子午与旋流逐点正交，故能量仍恰为 E。初始 N(0)>0，可任意小；Gamma(0) 的 L∞ 可任意小。标准有限区间强解稳定性（对固定基准轨道的上述差分能量与连续性论证）给存在于[0,T]的轴对称光滑真实 NS，||u^eps-u^0||_(C_t H^k)=O(eps)。取 k≥4；此处不声称非零旋流全局存在。

对 f^eps=u^eps_theta，因基准无旋流，D_c(F^eps)≤C||u^eps-u^0||H³²：在 r≥1 用物理 H¹ 及 r≥1；在0<r<1，利用 H²(R²_xy;L²_z)→L∞(R²_xy;L²_z) 的向量值 Sobolev 嵌入，控制沿固定径向射线的 f_r,f_z 的 L²_z 一致范数（均为真实三维一阶导数，角度固定），以及 f/r=∫_0^1 f_r(theta r,z)dtheta（f=0 于轴）。所以 sup D_c=O(eps²)，NS-135B 给 ∫_0^T||U_H^eps||∞=O(eps²)。U-map 的连续性、H_t 的 L∞ contraction 及 R_tr=U-H_t U(0)-U_H 得 R 与 R_tr 都在 L¹_tL∞ 连续恢复；v↦v_- 是 1-Lipschitz。取 eps 足够小保留>M 的两下界。N(0)<eta_N、||Gamma(0)||∞<eta_Gamma；非负非零 Gamma 初值由正规区间 r>0 的强最大值原理保持非零，故真实分母 N(t)>0。量词：先固定 m、尺度、空间分离和基准轨道，再选 eps；不能得到与基准高阶范数无关的 eps 阈值。仍不证明 actual receiver 的带符号平均压缩大。基本能量与小旋流上界共同不足以统一控制全空间 sup 响应。

## 7. 保留实际接收者的较弱吸收条件

NS-135 的 L=3∫||R_-||∞ 是充分的粗上界，不是必须的消费者。对真实 N(t)>0，令 dmu_F=F²r²drdz/N(t)（概率测度），L_R(t)=-3∫_0^t∫R(s)dmu_F(s) ds，Y=e^-L_R N。原真实余额给
Y'+2nu e^-L_R D_c=-3Y∫U_H dmu_F≤3Y||U_H||∞。
若 sup_[0,T] L_R≤K0，K0≥0，N(0)e^K0≤nu²/(6C_H)，NS-135B 和相同连续性论证给 N(t)≤e^K0 N(0)、nu∫D_c≤e^K0 N(0)。证明不需要 L_R 单调或下界：在 sup Y≤2N0 的区间，e^-L_R≥e^-K0；积分吸收后 Y+nu e^-K0∫D_c≤N0，排除首次达到2N0。此修订保留实际带符号接收者及旧条件定理，不宣称已独立控制 L_R，也不改变最终正则性消费者。NS-136A/B 未否定此较弱条件。

下一径向候选 NS-137：停止从基本动能出发控制全空间 sup R 的搜索；固定 actual receiver compression L_R，研究旋流接收者在同一真实历史中迁移至远轴/近轴压缩区的实际占据及耗散成本。以 NS-136 的空间分离/时间尺度构造为判别测试：能否恢复大实际 L_R，或证明接收者的输运-扩散/归一化损失阻止上述 sup 最坏点切换？必须保留真实 F 方程、旧与新响应、分母及净质量增量；不能只用任意选取的概率接收者。若需新的临界子午数据，明确其独立前件和支付来源。NS-128—129 静态论文债务仍开放。

跨轨五维：Object=实际光滑轴对称无旋流（及有限正规区间小旋流）解；Recovery=同一有限父解上的 R_tr/R sup 事件成立，实际 pair-work/receiver/AH source identity 绑定未建立；Budget=精确固定 E 及能量耗散上界不能统一支付该 sup，135B 无漂移预算仍保留；History=每个 m 的事件同一父解，跨 m 初值不同，无无限记录或 first-singular，空间中心可远隔；Uniformity=基本能量与小旋流上界不足，稳定性常数可依赖有限剖面，不是统一临界轨道估计。保持 AH 的 XI-FIRST-SINGULAR-HALL-MARGIN-01，不结清 NS、Gate P、Xi 或生产根债务。 
