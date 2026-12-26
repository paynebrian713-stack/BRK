# 回到整段原功，逐项核查放大系数

[逐时比较](proof.md) 和[访问比较](visits.md) 估计同一份接收需求。以下把[时间合计](clock.md) 的结果送回原消费者。保留上轮 \(C_m\)、核和时钟常数，不把新出现的倍数藏进常数。

## 1. 哪些功适用

沿用[上轮原功 §1](../full-peak-drop-20261226/budget.md) 与[原始有符号和 (1)](../signed-reuse-20261225/proof.md) 中的一行。固定同一出生 \(v,r'\) 和 \(W\) 的一个超水平区间。两端共用三维布朗运动，按真实子午漂移和扩散系数 \(\sqrt2\) 运行到 \(t\)。令 \(U_i^r(w)\) 为轨道上实际径向速度，\(R_i(w)\) 为其半径，
\[
 E_i=\int_v^t (U_i^r(w))_+^2dw,\qquad
 x_i=\int_v^t\left(U_i^r(w)/R_i(w)-1/R_i(w)^2\right)dw .
\]
\(p,f\) 作路径下标指通过端、超限端。受测分支满足
\[
 \begin{gathered}
 E_p\le(2+\epsilon_T)L<E_f\le(2+\epsilon_T)L+\ell_T,\qquad
 |\log(V(v)/V(t))|\le\epsilon_TL,\\
 0\le t-v\le3\mathcal L^3R^2,\qquad
         \kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T},
 \qquad \omega_T\to0 .
 \end{gathered}
\]
各端仍在真实终点读取 \(e^{x_i}k m_{t,R,j}\)，\(k\) 是原有符号 Hodge 差核。整个 \(P\) 保留原排序、生产门、四项路径检验、\(1/r'\)、时间权、\(\sqrt{V(v)/V(t)}\) 及总余项选择。整对、终点靠近及相消后的通过端按[原表 (C1)](../signed-reuse-20261225/coherence.md) 分别检验。各行结果不相加。

## 2. 合并上界

用 [时间稿 (3)–(4)](clock.md) 里的同一 \(K_R\) 限制该档原接收输入，记为 \(m'\)。按 \(a_*\) 定义，
\[
 \begin{split}
 \sum_{R,j}\int R^2\|m'_{t,R,j}\|_{2,\mu}^2dt
 &= C_m\kappa\sum_R\int_R^{2R}\int_{K_R}a_*(t,r)dt\,r\,dr\\
 &\le C_m\kappa\lambda_{\rm loc}\left(\tfrac{17}9\Sigma+
                   9G_r+\tfrac43G_z+C N_E\right).
 \end{split}
\]
这一合计在原轴向梯度配对之前做。由[核行列及双向积分](../signed-reuse-20261225/reuse.md)，加回稀疏格和扩大删项的原功误差，得
\[
 \boxed{\quad
 |P|\le x\sqrt{\lambda_{\rm loc}}\,
       \sqrt{G_z\left(\tfrac{17}9\Sigma+9G_r+\tfrac43G_z\right)}
         +o(B),\qquad x=C_{\rm op}\delta e^\Lambda .
 \quad}                                                          \tag{1}
\]
\(C_{\rm op}\) 同[上轮 (2)](../full-peak-drop-20261226/budget.md)，含 \(\sqrt{C_m}\)。因 \(\lambda_{\rm loc}\le\lambda_\partial\) 一致有界，\(N_E\le C e^{-48H_0}B,\ \Lambda\le H_0\)，边界误差仍为 \(o(B)\)。可将 \(\lambda_{\rm loc}\) 换成两个显式上界的较小者。也可单独用逐时比较，直接沿用上稿的保留时间集合，在该集合内用 \(a_*\le\lambda_\partial C_*\) 及[上轮 (7)](../full-peak-drop-20261226/returns.md) 的 \(A=\int C_* r\,dr\) 版本（只计活跃环）。该直接证明不依赖访问间的时间转移。

## 3. 增益和不能声称的增益

记 \(J_0=\tfrac{17}9\Sigma+9G_r+\tfrac43G_z\)。与[上轮 (5)](../full-peak-drop-20261226/overlap.md) 合并可取
\[
         |P|\le x\sqrt{G_z\min\{\lambda_{\rm loc}J_0,J_0+\Omega\}}+o(B).
\]
当 \((\lambda_{\rm loc}-1)J_0\le\Omega\) 时第一界不大于第二界。第二界可能更紧。还可保留更早的 \(C_0\delta e^\Lambda\sqrt{B G_z}\) 作比较。区间系数只以定理中的定义出现，未用合成数据替代真实父解。即使 \(\lambda_{\rm loc}\le1\)，也只意味着邻域内的总量够用，不能从中推出每个时刻的 \(\omega_*=0\)。

令 \(C_{\rm left}=\Sigma+3\mathcal G/4\)。同上稿的配方有
\[
 G_zJ_0=G_z(12C_{\rm left}-\tfrac{91}9\Sigma-\tfrac{23}3G_z)
                    \le \tfrac{108}{23}C_{\rm left}^2 .
\]
所以若 \(P\ge cB\)，则
\[
 C_{\rm left}\ \ge\
    \sqrt{23/108}\,\frac{(c-o(1))B}{C_{\rm op}\delta e^\Lambda\sqrt{\lambda_\partial}} .
                                                                    \tag{2}
\]
若 \(G_z=O(e^{-2\Lambda}B)\)，由 (1) 更须有 \(C_{\rm left}\gtrsim B\)。这里的改进是 \(\Sigma\) 只来自同格上界未用的那部分反向功。[上轮原功稿 (3)](../full-peak-drop-20261226/budget.md) 用的是全反向功 \(\mathfrak R\)。单靠那些已在原同格估计中抵消掉的反向功，不能满足当前必要条件。

## 4. 原预算内的严格比较

取 \(x_*=x\sqrt{\lambda_{\rm loc}}\)，\(\Delta=23/3\)。对 (1) 用 Young 不等式，取 \(\theta=x_*\sqrt{\Delta}/2\) 使径向与轴向梯度最后的系数一致。若 \(x_*=0\) 直接取零系数。由[上轮同格 (3)](../full-peak-drop-20261226/overlap.md)，
\[
 \begin{split}
 b_G&=\frac{9x_*}{2\sqrt\Delta},\qquad b_\Sigma=\frac{17x_*}{18\sqrt\Delta},\\
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 &\ge \tfrac7{64}S+\mathcal L_0+|P|+
       (\tfrac13-b_G)\mathcal G+(1-b_\Sigma)\Sigma-o(B).
 \end{split}                                                       \tag{3}
\]
此式不再有单独的负项 \(-b_\Omega\Omega\)。若
\[
 \limsup_{T\uparrow T_*} C_{\rm op}\delta e^\Lambda
                      \sqrt{\lambda_{\rm loc}} <\frac{2\sqrt{23/3}}{27}
                                                                    \tag{4}
\]
沿受测报告列成立，则两项均有严格余量。未证 (4)。可用显式 \(\lambda_\partial\) 或 \(\lambda_{\rm vis}\) 作充分检验。更改 \(C_m\) 也会更改核常数，且 \(\delta\) 的取值关联原有外带与近场损失前件。不能在看到右边以后任意指定常数。

(3) 只给同一预算的数值比较，没有将 \(P\) 与左侧正项逐项配平。下一步需要对照 \(e^\Lambda\) 的来源和真实核输入，确定原相消、覆盖或轴向差是否提供了能与之相抵的因子。若只按固定常数放大而 \(\Lambda\to\infty\)，上式本身不能保证严格吸收。限额外、完整 \(D_+^2\)、严格 \(1/8\)、旧 Ξ、同族 Hall 及续解仍未完成。
