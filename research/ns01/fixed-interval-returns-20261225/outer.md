# 最外一档的间隔若失去正功，是否真要出现反向流

接[主稿 (1)–(16)](proof.md)。本节另加一条范围条件，所有常数可依这条条件改变。在同一列报告上，假设仅取
\[
     0<a\le \kappa r M_i\le b'<\infty
     \tag{O1}
\]
的入选区间，低层余额仍至少是 \(dB\)。这里 \(a\) 只充当固定带的下端点。并未证明有这样一档。因 \(r/R_i\ge a/\sqrt\kappa\to\infty\)，充分晚可用主稿 (10) 的完整 \(\beta=1\)。按固定带结论，端点对长度与 \(\kappa r\) 可比，每个 \(Q\) 中有 \(cm\) 次回访，配成的相邻有效回访对之间至多隔固定个数的原段。

## 1. 两次访问之间的角向价格

沿用主稿选出的端点对 \(P=[z_-,z_+]\) 和不交回访配对 \(i<j\)。下文把 \(Q,r,P,i,j\) 一起称为一次配对。对配对族的大小按
\[
 \mathcal M(\mathcal A)=
 \sum_Q\int r\,dr\,d\omega\ \Lambda_r(P)
       \sum_{(i,j)}\mathbf1_{\mathcal A}(Q,r,P,i,j)
\]
计算。由主稿 (12)–(14) 和配对选取，全部配对的 \(\mathcal M\) 介于 \(cZ\) 和 \(CZ\) 之间。同一物理点的覆盖权上界为固定 \(C\)，这里没有 \(L_\kappa\) 损失。

对 \(i\le k\le j\)，有 \(M_k\asymp M_i\)。上界由 \(M_{h+1}\le2M_h\) 有界次迭代，下界由 \(M_j\asymp M_i\) 和从 \(k\) 到 \(j\) 的同一上界推出，不假设每步下降受控。因此
\[
 |V_{ij}|\le C/M_i^2,\qquad
 1/r\le C\kappa M_k,\qquad |u^r(t)|\le C M_i
 \quad(t\in J_k).
 \tag{O2}
\]
标出每次配对的总比较误差
\[
 E_{ij}=\int_{V_{ij}}\int_P
 \left[\frac{|u^r|}r(\Pi_t-\Lambda_Q)+\frac{\Pi_t}{r^2}\right]dzdt .
\]
用主稿 (6)、(12)、(O2)，先按实际时空点换序，注意这里积分只用 \(r\,dr\,d\omega\)，没有另乘 \(\Lambda_r(P)\)。得到
\[
 \sum_Q\int r\,dr\,d\omega\sum_{(i,j)} E_{ij}
 \le C(\epsilon+\kappa)\kappa Z.
 \tag{O3}
\]
其中角向项单独只需 \(C\kappa^2 Z=o(B)\)。因为任一原段 \(J_k\) 上，被读取处 \(r^{-2}\le C\kappa^2 M_k^2\)，概率质量为一。密度差一项每刻至多 \(C\kappa M_k^2\epsilon\)。

