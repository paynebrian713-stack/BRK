# Ξ v0.14：AH first-hit 的物理拉回、共同载体拆分与 source-only coercivity no-go

日期：2026-11-29（Asia/Shanghai）。  
任务：NS-01 / XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）。  
父义务：XI-SOURCE-ARRIVAL-TO-FIRST-HIT-COERCIVITY-01。  
基准：BRK main \`9219a865fe87d507e1eb784309f99138c1c03e93\`。  
证据等级：私有 AH 恢复源定向核对 + 公开工件逐式比较 + 手工解析证明；未 Lean、未独立同行复核、未 core/BRK binding，不结清 NS、Gate P、Ξ 或 BRK 根义务。

本轮只做一个有界对象级审计：把 AH60／95 的 first-hit functional 拉回物理变量，逐项比较 NS-153—155 的高源到达、matched signed work 与双时钟记忆。结果不是完整桥，也不是完整桥的反例，而是两个精确推进：

1. AH first-hit 的物理对象是 owner-normalized 全速度在一个空间锚点上的 backward Gaussian kinetic profile；其固定间隙演化必同时包含局部耗散、输运、压力与锚点运动。
2. 当前径向链的 local terminal arrival、global signed work 与 global dissipation age 尚未绑定到同一个空间—时间 carrier。只用瞬时高源 variation 或临界阈值耗散不能强迫 AH crossing；一个光滑纯旋流尺度族严格分离这两类量。

因此父义务进一步拆成“同一真实源—功共同载体”与“共同载体到 AH Gaussian first-hit”两项。NS-154／155 是前者的候选输入和 no-go 边界，不是后者已经完成。

## 1. 来源与作用域

私有源没有公开迁入仓库，本稿只登记指纹和使用位置：

- \`REC-AH-08B_AH57-62.md\`，29,244 字节，SHA-256  
  \`9c561589315fd6c1db5541c4b8624fd99505ecac5abc7dd12e406ba3322dcbdb\`：AH60 的
  \[
  F_n(A)=A(e^{A\Delta}|W_n(-A)|^2)(0),\qquad
  B_n(\eta)=\inf\{A:F_n(A)\ge\eta\}.
  \]
- \`REC-AH-08H_AH93-96.md\`，26,001 字节，SHA-256  
  \`3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934\`：AH95–96 的 fixed-gap identity、\(L_n\mathfrak d_n\ge c\)、physical payment 与 reciprocal-\(\Xi\) summability。
- [固定记录 replay 协变桥](growth-replay-descent-20261128.md)：物理记录尺度
  \[
  M_n=\sup_{K_n\times\mathbb R^3}|u|,\qquad
  B_n=M_n^2\tau_n,\qquad L_n=M_n^2\ell_n.
  \]
- [有限能量 owner replay descent](finite-energy-owner-replay-descent-20261129.md)：在 full history + transported anchor 上，owner-normalized \(M,F,B,L,\Xi,I,\mu\) 精确下降。
- [NS-153](../radial-stretch/NS-153-threshold-signed-compression-20261129.md)，blob \`247e22f58e6ff9deb60ddd20fbd71dd32121a385\`。
- [NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob \`90405af8e071566bfc9b5a1077b7c1795fb36a34\`。
- [NS-155](../radial-stretch/NS-155-two-clock-memory-20261129.md)，blob \`02a988c09bf80a4d7532e609024b84b9f33b3b72\`。

为避免符号冲突，本稿把 AH functional 记作 \(\Phi_r\)，把径向旋流比 \(f/r\) 记作 \(\mathcal F\)。AH 恢复源采用 viscosity-one 归一化；与保留任意 \(\nu>0\) 的径向稿比较时，先显式无量纲化。若保留 \(\nu\)，物理热半群写作 \(e^{\nu\tau\Delta}\)。

## 2. 定理 A：AH first-hit 的精确物理拉回

取一条已经 owner-normalized 的 full decorated record \(r\)。记：

- record scale 为 \(M_r>0\)；
- center time 为 \(t_{c,r}\)；
- transported spatial anchor 为 \(x_r(t)\)；
- normalized backward heat age为 \(A>0\)；
- physical backward heat age为
  \[
  \tau=A/M_r^2.
  \]

第一层 centered scaling 写成
\[
W_r(y,-A)
=
M_r^{-1}
u\!\left(
x_r(t_{c,r}-\tau)+M_r^{-1}y,\,
t_{c,r}-\tau
\right).
\tag{2.1}
\]

由三维 heat kernel 的精确缩放，
\[
(e^{A\Delta_y}|W_r(-A)|^2)(0)
=
M_r^{-2}
(e^{\tau\Delta_x}|u(t_{c,r}-\tau)|^2)
\bigl(x_r(t_{c,r}-\tau)\bigr).
\tag{2.2}
\]

因此 AH60 functional 精确等于
\[
\boxed{
F_r(A)
=
\tau
(e^{\tau\Delta}|u(t_{c,r}-\tau)|^2)
\bigl(x_r(t_{c,r}-\tau)\bigr).
}
\tag{2.3}
\]

恢复任意黏性时，相应物理 profile 为
\[
\Phi_r(\tau)
=
\tau
(e^{\nu\tau\Delta}|u(t_{c,r}-\tau)|^2)
\bigl(x_r(t_{c,r}-\tau)\bigr).
\tag{2.4}
\]

这说明 \(M_r\) 在 profile 数值中经缩放消去，但仍决定 normalized age \(A=M_r^2\tau\) 以及 \(\Xi\) 的 physical-time conversion。若
\[
\tau_r(\eta)=B_r(\eta)/M_r^2,
\tag{2.5}
\]
则对固定 \(0<\lambda<\kappa\)，
\[
L_r
=
B_r(\kappa)-B_r(\lambda)
=
M_r^2\bigl(\tau_r(\kappa)-\tau_r(\lambda)\bigr),
\tag{2.6}
\]
\[
\Lambda_r
=
\frac{M_r}{\sqrt{B_r(\kappa)}}
=
\frac1{\sqrt{\tau_r(\kappa)}},
\tag{2.7}
\]
以及
\[
\boxed{
\Xi_r
=
\frac{M_r^2\bigl(\tau_r(\kappa)-\tau_r(\lambda)\bigr)}
{\sqrt{\tau_r(\kappa)}}.
}
\tag{2.8}
\]

所以 source-arrival → reciprocal-\(\Xi\) coercivity 不能只输出一个径向长度或一个临界积分；它必须同时控制实际 full-velocity Gaussian crossing、record maximum \(M_r\) 与两个 first-hit physical ages 的间隙。

## 3. 定理 B：first-hit gap 的物理演化恒等式

先取固定空间锚点 \(x\)，记
\[
g(t,\cdot)=|u(t,\cdot)|^2,\qquad
P_\tau=e^{\nu\tau\Delta},
\qquad
\Phi(\tau)=\tau(P_\tau g(t_c-\tau))(x).
\]

对光滑 NSE
\[
\partial_tu+(u\cdot\nabla)u+\nabla p=\nu\Delta u
\]
有
\[
\nu\Delta |u|^2-\partial_t|u|^2
=
2\nu|\nabla u|^2
+
u\cdot\nabla|u|^2
+
2u\cdot\nabla p.
\tag{3.1}
\]

于是
\[
\boxed{
\begin{aligned}
\Phi'(\tau)
={}&
(P_\tau|u|^2)(x)\\
&+\tau P_\tau\!\left[
2\nu|\nabla u|^2
+u\cdot\nabla|u|^2
+2u\cdot\nabla p
\right](x),
\end{aligned}
}
\tag{3.2}
\]
其中右侧场取时刻 \(t_c-\tau\)。

若锚点随 \(\tau\) 移动为 \(x(\tau)\)，还必须加入
\[
\tau\,\dot x(\tau)\cdot
\nabla(P_\tau|u|^2)(x(\tau)).
\tag{3.3}
\]
这正是 admissible transport／record-anchor 不能被省略的物理原因。

在 genuine smooth first hits 上，
\[
\Phi(\tau_\lambda)=\lambda,\qquad
\Phi(\tau_\kappa)=\kappa,
\]
故
\[
\kappa-\lambda
=
\int_{\tau_\lambda}^{\tau_\kappa}\Phi'(\tau)\,d\tau.
\tag{3.4}
\]

式 (3.2)–(3.4) 是 AH91 fixed-gap identity 在物理变量中的最小内容：正耗散项之外，还存在 full kinetic transport、pressure work 与 moving-anchor flux。NS-153／154 的
\[
-\int U\,H_k(\mathcal F)\,r^2\,dA
\]
来自旋流比的临界加权熵余额；它不是 (3.2) 的 Gaussian full-velocity functional，也没有单独控制 pressure 与 anchor flux。二者即使有共同代数成分，也不存在当前已证的同号、同权或同载体恒等式。

## 4. NS-153—155 在哪一层尚未对齐

| 对象 | 空间载体 | 时间结构 | 消费者 |
| --- | --- | --- | --- |
| AH first-hit | 一个 transported anchor 周围的 Gaussian 全空间权 | 每个 backward physical age 的实际 slice；固定阈值首次穿越 | full owner-normalized velocity |
| NS-153 到达 | 终端轴心球 \(B_{R_j}(z_j)\) | 同一窗口终端的 local \(L^1\) arrival | 新生成 \(\Omega\) 标签 |
| NS-153／154 work | 整个 \(\mathbb R^3\times[a,t]\) | 单时间积分的 global signed work | \(H_\ell\) source 对 \(H_k\) receiver |
| NS-154 age | 全空间 \(P_{k/2}\) 累积坐标 | source birth／receiver query 双时间 | matched threshold memory |
| NS-155 | source cohort 与 receiver 的双时钟 | fixed positive physical lag 可付；短 lag／长 global age 保留 | global matched work |

当前最早失败发生在“对象对应”而非常数估计：

1. NS-153E 的 terminal arrival 是局部的，但 \(W_{\ell\to k}\) 与 \(P_k\) 是全空间积分；没有证明正功来自该 arrival ball 或任何同一 parabolic neighborhood。
2. NS-154 §7 明确保留“到达”和“global matched work”为两个消费者，不给同一空间中心。
3. NS-155C 用远端、接收时已经衰减的负载增大全局耗散年龄，同时保持原 source／receiver 正功。它严格说明 global age 不是 source—receiver common carrier 的代理。
4. AH record 还需要 \(M_r=\sup|u|\)。径向阈值 \(k,\ell\) 是 \(\mathcal F=u^\theta/r\) 的阈值；靠近轴时 \(\mathcal F\) 可很大而物理速度 \(u^\theta=r\mathcal F\) 仍小。二者没有 uniform scale identity。

所以 NS-154／155 提供了更真实的 history input，也同时排除了“把全局 \(P\)-age 直接改名为 AH heat age”的路线。

## 5. 定理 C：instantaneous source-only coercivity 的尺度分离

下面给出一个严格的 smooth divergence-free slice separator。它不构造 first-singular history，也不反驳使用完整 signed history、共同载体和 local pressure control 的更强定理；它只排除从 instantaneous high-source variation 或 threshold dissipation 单独推出 AH crossing。

取
\[
\varphi(R,Z)=\psi(R^2,Z)\in C_c^\infty([0,\infty)\times\mathbb R)
\]
非零，并选 \(0<\theta<\|\varphi\|_\infty/4\)，使
\[
\partial_Z(\varphi^2)
\]
在 \(\{|\varphi|>2\theta\}\) 上非零。对 \(0<\varepsilon<1\)，定义
\[
\mathcal F_\varepsilon(r,z)
=
\varepsilon^{-1}
\varphi(r/\varepsilon,z/\varepsilon),
\tag{5.1}
\]
\[
f_\varepsilon=r\mathcal F_\varepsilon,\qquad
u_\varepsilon=f_\varepsilon e_\theta,
\qquad
k_\varepsilon=\theta/\varepsilon.
\tag{5.2}
\]

由于 \(\varphi\) 是 \(R^2\) 的光滑函数，\(u_\varepsilon\) 在轴上光滑；纯旋流场自动散度自由并具有紧支撑。直接换元给
\[
\|u_\varepsilon\|_\infty\asymp1,
\qquad
\|u_\varepsilon\|_{L^2(d\bar x)}^2\asymp\varepsilon^3,
\tag{5.3}
\]
以及 NS-153 的临界阈值耗散
\[
D_{k_\varepsilon}
=
\int
\left(
r^2|\nabla (|\mathcal F_\varepsilon|-k_\varepsilon)_+|^2
+\frac12(|\mathcal F_\varepsilon|-k_\varepsilon)_+^2
\right)dA
\asymp1.
\tag{5.4}
\]

同时实际高源的瞬时截面 variation
\[
\mathcal A_{\varepsilon,2k_\varepsilon}
:=
\int_{\{|\mathcal F_\varepsilon|>2k_\varepsilon\}}
\left|
r\,\partial_z(\mathcal F_\varepsilon^2)
\right|\,dA
\asymp1.
\tag{5.5}
\]

另一方面，对任意 \(x\in\mathbb R^3\) 和 \(\tau>0\)，定义 frozen-slice Gaussian profile
\[
\Phi_\varepsilon^{\rm slice}(\tau,x)
=
\tau(e^{\nu\tau\Delta}|u_\varepsilon|^2)(x).
\tag{5.6}
\]
若 \(0<\tau\le\varepsilon^2\)，则
\[
\Phi_\varepsilon^{\rm slice}
\le
\tau\|u_\varepsilon\|_\infty^2
\le C\varepsilon^2.
\tag{5.7}
\]
若 \(\tau\ge\varepsilon^2\)，由三维 heat kernel 的 \(L^1\to L^\infty\) 界和 (5.3)，
\[
\Phi_\varepsilon^{\rm slice}
\le
C_\nu\tau^{-1/2}
\|u_\varepsilon\|_2^2
\le
C_\nu\varepsilon^3\tau^{-1/2}
\le
C_\nu\varepsilon^2.
\tag{5.8}
\]
故
\[
\boxed{
\sup_{\tau>0,\ x\in\mathbb R^3}
\Phi_\varepsilon^{\rm slice}(\tau,x)
\le C_\nu\varepsilon^2\to0,
}
\tag{5.9}
\]
而 (5.4)–(5.5) 保持 order one，record velocity maximum 也保持 order one。

该族是合法的 smooth compact pure-swirl initial slice，因而可作为真实局部 NS 初值；但 (5.9) 只审计该 slice 的全部 Gaussian scales，不把同一 slice 伪装成一段真实 backward history。它精确证明：

\[
\boxed{
\text{instantaneous high-source / critical-dissipation data alone}
\not\Rightarrow
\text{fixed AH Gaussian crossing}.
}
\tag{5.10}
\]

要突破该 separator，必须使用时间持续性、同一 source label 的实际 signed work、共同空间载体，以及 (3.2) 中 pressure／transport flux 的控制；仅把 \(k_\varepsilon\)、\(1/r\)、\(P_k\) 或 global age 改名为 \(M,B,L\) 无效。

## 6. 父义务的精确拆分

保留父义务
\[
\textbf{XI-SOURCE-ARRIVAL-TO-FIRST-HIT-COERCIVITY-01},
\]
但将其拆成两个有先后关系的子债。

### 6.1 XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01

从 NS-153／154 的条件 first-singular 事件，构造同父、时间不交的 parabolic carriers
\[
Q_j
=
[t_j-\tau_j,t_j]\times
B_{C\sqrt{\nu\tau_j}}(x_j),
\]
并证明同一个 actual high-source label 同时满足：

1. terminal arrival 在 \(Q_j\) 的终端空间截面发生；
2. \(Q_j\) 内的 signed work 或 matched dissipation 占事件需求的统一正比例；
3. pressure／transport 外泄有独立支付；
4. 不使用 global \(P\)-age、远端 clock loads 或跨不同空间中心的总和代替共同载体；
5. \(Q_j\) 保持同父 nonduplication 或明确的统一有限重叠。

若做不到，合法失败交付是一个真实 NS 分离构造：local arrival 与 global positive work 可以由空间上不同的 source cohorts 承担。该结果会停止本径向桥，而不是否定一般 NS regularity。

### 6.2 XI-COMMON-CARRIER-TO-AH-FIRST-HIT-01

在已经支付 6.1 的前提下，必须输出 actual AH record：
\[
(x_j,t_{c,j},M_j,W_j),
\]
以及固定、与 \(j\) 无关的 \(0<\lambda<\kappa\)，使：

1. \(\Phi_j\) 有 genuine first hits
   \[
   \Phi_j(\tau_{j,\lambda})=\lambda,\qquad
   \Phi_j(\tau_{j,\kappa})=\kappa;
   \]
2. first-hit physical interval 位于 \(Q_j\) 或具有统一有限重叠；
3. full velocity、pressure、admissible transport 与 anchor flux 满足 (3.2)–(3.4) 的统一 coercive estimate；
4. \(M_j\) 是 actual owner-normalized record maximum，不是径向 \(\mathcal F\)-threshold；
5. 最终得到
   \[
   \Xi(o_j)^{-1}\ge c\,d_j
   \]
   对某个同族不可求和的真实需求 \(d_j\)，常数独立于 \(j\)。

只有 6.1 与 6.2 同时成立，才会与 AH95–96 的 same-family reciprocal-\(\Xi\) summability 矛盾。

## 7. 对 NS-154／155 与下一步的裁定

- NS-154 支付了 high-source／receiver amplitude mismatch、固定低振幅余量与短 \(P\)-age 部分；它把候选输入推进到 actual matched signed history。
- NS-155 支付了 fixed positive physical lag 的旧源功，并严格否定 global dissipation age 的独立遗忘函数；它要求下一步必须使用 local/common carrier。
- 二者都没有给 local terminal arrival 与 global positive work 的同一空间锚，也没有给 full-velocity Gaussian crossing。
- 因此 NS-156 若继续，只应服务 **XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01**：局域化 actual source cohort、receiver、signed work、标签自身黏性损失和 pressure／transport leakage。若只增加新的 global norm、global clock 或未付 proxy，应停止。
- 在 common-carrier 未支付前，不直接尝试 \(\Xi^{-1}\) 数值比较；否则会重复 v0.13 已停止的中性尺度适配。

## 8. BRK 与形式证据边界

本轮刷新在线研究 \`NS_INTERACTION_DEV_V01\`：

- head：\`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9\`；
- contract：\`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5\`；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五债未单独认证；
- real dynamics、infinite history、cross-object binding 与 mathematical bound mapping 未建立。

本稿的定理 A–C 分别是 heat-kernel scaling、smooth local-energy differentiation与显式纯旋流尺度换元。当前主要风险是 actual AH／radial object binding，而非有限代数内核，因此不新建 Lean 任务。没有 production candidate、consumer change、history pruning 或债务结清。

## 9. 结论

\[
\boxed{
\begin{array}{c}
\text{AH first-hit is a backward Gaussian profile of the full owner velocity},\\
B=M^2\tau,\quad
L=M^2(\tau_\kappa-\tau_\lambda),\quad
\Xi=M^2(\tau_\kappa-\tau_\lambda)/\sqrt{\tau_\kappa},\\
\text{its physical gap identity includes dissipation, transport, pressure and anchor flux},\\
\text{whereas NS-153--155 currently provide local arrival but global signed history},\\
\text{and NS-155 rules out global age as a common-carrier substitute},\\
\text{instantaneous high-source variation and }D_k\text{ alone do not force a crossing},\\
\text{so the true bridge first needs a local source--work common carrier},\\
\text{then a full-velocity Gaussian first-hit coercivity theorem}.
\end{array}
}
\]

这一步没有关闭 Ξ 墙。它把“source arrival → first hit”从一个可能继续混用货币的标题，收缩为两个可独立证伪的 PDE 命题，并给出第一层 source-only 方案的严格尺度 no-go。