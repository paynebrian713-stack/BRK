# 出生时刻可变的接收权如何合计

接[主稿](proof.md)。以下保留上稿的全体接收标签和路径标记。常数可依固定前缀起点、上游选择常数与真实解，不依本次报告。以下 \(R\) 为接收档，\(X=(r',z')\) 为涡量出生点，\(Y=(r_Y,z_Y)\) 为涡量进入速度核的终点，\(\xi\) 记录实际接收 \((t,r,z)\) 与配对信息。\(L=\log(1/\kappa),\ \mathcal L=1+L,\ D=\mathcal L^3\)。

## 1. 物理配对

用 \(d\lambda^0_t(\xi)\) 表示[上稿配对测度](../outward-source-return-20261225/proof.md) 尚未乘 \(\Pi_t=f(t)^4/V(t)\) 的部分。忘掉配对标签后它受 \(C\,d\mu\) 控制。记 \(P_\xi(Y)\) 为 \(d\mu\) 下的有符号 Hodge 差核，\(k_\xi=P_\xi/r_Y\)。由[上稿 (T1)](../outward-source-return-20261225/transfer.md)
\[
 |k_\xi(Y)|\le\frac{C}{R^2 d}\mathbf1_{h_0\le d\le4\delta R},
 \quad d=|(r,z)-Y|,\qquad h_0=r\sqrt\kappa/\mathcal L .
\]
在该支撑上 \(R/2<r_Y<3R\)，并且对固定 \(Y\)，在接收变量上有
\(\int_{\xi\ {\rm in}\ R}|k_\xi(Y)|^2d\lambda_t^0\le C\mathcal L/R^3\)。

对任意非负终端读权 \(w=w_{v,t,R}(r,z)\)，写
\[
       g_{v,t,R}(Y)=\sqrt{V(t)}
               \int_{\xi\ {\rm in}\ R}|k_\xi(Y)|w_{v,t,R}\,d\lambda_t^0(\xi).
\]
允许分档分别使用上界，若 \(w\) 还依标签，只需有相应的点态包络。记 \(\mathcal F\) 为保留的任意涡量路径子族。对所有正负号先取绝对值的配对写成
\[
 \begin{split}
 \mathcal B_{\mathcal F}(w)&=\int_a^T\!\!\int|\partial_z W(v,X)|
                                  A_{\mathcal F}(w)(v,X)\,d\mu(X)dv,\\
 A_{\mathcal F}(w)
  &=\frac1{r'}\int_v^T\!\!\int \sqrt{V(v)}\,w\,m_\xi(v,X)
      \mathbb E_{v,X}\!\left[\mathbf1_{\mathcal F}
                    e^{I-Q}|k_\xi(X_t)|\right]d\lambda_t^0(\xi)\,dt .
                                                               \tag{B1}
 \end{split}
\]
这里 \(m_\xi\in[0,1]\) 为[上稿 (T2)](../outward-source-return-20261225/transfer.md) 的出生掩码。它含规定的时间权、半径、生产纪录及高幅源的导数指标。真实配对把 \(\partial_z W,k_\xi\) 的符号放回去。该包络只在上稿已完成合成场截断之后使用。先把全部接收加到 \(A\) 里面，再与 \(\partial_zW\) 做一次 Cauchy–Schwarz。

令 \(J_R\) 为该档出现保留接收的时刻集合。由[上稿 §1](../outward-source-return-20261225/proof.md)
\[
 \sum_R\int_{J_R}\frac{dt}{R^2}\le C\kappa B .
\]
出生到接收的时长至多 \(3DR^2\)，且
\[
                \int_v^t\|b(w)\|_\infty dw\le C_\rho D R/\kappa .
                                                             \tag{B2}
\]
后一式用[上稿 (H1)](../outward-source-return-20261225/history.md)，只需在非空配对上成立。放大积分区间时可保留 (B2) 的时间指标。

## 2. 随出生时间变化的终端估计

令 \(\mathcal T_0(v,t)\) 为物理扩散 \(dX=b\,dw+\sqrt2\,dB_w\) 的期望。令 \(\mathcal T_1(v,t)\) 为[上稿 (T4) 前的 \(q=1,d=0\) 传播](../outward-source-return-20261225/transfer.md)，在离轴有界域先停止再穷竭，漂移为 \(b-2e_r/r'\)。它是对终端值乘 \(M_1=\exp(I-\ell-Q)\) 后取期望，\(\ell=\log(R_t/r')\)，只使用正数据。两者质量都至多一，轴向漂移均为 \(b^z\)。

