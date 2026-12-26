# 限额行是否必须承担匹配下降

2026-12-26 · NS-01 · [分账](split.md) · [全路径估计](test.md) · [密集接收](dense.md) · [摘要](README.md)

本稿只在上述原有前件下使用 \(Y_{\rm lo}\ge c_\beta' B\)。实际解是否有首次奇异、是否落入这些前件，均未证明。

## 1. 稀疏接收只留下哪两批有符号贡献

固定
\[
 \sigma=\kappa\mathcal L^4,\quad
 \mathcal A_{\rm sp}=\{\xi:m_R(t)\le\sigma\},\quad
 \mathcal A_{\rm den}=\{\xi:m_R(t)>\sigma\}.
\]
\(\mathcal A_{\rm sp}\) 只按[实际接收量 (7)](test.md) 选一次，不依赖哪一端越限。对每一端设
\[
 A_{\rm eff}=E/2+\Delta_+,\qquad
 \Delta=\log(V(v)/V(t)),\qquad A_*=2L-14\log\mathcal L .
\]
正部只在定义较宽的路径集合时使用。有符号积分内的归一化仍是 \(e^{\Delta/2}\)。按[单端和 (6)](split.md) 记
\[
 \begin{split}
 P_{\rm fast}&=P_{\mathcal A_{\rm sp}}
                  [\,A_{\rm eff}>A_*,\ E>3L\,],\\
 P_{\rm drop}&=P_{\mathcal A_{\rm sp}}
                  [\,A_{\rm eff}>A_*,\ E\le3L\,].
 \end{split}
\]
第二部分必有 \(\Delta>L/2-14\log\mathcal L\)。同一对若一端属于前者、另一端属于后者，仍各保留其原来的正负号。两个数均不预设为正。

**结论。** 在每份充分晚的报告上有
\[
 \boxed{\begin{split}
 Y_{\rm lo}(\mathcal A_{\rm sp})&=P_{\rm fast}+P_{\rm drop}+o(B),\\
 Y_{\rm lo}&\le
    \underbrace{\tfrac{17}9\Sigma+9G_r+\tfrac43G_z}_{J_0}
      +P_{\rm fast}+P_{\rm drop}+o(B).
 \end{split}}                                                    \tag{19}
\]
这里 \(\Sigma\) 是同半径未用额，\(G_r,G_z\) 为四次量归一化后的两向梯度费用。第二式是对合计后匹配下降的上界，不单独给密集区内任一有符号分量上界。

**证明。** 在[删除界 (11)–(14)](test.md) 中选 \(s=\log\mathcal L\)。对任一未标出的端，稀疏条件使 (14) 第一行右边至少为 \(2L-6\log\mathcal L+D_x+H-C\)。其左边至多为
\[
                 A_{\rm eff}+7\log(2+A_{\rm eff})+C .
\]
这是因为 \(E\le2 A_{\rm eff}\)，且 \(-y+2\log(1+y)\) 在 \(y\ge0\) 上有界。若 \(A_{\rm eff}\le A_*\)，则这个上界至多 \(2L-7\log\mathcal L+C\)，充分晚时矛盾。故删去所有这样的端，连绝对误差也至多 \(C\delta\sqrt{B G_z}/\mathcal L\)。由[逐点换权 (3)–(4)](split.md) 得第一式。[密集估计 (17)](dense.md) 的离散误差为 \(O(B/\mathcal L)\)，得第二式。常数 14 仅用于留出对数余量，未优化。分割点 \(3L\) 也可换成固定 \(\xi_0 L,\ 2<\xi_0<4\)，相应的回落门改为 \((2-\xi_0/2)L-14\log\mathcal L\)。

**能推出的结论。**

* 若 \(Y_{\rm lo}(\mathcal A_{\rm sp})\ge c B\)，两项之和至少为 \((c-o(1))B\)。一个充分条件是沿某子列 \(Y_{\rm lo}-J_0\ge cB\)。至少一项在进一步子列承担固定正份额，另一项仍保留符号。
* 在稀疏区若 \(|\Delta|=o(L)\) 一致，要留下有意义的贡献就需 \(E\ge(4-o(1))L\)。这是路径删除的意义，未断言每条实际轨道都满足这个下界。
* 原 \(K=(2+\epsilon_T)L,\ K'=K+\ell_T\) 及 \(|\Delta|\le\epsilon_T L\) 的受测端都满足 \(A_{\rm eff}\le(1+o(1))L\)。因此在稀疏区，\(00,01,11\) 三个同档整对、\(02,12\) 中受限的那一端，连取绝对值的合计都是 \(o(B)\)。包括旧 \(01\) 的靠近、远离和相消后子项。对 \(02,12\) 的另一个端没有这一结论。
* 对 \(P_{\rm drop}\) 中的任何一条保留历史，即使 \(E\) 不大，仍有 \(V(v)/V(t)>\kappa^{-1/2}\mathcal L^{-14}\)。对内部互不相交的此类时间段，按[回落 (S1)](../route-audit-20261226/scale.md)，每段至少需要 \((L/2-14\log\mathcal L-\log(4/3))/36\) 的净反向功加四分之三梯度费用。只有实际不交时才能累计，不能把每个出生都计一次。

## 2. 不预设 \(J_0\) 小时的两种检查

**局部检查。** 改用 \(\sigma=\kappa^\alpha,\ 0<\alpha<1\)。重复上面证明，稀疏区可将 \(A_*\) 改为
\[
              (1+\alpha)L-10\log\mathcal L ,
\]
因为现在 (14) 第一行右边至少 \((1+\alpha)L-2\log\mathcal L-C\)。(17) 的误差仍为 \(o(B)\)。于是对每个固定 \(\alpha\)，每份充分晚的报告至少发生一项：

1. 有至少 \(c_\beta'B/2\) 的匹配下降落在该密集区，每次此类读取有[密集稿 §4](dense.md) 的同档、相近四次量接收要求，至少 \(c\kappa^{-2+\alpha}\) 个不同原段。若 \(\alpha<1/2\)，相应窗口还须付出 (18) 的发散抵消量。
2. 其余稀疏区至少需 \((c_\beta'/2-o(1))B\) 的有效有符号贡献，来自 \(A_{\rm eff}>(1+\alpha)L-10\log\mathcal L\) 的端。

这两项允许共存。它们按匹配下降分区，未将某个大正分量和相伴的大负分量分别算作两份下降。

**全局检查。** 若 \(Z\ge B^{2+\nu}\)，其中 \(\nu>0\) 固定，则 \(\log B\le L/(1+\nu)\)。由 \(M_0\le C\kappa B\) 及 (14) 第二行，对整个入口可删除
\[
 A_{\rm eff}\le \left(1+\frac{\nu}{1+\nu}\right)L-6\log\mathcal L .
 \tag{20}
\]
证明同上，仅有 \(3\log(2+E)\) 的损失，取 \(s=\log\mathcal L\)。剩余端的有符号和至少为 \((c_\beta'-o(1))B\)。上次只在此尺度上压低了一条限额行，本式对所有行的各端统一判别，允许四次量比任意变化，没有使用 \(J_0=o(B)\)。没有证明报告必满足这个增长条件。

## 3. 若旧行仍然很大，要求多少实际重复接收

本节不假定密集区内各行互不抵消。给任一只读 \(E\le K'\) 和 \(|\Delta|\le\epsilon_T L\) 的端集合（可再加另一端条件），令 \(P_{\rm cap}^{\rm abs}\) 是其绝对包络。允许两端一起算，也控制旧行相消后的指定端。沿[原传播权 (R1)–(R6)](../signed-reuse-20261225/reuse.md)，令
\[
 \Lambda=(3\epsilon_T L+\ell_T)/4,\qquad
 \mathcal C_{\rm time}=\sum_R\int_a^T b_R(t)m_R(t)\,\frac{dt}{R^2}.
\]
这个量由 (7) 展开就是同档、相近四次量、时间差不超过 \(h_R\) 的实际读取权两两相乘后合计，包含两个次序。它只作必要条件。则
\[
 \boxed{\quad
 P_{\rm cap}^{\rm abs}
 \le C\delta e^\Lambda
 \left[\frac{G_z}{\kappa}
   \min\left\{\sum_R\int b_R(t)^2\frac{dt}{R^2},\
      \mathcal L(1+\epsilon_T L)\mathcal C_{\rm time}\right\}
 \right]^{1/2}.
 \quad}                                                          \tag{21}
\]
若 \(P_{\rm cap}^{\rm abs}\ge cB\)，还须有
\[
 \frac{\mathcal C_{\rm time}}{\kappa B}
 \ \ge\
 \frac{c' e^{-2\Lambda}}{\delta^2\mathcal L(1+\epsilon_T L)}
                         \frac{B}{G_z}.
 \tag{22}
\]
由 \(G_z\le B\) 和 \(\Lambda=o(L)\)，左侧不能以任何固定正幂的 \(\kappa\) 衰减。在 \(G_z=0\) 时原端读数全零，无需相除。仅有大包络或大重复量都不足以证明旧行有正份额。

**证明。** 对原四项检验已通过且在核支撑上的受限端，有 \(r'/R=\kappa^{1+o(1)}\) 一致。这来自[临界时钟 (7)](../outward-source-return-20261225/proof.md) 的证明，因为 \(K'=2L+o(L)\)；若不一致可取一列失败端直接应用该证明。故固定 \(v,r'\) 至多 \(C\mathcal L\) 个半径档。写
\[
 y=E/4,\quad D_x=y-x,\quad W_0=e^{y-K'/4-D_x}\mathbf1_{y\le K'/4}.
\]
有 \(e^{x+\Delta/2}\mathbf1_{E\le K'}\le\kappa^{-1/2}e^\Lambda W_0\) 于四次量带内，且 \(W_0\le1\)。两个方向上 \(y,D_x\) 单调增加，沿延长方向 \(dQ\le2(dy+dD_x)\)，故 \(\int W_0\,dQ\le4\)。这给原双向估计，带入[核输入 (8)](test.md) 即得第一界。

第二界在[全路径稿 §4](test.md) 同一处作 Cauchy–Schwarz。平方后前向第一因子用
\[
             W_0\,\frac{b_R(t)}{m_R(t)R_t^2}.
\]
由 \(W_0\le1\)，固定档按 \(\Delta\) 的单位区间分组，与 (10) 同理每组至多四，组数至多 \(C(1+\epsilon_T L)\)。合计所有档至多 \(C\mathcal L(1+\epsilon_T L)\)。反向第二因子用 \(W_0\)，仍有四的时钟上界，终端输入的平方合计变成
\[
 \sum_R\int\frac{m_R(t)}{b_R(t)}
                   \|p\,g^*_{R,t}\|_2^2dt
 \le C\delta^2\mathcal C_{\rm time}.
\]
同一次端点换元和 \(G_z\) 配对给 (21)。只对原受限端使用半径限制，未扩大到任意越限的另一端。

## 4. 本轮能否判定旧行必需

在稀疏区，旧行不能承担固定份额。在 (20) 的增长情形，这条结论覆盖整个入口。在其他情形，旧行若大则 (22) 必须通过，但还没有证明这样的重复一定存在或一定不可能。即使证明整个限额部分大，也要分开原 \(00,01,11\) 等行，才能指定旧 \(01\) 行。

(19) 不能把 \(J_0\) 当作已吸收的小量，也不能把 \(Y_{\rm lo}\) 提升为整个 \(X\)。对 \(\mathfrak D_{\rm lo}-Y_{\rm lo}\)、高层、外带以外、缺少原删源前件的情形，及 \(P_{\rm fast}\) 与 \(P_{\rm drop}\) 相消后的上界均有未结义务。
