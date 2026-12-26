# 从旋流的往返转到原四次恒等式的反向功

[环量稿](circulation.md) 的路径向外积分 \(O_{s,t}\) 没有原四次权。本稿另作一次正密度分账，直接与原来的反向功
\[
          \mathfrak R=\int_a^T\!\!\int (u^r/r)_+\,\Pi_t\,d\mu\,dt
\]
比较。它在[四次恒等式 (1)](../joint-quartic-reception-20261225/proof.md) 中带负号。正密度分账与有符号振幅的四次展开分别使用。

## 1. 正份额来自真实的四次密度

令 \(p=\Gamma^4\)，\(B_\Gamma=b+2e_r/r\)。在正半径上
\[
 (\partial_t+B_\Gamma\cdot\nabla-\Delta_3)p
                  =-12\Gamma^2|\nabla\Gamma|^2 .                 \tag{B1}
\]
为避免对旋流零点直接除法，令
\[
 k_\varepsilon=\frac{12|\nabla\Gamma|^2}{\Gamma^2+\varepsilon},
 \qquad
 R_\varepsilon=\frac{12\varepsilon\Gamma^2|\nabla\Gamma|^2}
                         {\Gamma^2+\varepsilon} .
\]
(B1) 右侧等于 \(-k_\varepsilon p-R_\varepsilon\)。记 \({\cal C}_\varepsilon\) 为[环量稿](circulation.md) 的正传播再乘吸收权 \(\exp(-\int k_\varepsilon)\)。对 \(u\le t\)，
\[
    p(t)={\cal C}_\varepsilon(t,u)p(u)
            -\int_u^t{\cal C}_\varepsilon(t,w)R_\varepsilon(w)\,dw .
\]
可在离轴圆筒对反向过程用 Itô 公式。固定紧正规前缀，\(p=O(r^8)\) 于轴端，远处 \(p\le C_T(1+r^4)\)，\(R_\varepsilon\le C_T\varepsilon(1+r^2)\)。反向径向漂移为 \(-u^r-1/r\)，停止以前半径上确界由初始半径、该前缀总速度上界积分及一维布朗上确界控制，轴向也有同样的增长控制。因此外边界误差随穷竭趋零，内边界值趋零，余项在每个终点为 \(O_{t,X,T}(\varepsilon)\)。单调取 \(\varepsilon\downarrow0\) 定义正传播 \({\cal P}_4\)，在非负数据上由无吸收传播支配。于是
\[
                       p(t)={\cal P}_4(t,u)p(u).                 \tag{B2}
\]
这个表示处理真实 \(p\) 的来路，不需要假设 \(\Gamma\) 在全空间有四次可积性。

对每个 \(R,J\)，令 \(u\) 为格左端，\(A\ge1\)，
\[
    p_A(t)={\cal P}_4(t,u)\,[\mathbf1_{r\le AR}p(u)],\qquad
    0\le p_A(t)\le p(t),\qquad
    \int p_A(t)d\mu\le (AR)^4 V(u).                              \tag{B3}
\]
初始质量有限，用正传播的一范数收缩。另一份 \(p-p_A\) 正好从 \(r>AR\) 传播。这不是将两个有符号速度各取四次方相加。

## 2. 保留真实分母的比较

