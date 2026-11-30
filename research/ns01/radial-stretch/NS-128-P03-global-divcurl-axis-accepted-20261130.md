# NS-128 / P03：全空间散度、curl 与物理 Ω 的轴端延拓

2026-11-30（Asia/Shanghai）。起始 main：10711b0a792f6c159fb4ed12383cad67d2431a30（PR #120）。直接接续[全三维轴端光滑提升](NS-128-P03-cartesian-axis-smooth-accepted-20261130.md)、[原离轴 div/curl](NS-128-P03-offaxis-divcurl-accepted-20261130.md)和[实际调和及 cutoff 乘积公式](NS-128-P03-harmonic-annulus-accepted-20261130.md)。对象为[论文 v0.2](manuscript-v0.2-20261129.md) 原 q、Y、任意原偶 C∞ cutoff ρ、y=ρY；原稿与已发布证据不改写。

本轮已在同一冻结目标内验收原子午速度与物理 Ωc 的全空间 C∞、包含轴的四条实际 div/curl 等式、Ωc 的内外消失、离轴原 Ω 身份及轴值0。

## 精确冻结对象与量词

沿用 q(s,z)=Re exp((s+iz)²)、Y(r,z)=(2/π)∫₀^π sin²θ q(r cosθ,z)dθ，R(a,b)=√(a²+b²)，以及原总函数编码
\[
L_5f=f_{rr}+\frac3r f_r+f_{zz},\qquad \Omega(r,z)=-L_5y(r,z).
\]
目标对任意实偶 C∞ ρ 成立，保留 |r|≤1 时 ρ=1、|r|≥2 时 ρ=0；不增加非负、单调、特定 cutoff、光滑性结论或导数身份前件。

物理延拓明确定义为
\[
\Omega_c(a,b,z)=
\begin{cases}\Omega(R(a,b),z),&R(a,b)>0,\\0,&R(a,b)=0.\end{cases}
\]
R 永远非负。该定义与原总函数在 r=0 的默认值保持区别。原速度以全实 Cartesian 分量写为
\[
b_1=-a y_z(R,z),\quad b_2=-b y_z(R,z),\quad b_3=2y(R,z)+R y_r(R,z).
\]
全部导数为真实 `deriv`，二阶导为 `iteratedDeriv 2`；ℝ³ 用 ((a,b),z) 编码，C∞ 阶为 ↑(⊤:ℕ∞):WithTop ℕ∞。

冻结目标同时证明上述实际速度与 Ωc 在完整 ℝ³ 上 C∞；对所有实 a,b,z，包含整个轴，
\[
\operatorname{div}\mathbf b=0,\qquad
\operatorname{curl}\mathbf b=(-b\Omega_c,a\Omega_c,0).
\]
还证明 Ωc 在 R<1 或 R>2 消失、全部 R>0 处与原 Ω 精确相同，以及 Ωc(0,0,z)=0。因而上述 curl 在轴上为零。目标用四条展开的真实 Cartesian 偏导等式验收；未单独定义或认证分布空间 API。

## 轴端延拓的实际支付

