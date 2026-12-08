# NS-129：同一真实场的复化与截面迹接续

2026-12-08（Asia/Shanghai），推导基准 main `97868ac335c5f7701101da9af9fb34d7b3176ae0`。承接 [C：真实源与原范数](../NS129-physical-source-20261208/README.md) 和 [T：同源截面迹](../NS129-source-trace-T-20261208/README.md)。本轮完成真实场的复化、导数及范数桥 PT 的独立形式验收，并给出应用 T 的明确解析组合。**PT 本身没有迹估计或 T 命题前件；最终截面估计是分模块组合，尚未在一个 Lean 模块内重构。**

## 精确对象与结果

输入仍只有同一个实际三维实场 \(u=((u_1,u_2),u_3)\)：全空间 Schwartz 表示、对全部角度的轴向旋转等变、原 Cartesian 三偏导散度为零。设

\[
 g(r,z)=u_1(r,0,z),\qquad
 U(r,z)=\begin{cases}g(r,z)/r&r\ne0,\\g_r(0,z)&r=0,\end{cases}
\]

\[
 H_P=U_{rr}+3Q+U_{zz},\quad
 Q(r,z)=\begin{cases}U_r(r,z)/r&r\ne0,\\U_{rr}(0,z)&r=0.\end{cases}
\]

原 \(OP\) 在 \(r\ne0\) 是 \((\partial_z u_1(r,0,z)-\partial_r u_3(r,0,z))/r\)，在轴上按旧定义为零；\(OP_z\) 是其真实轴向导数。测度始终为

\[
 d\mu=\bigl(\mathbf1_{r>0}r\,dr\bigr)\,dz,
\]

没有角向 \(2\pi\)。[冻结目标](PT-target.json) 为 2900 UTF-8 字节、8 个导入；它直接从以上三个原场条件构造同一 \(U\) 的复 Schwartz 表示 \(U_{\mathbb C}=\iota\circ U\)，其中 \(\iota:\mathbb R\to\mathbb C\) 是标准嵌入，输出：

1. 所有一阶 Fréchet 导数与复化交换；指定径向、轴向的一二阶导数逐点对应。\((U_{\mathbb C})_r(0,z)=0\)。
2. 用这些实际复导数按 T 的同一公式定义 \(H_{\mathbb C}\)，则 **全平面** \(H_{\mathbb C}=\iota H_P\)，且 \(H_{\mathbb C}=\iota OP_z\) 仅按原 \(\mu\) 几乎处处使用。
3. \(H_{\mathbb C}\) 与 \(OP_z\) 均实际属于 \(L^2(\mu)\)，并在 ENNReal 层证明
   \(\operatorname{eLpNorm}_2(H_{\mathbb C})=\operatorname{eLpNorm}_2(OP_z)\)。
4. 对**每个实数半径**，实际 \(V_r(z)=\partial_zU(r,z)\) 属于 \(L^2(dz)\)，其复化等于 \((U_{\mathbb C})_z(r,z)\)，且两者 ENNReal 范数相等。有限性先于 `toReal`；没有把无穷范数的默认实值用于估计。
5. 经典轴值仍为 \(H_{\mathbb C}(0,z)=\iota(4U_{rr}(0,z)+U_{zz}(0,z))\)，不把旧 OP 的零轴约定强认作这个值。

## 如何得到原场截面估计

把上述实际 \(U_{\mathbb C}\) 送入当前已验收 T。其全部输入只有联合复 Schwartz 性和零径向轴导数，均由 PT 输出；无需单独假设 Fourier 源、Gaussian、分离变量、源范数或截面估计。

T 的 \(R_1,R_2,Z_1,Z_2,Q,H_P\) 恰是 PT 的 \(CR1,CR2,CZ1,CZ2,CQ,HC\)：求导方向、商的轴值、系数 3 与相同的径向乘积测度均逐项对应。T 对每个 \(r\ge0\) 给出

\[
 3\|(U_{\mathbb C})_z(r,\cdot)\|_{L^2(dz)}^2
 \le \|H_{\mathbb C}\|_{L^2(\mu)}^2.
\]

用 PT 的两条**原始 ENNReal 范数等式**及已证有限性替换后，得到同一真实原场的解析推论

\[
 \boxed{\quad
 3\|\partial_zU(r,\cdot)\|_{L^2(dz)}^2
 \le\|OP_z\|_{L^2(\mu)}^2,\qquad r\ge0.
 \quad}
\]

因此 \(\|\partial_zU(r,\cdot)\|_2\le\|OP_z\|_2/\sqrt3\le\|OP_z\|_2/\sqrt2\)，覆盖原论文需要的 \(\sqrt2\) 截面上界。这里没有声称 \(\sqrt3\) 是最佳常数。

**证据边界：**以上最后的 T 特化与范数替换是明确写出的人工解析组合，见 [21 项复核](independent-audit.json)；各独立命题的形式验收不等于本组合已在同一 Lean 环境中调用。PT 的冻结结论止于复化、源与范数桥，不能把盒中估计标为 PT 的已检查陈述。C 与 T 的完整原源码合计 93,657 字节，超过现有 65,536 字节单次源码限额；本轮没有提高限额，也没有将 T 的结论作为 PT 假设。完整 P02 仍包括另一项径向商预算。

## 实际形式证据与修订

