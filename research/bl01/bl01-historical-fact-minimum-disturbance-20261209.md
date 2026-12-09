# BL-01｜从历史窗口读取一个事实的最小扰动

日期 2026-12-09（Asia/Shanghai）。接手基准 `710eb3d1445102f7a5ee0113bb651e2ad875da9d`。证据为解析证明、源文献核对、内部独立推导交叉复核及有限例子的精确算术复核。

**固定一个历史投影，求取得它的二值记录并在同一系统再核对时，保留原参考态的最优代价。** 结论为同系统精确再核对的最小前对偶扰动等于 \(\|\omega-\omega D_q\|\)。旧稿的标量模尾确保窗口内的非平凡投影代价严格为正。同一零荷 \(U(1)\) 热浴内有明确的局域投影、非零可观察见证及一位指针实现，同时存在对有限 Weyl 控制的精确障碍。

## 1. 冻结对象、核对标准和成本

设 \(\mathcal M\) 为 von Neumann 代数，\(\omega\) 为忠实正规态，固定投影 \(0<q<1\)，令 \(r=1-q\)。在 Heisenberg 表象中，首次精确读取是任意两支正规完全正映射
\[
\Phi_1,\Phi_0:\mathcal M\longrightarrow\mathcal M,\qquad
\Phi_1(1)=q,\quad\Phi_0(1)=r.
\]
其和 \(\Phi=\Phi_1+\Phi_0\) 保单位元。第二次对同一系统核对同一个 Heisenberg 投影 \(q\)，比较两次实际输出。每次制备在首次读取前固定。两次之间沿用首次测量的实际分支态。受控操作及再核对取共同 Heisenberg 参考系，以下实现采用直接接续。

