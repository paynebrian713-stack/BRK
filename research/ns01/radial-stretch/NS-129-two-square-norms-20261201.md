# NS-129 两个独立平方范数：原 mS 主阶与有界加性误差

2026-12-01，整合基准 `84bc91a487ebb65cc8518103e380a596d4aa079b`。承接[论文 v0.2](manuscript-v0.2-20261129.md)、[原显式常数](manuscript-v0.2-explicit-constants-20261129.md)、[FREEZE](FREEZE.md) 与[前轮五项残差](NS-129-five-residuals-L2-assembly-20261201.md)，只推进后者指定的下一有限项。

**结果：**[完整有限解析证明](lean/NS129-two-square-norms-20261201/manual-two-norm-proof.md)从原实际 q/Y/ρ/χ、J/j/V/h 出发，分别证明
\[
 |\gamma^{-2}\|j\|^2-mS|\le C_j,\qquad
 |\gamma^{-2}\|h\|^2-mS|\le C_h,
\]
其中 S=−logδ、m=3√(π/2)，物理测度为 r dr dz，Cj、Ch 与原补充完全同式。j 使用自己的 I₂核心和环带；h 使用自己的 I₃核心和环带及 V² 比较。两条均不使用残差 C_R，h 不使用 j 范数，余项确为 O(1)。原先后量词及对固定截断的常数依赖保持。

**形式范围：四个独立分件 verified-lemma/current=true、acceptance_committed=true，20个正式阶段全部exit0，实际公理仅 propext、Classical.choice、Quot.sound。两个完整实际范数目标尚未取得单一或各自完整的 Lean 接受。** 径向环带分拆、实际奇偶积分、最终范数实例化与拼接在本轮解析证明中支付；不能将四件接受读成上述全部拼接已通过内核。

| 分件及冻结目标 | 精确范围 | 正式任务 |
| --- | --- | --- |
| [M0](lean/NS129-two-square-norms-20261201/M0/FrozenBase.lean) | 实际 B²、H² 归一化、正性及原加权 Gaussian 矩与递推 | `lean_c4ea394b785a4cd6b5ff8ec37b24d0ef` |
| [M1](lean/NS129-two-square-norms-20261201/M1/FrozenBase.lean) | 实际 D_*(V_*+abs H) 可积及原 104/83 混合上界 | `lean_bca2247d49b84340bf553c0864d8fc2d` |
| [R0](lean/NS129-two-square-norms-20261201/R0/FrozenBase.lean) | 实际径向有理核心、精确对数原函数、余项及原 S 规范下的界 | `lean_7a5bb003649d4961aa8cb5ce398a428c` |
| [R1](lean/NS129-two-square-norms-20261201/R1/FrozenBase.lean) | 实际 rf、r²f 径向 L² 及 δ⁴I₃、δ⁸I₃、J₅ 预算 | `lean_dddf9743b22a4767b3e34af7738f3876` |

R1 明确补出 δ⁴I₃及 δ⁸I₃≤C₀²/64、J₅≤C₀²/8。前轮 D2 的公开输出只有 δ¹⁶I₃，不能直接用于本轮 δ⁸误差；该调用缺口已以新目标修补。M0 分清 Z=(7/4)I 与 K_Z=(57/16)I；M1 保留 K_DV 的上界身份。原稿的 S、m、Cj、Ch 未发现需要修改的数学数值。

[形式索引](lean/NS129-two-square-norms-20261201/formal-index.json)及各分件目录保存实际 Candidate、FrozenBase、可信重放日志、完整字节SHA及有界正式回读；全依赖图保留工件ID/SHA引用，不称为原始签名收据或重查全部 mathlib。[38项精确复算](lean/NS129-two-square-norms-20261201/independent-norm-audit.json)覆盖符号、轴上一阶检验、奇偶性、伸缩、Gaussian数值和径向原函数；光滑正截断与变号截断的八组数值诊断只是示例，没有严格数值误差认证。[来源身份与只读核对](lean/NS129-two-square-norms-20261201/verify-export.py)支持在包含旧来源的仓库副本使用 --require-prior，不执行 Lean；不代替内核运输。

[严格自审](lean/NS129-two-square-norms-20261201/self-audit.md)列出独立性、可积性顺序、尺度预算修补及实现错误；[定向文献对照](lean/NS129-two-square-norms-20261201/literature-check.md)核对 NIST Gaussian矩规范与锁定版 mathlib，未确认原创性或取得外部同行审稿。[完整运行历史](lean/NS129-two-square-norms-20261201/history-readback.json)含4次准备、8次探索、4次正式验收；四次源证明编译失败均保留实际日志，另一次import计数参数拒绝单列。本轮实际账目 user CPU 316.822587秒、wall 615.060秒；模型tokens未知，缓存早前构造不在其中。没有宿主 Lean 候选执行、SDK或验证政策及限额修改。

[边界回读](lean/NS129-two-square-norms-20261201/research-boundary-readback.json)保持根周期瞬时域、五根债务未个别认证、生产消费者／预算／历史绑定未建立；旧127及旧Gaussian仍为历史记录，前轮Schwartz与五件残差仍current。完整128/129、整篇Lean、同记录反射／平移和三类minimax的完整形式接口继续开放，原静态及固定ε下能量不统一边界保持。

下一有限任务：把 (N) 与前轮 C_R 接入原完整 T，独立核对含另一方向项的符号、J_z预算及椭圆余项，再给近饱和分母正性的明确阈值；不只处理 signed 主项。本轮保留并发 Ξ v0.51 与 CloudLab，不重启动态156。
