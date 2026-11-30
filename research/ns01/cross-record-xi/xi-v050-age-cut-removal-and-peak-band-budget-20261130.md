# Ξ v0.50 固定倍增差下的耗散龄余量与峰值档预算

2026-11-30（Asia/Shanghai），NS-01。推导基准 main a5b4b968ad2fa42e48322ca050062a09a89c968c。直接输入为 [Ξ v0.49 的移动截点配对](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)、[Ξ v0.48 的真实涡量切片](xi-v048-moving-source-cut-physical-budget-20261130.md)、[Ξ v0.45 的原有符号功](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) 以及 [NS-150](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)、[NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 与 [NS-155](../radial-stretch/NS-155-two-clock-memory-20261129.md)。

固定足够大的倍增差 \(J\) 后，原远出生的滚动峰值时间门槛自动成立。原查询与只按幅值截点读取的查询，全空间有符号功相差至多 \(C_0+C_{G_*}\eta^2P_c/J\)。关键动力学是原临界旋流耗散至少按实际峰值的对数累积。剩余的幅值截点由真实峰值档分组，截点前物理耗散在这些档之间仅有固定次数的重叠。

## 1. 同父截点及滚动时间

沿用 v0.45、v0.48、v0.49 的黏性一、三维全空间无外力、有限能量、严格轴对称强解及正规前缀条件，有限上端记 \(T_*\)。物理测度为 \(d\bar x=dx/(2\pi)\)。记 \(f=u^\theta,\ F=f/r,\ U_b=b^r/r\)，环量上界 \(G_*=\sup_{v<T_*}\|rf(v)\|_\infty\)。沿用原 \(a>0,\ell\ge k>0,\eta,\theta,\tau_0>0\) 与
\[
m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\},\qquad
Q(t)=P_{k/2}(a,t),\qquad Q'(t)=D_{k/2}(t).
\]
\(P_c(a,t)\) 仍为原全空间临界耗散。记 \(W_{\mathrm{远}}^{(J),w}\) 为 v0.48 对 \(K(t)=2^{-J}m(t)\) 的查询，其中 \(J\ge1\) 为整数，\(0\le w\le1\)。定义 \(W_{\rm amp}^{(J),w}\) 为使用完全相同的实际出生响应、终端 \(wH_k\) 及有符号配对，仅要求 \(a\le s<t,\ t-s<\tau_0,\ m(s)\le2^{-J}m(t)\) 的待比较功。