置
\[
D_q(x)=qxq+rxr,\quad
d_\omega(q)=\|\omega-\omega D_q\|_{\mathcal M_*},\quad
\delta=\|\omega-\omega\Phi\|_{\mathcal M_*},\quad
\eta=\|\Phi(q)-q\|.
\]
\(\delta\) 比较原参考态与忽略首次输出后同一系统的态，测试类为 \(\mathcal M\) 的单位球。距离采用完整前对偶范数。由于态差是 Hermitian，测试可限于自伴收缩。另记参考态上两次输出不一致的实际概率
\[
e_\omega=\omega\bigl(\Phi_1(r)+\Phi_0(q)\bigr).
\]
\(\eta\) 是两首读分支中较大的最坏条件误报率，量词为所有首读该分支概率为正的正规输入态。若用平方分数编码二值读数，直接拿首读标签预测复核标签时，\(0/1\) 标签的期望平方损失为 \(e_\omega\)，\(\pm1\) 标签的期望平方损失为 \(4e_\omega\)。这是固定事实的再读取评分；[#162](https://github.com/paynebrian713-stack/BRK/pull/162) 的未来探针消费者仍按原定义理解。

## 2. 定理及证明

对每一台上述仪器，
\[
\boxed{d_\omega(q)\le\delta+2\sqrt{e_\omega(1-e_\omega)}}. \tag{1}
\]
因 \(e_\omega\le\eta\)，当 \(0\le\eta\le1/2\) 时有 \(d_\omega(q)\le\delta+2\sqrt{\eta(1-\eta)}\)。特别地，
\[
\boxed{\min_{\Phi_1,\Phi_0:\,\Phi(q)=q}\|\omega-\omega\Phi\|_{\mathcal M_*}
= d_\omega(q)=\sup_{\|x\|\le1}|\omega([q,x])|.} \tag{2}
\]
因此精确首读、精确再核对、保留整个参考态三者同时可达，当且仅当 \(q\in\mathcal M^\omega\)。

**分支误差。** 对 \(x\ge0\)，有 \(0\le\Phi_1(x)\le\|x\|q\) 及 \(0\le\Phi_0(x)\le\|x\|r\)，因此两支的值分别落在 \(q\mathcal M q\) 和 \(r\mathcal M r\)。记 \(A=\Phi_1(r)\)，\(B=\Phi_0(q)\)，则 \(\Phi(q)-q=B-A\)。由分块正交，
\[
\eta=\max\{\|A\|,\|B\|\}=\|A+B\|.
\]
对任意输入正规态 \(\rho\)，两支的条件误差分别是 \(\rho(A)/\rho(q)\) 与 \(\rho(B)/\rho(r)\)，分母为零的项略去。在各角代数的正规态上取上确界即取对应正算子的范数。这也给出 \(e_\omega\le\eta\)。\(\Phi(q)=q\) 等价于每支失配算子为零。

**扰动下界。** 令 \(u=2q-1\) 和 \(F=\mathrm{id}-D_q=(\mathrm{id}-\operatorname{Ad}_u)/2\)，故 \(\|F\|\le1\)。对任一正正规泛函 \(\psi\)，Cauchy–Schwarz 给出
\[
\|\psi F\|\le 2\sqrt{\psi(q)\psi(r)}.
\]
具体地，\(|\psi(qxr)|^2\le\psi(q)\psi(rx^*xr)\le\psi(q)\psi(r)\|x\|^2\)，另一角同理。以 \(\psi_i=\omega\Phi_i\)，令 \(a=\psi_1(r)\) 和 \(b=\psi_0(q)\)。再次用 Cauchy–Schwarz，
\[
\|\omega\Phi F\|\le2\left(\sqrt{\psi_1(q)a}+\sqrt{\psi_0(r)b}\right)
\le2\sqrt{(1-a-b)(a+b)}.
\]
对 \(\omega F=(\omega-\omega\Phi)F+\omega\Phi F\) 用三角不等式得 (1)。\(\sqrt{z(1-z)}\) 在 \([0,1/2]\) 递增，故 worst-case 版本取该范围。实际概率式 (1) 在全区间成立。

**等号与零成本。** Lüders 两支 \(x\mapsto qxq,\ x\mapsto rxr\) 达到 (2)，也逐点保持整个与 \(q\) 对易的代数。因此，即便完整参考态有严格损失，这个对易查询族的统计仍可原样保留。取单位球内的 \(x\)，有 \([q,ux]=Fx\)。乘 \(u\) 是单位球上的双射等距，给出交换子范数公式。忠实正规态的中心化子 \(\mathcal M^\omega\) 由满足 \(\omega(ax)=\omega(xa)\) 对所有 \(x\) 成立的 \(a\) 构成，也等于模群不动点代数。故 (2) 的成本为零恰等价于 \(q\in\mathcal M^\omega\)。见 [Takesaki 的模群与条件期望](https://doi.org/10.1016/0022-1236%2872%2990004-3)。测量算子、仪器及再现性的相邻文献见 [Heinosaari–Wolf](https://arxiv.org/abs/1005.5659)。

### 平衡量子位上近似界的精确性

在 \(M_2\) 取 \(q=|0\rangle\langle0|\) 和参考密度矩阵 \(\rho=I/2+cX\)，\(0<c<1/2\)，其中 \(X\) 是 Pauli 翻转矩阵。则 \(d_\omega(q)=2c\)。固定容许最坏误报率 \(h\in[0,1/2]\)。用一次受控翻转写入指标，随后根据指标制备
\[
\rho_1=\begin{pmatrix}1-h&t\\t&h\end{pmatrix},
\qquad
\rho_0=\begin{pmatrix}h&t\\t&1-h\end{pmatrix},
\quad t=\min\{c,\sqrt{h(1-h)}\}.
\]
两矩阵为密度矩阵，仪器为 \(\Phi_i(x)=\operatorname{tr}(\rho_i x)q_i\)（\(q_1=q,q_0=r\)）。两支误报率同为 \(h\)，而平均输出 \(I/2+tX\)。由 (1) 及此构造，
\[
\min_{\eta\le h}\delta=2\bigl(c-\sqrt{h(1-h)}\bigr)_+ .
\]
操作可用首读指针控制系统旋转。取 \(t=\sqrt{h(1-h)}\) 时，各支的目标纯态振幅是 \((\sqrt{1-h},\sqrt h)\) 与 \((\sqrt h,\sqrt{1-h})\)。混合两种相反的相位给出较小的 \(t\)。例如 \(c=2/5,h=1/10\) 时，\(d=4/5,\ \delta=1/5,\ e_\omega=\eta=1/10\)，(1) 取等号。此量子位例验证一般界的常数。第 4 节热浴实现的最优性针对精确复核。

## 3. 旧稿窗口的严格结论

《界限论》完整稿 §1.3 给定忠实正规锚态 \(\omega\) 与递减模窗口 \(\mathcal N_\lambda=\sigma_{-\lambda}^\omega(\mathcal N)\)，并假定 \(\bigcap_{\lambda\ge0}\mathcal N_\lambda=\mathbb C1\)。任取固定有限 \(\lambda_*\ge0\) 与非平凡投影 \(q\in\mathcal N_{\lambda_*}\)。如果 \(q\in\mathcal M^\omega\)，模作用固定 \(q\)，由 \(q\in\mathcal N\) 得 \(q\in\mathcal N_\lambda\) 对所有 \(\lambda\ge0\) 成立。这与标量尾矛盾。因此有
\[
q\in\mathcal N_{\lambda_*},\quad q\ne0,1
\quad\Longrightarrow\quad
\min_{\Phi(q)=q}\delta=d_\omega(q)>0. \tag{3}
\]

这精确限制了旧 §5.4 中保锚核对的一种操作化解释。如果原稿的核对是对给定历史做数学相容性判定，则其保锚结论依自身假设。将核对实现为产生新指针结果、随后在同一系统再做精确测量，就落入 (3)。

旧 §1.4 的静态接口可直接对照。对于模不变的阿贝尔账本 \(\mathcal A\)，模群在 \(\mathcal A\) 上逐点恒等。保 \(\omega\) 条件期望 \(E:\mathcal M\to\mathcal A\) 因模协变满足 \(E\sigma^\omega_t=E\)。对每个 \(x\in\mathcal N\)，其有界轨道 \(\sigma^\omega_{-\lambda}(x)\) 有趋向无穷参数的超弱聚点，递减性和各窗超弱闭性使聚点属于标量尾。正规性给出 \(E(x)=\omega(x)1\)。所以
\[
\mathcal A\cap\mathcal N_\lambda=E(\mathcal N_\lambda)=\mathbb C1.
\]
在这些同时固定的假设下，旧稿该处的严格包含退化为等式。以下协议从窗口实际取得记录，允许由 (3) 定价的态改变。窗口中的 \(q\) 与装置中的输出指针分别指定。

本段的源版本为本地《界限论_完整稿.md》§1.2–1.4、§5.4，SHA-256 `64ba96ab2dcf213e56bbfb030ddafc7945b56f7e66c58fa11859765dd37372b2`。仅登记来源指纹与数学设定。

## 4. 在原 \(U(1)\) 热浴中取得这个事实

采用 [#162 §1.1–1.2、§9](u1-two-window-finite-memory-20261202.md) 的零荷 \(U(1)\) 热态 \(\omega=\varphi_\beta\)、\(\beta=2\pi\) 和同一个涂抹函数
\[
f(x)=
\begin{cases}\exp[-1/(1-4x^2)],& |x|<1/2,\\0,& |x|\ge1/2.\end{cases}
\]
在该态的全局 GNS 中，令 \(\mathcal M\) 为所有有界区间代数生成的 von Neumann 代数，记 \(B_a\) 为右半线 \((a,\infty)\) 上有界区间代数生成的 von Neumann 代数。指数映射 \(x\mapsto\exp(2\pi x/\beta)\) 将几何热表示的 \(\mathcal M,B_a\) 识别为真空半线代数 \(\mathcal A(0,\infty),\mathcal A(\exp(2\pi a/\beta),\infty)\)。\(\mathcal M\) 为 Type III₁ 因子，锚态正规且忠实。物理平移 \(\alpha_s\) 将支撑右移 \(s\)；在 \(\sigma_t^\omega=\operatorname{Ad}\Delta^{it}\) 约定下 \(\sigma_t^\omega=\alpha_{-\beta t}\)。几何同构和热态公式见 [Camassa–Longo–Tanimoto–Weiner I，§2.8](https://arxiv.org/pdf/1101.2865#page=10) 和 [II，§4.1 及定理 4.3](https://arxiv.org/html/1109.2064v3#S4.SS1)；模群符号见 [Borchers–Yngvason，式 (2.6)](https://arxiv.org/pdf/math-ph/9805013#page=4)。

固定 \(a=-1-2\pi,\ \mathcal N=B_a,\ \lambda_*=1\)，于是 \(\mathcal N_\lambda=B_{a+\beta\lambda}\)，\(\mathcal N_1=B_{-1}\)。右半线严格递减。两切点间任一有界局域非交换代数包含于前一窗，并与后一窗对易；若两窗相等，该局域代数将是交换的。尾元素与每个有界局域代数对易，故落于因子中心 \(\mathbb C1\)。这实现了 (3) 的窗口假设。冻结单个事实为
\[
I=(-1,1),\qquad Q_f=J(f),\qquad
q=\mathbf 1_{(0,\infty)}(Q_f)\in\mathcal A_\beta(I)\subset B_{-1}.
\]
\(Q_f\) 的谱投影局域，因为生成它的一参数 Weyl 幺正群局域。其参考态下的谱律是中心高斯且方差严格正，故 \(\omega(q)=1/2\)。

### 局域控制与严格代价的见证

给指针量子位初态 \(|0\rangle\)，用积分生成元 \(G=(\pi/2)q\otimes X\)，再读指针计算基。由于 \(e^{-iG}=r\otimes1-iq\otimes X\)，得到两支 \(x\mapsto rxr,\ x\mapsto qxq\)。操作仅作用于 \(I\) 和指针，积分算子范数为 \(\pi/2\)。用同法直接接续复核，另一个新指针必然给出同一结果。在比较首读和复核期间可各留一位；持久保留原事实只需其中一位。两次非选择态合成仍为 \(D_q\)，所以同时达到正的最小扰动 (2)。此理想控制假定可用有界局域谱投影耦合。两次控制的范数之和为 \(\pi\)。

可用同一区间一个 Weyl 查询见证严格正值。取 \(g=f'\)，令 \(\kappa=\sigma(f,g)=\int f g'=-\int(f')^2\ne0\)，并记 \(v_h=\omega(J(h)^2)\) 和标准正态分布函数 \(\mathsf N\)。由热态协方差的 Fourier 公式，实部交叉协方差为零，因为 \(\widehat{g}(p)=-ip\,\widehat{f}(p)\)。于是对所有 \(t\in\mathbb R\)，
\[
\omega(W(g/2)e^{itQ_f}W(g/2))
=\omega(W(tf+g))=e^{-v_g/2}e^{-t^2v_f/2}.
\]
第一步由 Weyl 相位精确相消。由有限复测度的特征函数唯一性，这个夹乘泛函在 \(Q_f\) 的谱代数上等于 \(e^{-v_g/2}\) 乘中心高斯律。另一方面 \(W(g)Q_fW(g)^*=Q_f+\kappa\)，故对 \(Q_f\) 的符号函数交换恰对应夹乘中的两次相反半移。对其差取热态期望即得到夹在 \(-|\kappa|/2\) 与 \(+|\kappa|/2\) 间的高斯质量，符号取决于 \(\kappa\)。由 (2)，
\[
d_\omega(q)\ \ge\ |\omega([q,W(g)])|
= e^{-v_g/2}\left[2\mathsf N\left(\frac{|\kappa|}{2\sqrt{v_f}}\right)-1\right]>0. \tag{4}
\]
两端的统计测试可用自伴收缩 \(\operatorname{Re}(u W(g))\) 见证，因为 \(F(u W(g))=[q,W(g)]\) 且该期望为实。故这个严格损失在局域统计中已经可见。

同一查询也给出一次实际的退窗损失。记 \(c_W=\omega([q,W(g)])\in\mathbb R\setminus\{0\}\)，用局域有界 Weyl 发生元 \(H_g=(W(g)-W(g)^*)/(2i)\) 制备两个允许输入 \(\omega_{\pm s}(x)=\omega(e^{\mp isH_g}xe^{\pm isH_g})\)。两次制备均从同一个初始热态起步，控制积分范数至多 \(|s|\)。因 \(I\) 与 \(\mathcal N_2=B_{2\pi-1}\) 局域对易，两个输入在 \(\mathcal N_2\) 上的全部读数相同。令 \(b(t)=\omega_t(q)\)，则 \(b'(0)=i\omega([q,H_g])=c_W\)，且 \(\|b''\|_\infty\le4\)。当 \(0<|s|\le|c_W|/4\) 时，Taylor 估计给出 \(|b(s)-b(-s)|\ge |c_W s|\)。用深窗的限制态预测首次 \(q\) 的 \(0/1\) 输出，任何单值预测器相对各真实输入态的 Bayes 平方风险都有至少 \(|c_W s|^2/4\) 的两态最坏超额风险。这个比较固定了原事实、制备预算和平方评分。

### 同一事实在有限 Weyl 权限下的精确下界

令 \(\mathcal C(I)\) 为由 \(I\) 内 Weyl 算子生成的含幺 \(C^*\) 代数。对每个 \(A\in\mathcal C(I)\)，
\[
\lim_{s\to0}\|W(sg)AW(sg)^*-A\|=0.
\]
这先对 Weyl 生成元由共轭只乘连续相位得到，再延伸到有限线性组合和范数闭包。另一方面 \(Q_f\) 的谱为全实线，任意非零 \(s\) 都令符号投影移动一个非零阈值，故
\(\|W(sg)qW(sg)^*-q\|=1\)。
由三角不等式，令 \(s\to0\) 得 \(1\le 2\|q-A\|\)。取 \(A=1/2\) 达到界，从而
\[
\boxed{\operatorname{dist}(q,\mathcal C(I))=1/2.} \tag{5}
\]
同一证明也适用于原 Weyl 网的全线准局域 \(C^*\)-代数。有限辅助位和有限轮操作若每个场控制块均属这个 \(C^*\)-代数，则取指针矩阵元、有限乘积及分支求和仍使最终首读效果 \(E\) 属于该代数。由 (5)，对任意此类首读，\(\sup_{\rho\ {\rm normal}}|\rho(E)-\rho(q)|=\|E-q\|\ge1/2\)。这给出同一 \(q\)、同一浴和同一首读评分下，添加理想局域谱控制前后的严格分界。对给定参考态或受限输入态族的弱近似属于不同量词。

## 5. 证据与未结范围

- 解析证明覆盖任意 von Neumann 代数上的正规二值 sharp 仪器、同系统同投影复核，以及所给 \(U(1)\) 热模型中的一次真实指针读出和复核。执行模型给定初始化、局域控制及时序。另独立核对了正态见证、Weyl 范数阻隔和量子位等号例。
- 原稿的静态模接口与这次操作化接口的关系见 §3。本稿沿用 [#162](https://github.com/paynebrian713-stack/BRK/pull/162) 的浴、锚态与涂抹函数，固定的新消费者是同一历史事件的再次读取。原未来评分及先前滚动稿的义务各自保留，[#353](https://github.com/paynebrian713-stack/BRK/pull/353)、[#362](https://github.com/paynebrian713-stack/BRK/pull/362) 仍有各自的证明范围。
- 跨物理窗口继续携带事实的统一成本、受约束的近似首读与后续评分、完整的两流共同正则性以及原 §5.4 命题 4 的独立来源核查仍开放。下一可判定问题是在指定后来窗口与验证者的前提下，计算该固定 \(q\) 可否从源系统转移到实际可读的记录，同时保住所需的观测统计及前缀成本。
- 此稿为内部解析成果。BRK 的 BL-01 实时契约与前沿接口在本轮返回会话终止；当前没有本命题的形式验收或独立同行复核。相邻数学文献已对照，原创性仍待专项核查。
