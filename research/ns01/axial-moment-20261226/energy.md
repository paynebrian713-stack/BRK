# 同一段里，近期径向作用不足还要付多少动能

2026-12-26 · NS-01 · [判断](README.md) · [时窗估计](renewal.md) · [径向配对](shear.md)

## 1. 在原历史上调节回看长度

沿用 [原档和环带](moment.md) 以及 (18) 的受测子族。固定一份报告，设各段的 \(\eta_J=\sigma/d\) 具有共同上界 \(\eta=\eta(T)\to0\)。对这份报告任取一个数
\[
 1\le k\le\eta^{-2/5},\qquad \theta=k\eta^2,\quad h_J=\theta\ell_J .
\]
\(k\) 可随报告改变。记 \(\mathcal R_J(k)\) 为 [式 (22)](shear.md) 在 \(Q=0,\ H_0=h_J\) 下对 \(t\in I_l,\ w\in[t-h_J,t]\) 的积分。它保留完整极内圈核与原接收差的符号。若 \(\eta_J=\eta\)，由 (2) 有 \(h_J\le k\sigma^2/c_A\)。若只知 \(\eta_J\le\eta\)，则该上界中的半径应为 \(\eta d\)。

设 \(R_c=2\sigma+16\sqrt{h_J\log(e/h_J)}\)，置
\[
 \begin{split}
 u'_J&=\min\{u,\max(s+h_J,u-h_J)\},\\
 e_J&=\frac{1}{\lambda\ell_J}\int_s^{u'_J}
                      \int_{\rho<R_c}\omega^2d\mu dt,\qquad
 q_J^e=\frac{1}{\lambda\ell_J}\int_{I_e}V dt .
 \end{split}
\]
早段 \(I_e\) 与回移后的晚段 \(I_l-h_J\) 均在 \([s,u'_J]\) 中，忽略端点。若 \(u-s\ge2h_J\)，则 \(u'_J=u-h_J\)，下面测到的动能代价已经在最后一个回看窗之前发生。短段不作这个推断。

## 2. 单段下界

从 [式 (18) 的证明](renewal.md) 在相加之前保留每段的量，得
\[
 \boxed{\quad
 \frac{|C_0-\mathcal R_J(k)|}{\lambda}
 \le o(1)+C_A'\eta^2\sqrt{e_J}
                \left(\sqrt{q_J^e}+k^{-1}\sqrt{q_J}\right).
 \quad}                                                           \tag{23}
\]
这里 \(o(1)\) 在去掉合计 \(o(X)\) 权重的分量后一致成立。具体地，早段核界给
\(C_a\eta^2d^{-2}\lambda\ell_J\sqrt{e_Jq_J^e}\)，由 (2) 即得第一项。晚段回移的旧数据在本段自己的 \(R_c\) 内给
\(C_a\eta^4 h_J^{-1}\lambda\ell_J\sqrt{e_Jq_J}\)。
外部高斯尾在 \(R_c\) 处已足够，(10)、(13) 和 [剪切过渡区](shear.md) 的误差合并为上述 \(o(1)\)。这一步未把两个时间集的涡量积分相加，也未假定 \(I_l\) 非空。

假定同一批分量既有 \(C_0\ge\gamma\lambda\)，又有 \(\mathcal R_J(k)\le\gamma\lambda/2\)，其 \(Z_J\) 合计至少为 \(\delta X\)，其中 \(\gamma,\delta>0\) 固定。由 (2) 及 (18) 证明里的早段估计，
\[
  \sum Z_Jq_J\le32X,\qquad
  \sum Z_Jq_J^e\le16\sum_J\lambda\int_{I_e}Vdt\le16\sqrt\theta X .
\]
删去 \(q_J>128/\delta\) 或 \(q_J^e>128\sqrt\theta/\delta\) 的分量，再除掉 (23) 的例外，仍有至少 \(\delta X/2\) 的权重。因
\(k\theta^{1/4}=k^{5/4}\eta^{1/2}\le1\)，对剩下的每一段，
\[
 e_J\ge c_{A,\gamma,\delta}k^2\eta^{-4}.                           \tag{24}
\]
这给出一组可检验的要求。取固定 \(k\) 时，时长是 \(\eta^2\ell_J\) 的固定倍数。取 \(k=\eta^{-2/5}\) 时，时长为 \(\eta^{8/5}\ell_J\)，所需放大达到 \(\eta^{-24/5}\)。

## 3. 将代价落到同一条子午动能曲线

记 \(K_B(t)=\|v e_r+b e_z\|_{2,\mu}^2\)。[子午动能式 (15)](../annular-hodge-20261226/history.md) 使用的微分不等式是
\(K_B'+Y\le V\)，因 \(\|v/r\|_{2,\mu}^2\le Y\)。在刚才同一批段上，
\[
 \boxed{\quad
 K_B(s)-K_B(u'_J)
   \ \ge\ \lambda\ell_J(e_J-q_J)
   \ \ge\ c'_{A,\gamma,\delta}\lambda\ell_J k^2\eta^{-4}.
 \quad}                                                           \tag{25}
\]
对充分晚的报告成立。换成 \(u\) 也成立，因为从 \(s\) 一直积到 \(u\) 时，全部旋流输入仍由 \(q_J\lambda\ell_J\) 控制。绝不能把这两笔下降相加。跨层只能用 \(\sum_{J\ni t}\lambda\le2V(t)\) 等已有重叠界，或另选不交时间。

一个反向用法如下。若在权重至少 \(\delta X\) 的分量上，实际 \(C_0\ge\gamma\lambda\) 且
\[
       K_B(s)-K_B(u)\le L\lambda\ell_J\eta^{-4}
\]
对固定 \(L>0\) 成立，则可取一个与报告无关的充分大 \(k=k(A,\gamma,\delta,L)\)，令其中至少 \(\delta X/2\) 的权重满足 \(\mathcal R_J(k)>\gamma\lambda/2\)。否则以 \(\delta/2\) 在不足的分量上用 (25)，取 \(c'_{A,\gamma,\delta/2}k^2>L\) 即矛盾。这里的 \(k\) 也可依赖固定父解。只对实际选择的这个回看长度作断言，有符号积分无须随时长单调。

因此，若动能下降只达到[上轮量级](../annular-hodge-20261226/history.md)，在共同半径比 \(\eta_J=\eta\) 下，径向作用必须在同一段内、至多常数倍的 \(\sigma^2\) 时间内留下正功。这是条件必要性。并未证明动能下降存在上述上界。即使 (25) 很大，\(\lambda\ell_J\) 仍可很小，且不同段能重叠。还不能由此推出能量矛盾、不同来源轮换或无限次独立付费。
