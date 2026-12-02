# 源与伴随的对偶及短源龄交换项支付

2026-12-02（Asia/Shanghai），NS-01。解析基准：3f6b4396dc0d155a30e274873bebc673cdc8d4d2；整合基准：3f6b4396dc0d155a30e274873bebc673cdc8d4d2。

本稿继续[轴向交换项稿](axial-derivative-commutator-and-log-payment-20261202.md)尚欠的“未付终端导数项＋完整应变项”。真实源方程与伴随方程的标准对偶没有给出免费的小性：使用实际平方场替代已传播来源会产生明确的历史修复量。将交换项正确转到前向来源梯度后，本轮证明其短源龄部分可在原全空间统一支付到 \(P_c/768\)。其余有符号合计仍未闭合。

## 1. 原对象与本轮消费者

保持三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，以及所有正规前缀 \(0<a\le T<T_*<\infty\)。实际子午漂移为 \(b\)，记
\[
 Q=F^2,\quad F=u^\theta/r,\quad G_0=\partial_zQ,\quad U=b^r/r,\quad
 \mathscr D=\partial_v+b\cdot\nabla-L_5,
\quad L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\tag{D.1}
\]
所有物理范数使用 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)，原临界密度为
\[
 D_c(s)=\int\bigl(r^2|\nabla F|^2+F^2/2\bigr)\,dr\,dz,\qquad P_c(a,T)=\int_a^T D_c(s)ds.
\tag{D.2}
\]
原峰值 \(m(v)=\max\{a^{-1/2},\sup_{0\le w\le v}\|u(w)\|_\infty\}\)、\(M_j=2^jm(a)\)、实际峰值档 \(\mathcal I_j\)、固定 \(J\ge1\)、阈值 \(\ell\ge k>0\)、\(\sigma,\rho,\varepsilon,A_{\rm rec},A_{\rm ax}\) 及全部原时间门保持。终端仍为 \(\phi_t=wH_k(t)\)，\(0\le w\le1\)，包括全空间 \(w=1\)。

沿用前稿截点 \(\tau(t)\) 及读取势
\[
 p_t(v)=S_b(\tau(t),v)^* e^{(t-\tau(t))L_{-1}}q[\phi_t],\qquad
 L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz},
\quad q[\phi]=r[-\partial_z(-\Delta_3)^{-1}(\phi e_\theta)]^\theta.
\tag{D.3}
\]
\(S_b\) 始终是原 \(\mathscr D\) 的齐次传播。在所有有效出生对上，\(s<\tau(t)\)、\(\tau(t)\ge(s+t)/2\)。原截点查询在此前接收档支付后留下时间门 \(0\le\eta_t(s)\le1\)，它仍只依赖时间与同父全局数据，满足 \(s\in\mathcal I_j,t\in\mathcal I_n,g=n-j\ge J\)。前稿给
\[
 \mathcal C_{\rm rem}=\mathcal P_{\eta,\rm good}+\mathcal P_{\eta,\rm bad}+\mathcal S_\eta,
 \qquad |\mathcal P_{\eta,\rm good}|\le P_c/384,
\tag{D.4}
\]
其中
\[
 Z_{\eta,t}(v)=\int_a^v S_b(v,s)\eta_t(s)Q(s)ds,\qquad
 \mathcal S_\eta=-\int_a^T\int_a^{\tau(t)}
       \langle Z_{\eta,t}(v),(\partial_zb(v))\cdot\nabla p_t(v)\rangle_3dvdt.
\tag{D.5}
\]
本轮从整个 \(\mathcal S_\eta\) 取子项，未把它缩到 \(\mathcal P_{\eta,\rm bad}\) 的时间对。

## 2. 对偶审查：实际平方场不等于已传播来源