记 \(h_0=c_8/2>0\) 为主稿每次访问给的系数。令 \(m_P=\Lambda_r(P)>0\)，只留
\(E_{ij}\le(h_0/16)\kappa m_P\) 的配对。由 (O3)，损失的 \(\mathcal M\) 至多 \(C(\epsilon+\kappa)Z\)。可以在主稿一开始就进一步减小 \(\epsilon\)，保证余下配对的 \(\mathcal M\ge c'Z\)。选取次序没有循环。主稿的单位组下界 \(d_1\)、端点族常数、有效访问阈值和距离常数先固定，满足 \(Kc_0\epsilon\le d_1/8\) 后上述常数对更小的 \(\epsilon\) 一致。缩小 \(\epsilon\) 之后再选组长系数 \(\delta\)，组数与组长的乘积仍与 \(Z\) 同阶。

## 2. 截到两个真正在向内的时刻

在每个留下的配对中，固定原来同一份密度，取真实向内速度的区间平均
\[
 U_P(t)=m_P^{-1}\int_P(-u^r(t,r,z))\Lambda_Q(r,z)dz .
\]
这是连续函数。由主稿 (10) 和 \(-u^r\ge v\)，对 \(k=i,j\) 都有
\[
 \int_{\mathcal T_k} U_P(t)/r\,dt
       \ge (15h_0/16)\kappa .
 \tag{O4}
\]
不需要在这里将高源和真实场的差再付一遍。选固定小 \(\theta>0\)，使 \(|V_{ij}|\theta M_i/r\le h_0\kappa/8\)，按 (O2) 可以统一选取。令 \(A_k=\mathcal T_k\cap\{U_P\ge\theta M_i\}\)，则
\(\int_{A_k} U_P/r\,dt\ge 3h_0\kappa/4\)。
两集均有正长度。令 \(s_-=\operatorname{ess\,inf}A_i,\ s_+=\operatorname{ess\,sup}A_j\)。在 \(L=[s_-,s_+]\) 两端都有 \(U_P\ge\theta M_i\)。这样，间隔中的可能反号不能躲到第一次向内之前或最后一次向内之后。

## 3. 三种可逐项检验的结果

定义用真实速度、实际密度和原轴向梯度份额的局部读数
\[
 T_L=\int_L\int_P(-u^r/r-r^{-2})\Pi_t dzdt,\qquad
 A_L=\frac14\int_L\int_P|\partial_zW|^2dzdt,\qquad
 H=h_0\kappa m_P.
\]
按以下顺序分为三类。

1. \(T_L-A_L\ge H/4\)。整个间隔有正读数，包括完整角向黏性和指定轴向梯度。
2. 第一类不成立但 \(A_L\ge H/4\)。该区间至少需要列出的原轴向梯度。这里只说明其数值，不能把它当作新增耗散或断言它是唯一抵消原因。
3. 前两类都不成立。这时 \(T_L<H/2\)，真实速度在固定密度下的轴段平均必有一次向内、向外、再向内的变化。

第三类的证明如下。由 \(E_{ij}\le H/16\)，可在 \(L\) 上取相同上界，故
\[
 m_P\int_L U_P/r\,dt \le T_L+H/16<9H/16.
\]
两份 \(A_i,A_j\) 的正贡献合计至少 \(3H/2\)，于是
\[
 m_P\int_{L\setminus(A_i\cup A_j)}(-U_P)_+/r\,dt\ge15H/16.
 \tag{O5}
\]
由 (O1)–(O2)，存在固定 \(c'>0\)，使 \(U_P\le-c'M_i\) 的时间长度至少 \(c'/M_i^2\)。确实，(O5) 给负部速度积分至少 \(c/M_i\)，其时间范围至多 \(C/M_i^2\) 且速度至多 \(CM_i\)，截去低于充分小固定比例的部分即可。两端为正，反向时刻严格在其间。这里变化的是固定半径、固定轴段、固定空间权下的真实平均速度，不保证同一质点反向。

三类中至少一类的 \(\mathcal M\) 为 \(Z\) 量级。若第三类达到这一量级，(O5) 先用
\(m_P(-U_P)_+\le\int_P(u^r)_+\Lambda_Qdz\le\int_P(u^r)_+\Pi_t dz\)，再按主稿 (12) 的固定带覆盖权换序，得到
\[
 \int_a^T\int \omega_{\rm rev}\,(u^r)_+/r\,d\pi_tdt\ge c'' B,\qquad
                  0\le\omega_{\rm rev}\le1 .
 \tag{O6}
\]
只有第三类的反向间隔被读取。前两类分别可得同量级的带权有符号读数或已有梯度下界。各类的读数不能相加当作三笔收入。

(O3)–(O6) 缩小了要检验的范围。尚不能确定三类中的哪一类占主要份额，也没有证明 (O1)。即便反向流累计达到 \(B\) 量级，此项也可能早已参与原有符号抵消。下一项应直接把这些反向区域与原来的 \(n_j^*\)、\(K_j^c\) 和未通过接收门的正功逐点对照，再判断是否确有尚未使用的余量。
