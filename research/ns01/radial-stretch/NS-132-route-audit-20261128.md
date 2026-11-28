# NS-1—132 路线复盘：临界预算桥、瞬时压缩障碍与时间反馈前沿

2026-11-28。基准 main f2feaef8f53f6beae518c5c551c42262fa1a31b0，本轨前稿 8873eef3264f0010259bbc7d065c7416aa1f8578。依据 [Freeze 1.0](FREEZE.md)、[NS-130](NS-130-dynamic-alignment-20261128.md)、[径向核原件](historical_sources/extracted/source/NS_RADIAL_ENVELOPE.md)、[移动频带原件](historical_sources/extracted/source/NS_MOVING_BAND.md)，以及本会话 NS-131/132 解析推导。此为复盘修订与新解析组合，不是早期完整聊天原文；NS-1—107 完整证明未恢复，v0.1b-EN 仍缺原件。

## 1. 裁定与证据

NS-108—110 独立径向预算、24 常数椭圆核、移动频带 no-go 保留；no-go 只对抽象独立包络模型。NS-111—120 静态锐性/相位恢复仍为独立论文候选。NS-121—127 获得实际解析子链，128—129 未完成。NS-130.3R 修正几何项后因子方程与归一化对齐演化通过手工核对；完全对齐点二阶式条件成立，不保证存在该点；130.4 真实局部解大尺度低耗散持续性保留，非同父临界集中历史。131.1—131.4 在全空间椭圆核及积分合法前件下成立；只覆盖径向子项。132.2 临界旋流余额成立，但为已知加权框架特例。术语修正：基本动能/131 的时间支付在 NS 集中缩放下因子 lambda^-1，常规 PDE 术语为超临界控制，不是临界支付。

实时 BRK：research NS_INTERACTION_DEV_V01，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，revision 1，19 候选、根结算0、五根债务开放。NS-127 task lean_be87643e2483405aa942262b831b4add / attempt_c599bf20e31548b0ab3267f7aa787ca1 实际 current=true，指纹 34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b，实际公理 Classical.choice, Quot.sound, propext。作用域仅五个真实径向因子 L2 归属/范数界；不能认证 PDE、消费者、历史或全 NS。delta/trajectory/stagnation 回读只涵盖旧周期分支，存在 representation-churn 等软信号，不证明当前真实径向轨数学无价值；related debt 搜索无匹配不证明无关。real dynamics、budget mapping、typed recovery 未建立。复盘新结果为手工解析，未提交 Lean 或做独立同行验收，未修改生产账本。

## 2. 131—132 恢复及临界桥

统一 dmu=r dr dz，抑制 2pi；f=u^theta，F=f/r，Gamma=rf，U=u^r/r，V=U_z，J=-F_z，Omega=omega^theta/r，j=J_r，h=fV。真实光滑无外力轴对称全空间解，充分衰减/轴正则性/合法积分与时间求导；非周期场。D_J=||grad J||²+∫J(0,z)²dz，D_Omega 同理。

W(r)=sup_z|Gamma|，B=∫ W²/r² dr，M(t)=||Gamma||∞≤M*=M(0)。基本能量给 ∫B≤Ekin/nu。旧核 Q=||h||²≤24 B X Y，X=||Omega||，Y=||Omega_z||。危险集 D_kappa: T_z=-<j,h>≥kappa nu D_J>0。c=-<j,h>/(||j||||h||)>0，a=||j||≤sqrt(D_J)；故 Q≥kappa²nu²D_J/c²，Theta=D_J/(XY)≤24c²B/(kappa²nu²)。危险集上分母正；∫_D Theta≤24 Ekin/(kappa²nu³)。该积分因子 lambda^-1，不能保证奇异历史发散。

Gamma 方程 D_t Gamma=nu(Gamma_rr-r^-1 Gamma_r+Gamma_zz)。以 Gamma/r 测试的动能式为 Etheta'+nu∫|grad Gamma|²/r drdz=-∫U Gamma²/r drdz，与普通旋流动能同一预算。NS-132 临界式 C=1/2∫ f² drdz，
C'+nu D_c=(3/2)P，
D_c=∫(|grad f|²+f²/(2r²))drdz，P=-∫Uf²drdz。
推导：平面 div b=-U，输运贡献 +1/2∫Uf²；径向 1/r 扩散项为 +nu/2∫f²/r²（边界 f=O(r)），几何势 -nu∫f²/r²。C 尺度不变，D_c 和 P 缩放 lambda²。若 K_eff=∫(-U)_+ f² /∫f²/r²≤nu/6（分母非零；f=0 单独处理），则 C'+nu∫(|grad f|²+f²/(4r²))≤0。仅条件性。

