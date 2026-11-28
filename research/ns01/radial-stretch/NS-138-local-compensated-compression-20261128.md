# NS-138：局部临界压缩吸收与接替事件的补偿收益判别

日期 2026-11-28（沿用研究日期）。数学来源基准 a1c25db37b0d6e7f8a4de41552d03c45d6c213b3；归档基准 92888f23017f4c9fc52f4b2c39aa21b0c7ec5b4b，保留期间合入的 AH 热损失/根选择/压力审查。接续 [NS-137](NS-137-receiver-succession-net-compression-20261128.md)、[NS-135](NS-135-heat-memory-dissipation-budget-20261128.md)、[NS-132](NS-132-route-audit-20261128.md)。本轮仅检查弱压缩接替的补偿收益和一般强背景的精确单事件判别，不更换核心消费者。手工解析证明，未新增 Lean、数值、独立同行核验或穷尽首创性审查。

## 1. 实际证据、对象、冻结量

实时 BRK：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 candidates、5 core debts 开放、0 core settlements。NS-127 task lean_be87643e2483405aa942262b831b4add verified-lemma/current=true，指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b，范围仅五项径向 L² 预算，不认证本稿。已刷新 delta/trajectory/stagnation/recommendation history；旧周期分支软停滞信号不是本轨否定。related-debt 无匹配，关系 unknown；real dynamics、budget mapping、consumer binding 未建立；无生产账本写入。成本未知。

本轮定向文献查询实际命中 Zhang (2016) DOI 10.4064/ap3856-3-2016，Wang/Huang/Wei/Yu DOI 10.1016/j.jmaa.2023.128050，Rencławowicz/Zajączkowski DOI 10.1007/s00021-019-0447-0，及 Shahmurov arXiv:2610.24142 摘要。加权径向速度与 Hardy–Sobolev 方法有既有研究，本文不声称其单独不等式原创；没有查遍上述论文或认证局部吸收、接替判别的新颖性。Shahmurov 的 actual post-cut quartic production 不同于本稿 q=2 compensated 消费者。

真实光滑无外力轴对称 NS 正规区间，轴上正则、衰减、积分/热-Hodge 恢复合法，N(t)>0。统一 f=u^theta，F=f/r，U=u^r/r，dmu=r dr dz（抑制共同 2π），N=∫f²drdz，D_c=∫(|grad f|²+f²/(2r²))drdz，P=-∫Uf²drdz，S=∫P/N，D_log=nu∫D_c/N。真实余额 N'+2nu D_c=3P。NS-135 的精确分解 U=U_H+R，U_H 使用实际 F² 的无漂移热-Hodge 响应，∫||U_H||∞≤(C_H/nu)∫D_c，R 保留旧流与输运。mu_F=f²drdz/N，L_R=-3∫∫R dmu_F，Z_R=L_R-D_log。故
Z_R=3S-D_log+3∫∫U_H dmu_F。(138.1)
完整 log(N/N0)=3S-2D_log。Z_R 只扣除原黏性的一半，并非完整净质量增量。

## 2. 临界形式估计与弱剖面接替

g=f/sqrt(r) 为轴对称标量；轴上 f=O(r)，故 g=O(sqrt(r))，端点与无穷衰减下分部积分，D_c=||grad g||²_(dmu)+(3/4)||g/r||²_(dmu)。(138.2)
g∈H¹，由有限 N、D_c 及轴截断逼近；C_S 为抑制 2π 的 Sobolev 常数 ||g||₆≤C_S||grad g||₂，C_P=C_S/sqrt(3)。Hölder 3,6,2：
P≤∫(u^r)_- |g| |g/r| dmu≤C_S||(u^r)_-||₃||grad g||₂||g/r||₂≤C_P||(u^r)_-||₃ D_c。(138.3)
最后用 x²+(3/4)y²≥sqrt(3)xy；L³ 可限于接收者支撑。

NS-137 的 v^delta 原型有全时间衰减范数 O(delta)，插值 ||v||₃≤||v||₂^(2/3)||v||∞^(1/3)。进一步选小 delta，保持 s_*>0 的严格结论并使 sup_t||(v^delta)^r_-||₃≤nu/(24C_P)；这是明确强化原型的小性，不声称任意已选 delta 自动符合。标准 NS 缩放保持 L³，缩放后被动剖面的 n_i=n(lambda_i²t)，p_i=lambda_i²p(lambda_i²t)，d_i=lambda_i²d(lambda_i²t)；d_i 是临界耗散。每块 3p_i≤nu d_i/2。任意有限正权 A_i，N_m=ΣA_i n_i，P_m=ΣA_i p_i，D_m=ΣA_i d_i，N_m'+2nu D_m=3P_m。完全分离被动模型有
Z_m(t)=∫(3P_m-nu D_m)/N_m≤-(nu/2)∫D_m/N_m≤0。(138.4)
与剖面数、尺度、质量权无关。此处 Z_m=3S_m-D_log,m，没有实际 U_H；其真实恢复在下节。NS-137 的 gross signed no-go 保留；在足够小的这一原型类中，接替次数不能堆叠正补偿。

