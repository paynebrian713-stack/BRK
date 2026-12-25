# 真实漂移下带硬路径筛选的返回响应

沿用[主稿](proof.md)。下文 \(\kappa^{p-o(1)}\) 的上界指对任意固定 \(\varepsilon>0\) 充分晚可用 \(C_\varepsilon\kappa^{p-\varepsilon}\) 控制，包含固定对数幂。空间范数用 \(d\mu\)，时空范数再用 \(dv\)。

## 1. 保留原始符号和所有出生门

对固定 \(t,R,j\) 用[上稿 (9)–(10)](../exterior-pairing-20261225/phase.md) 的实际密度与核，
\[
 m\,d\mu=\sqrt{V(t)}\,{\rm proj}_{r,z}
    (\mathbf1_{R,j}a_\xi w\,d\lambda_t^0),\qquad
 g_{t,R,j}(Y)=\int k(r,z;Y)m(r,z)d\mu .
\]
\(d\lambda_t^0\) 是原覆盖测度，\(k\) 是物理 Hodge 差核再除终点半径。对 \(Y=(p,y)\)，核满足
\[
 |k|\le C/(R^2\ell),\qquad |\nabla_Y k|\le C/(R^2\ell^2),\qquad
 r\sqrt\kappa/\mathcal L\le\ell=|(r,z)-Y|\le 2\delta r,
 \quad R/2<p<3R
\]
于支撑上。导数界用[原角向核 (K1)–(K2)](../intermediate-ring-bound-20261225/ring.md) 及两条截断的导数。将轴对称函数视作子午面函数。由 \(0\le m\le C\sqrt{V(t)}\Pi_t\) 及真实环上 \(|rf|\le C\)，有
\[
 \begin{split}
 \|g_{t,R,j}\|_1&\le C\sqrt{V(t)},\\
 \|g_{t,R,j}\|_\infty&\le \frac C{R^4\sqrt{V(t)}},\qquad
 \|\nabla_Y g_{t,R,j}\|_\infty\le\frac{C\mathcal L}{R^5\sqrt{V(t)}},\\
 J&=\sum_{R,j}\int_{\mathcal J_R} R^2\|g_{t,R,j}\|_2^2dt\le C\kappa B .
 \end{split}
\]
前两行以物理测度对核取行或列的一范数，上界分别为 \(C\) 和导数的 \(C\mathcal L/R\)。最后一行由相同的行列界和[上稿 (9)](../exterior-pairing-20261225/phase.md) 得到。

