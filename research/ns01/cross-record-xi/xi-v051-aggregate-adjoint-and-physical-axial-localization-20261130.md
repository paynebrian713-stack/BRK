# Ξ v0.51 同档伴随合并与实际轴向邻近

2026-11-30（Asia/Shanghai），NS-01。推导基准 main 37f799685a9107edb21f2bb21ea9c357c5037e64。直接输入为 [Ξ v0.50 的原幅值截点](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)、[Ξ v0.49 的物理速度配对](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)、[Ξ v0.48 的前缀差](xi-v048-moving-source-cut-physical-budget-20261130.md)、[Ξ v0.45 的原全空间净功](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) 及 [NS-152](../radial-stretch/NS-152-high-amplitude-source-20261129.md)、[NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)。

把同档实际接收者合并后，移动截点功可由一个固定旧切片和同一个源档中的有符号补项读取。实际伴随路径的轴向位移尾由物理耗散控制。结合接收核的角向抵消，原全空间功中轴向距离超过一个随同父尾预算收缩的半径的配对，可统一压至任意预设的 \(P_c\) 份额。

## 1. 同档的精确有符号查询

沿用 v0.50 的黏性一、三维全空间、无外力、有限能量、严格轴对称强解及正规前缀条件。固定 \(a,\ell,k,\eta,\theta,\tau_0,J\)，所有前缀在有限上端 \(T_*\) 以前。写 \(F=u^\theta/r,\ H_q=(F^2-q^2)_+\)、\(G_\ell(s)=\partial_z H_\ell(s)\)、\(\phi_t=w(t)H_k(t)\)，\(0\le w\le1\)。三维物理测度为 \(d\bar x=dx/(2\pi)\)。\(b\) 为真实子午漂移，\(S_b(t,s)\) 为原齐次 \(\Omega\) 传播。用
\[
D(s,t)=\int_s^t\|\nabla u(v)\|_2^2\,dv,\qquad
N_\phi(t)=\int r\,\phi_t\,d\bar x,\qquad N_k(t)=\int r\,H_k(t)\,d\bar x .
\]
\(D\) 是原物理耗散，\(P_c\) 与 \(P_{k/2}\) 仍为原临界耗散。沿用 \(M_i=2^i m(a),\ t_i=\inf\{t\ge a:m(t)\ge M_i\}\) 以及 \(\mathcal I_i(T)=[t_i,t_{i+1})\cap[a,T]\)，未达到的档端取 \(T_*\)。

在接收档 \(n\ge J\) 记 \(j=n-J\)，令 \(\mathcal R_n(T)\subset\mathcal I_n(T)\) 为 v0.50 的纯幅值出生区间有正长度的接收时刻。对同一个终端 \(\phi_t\)，\(V_t(s)\) 仍为 v0.49 的真实三维伴随速度。设
\[
\overline V_n(s)=\int_{\mathcal R_n(T)}V_t(s)\,dt,\qquad
V_n^{\rm cut}(s)=\int_{\{t\in\mathcal R_n(T):\,s\le\rho(t)\}}V_t(s)\,dt ,
\quad t_j\le s\le t_{j+1}.
\]
用 (49.14) 从 \(t_j\) 积到 \(\rho(t)\)，再在实际接收时间积分，得到
\[
\begin{split}
\int_{\mathcal R_n(T)}\langle b(\rho(t)),V_t(\rho(t))\rangle_3dt
={}&\langle b(t_j),\overline V_n(t_j)\rangle_3\\
   &+\int_{t_j}^{t_{j+1}}\langle rF(s)^2e_r,V_n^{\rm cut}(s)\rangle_3ds .
\end{split}
\tag{51.1}
\]
正规前缀上的 Bochner 积分与 Fubini 合法，因为 \(t_{j+1}\le t_n\)，各终端 \(L^2_3\) 量有一致正规界。\(n<J\) 没有活跃区间。v0.48 (1.2) 的统一有限余量仍用于完整查询，按档求和只用一次该前缀误差。

