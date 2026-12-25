# 先把一份早期权差对应的回访有符号相加

沿用[主稿](proof.md) 的记号。本节给出两种必须同时满足的检验，分别对同一入口以后的条件平均和沿一条实际噪声的时间和作估计。所有条件平均都在确定的同一父解上，只对扩散噪声取平均。

## 1. 一格只保留一份早期权

令
\[
 \begin{gathered}
 H_0=1+\log\mathcal L+\epsilon_T L+\ell_T,\quad
 h=e^{-32H_0},\quad \eta=e^{-8H_0},\quad M=e^{8H_0},\quad
 \tau=h e^{-16H_0},\qquad \Lambda=(3\epsilon_T L+\ell_T)/4,\\
             e^{K'/4+\epsilon_T L/2}=\kappa^{-1/2}e^\Lambda .
 \end{gathered}
\]
用从 \(a\) 开始、长度 \(hR^2\) 的不交格 \(J\)，末格截短，左端 \(u=u_J\)。\(H_0\to\infty\) 且 \(H_0=o(L)\)。所以 \(\kappa\ll\tau\ll h\ll1\)。原格仍以 \(j\) 表示。令
\[
  z_i(w)=\mathbf1_{\{w\ge v\}}{\cal I}(w)e^{x_i(v,w)-K'/4}
        \in[0,1],\qquad
  b_j(t)=c_{R,j}(v,r',t)\sqrt{V(v)/V(t)}\,e^{-\epsilon_T L/2}
        \in[0,1] .
\]
出生前 \(z_i=0\)。定义 \(\sigma_p=s,\ \sigma_f=-s\)。依要估的项确定 \(\lambda_i(w)\) 和读数指标 \(m(t)\)，这里 \(\lambda_i\) 与源的水平 \(\lambda\) 分开。

| 读数 | \(\lambda_p\) | \(\lambda_f\) | \(m\) |
|---|---|---|---|
| 整对 \(A-C\) | \(z_p\) | \(z_f\) | 1 |
| 终点靠近的整对 | \((z_p-z_f)_+\) | \((z_f-z_p)_+\) | \(\mathbf1_{\rm near}\) |
| 终点靠近的 \(S_p\) | \((z_p-z_f)_+\) | 0 | \(\mathbf1_{\rm near}\) |
| \({\cal D}_f(t)\ge64H_0\) 上的整对或 \(S_p\) | \(z_p\) | 0 | \(\mathbf1_{\{{\cal D}_f(t)\ge64H_0\}}\) |

最后一行也可再限于终点靠近。任一行允许再乘不依 \(j\) 的同一个可测路径指标。各行各自检验，不相加。对固定 \(v,r',\lambda\)、端点对和方向，定义
\[
 \begin{split}
 T_i(t)=\{&v\le u,\ {\cal I}(t)=1,\ {\cal D}_i(t)\le16H_0,\
       R|u^r(t,Y_i(t))|\le M,\ A_{0,i}(u,t)\le\eta\},\\
 a_{i,R,J}(t)={}&\sigma_i\lambda_i(u)\,m(t)\,\mathbf1_{T_i(t)}
                    \sum_j b_j(t)\,g_{t,R,j}(Y_i(t)),\quad t\in J .
 \end{split}                                                       \tag{C1}
\]
\(A_{0,i}(u,t)\) 是[总量稿 (R1)](reuse.md) 在该小段的增量。原水平门 \(\lambda_R<\lambda\) 和确定半径档始终保留。令 \(a=a_p+a_f\)，这里与起始时间 \(a\) 的区别由函数记号 \(a(t)\) 表示。对表中所选原有符号功 \(P\) 有
\[
 P=\kappa^{-1/2}e^\Lambda
     \int\sum_{\rm 对}\frac1{r'}\sum_{R,J}
        \mathbb E\int_J a(t)\,dt\,d\vartheta+o(B).                \tag{C2}
\]
其中每次读数仍用真实终点。若同一端在同一格有两次非零读数，两时刻间的 \(y_i,{\cal D}_i\) 增量之和至多 \(\eta\)，故 \(Q_i\) 增量至多 \(2\eta\)，传播对数的变化至多 \(\eta\)。这里没有限制另一端在两次读取之间的运动。


## 2. (C2) 的误差逐项核对

先在确定半径档上按[上游 (B4)](../critical-cap-crossing-20261225/bounds.md) 去掉 \({\cal P}_i\)，总误差 \(O(B/\mathcal L)\)。在靠近行，可让权大的端支付权差，并在**该端自己的终点**读取 \(g\)。对整对，代数差与这种写法只差 \(\min(z_p,z_f)\) 乘两终点读数差。对 \(S_p\)，先把 \(f\) 端读数移到 \(p\) 端，用相消公式的一阶 Lipschitz 性。两种误差均由[上游位移界 (B5)](../critical-cap-crossing-20261225/bounds.md) 与 (R5)–(R6) 控制在 \(C\kappa^{2\alpha}\mathcal L e^\Lambda B=o(B)\)。最末行直接用 \(|S_p-A|\le |C|\) 和 (R5) 的偏差尾界，费用至多 \(Ce^{\Lambda-32H_0}B\)。此时另一端 \(A\) 仍留在式内。

暂用 \(\lambda_i(t)\)。它至多 \(z_i(t)\)，故可先按 (R5) 去掉 \({\cal D}_i(t)>16H_0\) 和 \(R|u^r(t,Y_i)|>M\)，费用至多
\[
                     Ce^\Lambda(e^{-8H_0}+M^{-1/2})B=o(B).
\]
在剩余时刻有 \(A_{0,i}(v,t)\le K'/4+16H_0\le C\mathcal L\)。固定出生、轨道和 \(R\)，至多一个格跨过 \(v\)。其余有读数且 \(A_{0,i}(u,t)>\eta\) 的格至多 \(C\mathcal L/\eta\) 个。每格取一个这样的时刻，从左端到该时刻的增量在不同格不交，最后一次仍受上述界约束。按终点支撑，单格的相关时钟长度至多 \(4h\)。每个 \(r'\) 至多 \(C\mathcal L\) 个档，故在这些被删时刻，(R4) 的前向因子可取 \(C e^\Lambda\mathcal L^2 h/\eta\)，反向仍至多 \(Ce^\Lambda\)。费用至多 \(Ce^\Lambda\mathcal L\sqrt{h/\eta}\,B=o(B)\)。

最后换成 \(\lambda_i(u)\)。直接权用[上稿 (F1)](../radial-reunion-20261225/freeze.md)，权差正部对两坐标各是一阶 Lipschitz，跨端误差在靠近指标内用 \(G_{1/8}^*\) 包络。为明确这里可用的格长，按该稿 (F2)–(F4)，指数平方系数
\[
 P_*^2e^{\epsilon_T L}
   =\exp\{K'/(2(1-2/\mathcal L))+\epsilon_T L\}
   \le C\kappa^{-1} e^{2\Lambda}
\]
因 \(K'\le 3L\) 终成立。故此次平移费用至多
\(C\mathcal L^{5/2}\sqrt h\, e^\Lambda B=o(B)\)。
误差可在保留指标之前取绝对值，允许 \(T_i(t)\) 依真实路径。上面各步骤同时证明 (C2) 对每一端的替换误差界，无需给两个读数分别重算 \(V(t)\)。

## 3. 两种时间和

对任意一组信号 \(d(t)\) 记
\[
 \begin{split}
 \langle F\rangle_* &=
   \int\sum_{\rm 对}\frac1{r'^2 H}\sum_{R,J}\mathbb E[F]\,d\vartheta,\\
 {\cal M}(d)&=\left\langle\left(\int_J d(t)dt\right)_+^2\right\rangle_*,
 \qquad
 {\cal J}(d)=\left\langle R^2\int_J |d(t)|^2dt\right\rangle_* .
 \end{split}
\]
两种信号分别为 \(a(t)\) 和
\(\bar a(t)=\mathbb E[a(t)\mid\mathscr F_u]\)，\(\mathscr F_u\) 保留同一对起点到格左端的公共噪声历史。\(v>u\) 的信号为零。各量也可用单独的 \(a_i,\bar a_i\)。由 \(v\) 允许未来长度 \(3\mathcal L^3 R^2\) 和档数界，候选 \(R,J\) 总数至多 \(C\mathcal L^4/h\)。取期望不改变 (C2)，故用一次 Cauchy–Schwarz 得
\[
 (P-o(B))_+^2
       \le\frac{C\mathcal L^4 e^{2\Lambda}}{\kappa h}
               G_z^W\,{\cal M}(\bar a),\qquad
 {\cal M}(\bar a)\le{\cal M}(a).                                 \tag{C3}
\]
对单端使用时左边取其在 (C2) 的有符号贡献。不通过把各时刻先取正部来估计 \({\cal M}\)。


另有
\[
            {\cal J}(\bar a)\le {\cal J}(a)\le C\delta^2\kappa B . \tag{C4}
\]
事实上两端平方分开上界，每端用 \(\lambda_i(u)\le z_i(u)\)，每个 \(t,R\) 至多三格 \(j\)。先把该端以外的条件去掉，再用 \(1/H\le1/|\partial_z W(v,r',z_i)|\) 作[单端换元](../edge-return-20261225/edges.md)。固定 \(R,J,t\)，沿终点逆流，\(v\le u\) 共用同一条到 \(u\) 的前史。此时
\[
 \int_a^u z_i(u)^2\frac{dv}{R_i(v)^2}
 \le\int_a^u\mathbf1_{\{E_i(v,u)\le K'\}}
      e^{-2(K'/4-y_i(v,u))-2D_{x,i}(v,u)}
                         \frac{dv}{R_i(v)^2}\le 2 .
\]
右边用 (R2)，指数中的两项各积分至多 \(1/2\)，再乘二。第一处 \(z_i\) 仍可能含另一端，严格的换元顺序是先取中间的单端上界。最后用 \(\sum_{R,j}\int R^2\|g_{t,R,j}\|_2^2dt\le C\delta^2\kappa B\)。这也证明单端版本。这里没有把固定 \(v\) 的格数再乘一次。

## 4. 后面还剩多少净正功

对 \(d=a,\bar a\) 分别定义
\[
 \mathcal K_\tau(d)=
 2\left\langle\int_J d(t)
       \left(\int_{t'\in J,\ t'>t+\tau R^2}d(t')dt'\right)_+dt\right\rangle_* .
\]
有
\[
     {\cal K}_0(d)={\cal M}(d),\qquad
     |{\cal K}_\tau(d)-{\cal M}(d)|\le 2\tau{\cal J}(d).          \tag{C5}
\]
第一式是对未来积分的正部平方求导并从格末反向积分。第二式只用正部的一阶 Lipschitz 性和 \(2|uv|\le u^2+v^2\)，近邻带在两个方向的单边长度都至多 \(\tau R^2\)。\({\cal K}_\tau\) 本身可为负。若把每次正贡献都单独留下，第一式一般不再成立。

若原 \(P\ge cB,\ c>0\) 固定，由 (C3)–(C5) 和 \(\mathcal L^4 e^{2\Lambda}\tau/h\to0\) 得
\[
 \boxed{\quad
   {\cal K}_\tau(\bar a),\ {\cal K}_\tau(a)
        \ \ge\ c_1\,\frac{\kappa h B}{\mathcal L^4 e^{2\Lambda}} .
 \quad}                                                          \tag{C6}
\]
\(c_1>0\) 可依 \(c\)。完整 \(a\) 保留了两端之间的交叉影响。另因 (C2) 有两项，至少一个固定方向分量的贡献达到 \(cB/3\)，该端的 \(\bar a_i,a_i\) 也各自满足 (C6)，常数可减小。若已汇总两种左右排序，先从有限个方向中选一个。单端版本用来定位，不能再加到完整读数上。

特别地，只靠小于 \(\tau R^2\) 的短促聚集或每格只有一次孤立读取，不能维持这部分原功。要在同一端达到 (C6)，有正读数的时刻之后，隔开这段时间，再合并剩余时刻仍须有足够净正功。对 \(\bar a\) 而言，先给定同一早期历史，再对未来取条件平均。对 \(a\) 而言，两次读数在同一条未来轨道上。两者的平方不能互换。这里只要求加权总量，没有要求每一对或每一时刻都保持同号。
