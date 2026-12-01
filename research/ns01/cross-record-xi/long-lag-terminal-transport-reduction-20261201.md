# 长滞后有符号输运：同父扣除后的能量界与接收终点薄层

2026-12-01 推导、2026-12-02 复核整合（Asia/Shanghai），NS-01。解析基准 main：1ade9814bdfdb4e48696317b9708bd47e4897e67；整合基准：11947e0fd150c0b0fdf8e9491afd8fef869406a6。接续 [v0.54 (54.4)–(54.5)](xi-v054-long-lag-signed-endpoints-transport-20261201.md)及[接收者阈值与通量审查](receiver-balance-threshold-flux-audit-20261201.md)。本稿为主轨补充，不另占并发 Ξ 版本。

整合前已读取并保留并发 [v0.55 径向外区预算](xi-v055-radial-exterior-swirl-budget-20261201.md)，以及 PR #153、#155 的工作区恢复与界限论修订；PR #156 的独立 SDK 重建冻结也保持。本稿的时间输运裁剪不替代径向裁剪；物理半径收缩也不被改写成固定峰值单位半径已付。

本轮证明两个有限结果。第一，在一次当前涡量扣除后，输运场的物理平方范数只需支付此前与当前选择状态不同的源，并保留应有的初始涡量；估计不乘区间数量。第二，原输运中离接收终点至少任意固定时间距离的部分，在全部正规终点上绝对一致有界。因此未付的累计输运可精确缩到任意固定的接收终点薄层。该薄层可以包含很早出生的源，不等于新生源短滞后，也尚未得到其原 Pc 小份额。

证据为手工解析、独立写出的精确恒等式及有限有理数诊断；不构成独立同行评审、原创性确认、完整 Lean 认证或 NS 模拟。[核算源码](terminal-transport-20261201/exact-transport-checks.py)、[结果](terminal-transport-20261201/exact-transport-checks.json)、[来源绑定](terminal-transport-20261201/evidence-binding.json)与[自审说明](terminal-transport-20261201/review-verification.json)分别保存。

## 1. 保留原对象及有符号消费者

沿用 v0.49–54 的黏性一、三维全空间、无外力、有限能量、严格轴对称强父解，以及原轴正则、高阶 Sobolev、合法积分衰减。先在正规前缀 \(a\le T<T_*\) 上推导。物理测度 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)，以下范数采用该测度。
\[
 F=u^\theta/r,\quad \Omega_b=\omega_b^\theta/r,\quad
 L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\qquad
 (\partial_s+b\cdot\nabla-L_5)\Omega_b=\partial_zF^2.
\]
固定 \(0<k\le\ell\)、原整数 \(J\)、长短滞后参数 \(K,\gamma\) 及原时钟裁剪；终端为 \(\phi_t=w(t)H_k(t)\)，\(0\le w\le1\)，允许原全空间 \(w=1\)。不增加径向支撑条件。

原物理量为 \(E_0=\|u(0)\|_2^2/2\)、\(D(a,T)=\int_a^T\|\nabla u(s)\|_2^2ds\le E_0\)。原临界量为 \(D_c(t)=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz\)、\(P_c(a,T)=\int_a^T D_c(t)dt\)，不能与物理 \(D\) 互换。下文输运估计对所有上述 \(w\) 有效，最后的原全空间验收式取 \(w=1\)。

对固定终端 \(t\)，\(S(t)\) 是 v0.54 原长滞后出生区间的并集，\(\chi_t(s)=\mathbf1_{S(t)}(s)\)。它仅依赖出生时间；各区间位于不交峰值档，共同端点先抵消。不对带出生空间权的查询宣称以下时间门恒等式成立。

