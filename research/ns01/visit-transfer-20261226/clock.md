# 怎样在未来最小值删项后仍保留两次访问的比较

若把接收需求与访问余额分开作时间删项，原来能够支付某段接收的访问可能恰好被删掉。本稿用 \(R\) 档的时间邻域处理这一点。符号见[逐时稿](proof.md) 和[访问稿 (1)–(6)](visits.md)。\(C_*\) 是固定父解上的可用速率，\(C_R=\mathbf1_{\mathcal W_R} C_*\) 为相应档的时间限制。

## 1. 只做一次共同时间划分

令
\[
 L=\log(1/\kappa),\quad\mathcal L=1+L,\quad
 H_0=1+\log\mathcal L+\epsilon_T L+\ell_T=o(L),\quad
 \Lambda=(3\epsilon_TL+\ell_T)/4,\quad
 \xi=\kappa e^{64H_0},\quad\zeta=\kappa e^{48H_0}.
\]
\(\epsilon_T\ge0\) 趋零，\(0\le\ell_T=o(L)\)。[上稿全前缀 §1](../full-peak-drop-20261226/returns.md) 的稠密细格只留 \(|I\cap\mathcal J_R|\ge\zeta R^2\) 者，最大长度 \(\xi R^2\)，总数 \(N_E\le C e^{-48H_0}B\)。原稀疏格的有符号功绝对误差为 \(o(B)\)。

对保留格按[访问稿 §2](visits.md) 向两端扩 \(D_R=4C_V\kappa^2R^2\)，每档得 \(\mathcal W_R\)。仅用这些扩张格的所有端点和 \(a,T\) 排序分段，**不按组 \(Q\) 或配对数增加分段**。内部分段点至多 \(2N_E\)。在一段内部若 \(t\in\mathcal W_R\)，该整段长度就至多 \(\xi R^2+2D_R\)，即使多个扩张格已经连通也成立，因为保留了合并前的所有端点。

取
\[
 \begin{split}
 A(t)&=\sum_R\int_R^{2R}C_R(t,r)\,r\,dr,\\
 d(t)&=\tfrac{17}3\int_0^\infty\sigma_*(t,r)\,r\,dr+
                 27\|\partial_rW(t)\|_2^2+4\|\partial_zW(t)\|_2^2,\qquad
 \Sigma=\int_a^T\!\int_0^\infty\sigma_*\,r\,drdt.
 \end{split}
\]
对于同段内的任意起点 \(p\)，沿用[回落估计 (4)–(6)](../full-peak-drop-20261226/proof.md) 的 \(s=r^2/(r^2+16(t-p))\) 与 \(\chi=8s+8s^2-12s^3\)。\(0\le\chi\le17/3\)。在 \(\mathcal W_R\) 且 \(R\le r<2R\) 时，\(s\ge(1+16(\xi+8C_V\kappa^2))^{-1}\ge1/2\)，故 \(\chi\ge4\)。因 \(C_*=i-o+\sigma_*\)，逐半径先合并轴向符号得
\[
              \chi(i-o)\ge4 C_R-\tfrac{17}3\sigma_* .
\]
未激活半径的 \(C_R\) 取零。与[上稿同半径计算 §3](../full-peak-drop-20261226/overlap.md) 相同，每个同段区间 \([p,q]\) 都有
\[
             V(p)+\int_p^q V(t)(4A(t)-d(t))dt\le\tfrac43V(q).     \tag{1}
\]

## 2. 删除同一组内可能用不到访问余额的时刻

在每一共同分段左端 \(l\) 重启
\[
 Y(t)=\int_l^t V(4A-d),\quad
 H(t)=Y(t)+\max_{l\le p\le t}\{V(p)-Y(p)\},\quad
 h(t)=\log(H(t)/V(a)),\quad m(t)=\min_{t\le w\le T}h(w).
\]
\(Y\) 中按物理时间积分。由 (1) 和[原时间论证 (4)–(7)](../full-peak-drop-20261226/returns.md)，\(V\le H\le4V/3\)，\(h'\ge3A-d\) 几乎处处成立。\(h\) 在内部分段点只向下跳，每次至多 \(\log(4/3)\)，\(m\) 连续非降，且 \(m'=0\) 于 \(h>m\)，\(m'=h'\) 于 \(h=m\)，均按几乎处处理解。

