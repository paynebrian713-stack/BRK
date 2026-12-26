# 极内圈若反复履约，需要多少已有速度与真实动能下降

2026-12-26 · NS-01 · [判断](README.md) · [核估计](kernel.md) · [档位与空间筛选](budget.md)

## 1. 允许之前的高峰进入回看历史

仍在[上次原环带](../cylinder-balance-20261226/work.md) 上，取 \(a_J\le A\) 的分量，\(A>0\) 预先固定。没有假定这类分量一定承载固定正比例的 \(X\)。令
\[
 c_A=[4A(1+32A)^{3/2}]^{-1},\qquad d^2\ge c_A\ell_J,\qquad
 q_J=\frac{\int_J Vdt}{\lambda\ell_J}.
\]
一般不能把 \(\int_J V\) 换成该档的积分。整个 \(J\) 包含高于四倍线的时间，然而有
\[
     q_J\ge2,\qquad
     \sum_{j,J}Z_J q_J\le16\sum_{j,J}\lambda\int_J Vdt\le32X.        \tag{11}
\]
逐时刻只用 \(\sum_{j,J:t\in J}\lambda\le2V(t)\)。以下每个分量可各自取 \(0<\eta_J\le\eta(T)\le1/2\)，考虑源 \(\rho<\eta_J d\) 对整个原环带的作用，\(\eta(T)\to0\)。可根据读数事后选择，无需假定它在 [式 (7)](budget.md) 的切口之下。

## 2. 当段直接新增的离心力响应

在同一真实父解上，用[此前的线性分解 (8)](../plateau-cost-20261226/response.md)。对任意 \(p\in[a,s]\)，固定真实子午漂移 \(B(t)\)，令无散子午场 \(B^1\) 满足
\[
 \partial_t B^1-\Delta B^1+\mathbb P[(B\cdot\nabla)B^1]
                    =\mathbb P[(F/r)e_r],\qquad B^1(p)=0.
\]
\(\mathbb P\) 为三维无散投影。\(B^0=B-B^1\) 在同一系数下解齐次方程，入口为 \(B(p)\)。对 \(B^1\) 用自身测试，以
\(\langle (F/r)e_r,B^1\rangle\le\sqrt V\,\|\nabla B^1\|_2\) 得
\[
   \int_p^u\|\nabla B^1\|_2^2dt\le\int_p^u Vdt .
\]
令 \(C_0^i\) 由 \(B^i\) 的角涡量按相同的极内圈、接收和时段 \(I=[s,u]\) 计算。Hodge 反演线性，\(C_0=C_0^0+C_0^1\)。既不更换漂移，也不让入口场和新生响应各领一次真实耗散。若
\(\int_p^s Vdt\le K\lambda\ell_J\)，由 [式 (4)](kernel.md) 第一项及 \(B_D\le q_J\lambda\ell_J\)，
\[
 \frac{|C_0^1|}{\lambda}\le
     \frac{2 C_\Gamma}{c_A}\eta_J^2\sqrt{q_J(q_J+K)} .
\]
这个上界连将 \(U_{S_0}^1\) 在接收处取绝对值后也成立。由 (11) 及 Cauchy–Schwarz
\[
 \boxed{\quad
  \sum_{a_J\le A} Z_J\,\frac{|C_0^1|}{\lambda}
                 \le C_A'\eta(T)^2(1+\sqrt K)X .
 \quad}                                                            \tag{12}
\]
常数可依固定父解的环量界。\(K=0\) 是从本次越线入口开始。甚至允许 \(K=o(\eta^{-4})\)，例如 \(K=\eta^{-2}\)。只要实际可回溯的 \(p\) 满足上述条件，估计就一致成立，按 \(\int Vdt\) 量回看长度，没有保证可取得任意长的物理时间。

因此对这些分量，除合计 \(o(X)\) 的例外，若 \(C_0\ge\gamma\lambda\)（\(\gamma>0\) 固定），则 \(C_0^0\ge(\gamma-o(1))\lambda\)。这里的“直接新增”专指 (12) 的速度分解。由入口速度在后来的真实输运中形成的涡量仍归入 \(B^0\)。这不等于旧角涡量不变，也没有证明极内圈必须主动换源。

## 3. 不依赖速度分解的必要耗散

