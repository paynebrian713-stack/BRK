# 写回原有符号功与同格预算

接[全前缀稿](returns.md)。使用同一强解、同一报告、同一极小接收档及[原有符号功 (1)](../signed-reuse-20261225/proof.md) 的选择。沿用固定外带 \(d_0B\)、移除近场标签损失 \(\beta B\) 两项附加前件。下述上界不要求这一分支先有固定份额。

## 1. 适用的原功

对 \(W(v,r',\cdot)\) 超水平区间的一对端点，共用三维布朗运动，沿子午漂移 \(b\) 和扩散系数 \(\sqrt2\) 运行涡量路径 \(X_i\)，以 \(R_i\) 记其半径。置
\[
 E_i=\int_v^t(u^r(w,X_i(w)))_+^2dw,\qquad
 x_i=\int_v^t\!\left(\frac{u^r(w,X_i(w))}{R_i(w)}
                            -\frac1{R_i(w)^2}\right)dw .
\]
在[全前缀稿 (1)](returns.md) 之外还保留
\[
 E_p\le K_0<E_f\le K'_0,\quad K_0=(2+\epsilon_T)L,\quad K'_0=K_0+\ell_T .
\]
\(p,f\) 作下标时为通过端和超限端。这里 \(K_0\) 与全前缀稿保留的时间集合 \(K\) 分开。\(P\) 取[原时间表 (C1)](../signed-reuse-20261225/coherence.md) 中的一行，使用真正端点的 \(e^{x_i}g_{t,R,j}\)，含生产门、原四项路径检验、排序、\(1/r'\)、时间及 \(\sqrt{V(v)/V(t)}\) 权。包括整对、终点靠近的整对与该处相消后的通过端等各自版本。下述估计可在每端取绝对值后进行，各行不能作为独立收益相加。

接收输入为 \(m_{t,R,j}=a_{t,R,j}\sqrt{V}\Pi\)，\(0\le a_{t,R,j}\le C\)，支撑在 \(F_{R,t}\)，每时每档至多三格。原轴向反射差核 \(g=km\) 的绝对核行列积分至多 \(C\delta\)。全余项取正部时固定原来的同一选择。只按确定时间和半径档删项，保留原分母。没有在细格内另选正部。

## 2. 全部受测接收的上界

在[全前缀稿 (2)、(7)](returns.md) 留下的细格和时间 \(K\) 上记输入为 \(m'\)。由接收环上 \(V\Pi=f^4\le C/R^4\) 及 \(U_-\ge b_0/(2\kappa R^2)\)，
\[
 \begin{split}
 \sum_{R,j}\int_a^T R^2\|m'_{t,R,j}\|_2^2dt
 &\le C\sum_{(R,I)\in\mathcal E}\int_{I\cap\mathcal J_R\cap K}
                       \int_{F_{R,t}}\Pi\,d\mu\,dt/R^2\\
 &\le C\kappa\int_K A(t)dt .
 \end{split}                                                      \tag{1}
\]
由核行列界、输出端半径的有限重叠及[原两向时钟估计 (R5)–(R6)](../signed-reuse-20261225/reuse.md)，加回全前缀稿 §1 和 (9) 的绝对误差，得到
\[
 \boxed{\quad |P|\le x\sqrt{G_z\left(\tfrac{17}9\mathfrak R+
                           9G_r+\tfrac43G_z\right)}+o(B),\qquad
         x=C_{\rm op}\delta e^\Lambda .\quad}                     \tag{2}
\]
\(C_{\rm op}\) 含原核、覆盖、快接收下界、环量及换元常数。因 \(N_E\le Ce^{-48H_0} B,\ G_z\le B,\ \Lambda\le H_0\)，(7) 中分段边界引入的误差至多 \(C\delta e^{\Lambda-24H_0}B=o(B)\)。这一步未假定 \(\mathfrak R=O(B)\)。

(2) 覆盖上稿 \(P_{\rm calm}\) 和 \(P_{\rm rise}\) 的总和，没有未来增长倍数 \(D\) 的费用。若只需某一部分，可先在 (1) 限制到该部分，再扩大非负上界。不能分别为两部分调用同一份 (2) 的预算。

## 3. 和旧上界相比何时有增益

[旧原功上界](../signed-reuse-20261225/proof.md) 为 \(C_0\delta e^\Lambda\sqrt{B G_z}\)。两式均有效，可取较小者。若 \(\mathfrak R\) 很大或 \(\mathcal G\) 接近 \(B\)，(2) 未必更紧。原接收稀疏度的因子 \(B\) 与当前 \(\mathcal C\) 不能直接视为同一个量。

具体地，令 \(\mathcal C=\mathfrak R+3\mathcal G/4\)，则
\[
 \begin{split}
 G_z\left(\tfrac{17}9\mathfrak R+9G_r+\tfrac43G_z\right)
  &=G_z\left(12\mathcal C-\tfrac{91}9\mathfrak R-\tfrac{23}3 G_z\right)\\
  &\le\tfrac{108}{23}\mathcal C^2 .
 \end{split}
\]
所以若 \(P\ge cB\)，在该报告列上须有
\[
      \mathcal C\ \ge\
        \sqrt{23/108}\,(c-o(1))\,B/(C_{\rm op}\delta e^\Lambda).   \tag{3}
\]
即使 \(\Lambda\to\infty\)，也不能只让 \(G_z\) 在 \(e^{-2\Lambda}B\) 量级，而 \(\mathfrak R+\mathcal G=o(B)\)。更确切地，若 \(G_z=O(e^{-2\Lambda}B)\)，则固定份额要求 \(\mathcal C\gtrsim B\)，由 (2) 直接得到。旧上界单独使用不能得出这条联立限制。若 \(G_z=0\)，原功上界已给 \(o(B)\)，以上反推无需除以零。

## 4. 只和未使用的余额作比较

仍沿用[原同格 (B9)–(B10)](../receiver-turnover-20261226/balance.md) 的
\(\mathfrak R_{\rm free}+\mathfrak R_{\rm rest}=\mathfrak R\)，平移、原格及区间不动。令 \(\Delta=9-4/3=23/3\)。对 (2) 用 Young 不等式，取 \(G_z\) 前的参数 \(\theta=x\sqrt\Delta/2\)，使两方向最后的梯度系数相等。则
\[
 |P|\le b_G\mathcal G+b_R\mathfrak R+o(B),\qquad
 b_G=\frac{9x}{2\sqrt\Delta},\qquad b_R=\frac{17x}{18\sqrt\Delta}.
\]
\(x=0\) 用零界。代入同一 (B9)，
\[
 \begin{split}
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ge{}&\tfrac7{64}S+\mathcal L_0+|P|+
                 (\tfrac13-b_G)\mathcal G\\
      &\quad+(1-b_R)\mathfrak R_{\rm free}
                          -b_R\mathfrak R_{\rm rest}-o(B).
 \end{split}                                                      \tag{4}
\]
例如 \(x<2\sqrt{\Delta}/27\) 使两项保留系数为正，但没有去掉最后一笔 \(\mathfrak R_{\rm rest}\)。若另能证明 \(\mathfrak R_{\rm rest}\le a_G\mathcal G+a_R\mathfrak R_{\rm free}+o(B)\)，仍需验证 \(b_G+b_R a_G<1/3,\ b_R(1+a_R)<1\) 有一致余量。尚未验证这些前件。固定的 \(\delta\) 也不能自动吸收可能增长的 \(e^\Lambda\)。

(4) 是原预算的一次数值比较，仍需核实左侧正项与被估分支的覆盖和对应。没有重新领取已经指定的轴向梯度，也不能将[回落稿 (7)](proof.md) 的下界再加到 (4)。未获限额外的同等估计或全前缀严格 \(1/8\) 结论。