把 \(m\) 分成整数单位组 \([n,n+1)\)，若组包含某个内部分段点处的 \(m\) 值则标记它。每个未标记组的时间原像最多在一个共同分段内。令
\[
 X_n=\{s:h(s)=m(s),\ m(s)\in[n,n+1)\}
 \quad (n\text{ 未标记}),\qquad
       K=[a,T]\setminus\bigcup_{n\text{ 未标记}}X_n .
\]
按上稿 (6) 积分，未标记接触处 \(h'-m'=0\)，标记组上的 \(m\) 增量合计至多 \(2N_E\)，故
\[
 \int_K A(t)dt\le \tfrac{17}9\Sigma+9G_r+\tfrac43G_z
                         +\tfrac23(1+\log(4/3))N_E .              \tag{2}
\]

现在专门处理 \(K\) 的边缘。对每档 \(R\)，若 \(X_n\cap\mathcal W_R\) 非空，取其时间闭包区间 \(J_{n,R}\)，否则忽略。它的长度至多 \(\xi R^2+2D_R\)。实际使用时可先排除所有扩张格端点及 \(a,T\) 作为零测集，即使格只在单点相交也不影响任何积分。令 \(C_b=C_Q+\log(4/3)\)。在原接收时间上额外删除
\[
 \begin{split}
 \mathcal X_R=\bigcup_{n\text{ 未标记}}\{t:\;&
             \operatorname{dist}(t,J_{n,R})\le D_R,\\
   &\log(V(t)/V(a))\in[n-C_b,n+1+C_b]\}.
 \end{split}                                                       \tag{3}
\]
这是同一父解上的事后时间指标，对所有接收点、原格及涡量端相同。不同档可用各自的 \(D_R\)。没有沿路径挑选未来信息作为在线规则。

令 \(E\) 为该档 \(Q\) 中稠密格的实际接收时间去掉 (3) 后的集合。对同组中 \(s\in E^+\cap\mathcal W_R\)，必有 \(s\in K\)，至多差零测集。否则 \(s\in X_n\cap\mathcal W_R\)。任取 \(t\in E\)，由[组内变差 (1)](visits.md) 及 \(V(s)\le H(s)\le4V(s)/3\)，\(\log(V(t)/V(a))\) 必在 (3) 的区间中。由 \(\operatorname{dist}(s,E)\le D_R\)，若严格小于即可找到一个 \(t\) 落入 (3)，矛盾。等号而距离未取到的情形也不影响积分，因为实线中到非空集合距离恰等于固定正数的点至多可数（取闭包补集的各开区间）。组端点亦可略去。

所以[访问稿 §3](visits.md) 的比较给
\[
            \int_E a_*(t,r)dt
                \le\lambda_{\rm loc}\int_{Q\cap K} C_R(t,r)dt .
\]
各 \(Q\) 不交，不同 \(R\) 的半开接收环不交。组外无原配对需求。写 \(K_R\) 为各组内这些 \(E\) 的并，对 \(r\,dr\) 积分并求和，
\[
       \sum_R\int_R^{2R}\int_{K_R}a_*(t,r)dt\,r\,dr
                  \le\lambda_{\rm loc}\int_K A(t)dt .            \tag{4}
\]
这里 (2) 只用一次。没有同时为原接收和替它作比较的访问时段领两笔余额。

## 3. 检验扩大后的删项误差

按[原涡量门与前向时钟](../full-peak-drop-20261226/returns.md)，固定出生 \(v,r'\) 只有 \(C\mathcal L\) 个候选 \(R\)，且实际项满足 \(|\log(V(v)/V(t))|\le\epsilon_T L\)。代入 (3)，每档只有 \(C(1+C_b+\epsilon_TL)\) 个候选 \(n\)。每个删段时长至多 \(\xi R^2+4D_R\)。在涡量端输出支撑上轨道半径至少 \(R/2\)。故全部相关删时刻的前向时钟长度至多
\[
              C\mathcal L(1+C_b+\epsilon_T L)(\xi+16C_V\kappa^2).
\]
按[双向积分 (R4)–(R6)](../signed-reuse-20261225/reuse.md)，逆向不缩短，原功绝对误差至多
\[
     C\delta e^\Lambda
       \sqrt{\mathcal L(1+C_b+\epsilon_T L)(\xi+16C_V\kappa^2)}\,B=o(B).
\]
这里用 \(H_0=o(L)\) 及 \(C_b,C_V\) 固定。没有假设新增删除时段的真实向内功很小。它们只在有原出生门、限额和半径限制的核读数中得到上述误差。若没有[访问稿 (1)](visits.md) 的组内四次量比，则[逐时稿 (5)](proof.md) 仍可直接用原删除 \(K\) 和 \(\lambda_\partial\)，无需邻域转移。