存在绝对 \(c_0>0\)，若 \(m(t)\ge 2m(s)\)，则
\[
t-s\ge c_0/m(s)^2 .
\tag{50.1}
\]
在 \(s\) 重启原有界 mild 公式，起始速度不超过 \(m(s)\)。用双线性项的 \(C\sqrt{t-s}\) 界，并取 \(c_0\) 使重启区间的速度小于 \(3m(s)/2\)。原运行峰值只能在该区间以后达到 \(2m(s)\)。见 [KNSS，式 (4.5)](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。

若 \(m(t)\ge2^Jm(s)\)，从 \(s\) 起取 \(m\) 连续达到 \(2^i m(s)\) 的实际时刻 \(s_i\)，\(i=1,\dots,J\)，置 \(s_0=s\)。每一段 \([s_i,s_{i+1}]\) 的 \(\int m(v)^2dv\) 由 (50.1) 至少为 \(c_0\)，所以
\[
\mathcal T(s,t)=\int_s^t m(v)^2dv\ge c_0J .
\tag{50.2}
\]
以下取 \(c_0J>\theta\)。在原远出生的幅值条件上，严格滚动时间门槛已自动成立。

## 2. 实际峰值对数由原临界耗散控制

存在正规前缀常数 \(C_0\) 及仅依赖 \(G_*\) 的斜率 \(C_{G_*}\)，对所有 \(a\le T<T_*\)，
\[
\boxed{\quad \log\frac{m(T)}{m(a)}\le C_0+C_{G_*} P_c(a,T). \quad}
\tag{50.3}
\]
固定数据、物理总能量及 \(T_*\) 的有限性只进入 \(C_0\)。证明需要把轴对称续解判据中的涡量能量接回实际 \(m\)，如下。

设 \(\Phi=\omega^r/r=-\partial_z F\)、\(\Omega=\omega^\theta/r\) 和 \(Y=\|\Phi\|_2^2+\|\Omega\|_2^2\)。在正规区间使用 Chen–Fang–Zhang 的 \(d=0,q=9,p=3\) 估计，得到
\[
Y'+c\big(\|\nabla\Phi\|_2^2+\|\nabla\Omega\|_2^2\big)
\le C(1+\|f\|_9^3)Y .
\]
\(g=\sqrt r F=f/\sqrt r\) 满足 \(\|\nabla g\|_2^2\le C D_c\)。由 \(|f|^3=|rf|g^2\) 和三维 Sobolev 不等式，\(\|f\|_9^3\le C G_*D_c\)。因此记
\[
Z(T)=1+\sup_{a\le v\le T}Y(v)
       +\int_a^T\big(\|\nabla\Phi\|_2^2+\|\nabla\Omega\|_2^2\big)dv ,
\quad
Z(T)\le C_{a,u,T_*}\exp\big(C G_*P_c(a,T)\big).
\tag{50.4}
\]
这里对空间积分沿用同一个物理测度。所用能量见 [Chen–Fang–Zhang，式 (3.4)–(3.8)](https://arxiv.org/pdf/1505.00905) 及 [NS-150 §2](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)。

接着取 \(\zeta=\omega^\theta=r\Omega\) 的物理能量。它的拉伸为 \(U_b\zeta=b^r\Omega\)，真实源 \(\partial_z(f^2/r)=-2f\Phi\)。乘 \(\zeta\) 积分，扩散含 \(\|\nabla\zeta\|_2^2+\|\zeta/r\|_2^2\)，无散输运积分为零。记 \(E_2=\|u(0)\|_2\)、\(R(T)=\sup_{a\le v\le T}\|\zeta(v)\|_2^2\)。因 \(\|\nabla b\|_2=\|\zeta\|_2\)，Sobolev 与插值给 \(\|b\|_3\le C E_2^{1/2}\|\zeta\|_2^{1/2}\)。于是
\[
\int_a^T\!\!\int |b^r\Omega\zeta|\,d\bar x\,dv
 \le C E_2^{1/2}\!\left(\int_a^T\|\nabla\Omega\|_2^2\right)^{1/2}
      R(T)^{1/4}\!\left(\int_a^T\|\zeta\|_2^2\right)^{1/2}.
\]
\(\int_a^T\|\zeta\|_2^2\) 是原物理耗散的一部分。源项以
\[
2\left|\int f\Phi\zeta\,d\bar x\right|
 \le \tfrac12\|\nabla\zeta\|_2^2+C E_2^2\|\Phi\|_3^2,\qquad
\int_a^T \|\Phi\|_3^2
 \le C(T_*-a)^{1/2}\sup_{[a,T]}\|\Phi\|_2
                    \left(\int_a^T\|\nabla\Phi\|_2^2\right)^{1/2}
\]
控制。对拉伸成本用 Young 吸收 \(R(T)^{1/4}\)，得到 \(R(T)\le C_{a,u,T_*}(1+Z(T))\)。这就给 \(\sup_{[a,T]}\|b\|_4^4\le C E_2 R(T)^{3/2}\)。

旋流原方程 \(\partial_t f+b\cdot\nabla f-(\Delta_3-1/r^2)f=-U_b f\) 乘 \(f^3\) 得
\[
\tfrac14\frac{d}{dt}\|f\|_4^4+\tfrac34\|\nabla(f^2)\|_2^2+\|f^2/r\|_2^2
=-\int U_b f^4\,d\bar x .
\]
用实际 Hodge \(\|U_b\|_6\le C\|\Omega\|_2\)，以及
\(\|f^2\|_{12/5}^2\le C\|f^2\|_1^{3/5}\|\nabla(f^2)\|_2^{7/5}\)。Young 以指数 \(10/7,10/3\) 处理梯度，右侧至多为 \(\frac12\|\nabla(f^2)\|_2^2+C E_2^4\|\Omega\|_2^{10/3}\)。由 (50.4) 得
\[
\sup_{[a,T]}\|u\|_4^4
 \le C_{a,u,T_*}(1+Z(T))^{5/3}.
\tag{50.5}
\]
\(\|U_b\|_6\) 的实际 Hodge 界见 [NS-144](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md) 与 [Ξ v0.48 §3](xi-v048-moving-source-cut-physical-budget-20261130.md)。

若 \(m(T)>m(a)\)，在某个 \(v\in[a,T]\) 有真正峰值 \(M=m(T)=\|u(v)\|_\infty\)。此峰值之前保留 \(c/M^2\) 的时间，并始终有 \(\|u\|_\infty\le M\)，故有界 mild 平滑给 \(\|\nabla u(v)\|_\infty\le C M^2\)。在一处 \(|u(v)|>M/2\) 的点周围，半径 \(c'/M\) 的球上 \(|u(v)|>M/4\)，所以 \(M\le C\|u(v)\|_4^4\)。代入 (50.4)–(50.5) 并取对数得 (50.3)。同样覆盖 \(m(T)=m(a)\)。所用短缓冲平滑见 [KNSS，命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。

## 3. 原耗散龄门槛的全空间有符号余量

把 \(W_{\rm amp}^{(J),w}-W_{\mathrm{远}}^{(J),w}\) 精确写成被原耗散龄门槛去掉的实际配对之和。所有这些配对仍满足原幅值差和短物理滞后，且 \(Q(t)-Q(s)\le\eta\)。也可用 v0.49 的同一 \(V_t\)，将被加回的单位出生功写为 \(\langle rH_\ell(s)e_r,V_t(s)\rangle_3\)。向量力 \(\mathbb P(rH_\ell e_r)\) 的旋度就是 \(r\partial_zH_\ell e_\theta\)，因而该力的前向响应与原 v0.45 出生响应拥有相同的涡量和全空间 Hodge 恢复。此处仍使用原 \(H_\ell,H_k\)。

对固定 \(t\)，NS-154 (154.8) 的短耗散龄绝对界适用于任意被加回出生子集，给该差的瞬时绝对值至多 \(16\sqrt2\,\eta D_{k/2}(t)\)。直接由原源变化 \(\|\partial_z H_\ell(s)\|_{L^1(d\bar x)}\le 2\sqrt2 D_{k/2}(s)\) 和 NS-155 (155.1) 的 Hardy 端估计可得同一界。被加回的出生包含在 \(Q(t)-Q(s)\le\eta\) 的后缀，其 \(D_{k/2}(s)ds\) 质量至多为 \(\eta\)。平台上的 \(D_{k/2}(s)ds\) 质量为零。

令 \(m_a=m(a)\)，取 \(q_i=\inf\{t\ge a:m(t)\ge 2^{Ji}m_a\}\)，\(q_0=a\)，未达到的水平以 \(T_*\) 作上端。在半开档 \([q_i,q_{i+1})\)，幅值条件要求 \(m(s)\le2^{-J}m(t)<2^{Ji}m_a\)。所以任何被加回的出生都在 \(s<q_i\)。例如 \(i=0\) 时没有这样的出生。对其它档中的有效接收时刻，\(Q(q_i)\ge Q(s)\)，故
\[
0\le Q(t)-Q(q_i)\le\eta.
\]
进一步，因被加回的出生还满足 \(s<q_i\)，其实际 \(dQ(s)\) 质量至多为 \([\eta-(Q(t)-Q(q_i))]_+\)。用原 Hardy 界将其乘 \(16\sqrt2 D_{k/2}(t)\)，再在本档对 \(t\) 积分，以 \(x=Q(t)-Q(q_i)\) 换元，得到至多 \(16\sqrt2\int_0^\eta(\eta-x)\,dx=8\sqrt2\eta^2\) 的绝对功。\(Q\) 是绝对连续非减函数，该换元包含平台和截断到 \(T\) 的末档。\(i=0\) 的档为空，故
\[
\begin{split}
\big|W_{\rm amp}^{(J),w}(a,T)-W_{\mathrm{远}}^{(J),w}(a,T)\big|
&\le8\sqrt2\,\eta^2
       \left\lfloor\frac{\log_2(m(T)/m_a)}{J}\right\rfloor\\
&\le C_{a,u,T_*,\eta}+\frac{C_{G_*}\eta^2}{J}\,P_c(a,T).
\end{split}
\tag{50.6}
\]
首行仅用实际时钟条件、原接收密度与 Hardy 界，第二行用原动力学给出的 (50.3)。两行对任意原接收权 \(w\) 一致。固定原 \(\eta,\theta,\tau_0\) 后，选择一个足够大的固定 \(J\)，即可使差额至多为 \(P_c/24+C\)。因此 \(W_{\rm amp}^{(J),1}\le P_c/24+C_J\) 足以达到原 \(W_{\mathrm{远}}^{(J),1}\le P_c/12+C_J'\)。

## 4. 幅值截点的实际重复读取

记 \(M_j=2^jm_a,\ t_j=\inf\{t\ge a:m(t)\ge M_j\}\)，\(t_0=a\)，未达到的水平沿用 \(T_*\)。在 \(n\ge J\) 的接收档 \([t_n,t_{n+1})\)，记 \(j=n-J\)。将仅有幅值条件的最晚出生记为 \(\rho(t)\)。在出生区间为正长时，
\[
\rho(t)\in[t_j,t_{j+1}),\qquad
m(\rho(t))=2^{-J}m(t)\in[M_j,2M_j).
\tag{50.7}
\]
此上端由 \(m\) 的连续性确定，允许同一端点被反复读取。\(n<J\) 时查询为空。把 \(\rho(t)\) 当作 \(\sigma\)，v0.48 (1.2) 的前缀差与统一余量、v0.49 (49.11)–(49.13) 的物理读数界均适用，短物理滞后下端仍为 \(\max(a,t-\tau_0)\)。

若 \(v\in[\rho-1/(2m(\rho)^2),\rho]\)，则 \(m(v)\ge c\,m(\rho)\)。在 \(m(\rho)\ge2m(v)\) 时由 (50.1) 与缓冲长度合用可取 \(m(v)\ge \sqrt{2c_0}m(\rho)\)；其余情形可取 \(m(v)>m(\rho)/2\)。取固定整数 \(L\ge1\) 使 \(2^{-L}\le\min(1/2,\sqrt{2c_0})\)。定义 \(\underline t_i=t_i\) 于 \(i>0\)，\(\underline t_i=0\) 于 \(i\le0\)。所有该接收档的实际截点前缓冲包含在 \([\underline t_{j-L},t_{j+1}]\)。

写
\[
d_j=\int_{\underline t_{j-L}}^{t_{j+1}}\|\nabla u\|_2^2\,dv,\qquad
g_n^{(J)}=\int_{t_{n-J}}^{t_{n+1}}\|U_b\|_2^2\,dv,
\]
只计达到的相关档。记 \(h_n(T)=\int_{[t_n,t_{n+1})\cap[a,T]}\|\phi_t\|_1\,dt\)、\(\lambda_n(T)=\int_{[t_n,t_{n+1})\cap[a,T]}\Lambda_t\,dt\)，其中 \(\phi_t=wH_k(t)\) 与 \(\Lambda_t=\min(C_{G_*}m(t)^2,CD_c(t))\) 均沿用 v0.49。代入 (49.12)，得到
\[
\begin{split}
B_1^{\rm amp}(T)&\le 4\sum_{n\ge J} M_{n-J}^2\,d_{n-J}\,h_n(T),\\
B_2^{\rm amp}(T)&\le 2\sum_{n\ge J} M_{n-J}
                       \sqrt{d_{n-J}\,g_n^{(J)}}\,\lambda_n(T).
\end{split}
\tag{50.8}
\]
所有条目来自同一原历史。三种物理时间份额满足
\[
\sum_j d_j\le (L+1)\int_0^{T_*}\|\nabla u\|_2^2,\qquad
\sum_n g_n^{(J)}\le(J+1)\int_a^{T_*}\|U_b\|_2^2,\qquad
\sum_n h_n(T)\le\int_a^T\|\nabla u\|_2^2 .
\tag{50.9}
\]
前两式以真实峰值档为基分割直接计数，公共端点为测度零。初段 \([0,t_1)\) 只进 \(j=0,\ldots,L\) 的前缓冲。第三式用 \(\|\phi_t\|_1\le\|F(t)\|_2^2\) 及物理角向梯度。可见档间重复已获有限重叠控制，档内累计仍乘原幅值因子 \(M_{n-J}^2\) 或 \(M_{n-J}\)。仅用 (50.9) 的可和性无法支付 (50.8) 中的幅值权重。

## 5. 实质进展与下一项

- 式 (50.6) 在整个原物理空间及所有正规前缀上定量支付耗散龄裁剪的影响。固定原时钟阈值后，增大固定 \(J\) 可以把代价压到任意预设的 \(P_c\) 份额。这里使用了实际 NS 的峰值对数估计 (50.3) 与同一原有符号消费者。
- 式 (50.8)–(50.9) 控制档间重复读取，余项是幅值档内部的带权累积。下一有限项是对同一接收档合并真实伴随终端，再在原 \(\rho(t)\) 上用 (49.14) 追踪符号。以 \(\sum_n\int_{[t_n,t_{n+1})\cap[a,T]}\langle b(\rho(t)),V_t(\rho(t))\rangle_3\,dt\) 的上界为验收读数，空出生区间计零。需要达到 \(P_c/24+C_J\) 或发现该合并实际仍缺的动力学条件。
- 全空间固定倍增差原门槛、同父首达共同载体及 AH/Gate P 的桥接义务仍开放。证据为原正规前缀上的手工解析，核对双时钟边界、物理缩放和档重叠，待独立数学复核。在线 BRK 未公开 NS-01 的状态、契约与前沿，本轮绑定所列仓库基准。