记 \(c_{R,j}(v,r',t)\in[0,1]\) 为
\[
  \psi_j(v)\mathbf1_{\{q_{N(R)}\le v\le s_j,\ r'<\kappa^{1/3}\mathcal L R,\quad
           |\log(V(v)/V(t))|\le\epsilon_T L\}} .
\]
不活跃的格取零。由[原历史选择](../outward-source-return-20261225/history.md)，可无损加 \(0\le t-v\le3DR^2\)，且固定 \(t,R\) 至多三格。令 \(\mathcal P\) 表示[原来四行路径条件 (3)](../outward-source-return-20261225/proof.md)。上稿响应的原频率版本为
\[
 A_R(v,X)=\frac1{r'}\sum_j\int_v^T c_{R,j}\sqrt{V(v)/V(t)}
    \ \mathbb E_{v,X}\!\left[
      \mathbf1_{\mathcal P}\mathbf1_{E\le K}e^{I-Q}g_{t,R,j}(X_t)\right]dt .
 \tag{T1}
\]
源的高幅指标在[主稿 (1)](proof.md) 的水平积分中精确放回。所有 \(c_{R,j}\) 和这个水平门在固定 \(v,r',\lambda\) 时对左右端相同，只有传播会给端点带来不同的路径筛选。

## 2. 向外速度平方的硬上限怎样保留

先固定 \(t\) 和终端 \(g\)。记 \(e=(u^r)_+^2,\ d_0=1/\mathcal L,\ c=1/(4(1-d_0))\)，
\[
            U-r^{-2}-ce\le -d_0/r^2 .
\]
令
\[
  T_K g(v,X)=\mathbb E_{v,X}[\mathbf1_{E\le K}e^{I-Q}g(X_t)] .
\]
以下估计不要求 \(b\) 的 Lipschitz 常数在不同前缀上一致，
\[
 \boxed{\begin{split}
 \int_a^t\left(\|\nabla T_K g\|_2^2+
             d_0\|T_K g/r'\|_2^2\right)dv&\le C e^{2cK}\|g\|_2^2,\\
 \int_a^t\!\!\int \frac{T_K |g|}{r'^2}d\mu\,dv
                   &\le d_0^{-1}e^{cK}\|g\|_1,\qquad
 \|T_K g(v)\|_\infty\le e^{cK}\|g\|_\infty .
 \end{split}}                                                     \tag{T2}
\]
这里 \(e^{cK}=\kappa^{-1/2-o(1)}\)，与前面使用的指数权量级一致。

**证明。** 先在离轴有界光滑域上取零边界，终端非负。把漂移 \(b\) 和势 \(U-r^{-2}-ce\) 的后向传播记为 \(S(v,y)\)，亦即在 \([v,y]\) 用真实路径乘 \(\exp(I-Q-cE)\)，提前出域者给零。以无散性分部积分，对非负输入 \(p\) 得
\[
 \tfrac12\|S(v,y)p\|_2^2+
  \int_v^y\big(\|\nabla S(w,y)p\|_2^2+d_0\|S(w,y)p/r\|_2^2\big)dw
      \le\tfrac12\|p\|_2^2 .
\]
对非负解积分，边界扩散通量非正，还得
\(\int_a^t\!\int S(v,t)|g|/r'^2\,d\mu dv\le d_0^{-1}\|g\|_1\)。
因为 \(|T_K g|\le e^{cK}S(v,t)|g|\)，给出 (T2) 第二行。仅凭支配不能推出第一行的梯度界。

对每个固定 \(s\ge0\)，先考虑
\[
 H_s(v)=\mathbb E_{v,X}[\mathbf1_{E\le s}\exp(I-Q-cE)g(X_t)].
\]
由于 \(E\) 是非负累积量，在 \(v\le y\le t\) 有 \(0\le H_s(v)\le S(v,y)H_s(y)\)。对一列嵌套等分，在每个格 \([v_i,v_{i+1})\) 以 \(S(v,v_{i+1})H_s(v_{i+1})\) 近似。应用上式的能量界，格左端二范数至少为 \(\|H_s(v_i)\|_2\)，逐格相加可消去中间时刻。故全段梯度平方与带权平方之和至多 \(\|g\|_2^2/2\)。

网格加密时，近似函数在真实路径上只漏查 \([v,v_{i+1}]\) 内的额度，完整的指数势一直保留。被检查的 \(E_{v_{i+1},t}\) 从下方趋于 \(E_{v,t}\)，指标趋于 \(\mathbf1_{E_{v,t}\le s}\)，包括恰好取等的情况。用 \(S(v,t)g\) 支配得二范数收敛，再用弱下半连续性得到 \(H_s\) 同一能量界。对有符号输入分解正负部即可。

最后用精确恒等式
\[
             T_K g=e^{cK}H_K-\int_0^K c e^{cs} H_s\,ds .
\]
逐路径核对，\(E\le K\) 时右边的系数是 \(e^{cK}-\int_E^K c e^{cs}ds=e^{cE}\)。由三角不等式得 (T2) 第一行。取域穷竭时非负数据单调收敛，二范数由无势传播控制，梯度用弱下半连续性。正规前缀离轴起点不触轴的论证见[上游 (T2)–(T4)](../outward-source-return-20261225/transfer.md)。一般输入由截断和二范数逼近得到。整个证明无需对硬路径指标求导。

## 3. 其余四项筛选的误差

由[上游 (7)](../outward-source-return-20261225/proof.md) 的一致条件，选一列 \(\omega_T\downarrow0\)，\(\omega_T L\ge1\)，使所有 (T1) 可能的非零路径都满足
\[
          \kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T}.        \tag{T3}
\]
这可沿报告列取上包络。以 \(\widetilde A_R\) 表示在 (T1) 明加 (T3)，再仅去掉 \(\mathcal P\) 的响应。它保留 \(E\le K\)、四次量比、时间和半径门。则
\[
 \left\|\sum_R|A_R-\widetilde A_R|\right\|_2
                    \le C\sqrt B/\mathcal L .                    \tag{T4}
\]
在 (T3) 内，\(\log(R_t/r')=(1+o(1))L\)，\(\tfrac12\log(V(v)/V(t))=o(L)\)，故[上游 (3)](../outward-source-return-20261225/proof.md) 最后一行自动满足。其余三行失败的并集正是[传播删除界 (T5)–(T6)](../outward-source-return-20261225/transfer.md) 处理的情形。取终端非负包络 \(\sum_{R,j}|g_{t,R,j}|\)，由输出半径有限重叠，其带半径的时空平方至多 \(CJ\)。各项先取绝对值再合计，出生和路径掩码均可进一步取小，所得界为
\(C\exp(L/2-\log\mathcal L)\sqrt J\)。这给 (T4)。这里只估计两端各自的误差，允许恰好一端通过。

[上稿频带估计 (11)–(12)](../exterior-pairing-20261225/phase.md) 同样给
\[
          \left\|\sum_R|A_R^b-A_R|\right\|_2
                       \le\kappa^{\sigma-o(1)}\sqrt B             \tag{T5}
\]
对该稿固定的 \(\sigma>0\)。确实，传播前终端差的平方输入至多 \(C\mathcal L^2\kappa^{1+2\sigma}B\)，用 \(e^{I-Q}\le e^{cK-d_0 Q}\) 和[上游 (T4)](../outward-source-return-20261225/transfer.md) 中 \(q=0\) 的估计即得。以下物理空间的一范数和无穷范数只用于未投影的函数。

## 4. 合并全部回访后的三个估计

令
\[
 F=\sum_R |\widetilde A_R|,\qquad
 G=\sum_R |\partial_{z'}\widetilde A_R| .
\]
由 (T2) 得
\[
 \boxed{\begin{split}
        \int_a^T\!\!\int(F^2+r'^2G^2)d\mu\,dv
                                &\le\kappa^{-o(1)}B,\\
        r'^3\sqrt{V(v)} F(v,r',z') &\le\kappa^{3/2-o(1)},\\
        \int_a^T\!\!\int \frac{F}{r'^3\sqrt{V(v)}}d\mu\,dv
                                &\le\kappa^{-3/2-o(1)}B .
 \end{split}}                                                     \tag{T6}
\]
这里 \(G\) 仅在本稿表示响应轴向导数的绝对值和。

第一行。对固定 \(R\)，在 \(t\) 积分用 Cauchy–Schwarz，长度至多 \(3DR^2\)，每时刻至多三格。系数不依 \(z'\)，故直接取弱轴向导数。用 (T2) 在 \(v\) 积分，得到
\[
 \int (|\widetilde A_R|^2+r'^2|\partial_{z'}\widetilde A_R|^2)d\mu\,dv
 \le C DR^2\kappa^{-\epsilon_T} d_0^{-1}e^{2cK}
                  \sum_j\int\|g_{t,R,j}\|_2^2dt .
\]
固定 \(r'\) 满足 (T3) 的二进 \(R\) 至多 \(C\mathcal L\) 个，故求和后再乘 \(C\mathcal L\) 即可。所有以后的接收都包含在返回响应中。

第二行。由无穷范数界和时间长度，逐档有
\[
 r'^3\sqrt{V(v)}|\widetilde A_R|
 \le C D e^{cK}\kappa^{-\epsilon_T}(r'/R)^2 .
\]
代入 (T3) 后合计。这个上界也适用于原 \(A_R\) 的绝对值和。

第三行。乘入 \(1/(r'^3\sqrt{V(v)})\) 后，(T1) 的四次量因子只余 \(1/\sqrt{V(t)}\)，半径为 \(r'^{-4}\)。其中 \(r'^{-2}\le\kappa^{-2-o(1)}R^{-2}\)，其余 \(r'^{-2}\) 留给 (T2) 的一范数积分。因此左边至多
\[
 C\kappa^{-2-o(1)}d_0^{-1}e^{cK}
      \sum_{R,j}\int_{\mathcal J_R}\frac{\|g_{t,R,j}\|_1}{\sqrt{V(t)}}\frac{dt}{R^2}
 \le\kappa^{-3/2-o(1)}B .
\]
最后用 \(\sum_R\int_{\mathcal J_R}dt/R^2\le C\kappa B\)。若在第三行提前把整个 \(r'^{-4}\) 都用 (T3) 估计，会损失控制低环量所需的两个半径幂次。