为区分实际出生位置，使用同一伴随的标量势
\[
q[\varphi](x)=r\big[-\partial_z(-\Delta_3)^{-1}(\varphi e_\theta)\big]^\theta(x),
\qquad
p_{t,\varphi}(s)=S_b(t,s)^*q[\varphi] .
\tag{51.2}
\]
v0.49 (49.4)–(49.6) 说明 \(p_{t,\phi_t}\) 就是该向量势的乘 \(r\) 分量，且 \(\langle rH_\ell(s)e_r,V_t(s)\rangle_3=\langle G_\ell(s),p_{t,\phi_t}(s)\rangle_3\)。对任意可测原时间对集 \(\mathcal E\subset\{a\le s<t<T_*\}\)，可精确写为
\[
\mathcal W_\mathcal E^w(a,T)=
\sum_n\int_a^T
\left\langle G_\ell(s),\int_{\mathcal I_n(T)}\mathbf1_{\mathcal E}(s,t)
              p_{t,\phi_t}(s)\,dt\right\rangle_3 ds .
\tag{51.3}
\]
该等式保留出生与接收双方的符号耦合。下文的空间切分作用在 \(G_\ell(s,x)\) 的实际出生点 \(x\) 和原接收点 \(y\) 的配对上，源导数 \(\partial_z H_\ell\) 及真实漂移继续沿用原式。

## 2. 实际伴随路径的轴向位移由物理耗散支付

