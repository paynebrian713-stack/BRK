# AH132 附属估计：实际移动截断测试态的 Gaussian 容量

日期：2026-11-28（Asia/Shanghai）。初始基准：`f2feaef8f53f6beae518c5c551c42262fa1a31b0`；整合基准：`ee9f3bb1450279892ed1b7b6a8cb1fc788cad6c8`，保留并发径向交接与原主任务状态。本篇补 [AH131–133 work 审查](ah131-133-work-ownership-audit.md) 留下的“裸态能量到实际 cutoff 测试态能量”估计，保持当前 Ξ 消费者与 first-singular fresh-carrier 主目标不变。

来源为用户提供的 REC-AH-04B（SHA-256 `f5590c432330c6acf4f132a19b6cc724fbd5a1a75fbb527ac690e423d36ccbfc`），特别是 AH132 第474–501行和 AH133 第581–583行。卡片中的实际测试含 \(\chi_{R_n}Z_n\)，而非裸 Z。下文独立写出所需乘子估计及其准确前件；不把卡片的历史 PAID 标签当作本轮数学证书。

## 1. 明确约定与精确命题

在 \(\mathbb R^3\) 上固定 Gaussian 约定

\[
G_\theta(x)=(4\pi\theta)^{-3/2}e^{-|x|^2/(4\theta)},\qquad \theta>0.
\]

时间 \(s\in[0,\delta]\)，\(\delta>0\)。令 \(0<\theta(s)\le\theta_+<\infty\)。令 Z(s,x) 为真实向量函数，χ(s,x) 为实值、空间 C¹ 且紧支撑的 cutoff；允许 χ、其中心和半径随 s 改变。假设这些函数及空间导数联合可测，以下质量与 Dirichlet 积分有限；充分的正则性例子是光滑 Z 与光滑移动 cutoff。

对固定常数 \(a_0,a_1\ge0\) 和半径函数 \(R(s)\ge r_0>0\)，假设

\[
|\chi(s,x)|\le a_0,\qquad |\nabla_x\chi(s,x)|\le a_1/R(s).
\]

不要求 χ 单调或非负。定义实际积分

\[
M(s)=\int_{\mathbb R^3}|Z(s,x)|^2G_{\theta(s)}(x)\,dx,
\]
\[
D_\theta(Z)=\int_0^\delta\theta(s)\int_{\mathbb R^3}|\nabla_xZ|_F^2G_{\theta(s)}\,dx\,ds,
\quad
K_\theta(Z)=\int_0^\delta\theta(s)M(s)\,ds,
\]
\[
E_\chi(Z)=\int_0^\delta\theta(s)\int_{\mathbb R^3}|\nabla_x(\chi Z)|_F^2G_{\theta(s)}\,dx\,ds.
\]

这里 \(|\cdot|_F\) 是向量场梯度矩阵的 Frobenius 范数，不把任何上述积分当作自由变量或待假设的目标值。

**乘子引理。** 成立

\[
\boxed{
E_\chi(Z)\le 2a_0^2D_\theta(Z)
+2a_1^2\int_0^\delta\frac{\theta(s)M(s)}{R(s)^2}\,ds
\le 2a_0^2D_\theta(Z)+\frac{2a_1^2}{r_0^2}K_\theta(Z).
}
\tag{1}
\]

若另有实际加权质量界 \(M(s)\le\kappa\) 几乎处处成立，则

\[
\boxed{E_\chi(Z)\le2a_0^2D_\theta(Z)+2a_1^2\theta_+\kappa\delta/r_0^2.}
\tag{2}
\]

无需 \(Z\in L^2(dx)\)，也无需全空间点态 \(|Z|^2\le\kappa\)。这里的质量前件是 Gaussian 加权 L² 界。

## 2. 完整证明

空间乘积法则给

\[
\nabla(\chi Z)=\chi\nabla Z+Z\otimes\nabla\chi.
\]

矩阵内积上的 \(2\langle A,B\rangle\le |A|_F^2+|B|_F^2\) 以及
\(|Z\otimes\nabla\chi|_F^2=|Z|^2|\nabla\chi|^2\) 给出逐点不等式

\[
|\nabla(\chi Z)|_F^2
\le2a_0^2|\nabla Z|_F^2+2a_1^2R(s)^{-2}|Z|^2.
\]

乘以非负的 \(\theta(s)G_{\theta(s)}(x)\)，对实际空间、时间变量积分，即得(1)。再用 \(R\ge r_0\)、\(\theta\le\theta_+\)、\(M\le\kappa\) 得(2)。证明没有对移动 cutoff 或 θ 取时间导数，因此此处不产生时间 connection 项；这不等于在动态演化方程中也可忽略这些项。

## 3. 与 OU 容量的准确接口

对固定 θ，取本篇明确约定的未移位 OU 表达式

\[
A_\theta=-\theta\Delta+\tfrac12x\cdot\nabla.
\]

对紧支撑光滑向量测试 ψ，\(\nabla G_\theta=-xG_\theta/(2\theta)\)。逐分量分部积分给

\[
\int\psi\cdot A_\theta\psi\,G_\theta
=\theta\int|\nabla\psi|_F^2G_\theta.
\tag{3}
\]

分部积分中的 Gaussian 梯度项与 drift 项精确抵消。这为容量选择了具体的 Dirichlet form。

**谱表述的额外前件。** 若使用该 form 对应的非负自伴实现，并且半范数记号确实满足
\(\|A_\theta^{1/2}\psi\|^2=\theta\int|\nabla\psi|_F^2G_\theta\)，则(1)就是实际 \(\psi=\chi Z\) 的 OU form 容量上界。本篇没有独立重建该自伴实现、Hermite 完备性或函数域理论，谱记号不被用来冒充已经取得 Lean 证明。

