# 哪些未匹配正功可以在纪录窗里继续承担增长

2026-12-26 · NS-01 · [摘要](README.md) · [窗口判据](windows.md) · [前次物理分配 (21)–(23)](../drop-reuse-20261226/budget.md)

## 1. 在同一点只扣一次梯度

沿用[窗口稿 (1)](windows.md) 的记号。接上次同一报告的标签 \(U_g\)、原低层比例 \(\rho_{\rm lo}\)、原高层指示 \(\rho_{\rm hi}\) 及覆盖 \(\chi_{\rm cov}\)。按[报告分配 (1)–(3)](../route-audit-20261226/coverage.md)，
\[
 \begin{gathered}
 q=[\min(-U,-U_g)-r^{-2}]_+,\quad
 q_h=[\min(-U,-U_g+N_{\delta r}[g_n])-r^{-2}]_+,\\
 d_m=\min(\rho_{\rm lo},\chi_{\rm cov}),\quad
 \rho=\rho_{\rm lo}+\rho_{\rm hi}\le1,\quad
 Y_x=d_m(q-q_h)_+\Pi,\quad y=\int Y_xd\mu .
 \end{gathered}
\]
\(q_h\) 的下标沿用删标签记号，截断半径为 \(\delta r\)，与剩余时间 \(h=T_*-t\) 分开。高低层不重叠。未匹配率分为四项
\[
 a_1=(1-\rho)q,\quad a_2=\rho_{\rm hi}q,\quad
 a_3=(\rho_{\rm lo}-d_m)q,\quad a_4=d_m\min(q,q_h),\quad
 a_\Sigma=\sum_{i=1}^4a_i=q-d_m(q-q_h)_+ .
 \tag{7}
\]
依次是原报告权外、原高层、低层权超过覆盖的部分、覆盖内删源后仍保留的部分。第一项还包括原区间在按比例分配时未分给最终报告的份额，不能把它称为物理上从未出现过的区域。

令
\[
 g_\nabla=\tfrac34|\nabla W|^2,\quad
 \eta=[a_\Sigma\Pi-g_\nabla]_+,\quad
 \eta_i=(a_i/a_\Sigma)\eta,\qquad
 R(D)=\int_D\eta\,d\mu .
\]
分母零时比值补零。\(R\) 在全域就是前次的 \(R_{\rm rest}\)。选比例只是给出一份可加分配，\(\sum_i\eta_i=\eta\)。改变分配不能增加总量。对单一给定项，若允许同一点的梯度费用在四项间任意分配且不超出各自输入，没用完的费用另留，则可留量的精确区间为
\[
              [(a_i\Pi-g_\nabla)_+,\ \min(a_i\Pi,\eta)] .
\]
证明是将 \(\eta\) 分入总容量 \(a_\Sigma\Pi\) 的四个容器，每项有自己的上限。不同项的单独最大值不能相加。

在 \(f\ne0\) 的点，\(\eta=\Pi[a_\Sigma-3|\nabla\log|f||^2]_+\)。可留量必须满足
\[
  a_\Sigma>3|\nabla\log|f||^2.
 \tag{8}
\]
两向导数都在其中。零旋流点按原式取 \(\eta=0\)。用下面的定义把删源损失及两向耗散折成一个精确比例
\[
 \theta=\frac{\eta}{q\Pi}\ \in[0,1],\qquad
 \eta=\theta q\Pi\le\theta U_-\Pi .
\]

## 2. 从前缀误差回到每一扇晚窗

