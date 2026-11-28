# NS-1—144 路线复盘与消费者约化审计（2026-11-28）

类型：阶段性研究复盘，不是新增 NS 步号、独立同行审查、生产验收或对 Ξ 主目标的重新选择。
基准：径向 NS-144 发布 commit 7bf9220ff17f551509231e1a0bf13833796583d8；写入前 main 已经由 PR #40 更新到 3437931119af2151c33b312f3d039a3262203294，实际核对 NS-144 blob 未变。保留 Ξ v0.8 及其前置 XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01。

## 1. 证据范围与方向

主要材料：[冻结包](FREEZE.md)（blob c25d3513f5da3ef37c682d2c1cf25e00725a2a1e）、[证据索引](EVIDENCE_INDEX.md)、[NS-1—132](NS-132-route-audit-20261128.md)（blob 5be63b3ac72485fbcf24ebd92735e8bc2a50648a）、[NS-144](NS-144-conservative-vorticity-hardy-20261128.md)（blob c65f4fb7e24aad85498216f8c8fa56ab6265b188）。直接读取阶段摘要及 130、133—144 承重原件的相关部分；NS-1—107 完整逐步历史及静态最终英文稿未恢复，不能声明逐条全验。早期证据以原冻结包和实际回执为准。

- NS-1—110：基本物理能量给独立径向预算，频率分辨核控制优于粗包络；移动频带产生额外 B² 支付，位置/相位信息不能从包络恢复。不是同一真实无限历史。
- NS-111—120：静态 minimax 恢复误差 sqrt(log K) 与相容场 Cauchy–Schwarz 近饱和见证候选；不能推成正则性判据的最优性。
- NS-121—129：实际形式核验的径向积分、截断、乘积空间和因子预算；128/129 具体轴向包络、完整五项残差及独立范数渐近仍开放。
- NS-130—132：近对齐可在真实局部解中持续，采用修订 130.3R；B² <= 2||Gamma||∞² B_c <= sqrt(2)||Gamma||∞² D_c。若全局临界 D_c 时间可积，则有通向联合 J/Ω 能量与续解的充分桥；基本能量不支付 D_c。
- NS-133—140：指定源反例（133）与真实小旋流扰动（134）分开；135 热-Hodge 记忆正估计；136—137 多尺度／接替否定若干 gross 统一控制；138—139 完整事件补偿，任意固定部分相对扣除不足；140 固定能量、局部质量可小而全局暂态 N 膨胀。139—140 依赖 Hill 光滑恢复、无黏极限、被动旋流扰动与有限复制，优先独立审查。它们至多否定所列估计，不是奇异性见证，也不构成单一无限父解。
- NS-141—144：局部真实平方源、旧源／外源分配，先经完整生成速度、外场形式及传播；144 对原二次消费者改走截面总变差 + Hardy 的短路径。142/143 的更强速度消费者没有被恢复或结清。

## 2. NS-144 关键链重核

沿原正规区间、光滑轴对称 cutoff 与衰减/轴正则条件，f=u^theta，g=chi f/sqrt(r)，dbar x=dx/(2pi)，N_chi=∫chi² f² dr dz，D_chi=∫(|grad(chi f)|²+chi²f²/(2r²))dr dz=||grad g||²+3||g/r||²/4，P_chi=nu∫D_chi。零初值生成分量 eta=omega_chi^theta=r Omega_chi 使用同一个真实子午漂移 b。

保守方程为 eta_t+div_rz(b eta)=nu[partial_r(eta_r+eta/r)+eta_zz]+partial_z(g²)。Kato 轴通量非正。L_chi=∫|eta|dr dz=||Omega_chi||_(L¹(dbar x)) <= 2 P_chi/(sqrt(3)nu)：2||g/r||_2||g_z||_2 <= (2/sqrt(3))D_chi。原文五维 Newton 核梯度、角积分降维给 |U_chi(x)| <= (3/2)∫|Omega_chi(y)|/|x-y|² dbar y。三维平移 Hardy 常数 4 给 ∫|U_chi|g² dbar x <= 6 L_chi D_chi。由 P_chi'=nu D_chi，时间积分常数为 6sqrt(3)：

3∫_a^t∫|U_chi|chi² f² dr dz ds <= 6sqrt(3) P_chi(t)²/nu².

未发现上述三个承重计算错误；仍是正规解范围的手工解析核查，不是 Lean 或独立同行复核。绝对功界没有外部变形、完整速度临界范数或 E_R 的小性前件，不代表 E_R 本身有界。与 NS-142 的 M 小性不是无条件逻辑支配：144 使用 P 小性作为吸收阈值。P 是临界加权耗散且含截断成本，不能当物理基本耗散。累计功的上界不是同源功符号或生成涡量浓度下界。