若历史 \(H_{\Theta_n}\) 的 Gaussian、diffusion 系数或零阶移位与这里不同，先做精确 adapter。特别是 \(H=A_\theta+bI\)、\(b\ge0\) 时，容量另有
\(b\|\chi Z\|_{L^2(G_\theta)}^2\)，其时间积分至多 \(ba_0^2\int_0^\delta M(s)ds\)。不能默默删除这项或更改 H 的定义。

因此，在确切匹配本篇 form，\(C_D,d_n,\kappa\ge0\)，且已有 \(D_\theta(Z_n)\le C_Dd_n\)、\(M_n(s)\le\kappa\)、\(\theta_n\le\theta_+\)、\(R_n\ge r_0\) 的条件下，得到真正含截断的预算

\[
\int_0^{\delta_n}\|A_{\theta_n(s)}^{1/2}(\chi_n Z_n)\|^2ds
\le C_*\,(d_n+\kappa\delta_n),
\quad
C_*:=\max\{2a_0^2C_D,\,2a_1^2\theta_+/r_0^2\}.
\tag{4}
\]

常数不依赖 n 或单条记录的半径逃逸，只依赖已列统一前件。这里 d_n 是标量耗散预算，绝非 AH131 的输运向量 \(d_n^*\)。前件是否由实际 AH 查询满足仍须核对完整定义，不能将(4)直接宣布为 AH132 已完成的形式验收。

## 4. work-tail 下界怎样合法使用这个预算

对每个 s，若 P_s 为 A 的高谱投影，与 A 可交换且避开零模，定义实际测试态 \(\psi_s=\chi_sZ_s\)。在相应定义域及可积性前件下，

\[
\mathcal W_P:=\int_0^\delta|\langle P_sf_s,P_s\psi_s\rangle_{L^2(G_{\theta(s)})}|ds,
\quad
\mathcal B_P:=\int_0^\delta\|A^{-1/2}P_sf_s\|^2ds.
\]

逐时谱对偶及时间 Cauchy–Schwarz 给

\[
\mathcal W_P^2
\le\mathcal B_P\int_0^\delta\|A^{1/2}P_s\psi_s\|^2ds
\le\mathcal B_PE_\chi(Z).
\]

若对**这个实际投影与配对**已有 \(\mathcal W_P\ge w_*>0\)，并有(4)、\(C_*>0\) 及 \(d_n+\kappa\delta_n>0\)，则

\[
\boxed{\mathcal B_P\ge\frac{w_*^2}{C_*(d_n+\kappa\delta_n)}.}
\tag{5}
\]

这说明 cutoff 能量项如何进入 AH132 型对偶估计。它没有从 raw source norm 推出 work floor；也没有把卡片未展开的 \(p_{n,m}\)、signed net work 和绝对 variation 定义补成任意一种模型。若使用逐模绝对 work 的总变差，需对实际逐模配对使用相应的时间–谱 Cauchy，并先匹配其谱分解，而不是把它默认为上述单个 P 的 net pairing。

P 和 θ 随时间变化不妨碍逐时不等式；但本篇没有对此类变化求时间导数，也就没有支付 AH133 的 transport/projector connection、co-moving evolution 或未来响应稳定性。

## 5. 为什么截断质量误差不能无条件省去

令 Z(s,x)=c 为非零空间常向量，θ 固定，χ 是非平凡的紧支撑光滑 cutoff。则

\[
D_\theta(Z)=0,\quad M(s)=|c|^2,
\qquad
E_\chi(Z)=\delta\theta|c|^2\int|\nabla\chi|^2G_\theta>0.
\]

因此在本篇实际函数类内，不可能统一用 \(E_\chi\le C D_\theta\) 取代(1)。这只是对漏掉截断项的明确反例，不是满足 first-hit/fixed-gap 的 NS 轨迹反例。它也解释为何对 relative field 不能偷用其未截断的普通全空间 L² 范数。

## 6. 证据、剩余义务及接续

- 独立完成的是(1)–(3)的实际函数积分证明，以及在显式 form/domain/work 前件下的(4)–(5)。证据为手工解析，未 Lean 认证、未 core binding；没有数值试验或新证书。
- 尚缺：AH25 的实际 two-copy 文档；历史最佳输运的优化域／度量；\(H_\Theta\) 的确切 normalization；实际质量／Dirichlet预算；\(p_{n,m}\) 与当前 cutoff work 的定义绑定。这些前件不能因为本篇给出乘积估计而记为已付。
- 更未得到 source-atom quotient、跨记录 bounded participation、fresh-carrier 或 Ξ 层析积分发散。普通 packing stop 与消费者均不改变。
- 当前查找中，manifest 明确命名的 `P2Q14C12_A1AH25_TWO_COPY_SOURCE_PRODUCTION_TRANSLATION_DEFECT_v0_1.md` 尚未在已查本地目录出现；已请求其可读位置。本篇是在等待该原文期间对独立局部义务的推进，不是用新定义代替 AH25。
- BRK state／contract／frontier 本轮已刷新，head 均为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；范围仍为周期光滑瞬时场，不能冒充本篇全空间历史对象的证书。

下一步取得并核对上述原定义，把本篇已经证明的乘子估计接入实际查询；若 form 或预算不匹配，保留具体差项。未取得这些定义前不构造自称 source-owned 的新原子，也不自动切换至 manifest 的其他消费者。