令 \(\Omega_{\chi,t}\) 在 \(a\) 零初值、同一实际 \(b\) 下满足
\[
 (\partial_s+b\cdot\nabla-L_5)\Omega_{\chi,t}
 =\chi_t(s)\partial_zF(s)^2.
\]
v0.54 的原合成输运场为
\[
 Y_t(v)=r[\Omega_{\chi,t}(v)-\chi_t(v)\Omega_b(v)]e_\theta.
\tag{T.1}
\]
本文选允许的参考速度 \(c_t(v)=0\)，只选择分解方式，不改变父漂移。于是
\[
 V_t^0(v)=-e^{(t-v)\Delta_3}\mathbb P(\phi_t e_r),\qquad
 \mathcal R_0(a,T)=\int_a^T\!\int_a^t
 \langle b(v)\times Y_t(v),V_t^0(v)\rangle_3\,dv\,dt.
\tag{T.2}
\]
完整来源仍有 \(W_{\rm long}^w=\mathcal H_0+\mathcal R_0+O(1)\)，固定低源在并集上只支付一次。全空间 \(\mathcal H_0\) 的有效接收因子未被本稿删除。

## 2. 冻结当前选择值后的同父能量界

固定 \(t,v\)，置 \(q=\chi_t(v)\)，在整个回溯区间 \([a,v]\) 将这个数保持不变。定义
\[
 Z_{t,v}(s)=\Omega_{\chi,t}(s)-q\Omega_b(s),\qquad a\le s\le v.
\]
这两个分量使用同一实际父漂移、同一全平方源和原初始切片。因此精确有
\[
\begin{split}
 (\partial_s+b\cdot\nabla-L_5)Z_{t,v}
 &=\partial_z[(\chi_t(s)-q)F(s)^2],\\
 Z_{t,v}(a)&=-q\Omega_b(a),\qquad
 rZ_{t,v}(v)e_\theta=Y_t(v).
\end{split}
\tag{T.3}
\]
关键是冻结 \(q\)，而不是将它在 \(s\) 上改回 \(\chi_t(s)\)。