## 3. 真实解的轴向局部临界吸收

令 kappa_l(t)=sup_z0 ||(u^r)_-(t)||_{L³(|z-z0|≤l,dmu)}（全径向半轴）。若可测 l(t)>0 满足 a.e. kappa_(l(t))≤nu/(6C_P)，且 A(t)=π²nu/8∫_0^t l(s)^-2 ds 在 T 有限，则
N(t)≤exp(A(t))N0，nu∫_0^t D_c≤(2/3)exp(A(t))N0。(138.5)
Z_R(t)+D_log(t)/2≤A(t)+(2C_H/nu²)exp(A(t))N0。(138.6)

证明：固定时刻、l=l(t)。平方单位分解 chi_j 支撑于 [(j-1)l,(j+1)l]；在 [jl,(j+1)l] 只取 chi_j=cos(π(z-jl)/(2l))，chi_(j+1)=sin(π(z-jl)/(2l))，其余零。Lipschitz 拼接，Σchi²=1，Σ|chi'|²=π²/(4l²) a.e.，Σchi chi'=0。取 f_j=chi_j f；P=ΣP(f_j)，ΣD_c(f_j)=D_c(f)+π²N/(4l²)（平方展开，有限局部重叠，非负积分，H¹ 逼近合法）。逐块使用 (138.3) 得
3P≤(nu/2)D_c+(π²nu/(8l²))N。(138.7)
空间形式估计逐时应用，无需 cutoff 时间导数；不将 f_j 误作独立演化。N'+(3nu/2)D_c≤A'N；乘 e^-A 积分得(138.5)。3S≤D_log/2+A；再由(138.1)和 NS-135B，得(138.6)。无全局 L³ 小性及统一分母下界要求；A 是显式尚待支付的条件，不能由基本能量自动推出。l_lambda(t)=lambda^-1 l(lambda²t) 时 kappa、A 保持 NS 尺度一致。若逼近终时有统一 A 界和原正规性假设，可接 NS-132 的 B_c/B² 与联合 J,Omega 条件续解链，不声称无条件正则性。

## 4. NS-137 真实多尺度解上的成本分离

固定有限 m、lambda_i、A_i，使 NS-137 的 S_m(T) 有任意大严格余量、子午总能量<E/2；基础小背景取§2阈值。选足够小的真实旋流扰动 eps，使各固定块 sup_[0,T]||(u_i^eps)^r_-||₃≤nu/(12C_P)，同时 N0、Gamma0、绝对 D_c 可任意小。储备块选同一小无旋流原型的标准 NS 缩放，参数 E(v)/E_res，精确补足能量且不增大临界范数。沿共同轴平移各块、中心间距≥L。NS-136/137 的固定有限剖面稳定性给同初值真实解在[0,T]存在，C_tH^k 趋近速度和，N、S、D_c 恢复仍用原方法。初始紧支撑不交故 E 精确相加。

l=L/8 时任意 slab 至多靠近一个中心（距离 slab <L/8）；其余块处在各自 |z-z_i|≥L/8 尾部。固定有限剖面的紧时间 C_t L³ 像有一致尾部；有限尾部和及真实解相对速度和的 H^k→L³ 误差可任意小，负部映射 Lipschitz，故足够大 L 有 kappa_(L/8)≤nu/(6C_P)。由 (138.6)，
sup_t Z_R≤8π²nu T/L²+(2C_H/nu²)exp(8π²nu T/L²)N0。(138.8)
形式常数不含块数、尺度、权重；达到局部条件的 L 依赖固定有限数据。不宣称任意已选 NS-137 储备块或有限距离自动满足。