真实旋流方程给
\[
 \mathscr D Q=-\mathcal R_Q,\qquad
 \mathcal R_Q=4UQ+2|\nabla F|^2,
\qquad
 \mathscr D G_0=-\partial_z\mathcal R_Q-(\partial_zb)\cdot\nabla Q.
\tag{D.6}
\]
这是 [Ξ v0.62](xi-v062-ultralong-signed-arrival-pairing-20261202.md) 所列未阈值化方程的相同版本。固定出生 \(s\)，定义同一实际漂移下的齐次来源
\[
 q_s(v)=S_b(v,s)Q(s).
\]
则精确有
\[
 q_s(v)-Q(v)=\int_s^v S_b(v,w)\mathcal R_Q(w)dw.
\tag{D.7}
\]
所以不能把 \(q_s(v)\) 或来源占用量换成当前实际 \(Q(v)\) 而不付右侧。

更具体地，固定终端并令 \(E_t(v)=\int_a^v\eta_t(s)ds\)，则
\[
 Z_{\eta,t}(v)=E_t(v)Q(v)+Y_t(v),\qquad
 Y_t(v)=\int_a^v S_b(v,w)E_t(w)\mathcal R_Q(w)dw.
\tag{D.8}
\]
若 \(w_t=\partial_zp_t\)，源与伴随的对偶只给
\[
 \frac d{dv}\langle Q,w_t\rangle_3
 =-\langle\mathcal R_Q,w_t\rangle_3
  -\langle Q,(\partial_zb)\cdot\nabla p_t\rangle_3.
\tag{D.9}
\]
用 \(E_t\) 作时间分部积分时，必须保留
\[
 \begin{split}
 -\int_a^\tau E_t\langle Q,(\partial_zb)\cdot\nabla p_t\rangle_3dv
 ={}&E_t(\tau)\langle Q(\tau),w_t(\tau)\rangle_3\\
 &-\int_a^\tau\eta_t\langle Q,w_t\rangle_3dv
   +\int_a^\tau E_t\langle\mathcal R_Q,w_t\rangle_3dv .
 \end{split}
\tag{D.10}
\]
初始端 \(E_t(a)=0\)，但非空非负门有 \(E_t(\tau)>0\)。关源不会把该上端置零。再代入 (D.8)，并对 \(Y_t\) 使用同一对偶，得到的恰是前稿 \(\mathcal C_{\rm rem}=\mathcal P_\eta+\mathcal S_\eta\)，没有产生新的小常数。压缩项 \(4UQ\) 和正扩散密度 \(2|\nabla F|^2\) 与 \(w_t\) 配对后也没有已证的共同有利符号。

这个历史修复确实可以非零。取非恒定、光滑离轴紧支撑 \(F_0\)，实际初值 \(u_0=rF_0e_\theta\) 给 \(b_0=U_0=0\)。在其真实无外力局部强解上，
\[
 S_b(h,0)Q(0)-Q(h)=2h|\nabla F_0|^2+o(h)
\tag{D.11}
\]
在紧集上成立。若在该短段取 \(\eta=1\)，则 \(Z(h)-hQ(h)=h^2|\nabla F_0|^2+o(h^2)\)。可在梯度非零处先选小正规 \(a>0\) 再作相同局部比较。此例只核对“实际场＝齐次传播来源”这一通用替换错误；未实现原幅值差、原截点或余终门，不是当前上界的反例。

## 3. 将交换项转到同父前向源梯度

因为 \(\operatorname{div}_3\partial_zb=0\)，空间分部积分及来源展开给
\[
 \boxed{\mathcal S_\eta=\int_a^T\int_a^t\eta_t(s)
      \int_s^{\tau(t)}
       \langle(\partial_zb(v))\cdot\nabla q_s(v),p_t(v)\rangle_3\,dv\,ds\,dt.}
\tag{D.12}
\]
这是与前稿完全相同的有符号交换项。等价的前向交换式为
\[
 \partial_zq_s(v)-S_b(v,s)G_0(s)
 =-\int_s^v S_b(v,w)[(\partial_zb(w))\cdot\nabla q_s(w)]dw.
\tag{D.13}
\]
负号与前稿反向交换式的正号由物理对偶一致连接。这里梯度落在 \(q_s\)，没有将它误换成当前 \(Q(v)\)。

