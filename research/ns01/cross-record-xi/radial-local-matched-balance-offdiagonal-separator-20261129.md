# Ξ v0.15：局部匹配熵、source–receiver carrier matrix 与有限历史非对角分离

日期：2026-11-29（Asia/Shanghai）。  
任务：NS-01 / XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）。  
父义务：XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01。  
基准：BRK main f77d7141fe80989ad218d46a2498fce70798a980。  
证据等级：公开径向工件逐式恢复 + 手工解析证明 + 对 NS-155C 真实解构造的有界强化；未 Lean、未独立同行复核、未 core/BRK binding，不结清 NS、Gate P、Ξ 或 BRK 根义务。

本轮只处理 v0.14 拆出的第一层桥，不尝试 AH Gaussian first-hit。得到三个精确结果：

1. 对 NS-154 的匹配凸熵，任意光滑移动 cutoff 都有一个精确局部余额；局部接收功、局部临界耗散和全部 transport/diffusion cutoff leakage 位于同一载体。
2. 对实际高源按出生区分配、对接收者按空间分区后，global matched work 精确成为 source–receiver 矩阵的总和。局部到达与 global 正功之间真正缺的是矩阵的 incidence/diagonal coercivity，不是再找一个全局范数。
3. NS-155C 的真实无外力纯旋流正规解可强化为有限历史非对角分离：同一 actual high-source label 在源球 \(A\) 有局部涡量到达，而它的正 matched work 全部在远处接收球 \(B\) 发生；\(A,B\) 可远于任意固定 aperture 的事件尺度抛物球。该构造初始高阈值不空，因此不否定 initial-empty first-singular bridge，却严格停止从“local arrival + global positive work”直接推出共同载体。

据此，XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01 尚未关闭，但其剩余义务收缩为 initial-empty source–work incidence 与 carrier leakage/nonlocality 两项。压力不出现在径向匹配熵余额中，必须保留给下一层 full-velocity AH first-hit 桥，不能在本层用“leakage”一词提前视为已付。

## 1. 来源、对象与作用域

直接使用：

- [Ξ v0.14 first-hit 物理拉回与共同载体拆分](ah-first-hit-physical-pullback-source-only-no-go-20261129.md)，blob 3d4005cbbbd69d4cc61580dc70a448dfa9579087；
- [NS-141 局部 source–receiver 预算](../radial-stretch/NS-141-local-source-receiver-budget-20261128.md)，blob 5ab5dfde8c66e56ce62ac25d051e31630ae9f437；
- [NS-144 实际生成涡量与 Hardy 同源功](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)，blob c65f4fb7e24aad85498216f8c8fa56ab6265b188；
- [NS-148 分离源正功](../radial-stretch/NS-148-separated-source-positive-work-20261129.md)，blob 8d8b54b6c55e9427d0c7301d035fedf15ff46df6；
- [NS-153 阈值 signed compression](../radial-stretch/NS-153-threshold-signed-compression-20261129.md)，blob 247e22f58e6ff9deb60ddd20fbd71dd32121a385；
- [NS-154 匹配阈值与记忆](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob 90405af8e071566bfc9b5a1077b7c1795fb36a34；
- [NS-155 双时钟与全局年龄障碍](../radial-stretch/NS-155-two-clock-memory-20261129.md)，blob 02a988c09bf80a4d7532e609024b84b9f33b3b72。

统一对象为真实三维全空间光滑有限能量轴对称无外力 NS，在紧正规区间 \([a,T]\) 上、固定 \(\nu>0\)，轴正则、充分衰减和高阶 Sobolev 正则使下列链式法则、Hodge 恢复及积分分部合法。记

\[
f=u^\theta,\qquad
\mathcal F=f/r,\qquad
U=u^r/r,\qquad
b=(u^r,u^z),
\]

\[
\mathcal L_5
=
\partial_{rr}+\frac3r\partial_r+\partial_{zz},
\qquad
\operatorname{div}_{r,z}b=-U.
\]

于是

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\mathcal F
=-2U\mathcal F.
\tag{1.1}
\]