本次新增解析组合：B_c=∫ W²/r³ dr。双侧一维 FTC 给 sup_z f²≤∫|f f_z|dz；G=∫f²/r² drdz，Z=∫f_z² drdz。因此 B_c≤sqrt(G Z)≤D_c/sqrt(2)。令 s=1/r，w(s)=W(1/s)²≤M²，则 B=∫w，B_c=∫sw。M>0、B有限时取 a=B/M²。点态 (s-a)(w-M² 1_(0,a))≥0，积分且两者质量相等，得 B_c≥B²/(2M²)。M=0 时各预算零；可用截断处理非负积分。故 B²≤2M²B_c≤sqrt(2)M²D_c。于是 ∫B²≤sqrt(2)M*²∫D_c；且 ∫_D Theta²≤576 sqrt(2)M*²/(kappa^4 nu^4)∫D_c。这是临界、单向、全空间估计，不是独立耗散有限性。旧 B² 债务可由这个上游预算充分支付；并非等价或自动结清。

## 3. 原联合 J,Omega 消费者的条件闭合

标准精确能量（同上光滑、衰减及轴迹前件）1/2 A_lambda'+nu(D_J+lambda D_Omega)=T_z+T_r-2lambda∫FJ Omega dmu，A_lambda=||J||²+lambda||Omega||²，T_r=∫f J_z U_r dmu。原始 signed 项均保留；使用绝对值为充分上界，不替换消费者。

T_z≤(nu/4)||grad J||²+(lambda nu/4)||grad Omega||²+576/(lambda nu³) B²||Omega||²，来自 Q≤24BXY 及两次 Young。T_r≤M*/sqrt(8)||J_z||||Omega_z||，因 ∥L5 U∥²=∥Delta_a U∥²+8∥U_r/r∥²+2∫V(0,z)²dz，L5U=Omega_z；故 T_r≤nu/4||J_z||²+M*²/(8nu)||Omega_z||²。选 lambda≥max(1,M*²/(2nu²))，第二项≤lambda nu/4||Omega_z||²。

对 v=J,Omega，g(r)=||v(r,·)||_L²_z，g 的弱径向导数满足 |g'|≤||v_r(r,·)||_L²_z。二维径向 GN 给 (∫r g^4 dr)^1/2≤C_G ||v||||v_r||（固定绝对常数）。∫|F|v² dmu≤∫sup_z|f|g²dr≤sqrt(B_c)(∫rg^4)^1/2。于是 -2lambda∫FJ Omega≤lambda∫|F|(J²+Omega²)≤nu/4||J_r||²+lambda nu/4||Omega_r||²+C_G² B_c/nu*(lambda²||J||²+lambda||Omega||²)。三项预算相加保守保留 nu/4(D_J+lambda D_Omega)；不重复使用吸收份额。得
1/2 A_lambda'+nu/4(D_J+lambda D_Omega)≤C_(nu,M*,lambda) B_c A_lambda。
只要 ∫B_c 有限即可 Gronwall；∫D_c 有限是充分条件。初值 J,Omega L² 有限，标准适用域中 Ω L∞_t L² 的续解判据（Palasek §5.1 指向 Chen–Fang–Zhang Lemma 3.1）；本稿不是无条件正则性，也未审查 B_c 条件的文献新颖性。有限 R 版本须恢复边界通量、局部 Hodge 误差。

## 4. 文献重合与正确上游消费者

实际读取 HTML：Palasek arXiv:2610.29012v1 (2026-10-21) https://arxiv.org/html/2610.29012v1 ，§4–5 处理 sqrt(log K) 伸展及 5/4 判据；不声称本研究改善该指数。Shahmurov arXiv:2604.21213v3 (2026-09-03) https://arxiv.org/html/2604.21213v3 ，(1.4)—(1.10), Theorem 3.1, §8：d=-1/2,p=2 (critical q=2) 恰好给 NS-132，非新发现；Y=r^-1/2 f，∫|grad Y|² dmu=∫|grad f|²drdz-1/4∫f²/r²drdz，另 3/4 Hardy 项合成 D_c。已有更一般的 signed action 续解条件。令 Ubar=∫Uf²/∫f²，S(t)=-∫_(t0)^t Ubar。C'+nu D_c= -3 Ubar C；(e^-3S C)'+nu e^-3S D_c=0。若 sup S≤K，则 C≤e^(3K) C(t0)、nu∫D_c≤e^(3K) C(t0)。零旋流单独处理。上游目标应保留带符号归一化作用量，而不以粗的 ∫||U_-||∞ 或 K_eff 逐时小性替换。此已知条件，不宣称原创。