记 \(V^*_J(t)=\max_{u\le w\le t}V(w)\)，只使用从左端到当前的历史。取
\[
        \phi_R(r)=\int_0^r \chi_R(p')\,\frac{dp'}{p'^5}.
\]
它非负非降，在外侧为常数，至多 \(C/R^4\)，
\(|\phi_R''+3\phi_R'/r|\le C R^{-6}\mathbf1_{R/2<r<3R}\)。
对非负密度 \(p_A\) 使用测试函数 \(\phi_R/V^*_J(t)\)，其时间导数非正。正向漂移的径向作用见[环量稿 (F1)](circulation.md)。吸收项非正，格末质量非负，故
\[
 \begin{split}
 \int_J\!\!\int\chi_R (u^r/r)_-\frac{p_A}{r^4 V^*_J}d\mu dt
  &\le C A^4+
      C R^{-6}\int_J\!\!\int_{R/2<r<3R}\frac{p_A}{V^*_J}d\mu dt\\
  &\hspace{1em}+\int_J\!\!\int\chi_R(u^r/r)_+\frac{p_A}{r^4 V^*_J}d\mu dt\\
  &\le C(A^4+h)+\mathfrak R_{R,J},\\
 \mathfrak R_{R,J}&=\int_J\!\!\int\chi_R(u^r/r)_+\Pi_t d\mu dt .
 \end{split}                                                       \tag{B4}
\]

具体可先用 \({\cal C}_\varepsilon\) 从同一初始小区域传播，按 (F1) 的停止公式乘吸收权。圆筒出界时舍去非负末值。先穷竭，再令 \(\varepsilon\downarrow0\)，用初始质量有限、环带内各系数在该前缀有界及 \(V^*_J\ge V(u)>0\) 通过极限。**取极限后**才用 (B3) 的 \(p_A\le p\) 处理右端两项。运行最大值在格内绝对连续，也可用非增分母倒数的 Stieltjes 分部积分。右端第二项的 \(Ch\) 来自环带上 \(p\le(3R)^4f^4\) 和 \(|J|\le hR^2\)。所有格的 \(\mathfrak R_{R,J}\) 之和至多 \(C\mathfrak R\)，因为每档时间格不交、不同档的扩大环带重叠有界，不因一个入口被读多次而增加。

## 3. 在有符号接收中能吸收多少

记 \(D\ge1\) 为允许的单向回落倍数。对实际接收采用以下正份额
\[
     \Pi^{A,D}_t=\mathbf1_{\{V^*_J(t)\le D V(t)\}}
                      \frac{p_A(t)}{r^4 V(t)}\le\Pi_t .           \tag{B5}
\]
还可不设回落条件直接用 \(p_A/(r^4 V^*_J)\)，此时以下费用取 \(D=1\)，原分母解释为乘了权 \(V(t)/V^*_J(t)\)。对 (B5) 与其余份额，选择始终使用原来的同一份。这里估计线性读数，尤其是整对 \(A_{\rm pair}-C_{\rm pair}\)。如果对非线性的单端相消剩余使用，只能据 Lipschitz 性比较删去前后的误差。

在[空间稿 (S1)](space.md) 的快接收点，\((u^r/r)_-\ge b_0/(2\kappa R^2)\)。令 \(m^{A,D}\) 为替换份额后的实际核输入，按每刻覆盖和 \(V(t)\Pi^{A,D}\le f^4\le C/R^4\)，
\[
 \begin{split}
 \sum_j\int_J R^2\|m^{A,D}_{t,R,j}\|_2^2dt
 &\le C\int_J\!\!\int_{F_{R,t}}\Pi^{A,D}_t d\mu \,\frac{dt}{R^2}\\
 &\le C\kappa D(A^4+h+\mathfrak R_{R,J}).
 \end{split}                                                       \tag{B6}
\]
由[时间合计 (J1)](returns.md)，在确定半径档上只需计至多 \(C\kappa B/\tau\) 个格，被删读数按 \(\Pi^{A,D}\le\Pi_t\) 控制。核行列上界为 \(C\delta\)，故[上稿 (R5)–(R6)](../signed-reuse-20261225/reuse.md) 给该份额的原功
\[
 \boxed{\quad |P_{A,D}|\le
  C\delta e^\Lambda \sqrt{ D G_z^W
    \left(\mathfrak R+\frac{\kappa}{\tau}(A^4+h)B\right)}+o(B) .\quad}
                                                                   \tag{B7}
\]
先合计所有读数，再和一次 \(G_z^W\) 比较。这里的 \(D\) 与上游的历史长度参数 \(\mathcal L^3\) 无关。

取 \(A=q^{1/4}\)，\(q=e^{L-128H_0}\)，则 \(\kappa(A^4+h)/\tau\le 2e^{-80H_0}\)。对 \(1\le D\le e^{8H_0}\) 得
\[
 |P_{A,D}|\le C\delta e^\Lambda\sqrt{D\,G_z^W\mathfrak R}+o(B)
       \le \lambda G_z^W+
           \frac{C^2\delta^2 e^{2\Lambda}D}{4\lambda}\mathfrak R+o(B)
                  \qquad(\lambda>0).                             \tag{B8}
\]
若这份读数单独达到 \(cB\)，须有 \(\mathfrak R\ge c' e^{-2\Lambda}B/D\)，常数可依固定 \(\delta\)。反过来，在实际可用的梯度与反向功系数分别为 \(\lambda,\mu_0>0\) 的比较中，\(C^2\delta^2 e^{2\Lambda}D<4\lambda\mu_0\) 给该份额的严格比较。未核实全前缀有这些剩余系数，也未核实给定 \(\delta,\Lambda,D\) 控制了常数。若一笔反向功或轴向梯度已在其他分支抵扣，(B8) 不会将它恢复。

此处四次密度从格左端分流，回落只看左端至接收的一段，允许先增长。尚待估计的是来自 \(r>AR\) 的四次密度，以及本格中从较高四次量大幅回落后的读数。不能把这两个剩余份额当作 (F3) 中有符号振幅的互补事件。

## 4. 按原同格账本核实哪些反向功还能比较

下面用[原同格稿 (3)–(9) 与末节](../signed-low-rate-cells-20261225/proof.md) 的固定平移和原格，格号写成 \(l\)，与本次 \(J\) 分开。令 \(\lambda_l\in[0,1]\) 为[原账本 (L1)](../outer-return-rigidity-20261225/ledger.md) 在 \(u^r>0\) 上定义的导数系数。原余项 \(\mathcal P_l\) 满足
\[
         w_l=(1-\lambda_l)(u^r/r)_+\Pi_t\le\mathcal P_l
\]
在其他点将 \(w_l\) 置零。取 (9) 删除前的全部区间 \(I\)，记 \(W_I^-=\int_I w_l dz\)。定义
\[
 \mathfrak R_{\rm free}=
  \int_a^T\!\int_0^\infty\sum_l
   \left(\int_{l\setminus\cup I}w_l dz+
               \sum_{I\subset l}\min\{W_I^-,(-\Delta_I)_+\}\right)r\,drdt ,
 \qquad
 \mathfrak R_{\rm rest}=\mathfrak R-\mathfrak R_{\rm free}\ge0 .
\]
在 (L2) 中，区间外保留的是 \(\mathcal P_l\)，区间内能保留的只有 \((-\Delta_I)_+\)，因此上述保留额只取了这两项的子量。这里的 free 指在这一道上界形成时未使用。没有声称 rest 已全花完，只是不在本步骤领取。

将 (L2) 的这部分差额放回原同格稿 (8)，不改格、区间或任何删点。后续估计都用于原上界中的正项和边界，末节仍有同样两项系数余量，故其 (3) 加强为
\[
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}\ge
    \tfrac7{64}S+\tfrac13\mathcal G+\mathcal L_0+\mathfrak R_{\rm free},
          \qquad \mathcal G=\int_a^T\|\nabla W\|_2^2dt.            \tag{B9}
\]
例如在 (B8) 取 \(\lambda=1/6\)，记 \(\mu_1=3 C^2\delta^2e^{2\Lambda}D/2\)，则 (B9) 右侧也可换为
\[
 \tfrac7{64}S+\tfrac16\mathcal G+\mathcal L_0+
 |P_{A,D}|+(1-\mu_1)\mathfrak R_{\rm free}
              -\mu_1\mathfrak R_{\rm rest}-o(B).                 \tag{B10}
\]
这里只用 \(G_z^W\le\mathcal G\)，没有再从 \(F\) 中取出已经指定的四分之一轴向梯度。(B10) 是同一预算上的数值比较，不能由此把 \(P_{A,D}\) 认成原左边已逐项匹配的组成部分。原取小损失和正余额的对应仍需保持覆盖及系数。尤其当 \(\lambda_l=1\) 或正余额区间已经用完该处余项时，\(\mathfrak R_{\rm rest}\) 可以很大。它的系数与 \(e^{2\Lambda}D\) 一同构成真实的未决条件。
