# 真实净功需要在哪些时间留下多少超额

2026-12-26 · NS-01 · [判断](README.md) · [完整合并](history.md) · [真实耗散](kernel.md) · [短脉冲检验](pulses.md)

## 1. 先抵消，再以同一实际接收归一化

取[式 (9)](history.md) 的完整 \(\mathcal F_T(u)\) 与[式 (12)–(13)](kernel.md) 的 \(Y_T(u),e(u)\)。令
\[
 h(u)=T_*-u,\quad \sigma(u)=\log\frac{T_*-a}{h(u)},\quad S=\sigma(T).
\]
以下各量以 \(\sigma=\sigma(u)\) 为变量。
\[
 Z(\sigma)=h(u)\mathcal D(u),\quad
 y_T(\sigma)=\sqrt{h(u)}Y_T(u),\qquad
 g_T(\sigma)=\frac{\sqrt{h(u)}(\mathcal F_T(u))_+}{Y_T(u)}
             \le C\sqrt{h(u)}e(u).
\]
零分母取零，(13) 保证此处正功为零。\(g_T\) 先对实际空间、全部接收时刻和两个物理项作有符号合计，再取正部。它依赖报告终点。置
\[
 L_T^-=\int_a^T(\mathcal F_T(u))_-du,\qquad
 A_*=\int_a^T\mathcal A(u)du .
\]
由 \(d\sigma=du/h(u)\)，在[原必要报告](../joint-quartic-reception-20261225/proof.md) 的同一列 \(T\uparrow T_*\) 上
\[
 \int_0^S g_T y_T d\sigma - L_T^--A_*-\tfrac34\int_0^S Z\,d\sigma
                       \ge(1/8-o(1))S .                           \tag{15}
\]
下文只需原必要增长沿一列终点成立。所有上界则对任意正规前缀成立。

## 2. 保留确切的滞后长度

设 \(s=\sigma(t)-\sigma(u)\)。因 \(t-u=h(u)(1-e^{-s})\)，
\[
 y_T(\sigma)=\int_0^{S-\sigma}K_{Z(\sigma+s)}(s)\,ds,\qquad
 K_z(s)=\min\left\{\frac{e^{-s}}{(1-e^{-s})^{3/2}},
                          \frac{z}{\sqrt{1-e^{-s}}}\right\}.        \tag{16}
\]
对固定 \(z\ge0\)，这个核非负且非增。令 \(\phi(z)=\int_0^\infty K_z(s)ds\)。作 \(x=e^s-1\) 代换并在 \(x=1/z\) 分开，得到
\[
 \phi(z)=\int_0^\infty\frac{\min(x^{-3/2},z x^{-1/2})}{\sqrt{1+x}}dx
    =2z\,\operatorname{arsinh}(1/\sqrt z)+2(\sqrt{1+z}-1)
    \le4\sqrt z.                                                   \tag{17}
\]
\(\phi(0)=0\)，最后一步丢掉分母即可。由 \(\phi'(z)=2\operatorname{arsinh}(1/\sqrt z)\)，对 \(\alpha,\beta>0\) 有
\[
 \sup_{z\ge0}\{\alpha\phi(z)-\beta z\}
     =\frac{4\alpha}{e^{\beta/\alpha}-1}=:c(\alpha,\beta) .        \tag{18}
\]
取等点 \(z=\sinh^{-2}(\beta/(2\alpha))\)。由 Tonelli 换到接收时刻，\(\int_0^S y_T\le\int_0^S\phi(Z)\)。因此
\[
 \int_0^S \min(g_T,\alpha)y_T
      \le c(\alpha,\beta)S+\beta\int_0^S Z .
\]
这一次控制了所有时间的低读数，也扣掉高读数中从零到阈值的那一段。

## 3. 一个全前缀必要条件

取 \(\alpha=1/16,\ \beta=1/4\)，则 \(c=1/(4(e^4-1))<1/128\)。记 \(p_T=(g_T-1/16)_+\)。代入 (15) 得
\[
 \boxed{\quad
 \int_0^S p_Ty_Td\sigma-L_T^--A_*-\tfrac12\int_0^S Z\,d\sigma
                       \ge (15/128-o(1))S .
 \quad}                                                          \tag{19}
\]
左侧第一项也可写成
\[
 \int_a^T\left(\mathcal F_T(u)-\frac{Y_T(u)}{16\sqrt{h(u)}}\right)_+du .
\]
这份预算约束全场合并后的净功。它从原 \(1/8\) 重算，不与[前稿旧源筛选的 \(5/64\)](../signed-reception-20261226/shared.md) 相减或并用。\(1/16\) 是这份证明选定的截断，与物理常数 \(C\) 无关。若换成对 \(e\) 的阈值则必须带上 \(C\)。

## 4. 仅有孤立峰值还缺什么

对非负 \(p\in L^2(0,S)\)，向外延零，令 \(M^-p(\xi)\) 为以 \(\xi\) 结束的所有区间上的最大平均。对固定接收时刻 \(\xi\)，(16) 中 \(K_{Z(\xi)}\) 非增，逐层按区间积分可得
\[
 \int_0^S p\,y_T
   \le\int_0^S M^-p(\xi)\,\phi(Z(\xi))d\xi
   \le8\|p\|_2\left(\int_0^S Z\right)^{1/2}.                      \tag{20}
\]
最后用 (17) 和 \(\|M^-p\|_2\le2\|p\|_2\)。为自足，固定 \(\lambda>0\)，
\(M^-p>\lambda\) 恰在原函数 \(F(x)=\int_0^x(p-\lambda)\) 高于其此前最小值的开区间中。在每个分支左端与右端 \(F\) 相等，若只取到 \(S\) 则右端可更高。因此在 \((0,S)\) 上 \(\lambda|\{M^-p>\lambda\}|\le\int_{\{M^-p>\lambda\}}p\)。从零到截断高度积分，得截断最大函数的平方积分至多为它与 \(p\) 的内积的两倍。用 Cauchy–Schwarz 再放宽截断即可。

将 (20) 用于 (19)，最大化 \(8\|p_T\|_2 x-x^2/2\) 得
\[
 \boxed{\qquad
 32\int_0^S (g_T-1/16)_+^2\,d\sigma
       \ge (15/128-o(1))S+L_T^-+A_* .
 \qquad}                                                         \tag{21}
\]
特别地，归一化净功超额的平方积分至少须有 \(15/4096\) 的对数增长斜率。由 (13)，
\[
 32\int_a^T\left(C e(u)-\frac1{16\sqrt{h(u)}}\right)_+^2du
       \ge (15/128-o(1))S+L_T^-+A_* .
\]
换回 \(e\) 后失去了真实正负抵消，估计较宽。已知有限的是 \(\int e\,du\)，这与超额平方积分发散相容。这里的新增检验重点是用原解先合计正负后得到的 \(g_T\) 计算 (19)–(21)，没有主张仅靠速度范数的条件具有文献首创性。

若 \(g_T\le M\) 一致成立且 \(M>1/16\)，在必要报告上 \(\{g_T>1/16\}\) 的对数时间占比至少为 \((15/4096-o(1))/(M-1/16)^2\)。若 \(M\le1/16\) 已矛盾。没有一致上界时，不能推出正占比，也不能把不同终点所选的时间集合拼成一条在线策略。[脉冲对照](pulses.md) 说明这一点。