现在只用真实 \(\omega\)。若极内圈要承担 \(C_0\ge\gamma\lambda\)，由 (4) 必须有
\[
 E_0=\int_s^u\!\int_{\rho<\eta_Jd}\omega^2d\mu dt
   \ge\frac{\gamma^2\lambda^2d^4}{4C_\Gamma^2\eta_J^4 B_D}
   \ge b_{A,\gamma}\frac{\lambda\ell_J}{\eta_J^4 q_J},
 \qquad b_{A,\gamma}=\frac{\gamma^2c_A^2}{4C_\Gamma^2}.                \tag{13}
\]
如极内圈不足 \(\lambda/16\)，则 \(C_1+C_2-\mathcal L_D\ge\lambda/16\)，无须对梯度打折。

记 \(\mathcal F\) 为 \(a_J\le A,\ C_0\ge\gamma\lambda\) 的任意分量族，\(D_T\) 是上轮所选外半径 \(R\) 的上确界，\(D_T\to0\)。在同一报告内
\[
 \begin{split}
  \frac{b_{A,\gamma}}{16\eta^4}\sum_{\mathcal F} Z_J/q_J
   &\le \sum_{\mathcal F}\lambda E_0
    \le 2\int_a^T V(t)\int_{\rho<\eta D_T}\omega^2\,d\mu dt,\\
 \left(\frac{\sum_{\mathcal F}Z_J}{X}\right)^2
   &\le\frac{1024}{b_{A,\gamma}}\,
       \frac{\eta^4}{X}
       \int_a^T V(t)\int_{\rho<\eta D_T}\omega^2\,d\mu dt .
 \end{split}                                                       \tag{14}
\]
第二行先对 \(\sum Z_J=\sum\sqrt{Z_J/q_J}\sqrt{Z_Jq_J}\) 用 (11)。若这类作用承担固定正比例 \(X\)，小柱内的 \(V\) 加权角涡量平方积分与 \(X\) 之比至少按 \(\eta^{-4}\) 发散。若另有 \(\int_a^T VYdt=O(X)\)，任何 \(\eta\to0\) 的这类作用都只能覆盖 \(o(X)\)。由基本动能得到的是 \(\int Ydt<\infty\)，尚未得到这个加权上界。

同一时刻的 \(\lambda/V(t)\) 权重总和至多二，(14) 没有按分量数复制真实耗散。它也没有把 \(VY\) 当作已有的有限预算。若 [式 (6)](kernel.md) 的主项在所选分量上非正，则 (13)、(14) 的必要放大从 \(\eta^{-4}\) 加强到 \(\eta^{-8}\)，需相应更换常数。

## 4. 真实动能必须下降多少

记 \(K_B(t)=\|B(t)\|_2^2\)。在真实子午方程中
\[
        \tfrac12 K_B'+Y=\int U Fd\mu\le\tfrac12(Y+V).
\]
因此对每个 \(p\) 如上，(13) 还给出
\[
 \boxed{\quad
 K_B(p)-K_B(u)\ge\lambda\ell_J
        \left(\frac{b_{A,\gamma}}{\eta_J^4q_J}-q_J-K\right).
 \quad}                                                            \tag{15}
\]
无需假定总速度的两个分量正交或各自满足物理能量等式，这里只用了真实场。若 \(q_J\le Q\) 固定，且 \(K=o(\eta^{-4})\)，右侧晚期至少为 \(b_{A,\gamma}\lambda\ell_J/(2Q\eta_J^4)\)。若 \(\mathcal F\) 承载固定正比例 \(X\)，总能取充分大的固定 \(Q\) 保住其中固定正比例，因为 \(\sum_{q_J>Q} Z_J\le32X/Q\)。同一段的入口动能下降不能重复相加。即使单位 \(\lambda\ell_J\) 的需求发散，\(\lambda\ell_J\) 本身也可能很小。

## 5. 轴向梯度的另一道检验

若要检验扣去一部分轴向梯度后还能留下的净功，对 \(0<\theta\le3/4\)，由 (4) 第二项，
\[
           C_0-\theta G_z
             \le \frac{2 C_\Gamma^2\eta_J^4}{3\theta d^2} E_0 .     \tag{16}
\]
若右侧低于 \(\lambda/16\)，则其余源 \(C_1+C_2\) 扣去全部轴商、全部径向梯度以及 \((3/4-\theta)G_z\) 后仍至少为 \(\lambda/16\)。这条检验不用 \(q_J\)，代价是明确分出 \(\theta G_z\)。若使用 (13) 的原功检验则完全不需要这笔划拨。两种检验不能叠加。