取 NS-154 的 matched entropy \(\beta_k\)，即偶凸 \(C^1\) 函数，满足

\[
2x\beta_k'(x)-\beta_k(x)
=
H_k(x):=(x^2-k^2)_+.
\tag{1.2}
\]

在 \(|x|>k\) 上

\[
\beta_k(x)
=
\frac{x^2}{3}+k^2-\frac43 k^{3/2}\sqrt{|x|},
\]

在 \(|x|\le k\) 上为零，且 \(2/3\le\beta_k''\le1\) 于高区。阈值处用光滑凸逼近传递。

## 2. 定理 A：移动 cutoff 下的精确局部匹配熵余额

令 \(q=q(t,r,z)\in[0,1]\) 光滑、轴正则，\(q_r=O(r)\) 于轴，并使所有边界项消失。定义

\[
\mathcal E_{k,q}(t)
=
\int q\,r^2\beta_k(\mathcal F)\,dA,
\tag{2.1}
\]

\[
\mathcal D_{k,q}(t)
=
\int q
\left[
r^2\beta_k''(\mathcal F)|\nabla\mathcal F|^2
+\beta_k(\mathcal F)
\right]dA,
\tag{2.2}
\]

其中 \(dA=dr\,dz\)，并记轴对称三维标量 Laplacian

\[
\Delta_{\rm ax}
=
\partial_{rr}+\frac1r\partial_r+\partial_{zz}.
\tag{2.3}
\]

则有精确恒等式

\[
\boxed{
\begin{aligned}
\frac{d}{dt}\mathcal E_{k,q}
+\nu\mathcal D_{k,q}
={}&
-\int q\,U\,H_k(\mathcal F)\,r^2\,dA\\
&+
\int r^2\beta_k(\mathcal F)
\bigl(
\partial_tq+b\cdot\nabla q+\nu\Delta_{\rm ax}q
\bigr)\,dA.
\end{aligned}}
\tag{2.4}
\]

证明。由 (1.1) 和凸链式法则，

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\beta_k(\mathcal F)
=
-2U\mathcal F\beta_k'(\mathcal F)
-\nu\beta_k''(\mathcal F)|\nabla\mathcal F|^2.
\tag{2.5}
\]

又

\[
\operatorname{div}_{r,z}(r^2b)=r^2U,
\tag{2.6}
\]

以及

\[
\int q r^2\mathcal L_5 h\,dA
=
\int h\bigl(r^2\Delta_{\rm ax}q-q\bigr)\,dA.
\tag{2.7}
\]