取 \(u_x=\int(p-Y_x)_+d\mu\)。由[上次 (22)](../drop-reuse-20261226/budget.md) 的逐点证明，对任何可测 \(D\) 有
\[
 0\le\int_D(p-Y_x)_+d\mu-R(D)\le e_g(t)=\|U-U_g\|_\infty.
\]
原标签在块 \(h\in[h_n/4,h_n]\) 上满足
\[
   \int_{I_n} e_g(t)dt\le C\sqrt{\epsilon_n}\longrightarrow0 .
\]
这是[生产标签稿 (3) 的证明](../paired-production-review-20261214/renewal.md) 在取接收概率以前的估计。其输入是标签起点前 \(W_G\le4\epsilon_n h_n^{-3/2}\)，起点后低帽差场的能量与耗散合计 \(O(\epsilon_n h_n^{-3/2})\)，两段分别用时间 Hodge 界 \(C h_n^{3/4}(\sup Y_G\int Z_G)^{1/4}\)，在后一段对差场使用。故每个固定对数长 \(\ell\) 的窗 \(I(s,\ell)=[t(s),t(s+\ell)]\) 至多碰到 \(2+\lceil\ell/\log4\rceil\) 个块，
\[
               \int_{I(s,\ell)}e_gdt=o(1).                       \tag{9}
\]
这一步需要该标签及其前件，单凭全前缀 \(o(S)\) 不能推出 (9)。若改用 \(U_g=U\) 则误差为零，但匹配量也须按实际选用的场另行定义。

## 3. 原纪录上的强制份额