原 q 的实表达 e^(s²−z²)cos(2sz)、真实径向及轴向导数、两次角积分交换和角向分部积分在同一链中重新编译，支付全部 r>0 的 L₅Y=0。实际 cutoff 乘积公式给
\[
\Omega(r,z)=-\bigl(\rho''(r)+3\rho'(r)/r\bigr)Y(r,z)
             -2\rho'(r)Y_r(r,z),\qquad r>0.\tag{1}
\]
在 0<r<1、r>2，原 ρ 局部恒定，实际一、二阶导数都为零；由 (1) 得 Ω=0。对轴点，R 的连续性提供 R<1 的完整邻域，Ωc 在该邻域恒零。因此轴端 C∞ 来自局部精确恒零；不对轴点的平方根或 1/R 求导。离轴处只用普通 C∞ 复合、实际 ρ′、ρ″ 和 Y_r 的光滑性。

原 y 的圆盘平均提升及实际偏导组成速度的 C∞ 也在本链中重编译。全实原分量 b3 与该光滑速度在 R>0 由真实链式法则相同；R=0 时 R²=a²+b² 强迫 a=b=0，两者均取 2y(0,z)，故全局相同。这一步没有把仅离轴相等误用为轴端导数相等。

同一链重新支付原离轴 div/curl。全局 C∞ 速度的各 Cartesian 一阶偏导连续，Ωc 连续，故四条恒等式的差连续。固定 b,z 后，a≠0 是实轴稠密集，且 a≠0 强迫 R>0；连续函数在此集的零值唯一延伸到 a=0。这将离轴公式变成全部点的实际导数恒等式，而非直接代入未定义的柱坐标表达。

## 复算与内部自审

[辅助符号复算](lean/NS128-global-divcurl-axis-20261130/independent-axis-audit.py)及[输出](lean/NS128-global-divcurl-axis-20261130/independent-axis-audit.json)核对 cutoff 乘积公式和三个调和多项式的全空间 div/curl，包括轴点。Gaussian 二阶 jet A−r²A″/8 的检查给 raw Ω 在轴上的形式值 −3A″/4，在 z=0 为3/2，而本物理延拓取零；该有限 jet 检查只说明区分两个定义的必要性，不冒充实际 Gaussian jet 或新目标的证明。[内部复核](lean/NS128-global-divcurl-axis-20261130/self-audit.md)逐项说明范围。

## 形式证据与探索保留

当前工作区 `ws_7efa34d0f2644e46bf0aba1b68f4213c`，revision `678f61a0617f005380dda99097e8147fadf2cd8bf8bf2924fce9586d6d08fc6f`；
target digest `fb4a4a7bd168a45c9ab52fe711c0d5b889cb086074947c69b1760a467b985add`。
Formal 任务 `lean_347dc08aee224a6ba9afa05af52f78f4`，attempt `attempt_38bdcc735d6f46deb50b3eed0d5b06b0`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 106.488 秒、user CPU 73.094116 秒。

[实际 Candidate](lean/NS128-global-divcurl-axis-20261130/Candidate.lean) SHA-256 `215257622b6aebc0cab9e075c28bd7a347d58bce520537f4d88dfab1fab6c2fd`；
[实际 FrozenBase](lean/NS128-global-divcurl-axis-20261130/FrozenBase.lean) SHA-256 `f90a911074a4be970e314a578c55e0bbe5940f4b6c133acdd9e6472bbe5a01a5`。
[正式回读](lean/NS128-global-divcurl-axis-20261130/formal-readback.json)、[分阶段回读](lean/NS128-global-divcurl-axis-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-global-divcurl-axis-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-global-divcurl-axis-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-global-divcurl-axis-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-global-divcurl-axis-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


[全部探索记录](lean/NS128-global-divcurl-axis-20261130/history-readback.json)保留实际失败、诊断、源码／日志身份及已知成本；[提交边界记录](lean/NS128-global-divcurl-axis-20261130/source-submission-audit.json)另记一次源码提交拒绝。共保留11个已保存并运行的不可变探索修订：4次资源限额失败、4次有意停止的分段诊断（含实际编译错误）、2次完整源码的编译修正及最终1次完整编译通过。另有一次超过已公布字节上限的源码保存请求返回 INVALID_ARGUMENT，未创建修订、未启动执行；拒绝原文与限额推断分别记录。删除重复的辅助目标重述以满足原限额；最终以局部等式固定原 Y，在已支付事实下接入通用证明，避免反复展开原复指数核。原数学目标、前件、SDK、执行政策及限额不变。所有资源失败均不解读为数学反例；诊断停止未提交 Formal。

## 范围与下一项

本目标支付原实际场的全空间 div/curl 与物理 Ω 的 C∞ 轴端延拓。所有阶 Gaussian 衰减预算及 Schwartz 归属、五项实际残差、两条独立 mS+O(1) 平方范数和完整 T 组合仍单列；此前 Ω_z 的物理 rdrdz 有限正平方积分保持原证书范围，本项不把它升级为全部范数组合。

下一有限项为原截断标量、子午速度及物理 Ω 的全空间快速衰减／Schwartz 归属，先固定实际导数族与径向紧支撑，再接后续残差与范数。完整 NS-128/129、生产消费者绑定与五项根义务仍开放。原三类 minimax、全部 η/ε 量词、同记录反射／平移、静态范畴和固定 ε 的非统一能量边界保持；旧 NS-127、Gaussian 和其他历史证书不因本项自动升级。不称完整 Lean、已确认原创、独立同行评审或 NS 时间轨道结论。

整合基准 main：5cea870a612381904323be8c50bd97c3342f45fa。只追加 STATUS 原 NS-01 行，保留并发 Ξ 与 CloudLab。
