# NS-128 / P03：原子午速度在离轴区域的实际散度与涡量

2026-11-30（Asia/Shanghai）。接续[原 Ω_z 的物理正平方积分](NS-128-P03-physical-L2-accepted-20261130.md)。起始 main 为 761f0ef14a9d205444e854f0586047907303ab88（PR #115）。原[论文 v0.2](manuscript-v0.2-20261129.md)及既有回执保留原样。

本轮已在同一冻结目标内验收原 y 的联合 C²、r>0 的子午速度散度和方位涡量，以及 R>0 的四条实际笛卡尔 div/curl 分量等式。

## 冻结对象与精确范围

保留原定义
\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\quad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\]
\[
L_5 f=f_{rr}+\frac3r f_r+f_{zz},\quad y=\rho Y,\quad\Omega=-L_5y.
\]
对任意原实值偶 C∞ cutoff ρ，内段 |r|≤1 恒为1、外段 |r|≥2 恒为0，定义实际子午速度
\[
u^r=-ry_z,\qquad u^z=2y+ry_r.
\]
冻结目标先从原 q、Y、ρ 证明 y 的联合 C²，而后在每个 r>0、z∈ℝ 同时证明
\[
\partial_r u^r+\frac{u^r}r+\partial_z u^z=0,\qquad
\partial_z u^r-\partial_r u^z=r\Omega,\tag{1}
\]
\[
U:=\frac{u^r}r=-y_z,\qquad U_z=-y_{zz}.\tag{2}
\]
所有偏导均为实际 `deriv`，二阶纯偏导与原 `iteratedDeriv 2` 相连；不把混合偏导相等、各速度导数或 C² y 追加为冻结前件。

令 R=√(a²+b²)，直接使用原标量在笛卡尔坐标中的分量
\[
\mathbf b(a,b,z)=(-a\,y_z(R,z),-b\,y_z(R,z),2y(R,z)+R\,y_r(R,z)).
\]
冻结目标对任意 R>0 的 (a,b,z) 逐一验证实际笛卡尔偏导：
\[
\operatorname{div}\mathbf b=0,\qquad
\operatorname{curl}\mathbf b=(-b\Omega(R,z),a\Omega(R,z),0).\tag{3}
\]
这里 div/curl 是目标中完全展开的分量偏导等式，未另宣称某个三维向量分析 API 的绑定。由 eθ=(-b/R,a/R,0)、a²+b²=R²，(3) 的方位分量为 RΩ；因此与原论文 ωθ=∂z uʳ−∂r uᶻ 的符号一致。

N=↑(⊤:ℕ∞):WithTop ℕ∞ 表示原 C∞ 阶，未替换成解析阶。原 cutoff 的偶性、两段恒值及全部量词保留；本轮离轴微分恒等式事实上只用到已从这些前件支付的联合 C²。没有新增非负、单调或特殊 cutoff 选择。

## 导数复算与符号核对

写 A=y_r、B=y_z，二阶导数 H₁₁=y_rr、H₂₂=y_zz、H₁₂=y_rz=H₂₁。原 y 的 C² 性来自实核公式 q=e^(s²−z²)cos(2sz)、光滑有限角积分及实际 ρ 的乘积。Lean 内部通用引理从 C² 的 Fréchet 二阶导数对称性支付混合偏导相等，再实例化到原 y；该引理的 C² 前件并非新增研究假设。

实际柱坐标导数为
\[
\partial_r u^r=-B-rH_{12},\quad\partial_z u^r=-rH_{22},\quad
\partial_r u^z=3A+rH_{11},\quad\partial_z u^z=2B+rH_{21}.
\]
于是 (1) 的散度项逐项消去，方位涡量为 −r(H₁₁+H₂₂)−3A=rΩ。特别是 uᶻ 的径向导数中系数是 **3**；若漏掉 2y 的导数会得到错误的涡量公式。本轮复算没有发现原论文这里的符号或系数错误。

笛卡尔复算显式使用 R_a=a/R、R_b=b/R 及 R²=a²+b²。对 b₃ 的横向导数为 (3A+RH₁₁)a/R、(3A+RH₁₁)b/R；纵向导数为 2B+RH₂₁。实际分量微分后给 (3)，且 curl 的第三分量精确为零。