轴项合法性来自 \(p_t=O(r^2)\)、轴正则 \(\partial_zb^r=O(r)\) 和物理测度。以下梯度界及 [v0.49 的 \(\|p_t(v)\|_\infty\le CD_c(t)\)](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)使每个固定正规前缀的三重绝对积分有限；其上界可依赖该前缀，不用来冒充统一 \(P_c\) 小份额。故先在光滑截断上交换积分，再取极限合法。

## 4. 前向梯度界保留有利轴项

设原累计峰值时间
\[
 \mathcal T(s,v)=\int_s^v m(w)^2dw.
\tag{D.14}
\]
存在通用 \(C_0,C_1\)，对每个原正规 \(s\le v\) 有
\[
 \|\partial_zb(v)\|_\infty+\|\nabla_5B_5(v)\|_\infty\le C_0m(v)^2,
 \qquad
 \boxed{\|\nabla q_s(v)\|_{L^1_3}\le
       C_1 e^{C_0\mathcal T(s,v)}D_c(s).}
\tag{D.15}
\]
这里 \(B_5=(b^r x'/r,b^z)\)、\(x'\in\mathbb R^4\)，梯度范数在左右均为 \(\sqrt{q_r^2+q_z^2}\)。

**真实系数界。** 取 \(h_v=c_*m(v)^{-2}\le a/2\)，在真实过去 \(v-h_v\ge0\) 重启同一个 mild 解。由 [KNSS 命题4.1、式(4.9)的一阶导数](https://arxiv.org/html/0709.3599v1)，\(\|\nabla u(v)\|_\infty\le Cm(v)^2\)。\(B_5\) 的雅可比由子午二维雅可比及切向特征值 \(b^r/r\) 组成，后者由 \(b^r(0,z)=0\) 和径向一阶导数控制。故第一界保持原 \(a^{-1/2}\) 保护项，没有增加全程 \(\int\|\nabla b\|_\infty\) 有界假设。

**梯度传播。** 在整个五维空间上，\(q_s\) 解 \((\partial_v+B_5\cdot\nabla_5-\Delta_5)q_s=0\)。微分及模长最大值原理给
\[
 |\nabla q_s(v)|\le e^{C_0\mathcal T(s,v)}S_b(v,s)|\nabla Q(s)|.
\]
之后使用 [NS-152 §3](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 对同一个 \(S_b\) 的**三维物理 \(L^1\) 收缩**。\(\operatorname{div}_5B_5=2U\) 一般不为零，未使用五维体积下的 \(L^1\) 收缩。初始梯度由
\[
 \|\nabla Q(s)\|_1=2\int r|F|\,|\nabla F|\,dr\,dz\le\sqrt2 D_c(s)
\tag{D.16}
\]
控制，即得 (D.15)。模长在零点可用通常的凸平滑和有界比较取极限。

轴端也可直接复算：对前向 \(L_5\)，径向梯度方程含 \(-3r^{-2}\partial_rq_s\)；模长平方公式中的额外项为 \(-6r^{-2}|\partial_rq_s|^2\)。它有利且与五维 Hessian 相同。本证明在整个轴正则五维空间作比较，不在截轴域给来源梯度虚加零边界。反向 \(L_{-1}\) 的径向微分式具有另一符号，不能把这条前向梯度界直接套给反向势。

## 5. 原长出生查询内的短源龄段

沿用原接收档实际质量
\[
 N(t)=\int r\phi_t\,d\bar x,\quad
 B_n=\int_{\mathcal I_n}N(t)dt,\quad Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(w)dw,
 \quad V_n(t)=\sqrt{B_nQ_n(t)}.
\tag{D.17}
\]
\(\sum_n B_n<\infty\)，\(\int_{\mathcal I_n,Q_n>0}N/V_n\le2\)。\(Q_n\) 仅是接收质量前缀，与平方场 \(Q=F^2\) 分别定义。零接收质量时原 \(\eta\) 查询为零。

固定新的无量纲参数 \(A_{\rm src}>0\)。对有效原时间对 \(s\in\mathcal I_j,t\in\mathcal I_n,g=n-j\ge J\)，置
\[
 \vartheta(s,t)=\min\left\{1,\frac{t-s}{A_{\rm src}2^gV_n(t)}\right\},
 \quad
 v_{\rm src}(s,t)=\sup\{v\in[s,(s+t)/2]:\mathcal T(s,v)\le\vartheta(s,t)\}.
\tag{D.18}
\]
原 \(m\) 连续且有正保护项，故截点可测，\(s<v_{\rm src}\le(s+t)/2\le\tau(t)\)，并有 \(\mathcal T(s,v_{\rm src})\le\vartheta\le1\)。截点在每个非零时间对上给正长度区间；它不是将原出生—接收对重新归为短滞后。

令 \(\mathcal S_{\rm src}\) 为 (D.12) 只保留 \(s<v<v_{\rm src}(s,t)\) 的原有符号项，其余记 \(\mathcal S_{\rm rest}\)。这是对已有三重积分的精确切分，不改变 \(q_s\) 的方程，也不对截点或时间门微分。

**支付定理。** 存在通用常数 \(C_b\)，对所有原正规前缀有
\[
 \boxed{\ |\mathcal S_{\rm src}(a,T)|
 \le\frac{4C_b}{A_{\rm src}}2^{-J}P_c(a,T).\ }
\tag{D.19}
\]
同界控制该短段的三重绝对积分。

**证明。** 原自由末段核的 Nash 读数在任意 \(v\le\tau(t)\) 给 \(\|p_t(v)\|_\infty\le C N(t)/(t-v)\)。在所取短段 \(t-v\ge(t-s)/2=d/2\)，所以由 (D.15)，固定出生—接收对的绝对费用至多
\[
 \frac{C N(t)D_c(s)}d\int_s^{v_{\rm src}}
       m(v)^2e^{C_0\mathcal T(s,v)}dv
 \le C_b\vartheta(s,t)\frac{D_c(s)N(t)}d
 \le\frac{C_b}{A_{\rm src}}2^{-g}D_c(s)\frac{N(t)}{V_n(t)}.
\tag{D.20}
\]
第二步只用实际时钟换元及 \(\vartheta\le1\)，不是对整段长历史要求小应变。固定 \(s\in\mathcal I_j\)，每个未来接收档积分 \(N/V_n\) 至多二，再取 \(\sum_{g\ge J}2^{-g}=2^{1-J}\)，最后积原 \(D_c(s)ds\)，即 (D.19)。同一源耗散元面对所有接收档的总读取权已经合并。原门和旧未付门只减少非负上界。

取一次固定 \(A_{\rm src}\ge\max\{1,3072C_b2^{-J}\}\)，本项可付到 \(P_c/768\)。这与此前接收终点层的 \(v\) 接近 \(t\) 不同；本项在交换项的 \(v\) 接近 \(s\)。也不重复支付原 \((s,t)\) 短出生滞后功。若把来源重新聚合，短段标记依赖 \((s,v,t)\)，不能把聚合量当作在某一时刻清空后的新 PDE 标签。

## 6. 当前准确剩余项

完整交换项仍有
\[
 \mathcal S_\eta=\mathcal S_{\rm src}+\mathcal S_{\rm rest}.
\]
因此下一验收式为
\[
 \boxed{\mathcal P_{\eta,\rm bad}(a,T)+\mathcal S_{\rm rest}(a,T)
                         \le P_c(a,T)/768+C,\qquad T<T_*.}
\tag{D.21}
\]
该式未证明。\(\mathcal S_{\rm rest}\) 保留整个旧 \(\eta\) 的其余内部时刻，包括此前已付终端导数分量的出生—接收对，不能只留下 \(\mathcal P_{\eta,\rm bad}\) 所在时间对。

原预算核对为
\[
 \frac1{48}+\frac1{96}+\frac1{192}+\frac1{384}
                  +\frac1{768}+\frac1{768}=\frac1{24}.
\tag{D.22}
\]
本轮证明倒数第二项，最后一项仍欠。固定低源与固定早期源有限修正、一次当前涡量扣除导出的原截点查询、原阈值和固定 \(J\) 全部保持。

## 7. 自审、来源与下一项

- **同父身份。** (D.7)–(D.10) 区分当前实际平方场、齐次来源和来源占用量。标准对偶验证交换关系，没有独立支付历史修复量。本轮的成功估计作用于正确的 \(q_s\)，未用错误的当前场替换。
- **轴与符号。** 前向径向项 \(-3r^{-2}q_r\) 及模长平方项 \(-6r^{-2}q_r^2\) 已重算；物理 \(L^1\) 收缩与五维点态比较分开使用。\(\operatorname{div}_3\partial_zb=0\) 将前稿负号恰变为 (D.12) 的正号，未给应变项强加有利符号。
- **量词与接口。** 所有参数在 \(T\uparrow T_*\) 前固定；每个时间对只切分已存在的 \(v\) 积分。没有对可测 \(\eta\) 求时间导数，(D.10) 使用的是其绝对连续原函数并保留上端。没有额外的因果证书或自治交接主张；\(B_n\) 仍使用完整同父接收档。
- **尺度。** \(\|\nabla Q\|_1\) 与 \(D_c\) 都乘 NS 缩放的 \(\lambda^2\)，\(\mathcal T\)、\(\vartheta\) 无量纲；\(d,V_n,v_{\rm src}-s\) 同乘 \(\lambda^{-2}\)。三重读数和 (D.19) 的总费用不变，未增加统一能量族。
- **并发边界。** Ξ v0.62 的实际路径、同壳、正偶核及反号导数预算保持。本稿只使用原时间门；若加入出生空间权，\(\nabla(\text{空间权}\,Q)\) 会有新项，不能直接迁移 (D.16)。跨路径表示的组合仍需共同原查询的精确差式。

外部对照只核 KNSS 的有界 mild 局部平滑。前向模长比较、物理收缩和短源龄支付均在本文证明，未作穷尽新颖性检索。证据为内部解析及[精确核算](forward-source-gradient-20261202/exact-forward-source-checks.json)，[程序](forward-source-gradient-20261202/exact-forward-source-checks.py)检查方程符号、轴项、时间权、非交换传播与实际时钟切分的有限模型。有限矩阵和标量时钟不认证真实 NS 或原余终选择器。见[证据绑定](forward-source-gradient-20261202/evidence-binding.json)、[复核说明](forward-source-gradient-20261202/review-verification.json)。未新增 Lean、NS 数值模拟、独立同行评审或首创性确认。

下一有限项直接估计 (D.21) 的带符号合计：在较长的内部源龄上保留前向来源梯度与原终端导数项的耦合，核对历史修复 \(\mathcal R_Q\) 的真实压缩和扩散贡献。不能把 (D.10) 的对偶恒等式、前缀上有限的指数因子或 \(E_t(\tau)>0\) 的上端删去作为小性证明。三类静态 minimax、原量词、非统一能量、NS-127 旧政策及 Gaussian 失败/后续接受历史、并发 Ξ 与 BL/BRK 成果保持；BRK head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9 仍限规范化周期光滑瞬时场，完整累计、首次奇异共同载体、五根及生产绑定未结。
