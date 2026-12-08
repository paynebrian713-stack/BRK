# NS-01 从 AH 到原接收门的研究复盘

2026-12-08（Asia/Shanghai）。研究基准为 BRK main `e0e3be52fac0eb1923ab891c975b65db8355fed2`，包含 Ξ #321 与径向支线 #322。复盘覆盖共享原稿、既有早期恢复审计及本轮实时回执。早期 AH、Gate P、NS-0—107 的完整私有原件与论文早期版本仍有来源缺口。[12 月 3 日全链复盘](full-retrospective-20261203.md) · [项目 STATUS](../../STATUS.md)

## 1. 当前裁定

有独立交付价值的成果是指定记录下的静态伸展恢复障碍，以及实际轴对称 NS 原历史上逐步建立的有符号局部预算和必要条件。全空间、无外力、有限能量、有旋流的严格轴对称续解仍待证明。本项目也尚无从光滑初值出发的同父首次奇异见证。即使完成严格轴对称续解，推广到一般三维仍需要额外论证。

最重要的动态变化发生在 #204、#312 和 #308 的组合。它先恢复同一个原余门的全段真实漂移与完整来源符号，再从该原预算的失效抽出同父晚超额窗。#321 对这些窗中的临界可比格增加了可检验的上界。它使高负载候选更容易被排除，尚未证明原净超额集中到这些格上。当前重点是确定超额由哪部分承担，然后控制该部分的尺度临界净功。

## 2. 各阶段留下的数学成果

| 研究阶段 | 已得到的结果 | 仍需证明的连接 |
| --- | --- | --- |
| AH／Gate P／早期 Ξ | AH95 的单窗物理耗散下界。AH96 的同父不交抽取。固定抽取上的有限 Hall、来源与重放保守性、倒数需求的计数表述。Gate P 的合法同纤维分裂有自己的证据范围。 | 由真实 NS 生成同一可重放事件族，既使需求 \(\sum\Xi^{-1}\) 发散，又满足统一 Hall。任意趋近 \(T_*\) 的稀疏抽取、有限重数或商掉重复标签都不足以得到发散。 |
| 径向／伸展 NS-108—129 | 在指定轴对称 Schwartz 瞬时场和完整记录上，三个 minimax 误差有匹配的 \(\sqrt{\log K}\) 阶解析候选。同一记录的反射、平移见证分别对应不同消费者。 | 原三维类、全类上界和完整量词的统一形式组合及独立解析审阅。静态见证未绑定统一物理能量与一条真实 NS 时间历史。 |
| NS-130—155 与 Ξ v0.14—0.45 | 将源和接收者写成同父实际传播和有符号工作，得到 \(P_c<\infty\) 的续解桥、假设首次奇异时的真实新生到达与正功条件。有限正规轨道揭示到达、同源工作和净功之间可有轴向错位及抵消。 | 正比例工作与到达的同一物理载体。全局正功下界只适用于原查询，改掩码后的符号需另行核对。 |
| v0.50—0.62 | 固定峰值档并定量支付改变耗散龄门槛的误差。可比壳的超长滞后按实际径向时钟、轴移、共同接收带和两端符号得到部分支付。 | 反号净额、硬接收权失配与全空间覆盖。壳层估计和独立的时间门估计须按真实原配对连接。 |
| #199、#204、#287—295 | 终端自配对非正，原历史差额保留全段真实漂移。全档接收前缀、带物理径向权的轴向耗散和同一到达域上的四端配对缩小原余门。 | 超阈值终端的实际历史仍可能给正贡献。原门上必须控制跨档累计的原净额。 |
| #308—316 | 在预算失效的假设下抽出真实同父不交超额窗。对长滞后、宽度很小的区间、部分空隙和低读取权给出明确的估计或支付。移动扩散参照保留同层负额，晚段比较绑定实际占据。 | 未付空隙、带外参照及临界漂移仍需接回原总窗。低读取权支付有各自对应的被积量。 |
| #317—321 | 晚段漂移写成带符号的真实力与物理速度梯度之积。实际占据尾和壳展开给栅格平方和。临界可比格再受实际接收时空可达性、出生宽度上限与参照净功共同约束。 | 低栅格负载只直接控制晚段中心化项。不可比组和低格的参照／早段有符号余额仍可能承担超额。集中格本身的持续正净功也尚未解决。 |

