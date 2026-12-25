# 跨越完整时间段的共同接收密度

2026-12-25，NS-01。供[固定轴段回访](proof.md)使用。基准 [4ce6536](https://github.com/paynebrian713-stack/BRK/commit/4ce6536df649132d22c97e2713621596fb0b0194)。这一部分只使用真实旋流方程和[速度时间分段](../joint-compression-action-20261225/variation.md)，不对高源标签施加新的时间正则性要求。证据为待复核的手工推导。

## 1. 为什么要保留整段的最小密度

在全空间、黏性一、无外力的三维光滑轴对称 NS 强解上，取非零旋流 \(f=u^\theta\)。沿用[上稿 §1](../signed-low-rate-cells-20261225/proof.md)的正规前缀与报告。记
\[
 d\mu=r\,dr\,dz,\quad V=\int f^4d\mu,\quad
 u_* = f/V^{1/4},\quad W=u_*^2,\quad
 \Pi_t=W(t)^2,\quad X(t)=\|\nabla W(t)\|_2,\quad
 \mathcal N=\tfrac14\log(V/V(a)).
\]
\(\Pi_t\) 对 \(\mu\) 的质量是一。希望在一整段 \(Q\) 上使用同一份密度
\[
 \Lambda_Q(r,z)=\min_{t\in Q}\Pi_t(r,z).
 \tag{C1}
\]
时间段取闭包，边界对时间积分无影响。即使只看一组有限时刻，各自与基准接近也不能直接推出 (C1) 的质量接近一。不同时间可能分别损失不同位置。

令 \(M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2})\)，
\(Z=1+\int_a^T M^2dt,\ B=S+\int_a^T X^2dt,\ \kappa=B/(B+Z)\)。
用[附录 (A1)](../joint-compression-action-20261225/variation.md)的原始时间段
\[
 J_i=[s_i,s_{i+1}],\quad s_{i+1}-s_i=c_0/M_i^2,\quad M_i=M(s_i).
\]
此处先用完整原段，尚未按标签或变差细切。只取有完整前一段的 \(Q\)，它由 \(m\) 个连续完整原段组成，\(Q^+\) 多包含开头的前一段。假设有固定 \(C_0\) 使
\[
 \int_{Q^+} X^2dt\le C_0 m\kappa,\quad
 \int_{Q^+}|\mathcal N'|dt\le C_0m\sqrt\kappa,\quad
 \sum_{J_i\subset Q}\left(1+\log_+\frac{M_{i-1}}{M_i}\right)\le C_0m.
 \tag{C2}
\]
记 \(\log_+x=\max(\log x,0)\)。[主稿 §2](proof.md)给出选择这类时间段的方法。

**结论。** 给定任何固定 \(\epsilon>0\)，先依 \(C_0,\epsilon\) 等固定数据选充分小的 \(\delta>0\)，令 \(m=\lfloor\delta/\sqrt\kappa\rfloor\)。对充分小的 \(\kappa\)，全部满足 (C2) 的 \(Q\) 都有
\[
 \boxed{\qquad\int\Lambda_Q\,d\mu\ge1-\epsilon .\qquad} \tag{C3}
\]
这里取最小值时连同没有任何合格正功的时刻一起取。固定的是空间坐标，物质质点可以移动。下文直接证明 (C3)。

## 2. 用两个真实时刻的旋流值作比较

