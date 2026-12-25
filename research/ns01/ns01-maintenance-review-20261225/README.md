# NS-01 全面复盘｜一次反号、反复供给与同一条解的长期代价

2026-12-25。以 [#425 合并版本](https://github.com/paynebrian713-stack/BRK/commit/0bfd532d3af7fddd7030719766c8456c941ec1e5) 为基准。复盘覆盖能从 BRK 原稿恢复的路线及最近十组动态推导。早期 AH、Gate P 与 NS-0—107 部分材料沿用已有来源审计。下文区分已有记录和这次新推导的适用范围。[历史恢复边界](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/full-retrospective-20261203.md) · [研究入口](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/STATUS.md)

## 一、当前判断

最值得保留的直觉是，假如奇异性能够维持，在同一条解上就要反复满足比一次强压缩更多的条件。已有配对涡量论证要求高幅旋流源在互不重叠的生产时段上反复出现。这次复盘进一步得到一个可检验的时间下界。在累计向内速度平方只有临界量级的分支上，许多不同的时段必须分别贡献位移。两条推导都允许同一空间结构继续存在。

“必须更换源的身份”仍缺证明。假设首次奇异时出现越来越晚的新生部分，与每次由不同空间结构承担，逻辑上相距很远。一次局部向外漂移、对当前高旋流做净向内功，以及原四次量持续增长，分别需要独立的判断。第六节给出这次复盘对真实有限例子的加强。

继续把 #421 的上界拆得更细，已经有明显的局部优化风险。下一步应要求一个估计能回到原有符号功，或者直接压低下文的向内速度累计量。暂时没有证据能把已完成的分支数折算成解题百分比。

## 二、原问题、常数与适用范围

对象为三维全空间、无外力、黏性一、有限能量、严格轴对称且允许旋流的光滑强解。初值属 \(H^k,\ k\ge3\)。一般三维还需去掉轴对称假设。尚未得到任意旋流的无条件延拓，也没有构造从这类数据出发的首次奇异解。

在非零旋流分支固定正规截点 \(a\)，写 \(f=u^\theta,\ U=u^r/r,\ d\mu=r\,dr\,dz,\ S=\log((T_*-a)/(T_*-t))\)。同一真实历史有
\[
 V_4=\int f^4d\mu,\qquad
 D_4=3\int f^2|\nabla f|^2d\mu+\int f^4/r^2\,d\mu,
 \qquad
 \mathcal N(t)=\int_a^t\frac{-\int U f^4 d\mu-D_4}{V_4}\,dv
              =\tfrac14\log\frac{V_4(t)}{V_4(a)}.
\]
Shahmurov 的定理 1.1 以固定截点后真实源形成的子午流定义 \(N_a\)，用 \(\int_a^t e^{8N_a(q)}dq=o(S)\) 判延拓。固定截点继承部分造成有界校正。若能在所有晚前缀证明净功斜率上极限严格小于 \(1/8\)，指数时间积分即有限。反向看，延拓本身又保证该固定截点净功有界。分支约化仅有 \(o(S)\) 的误差时，直接传递的是斜率检验。把这一误差带入指数需要新证明。[原判据及固定截点](https://arxiv.org/html/2610.24142v1#S1) · [实际有符号接收](https://arxiv.org/html/2610.24142v1#S6)

标量例 \(N(S)=S/8-\log(1+S)\) 在换元 \(dt=(T_*-a)e^{-S}dS\) 后指数积分有界，\(N(S)=S/8\) 则给线性累计。两者斜率相同。这个例子只检查误差传递，未指定 NS 解。

以下三组数字分别使用不同量。

| 数字 | 实际含义 |
| --- | --- |
| \(1/8\) | 原四次净功相对于 \(S\) 的斜率检验。 |
| \(P_c/256+C\)、\(P_c/192+C\) | 旧 Ξ 方案的指定余项与整门目标，还需按原规则接回延拓。 |
| \(3/4\)、\(1\) | [本次附稿](proof.md) 中全空间向内径向速度极值平方的时间积分，相对于 \(S\log S\) 的下界。 |

## 三、各条路线究竟留下了什么

| 路线 | 当前能用的结论 | 剩余缺口 |
| --- | --- | --- |
| AH95–96、Gate P 与 Hall | 单窗价格、同父不交抽取、同纤维与来源限制。 | 同一个真实事件族须兼有发散的倒数需求与统一的有限族分配。无限次事件仍可具有可和价格。 |
| 径向伸展与静态 NS-128/129 | 在指定瞬时场和记录下，三个恢复误差有 \(\sqrt{\log K}\) 阶上下界解析候选。反射与平移承担不同量词。 | 第四种绝对值加强记录组合、整链形式化、统一能量及真实时间历史各有独立问题。 |
| NS-130—155 与 Ξ | 初生、到达、同号功、净收益逐步分清。固定旧源、部分远档、位移与不对称读权有实际估计。 | 必须在同一批时间、位置、符号和原阈值上合计。 |
| #204、#312、#352–354 | 恢复全段漂移，在原预算失效时抽取晚超额窗。配平方保留共同出生与失配损失。 | 跨滞后加权读数、近对角项及原净额尚无统一上界。 |
| #382–413 | 进入原四次判据，保留源和接收的时间关系。一些有限真解显示历史正净功可能发生。 | 有的例子过不了晚期振幅门。把不同初值拼成序列仍不能见证同一解的持续增长。 |

[AH95–96 原稿](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/ah95-96-physical-window-fiber-load-20261128.md) · [径向静态稿](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/radial-stretch/manuscript-v0.2-20261129.md) · [Ξ 有符号预算](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/ns01-signed-budget-retrospective-20261208.md) · [持续再生与原平方项](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/ns-persistence-literature-retrospective-20261209.md) · [配对涡量复盘](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/README.md)

一个能把静态和动态区分开的细节是，静态伸展见证中旋流与 \(G=\omega^\theta/r\) 支撑分离。即使 \(I_J\) 接近静态极端，另一项 \(I_G=-2\int FJG\,d\mu\) 仍为零。静态成果在指定记录的恢复问题上有独立价值，不能代替动态双向供给。

## 四、从 #414 到 #425，哪些步骤真正减少了自由度

1. **源确实需要反复生成。** #414 通过 \(W_G\) 的首次纪录抽出不交的生产段。每段有真实高幅正生产，且生成场能量与段内损失有联合下界。把同段生成物放进指定后继块，按原四次概率读取仍可能只剩 \(o(1)\)。在 \(H(S)=O(S)\) 子列上，两种生产还要满足分段合计条件。恒定比例的标量时程可以通过该检验。原文大常数改进排除了旧的 \(H(S)-3S/2=o(S)\) 候选，未改变 \(1/8\)。[两项生产](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/proof.md) · [真实生产段与原接收](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/renewal.md)
2. **很早的出生可以退出。** #416 使指定早段跨全部后续接收的费用可和，留存部分继续保留每个出生的真实接收交叉。#418 由旋流方程导出高振幅测试密度，固定参数有界校正，移动参数仅有次线性校正。高振幅门附带的黏性与归一化校正各有位置。[时间分组](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-chronological-reuse-20261216/README.md) · [高振幅接收](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-high-swirl-receiver-20261217/README.md)
3. **有些传播确实能被支付。** #419–420 控制一批低振幅出生、有限半径倍数以及不合时序的路径。#421 对剩余路径中的 \(R_v\ge2\rho\) 用同一接收分布两侧之差，得到终端系数 \(4/(25\sqrt5)\)。部分项只消耗趋零比例的角向及轴向预算。这里 \(R_v\) 是扩散终点半径，\(\rho\) 是物理接收环半径。[径向扩散](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-low-birth-radial-clock-20261217/README.md) · [首次离开](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-first-exit-endpoint-20261217/README.md) · [离环配对](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-outward-off-ring-signed-work-20261217/README.md)
4. **线性超额对历史有明确要求。** #422 保留两次实际接收共同读到的出生时段。#423 证明在一段趋零的物理时间以前，旧入口的余量逐对指数小。短坏壳还需要纪录以后产生的新涡量。共同出生前的生产仍可能早于 \(q_n\)，产生强向外漂移的时刻则可能晚于共同出生。[实际重叠](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-last-reception-overlap-20261218/README.md) · [继承时间](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-recent-inward-production-20261218/README.md)
5. **新生抑制有了时长。** #424 使源与接收密度匹配，梯度按原标记读回。#425 给出固定剖面的锐二阶余项、同父输运误差和可计算的抑制时长，并先合并同层实际接收权。已知时长可远小于实际需要覆盖的时间。[有限滞后](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-matched-density-and-delayed-sign-20261218/README.md) · [#425 原稿](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-quantified-newborn-damping-20261222/README.md)

## 五、最大的路线风险在于把一个充分上界当成了唯一问题

令 \(R_\lambda\) 为 #421 式 (14) 中角向预留后的超额上界，\(P_T\) 为超额接收的角向质量，\(\Omega_{n,T}\) 为 #425 合计权。当前逻辑方向为
\[
 R_\lambda(T_i)\ge\delta S(T_i)
 \ \Longrightarrow\
 \frac{\ell_0\mathfrak M_{\rm pair}(T_i)}{(1+S(T_i)+P_{T_i})^2}\to\infty
 \ \Longrightarrow\
 \frac{\ell_0\sum_n\int \Omega_{n,T_i} C_n^{\rm new}}{(1+S(T_i)+P_{T_i})^2}\to\infty .
\]
只对原假设、完整报告及对应晚块使用，旧入口的归一化余量趋零。最后一项若一致有界，就能排除该 \(R_\lambda\) 的线性增长。反向推断有三处障碍。

- #421 用同号正部及端点最大值乘轴向总变差，损失了反号、幅值和实际沿途衰减。上界很大仍可伴随实际净功很小。
- #422 展开 \(H_{B_T}^2\) 得到的共同梯度上界，已经放宽低出生振幅门与 #421 式 (12) 的失效门。若大部分梯度来自后来放进去的点，进一步收紧时间估计可能对原正功没有影响。
- #424–425 令 \(d\downarrow0\) 确实可压低最新一段的反馈。但这同时把原来已经产生的涡量送回 \(p_{\rm rest}\)。将精确的 \(2(\mathcal J-dI)\) 展开再合起来，只会恢复原功。要得到实质收益，需用独立上界保住相消、量化覆盖以及更早源的总贡献。

现有式子按各自声明的权重使用时，未发现需要撤回的耗散重复扣除。危险发生在把不同方案可各自使用的同一份负项相加时。即便 \(R_\lambda=o(S)\)，#421 式 (14) 还带着 \(R_v<2\rho\) 和超出生振幅门的其他有符号项。四次路线与旧 Ξ 也各自使用自己的延拓入口。

## 六、对 #424 有限例子的加强

记 \(X=\|f^2/r\|_2,\ Y=\|\nabla(f^2)\|_2\)。常数 \(C_S\) 取物理三维 Sobolev 常数，Hölder 和 Young 给
\[
 \left|\int U f^4d\mu\right|
 \le \|u^r\|_3 X\|f^2\|_6
 \le\frac{C_S}{\sqrt3}\|u^r\|_3(X^2+\tfrac34Y^2)
 =\frac{C_S}{\sqrt3}\|u^r\|_3D_4.
\]
在 [#424 真实解构造](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/cross-record-xi/quartic-matched-density-and-delayed-sign-20261218/sign-examples.md) 中，先固定有限轴向频率和终点，再取初幅 \(\gamma\) 充分小。一阶热演化是纯旋流，故 \(\sup\|u^r\|_3=O(\gamma^2)\)，可使右侧至多为 \(D_4/2\)。最后选小正阈值维持该例的三个严格符号。因末时刻旋流非零，之前也不能恒零。于是同一真实解有
\[
              V_4'(v)/4\le -D_4(v)/2<0
\]
贯穿整个构造区间。该例仍能使新生标签从抑制转为做正的匹配向内功。这个加强直接检验了“反号以后是否生出原净增长”。

## 七、这次复盘带来的新检验

[附稿的完整推导](proof.md) 把 #414 的全前缀涡量下界、近轴径向切片估计、移动边界热比较和一维 Hardy 合用。设 \(E_m(t)=\int_a^t\|(u^r)_-\|_\infty^2dv\)。假如首次奇异，则本稿推出
\[
 \liminf_{t\uparrow T_*}\frac{E_m(t)}{S\log S}\ge\tfrac34,\qquad
 \limsup_{t\uparrow T_*}\frac{E_m(t)}{S\log S}\ge1 .
\]
若整个晚段 \(E_m=O(S\log S)\)，下极限也至少为一。在每个晚前缀中，从同一终点反向切出互不重叠的倍减时间段。若 \(H_t\) 是其中 \(\int_I m/\sqrt{|I|}\ge\frac14\sqrt{\log S}\) 的个数，则 \(H_t E_m(t)\ge cS^2\log S\)。因此，想靠少数时间段承担大量回看尺度的位移，需要付出更大的速度平方累计。这接近最初对“维持”的直觉。空间最大点可以变化，物理源身份仍未确定。

Li、Liu、Zhang 12 月 23 日的预印本在初始环量有界时只需沿无界尺度子列获得整个晚期内柱的统一小环量。其 \(1/4\) 端点还要求系数足够小。我们的附稿只需 \(N^{-3}\) 的更低见证门槛，自行推导首达以前的量词和线性增长包络。Shahmurov 的原比较给每个终点一个随尺度积累的指数衰减。本文把达到涡量纪录的时间和该比较接在一起。定向查证没有完成首创性鉴定。[近轴环量定理及注 1.2](https://arxiv.org/html/2612.39204v1#S1) · [滑动窗口与轴向比较](https://arxiv.org/html/2604.21213v3#S5)

**可以把需要发生位移的位置进一步缩小。** 固定任意 \(R>0\)。令 \(U_g=u_g^r/r\) 为 #414 中首次纪录以后由高旋流新生成的涡量所诱导的径向读数。令
\[
 m_R(v)=\sup_{0<r\le R,z}r\min\{[-U-r^{-2}]_+,[-U_g-r^{-2}]_+\}.
\]
要有贡献，同一时刻同一点上的两个压缩读数都须越过原角向黏性门槛。将上面的 \(E_m\) 换成 \(E_R(t)=\int_a^t m_R^2\)，两项主阶下界和有界增长分支的加强仍成立。甚至可以把读数限制到该报告内 \(|\Gamma|\) 至少为 \(cS^{-3}\) 的位置。原来被分走的场以累计误差 \(A=o(S)\) 改变时钟和半径，变换前后向内速度平方的时间积分相等。沿 \(E_R=O(S\log S)\) 的报告，仍有至少 \(cS\) 个不交物理时段各自贡献不小于 \(c'\sqrt{\log S}\) 的归一化位移。源的出生历史可以重叠。[附稿第 8 节](proof.md)

## 八、下一项应直接判断共同压缩点的四次权重

先在 [#414 的真实块标签](https://github.com/paynebrian713-stack/BRK/blob/0bfd532d3af7fddd7030719766c8456c941ec1e5/research/ns01/paired-production-review-20261214/renewal.md) 上检验一个原消费者问题。设 \(g_n^+(v)\) 为 \(q_n\) 后新生高源，\(\pi_4=f^4/V_4\)，\(d=D_4/V_4\)。非激活时令标签为零。原式给 \(\sum_n\int_{I_n}\|U[G-g_n^+]\|_\infty=o(S)\)，这里早期固定段并入有界误差。令
\[
 c_n^+(v)=-\int U[g_n^+(v)]\,d\pi_4(v),\qquad
 \mathcal B(v)=\{ -r u^r(v)>1,\ -r^2 U[g_n^+(v)]>1 \}.
\]
在补集上，至少一个场的向内压缩不超过原角向黏性。由两场的差可得
\[
 \mathcal N(T)\le o(S)+
 \int_a^T\!\int_{\mathcal B(v)}
     [-U[g_n^+]-r^{-2}]\,d\pi_4\,dv
 -\int_a^T\frac{3\int f^2|\nabla f|^2d\mu}{V_4}\,dv .
\]
这里保留原梯度负项，角向部分已经用过。该读法对全部传播路径适用。检验时必须保留补集上的实际负贡献以便在这个上界过粗时退回 \(c_n^+-d\)。

可直接测试高风险时段的接收集中程度。定义
\[
 \mathcal B_\sigma(v)=\{-r u^r>\sigma,\ -r^2U[g_n^+]>\sigma\},
 \qquad 0<\sigma<1 .
\]
在使用较低门 \(\mathcal B_\sigma\) 的独立版本中，改取 \(L_\sigma=\|(-u^r-\sigma/r)_+{\bf1}_{\mathcal B_\sigma}\|_3\)。第六节同一个估计给
\[
 \mathcal N(T)\le o(S)+
  \int_a^T
 \left(\frac{C_S L_\sigma(v)}{\sqrt{3(1-\sigma)}}-1\right)
 \frac{(1-\sigma)X^2+3Y^2/4}{V_4}\,dv .
\]
因为补集上真实 \(-U\le\sigma/r^2+\|U[G-g_n^+]\|_\infty\)，内集上先扣 \(\sigma/r^2\)，再以 \(L_\sigma X C_SY\) 估余下向内功。两种读法各自检验一整份原耗散。没有把两套上界中的负项相加。

下一步最有判别力的问题是，\(\mathcal B(v)\) 上被原四次密度读到的压缩，能否在扣除原梯度耗散后持续按 \(S\) 线性增长。附稿中大位移的见证已落在这个集合内，但一次空间上确界对集合的体积几乎没有要求。应直接估计超过不同压缩水平的 \(\pi_4\) 质量及其轴向、径向梯度代价，保留补集负项。若用 \(L_\sigma\) 放宽太多，就退回全部路径的 \(c_n^+-d\)。若要继续 #425，则需同时给出有效抑制覆盖和继承场的新上界，或恢复 #421 放掉的有符号抵消。只增加一个更短的可选时长，不能改变本次判断。

## 九、检查记录

复盘按固定提交核对 #414 两份原稿和 #416、#418–424 的八份原稿对应的 Git 对象，另读 #425 主稿及其核算文件。重跑 #414、#416、#418–425 的十份辅助脚本，均通过。#425 用 Python 3.11.0、SymPy 1.14.0 重跑，九类结果及 54 组根式检查与仓库 JSON 一致。附稿的[复算脚本](check.py)检验凸下界二阶导数、243 份分段常数的重叠与时间积分、末端截断系数、变时钟恒等式和 507 组共同压缩门。复算覆盖标量和有限测试，连续分析仍待外部独立核验。本轮没有新增 Lean 或在线 M5 验收。历史回执按各自声明的范围保留。