实际推论：任给 E,T,nu,M,eta,zeta>0，存在同一真实光滑轴对称解，E 固定、0<N0<eta、||Gamma0||∞<eta、nu∫D_c<eta、L_R(T)>M，同时 sup_[0,T] Z_R≤zeta。先固定足够大 gross 余量的有限参数，选 eps 使质量与旋流小性、恢复误差、(138.8)第二项足够小，最后选 L 使全部恢复及第一项足够小。每个 m 是不同初值，不是同一无限首次奇异历史。由(138.6)，D_log(T)≥2[L_R(T)-A(T)-(2C_H/nu²)e^A(T)N0]，并且 log(N/N0)≤A-(3/2)D_log。大 gross 收益必须在这类构造中承担大相对损失，即便绝对耗散小。该判据非全局小数据：在初始支撑不交的 m 个同原型缩放块上，负径向 L³ 范数三次方相加，初值范数≥m^(1/3)||(v^r)_-(0)||₃（原型非零负部），局部条件仍能满足。

## 5. 强压缩的完整单事件判别

取一般真实全局光滑无旋流背景 v、光滑紧支撑轴正则初值和其真实被动旋流，要求 n>0、n→0、∫_0^∞||U_v||∞<∞，n'=3p-2nu d（d=D_c）。由此 n 有界、∫|p|、∫d 有限。强背景的这些全时前件仍需具体证明。完全分离混合 Z_m=(3S_m+log(N_m(t)/N_m(0)))/2。旧初始 B=N_m(0)>0，新增权 A_new=xi B，xi>0。由 NS-137 (137.8) 及固定 t>0 的 n(lambda²t)→0：
lim_(lambda→∞)(Z_(m+1)(t)-Z_m(t))=J(xi)
=1/2 [3∫_0^∞ xi p(s)/(1+xi n(s))ds -log(1+xi n(0))]
=∫_0^∞ xi(3p-nu d)/(1+xi n)ds。(138.9)
后一式由 n'/(1+xi n) 积分；前件下各项可积。弱背景 3p≤nu d/2 给 3p-nu d≤n'/3，故 J(xi)≤-(1/3)log(1+xi n(0))。(138.10)
一般背景 xi↓0 有 J(xi)/xi→(3∫p-n(0))/2；xi↑∞ 时压缩项绝对值≤∫|p|/n<∞，故 J→-∞。因此 3∫p>n(0) 是正 J 的充分条件，不是必要条件。

条件放大桥：若真实单剖面满足以上全部前件且存在固定 xi>0 使 J(xi)>0，则每次选 A_new=xi N_m(0)，lambda 充分大获得≥J(xi)/2 的终端 Z 增量，并令新增基本动能可和。从有限基准块归纳得 Z_m(T) 任意大；按 NS-137 的固定有限参数→小非零旋流→大空间分离恢复真实 S 与非零端点质量比，故恢复 Z_U=(3S+log(N/N0))/2，再由 |Z_R-Z_U|≤3C_H/nu∫D_c 小量恢复实际 Z_R。这样正 J 足以构造 fixed E,nu,T、小 N0/Gamma/绝对 D_c 下的任意大实际补偿量，但本轮未实现正 J。反之若固定原型全部 xi 的 J≤0，只排除该原型的完整快速接替极限，不排除有限尺度交互或其他背景。

普适瞬时非正也不成立：取紧支撑截断 psi=z exp(-r²-z²)，核心 z=0 上 U<0，选非零 f_* 支撑于压缩区域，P_*>0；放大子午幅度 alpha 使 3alpha P_*>nu D_c(f_*)，旋流取小 eps。真实初时 U_H(0)=0，故 Z_R'(0)>0；标准 NS 缩放可将初始能量归一化到任意 E，导数符号不变。该有限局部例不证明全时间 J>0，更不证明无界补偿。 

## 6. 研究裁定与下一项

NS-137 gross no-go 保留，弱原型接替的相对耗散成本已明确；真实局部吸收与完整单事件 J 判别是本轮增量。NS-139 只检验强无旋流背景的真实被动旋流能否满足 J(xi)>0（优先 3∫p>n(0)）或给出适用域明确的非正证明。不得把瞬时正补偿重复算成完整接替正收益。局部尺度 ∫l^-2 另有未结债务，不能由基本能量自动支付。NS-128—129 仍为独立论文验收债务。
跨轨五维：Object=实际有限正规轴对称解及实际被动旋流；Recovery=分母、D_c、有限同轨与空间形式已绑定，AH 原生查询未绑定；Budget=真实相对耗散只扣一次，U_H 采用原热预算，A 未自动支付；History=有限同父而非首次奇异无限历史；Uniformity=局部形式常数独立块数与尺度，分离距离及稳定性依赖固定有限数据，正 J 未实现。保持 AH XI-FIRST-SINGULAR-HALL-DUAL-01，不改生产契约、核心消费者、预算或结算。