独立核对 [NS-152 §2](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 的物理测度分部积分：对轴正则标量 \(Z\)，
\[
 \int ZL_5Z\,d\bar x
 =-\|\nabla Z\|_2^2-\int_{\mathbb R}|Z(0,z)|^2\,dz,
 \qquad \int Zb\cdot\nabla Z\,d\bar x=0.
\]
用 (T.3) 测试 \(Z\)，对轴向源分部积分并作 Young，得到
\[
\begin{split}
 \|Z_{t,v}(v)\|_2^2
 &+\int_a^v\|\nabla Z_{t,v}(s)\|_2^2\,ds
 +2\int_a^v\!\int|Z_{t,v}(s,0,z)|^2\,dz\,ds\\
 &\le q^2\|\Omega_b(a)\|_2^2
 +\int_a^v(\chi_t(s)-q)^2\|F(s)\|_4^4\,ds
 =:\mathcal E(t,v).
\end{split}
\tag{T.4}
\]
系数一来自先在半能量式中各用一半梯度与一半源平方，再乘二；轴迹项非负，不能反号。时间门在空间中为常数，故源没有额外空间导数。对可测时间门先作有界时间近似，按同一正规漂移下的能量稳定性传到原区间；无需假定门的导数受控。

对于原二值门，(T.4) 的右侧精确分为
\[
 \mathcal E(t,v)=
 \begin{cases}
 \displaystyle\int_{S(t)\cap[a,v]}\|F(s)\|_4^4\,ds,&v\notin S(t),\\[2mm]
 \displaystyle\|\Omega_b(a)\|_2^2+
 \int_{[a,v]\setminus S(t)}\|F(s)\|_4^4\,ds,&v\in S(t).
 \end{cases}
\tag{T.5}
\]
这保留了原当前涡量的一次扣除：在选中区间内部，已选源精确消去，剩余初始项及此前未选源；区间外则只保留已选源。没有逐端点估计后再乘区间数量，也没有把每个标签赋予完整 NS 速度能量。

若直接令 \(\widetilde Z_t(s)=\Omega_{\chi,t}(s)-\chi_t(s)\Omega_b(s)\)，它在端点还满足测度方程
\[
 d\widetilde Z_t+(b\cdot\nabla-L_5)\widetilde Z_t\,ds
 =-\Omega_b\,d\chi_t.
\tag{T.6}
\]
进入区间的跳跃为 \(-\Omega_b\)，离开为 \(+\Omega_b\)，初始迹为 \(-\chi_t(a)\Omega_b(a)\)。若把门在 \(a\) 前延拓为零，入口也按相同规则处理。不能漏掉这些项后将 \(\widetilde Z_t\) 当成无源齐次解。冻结终点值的 (T.3) 避开了这种错误，且明确保留初值。

## 3. 原热参考的径向加权估计

设 \(K_d\) 是三维 \(e^{d\Delta_3}\mathbb P\) 的矩阵卷积核。可由高斯核 \(G_s\) 直接写成
\[
 (K_d)_{ij}=\delta_{ij}G_d+\int_d^\infty\partial_i\partial_jG_s\,ds,
 \qquad |K_d(x)|\le C(|x|^2+d)^{-3/2},\quad
 |\nabla K_d(x)|\le C(|x|^2+d)^{-2}.
\tag{T.7}
\]
Fourier 乘子为 \(e^{-d|\xi|^2}(I-\xi\otimes\xi/|\xi|^2)\)，核公式的加号与投影减号一致。定向外部对照为 [KNSS §3，(3.7)、(3.9)–(3.10)](https://arxiv.org/html/0709.3599v1)。这里是自由热参考核，不是原 NS 漂移的新增 Gaussian 空间估计。

核缩放与径向积分给
\[
 \|K_d\|_2\le Cd^{-3/4},\qquad
 \||x_\perp|K_d\|_2\le Cd^{-1/4},\qquad
 \|\nabla K_d\|_{3/2}\le Cd^{-1}.
\]
例如两个平方积分约化为
\(\int_0^\infty x^2(1+x^2)^{-3}dx=\pi/16\)、
\(\int_0^\infty x^4(1+x^2)^{-3}dx=3\pi/16\)。归一化 \(d\bar x\) 仅改变通用常数。

由 \(r_x\le r_y+|x_\perp-y_\perp|\) 和 Minkowski，而不把径向权与 Leray 投影交换，得到
\[
 \boxed{\quad
 \|rV_t^0(v)\|_2\le C\left[
    (t-v)^{-3/4}N_\phi(t)+(t-v)^{-1/4}\|\phi_t\|_1\right],
 \quad N_\phi(t)=\int r\phi_t\,d\bar x.
 \quad}
\tag{T.8}
\]
第二项不能删除：它支付核相对位移的径向权。原接收密度仍在全空间，没有漏掉一个 \(r\)。终端 \(\phi_t e_r\) 不要求在轴上光滑；\(L^1\) 和径向一阶矩已足够使用这些核界，轴上向量值可在零测集任取。没有额外假定阈值接收向量是轴正则光滑场。

## 4. 无附加假设的输运上界与固定时间距离支付

结合 (T.1)、(T.4)、(T.8) 和实际 \(\|b(v)\|_\infty\)，在每个正规前缀有
\[
\begin{split}
 |\mathcal R_0(a,T)|\le C\int_a^T\!\int_a^t
 \|b(v)\|_\infty\sqrt{\mathcal E(t,v)}
 \left[(t-v)^{-3/4}N_\phi(t)
       +(t-v)^{-1/4}\|\phi_t\|_1\right]dv\,dt.
\end{split}
\tag{T.9}
\]
这是对原扣除后合成场的充分上界；取范数仍会丢失进一步符号信息，不宣称它与有符号消费者等价。\(\mathcal E\) 由实际 \(F^4\) 构成，本稿没有证明它由原 \(P_c\) 小份额支付。

现固定有限 \(T_*\)，取任意 \(0<\rho<T_*-a=:\tau_*\)，定义
\[
 q_\rho=T_*-\rho,\quad
 B_\rho=\sup_{a\le s\le q_\rho}\|b(s)\|_\infty,\quad
 A_\rho=\int_a^{q_\rho}\|F(s)\|_4^4\,ds,\quad
 Z_\rho=(\|\Omega_b(a)\|_2^2+A_\rho)^{1/2}.
\]
这些量在同一个固定正规前缀有限。对于 \(t-v\ge\rho\)，必有 \(v\le q_\rho\)，且 \(0\le\chi_t\le1\) 给 \(\mathcal E(t,v)\le Z_\rho^2\)，对所有终端与区间数量一致。

原物理能量、角向几何梯度及 Cauchy–Schwarz 给
\[
 \mathcal M_0:=\int_a^{T_*}\|\phi_t\|_1dt\le D(a,T_*),\qquad
 \mathcal M_1:=\int_a^{T_*}N_\phi(t)dt
 \le\sqrt{2E_0\tau_*D(a,T_*)}.
\tag{T.10}
\]
时间幂 \(3/4,1/4\) 都可积，故 (T.9) 在远离接收终点的部分给
\[
\begin{split}
 \sup_{T<T_*}|\mathcal R_{0,\ge\rho}(a,T)|
 &\le C B_\rho Z_\rho
 \left[4\tau_*^{1/4}\mathcal M_1
       +\tfrac43\tau_*^{3/4}\mathcal M_0\right]<\infty.
\end{split}
\tag{T.11}
\]
这里 \(\mathcal R_{0,\ge\rho}\) 是 (T.2) 仅保留 \(t-v\ge\rho\) 的真实有符号部分。该上界没有重跑父解、没有换终端、没有改实际标签或源出生范围。

还可对其中被扣掉的一份实际当前涡量独立核对更直接的物理支付。由于 \(V_t^0\) 无散，
\[
 \langle b\times\omega_b,V_t^0\rangle_3
 =\int b\otimes b:\nabla V_t^0\,d\bar x.
\]
用 Sobolev \(\|b\|_6^2\le C\|\nabla u\|_2^2\)、(T.7) 的梯度核及 (T.10)，得
\[
 \left|\int_a^T\!\int_{a}^{t}
 \mathbf1_{t-v\ge\rho}\chi_t(v)
 \langle b(v)\times\omega_b(v),V_t^0(v)\rangle_3dvdt\right|
 \le C\rho^{-1}D(a,T_*)^2.
\tag{T.12}
\]
在原 \(\mathcal R_0\) 中该项的符号是减号；它在这里取绝对值仅为固定距离有限支付，不是在临界薄层中丢掉扣除后声称小性。

## 5. 精确交回接收终点薄层

定义 \(\mathcal R_{0,<\rho}\) 为原 (T.2) 在 \(0<t-v<\rho\) 上的有符号积分。由 (T.11) 以及 v0.54 的同一低源有限修正，
\[
 \boxed{\quad W_{\rm long}^w(a,T)
 =\mathcal H_0(a,T)+\mathcal R_{0,<\rho}(a,T)+O_\rho(1),
 \qquad T<T_* .\quad}
\tag{T.13}
\]
对任意已固定 \(\rho>0\) 成立，加性常数对正规终点统一。若另处已经假设首次不可续而原 \(P_c(a,T)\to\infty\)，则
\(\mathcal R_{0,\ge\rho}/P_c\to0\)。没有在极限中令 \(\rho\) 随峰值缩小。

对 v0.52 的原时间长短切分，短滞后仍只支付一次 \(P_c/48\)。本稿将其余长滞后的验收式精确缩为
\[
 \mathcal H_0(a,T)+\mathcal R_{0,<\rho}(a,T)
 \le P_c(a,T)/48+C_{J,\rho}.
\tag{T.14}
\]
就加性常数而言，这与相同门槛的原长滞后目标等价。原全空间热端点尚未支付，因此不能只保留薄层输运而删去 \(\mathcal H_0\)。若明确采用 v0.54 的固定近轴接收支路，才按其另行预留的小份额预算热端点；这不改写原全空间命题。

这里裁剪的是输运回溯时刻 \(v\) 到接收终点 \(t\) 的距离，不是源出生 \(s\) 到 \(t\) 的距离。\(v\) 很近时，\(Y_t(v)\) 仍可包含此前很早出生的标签。特别在最后一个所选出生区间结束以后，\(\chi_t(v)=0\)，(T.5) 保留全部已选源，不能用“当前没有出生”将其设为零。因此 (T.13) 不重复领取短出生滞后的已付部分。

## 6. 审查边界与下一有限项

- (T.4) 对每个固定 \(t,v\) 成立，保留一次初始项和与当前选择不同的源；再积 \(dt\,dv\) 时，同一源仍可被读取多次，必须保留 (T.9) 的实际总权。没有因为单次能量界而结清联合预算。
- \(A_\rho\) 是固定正规前缀的实际量，允许作为 \(O_\rho(1)\) 常数；它不是独立假设，也不是已付的临界小常数。\(B_\rho,Z_\rho\) 在 \(\rho\downarrow0\) 时未获统一界，故固定距离支付不自动推广到峰值尺度薄层。
- NS 缩放下 \(\|\Omega\|_2^2\) 与 \(\int\|F\|_4^4dt\) 都乘 \(\lambda^3\)，物理 \(D\) 乘 \(\lambda^{-1}\)，原 \(P_c\) 不变。选任意旋流非零的真实有限正规基准并作标准 NS 缩放，即可有物理能量和耗散变小而该源四次量变大；这只阻止把它单独冒充原预算。组合式 (T.9) 及 (T.11) 仍尺度不变，不是原目标的反例或统一能量结论。
- 冻结 \(q\) 的分量不被称为独立非线性 NS 解。时间门不产生空间交换子；若加出生位置权，须另付其空间导数和传播影响，不能直接迁移本式到 \(c_{\rm ax}\) 查询。原轴向读取比较仍按 v0.51/v0.54 的一次预算使用。
- 作为终端权的 \(w_R(t)=\mathbf1_{r<R/m(t)}\) 仍满足本文全部输运估计，但连接回全空间须另付 v0.55 已指名、尚未证明的峰值尺度接收外区费用。对出生位置也作径向裁剪时仍须单独比较，不能把该空间门塞入 (T.3) 的时间门能量式。
- (T.11) 使用固定正规前缀及有限 \(T_*\) 的离线解析信息，不成为出生时已可用的因果交接证书。参考速度取零也不证明其它共同参考速度产生免费小性。

本轮定向文献对照只采用上述 KNSS 的自由 Stokes 核；物理轴迹源能量直接复算 NS-152，原接收矩支付直接复算 NS-154/v0.53。未进行穷尽新颖性检索。BRK 根契约仍是规范化周期光滑瞬时场，未导入完整 NS 历史；五根义务未单独认证，consumers/payments/verified_results 为空。本轮未提交 Lean，不修改旧 NS-127 政策、Gaussian 失败与后续局部接受、静态三类 minimax、原量词及非统一能量边界。

下一有限项保持原固定 \(J\)、全空间 \(H_k\)、同父标签及 (T.1) 的扣除，直接检查 (T.14) 中近接收终点输运与热端点的合计。优先利用 (T.5) 区分“选中时只剩未选过去”与“退出后仍有旧选中源”两种情形，核对真实源四次量在 (T.9) 中的重复读取权；若仍不能支付，就交回具体的晚时输运权，不能仅把 \(A_\rho\) 有限或 \(\rho\downarrow0\) 当成闭合。原首次奇异共同载体与 Hall／Ξ 出口继续开放。