若
\[
        \int_{R\le r<2R} V(t) w^2 d\mu\le C R^{-4} m(v,t,R),      \tag{B3}
\]
则对 \(i=0,1\)，任一出生半径档 \(2^{-j-1}R<r'\le2^{-j}R\)，有
\[
 \boxed{\quad
 \int_{2^{-j-1}R<r'\le2^{-j}R}
  \left|\mathcal T_i(v,t)g_{v,t,R}(X)\right|^2\frac{d\mu(X)}{r'^2}
      \le C_\rho\frac{D\mathcal L}{\kappa R^6}\,m(v,t,R).
             \quad}                                              \tag{B4}
\]
证明沿轴向按长度 \(R\) 分格 \(C_n\)。在终点 \(z_Y\in C_n\) 时，差核只读该格与相邻两格。由第 1 节的核平方积分和 (B3)
\[
      \sum_n\sup_{z_Y\in C_n,r_Y>0}|g_{v,t,R}(Y)|^2
                      \le C\mathcal L R^{-7} m(v,t,R).
\]
对任意初始 \(r'\)，从 \(z'\) 走到给定格的概率，对 \(z'\) 的积分至多 \(C_\rho DR/\kappa\)。确实，若到达，\(z'+\sqrt2(B_t^z-B_v^z)\) 必落在该格向两侧各扩张 \(C_\rho DR/\kappa\) 的区间中。布朗增量的分布与起点无关，先按 \(z'\) 积分即可。对于第二种传播在停止域内用改变漂移后的布朗运动，提前离开者贡献零。由 Jensen 不等式、正性以及 \(\int_{2^{-j-1}R}^{2^{-j}R}dr'/r'=\log2\) 得 (B4)。这一步不要求在不同 \(v\) 上固定终端函数。

## 3. 在接近最低代价的路径上

本节用[主稿 (1)](proof.md) 的一致条件。沿这样的报告族，\(j=O(L)\)，
\(V(v)/V(t)\le\kappa^{-o(1)}\)，取 \(d_0=1/\mathcal L\) 则
\[
 I-Q+\tfrac12\log(V(v)/V(t))
 \le \frac{E_+}{4(1-d_0)}+\tfrac12\log(V(v)/V(t))-d_0 Q
 \le (1/2+o(1))L-d_0 Q .
                                                               \tag{B5}
\]
使用 \(I\le\sqrt{Q E_+}\)。下文的 \(\kappa^{p-o(1)}\) 表示对每个固定正 \(\epsilon\) 终可用 \(C_\epsilon\kappa^{p-\epsilon}\) 控制，有限次对数幂计入其中。

先对 \(w_0=\Pi_t\) 应用[上稿 (T1)、(T4)](../outward-source-return-20261225/transfer.md)。此时 \(g\) 不依 \(v\)，合计所有接收的输入满足 \(\int\|r\sum_R g_{t,R}\|_2^2 dt\le C\delta^2\kappa B\)。保留 (B5) 的 \(e^{-d_0Q}\)，由全时间估计
\[
  \mathcal B_{\mathcal F}(w_0)\le
 C \kappa^{-1/2-o(1)} d_0^{-1}\sqrt{\kappa B}\sqrt{G_z^W}
      \le \kappa^{-o(1)}B,\qquad
 G_z^W=\int_a^T\|\partial_z W\|_2^2dv\le B .                     \tag{B6}
\]
正包络在此可使用，因为上稿 (T1) 从终端起即对差核取了绝对值，(T4) 的比较传播也为正。

令 \(F_{v,t,R}=f_{\rm in}(v;t)\) 为[振幅稿 (A4)](amplitude.md) 中 \(h=\kappa^\alpha,\ \alpha>1/4\) 的内侧标签。在 \(w_2=f(t)^2 F_{v,t,R}^2/V(t)\) 或 \(w_4=F_{v,t,R}^4/V(t)\) 两种情形，由 (A4)–(A5)
\[
       \int_{\{R\le r<2R\}} V(t)w_i^2d\mu
          \le C R^{-4} h^4 V(v)/V(t),\qquad i=2,4 .
\]
故 (B3) 中可取 \(m\le\kappa^{4\alpha-o(1)}\)，只在有保留路径的 \(v,t\) 上使用，其他取零。记 (B1) 的 \(A\) 限制到出生档 \(j\) 和接收档 \(R\) 后为 \(A_{j,R}\)。舍去 (B5) 的衰减因子，对 (B1) 的接收时间积分作 Cauchy–Schwarz，长度至多 \(3DR^2\)，再按 (B4) 用 \(i=0\) 得
\[
 \begin{split}
 \sum_R\|A_{j,R}\|_{L^2(dv\,d\mu)}^2
 &\le C_\rho\,\kappa^{-1-o(1)}
   \sum_R DR^2\int_{J_R}dt
     \int_{\max(a,t-3DR^2)}^t\frac{D\mathcal L}{\kappa R^6}
                                  m(v,t,R)dv\\
 &\le C_\rho \kappa^{-2+4\alpha-o(1)}D^3\mathcal L
                                      \sum_R\int_{J_R}dt/R^2\\
 &\le \kappa^{4\alpha-1-o(1)} B .
 \end{split}                                                     \tag{B7}
\]
对固定 \(j\) 各 \(R\) 的出生半径档不交。然后对至多 \(O(L)\) 个 \(j\) 用三角不等式。只在最后用出生侧梯度，得
\[
            \mathcal B_{\mathcal F}(w_2)+\mathcal B_{\mathcal F}(w_4)
                    \le \kappa^{2\alpha-1/2-o(1)} B .             \tag{B8}
\]
\(h\) 改为 \(\kappa^{\alpha+o(1)}\) 或相应固定倍数时同样成立，只需上界一致。

## 4. 四次读数的混合项

把 (B1) 看成同一个正测度对权函数的积分。对 \(i=1,3\) 取 \(w_i=|f(t)|^{4-i}|F_{v,t,R}|^i/V(t)\)，由 Cauchy–Schwarz
\[
 \mathcal B_{\mathcal F}(w_1)
       \le \sqrt{\mathcal B_{\mathcal F}(w_0)\mathcal B_{\mathcal F}(w_2)},
 \qquad
 \mathcal B_{\mathcal F}(w_3)
       \le \sqrt{\mathcal B_{\mathcal F}(w_2)\mathcal B_{\mathcal F}(w_4)}.
\]
故
\[
 \boxed{\quad
 \mathcal B_{\mathcal F}
 \left(\frac{|f(t)^4-(f(t)-F_{v,t,R})^4|}{V(t)}\right)
   \le \sum_{i=1}^4\binom4i\mathcal B_{\mathcal F}(w_i)
   \le \kappa^{\alpha-1/4-o(1)} B .
 \quad}                                                         \tag{B9}
\]
即使负号引起抵消，或者真实旋流在某些点为零，该式也不需要除以 \(f(t)\)。\(v\) 可随每一项出生而变。以此估计比较两种读数时，按每次接收先做有符号合成，再用正部的 Lipschitz 性。没有构造统一的新终端概率，没有对原净功之外多发放一份耗散。