[独立符号复算](lean/NS128-offaxis-divcurl-20261130/independent-divcurl-audit.py)直接对通用光滑标量的柱坐标式及含 √(a²+b²) 的笛卡尔分量分别求导；[九项输出](lean/NS128-offaxis-divcurl-20261130/independent-divcurl-audit.json)均为零。该辅助复算不替代原对象的 Lean 绑定或可信进程验收。

## 轴端与测度边界

所有涉及 1/r、1/R 的等式均明确以正半径为前件；本轮没有用 Lean 实数除零的默认值作为物理轴值。C² 的 signed (r,z) 标量计算不单独给出 r=0 的三维光滑径向提升。原 [轴端解析复核](manuscript-v0.2-p02-p03-axis-audit-20261129.md)及已有 signed 轴向 jet 证书保留各自范围。

这一步不进行积分，也不改变原物理 dμ=r dr dz、五维辅助 r³ dr dz 或 2π 规范。既有 Ω_z 物理有限正平方积分仍按原证书读取，未从本轮形式等式自动推得全空间 Schwartz 速度、完整三维轴正则或新的范数预算。

## 实际形式证据

当前工作区 `ws_be3ad260e6254d63b13131251a43f112`，revision `d3d0e758f5432180cfca7d4b32f26eb1c6f07e0f450455d68ebe3b1f2451191d`；
target digest `1e95a67b4be98a670d488a6afa4664f92772d0fa16b2e53c9fa4862f20ae93bd`。
Formal 任务 `lean_441fb44b28af407d8f95c6d21b99b602`，attempt `attempt_1f58922d72ac4238ad87661128aef422`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 72.037 秒、user CPU 38.013022 秒。

[实际 Candidate](lean/NS128-offaxis-divcurl-20261130/Candidate.lean) SHA-256 `f6c7d8efa3709923eabfc90b337afb6c6905d721ca88e6c9cc4af6b15392a7c6`；
[实际 FrozenBase](lean/NS128-offaxis-divcurl-20261130/FrozenBase.lean) SHA-256 `ab2dae1a4764b429e3f095c2d0058a2925fc436fa13005edfb79092caff30a6b`。
[正式回读](lean/NS128-offaxis-divcurl-20261130/formal-readback.json)、[分阶段回读](lean/NS128-offaxis-divcurl-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-offaxis-divcurl-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-offaxis-divcurl-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-offaxis-divcurl-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-offaxis-divcurl-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


[内部自审](lean/NS128-offaxis-divcurl-20261130/self-audit.md)逐项列出符号、原对象、轴端、范围和保留义务。[探索历史](lean/NS128-offaxis-divcurl-20261130/history-readback.json)保留全部任务、失败与诊断停止；七次探索中，第一轮触及 CPU 限额；第二轮为刻意诊断停止；第三至六轮处理类型、函数表示及脚本化简错误；第七轮完整编译通过。正式任务只使用第七轮同一不可变 revision。保留无数学反例的编译／资源失败与已知成本；显式固定实数链式法则的函数参数避免无谓类型推断，不修改目标、前件、SDK、心跳或 OS 限额。

## 未结义务与下一有限目标

下一有限目标是原 y 的完整笛卡尔轴端光滑提升，并把实际子午速度延拓与已验收的离轴公式相连。随后才组合五项残差、两个分别证明的 mS+O(1) 平方范数及完整 T。

完整 NS-128/129 及五项生产根义务仍开放；BRK 当前生产范围仍为归一化周期瞬时场，consumer_binding 未建立，不结清债务。原三个 minimax 结论、全部 η/ε 量词、同记录反射／平移、固定 ε 的非统一能量边界、静态范畴及 NS-127 历史证书范围均保持。不宣称完整 Lean 认证、原创性确认、独立同行评审或 NS 时间轨道定理。

整合基准 main：eabf50bc0a70daf5572ac99315e63ea4d615ae37。仅追加 STATUS 的 NS-01 原行，保留并发 Ξ 主轨和 CloudLab。
