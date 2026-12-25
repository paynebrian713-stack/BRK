# 哪些分离消耗新的变化量，哪些回访共用同一段历史

沿用[主稿](proof.md) 和[比较稿](comparison.md)。本稿的计数均对固定出生、固定两端和同一布朗运动的整段前史进行。最后才合并原覆盖。

## 1. 两端的适用性要分别检查

由 \(I_i=x_i+Q_i\le\sqrt{E_iQ_i}\) 和 (1) 有
\[
            (\sqrt{Q_i}-\sqrt{E_i}/2)^2\le{\cal D}_i,\qquad
                     Q_i\le E_i/2+2{\cal D}_i .                   \tag{D1}
\]
若 \(E_i\le K'\) 且该端通过[原四行检验第一行](../outward-source-return-20261225/proof.md)，则
\[
    x_i+Q_i/\mathcal L+\tfrac12\log(V(v)/V(t))> L/2-2\log\mathcal L .
\]
用 \(x_i=E_i/4-{\cal D}_i\)、(D1) 和报告的四次量比条件，得
\[
 (1-2/\mathcal L){\cal D}_i
 \le (3\epsilon_T L+\ell_T)/4+2\log\mathcal L+K'/(2\mathcal L).
\]
故充分晚时 \({\cal D}_i\le64H_0\)。还得 \(E_i=2L+O(H_0)\)，从而 \(Q_i=(1/2+o(1))L\)。不要求两端同时通过时，仍有 \({\cal D}_i\le64H_0,\ E_i\le K'\) 推出 \(Q_i\le CL\)。

若 (2) 成立但某端 \({\cal D}_i>64H_0\)，这一端原 \(\mathcal P_i\) 必未通过。当它是超限端时，\(C=0\)，而 \(A\) 可以保留。不能由该端权重小推断 \(A-C\) 小。因而对完整读数，(3) 的新限制只用于两端偏差都受控的部分。

## 2. 持续时间和指数差的总变差

在两端偏差都受控且未触发 (C6) 例外时，令 \(p_0=1/12\)。由 \(0\le1-\operatorname{sech} z\le y\le2\)，
\[
 J_r\le2^{1-p_0}Y_0(t),\qquad
 \int_v^t \mathbf1_{|z|\ge\rho}\,dq
   \le(1-\operatorname{sech}\rho)^{-p_0}Y_0(t).
\]
由 \(m^2\le2y\) 有 \(|m|\le C y^{p_0}\)。使用 (C1) 中不带噪声的指数等式，
\[
 \begin{split}
 {\rm Var}_{[v,t]}(x_p-x_f)
    &\le\int_v^t|m|\,dq+\int_v^t|dF|\\
    &\le C Y_0(t)+2\sqrt{q(t){\cal D}(t)}+{\cal D}(t)
     \le C' B_0.                                                 \tag{D2}
 \end{split}
\]
这控制整条时间线上的总变差，任意不交时段内新增加的正变化之和亦受同一上界控制。若指定每次指数重新增加至少 \(\rho>0\)，不交的这种时段至多 \(C'B_0/\rho\) 个。对饱和因子 \((1-e^{-(x_p-x_f)})_+\) 同样成立，因为它关于指数差是一阶 Lipschitz 的。若该因子一直维持某个正值，则每次读取都无需产生这样的增量。

## 3. 完整分离再靠近的次数

只靠占用时间的上界不能控制非常快的往返。固定 \(\rho>0\)，从第一次 \(|z|=\rho\) 开始，记录此时的符号 \(\sigma\)，直到第一次回到 \(|z|=\rho/2\) 结束。下一次达到 \(|z|=\rho\) 时重新开始。以 \(N_\rho(u)\) 计已完整结束的次数。由连续性，在正规紧前缀上固定幅值的完整往返次数有限。

定义可预测过程 \(h\)，在每个上述左开右闭的回落时段取 \(-\sigma\)，其余取零。只在最近一次完整回落的结束时刻 \(u_*\le t\) 结算，若无完整回落结论直接成立。路径上
\[
  (\rho/2)N_\rho(t)=\int_v^{u_*}h\,dz
     \le 2\int_v^t\mathbf1_{|z|\ge\rho/2}\,dq+
              \int_v^t|dF|+\sup_{v\le u\le t}\int_v^u h\,dN .      \tag{D3}
\]
没有把依赖未来的最后一次回落当成停止时刻。先估计局部鞅整个运行上确界。因 \(\langle\int h\,dN\rangle\le 2\int y\,dq\le C Y_0\)，与 (C6) 同样的指数停止给出，除了概率至多 \(e^{-c B_0}\) 的事件，所有 \(u\) 上 \(\int_v^u h\,dN\le C Y_0(u)+B_0\)。结合 §2，\(N_\rho(t)\le C_\rho B_0\)。这里只同时处理任意一个预先固定的 \(\rho\)，未对随报告任意缩小的振幅声称同一比例界。

## 4. 小概率如何返回原有符号读数

在[上稿 (B2)](../critical-cap-crossing-20261225/bounds.md) 的记号下，令
\[
 {\cal R}(F)=\frac1{r'}\sum_{\lambda_R<\lambda}\sum_j
       \int_v^T c_{R,j}\sqrt{V(v)/V(t)}\,\mathbb E[F]dt,\qquad
 \|F\|_{\rm pair}^2=\int\sum\frac{{\cal R}(|F|)^2}
              {|\partial_z W(v,r',z_-)|+|\partial_z W(v,r',z_+)|}\,d\vartheta ,
 \quad d\vartheta=r'dr'\,dv\,d\lambda .
\]
\(\mathcal N(F)\le\sqrt B\|F\|_{\rm pair}\)。用 \(c_{R,j}\) 时包括[上稿 (1)](../critical-cap-crossing-20261225/proof.md) 的确定半径档。固定 \(r'\) 至多 \(C\mathcal L\) 个 \(R\)，每档时间长度至多 \(3\mathcal L^3R^2\)，每时刻至多三格。终端输入满足
\[
      \sum_{R,j}\int R^2\|g_{t,R,j}\|_2^2dt\le C\kappa B .         \tag{D4}
\]
令 \(\mathcal B\) 为 (C6)、(D3) 的例外并集。它对确定的两起点有无条件概率上界 \(C e^{-c B_0}\)。置 \(d_*=1/\mathcal L\)。路径上 \(E_i\le K'\) 时
\[
      e^{x_i}\sqrt{V(v)/V(t)}
          \le e^{K'/(4(1-d_*))+\epsilon_T L/2}\,e^{-d_* Q_i}
          \le \kappa^{-1/2}e^{C H_0} e^{-d_* Q_i}.
\]
先对固定起点对作概率 Cauchy–Schwarz，取出 \(C e^{-c B_0/2}\)，余下单端输入为
\[
       \kappa^{-1/2}e^{C H_0}
       \big(\mathbb E_{v,X_i}[e^{-2d_* Q_i}|g_{t,R,j}(Y_i(t))|^2]\big)^{1/2}.
\]
对时间与格再作 Cauchy–Schwarz，随后用单端换元上界 (B2)。由[反向体积换元 (C3)](../critical-cap-crossing-20261225/occupation.md)，对固定 \(t\) 该期望以 \(dv\,d\mu/r'^2\) 积分至多 \((2d_*)^{-1}\|g_{t,R,j}\|_2^2\)。按档合计并用 (D4) 得
\[
 \|\mathbf1_{\mathcal B}(|A|+|C|)\|_{\rm pair}^2
        \le C\mathcal L^5 e^{C H_0-c B_0}B=o(B).                 \tag{D5}
\]
最后一步需要 \(B_0/H_0\to\infty\)，单有 \(B_0=o(L)\) 不够。这个证明先合并全部未来接收，未以独立事件相乘计算回访概率。对任意更小的路径筛选及 \(S_p\) 也适用。
