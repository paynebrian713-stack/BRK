# 双端轴向耗散和实际到达概率的原余功估计

2026-12-06（Asia/Shanghai），NS-01。推导基准 main 08a1501ea12272253d90038961cc690557d06262。承接 [#291 实际轴向耗散](../xi-angular-variation-dissipation-20261206/README.md)、[#289 原整门有符号正核](../xi-whole-gate-axial-sign-20261206/README.md)、[#204 真实末段](../true-terminal-drift-and-circulation-defect-20261204.md)。在 #291 的原补集内恢复实际超阈值出生导数，对出生和接收两端使用同一个带径向权的耗散估计。保留真实扩散的到达概率，得到新的原功小性与剩余条件。

## 1. 在整门上恢复真实超阈值出生

固定原三维无外力、黏性一、严格轴对称的有限能量强父解，原 \(\ell\ge k>0\) 及所有 \(a\le T<T_*\) 的正规前缀。沿用 \(f=u^\theta\)、\(F=f/r\)、\(\Gamma=rf\)、\(W=\partial_z f\)、\(d\mu=r\,dr\,dz\)、\(m_a=m(a)\) 和 \(P(T)=P_c(a,T)\)。\(H_q=(F^2-q^2)_+\)、\(G_q=\partial_z H_q\)，\(G_0=\partial_z F^2\)。实际子午漂移为 \(b\)，真实传播和物理对偶分别为 \(S_b(t,s)\)、\(T_{s,t}=S_b(t,s)^*\)。\(\eta_t(s)\) 及真实接收集合 \(B\) 仍由 #204 的原 \(G_0\) 读取定义。以下仍按原门工作。

在尚未加入任何空间或到达掩码时，写 \(G_0=G_\ell+\partial_z\min(F^2,\ell^2)\)。对每个接收 \(t\)，低源标签在 \(v\in[a,t]\) 的方程为
\[
 (\partial_v+b\cdot\nabla-L_5)\Omega_{\rm low}(v;t)
 =\eta_t(v)\partial_z\min(F(v)^2,\ell^2),\qquad
 \Omega_{\rm low}(a;t)=0 .
\]
这里 \(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。用物理 \(L^2(d\mu)\) 能量、\(\operatorname{div}b=0\)、轴项的有利号及 \(\min(F^2,\ell^2)\le\ell|F|\)，得
\(\|\Omega_{\rm low}(t;t)\|_{2,\mu}\le C\ell(\int_a^t\|F(v)\|_{2,\mu}^2dv)^{1/2}\)，统一于 \(0\le\eta_t\le1\)。具体地轴向分部后用 \(\| \eta_t\min(F^2,\ell^2)\|_2\|\partial_z\Omega_{\rm low}\|_2\) 吸收到一次真实扩散。按 [NS-152 §2](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 和 [NS-154 (154.4R)](../radial-stretch/NS-154-matched-threshold-memory-20261129.md#L39-L50) 的同一 Hodge 界，生成压缩 \(U_{\rm low}\) 的 \(L^6(d\mu)\) 统一有限，而 \(\|rH_k(t)\|_{6/5,\mu}\le\|f(t)\|_{3,\mu}\|F(t)\|_{2,\mu}\) 的时间积分有限。故
\[
 \left|\mathcal C^{G_0}_{B}(a,T)-\mathcal C^{G_\ell}_{B}(a,T)\right|\le C_\ell .
\tag{1}
\]
两项对照用同一 \(B,\eta,H_k\)、真实传播及所有 \(T\)。整门只计这一次加性误差，后续接收位置和路径切分施加在 \(G_\ell,G_k\) 上。由于 \(|G_\ell|\le|G_0|\)，#291 的已有绝对界可用于高源，包括原 \(S(t)\) 出生权上界。

## 2. 实际到达事件的正核估计

用 #289 的角向 Newton 正核 \(K(X,y)\)。在 \(X=(R,Z),\,y=(\rho,\zeta)\) 的子午坐标中，\(K_y(X)=K(X,y)\ge0\)，且
\[
 K_y(X)\le C\rho\langle|X-y_\vartheta|^{-1}\rangle_\vartheta .
\]
右侧是三维一阶倒距离核作用在单位圆周概率测度。对截断半径 \(C\rho/u\) 分近远、对近端 \(L^1\) 量再用 Chebyshev，得到固定每个 \(y\) 的
\(\mu\{K_y>u\}\le C(\rho/u)^3\)。这使用物理测度，角平均先于分布函数。亦可参照 [Gallay 与 Šverák 的轴对称 Newton 核](https://archive.numdam.org/articles/10.5802/cml.25/) 和 [#289 正核](../xi-whole-gate-axial-sign-20261206/README.md#2-把终端轴向导数放回接收场)。

令 \(d=t-s,\ s\in\mathcal I_j\)，\(\chi_j(r_x)=\min(1,M_j^2r_x^2)\)。记真实次概率转移为 \(T_{s,t}(x,dX)\)，以 \(X\) 表示存活时到达截面的点。原有效时间对的出生短窗及之后的物理 Nash 界给
\[
 T_{s,t}(x,\text{全空间})\le C_0\chi_j(r_x),\qquad
 T_{s,t}(x,E)\le C_1\chi_j(r_x)d^{-3/2}\mu(E)
\tag{2}
\]
对所有可测终点集 \(E\)。短窗长度 \(\le d/4\)，先作真实轴存活，在剩余时间上用 \(L^1\to L^\infty\) Nash。这里仍是同一个实际对偶，参见 [v0.51 (51.4)](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md#L50-L79)、[v0.57 (57.2)](../xi-v057-comparable-radial-shell-survival-20261202.md#L22) 和 [Carlen–Kusuoka–Stroock 的 Nash 方法](https://www.numdam.org/item/AIHPB_1987__23_S2_245_0/)。轴上的点按零读数处理。

置 \(\gamma_E=T_{s,t}(x,E)/(C_0\chi_j(r_x))\in[0,1]\)，其中 \(E\) 可以由 \((s,t,x,y)\) 决定。定义 \(\mathcal K^E(s,t,x,y)=T_{s,t}(K_y\mathbf1_E)(x)\)。由层析尾积分和 (2)，
\[
 \begin{split}
 \mathcal K^E(s,t,x,y)
 &\le C\chi_j(r_x)\int_0^\infty
   \min\bigl(\gamma_E, (\rho/(u\sqrt d))^3\bigr)\,du\\
 &\le C\chi_j(r_x)\frac{\rho}{\sqrt d}\gamma_E^{\,2/3}.
 \end{split}
\tag{3}
\]
最后一步分割于 \(u=\rho\,\gamma_E^{-1/3}/\sqrt d\)，单位积分为 \(3\gamma_E^{2/3}/2\)。此外若 \(E\) 的终点都满足 \(|X-y|_{\rm 子午}\ge h\)，则全部角度的距离至少 \(h\)，所以
\[
 \mathcal K^E(s,t,x,y)\le C\chi_j(r_x)\frac{\rho}{h}.
\tag{4}
\]
(3) 直接使用弱 \(L^3\) 分布界，保留 \(2/3\) 次方及全径向原读数。有限前缀可先用截轴转移，有界终端近似后取真零轴迹极限。对任一固定 \((s,t,x,y)\)，也可直接用原真实正转移核对 \(K_y\wedge M\) 取单调极限。积分在原非空时间门的出生间隙和 #289 的双端变差界下合法。

## 3. 同一个耗散估计用到两端

定义实际正测度
\[
 d\lambda_q(v,x)=\sqrt{m_a}\,
 \mathbf1_{\{|F(v,x)|>q\}}r_x^{-5/2}|W(v,x)|\,d\mu(x)dv,
 \qquad q\in\{\ell,k\}.
\]
令 \(\lambda_q(T)=\lambda_q([a,T]\times\mathbb R^3_{\rm axi})\)。\(\ell\ge k\) 给 \(\lambda_\ell\le\lambda_k\)，两端沿用同一个 #291 (5)，若 \(P(T)\to\infty\) 则有
\[
 \lambda_\ell(T)\lambda_k(T)=o(P(T)).
\tag{5}
\]
若 \(P\) 有界，两个量一致有限。设
\[
 H(s,t,x,y)=\frac{|\Gamma(s,x)\Gamma(t,y)|}{m_a\sqrt d}
             \chi_j(r_x)\sqrt{\frac{\rho}{r_x}} .
\tag{6}
\]
从 \(G_q=2F W/r=2\Gamma W/r^3\) 在原高阈值区成立，(3)–(4) 给出同一个符号读数的精确式与上界。具体地，原 \(G_\ell(x)G_k(y)\) 的绝对核积分可写成
\[
 4\int \eta_t(s)
 \frac{|\Gamma(s,x)\Gamma(t,y)|\,\mathcal K^E(s,t,x,y)}
       {m_a\sqrt{r_x\rho}}\,
 d\lambda_\ell(s,x)d\lambda_k(t,y).
\tag{7}
\]
其中积分限于原 \((s,t,x,y)\) 的条件。想恢复原功 \(q[H_k]=-\mathscr P G_k\)，在同一式乘
\(-\operatorname{sgn}(F(s,x)W(s,x))\operatorname{sgn}(F(t,y)W(t,y))\) 即可。括号内的非负系数分别至多 \(C H\gamma_E^{2/3}\) 和（对 (4)）\(C H\sqrt d/h\)。这一步使用实际出生位置的环量和相应导数，接收时刻不再以全部出生权 \(S(t)\) 乘一个统一的终端量来估计。

在同一个真实父史中固定 \(L>0\)。
- 若 \(H\le L\)，把整个转移计入本步的绝对控制。
- 若 \(H>L\)，设
\[
 h_L(s,t,x,y)=H\sqrt d/L
 =\frac{|\Gamma(s,x)\Gamma(t,y)|}{L m_a}
  \chi_j(r_x)\sqrt{\rho/r_x}.
\tag{8}
\]
在 \(|X-y|_{\rm 子午}>h_L\) 的实际到达上用 (4)。
- 只对 \(|X-y|_{\rm 子午}\le h_L\) 定义 \(\gamma_L\)，即该球的实际次概率除以 \(C_0\chi_j(r_x)\)。当 \(H\gamma_L^{2/3}\le L\) 时用 (3)。

三份是不交的时间、位置和转移读数，合计由 (5)–(7) 控制为 \(C L\lambda_\ell(T)\lambda_k(T)=o(P(T))\)。所以原任一可测补集上的这三份合计都满足 \(\epsilon P(T)+C_{\epsilon,L}\) 对每个 \(\epsilon>0\) 与所有正规前缀成立。它们的补集同时要求
\[
 H>L,\qquad
 |X-y|_{\rm 子午}\le h_L(s,t,x,y),\qquad
 \gamma_L>(L/H)^{3/2}.
\tag{9}
\]
还可沿同一事后父史将 \(L\) 选为缓慢趋无穷的非减函数 \(L(t)\)，使 \(L(T)\lambda_\ell(T)\lambda_k(T)=o(P(T))\)。构造与 #291 最后一段相同，在比值已经低于 \(2^{-2n}\) 的正规末段令 \(L(t)=n\)。保持固定 \(L\) 已足用于下述预算。

## 4. 原失败序列及具体尺度范围

先保留 #204 的 \(B\) 外费用，然后在 \(B\) 上执行一次 (1)。对 \(G_\ell,G_k\) 先按 #291 拆原接收径向外区，再在内区处理 #291 已付的实际终端项，最后在它们的实际补集上执行 (8)–(9)。每一部件来自同一个原线性读数。近到达选择施加在 \(K_y\) 和真实转移上，终端仍是已经求出的 \(G_k\)。这避开了把一个依赖轴向位置的掩码当作可直接对 \(H_k\) 微分的权。

如果原 \(\mathcal C^{G_0}[\eta]-P(T)/192\to+\infty\) 沿某个首次奇异失败序列成立，扣除外区固定份额 \(\delta P(T)\) 后，余下的同一个 \(B\) 上、同时违反 #291 的小性条件并满足 (9) 的有符号功在同序列的归一化下极限至少为 \(1/192-\delta\)。尤其**反号项合计仍须压过同号项**。范围从单端大权重收紧到了实际双端环量与到达概率的共同要求。若给径向外区 \(P_c/1536\)，给 #291 已付项和本稿已付项各 \(P_c/3072\)，原全余项仍合计预留 \(P_c/768\)，剩余的充分目标仍是 \(P_c/256+C\)。

在 \(r_y\le R/M_n,\ n\ge j+J\) 的峰值单位近轴接收区内，由 \(\chi_j(r_x)/\sqrt{r_x}\le\sqrt{M_j}\) 得
\[
 h_L\le \frac{\|\Gamma\|_\infty^2\sqrt R}{L m_a}\,2^{-(n-j)/2}.
\]
因此剩余的大权重需要真实转移到同一个接收者的这个紧邻域。固定档差、\(d\asymp M_j^{-2}\)、\(r_x\asymp M_j^{-1}\)、\(r_y\asymp M_n^{-1}\) 时，(6) 约为
\((|\Gamma(s,x)\Gamma(t,y)|/m_a)M_j\,2^{-(n-j)/2}\)。若出生环量衰减如 \(m_a/M_j\)，即使接收环量和 #291 的单端权重很大，本稿仍可支付该对。这个尺度与原高源阈值相容。若两端环量均不衰减，(6) 可以发散。尺度计算只检查当前估计的适用与不足，真正接收壳覆盖和联合反号小性仍需同父动力学。

连续论证为手工解析，待独立数学复核。[有理复算](check.py) 核对 576 个双端径向因子、270 个尾积分、1260 个到达切分、336 个尺度恒等式及原系数。实时 BRK 五项瞬时根义务仍开放。本步实付满足上述界的原积分。原 \(P_c/256+C\) 补集与首次奇异同族 Hall 尚待证明。接续优先检验在 (9) 的同一个实际接收者上，反号导数是否能在如此紧的真实到达邻域内长期维持正净额。