| 项目 | 实际记录 |
| --- | --- |
| 研究契约／head | `NS_INTERACTION_DEV_V01`；`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9` |
| workspace | `ws_504086e724ba4cc6b6282838baf70408` |
| 已验收修订 | `786102c20ca399eddb2f19c044a4706f0a06fc7ee6a1126114a3de932e66447f` |
| Formal task | `lean_0542ffdfd11c473e89aab92ad77a43f1`；`verified-lemma / current=true` |
| 冻结目标 bundle digest | `cc4cae62a453cd02ed212f0065f4951d5c29ebe2af6255e6f06686ff76bc04eb` |
| 实际公理依赖 | `Classical.choice`, `Quot.sound`, `propext` |
| Formal 阶段 | 五阶段全部 exit 0；42.861884 秒 user CPU |
| 本组可测任务 | 1 准备／3 Explore／1 Formal，共 120.007143 秒 user CPU；不是全历史成本 |

完整目标、三个修订、失败日志、逐页及整文件哈希、五阶段记录见 [verification.json](verification.json)、[最终源码](PT-v3-proof-body.txt) 与 [正式工件索引](evidence/PT-formal-v3/artifact-index.json)。30 项文本工件逐页校验后导出；二进制工件保留服务端索引及哈希，不称已下载。入口曾返回一次 `INVALID_ARGUMENT`，没有任务号；[原始拒绝摘要](ingress-rejected.json) 保留，不猜测数学原因或将未知费用记成零。

在 PT 中实际重放 C 的完整目标和证明，再从 C 产出的实 Schwartz 表示构造复化。任务 ID 只是来源引用。C 放进局部辅助引理后需显式展开外层 `let Vec`；使用局部有类型的等式运输展开后的 C 输出。另按固定版本 mathlib 中 `MemLp = eLpNorm < ∞` 的实际定义证明复化的成员资格。v1/v2 的错误均为上述绑定／API／改写问题，未改目标、未增加正则或预算假设；v3 探索编译成功后独立 Formal 验收。保留的弃用及未用 tactic 警告不改变内核验收状态。

实现复化用 mathlib 的 [Complex.ofRealCLM](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Basic.lean)，范数对应使用同版 [eLpNorm_congr_norm_ae](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)。独立重构针对候选及冻结模块，信任已安装导入；不声称重新验证全 mathlib。

## 单独的解析与实例复核

[复核程序](independent-audit.py) 固定 C/T/PT 原文与物理测度，核对无新增估计前件、T 的输入、经典源公式、全半径量词和两个原范数。再用同一实际无散场

\[
 u(x,y,z)=e^{-(x^2+y^2+z^2)}(2xz,2yz,2(1-x^2-y^2))
\]

逐项复算 Cartesian 散度、轴商、横向导数、零轴导数、圆柱散度符号和真实源。这个场是多项式乘 Gaussian，实际旋转等变且 Schwartz。它给出

\[
 U=2ze^{-r^2-z^2},\qquad H_P=(8r^2z+8z^3-28z)e^{-r^2-z^2},
\]

\[
 \|\partial_zU(r,\cdot)\|_2^2=\frac{3\sqrt{2\pi}}2e^{-2r^2},\quad
 \|H_P\|_{L^2(\mu)}^2=\frac{91\sqrt{2\pi}}8.
\]

经典轴值 \((8z^3-28z)e^{-z^2}\) 确实不恒为零，验证轴约定区分有实质必要。该例包括轴点的迹界有正余量。NS 尺度 \(u_\lambda(x)=\lambda u(\lambda x)\) 下，两边平方范数同按 \(\lambda^5\) 缩放。上述 21 项检查是人工解析／精确符号核对及实例诊断，不能代替一般命题的证明或外部复核，也不把 Gaussian 实例升级为一般输入假设。

在仓库同级保留 C/T/PT 三个证据目录后可运行 `python independent-audit.py`；`python verify-export.py` 只检查导出哈希、源码包装和已记录验收，不重跑 Lean，也不能刷新 `current`。

## 未结义务与下一有限任务

原 \(\varepsilon/K/\eta\) 量词、两条独立平方范数渐近、三个 minimax 消费者与同记录反射／固定参数后平移的范围均不变；没有新增 abs+ΠQ 下界或固定正 ε 下统一物理能量结论。静态整空间瞬时场不变成真实同父 NS 演化。NS-127 五径向预算与旧 Gaussian 构建阻塞／后续修复各保留其历史证据；本轮没有重新解释旧失败。

生产契约仍为周期瞬时场，完整旧服务历史缺口和费用未知量继续保留。消费者绑定未建立，新生产支付为 0。并发 Ξ 主轨及原有符号 \(P_c\) 分账、首次奇异历史与同族 Hall 义务未由这份静态迹桥支付。不宣称已独立同行评审、确认原创性、完整 P02／整篇 Lean 认证或 NS 结论。

下一有限任务：对**同一真实 U 和原 \(\mu\)**，从真实径向能量分解支付 P02 另一项 \(\|U_r/r\|_2\le\|OP_z\|_2/\sqrt8\)，明确可积性、轴端及无穷远端项；随后才接原环量包络 W 的 FTC／对数预算和全类上界。上述截面组合的单模块重构仍单列待做，不能因 Git 合并而自动升级。