Shahmurov 该文 Theorem 6.1/Remark 6.3 对 alpha∈[1,5] 的瞬时冻结 F Hodge 源响应给非增压缩；本轨 P=-∫UF² r²drdz 恰为 alpha=2。令 phi=(-L5)^-1 ∂z(F²)，Udot_src=-∂z phi，则该源在冻结 F 时对 P 的贡献
-∫Udot_src F² r² drdz=-∫(|grad phi|² r²+phi²/2)drdz≤0。
这个符号不能外推到真实延迟响应或 P 的全时间导数。另读 arXiv:2610.24142v1 https://arxiv.org/html/2610.24142v1 的摘要和方程/研究结构，已有 post-cut source-generated meridional current、累计功、完整历史框架。未逐条审其所有证明，不认证 NS 总结论；下一步不得重复其已完成命题，必须具体对照源生成、正 newborn source 与 signed compression 这两个不同消费者。

## 5. 关闭原拟 NS-133 的瞬时压缩小性推论

取 NS-130 §5.1 简化 Gaussian 初值：psi=e^(-r²-z²)，U=2z e^(-r²-z²)，f=r(f_delta A_ell+g_delta B_gauss)，A_ell=e^(-z²/ell²)，B_gauss=-2z e^(-z²)，f_delta=chi/(r²+delta²)，g_delta=-chi log(r²+delta²)/2，ell=delta^-4。非负偶 C∞ 截断、delta小，c=-<j,h>/(||j||||h||)→1；每一固定 delta 给实际 Schwartz 无散度初值（不要求论文的 Ω 径向分离）。P=-∫Uf²drdz 的对角项奇消，交叉项精确为 8(∫r² e^-r² f_delta g_delta dr)(∫z² e^-2z² A_ell dz)>0。
独立缩放子午速度 alpha>0、旋流 beta>0 后，j=beta j*,h=alpha beta h*，c不变，R=T_z/(nu D_J)=alpha R*，K_eff=alpha K_eff*, P=alpha beta²P*, D_c=beta²D_c*。选 delta 达到任意 c≥1-eta，再取 alpha 使 R≥任意 kappa、K_eff 任意大且 C'(0)>0；beta可令 M≤任意正 epsilon。标准 NS 缩放 u_lambda=lambda u(lambda x) 可将初始动能调为任意 E>0（E_lambda=lambda^-1 E），上述无量纲比及 M 不变，C' 同号。局部适定性使严格条件短时间保持。未给出统一内在持续时间、固定几何支撑、高阶范数或同父奇异轨道。因此只否定瞬时近饱和+危险强度下界（即使固定基本动能和小环量）推出压缩吸收或 C'≤0；不否定临界长期反饱和及历史支付。

## 6. 下一步与跨轨边界

暂停新增加权能量、机械形式化及由瞬时对齐推出压缩小性的搜索。NS-133 重定向：以真实 signed normalized compression S 的累计增长为上游目标；先对照 Shahmurov §6 和 2610.24142，分解同一真实解在 regular cut 后的旧 Omega 与源 Omega（同一实际漂移）及 Hodge U。保留冻结 F 的负源响应，检查随时间变化的 F 权重、输运交换、非局部延迟项是否可以由既有独立预算支付。一次推进成功标准：精确且不重复的实际符号/积分控制，或固定作用域内的时间反馈障碍；仅重写恒等式或假定 S 有界不算新增正则性成果。不要声称任意光滑记录或瞬时反例实现首次奇异父历史。静态论文 P04-b/NS-128—129 等保留独立候选，不作为动态研究启动门槛。

跨轨 object：轴对称全空间实际解 vs AH first-singular record；recovery：真实压缩密度、signed P、C 非零归一化、J/Omega/危险子项与 AH 源身份绑定；budget：基本能量与 D_c 不重复计费，D_c 有限性仍未证；history：同一父轨道及实际漂移、source ownership/参与度未建立；uniformity：原 B_c 桥尺度一致，但首奇异历史的非稀疏和正支付尚未得到。保持 AH 主线当前 fresh-carrier 问题，不把本轨 no-go 升级为其反例或对 general NS 的裁定。无新 Lean、独立同行审查、完整首创性检索或实测研发成本。 