令 \(\chi=\chi(r)\) 在 \(r\le r_0\) 为零，在 \(r\ge 2r_0\) 为一，\(0\le\chi\le1,\ |\chi'|\le C/r_0\)。任取 \(s<t\) 属于 \(Q\)，记
\[
 F(v)=(M(v)+r_0^{-1})X(v)+M(v)/r_0+r_0^{-2}+|\mathcal N'(v)|.
\]
有
\[
 \|\chi(W(t)-W(s))\|_2
 \le C\left[\left(\int_s^t X^2dv\right)^{1/2}+\int_s^t F(v)dv\right].
 \tag{C4}
\]
特别是估计中没有 \(X(s)\) 或 \(X(t)\) 的单时刻上界。

为此，对实数 \(a_1,a_2\) 使用
\[
 H(a_1,a_2)=\frac{(a_1^4-a_2^4)^2}{a_1^4+a_2^4},\qquad H(0,0)=0.
\]
它在原点也为 \(C^2\)，由四次齐次性和单位圆上光滑可知。直接计算得
\[
 (a_1^2-a_2^2)^2\le H\le2(a_1^2-a_2^2)^2,\quad
 |H_j|\le12|a_j|\sqrt H,\qquad |H_{jj}|\le C a_j^2 .
\]
例如设 \(x=a_1^4,y=a_2^4\)，则 \(H_x=(x-y)(x+3y)/(x+y)^2\)，\(H_{xx}=8y^2/(x+y)^3\)。最后的二阶界使扩散项只需原来的 \(\int|\nabla W|^2\)。

对 \(0\le h\le(t-s)/2\)，同时读 \(a_1=u_*(s+h), a_2=u_*(t-h)\)，令 \(E(h)=\int\chi^2 H(a_1,a_2)d\mu\)。用真实方程
\[
 \partial_v u_*=\Delta_3u_*-\mathbf u_m\cdot\nabla u_*
             -(u^r/r+r^{-2}+\mathcal N')u_*,
 \qquad\Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}
\]
其中 \(\mathbf u_m\) 是子午速度。第二个时间沿相反方向，故两份扩散分部积分中的
\(H_{12}\nabla a_1\cdot\nabla a_2\) 精确抵消。纯二阶项由
\(a_j^2|\nabla a_j|^2=|\nabla(a_j^2)|^2/4\) 控制。截断和输运项用
\(|H_j\nabla a_j|\le6\sqrt H|\nabla(a_j^2)|\)，零阶项用
\(\|a_j^2\|_2=1\)。因此以 \(v_1=s+h,v_2=t-h\) 临时表示两时刻，
\[
 |E'(h)|\le C\sum_{j=1}^2 (X(v_j)^2+\sqrt{E(h)}F(v_j)).
\]
这些积分可先在无穷远截断，轴附近已有截断，余项由给定范数取极限。两时刻重合时 \(E=0\)。向两端积分得到
\(\sup E\le C\int_s^t X^2+C\sqrt{\sup E}\int_s^t F\)，解此二次不等式便是 (C4)。

## 3. 处理速度骤降和时间网格之间的读数

先说明
\[
 \int_Q\|\partial_t W(t)\|_2dt\le C_{C_0}m
 \quad\text{当 }C_0m\sqrt\kappa\le1.
 \tag{C5}
\]
理由是 \(\|\partial_tW\|_2\le 2\|\partial_t f\|_4/V^{1/4}+2|\mathcal N'|\)。
对 \(J_i\) 开头长度至多 \(d_i=c_1/M_{i-1}^2\) 的部分，从 \(s_i-d_i\) 起用[附录 (B1) 的时间微分证明](../joint-compression-action-20261225/variation.md)。此处能跨原段边界，因为只用真实场，\(\|u\|_\infty\le 4M_{i-1}\)，且总时长至多 \(2c_1/M_{i-1}^2\)。取 \(c_1<c_0/4\) 足够小，原吸收步骤仍成立，(C2) 保证旋流范数比至多 \(e\)。故 \(\|\partial_t f\|_4/V^{1/4}\le C/d_i\)。余下部分从 \(s_i\) 起估计，得到 \(C/(t-s_i)\)。积分后每段至多为
\(C(1+\log_+(M_{i-1}/M_i))\)，再用 (C2)。这一步只用 (C5) 控制时间网格内的细微变化，直接以它作为整个跨段误差会太大。

令 \(L=|Q|,\ 0<\theta<1\)，取
\[
 r_0=\theta\sqrt{L/(m\kappa)} .
\]
由 \(\int_Q M^2\le4c_0m\) 和 (C2)，逐项 Cauchy 得
\[
 \int_Q F\le C_{\theta,C_0}m\sqrt\kappa .
\]
例如 \(r_0^{-1}\int_Q M\le C m\sqrt\kappa/\theta\)，
\(L/r_0^2=m\kappa/\theta^2\)。这里不要求 \(Q\) 首尾的速度尺度可比。

按下列正密度二等分时间段，逐级细分
\[
 \frac1L+\frac{F(t)}{m\sqrt\kappa}+\frac{\|\partial_t W(t)\|_2}{m}.
\]
其积分有统一上界，每一级都包含上一级的节点。对第 \(j\) 级的每一格 \([u,v]\)，(C4) 控制其两端差。对全部格的差取逐点最大值再取 \(L^2\) 范数，以平方和控制，得到
\[
 \left\|\max_{[u,v]\ {\rm 第}\ j\ {\rm 级}}
       |\chi(W(v)-W(u))|\right\|_2
 \le C_{\theta,C_0}\big(\sqrt{m\kappa}+m\sqrt\kappa\,2^{-j/2}\big).
\]
第一项用了同一级格子不交，第二项用了每格 \(\int F\le C_{\theta,C_0}m\sqrt\kappa\,2^{-j}\)。沿每个时间点所在的嵌套格子，把其左端点逐级连到根格的左端。每级至多用一次该级的相邻端点差。最后一层 \(N\) 内的所有时间与左端点比较，先对时间导数积分再对各格用平方和，按 (C5) 和划分方式得至多 \(C_{\theta,C_0}m2^{-N/2}\)。连续性也覆盖最右端点。因此
\[
 \left\|\sup_{s,t\in Q}|\chi(W(t)-W(s))|\right\|_2
 \le C_{\theta,C_0}
 \big((N+1)\sqrt{m\kappa}+m\sqrt\kappa+m2^{-N/2}\big).
 \tag{C6}
\]
此处先取全时段的逐点上确界。仅有 \(\sup_{s,t}\|W(s)-W(t)\|_2\) 不足以得到下面的结论。

## 4. 回到原概率

由 (C2) 可选 \(s_*\in Q\) 使 \(X(s_*)^2\le C_0m\kappa/L\)。由沿半径分部积分所得
\(\int r^{-1}\Pi_{s_*}d\mu\le2X(s_*)\)，有
\[
 \int_{r<2r_0}\Pi_{s_*}d\mu\le4\sqrt{C_0}\theta.
\]
在其余位置
\(\Pi_{s_*}-\Lambda_Q\le2W(s_*)\sup_{s,t\in Q}|W(t)-W(s)|\)。
由 (C6) 及 \(\|W(s_*)\|_2=1\)，取 \(N=\lceil 2\log_2(e/\kappa)\rceil\) 得
\[
 1-\int\Lambda_Qd\mu
 \le4\sqrt{C_0}\theta+
 C_{\theta,C_0}\left[
    \sqrt{m\kappa}\log(e/\kappa)+m\sqrt\kappa+m\kappa
 \right].
 \tag{C7}
\]
先按 \(\epsilon\) 选小 \(\theta\)，再按 \(\theta,\epsilon,C_0\) 选小 \(\delta\)，最后令 \(\kappa\) 足够小，就得到 (C3)。在这个段数上，保证的是预先指定的固定小损失。若只取 \(m\sqrt\kappa\to0\)，则同样推导给损失趋零。以上估计只用于选出原历史的接收子集，不从四次恒等式里追加扣一次 \(\int X^2\)。