[AH95–96 与 Hall](cross-record-xi/ah95-96-physical-window-fiber-load-20261128.md) · [Ξ 主目标与历史恢复](cross-record-xi/README.md) · [NS-150](radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md) · [v0.45 原正功查询](cross-record-xi/xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) · [v0.58 路径时钟](cross-record-xi/xi-v058-ultralong-path-clock-and-displacement-20261202.md) · [v0.62 到达配对](cross-record-xi/xi-v062-ultralong-signed-arrival-pairing-20261202.md)

## 3. 原预算和集中格在整窗中的位置

记 \(F=u^\theta/r\)，黏性取一。整个续解方向使用
\[
 P_c(a,T)=\int_a^T\int_{r>0}
 \left(r^2|\nabla F|^2+\tfrac12 F^2\right)\,dr\,dz\,dt.
\]
由环量最大值原理、\(|u^\theta|^3=|\Gamma|(\sqrt r F)^2\) 与 Sobolev，\(P_c(a,T_*)<\infty\) 可给出 \(u^\theta\in L_t^3L_x^9\)，接已有的轴对称旋流续解判据。证明该临界量有限仍需动力学。[NS-150 §2](radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md) · [Chen–Fang–Zhang](https://www.aimsciences.org/article/doi/10.3934/dcds.2017081)

当前 Ξ 原整门读数是 \(\mathcal C^{\rm act}[\eta]\)。#204 已将 \(\eta\) 对应的末段真实漂移并入。#312 的完整四端原余项为 \(\mathcal R_0\)，给出
\[
\mathcal C^{\rm act}[\eta](a,T)
  \le \mathcal R_0(a,T)+P_c(a,T)/768+C .
\]
所以 \(\sup_{T<T_*}(\mathcal R_0(a,T)-P_c(a,T)/256)<\infty\) 足以达到整门 \(P_c/192+C\)，常数对正规前缀终点统一。经 #204 的分账，这再给原长滞后 \(P_c/48+C\)，连同短出生份额得到 \(P_c/24+C\)。每个系数须在自己的原积分上验收。取得该上界之后仍须使用原查询和其补集的带符号接合，将它接回首次奇异必要条件。Hall 出口有自己的联合抽取条件。[#204](cross-record-xi/true-terminal-drift-and-circulation-defect-20261204.md) · [#312](cross-record-xi/xi-ordered-source-gaps-20261208/README.md) · [原查询接缝](cross-record-xi/global-handoff-dependency-review-20261201.md)

### 超额究竟流到哪里

设 \(\beta=1/256\)。在原余项统一上界失效时，用 #308／#312 取同父不交晚窗 \(W\)，使 \(\mathcal R_0(W)\ge\beta P_c(W)+1\)。选 #310 可用 \(\epsilon P_c(W)\) 支付的长滞后截点。以下净功均是两时间端在 \(W\)、短于该截点、沿用原接收门的精确有符号积分。

令 \(R_{\mathrm{nc}}(W)\) 为 #321 临界可比组之外的净功。对可比格 \(C\) 采用 #321 (9) 的实际分解
\[
 R_C=\mathcal B_C+\mathcal E_C+\langle\nabla b,Z_C\rangle .
\]
\(\mathcal B_C\) 为完整有符号参照，\(\mathcal E_C\) 为有符号的实际早段误差。记 \(K_C\) 为 #320 的原力负载 \(C_{\kappa i p}(W)\)，\(P_C\) 为原出生区临界耗散，\(\sum_C P_C\le C_*P_c(W)\)。固定 \(\lambda>0\)。在 \(P_C>0\) 的格中，把满足
\[
 \mathscr D_b(W)K_C^2>\lambda P_C P_c(W)
\]
的格纳入 \(\mathscr H_\lambda\)，其中 \(\mathscr D_b(W)\) 为该窗实际子午物理耗散。\(P_C=0\) 时 #321 的出生宽度支给零负载和零原功。若 \(\mathscr D_b(W)=0\)，实际晚段梯度配对为零。

对余下的低负载格应用 #320 的带符号平方和，再用 Cauchy–Schwarz，
\[
\left|\left\langle\nabla b,\sum_{C\notin\mathscr H_\lambda}Z_C\right\rangle\right|
\le C_{\rm sq}\sqrt{\lambda C_*}\,P_c(W).
\tag{1}
\]
证明是用低格阈值逐项控制 \(\mathscr D_b(W)K_C^2\)，对 \(P_C\) 求和后开方。该限制按完整格执行，#320 的几何求和仍适用。

在高负载格内，取 #321 (11) 的两个上界之较小值 \(\mathcal U_C\)。只保留 \(\mathcal U_C>\gamma P_C\) 的格组成 \(\mathscr J_{\lambda,\gamma}\)，其余高格的**原净功和**至多 \(\gamma C_* P_c(W)\)。定义
\[
 R_{\rm other}(W)=R_{\mathrm{nc}}(W)
              +\sum_{C\notin\mathscr H_\lambda}(\mathcal B_C+\mathcal E_C).
\]
从原和中扣去长滞后与 (1) 及已筛掉的高格后，精确得到必要条件
\[
\boxed{
 R_{\rm other}(W)+\sum_{C\in\mathscr J_{\lambda,\gamma}}R_C
 \ge
 (\beta-\epsilon-C_{\rm sq}\sqrt{\lambda C_*}-\gamma C_*)P_c(W)+1 .
}
\tag{2}
\]
这里使用同一个 \(W\) 和真实原净功，所有筛选以整组为单位。固定正规前缀内绝对可积性允许逐格重组。该推论只使用已给的分析估计与精确分账。它指出了两处可承载超额的位置。若要把净功下界单独归给通过筛选的格，需要先给 \(R_{\rm other}\) 上界。只证明 \(\mathscr J_{\lambda,\gamma}\) 为空，仍留下这一项。[#308 同父窗](cross-record-xi/xi-fresh-signed-work-windows-20261208/README.md) · [#310 滞后支付](cross-record-xi/xi-pair-width-receiver-gate-20261208/README.md) · [#320 平方和](cross-record-xi/xi-signed-occupation-shell-load-20261208/README.md) · [#321 同格上界](cross-record-xi/xi-gated-local-cell-signed-work-20261208/README.md)

## 4. 源更新直觉的成立范围

固定正规截点之前出生的那批源，对统一余项只贡献一个有界量。在原预算失效的假设下，#308 可以把超额追到越来越晚的新出生。这是“固定早期源不足以支撑无界超额”的已落实版本。新出生仍可能属于同一种机制、同一几何区域或某个跨尺度的持续结构。把新出生归因为机制切换还需要独立定义和证明。

交通讨论提醒了两点。每条跨窗完整源–接收配对只计一次，同一个源面对不同实际接收者的影响各自保留。无限新增工作也允许有界未清余额。对 NS 要验收的是累计超额 \( \mathcal R_0-P_c/256 \)。例如正功按每窗 \(P_c/512\) 增长时，原上界允许它累积。要用更新成本形成矛盾，则应把它下界到同一份可用、不可重复入账的原预算上。[跨窗复盘](radial-stretch/NS-129-cross-window-budget-review-20261208.md)

量纲解释了现有必要条件为何还不够。长度 \(L_q=2^{-q}\) 时，实际物理耗散用量如为 \(O(L_q)\)，对不同晚窗求和可以有限。其临界读数 \(L_q^{-1}\mathscr D_b\) 却可以保持正量级，\(P_c\) 本身也在 NS 缩放下不变。#321 的尺度日程检验与 AH 的稀疏模型各自说明已有必要条件的局限。两个模型都没有实现真实首次奇异父解。

界限论在这条线的具体作用是把规则换代写成同一父解、同一消费者、重叠处合计权一的估计接续。允许事后读取全档 \(B_n\) 时，所得上界是历史比较。若要宣称在线选择，还要验证当时已见前缀足以作出同一决策。Type III 的条件期望闭合缺陷与真实 NS 动力学控制分别验收。[稳定读出与证书交接](cross-record-xi/stable-rules-and-certificate-handoff-20261201.md)

## 5. 静态、形式证据与公开对照

静态论文的三项消费者分别是 \((C_\epsilon,\Pi)\)、\((|C_\epsilon|,\Pi)\)、\((C_\epsilon,\Pi_Q)\)。反射只改变旋流，固定子午场，能保留全部径向二次重叠 \(Q_R\) 并使完整有符号伸展反号。固定参数的大平移给 \(\Pi\) 下的绝对值见证。第四项 \((|C_\epsilon|,\Pi_Q)\) 的同阶下界仍开放。候选论文的新意是原物理记录、定量见证和恢复风险的结合，文献优先权仍待审查。已有的伸展上界及 Fourier 模长反射、平移歧义可以直接作为背景。[静态稿 v0.2](radial-stretch/manuscript-v0.2-20261129.md) · [风险形式接口](radial-stretch/lean/NS129-minimax-risk-20261206/README.md) · [Palasek §4](https://arxiv.org/html/2610.29012v1)

实时读取 `NS_INTERACTION_DEV_V01` 得到以下证据。#319 的联合 Schwartz 同源截面迹 \(T\) 当前通过。#322 的 \(B\) 也已当前通过，由真实三维 Schwartz 旋转等变场得到同一轴商 \(U\) 的联合 Schwartz 性及 \(U_r(0,z)=0\)。下一项是用实际散度零在正半轴证明 \(H_P=\Omega_z\)，按原物理测度运输范数，再接到同一个 \(T\)。一般场的旧轴上取值和经典轴源存在差别，须先处理离轴或几乎处处等式。原 P02、W／全类上界和三 minimax 的形式整链还有后续工作。[#319](radial-stretch/lean/NS129-source-trace-T-20261208/README.md) · [#322](radial-stretch/lean/NS129-physical-axis-20261208/README.md)

12 月 3 日曾读到 #189 联合记录为 current，本轮回读为恢复快照里的 `historical-verified-lemma,current=false`，旧正式接受与证据完整性仍有记录。NS-127 的定点回执亦为历史。服务端根仍覆盖归一化周期光滑瞬时场，五项根义务未单独认证。新通过的局部引理有明确形式范围，原 Ξ 全空间动态分析依赖 Git 原稿和手工解析。本轮复跑 #321 的 63,511 组有限有理检查，通过。连续推导仍待独立复核，BRK 的可追溯性和数学自动发现效率应分别评价。[恢复范围](../brk/platform-recovery-20261207/README.md) · [#189 历史归档](../brk/ns129-joint-record-20261202/README.md) · [#321 复算](cross-record-xi/xi-gated-local-cell-signed-work-20261208/check.py)

最接近的公开动力学工作是 Shahmurov 的实际源生子午流累计功续解判据。它以归一化四次旋流作接收者，Ξ 原门则读阈值化二次量，并有真实出生和接收时间筛选。改权可改变有符号合计。其 Proposition 6.7 给出值得对照的原耗散配平方，同时保留伴随平方项及各自前件，迁移到本项目还要验证同一接收门。Palasek 的近轴环量对数条件是有明确前件的续解准则。[Shahmurov 2026，§6](https://arxiv.org/html/2610.24142v1) · [Palasek 2026，Theorem 1.1](https://arxiv.org/html/2610.29012v1)

Clay 当前仍把千禧年问题列为 Active。带光滑外力的爆破预印本与项目的无外力对象有不同假设。Alpöge–Buckmaster 的一般三维无外力声明值得跟踪，作者公开库仍注明所述数值轮廓证书及对应区间验证未包含在形式包，本轮未审完整外部证明。这些公开工作有助于校准各自范围内的创新要求和证据标准。[Clay 官方状态](https://www.claymath.org/millennium/navier-stokes-equation/) · [Lei–Ren](https://arxiv.org/abs/2611.41379) · [Alpöge–Buckmaster 作者材料](https://github.com/tristanbuckmaster/navier-stokes/blob/main/README.md)

## 6. 还差多少与下一项

静态方向已到独立论文审阅和实际形式组合阶段。动态方向已明确整门失败需要的同父净超额，并为若干真实贡献给出上界。它仍在临界闭合之前，不能从已付系数、排除的子集数量、PR 或形式任务次数给出有根据的完工比例。Hall 方向有有限分配定理和表示保守性，动力学生成与同族发散是主要缺口。

继续 Ξ 时，优先用 (2) 直接检验 \(R_{\rm other}\) 在原失效窗里的上界。若能压到固定原系数以下，便把剩余净额真正定位给共同通过的高格，再用实际旋流传输与 \(G_k\) 耗散检验它们是否能在不交窗反复供给。若其上界无法达到该量级，应追踪其中明确的不可比组或同一参照／早段净项，保留其确切原读数。用一个新的、只控制更薄高格的上界来代替这项覆盖证明，会重演局部优化。

一轮推进的标准是原整门的统一吸收、原失效窗中一大片互补项的定量支付、由方程证明临界正功在同父不交窗不可持续，或原量词下确实失效的同父见证。达到其中一项才改变根问题到手的证据。本文新增的是 (2) 的整窗归属核对和当前证据回读，没有据此结清 \(P_c/256+C\) 或 Hall。
