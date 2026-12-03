# NS-01 全面复盘与公开研究对照

2026-12-03（Asia/Shanghai）。本对照以 BRK main dd01ea21603a43eb6900d790999176f7413e910b（#190）和本文所列公开版本为基准。[NS-0—129 及后续全链复盘](full-retrospective-20261203.md)记载内部来源、精确公式检查和未恢复原件。[STATUS](../../STATUS.md)是任务接续入口。

## 1. 到底推进了什么

一般三维 NS 的公开爆破研究在 2026 年出现了实质变化。带光滑外力的问题已有公开论文和形式工程，近期又出现简化解析证明。11 月另有一项更强的无外力爆破声明，其公开形式顶层仍依赖数值轮廓存在性。在可核对的近邻文献中，严格轴对称、任意旋流、无外力的光滑初值全局正则性仍是开放目标。以下三项对 BRK 的影响各有明确对象。[Clay 当前状态](https://www.claymath.org/millennium-problems/) · [无外力声明与材料状态](https://github.com/tristanbuckmaster/navier-stokes/blob/main/README.md) · [任意旋流续解前沿](https://arxiv.org/html/2610.24142v1)

| 研究段 | 可交付的数学内容 | 仍缺的原问题义务 |
| --- | --- | --- |
| 径向伸展与静态记录 | 在固定参数和原预算的轴对称 Schwartz 瞬时场类上，三种 minimax 误差具有匹配的 $\sqrt{\log K}$ 阶。反射让完整 $\Pi_Q$ 保持并使伸展量反号。 | 原实际三维场、支撑、积分、正分母和全部定量实例与 Lean 联合命题的绑定，及独立解析复核。固定参数的数据可以没有统一物理能量界。 |
| 同父动力学与续解 | NS-144 的真实来源/二次接收估计，NS-150 的 $P_c<\infty$ 续解出口，NS-154 及 Ξ v0.45 的实际历史正功下界。原问题已有可检验的临界预算与动力学必要条件。 | 在一个无外力原解的整个时间历史上，由方程控制临界累积量或排除其所需的净正功。 |
| Ξ v0.56–0.62 | 在原可比径向壳上，按真实伴随到达区分有效扩散和轴向位移，支付若干尾部并将保留的近场正功化为两端相反符号导数的耦合。 | 两个反号块合计、一般硬截权的不对称缺陷、跨档共同载体，及与独立全空间时间门的核对。 |
| AH／Gate P／Ξ | 固定抽取的来源传递、有限 Hall 和若干真实正规历史的障碍例已明确，来源和验收范围可追溯。 | 同一个假设首次奇异的父历史内，生成同一组趋近奇异时刻的事件，同时满足倒数 Ξ 需求发散和统一有限 Hall 支付。 |

静态三项分别是 $(C_\epsilon,\Pi)$、$(|C_\epsilon|,\Pi)$、$(C_\epsilon,\Pi_Q)$。$\Pi$ 保留原背景和涡量、逐径向轴向 Fourier 模长和原标量，$\Pi_Q$ 再保留各 $R$ 的二次重叠 $Q_R$。第四项 $(|C_\epsilon|,\Pi_Q)$ 的同阶下界仍开放。平移见证在 $\Pi$ 下起作用，完整 $\Pi_Q$ 的有符号下界由反射给出。#189 的原 B/S 函数空间输入与完整记录反射已联合通过 Lean，2026-12-03 回读任务 lean_c5b83269d2734aa09d46637e1ce2a1a6 为 verified-lemma、current=true。旧 NS-127 对应任务是历史政策回执。解析候选及当前形式验收各有自己的覆盖范围。[解析手稿](radial-stretch/manuscript-v0.2-20261129.md) · [联合形式归档](../brk/ns129-joint-record-20261202/README.md)

在动力学侧，写 $F=u^\theta/r$、$\Gamma=ru^\theta$，
$$
D_c(t)=\int\left(r^2|\nabla F|^2+\tfrac12F^2\right)\,dr\,dz,
\qquad P_c(a,T)=\int_a^T D_c(t)\,dt.
$$
恒等式 $|u^\theta|^3=|\Gamma|(\sqrt r F)^2$、环量最大值原理和 Sobolev 给出 $P_c<\infty\Rightarrow u^\theta\in L_t^3 L_x^9$，随后接 Chen–Fang–Zhang 的既有旋流准则。NS 缩放下 $P_c$ 尺度不变，物理总能量及积分耗散缩放为 $\lambda^{-1}$ 倍。由此可排除 $P_c\lesssim E(a)^\alpha$（$\alpha>0$、常数对全缩放族统一）这类上界。缩放保留原方程和解类，此计算给出的是预算的尺度约束。[全链复盘 §7](full-retrospective-20261203.md) · [Chen–Fang–Zhang](https://www.aimsciences.org/article/doi/10.3934/dcds.2017081)

## 2. 公开问题的最新状态

Clay 的千禧年目录把 NS 放在 **Active problems**。9 月 11 日公告对公开论证使用待评价措辞，12 月 2 日发布的访谈页面继续讨论进展。此次检索未见最终认定或授奖。Fefferman 的正式题面中，A/B 的普遍正则性结论针对无外力，C/D 的存在性爆破题允许合规光滑力。论文正确性、Clay 的公开状态和授奖流程有不同的证据要求。[官方问题](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf) · [9 月公告](https://www.claymath.org/news/navier-stokes-announcement/) · [12 月访谈](https://www.claymath.org/news/podcast-interview-what-next-for-the-millennium-prizes/) · [授奖规定](https://www.claymath.org/millennium-problems/rules/)

| 公开进展 | 精确对象与证据状态 | 与 NS-01 的关系 |
| --- | --- | --- |
| OpenAI，9 月 8 日 | 声明原始 NS 从静止经合规光滑外力有限时爆破，给出有界动能及对应 C/D 的论文和 Lean 材料。10 月有公开预印本审查自然语言与自动形式化之间的对应范围。 | 属于 Clay 题面中的合规替代式。NS-01 使用零外力，并由同一实际父解自产生涡量，力输入没有对应项。 [作者发布](https://openai.com/index/navier-stokes-solution/) · [作者 Lean 仓库](https://github.com/openai/NavierStokesAndEuler/blob/main/README.md) · [对应性审查](https://arxiv.org/abs/2610.08144) |
| Lei–Ren，11 月 30 日 | 预印本给出带光滑力从静止产生 Type II 爆破的简化解析构造。力可在爆破时刻无穷阶平坦，重启与缩放后还得到带小力的版本，后者初值也改变。 | 值得研究强迫造出的爆破机制。平坦性允许每个邻域仍有非零力，小力版本也缺少在零力极限中保持爆破的论证。 [预印本](https://arxiv.org/abs/2611.41379) |
| Alpöge–Buckmaster，11 月 20 日 | 声明一般三维无外力光滑初值爆破，给出论文与形式包。Lean 的空间和环面爆破陈述以 PeriodicSimilarityProfileExists 为前件。作者仓库说明轮廓数值数据和相应区间验证尚未包含。已有第三方公开提出验证器准备就绪，并询问数据发布。 | 若完整证书和论证成立，会成为一般三维 A/B 的无外力反例。公开声明未给 NS-01 所需的严格轴对称有旋流构造，现阶段适合追踪轮廓证书状态。 [作者论文及材料说明](https://github.com/tristanbuckmaster/navier-stokes/blob/main/README.md) · [Lean 陈述](https://github.com/tristanbuckmaster/navier-stokes/blob/main/lean/README.md) · [公开验证进度](https://github.com/tristanbuckmaster/navier-stokes/issues/9) |
| Hou–Wang–Yang，v3；Ionescu–Jia–Palasek，Part II | 前者给出同一紧支、有限能量且在原点奇异的初值产生多个无外力适宜 Leray–Hopf 解，解在正时刻光滑。后者的预印本声称在轴对称无旋流的粗糙初值也有非唯一性和正时光滑。 | 对关键解类边界有直接价值。其非唯一性发生在粗糙初值端，NS-01 所需的见证则从光滑初值出发，在有限正时刻首次失去正则。 [Hou–Wang–Yang v3](https://arxiv.org/html/2509.25116v3) · [Ionescu–Jia–Palasek II](https://arxiv.org/abs/2611.27984) |

另外，Qi S. Zhang 的近期预印本在单边径向速度 $u^r\ge -C/\sqrt{T-t}$ 等条件下排除特定的部分 Type I。Constantin–Ignatova–Vicol 以受控 Euler 尺度、Type II 速率及导数条件证明局部正则性，其带力分析还限制某些具有空间解析力的渐近轴对称 Type II 机制。BRK 的实际到达壳和标带缺少自动产生这类共同尺度与点态界的定理。这些判据目前适合用来核对拟议的真实载体，而其前提必须从原解获得。[Zhang](https://arxiv.org/abs/2604.07785) · [受控 Euler 尺度](https://arxiv.org/abs/2609.20762) · [带力 Type II](https://arxiv.org/abs/2609.20803v2)

## 3. 对静态结果最直接的文献

Palasek 的 10 月预印本在近轴环量一致满足 $|\Gamma|\le c_*(\log(1/r))^{-5/4}$ 及定理的适定性前件时给出全局续解，改进以往的 $3/2$ 对数幂。Lemma 4.1 对 $\omega$–$J$ 系统的联合吸收已经使用相应的 $\sqrt{1+\log K}$ 伸展估计。Zhou 另一份同期工作从 Hardy 权得到相关条件。BRK 能争取的独立贡献是**在给定完整观测记录和原范数预算下的匹配恢复障碍**，特别是加入所有径向二次重叠仍不能恢复有符号伸展。它说明某些纯静态读数的辨识极限。Palasek 整个续解机制的临界最优性还涉及另外的项和动态约束。Fourier 模长的平移与共轭反射歧义已有文献，候选新意须定位于完整物理记录与定量见证的组合。[Palasek Theorem 1.1、Lemma 4.1](https://arxiv.org/html/2610.29012v1) · [Zhou](https://arxiv.org/abs/2610.31435) · [相位恢复综述 §3.1](https://arxiv.org/html/1705.09590v3) · [BRK 静态量词](full-retrospective-20261203.md)

## 4. 对动态路线最直接的文献

Shahmurov 10 月的 *Axisymmetric Navier–Stokes with Swirl* 在真实同一子午漂移 $b$ 下，用固定正规截点 $a$ 把 $G=\omega^\theta/r$ 分成齐次旧数据和由 $\partial_z(F^2)$ 产生的源，按实际带符号 Duhamel 配对读出源压缩。取 $f=u^\theta$、$d\mu=r\,dr\,dz$、$V_4(t)=\int |f|^4\,d\mu$，其 $C_a(t)$ 用 $|f(t)|^4/V_4(t)$ 接收，$N_a=C_a-\nu\int_a^tD_4/V_4$。Theorem 1.1 在正规截点旋流非零时将续解与
$$
\int_a^t e^{8N_a(q)}\,dq=o\!\left(\log\frac{T-a}{T-t}\right)
$$
联系为 $t\uparrow T$ 的等价条件。6 月的同作者标题曾宣称有旋流全局正则，9 月公开的 v2 已改为条件结构，10 月论文仍把任意旋流全局正则列为开放。采用具体版本的实际定理。[10 月论文 Theorem 1.1、§6](https://arxiv.org/html/2610.24142v1) · [9 月 v2](https://arxiv.org/abs/2606.07869v2) · [4 月临界压缩](https://arxiv.org/abs/2604.21213v3)

BRK 的保留量是 $H_j=(F^2-j^2)_+$，出生响应 $U_\ell(t;s)$ 由同父传播子作用于 $\partial_z H_\ell(s)$ 后取径向压缩势，接收是 $rH_k(t)$ 对 $d\mu$，只在实际查询的 $(s,t)$ 上累积
$$
W_{\mathcal E}=-\iint_{\mathcal E}\int U_\ell(t;s)\,H_k(t)\,r^2\,dr\,dz\,ds\,dt .
$$
$\mathcal E$ 可以同时限制耗散龄、峰值时钟、物理滞后。双方共享源的真实传播、压缩符号与伴随时间三角。即使暂时去掉阈值和门并假设同一个压缩场，两接收权分别为 $f^2/r$ 和 $f^4/V_4$，比值 $rf^2/V_4$ 随空间变化。用 $r=1$ 的两个等权单元 $f=(1,2)$、$U=(-8,1)$，带负号的二次读数为 $4$，归一化四次读数为 $-8/17$。这是权重层面的符号检验。若要建立同父桥，须用方程控制加权后的空间抵消，并保留阈值和时间门。[BRK 出生响应及原查询](cross-record-xi/xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) · [Shahmurov Proposition 6.5](https://arxiv.org/html/2610.24142v1)

可直接借用 Proposition 6.6 的源估计 $r|\partial_z(F^2)|\le F^2+|\partial_z f|^2$；阈值版本由截断链式法则继承。该项的径向权重对物理能量提供的尺度尤其重要。Proposition 6.7 用同一份轴向黏性耗散配平方，收集伴随平方、实际相位失配和剩余耗散。在其接收权下，该恒等式也仍需要伴随平方控制。把方法用于 BRK 时要先写出原门内的真实伴随和已分配的轴向耗散，再定量比较整个净余项。应用配平方仍需要在原共同父解和原门的量词下建立这个估计。[Shahmurov Propositions 6.6–6.7](https://arxiv.org/html/2610.24142v1)

同文 Theorem 1.3 也给出一条与“稳定交接”直接相关的充分条件。候选必须是一整段从共同初值近似出发的无散度历史，初值误差和混合方程残差总量为 $o(\nu\sqrt{\ell_n})$，末端还要有同一个固定局域测试在缩放后检测到非零量。这个尺度判据可成为以后比较近似历史的严格标准。瞬时静态见证、离散配对和当前标带推导都缺这段与实际解的误差绑定。[Shahmurov Theorem 1.3](https://arxiv.org/html/2610.24142v1)

## 5. 原研究还差多少

**全空间估计。** 原固定时间门上的推进依次支付接收终点层、由真实接收质量选出的时间对、终端轴向导数好项、内部应变的短源龄部分。把轴向源导数搬到终端会产生真实的应变交换项，在整个旧门内存在。长内部历史中，正确前向量是 $S_b(v,s)F(s)^2$。替换为 $F(v)^2$ 会产生源强迫的历史修补项。当前梯度界包含 $\exp(C\int_s^v m^2)$，在较长源龄上缺少统一系数；交换项仍覆盖已付终端导数的时间对在内的整个旧门。要结清该门，需要固定原门与参数，在同一父解所有正规前缀 $T<T_*$ 上证明
$$
\mathcal P_{\eta,\mathrm{bad}}(a,T)+\mathcal S_{\mathrm{rest}}(a,T)
\le \frac{P_c(a,T)}{768}+C .
$$
已分配的 $31/768$ 是原 $1/24$ 门槛的累计系数，尚余的 $1/768$ 要承担整个剩余积分。若 $P_c(a,T)\to\infty$，严格证明余项与 $P_c$ 比值的 $\limsup<1/768$，再用早期正规前缀吸收常数，足以关闭这个定量目标。[全空间量化推导](cross-record-xi/source-adjoint-duality-and-short-source-clock-payment-20261202.md) · [全链复盘 §8](full-retrospective-20261203.md)

**壳层与实际到达。** v0.58 以来区分有效扩散不足和轴向位移过大，并在可比壳上求得真实到达核的分区控制。v0.62 用同一个实际终点的两侧反射写出反号正功及权失配，同号导数块对原单侧估计有利；低费率反号部分已支付，轴向统一 Lipschitz 原权允许误差 $\varepsilon P_c+C_\varepsilon$。任意硬权、两个反号块合计及跨档泄漏还需估计。这些是局部确定的收缩，距离全空间原门还缺覆盖与总费用证明。[Ξ v0.62](cross-record-xi/xi-v062-ultralong-signed-arrival-pairing-20261202.md)

**矛盾与共同载体。** 假定首次奇异时，v0.45 给特定实际查询 $\mathcal E_*$ 的 $\liminf W_{\mathcal E_*}/P_c\ge 1/3$。即使证明幅值分离上界 $P_c/24+C_J$、加上龄裁剪误差得到 $P_c/12+C'_J$，还要控制原正功在其他配对上有多少，及其与真实首达接收者的共同载体。带符号积分在缩小集合时没有单调性。AH 的另一出口同时需要同一族的需求发散和统一 Hall 支付，无限多个按时逼近的事件可有可和需求。真实正规历史的非对角见证排除了若干弱假设下的拼接，首次奇异的联合抽取则仍待证明。[原查询接缝审查](cross-record-xi/global-handoff-dependency-review-20261201.md) · [Ξ 主目标](cross-record-xi/README.md)

**投入判断。** 研究已有两个可独立复核的进展，即静态记录的三项定量下界，以及动态原查询上若干真实有符号预算和障碍。动力学已经进入相关文献也要面对的正则性前沿。单凭更精细的分箱、正规前缀上的指数有界或再付一个薄子集，缺少全局接近度的证据。静态较近的交付是独立审阅三项 minimax 与补上原三维场及 $T/Q$ 积分对 #189 的绑定。动态最有区分度的检验是报告原门整个剩余符号和的严格预算、一个承担主要长记忆的新动力学估计，或在原量词下有证据的失效见证。优先把 §6.7 的配平方作为有界对照，具体查看长内部源龄与实际接收权能否保留相位抵消；若仍只控制更薄的块，暂停继续细分，转查原载体或能产生临界不变量的动力学输入。[静态交付建议](full-retrospective-20261203.md) · [原全空间余项](cross-record-xi/source-adjoint-duality-and-short-source-clock-payment-20261202.md)

本次以公开 BRK 原件、选定实际 Lean 任务回读及上述一手外部材料为据。早期 NS-0—107、v0.1b 与英文终稿的原件缺口见全链复盘。本文的外部对照覆盖与原路线最相关的结论和证明接口，对一般无外力爆破论文的全证明、数值证书和完整相关工作优先权仍需独立审查。