在 \(\mathcal C=\{\mathcal N=M\}\) 上令
\[
 m_x=[\mathcal N'-u_x]_+,\qquad
 m_D=[\mathcal N'-u_x-\int_{D^c}Y_x\,d\mu]_+ .
\]
外部的匹配正输入也全部优先分配给增长，\(m_D\) 是固定这份物理分解下内部至少要承担的份额。由前次 (21)，
\[
 0\le m_D\le m_x\le y,\quad m_D\le\int_DY_xd\mu,\qquad
 F_D=m_D+\min\{\mathcal N'-m_D,R(D)\}.
\]
接触集外令 \(m_D,m_x,F_D=0\)。所有分配只指原积分写法下可分的数量。没有让方程发生真实删源。因为
\((p-Y_x)_++Y_x=\max(p,Y_x)\le U_-\Pi\)，
\[
        M'\le F_D+e_g+\mathbf1_{\mathcal C}\int_{D^c} U_-\Pi\,d\mu .
 \tag{10}
\]
确实，若 \(m_D+R(D)\) 已覆盖 \(\mathcal N'\)，则由定义即得。否则在 \(D\) 内以 \(R(D)+e_g\) 界未匹配收入，在外部用上面的逐点不等式。对 \(D=\{r<R_c\}\)，(5) 的证明也界 (10) 的最后一项。于是[窗口判据 (3)–(6)](windows.md) 对 \(F_D\) 成立，(9) 可吸收到任意 \(\beta>\alpha\) 的余量内。

这里可以先选窗再做报告分配。具体地
\[
 L_c(t)=\mathbf1_{\mathcal C}
       \left[\mathcal N'-b_0(t)-\frac{G_0^2}{c^3h^{5/4}\sqrt V}\right]_+
       \le F_D+e_g .
\]
只用 \(L_c\) 替代 (6) 的 \(J_c\) 仍成立。故首次奇异和 (3) 强迫存在固定 \(\gamma>0\) 及任意晚的窗使 \(\int L_c>(\alpha+\gamma)\ell\)。这些窗与报告选择无关。所有在整窗上定义且满足上述标签估计的分配，充分晚时在同一窗都须有 \(\int F_D>(\alpha+\gamma/2)\ell\)。原来只在特定报告列上成立的其他前件，不因此自动落在这些窗上。

## 4. 让有效半径随剩余比例和旋流变化

有一个更细的选择，只问原物理分配下全域的 \(m_x\)。对于 \(c>0\) 令
\[
 \mathcal A_c(t)=\{r<cE_a^{1/6} h^{5/12}|\Gamma|^{2/3}\theta^{1/3}\},
 \qquad
 F^*_c=m_x+\mathbf1_{\mathcal C}
                     \min\{\mathcal N'-m_x,R(\mathcal A_c)\}.
\]
在集合外
\[
 \frac{\theta^2\Pi}{r^2}=\frac{\theta^2|\Gamma|^4}{Vr^6}
            \le\frac1{c^6 E_a h^{5/2}V}.
\]
因此 \(R(\mathcal A_c^c)\le c^{-3}h^{-5/4}/\sqrt V\)，无需全空间环量上界。仍保留整个 \(m_x\)，因为这里只限制未匹配项。于是
\[
 \boxed{\quad
 \mathbf1_{\mathcal C}[\mathcal N'-c^{-3}h^{-5/4}/\sqrt V]_+
                             \ \le\ F^*_c+e_g .\quad}            \tag{11}
\]
在 (3) 用 \(G_0^2=1\) 计该系数，即 \(C_4[e^{2\alpha\ell}/(dc^3)]^4<3/2\)。若首次奇异，(11) 左边沿任意晚的一列窗积分严格超过 \((\alpha+\gamma)\ell\)，其中 \(\gamma>0\) 可依该解及固定参数。因而如果这些窗上 \(\int m_x\le\beta_0\ell\)，\(0\le\beta_0<\alpha\)，则
\[
 \liminf_{\text{该窗列}}\int_{I(s,\ell)\cap\mathcal C}R(\mathcal A_c)dt
                                      \ge(\alpha+\gamma-\beta_0)\ell .
 \tag{12}
\]
(11) 的左边只用真实四次量，因而即便 \(\mathcal A_c\) 随报告而变，选窗仍不变。不能将 (10) 的 \(m_D\) 直接换到 (11) 来再缩小第一项。

取 \(0<\lambda<\alpha-\beta_0\)，在 (12) 还可只留
\[
 \boxed{\quad
 r<cE_a^{1/6}h^{5/12}|\Gamma|^{2/3}\theta^{1/3},
 \qquad
 a_\Sigma>3|\nabla\log|f||^2+\lambda/h .
 \quad}                                                         \tag{13}
\]
右边下界减去 \(\lambda\ell\)，因为删去部分的密度至多 \(\lambda\Pi/h\)。剩余点同时满足 \(q>\lambda/h\) 和 \(-u^r>1/r+\lambda r/h\)。在[原低层](../signed-low-rate-cells-20261225/proof.md) 上 \(q\le K_{\rm lo}\kappa M_i^2\)，故 \(h\kappa M_i^2>\lambda/K_{\rm lo}\) 也是必要条件。按 (7) 的比例合计，至少一项在子列承担四分之一的剩余下界，未指定是哪一项。

## 5. 可以进一步去掉密度不够高的点

固定 \(A>0\)。在 (12)–(13) 内可再要求
\[
             \Pi>A/h,\qquad \eta>A\{|U|^2+(f/r)^2+|\nabla f|^2\}.
 \tag{14}
\]
删除误差为每个固定长度晚窗 \(o(1)\)。第二项直接用真实黏性耗散的尾部。对第一项，由 \(\eta\le |U|\Pi\)，Cauchy–Schwarz 给绝对误差至多
\[
       \left(\int_{I(s,\ell)}\int U^2d\mu dt\right)^{1/2}\sqrt{A\ell}
           \longrightarrow0 .
\]
固定单位后 \(A\) 带相应量纲。阈值可任意固定，未把它取成任意快发散的函数。这个结论直接用了同一条解上不可重复领取的耗散。它仍允许更小区域上有更高读权。

本页没有把 (12) 无条件化。若 \(m_x\) 已够大，就需要界匹配收入。若 \(m_x\) 不够大，则 (13)–(14) 给出未匹配部分的共同必要条件。任何一种都还缺绝对上界。把 \(m_x\) 送回[修订后的路径表示](../drop-reuse-20261226/radius.md) 也仍需另证适用于这些固定晚窗的误差。