令 P*=nu²/(6sqrt(3)), A=N_chi(a)+sup I_ext。原余额 N+2P-P²/P* <= N(a)+I_ext。当 A<P*，连续性给 P<=P*(1-sqrt(1-A/P*))；必须独立支付 A。没有从本式获得 A 控制、首奇异局部 epsilon-regularity 或全局 D_c 有限。

## 3. 文献定位（不宣称穷尽或新颖性）

Liu, arXiv:2103.11200v2 §3.3 (https://arxiv.org/abs/2103.11200) 已有带旋流强迫的截面涡量 L¹ 估计及其加权旋流导数控制；Gallay–Šverák, Remarks on the Cauchy problem for the axisymmetric Navier–Stokes equations (2015) 已有无旋流保守结构。144A 的基本机制非原创。Shahmurov, https://arxiv.org/abs/2604.21213 与 https://arxiv.org/abs/2610.24142 已处理临界旋流余额、signed compression、旧流及截点后生成响应。144 候选贡献须限于同一真实漂移、局部平方源标记、原二次接收者及累计绝对功的显式组合；尚未证明此组合在文献中不存在。Palasek 的对数正则性改进与 Barker–Hu 的旋流范数膨胀不等同于指定记录 minimax 或 140 的全部量词；不得仅据对象不同宣布首创。

## 4. 当前 BRK 证据

实际回读 NS_INTERACTION_DEV_V01：contract 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，revision 1，19 candidates，五项 root obligations 未结清，verified_results/consumers/payments 为空。当前冻结域为归一化周期瞬时场，不是此真实全空间轴对称 PDE。历史相容、数学预算绑定及 joint-budget transport 未建立；旧周期分支的停滞信号不自动迁移。

实际抽查回执：
- 123 lean_5226a5919d944a30850483deac98a84e，125 lean_3567f1e01bd544d6a440148052b06ab7：historical/current=false。
- 126 lean_84d1cafdf9d144f59cf93f49dc90d8fc：historical/current=false，recorded_policy_current=true。冻结时的 current 不是今日 current；不表示原有证明数学上失效。
- 127 lean_be87643e2483405aa942262b831b4add：verified-lemma/current=true；仅五个实际径向 L² 因子归属与范数预算，axioms Classical.choice, Quot.sound, propext；debt_settlement=false。
- 130—144 的动力学主张没有本次 Lean 回执；Git 可追溯性不是数学证书。未重跑证明、未提交新工作区、未修改契约、无结清。

## 5. 接续优先级与停止条件

固定正规截点 a 的旧 Ω 分量满足同漂移齐次方程，物理 L² 收缩、L∞ 最大值原理；由 Hodge 核近远分割，||U_old||∞ <= C||Ω(a)||_2^(2/3)||Ω(a)||∞^(1/3)。这是既有旧流估计的特例（Shahmurov 2610.24142 §3），不是新的瓶颈；固定 a 有限而移动截点趋奇异时未证一致。不能在每次窗口重置时免费清除先前生成的涡量。

同一固定 chi 的时间分割 I_i，令 P_i(t)=nu∫_(I_i∩[a,t])D_chi。对每个源时间标记和实际接收 I_j，144 给 3∫_(I_j)∫|U_i|chi² f² <= (12sqrt(3)/nu²)∫_(I_j)P_i dP_chi。对角上界 6sqrt(3)(ΔP_i)²/nu²，早源 i<j 交叉上界 12sqrt(3)ΔP_iΔP_j/nu²。全部相加仍是 6sqrt(3)(ΣΔP_i)²/nu²。此为上界核算，不是实际工作下界；仅细分时间不提供更小的全历史预算。空间分割亦须保留 cutoff 开销及交叉作用。

NS-145 候选聚焦真实外源对原窗口的直接输入及 cutoff signed flux；先在固定轴心球及同一实际父解上对外源生成 Ω 作近场质量与加权远尾拆分，目标是从独立数据控制近场形式系数、远场时间预算和边界流，而非假设欲证 P 或 I_ext 小。成功是明确尺度/历史统一的独立预算，或限定真实 NS 的反例；若只得到条件假设、指定漂移反例或换消费者，标记相应作用域并停止该子方向。不要重复搜索全空间 sup 变形的基本能量界、静态严格对齐改善、固定部分扣除或为 q=2 强行恢复完整速度。

两篇可能的独立成果：静态恢复误差／锐性（完成 128/129 和原量词核验）；真实局部同源累计功（优先独立复审 144，与 141—143 作区别、检查先例）。139/140 可作为另一篇精确障碍候选，需更严格复核。局部吸收不自动给局部到全局覆盖、尺度一致历史容量或一般三维 NS。与 Ξ 的桥仅是可研究的源身份／载体／共同支付；D_chi 不能直接认作有限父物理测度，尚未在真实同一 occurrence family 上得到 divergent demand 和 uniform Hall。保留当前 Ξ v0.8 的主桥与商保守性前置；本复盘未激活新主任务。