固定正规 \(s<t\)，记 \(d=t-s\)。在 \(r>\varepsilon>0\) 取真实生成元 \(L_{-1}+b(v)\cdot\nabla\) 的扩散，到达 \(r=\varepsilon\) 时杀死。存活时坐标满足
\[
dR_v=(b^r(v,R_v,Z_v)-1/R_v)\,dv+\sqrt2\,dB_v^r,\qquad
dZ_v=b^z(v,R_v,Z_v)\,dv+\sqrt2\,dB_v^z .
\]
此处布朗增量从 \(s\) 起计时。记 \(T^\varepsilon_{s,v}\) 为该转移算子，\(\kappa_\varepsilon\) 为杀死时刻。在物理测度 \(r\,dr\,dz\) 中，\(L_{-1}+b\cdot\nabla\) 的 Dirichlet 对偶为 \(L_5-b\cdot\nabla\)。两者做 \(L^2\) 能量测试均得 \(-\|\nabla h\|_2^2\)，径向额外的一阶积分在零迹处消失。双方的最大值原理和对偶给 \(L^1,L^\infty\) 收缩。对三维轴对称零延拓应用 Nash，分两半时间并对偶，得到
\[
\|T^\varepsilon_{s,v}\|_{1\to\infty}\le C(v-s)^{-3/2},
\qquad
\|T^\varepsilon_{s,v}\|_{6\to\infty}\le C(v-s)^{-1/4}.
\tag{51.4}
\]
第二式亦可对转移的次概率核应用 Jensen。常数对 \(\varepsilon\) 和正规 \(b\) 一致。这是 [NS-152 §3](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 的物理 Nash 计算在截轴域上的使用，可对照 [Carlen–Kusuoka–Stroock 的 Nash 核估计](https://www.numdam.org/item/AIHPB_1987__23_S2_245_0/)。

取 \(Y=\int_s^{t\wedge\kappa_\varepsilon}|b^z(v,R_v,Z_v)|\,dv\)。由 (51.4)、三维 Sobolev 与 Cauchy–Schwarz，
\[
\sup_x\mathbb E_{s,x}Y
\le C\int_s^t(v-s)^{-1/4}\|b^z(v)\|_6\,dv
\le C d^{1/4}D(s,t)^{1/2}=B(s,t).
\tag{51.5}
\]
这个上界也适用于任意中间起时与起点，因为时长和物理耗散只会减小。按时间顺序展开 \(Y^m\)，在首次积分时刻条件化并迭代 Markov 性，得到 \(\sup_x\mathbb E Y^m\le m!\,B(s,t)^m\)。于是 \(B>0\) 时 \(\mathbb E\exp(Y/(2B))\le2\)，\(B=0\) 时 \(Y=0\) 几乎必然。合并轴向普通布朗位移，在存活事件上得
\[
\mathbb P_{s,x}(\kappa_\varepsilon>t,\ |Z_t-z|\ge L)
 \le C e^{-c L^2/d}+C e^{-c L/(d^{1/4}D(s,t)^{1/2})},\qquad L>0 .
\tag{51.6}
\]
第二项在 \(D(s,t)=0\) 时取零。指数矩步骤是 [Khas’minskii 指数积分方法](https://doi.org/10.1137/1104030) 的有序迭代。径向奇异漂移只在截轴域 \(r>\varepsilon\) 内使用，式中物理费用来自实际 \(b^z=u^z\) 的三维能量。

对光滑有限支撑离轴的 \(\varphi\)，(51.2) 的势在正规区间有零轴迹，且 \(|p_{t,\varphi}(v,\varepsilon,z)|\le C\varepsilon\)，由 v0.49 的有界三维纯旋向势给出。停止的 Itô 公式给 \(p_{t,\varphi}(s,x)=\lim_{\varepsilon\downarrow0} T^\varepsilon_{s,t}q[\varphi](x)\)。可以先截到有限域再推远边界，正规区间上 \(p\) 有界且在 \(r\ge\varepsilon\) 漂移有界。对 \(0\le\varphi\le H_k(t)\) 的一般终端，用 v0.49 的从下正部平滑及空间截断近似。下节角核界使 \(q\) 在 \(L^2_3\) 连续依赖于 \(r\varphi\in L_3^{6/5}\)，(51.4) 的 \(2\to\infty\) 插值使每个正时差的点值读数传到极限。截轴扩散的同一路径在到达更外截轴以前一致，故也可直接把存活期望取截轴极限。由此获得对每个离轴出生点的转移表示。

## 3. 轴向分离核与一个可剔除的全空间余项

记 \(N_\varphi=\|r\varphi\|_1\)。v0.49 §3 的角向成对积分给
\[
|q[\varphi](x)|\le C\int\frac{r_y\varphi(y)}{|x-y|^2}\,d\bar y,\qquad
\big|\{|q[\varphi]|>\alpha\}\big|_3\le C (N_\varphi/\alpha)^{3/2}.
\tag{51.7}
\]
第二式可把第一式的核在半径 \((C N_\varphi/\alpha)^{1/2}\) 处分开，远核项至多 \(\alpha/2\)，近核的 \(L^1\) 范数正比于截断半径。第一式对核在角积分后的绝对值成立，故固定出生参数后可用于任意接收域分割。相应 \(L_3^{6/5}\to L_3^2\) 界由三维一阶 Riesz 势给出。

经 (51.4) 读取 (51.7) 的分布函数，可得
\[
\mathbb P_{s,x}(\kappa_\varepsilon>t,\ |q[\varphi](X_t)|>\alpha)
 \le \min\left(1,Cd^{-3/2}(N_\varphi/\alpha)^{3/2}\right).
\]
取 \(1<p<3/2\) 积分尾部，得到 \((\mathbb E[|q[\varphi](X_t)|^p\mathbf1_{\kappa_\varepsilon>t}])^{1/p}\le C_p N_\varphi/d\)。例如取 \(p=4/3\)。于是一般 \(p_{t,\varphi}\) 的绝对值至多 \(C N_\varphi/d\)。

若接收者 \(\varphi\) 全部位于 \(|z_y-z|\ge\delta\)，其中 \(z\) 为出生点轴向坐标，按 \(|Z_t-z|<\delta/2\) 与其补集分事件。在第一项上 (51.7) 给 \(C N_\varphi\delta^{-2}\)。在补集上，用上面的 \(4/3\) 次矩与 (51.6) 作 Hölder，得到
\[
C\frac{N_\varphi}{d}
\left(e^{-c\delta^2/d}+e^{-c\delta/(d^{1/4}D(s,t)^{1/2})}\right).
\]
第一指数用 \(e^{-u}\le C/u\)，第二指数用 \(e^{-u}\le C/u^4\)，得到对真实伴随的点读数
\[
\boxed{\quad
|p_{t,\varphi}(s,r,z)|
\le C N_\varphi\min\left\{(t-s)^{-1},\ \delta^{-2}+D(s,t)^2\delta^{-4}\right\}.
\quad}
\tag{51.8}
\]
截轴极限及终端近似见 §2。接收域可随 \(s,t,z\) 选择。固定这些参数后先取该终端再读 \(p(s,r,z)\)，可按同一转移核和角积分选择可测版本。[NS-148 §2](../radial-stretch/NS-148-separated-source-positive-work-20261129.md) 研究固定局部球及 \(Y=p/r\) 的分离估计。本式针对精确轴向距离、全径向空间及原阈值消费者，路径费用由 \(D(s,t)\) 给出。

对任意正距离函数 \(\delta(s)\)，令 \(\mathcal W_{\mathcal E,\ge\delta}^w\) 为 (51.3) 在每个出生点 \(x=(r,z)\) 使用接收 \(\phi_t(y)\mathbf1_{\{|z_y-z|\ge\delta(s)\}}\) 所得有符号功。余项对该空间分割精确相加。由于其终端在原 \(\phi_t\) 以下，可用 \(N_k(t)\) 支配。又因
\[
N_k(t)\le\|u^\theta(t)\|_2\|F(t)\|_2,\qquad
\int_a^{T_*}\|F(t)\|_2^2dt\le D(a,T_*),
\]
全历史的 \(N_k\) 时间积分有限。定义同一父解的物理尾
\[
\mathcal N(s)=\int_s^{T_*}N_k(t)\,dt,\qquad D_*(s)=D(s,T_*).
\]
两者均趋零。由 NS-154 的实际源变化 \(\|G_\ell(s)\|_1\le2\sqrt2\,D_{k/2}(s)\) 与 (51.8)，
\[
|\mathcal W_{\mathcal E,\ge\delta}^w(a,T)|
 \le C\int_a^T D_{k/2}(s)\mathcal N(s)
            \left(\delta(s)^{-2}+D_*(s)^2\delta(s)^{-4}\right)ds .
\tag{51.9}
\]
有限前缀上的空间与时序切分可以先对有限分割证明再取极限，因 v0.49 的角核 Hardy 界给整个绝对积分的局部控制。原时间对集 \(\mathcal E\) 与接收权任意满足 §1 的范围。

给任意 \(\epsilon>0\)，取 \(A_\epsilon>0\) 使 \(C(A_\epsilon^{-2}+A_\epsilon^{-4})\le\epsilon\)，用半径
\[
\delta_\epsilon(s)=A_\epsilon\left(\mathcal N(s)^{1/2}
                     +[\mathcal N(s)D_*(s)^2]^{1/4}\right).
\]
若 \(\mathcal N(s)=0\)，该出生时刻的未来接收积分为零。于是
\[
\boxed{\quad
\delta_\epsilon(s)\longrightarrow0\ (s\uparrow T_*),\qquad
|\mathcal W^w_{\mathcal E,\ge\delta_\epsilon}(a,T)|
             \le\epsilon P_{k/2}(a,T)\le\epsilon P_c(a,T).
\quad}
\tag{51.10}
\]
半径为同父历史的分析分割，可使用真实尾预算。改取任何固定 \(\delta>0\)，(51.9) 的晚期乘数趋零，故相应绝对功至多 \(\epsilon P_c(a,T)+C_{\epsilon,\delta}\)。特别地，取 v0.45 (5) 保证原 \(1/3\) 下界的参数，在其假设的首次不可续历史上，原 \(\mathcal E_*\) 内轴向邻近部分的有符号功相对 \(P_c\) 的下极限至少为 \(1/3-\epsilon\)。这是原实际正功的轴向位置约束，径向距离、原首达尺度与标签到达共同载体仍待绑定。

## 4. 峰值档只读取轴向邻域的实际源强

对纯幅值查询的出生档 \(j\) 与接收档 \(n\ge j+J\)，记 \(b_{n,T}=\min(T,t_{n+1})\)、\(\Delta=b_{n,T}-t_j>0\)，取
\[
L_{jn}=\sqrt\Delta+\Delta^{1/4}D(t_j,b_{n,T})^{1/2},\qquad
A_j(L;T)=\sup_{z_0}\int_{\mathcal I_j(T)}
             \int_{|z-z_0|\le L}|G_\ell(s)|\,d\bar x\,ds .
\]
对每个二元档对，将接收者按轴向长度 \(L_{jn}\) 的半开区间分割。第 \(i\) 段的中心记 \(z_i\)，其接收质量为 \(N_i(t)\)。对该段终端，由 (51.8) 的两个上界得到
\[
|p_{t,i}(s,r,z)|\le
  \frac{C N_i(t)}{t-s}(1+|z-z_i|/L_{jn})^{-2}.
\]
远源位置使用 \(\delta\ge c|z-z_i|\)，且 \(L_{jn}^2\ge t-s\)、\(L_{jn}^4\ge(t-s)D(s,t)^2\)。近源位置用全局时间界。对活跃幅值对有 \(m(t)\ge2m(s)\) 与 \(m(s)<2M_j\)，(50.1) 给 \((t-s)^{-1}\le C M_j^2\)。以同一长度将源轴向分段，各段在真实出生档的总源变化至多 \(A_j(L_{jn};T)\)。两段间的权重按段号差的平方倒数可和。再合并各接收段 \(\sum_i N_i(t)=N_\phi(t)\)，得到原档对有符号功 \(W_{j\to n}^{\rm amp,w}\) 的界
\[
\boxed{\qquad
|W_{j\to n}^{\rm amp,w}|
\le C M_j^2 A_j(L_{jn};T)\int_{\mathcal I_n(T)}N_\phi(t)\,dt .
\qquad}
\tag{51.11}
\]
这里每个档对仍保留原幅值条件及物理滞后。若连同轴向段号相差至少 \(K\ge2\) 的配对单取绝对和，右侧多出 \(C/K\) 因子。上界所用 \(A_j\) 是物理长度 \(L_{jn}\) 内的局部轴向源预算，分散在许多轴向远处的源由上面的可和核分配。

例如若接收权支撑在 \(r\le R/M_n\)，记 \(P_{c,n}^w=\int_{\mathcal I_n(T)}D_c^w(t)dt\)，则 \(\int_{\mathcal I_n(T)}N_\phi(t)dt\le 2R^2M_n^{-2}P_{c,n}^w\)，(51.11) 因而以
\[
C R^2 P_{c,n}^w\sum_{j\le n-J}4^{-(n-j)} A_j(L_{jn};T)
\tag{51.12}
\]
控制整个接收档。对全空间 \(w=1\) 可用实际 \(M_n^2\int_{\mathcal I_n(T)}N_k(t)dt/P_{c,n}\) 代替 \(2R^2\)，零分母的档功取零。该加权量的小性需另用原动力学。

## 5. 实质进展与接续

- 精确合并 (51.1) 把同档截点的反复读取变为固定旧切片和有符号的档内源积分。式 (51.8)–(51.10) 给出独立的、在全径向空间成立的绝对余项支付，可从任意原时间查询剔除轴向远隔配对。
- 真实漂移的轴向访问宽度在 (51.11) 中由物理时间和实际耗散确定。v0.47 所示全轴总量因轴向分散而大的情形，现在可用实际局部 \(A_j(L_{jn};T)\) 检验。局部量仍可能因近轴集中或漂移宽度在峰值单位扩大而变大。
- 下一有限项在原轴向邻近配对中，检验 \(L_{jn}\) 相对实际 \(M_j^{-1}\) 和接收首达宽度的支付，或直接控制 (51.12) 的同父加权源量与有效接收长度。纯幅值全空间 \(P_c/24+C_J\)、原 \(P_c/12+C_J'\) 和 AH/Gate P 的共同载体桥继续开放。
- 手工解析已核对截轴 Dirichlet 对偶、次概率矩、三维角核、物理缩放及真实源点分割，待独立数学复核。在线 BRK 未公开 NS-01 的状态、契约与前沿，本轮绑定所列仓库基准。