把 (2.5) 乘 \(qr^2\)，使用 (2.6)–(2.7)，\(U\)-项正好组合成
\(-qU(2\mathcal F\beta_k'-\beta_k)r^2=-qUH_kr^2\)，即得 (2.4)。证毕。

定义 cutoff leakage

\[
\mathcal C_{k,q}[a,t]
=
\int_a^t\int
r^2\beta_k(\mathcal F)
\bigl(
\partial_sq+b\cdot\nabla q+\nu\Delta_{\rm ax}q
\bigr)\,dA\,ds.
\tag{2.8}
\]

以及任意径向速度分量 \(V\) 对该接收者的局部 work

\[
\mathcal W_{V\to k}^{q}[a,t]
=
-\int_a^t\int q\,V\,H_k(\mathcal F)\,r^2\,dA\,ds.
\tag{2.9}
\]

若 \(U=U_{>\ell}+U_{\rm rest}\)，则

\[
\boxed{
\mathcal W_{>\ell\to k}^{q}
=
\mathcal E_{k,q}(t)-\mathcal E_{k,q}(a)
+\nu\int_a^t\mathcal D_{k,q}
-\mathcal C_{k,q}
-\mathcal W_{{\rm rest}\to k}^{q}.
}
\tag{2.10}
\]

这就是径向层真正的 local carrier identity。它完整保留：

1. receiver entropy 与 matched dissipation；
2. actual high-source label 的局部 signed work；
3. cutoff 的时间、真实输运和黏性泄漏；
4. old/low/other source labels 的局部 work。

它没有压力项，因为 \(\mathcal F\) 方程本身没有压力。full velocity 的压力和移动 anchor flux 只在 v0.14 的 AH Gaussian identity 中出现，属于 XI-COMMON-CARRIER-TO-AH-FIRST-HIT-01。

### 2.1 partition-exact，而非新增 IMS 预算

若一族非负光滑 \(q_\gamma\) 满足

\[
\sum_\gamma q_\gamma=1,
\tag{2.11}
\]

则

\[
\sum_\gamma\mathcal E_{k,q_\gamma}=\mathcal E_k,
\qquad
\sum_\gamma\mathcal D_{k,q_\gamma}=\mathcal D_k,
\qquad
\sum_\gamma\mathcal W_{V\to k}^{q_\gamma}
=\mathcal W_{V\to k},
\tag{2.12}
\]

\[
\boxed{\sum_\gamma\mathcal C_{k,q_\gamma}=0.}
\tag{2.13}
\]

因此 receiver localization 本身不创造或重复一份全局耗散。与 NS-141 的 \(\beta(q\mathcal F)\) 或 \(D_c(q\mathcal F)\) 不同，这里是用 \(q\) 线性测试已经固定的 matched entropy；它不包含 IMS cutoff square，但也不把 source birth 自动局部化。

## 3. 定理 B：actual source–receiver carrier matrix

令 \(p_\alpha=p_\alpha(t,r,z)\ge0\) 为有限 source partition：空间上光滑到足以使源合法，时间上允许有界可测的出生区间指示（或由光滑时间 cutoff 逼近），并满足

\[
\sum_\alpha p_\alpha=1.
\tag{3.1}
\]

对固定 \(\ell\ge k\)，定义 actual birth labels

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\Omega_\alpha
=
\partial_z\!\left(p_\alpha H_\ell(\mathcal F)\right),
\qquad
\Omega_\alpha(a)=0,
\tag{3.2}
\]

并令 \(U_\alpha=\mathcal H(r\Omega_\alpha)\) 为同一衰减 Hodge 分支的径向恢复。线性唯一性给

这里分配的是 source density \(H_\ell\)，不是把 \(\partial_zH_\ell\) 点态截断；恒等式
\(\partial_z(p_\alpha H_\ell)=p_\alpha\partial_zH_\ell+(\partial_zp_\alpha)H_\ell\)
中的 cutoff commutator 完整保留。

\[
\Omega_{>\ell}=\sum_\alpha\Omega_\alpha,
\qquad
U_{>\ell}=\sum_\alpha U_\alpha.
\tag{3.3}
\]

对 receiver partition \(q_\gamma\) 定义

\[
\mathcal W_{\alpha\gamma}
=
-\int_a^t\int
q_\gamma U_\alpha H_k(\mathcal F)r^2\,dA\,ds.
\tag{3.4}
\]

于是

\[
\boxed{
\mathcal W_{>\ell\to k}
=
\sum_{\alpha,\gamma}\mathcal W_{\alpha\gamma}.
}
\tag{3.5}
\]

对任意 terminal observation partition \(q_\delta(t,\cdot)\)，还可定义同一 label 的局部到达

\[
\mathcal A_{\alpha\delta}(t)
=
\int q_\delta(t,r,z)|\Omega_\alpha(t,r,z)|\,dA.
\tag{3.6}
\]

式 (3.5) 是 global positive work 的精确 source–receiver matrix；式 (3.6) 是 terminal arrival matrix。二者共享 source row \(\alpha\)，但没有代数恒等式强迫 work column \(\gamma\) 与 arrival column \(\delta\) 相同。

所以一个真正的 common-carrier theorem 至少必须证明：对 first-singular 抽取中由 arrival 选出的 source row \(\alpha_j\) 和 terminal cell \(\delta_j\)，存在与 \(\delta_j\) 同一个统一抛物邻域内的 receiver column \(\gamma_j\)，使

\[
\mathcal W_{\alpha_j\gamma_j}
\ge
c\,\mathcal D_j
\tag{3.7}
\]

或占相应事件 demand 的统一正比例，并同时支付 (2.8) 与其他 rows/columns。global lower bound

\[
\sum_{\alpha,\gamma}\mathcal W_{\alpha\gamma}>0
\tag{3.8}
\]

和某个

\[
\mathcal A_{\alpha\delta}>0
\tag{3.9}
\]

本身不推出 (3.7)。

这把“共同载体”从模糊的空间局部化改写成一个有方向的 incidence 问题：arrival 选择 row/terminal cell，positive work 必须回到同一 row 的近对角 column；Hodge 的非局域性允许真正的 off-diagonal entries。

## 4. 定理 C：真实 NS 的有限历史 off-diagonal separator

### 4.1 精确陈述

固定 \(\nu>0\) 和任意 carrier aperture \(C_0<\infty\)。存在一条真实三维全空间无外力光滑轴对称 NS 的有限正规历史、两个互不相交轴心球 \(A,B\)、时间

\[
0<b<c<T,
\tag{4.1}
\]

以及固定阈值

\[
\ell=4k>0,
\tag{4.2}
\]

使：

1. actual high-source density \(H_\ell(\mathcal F)\) 在出生区间 \(J=[0,b]\) 只位于 \(A\)；
2. matched receiver \(H_k(\mathcal F)\) 在观察区间 \(O=[c,T]\) 只位于 \(B\)，并在 \(B\) 的一个子球严格为正；
3. 由 \(J\) 中 actual source \(\partial_zH_\ell\) 产生的同一 label \(\Omega_A\) 在整个短历史终端 \(t=T\) 仍有局部到达：
   \[
   \int_A|\Omega_A(T)|\,dA>0;
   \tag{4.3}
   \]
4. 同一 label 的 matched work 全部是 off-diagonal 且严格为正：
   \[
   \mathcal W_{AB}
   =
   -\int_c^T\int_B U_AH_k(\mathcal F)r^2\,dA\,dt
   >0,
   \tag{4.4}
   \]
   而 \(A\)-receiver diagonal entry 在 \(O\) 上为零，因为 \(H_k=0\) 于 \(A\)；
5. 可安排
   \[
   \operatorname{dist}(A,B)
   >
   4C_0\sqrt{\nu T}.
   \tag{4.5}
   \]
   因而任何时间跨度不超过该实际 birth-to-work 历史 \(T\)、空间半径不超过 \(C_0\sqrt{\nu T}\) 的标准抛物 carrier 都不能同时包含 arrival 球 \(A\) 与 work receiver 球 \(B\)。

经标准 NS 自然缩放，(4.5) 的无量纲分离比和 (4.4) 的临界 work 不变，而 (4.3) 的 \(\Omega\)-截面 \(L^1(dA)\) 按 \(\lambda\) 放大。因此还可让 (4.3) 超过任意预先给定的正 arrival level；这仍是一条有限正规历史，不是 first-singular 抽取。

### 4.2 证明

使用 NS-155C §4.1 已构造并恢复到真实 NS 的两个空间块：

- \(A\) 中的高源剖面 \(D_\varepsilon\)，在 \(J\) 上产生 \(H_\ell\)；
- \(B\) 中的接收剖面 \(V\)，在 \(O\) 上保持 \(H_k>0\)；
- \(A,B\) 间的 Hodge kernel 符号使 \(U_A<0\) 于 \(B\)，从而 (4.4) 成立。

严格阈值余量在真实小幅度 NS 恢复后给出：\(J\) 上 \(H_\ell\) 只在 \(A\)，\(O\) 上 \(H_{k/2}\) 只在 \(B\)，且 \(H_k\) 在 \(B\) 的一个子域非零。因此 source partition 可取 \(p_A=1\) 于实际 source support，receiver partition 可取 \(q_B=1\) 于实际 receiver support，(3.4) 的正 work 恰为一个 off-diagonal entry。

源剖面选择使

\[
G_0:=\partial_zH_\ell(\mathcal F(0))
\not\equiv0
\quad\text{于 }A.
\tag{4.6}
\]

由于 \(\Omega_A(0)=0\)、真实漂移光滑且初始子午场为零，固定 \(0<\vartheta<\sigma<1\)，取 \(b=\vartheta T\)、\(c=\sigma T\)。强解传播子的短时强连续性和实际 source 的时间连续性在 \(L^1(A)\) 给

\[
\Omega_A(T)
=
\int_0^{\vartheta T}S_b(T,s)
\partial_zH_\ell(\mathcal F(s))\,ds
=
\vartheta T\,G_0+o_{L^1(A)}(T)
\qquad(T\downarrow0).
\tag{4.7}
\]

缩小 \(T\) 即得终端到达 (4.3)。NS-155C 的 Hodge kernel 在 \(B\times A\) 的严格负号对足够小 \(T\) 保持；接收剖面也由时间连续性保持阈值余量，所以 \(T\) 可进一步缩小而 (4.4) 仍严格为正。于是对给定 \(C_0\)，取 \(T\) 使 \(4C_0\sqrt{\nu T}<\operatorname{dist}(A,B)\)，得到 (4.5)。证毕。

### 4.3 这个 separator 排除什么、没有排除什么

它严格排除：

\[
\boxed{
\text{local arrival of an actual high-source label}
+
\text{global positive matched work}
\not\Rightarrow
\text{same parabolic carrier}.
}
\tag{4.8}
\]

它还说明，Hodge 反馈不是纯抛物局部传播：涡量 label 留在 \(A\) 时，径向速度 \(U_A\) 已可在远处 \(B\) 做正功。

但该构造明确具有

\[
H_\ell(\mathcal F(0))\ne0.
\tag{4.9}
\]

它不是 NS-153／154 §7 的 initial-empty 新阈值事件，不是同父 cofinal first-singular family，也不提供跨事件统一正 work 下界。因此它不否定一个真正使用

\[
\ell_j>\|\mathcal F(a_j)\|_\infty
\tag{4.10}
\]

及首次奇异选择顺序的 incidence theorem。相反，它证明 (4.10) 不能只作为“标签在起点为零”的记账备注；它必须是排除 off-diagonal separator 的承重动力学前件。

## 5. 与 NS-141—155 的准确关系

1. NS-141 已给 \(q\mathcal F\) 型局部二次余额、source density 分配和 cutoff/外源输入。本稿 (2.4) 不替代它；本稿线性测试固定 matched entropy，因而 partition-exact，但不直接给 NS-141 的局部 source self-absorption。
2. NS-144 给定一个平方 source density 后，以生成涡量截面 \(L^1\) 支付同一个局部二次 receiver 的绝对同源功。它不把 amplitude-threshold arrival row 与 matched receiver column 自动配对。
3. NS-148 已显示真正空间分离 source 可产生正局部 work；NS-155C 进一步保留 actual amplitude threshold \(H_\ell\)、matched receiver \(H_k\) 和真实双时钟。本稿只抽取其中对 common-carrier 消费者最直接的 off-diagonal 结论。
4. NS-153／154 的条件 first-singular 事件同时拥有 initial-empty arrival 与 global positive work，但只给矩阵总和 (3.5)，尚未给 arrival 所选 row 的近对角份额。
5. NS-155 排除 global dissipation age 作为共同载体；本稿再排除“只把 global work 切成空间块就自然命中 arrival 块”。

## 6. 债务更新与唯一下一步

本轮 scoped 支付：

\[
\textbf{XI-RADIAL-LOCAL-MATCHED-BALANCE-01}.
\]

支付内容仅为 (2.4)–(2.13)：matched receiver、local work、matched dissipation 与径向 cutoff leakage 的 exact identity 和 partition conservativity。

父义务仍开放：

\[
\textbf{XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01}.
\]

它现在拆成两个实际剩余项：

### 6.1 XI-INITIAL-EMPTY-SOURCE-WORK-INCIDENCE-01

在 NS-153／154 §7 的同父 first-singular 抽取上，使用 initial-empty 阈值、选择顺序和 actual source propagation，证明 arrival 选出的 source row \(\alpha_j\) 在同一终端抛物邻域内有统一正比例的 matched work：

\[
\sum_{\gamma\sim\delta_j}
\mathcal W_{\alpha_j\gamma}
\ge
c\,P_{c,j}
\quad\text{或相应事件 demand},
\tag{6.1}
\]

其中 \(c>0\) 与 \(j\) 无关。必须明确排除定理 C 的远距 off-diagonal source–receiver 布局；global work 总和不能代替 (6.1)。

### 6.2 XI-RADIAL-CARRIER-LEAKAGE-PAYMENT-01

对 (6.1) 选出的移动 cutoff，独立支付：

\[
\mathcal C_{k_j,q_j},
\qquad
\mathcal W_{{\rm rest}\to k_j}^{q_j},
\qquad
\sum_{\gamma\not\sim\delta_j}
\mathcal W_{\alpha_j\gamma},
\tag{6.2}
\]

并证明同父窗口之间具有明确不交或统一有限重叠。NS-141／144／145 的 cutoff、同源及远尾估计可以作为输入，但其固定球、固定阈值和局部临界前件不能自动升级为该 cofinal family 的统一支付。

只有 6.1 与 6.2 同时完成，XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01 才关闭。随后才进入 XI-COMMON-CARRIER-TO-AH-FIRST-HIT-01，并在那里支付 full velocity、pressure、Gaussian transport 与 moving-anchor flux。

下一有界动作只查 6.1：initial-empty 是否给出任何真正的 source-row/receiver-column 近对角强制性。若只能再次得到 global work、global age、总矩阵正值或不同中心的分别下界，应停止，不记作共同载体推进。

## 7. BRK 与证据边界

本轮刷新在线研究 NS_INTERACTION_DEV_V01：

- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五债未单独认证；
- real dynamics、infinite history、cross-object binding 与 mathematical bound mapping 未建立。

定理 A–B 是局部链式法则、加权积分分部和线性 source partition；定理 C 复用 NS-155C 的真实解恢复并增加短时 Duhamel arrival 与抛物几何分离。当前风险是复杂真实构造和 first-singular incidence，而不是一个有限代数内核，因此不新建 Lean 任务。Git 合并不产生 BRK settlement。

## 8. 结论

\[
\boxed{
\begin{array}{c}
\text{matched radial entropy admits an exact moving-cutoff balance},\\
\text{and receiver partitions preserve the global budget exactly},\\
\text{but actual source labels and terminal arrivals form a separate index},\\
\text{so global work is a source--receiver matrix sum, not a diagonal payment},\\
\text{for each prescribed finite aperture, a true finite NS history}\\
\text{has arrival in }A\text{ and positive work in parabolically distant }B,\\
\text{hence local arrival + global work does not imply a common carrier},\\
\text{while the separator leaves initial-empty first-singular incidence open},\\
\text{and pressure remains a later full-velocity first-hit debt}.
\end{array}}
\]

这一步支付了 local matched balance，否定了不使用 initial-empty 动力学的共同载体捷径，并把下一条真正 PDE 命题固定成 source-row/receiver-column incidence。它没有关闭 Ξ 墙，也没有把有限正规分离构造升级为奇异历史。
