# 原出生反差与早缓冲生成的偶部

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 84dd4802f7ae3157d7d20749454d764c14ed707b。承接 [#333 同一移动端点的反射缺陷](../xi-moving-pole-reflection-defect-20261208/README.md) 与 [#330 原长接收层自身功](../xi-receiver-pole-outer-reference-20261208/README.md)。

把 #333 的同一个反射比较传播延伸到出生时刻。其缓冲后偶部精确分成原出生镜像反差与早段真实漂移生成的偶部。新产生的正功在有界原接收时权下可任意小。继承的镜像反差也有统一核界，允许在同一分账内支付远距离和薄近端部分。

## 1. 同一原终端的三项恒等式

沿用三维全空间、黏性一、无外力、严格轴对称、有限能量、环量有界的同一强父解及正规前缀。只读 #330 的原晚超额窗 \(W\) 上、通过其输运可比条件 (1) 和 \(q\ge q_{0,j}\) 的原完整长接收层 \(\mathscr A\)。沿用原接收门、原系数 \(a_{I,J}\)、两个自身终端 \(\Phi_a=K_{y_a}\mathbf1_{E_a}\)、出生测度 \(\Sigma_s=\sum_I(\delta_{(r,z_R^I)}-\delta_{(r,z_L^I)})\) 与真实 \(\sigma_v=\Sigma_s T^b_{s,v}\)。记
\[
 M=M_j,\quad d=t-s,\quad l=\sqrt d,\quad \chi=\min(1,M^2r^2),\quad
 U_J=\rho/l,\quad S=\sum_I\min(1,M|I|).
\]
这里 \(\beta_J=1\)、\(a_{I,J}\chi U_J=4H\beta_J\)、\(Ml\asymp_\Lambda1\)，且相应的物理耗散 \(\mathscr D_b(s,t)=\int_s^t\|\nabla b(v)\|_{2,\mu}^2\,dv\lesssim_\Lambda l\)，\(d\mu=r\,dr\,dz\)。零实际缓冲占据的原组净功为零，可省去。

取一次固定 \(\gamma_*>0\)，小于实际倍增保护常数及下面短时梯度吸收需要的常数。写 \(v_2=s+\gamma_* M^{-2}\)、\(v_1=s+(\gamma_*/2)M^{-2}\)。按 #198 和 v0.57，同一真实父速度在 \([s,v_2]\) 有 \(\|b\|_\infty\le CM,\ \|b^r/r\|_\infty\le CM^2\)。选 \(w=s+\gamma M^{-2}\)，\(0<\gamma\le\gamma_*/4\)，且 \(v_2\le s+d/4\)。这些条件来自原出生档的正规时间余量。[出生档速度与五维共轭](../signed-adjoint-axial-variance-and-receiving-tail-20261203.md) · [v0.57 实际倍增间隙](../xi-v057-comparable-radial-shell-survival-20261202.md)

对每端延用 #333 的 \(c_a(v)=\zeta_a-\int_v^t\upsilon\) 于 \(w\le v\le t\)，在 \(s\le v<w\) 取固定 \(c_a(v)=c_a(w)\)，等价于早段取 \(\upsilon=0\)。这里 \(\upsilon\) 仍按 #315／#328 原规则选定。令 \(y=z-c_a(v)\)、\(J_0(r,y)=(r,-y)\)，并写
\[
 B_a=(b^r(r,c_a+y),\,b^z(r,c_a+y)-\upsilon),\quad
 \bar B_a=(B_a+\mathscr R B_a)/2,\quad e_a=(B_a-\mathscr R B_a)/2 ,
\]
其中 \(\mathscr R B(r,y)=(B^r(r,-y),-B^z(r,-y))\)。系数 \(\bar B_a\) 物理散度为零，轴向平移速度在其中消去。令 \(g_{a,v}\) 为 \(\Phi_a\) 在中心坐标中按 \(L_{-1}+\bar B_a\cdot\nabla\) 向 \(v\) 反传的原轴杀死读数。它关于 \(y\) 偶对称，在 \(v\ge w\) 就是 #333 的 \(\bar g_{a,v}\)。记 \(\tilde\sigma_{a,v}\) 为真实 \(\sigma_v\) 移到同一坐标的测度，\({\rm ev},{\rm od}\) 是关于 \(J_0\) 的偶部、奇部。

对 \(Q_a=a_{I,J}\int T^b_{s,t}\Phi_a\,d\Sigma_s\)，在 \(v\) 配对 \(g_{a,v}\) 与真实 \(\tilde\sigma_{a,v}\)，得到
\[
 \boxed{\quad Q_a/a_{I,J}
 =\langle g_{a,s},\tilde\sigma_{a,s}^{\rm ev}\rangle
 +\int_s^w\langle e_a\cdot\nabla g_{a,v},\tilde\sigma_{a,v}^{\rm od}\rangle\,dv
 +\int_w^t\langle e_a\cdot\nabla g_{a,v},\tilde\sigma_{a,v}^{\rm od}\rangle\,dv .\quad}
 \tag{1}
\]
因为 \(g\) 偶而 \(e\cdot\nabla g\) 奇，三项读取各自所示的实际测度部分。前两项之和恰等于 #333 的早缓冲后偶部读数。原自身功为 \(Q_L-Q_R\)。实际交叉功和其余原组仍按 #330 处理。

也可在截轴上先对离轴光滑偶终端相加两个 Duhamel 式。在早段，下面的短时估计给 \(e_a\cdot\nabla g_{a,v}=O(\chi)\)，紧接出生时对固定端点的配对有界。轴上 \(L_{-1}r^2=0\)，共用截轴的误差随截轴半径趋零。晚段由 #333 的物理能量与真实占据界取极限。对硬截取终端用物理 \(L^2\) 近似，晚段能量与早段距离终端的正时长 Nash 界均可传递。先处理有限端点，再以宽度与原 coarea 界取整层。

## 2. 保留端点宽度的早段生成界

以下省略端点下标 \(a\)。在 \([s,v_2]\)，\(\bar B\) 的有界漂移和 \(\bar B^r/r\) 常数仍用同一真实出生档。Nash 的 \(L^1\to L^\infty\) 和次概率性作用于单端弱 \(L^3\) 核，在 \(v_2\) 给 \(\|g_{v_2}\|_\infty\le C U_J\)。径向比较 \(L_{-1}+\lambda r\partial_r\)，\(\lambda=CM^2\)，在时长 \((\gamma_*/2)M^{-2}\) 的存活率至多 \(C_{\gamma_*}\chi\)。例如平方半径的比较算子为 \(4x\partial_{xx}+2\lambda x\partial_x\)，其从 \(1\) 反传的存活函数为 \(1-\exp(-a(h)x)\)，\(a(h)=\lambda/[2(1-e^{-2\lambda h})]\)，在 \(\lambda=0\) 取 \(1/(4h)\)。因此 \(g_{v_1}/\zeta_M\) 有界于 \(C_{\gamma_*}U_J\)，其中 \(\zeta_M(r)=M^2r^2/(1+M^2r^2)\asymp\chi\)。

把 \(g/\zeta_M\) 在 \((x,y)\in\mathbb R^4\times\mathbb R\)、\(r=|x|\) 上提升。相应热方程的漂移与零阶项有界于 \(CM,CM^2\)。设 \(h\) 为从 \(v_1\) 向左计时。在时长 \((\gamma_*/2)M^{-2}\) 内，最大值原理控制函数上确界，热 Duhamel 对 \(\sup_{h>0}\sqrt h\|\nabla_5 f(h)\|_\infty\) 的漂移系数至多 \(CM\sqrt{(\gamma_*/2)M^{-2}}\int_0^1[u(1-u)]^{-1/2}du\)，固定 \(\gamma_*\) 后可吸收。对有界初值可先平滑再用正时长估计取极限。故对 \(s\le v\le w\)，有
\[
 |\partial_y g_{a,v}|\le C_* U_J M\chi,\qquad
 |\partial_r g_{a,v}|\le C_* U_J M\min(1,Mr).
 \tag{2}
\]
常数 \(C_*\) 对 \(\gamma\downarrow0\) 一致。这里晚段的 \(\bar B_a\) 在 \([w,v_2]\) 仍用原早档速度界，且选定的轴向平移速度从 \(\bar B_a\) 中消去。早段留出的正时长是 \(v_1-w\ge(\gamma_*/4)M^{-2}\)。

记实际早段缺陷幅度
\[
 E_a(v)=\|e_a(v)\|_\infty+M^{-1}\|e_a^r(v)/r\|_\infty,\qquad s\le v<w.
\]
原早档给 \(E_a(v)\le CM\)。由 (2)，奇函数 \(e_a\cdot\nabla g_{a,v}\) 的绝对值至多 \(C_*U_J M E_a(v)\zeta_M\)。用同一个五维共轭对真实短段 \(T^b_{s,v}\) 估计有界的归一化终端。取真实同半径端点差可用有界差，或用 \((v-s)^{-1/2}\) 乘轴向长度的梯度界。设
\[
 G_a^{\rm early}=(\chi U_J)^{-1}\int_s^w
                \langle e_a\cdot\nabla g_{a,v},\tilde\sigma_{a,v}^{\rm od}\rangle\,dv .
\]
由于奇函数可在完整 \(\tilde\sigma_{a,v}\) 上读，所得上界为
\[
 |G_a^{\rm early}|\le C_* M\int_s^w E_a(v)
                  \sum_I\min(1,|I|/\sqrt{v-s})\,dv
 \le C_*\gamma\sum_I\min(1,M|I|/\sqrt\gamma)
 \le C_*\sqrt\gamma\,S .
 \tag{3}
\]
第二步用 \(\int_0^\delta\min(1,a/\sqrt h)dh\le2\delta\min(1,a/\sqrt\delta)\)。式 (3) 因此也覆盖任意短的出生区间，并在实际早段反射缺陷为零时给零。

## 3. 继承反差的核可继续定位

设 \(x>0\)。仍在原出生时刻 \(s\) 读 \(c_a(w)\) 两侧，左端以负半侧为外，右端以正半侧为外，记指示为 \(A_{o,a}(x),A_{i,a}(x)\)。令
\[
 \mathcal W_a(x)=-\partial_y g_{a,s}(r,x)/(\chi U_J).
\]
由 \(\tilde\sigma_{a,s}=-\partial_y\mathbf1_{\Omega_h}(c_a(w)+y)\) 和偶性，(1) 两端的原符号给
\[
 B^{\rm birth}=(\chi U_J)^{-1}\sum_a\epsilon_a
                 \langle g_{a,s},\tilde\sigma_{a,s}^{\rm ev}\rangle
      =\sum_a\int_0^\infty \mathcal W_a(x)(A_{o,a}(x)-A_{i,a}(x))\,dx ,
 \tag{4}
\]
其中 \(\epsilon_L=1,\epsilon_R=-1\)。本稿保留 \(\mathcal W_a\) 的符号。径向漂移依赖轴坐标，求轴向导数时会读到 \(\partial_y\bar B^r\,\partial_r g\)，故 #330 的无漂移单调性在本式中需另证。

在同一个 \(r\lesssim_\Lambda l\) 的原组，有统一界
\[
 |\mathcal W_a(x)|\le \frac{C_{\Lambda,*}}l
          \min\bigl\{(x/l)^{1/2},(1+x/l)^{-3}\bigr\}.
 \tag{5}
\]
**近端。** 对 (2) 的有界共轭解，在从 \(v_1\) 到 \(s\) 的正反传时长 \(h_1=(\gamma_*/2)M^{-2}\)，用热核梯度的 \(C^\alpha\) 平移差 \(L^1\) 界 \(C_\alpha h^{-(1+\alpha)/2}\)。取 \(\alpha=1/2\)，将 Duhamel 源的 \(\|\cdot\|_\infty\) 界 \(C U_J(M h^{-1/2}+M^2)\) 卷积，端点指数均小于一，得到 \([\partial_y (g_{a,s}/\zeta_M)]_{C_y^{1/2}}\le C_*U_J M^{3/2}\)。在反射平面，该轴导数为零。将 \(Ml\asymp_\Lambda1\) 代回可得 (5) 的近支。

**远端。** 在 \([v_2,t]\)（以及任意从其中稍后时刻开始的尾段），\(\|\bar B_a(v)\|_6\le\|b(v)\|_6\) 由反射平均和物理平移给出。由轴杀死 Nash \(L^6\to L^\infty\)、Sobolev 和时间 Cauchy–Schwarz，
\[
 \sup_{u\in[v_2,t],X}
 \mathbb E_{u,X}\int_u^{t\wedge\kappa}|\bar B_a(v,X_v)|\,dv
 \le C d^{1/4}\sqrt{\mathscr D_b(s,t)}\le C_\Lambda l .
\]
这里 \(\kappa\) 是杀死时刻。指数展开及有序积分迭代得到该位移量除以 \(C_\Lambda l\) 的指数矩有界。布朗位移也在 \(l\) 尺度有指数尾，径向的 \(-1/R\) 向轴。于是轴向位移与外向径移都有 \(l\) 尺度指数尾，且存活终点 \(\mathbb E[R_t^2;\kappa>t]\le C_\Lambda(r^2+l^2)\) 对任意起始 \(r\) 成立。[v0.51 物理 Nash 与指数矩](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) · [#320 径向外移](../xi-signed-occupation-shell-load-20261208/README.md)

在 \(v_2\) 从轴坐标 \(y\) 读 \(\widetilde\Phi_a\)。若 \(|y|\ge l\)，把终点分为轴位移至多 \(|y|/2\) 及其补集。前者用 #330 的同一旋向核界 \(C\rho R_t^2/|y|^3\)，后者用上述指数尾质量、\(Cl^{-3}\) 的比较核密度和弱 \(L^3\) 分层。小 \(|y|\) 用全 Nash。写 \(p_r(r)=1+(r/l)^2,\ p_z(y)=(1+(y/l)^2)^{3/2}\)，得到
\[
 |g_{a,v_2}(r,y)|\le C_\Lambda U_J\,p_r(r)/p_z(y).
 \tag{6}
\]
该论证允许原 \(E_a\) 半径任意，角向核和实际的 \(L^6\) 范数给出常数。

从 \(v_2\) 反传到 \(v_1\) 时，径向比较的存活和二次矩给
\(\mathbb E[p_r(R);\kappa>v_2]\le C_*\chi p_r(r)\)。确实比较过程的存活二次矩至多 \(e^{2\lambda(v_2-v_1)}r^2\)，且 \(r^2/l^2\le C_\Lambda\chi p_r(r)\)。轴向 \(p_z(y)/p_z(Z)\le C(1+|Z-y|/l)^3\)，在这个短段可由有界轴向漂移加轴向布朗增量支配。径向支配过程只用径向布朗噪声，故其存活和矩可以与上述轴向上界相乘。由 \(\chi p_r(r)\asymp_\Lambda M^2r^2\)，得到 \(p_z g_{a,v_1}/(M^2r^2)\) 的全空间有界性。在 \([s,v_1]\) 同样用比较二次矩保持其有界性。

对 \(f=p_z g/(M^2r^2)\) 应用 (2) 的短时五维 Duhamel。径向 \(r^2\) 共轭产生 \(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{yy}\) 和零阶项 \(2\bar B^r/r\)。轴向 \(p_z\) 共轭再增加 \(O(l^{-1})\) 的一阶项及 \(O(l^{-2}+M/l)\) 的零阶项，由 \(p_z\) 的对数导数直接得到。因此 \(\|\partial_y f(s)\|_\infty\le C_{\Lambda,*}U_J/l\)。在原 \(r\lesssim_\Lambda l\) 处有 \(M^2r^2\le C_\Lambda\chi\)，恢复 \(g\) 的权重得 (5) 的远支。

## 4. 回到原超额窗

按 #310／#330 记 \(dm=H\beta_J\,d\lambda\)、\(L_j=L_j(W;\tau_0)\) 与 \(P_j^*=P_j^*(W)\)。在原层 \(s\in\mathcal I_j\) 上，用 (5) 分 \(x<\lambda_j l\)、\(\lambda_j l\le x\le A_jl\)、\(x>A_jl\)。这里 \(0<\lambda_j\le1/2\)、\(A_j\ge1\)。两侧用 \(|A_{o,a}-A_{i,a}|\le \mathrm{TV}(\mathbf1_{\Omega_h})\) 支配。对 \(x/l\) 积分、再按原 coarea 和全档接收前缀计量，得到两端区域的原绝对功上界
\[
 C_{\Lambda,*}\sum_j \bigl(\lambda_j^{3/2}+(1+A_j)^{-2}\bigr)P_j^* L_j .
 \tag{7}
\]
这里仍用 #330 的出生变差上界 \(D_j^*=\min(D_c,M_j\int r|G_0|d\mu)\)，以及原接收权 \(V(t,l)/l\)。这些是同一原门的非负计量。给定任意 \(\epsilon_{\rm near},\epsilon_{\rm far}>0\)，选
\[
 \lambda_j=\min\{1/2,(\epsilon_{\rm near}/(C L_j))^{2/3}\},
 \qquad A_j=\max\{1,(C L_j/\epsilon_{\rm far})^{1/2}\} .
\]
\(L_j=0\) 时取 \(1/2,1\)。由 \(\sum_j P_j^*\le P_c(W)\)，(7) 至多 \((\epsilon_{\rm near}+\epsilon_{\rm far})P_c(W)\)。按 #330 (9)，剩余最大物理镜像距离 \(A_jl\le C a_W\)，其中 \(a_W=\int_W A_{\rm in}\) 是同一实际接收变差尾量。中段 (4) 保留完整符号。[#310 原档时权](../xi-pair-width-receiver-gate-20261208/README.md) · [#330 同端镜像分账](../xi-receiver-pole-outer-reference-20261208/README.md)

记 \(B^{\rm birth,mid}_{\mathscr A}=4\int_{\mathscr A}B_{\rm mid}^{\rm birth}\,dm\)、\(S_{\mathscr A}=\int_{\mathscr A}S\,dm\)，且 \(\mathcal I_{\mathscr A}\) 沿用 #333 (8) 的原晚段缺陷作用量。由 (1)、(3)、(7) 和 #333 (6) 得
\[
\begin{split}
 \mathcal R_{\mathscr A}^{\rm own}(W)\le{}&
 B^{\rm birth,mid}_{\mathscr A}
 + C_{\Lambda,*}\sqrt\gamma\sum_j P_j^*L_j
 + C_{\Lambda,\gamma}\sqrt{S_{\mathscr A}\mathcal I_{\mathscr A}}\\
 &+(\epsilon_{\rm near}+\epsilon_{\rm far})P_c(W).
\end{split}
 \tag{8}
\]
在原 \(L_j\le K\) 的整层子集，宽度和满足 \(S\) 的原窗积分至多 \(C K P_c(W)\)，且第二项在该子集至多 \(C_{\Lambda,*}\sqrt\gamma K P_c(W)\)。因此固定 \(K\) 后，可预先选一个统一 \(\gamma\) 支付任意指定的早段份额。随后以该 \(\gamma\) 计算真实缓冲占据、原位移和晚段常数。超出 \(K\) 的档仍保留 (3) 的实际读数及原有的上界。

更具体地，在该有界档子集 \(\mathscr A_K\) 上，若原自身净功至少为 \(\theta P_c(W)>0\)，且 \(B^{\rm birth,mid}_{\mathscr A_K}\le \theta P_c(W)/4\)，取两个空间费用与早段费用合计至多 \(\theta P_c(W)/4\)。则 (8) 迫使 \(\mathcal I_{\mathscr A_K}\ge c_{\Lambda,\gamma}\theta^2 P_c(W)/K\)。将 #333 (7a) 的原物理时间读权记为 \(M_{\mathscr A_K}(v)\)，把同式的附加位移费用合计记为 \(\mathcal J_\Delta\)。对任意 \(K_b>0\)，必有
\[
 \int_{W\cap\{M_{\mathscr A_K}>K_b\}}
       M_{\mathscr A_K}(v)\|\nabla b(v)\|_{2,\mu}^2\,dv+\mathcal J_\Delta
 \ge c_{\Lambda,\gamma}\theta^2 P_c(W)/K-K_b\mathscr D_b(W).
 \tag{9}
\]
这将所需的高读权或附加位移系在一个已经定量约束出生中距反差的实际净功上。[#333 原读权和位移费用](../xi-moving-pole-reflection-defect-20261208/README.md)

式 (8) 整体替换 #333 的 \(B_{\mathscr A}^{\rm sym}+C\sqrt{S_{\mathscr A}\mathcal I_{\mathscr A}}\) 分账，晚段沿用其原量。空间费用只为 (4) 领取一次，#330 的真实交叉功、补集近远功与既有长滞后份额分别在原位置。剩下的量是中距实际出生反差、高 \(L_j\) 的早段误差、晚段高读权及附加位移。原互补余额、\(P_c/256+C\) 和首次奇异同族 Hall 继续开放。

实质推进是将缓冲后偶部的未付读数，压缩为物理距离收缩的原出生中距反差、以及可按有界原时权支付的实际生成量。(9) 使小出生反差下的持续正功有了明确的晚段判据。下一项是在同一原超额窗对中距反差使用真实旋流出生演化，或定量检验 (9) 的读权集中能否在原物理耗散下持续。连续部分为手工解析，待独立复核。[1,006 组有限有理复算](check.py) 检查反射、短时宽度、共轭、远近权与原窗分账。BRK 线上根仍限归一化周期瞬时场。
