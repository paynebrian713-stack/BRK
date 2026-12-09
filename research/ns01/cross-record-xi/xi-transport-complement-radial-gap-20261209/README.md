# 输运失配净功的端点距离与接收前缀

2026-12-09（Asia/Shanghai），NS-01 / Ξ。推导基准 d1def609095e320cef87eda70e65a9d130be2916，整合基准 085fc26b196c0de3429de570729a8d8d786608c5。本轮落实 [#342 原净额归属审查](../../m23-research-review-20261209.md) 提出的证明顺序，承接 [#323 整窗分账](../../ns01-signed-budget-retrospective-20261208.md)、[#324 输运失配项](../xi-local-endpoints-complement-work-20261208/README.md) 和 [#310 原四端接收门](../xi-pair-width-receiver-gate-20261208/README.md)。

原输运失配净功中，出生和接收端点的子午距离超过一个统一收缩的物理尺度时，该块可用任意预先指定的小份额支付。原窗内接收质量偏少的档对也有单独的绝对功上界。两项都使用同一父解、同一个实际超额窗和原接收门。

## 1. 原积分和距离尺度

沿用三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解。用 #308、#312 选正规晚超额窗 \(W=[b,T]\)，两时间端都在 \(W\) 内。记 \(d=t-s\)、\(D(s,t)=\int_s^t\|\nabla u(v)\|_{2,\mu}^2\,dv\)、\(d\mu=r\,dr\,dz\)、\(a_W=\int_W A_{\rm in}(t)\,dt\)。按 #324 扣一次长滞后份额后，保留 \(\sqrt d<C_{\rm lag}a_W/\epsilon_{\rm lag}\)。下文只限制 #324 (10) 中的 \(R_{\rm tr}\)，即违反其 (1) 的原不可比组。原 \(\eta_t(s),B,\rho<h_\delta(t)\)、高权选择和实际到达域 \(E\) 全部保留。

令 \(I,J\) 为原出生和接收水平区间。对 \(x\in\{x_L,x_R\}\)、\(y\in\{y_L,y_R\}\)，分别写 \(x=(r,z_x)\)、\(y=(\rho,z_y)\)，令
\[
 \Delta(x,y)=\max\{|r-\rho|,\ |z_x-z_y|\}.
\]
原整对为 \(a_{IJ}\sum_{x,y}\sigma_{xy}T_{s,t}(K_y\mathbf1_E)(x)\)，其中 \(a_{IJ}=4g_Ig_J/(m_a\sqrt{r\rho})\)，符号依 [#295 (3)](../xi-paired-level-interval-sign-20261206/README.md) 取 \(+,-,-,+\)（依次为 \((x_R,y_L),(x_R,y_R),(x_L,y_L),(x_L,y_R)\)）。\(E\) 在选端点以前冻结，四项共用。空间限制作用于原积分的加法项，切分后直接证明被取走的每条边的绝对界。于是宽区间中可以保留一近一远的原边，剩余边仍携带原符号。整对的最小 \(\Delta\) 超过同一阈值时，其全部净功也由此支付。

## 2. 实际路径与角核

对截轴杀死的实际伴随扩散，沿用 [v0.51 (51.4)–(51.6)](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 的物理 Nash 和指数矩。将 (51.5) 的 \(|b^z|\) 换为真实子午漂移的 \(|b|\)。漂移积分的条件均值在任意中间起点至多 \(C d^{1/4}\sqrt{D(s,t)}\)，由 \(L^6\to L^\infty\) 的时差 \(-1/4\) 次幂、三维 Sobolev 和 Cauchy–Schwarz 得到。有序 Markov 迭代给出积分超过 \(L\) 的尾 \(C\exp(-cL/(d^{1/4}\sqrt D))\)。此项在 \(D=0\) 时取零。截轴域的次概率核密度至多 \(C d^{-3/2}\)，各常数在取原轴杀死极限时一致。

固定 \(\Delta\ge C_0\sqrt d\)，其中 \(C_0\) 为足够大的通用常数。以
\(\max\{|R_t-\rho|,|Z_t-z_y|\}<\Delta/2\) 为近终端事件。达到近终端，取得 \(\Delta\) 的那个坐标必沿指向 \(y\) 的方向移动至少 \(\Delta/2\)。轴向直接用布朗最大值和漂移积分。外向径移中实际径向方程的 \(-1/R\) 指向轴，仍可取相同上界。内向径移时 \(r-\rho=\Delta\le r\)，在首次到达 \(r-\Delta/2\) 前 \(R\ge r/2\)，该项最多贡献 \(2d/r\le 2d/\Delta\le\Delta/8\)。因此在命中时刻仍然需要布朗最大值或实际漂移积分至少达到 \(c\Delta\)。截轴参数取小于 \(r-\Delta/2\)，概率界对截轴一致。所得实际近终端质量
\[
 m_{\rm hit}\le C\left(e^{-c\Delta^2/d}+
                   e^{-c\Delta/(d^{1/4}\sqrt{D(s,t)})}\right).
 \tag{1}
\]
两个位移来源允许相关。取并集上界即可。即使 \(r\) 很小，外移估计仍可直接使用次概率核，因本节的 coarea 支付允许放弃出生近轴存活增益。

由 [#289 的正偶角核](../xi-whole-gate-axial-sign-20261206/README.md)，\(K_y(X)\le C\rho\langle|X-y_\vartheta|^{-1}\rangle_\vartheta\)，其物理弱 \(L^3\) 常数为 \(C\rho\)。在近终端事件的补集，对任意角度 \(|X-y_\vartheta|\ge\Delta/2\)，故该处读数至多 \(C\rho/\Delta\)。近终端事件上由 (1)、密度上界和分层积分得
\[
 \int_{\rm hit}K_y\,dT_{s,t}(x,\cdot)
 \le C\rho\,(d^{-3/2})^{1/3}m_{\rm hit}^{2/3}.
\]
具体地，分布函数同时受 \(m_{\rm hit}\) 和 \(Cd^{-3/2}(\rho/u)^3\) 支配，沿 \(u>0\) 积分两者之小。两个区域额外乘原 \(\mathbf1_E\) 只会降低非负读数。分别在 (1) 的两指数项中使用 \(e^{-v}\le C v^{-1/2}\) 与 \(e^{-v}\le C v^{-2}\)，得到
\[
 0\le T_{s,t}(K_y\mathbf1_E)(x)
 \le C\rho\left(\Delta^{-1}+D(s,t)\Delta^{-2}\right).
 \tag{2}
\]
这里用了 \((d^{1/4}\sqrt D)^2/\sqrt d=D\)。证明只在一个真实父解内部取实际路径，角核没有跟随轴向平移，也没有换接收域。

## 3. 原互补项的空间支付

取常数 \(H\ge C_0 C_{\rm lag}/\epsilon_{\rm lag}\)，将满足
\[
 \Delta\ge H\max\{a_W,\sqrt{a_WD(s,t)}\}
 \tag{3}
\]
的原边取出。因短滞后限制，(2) 可用且 \(\Delta^{-1}+D\Delta^{-2}\le (H^{-1}+H^{-2})/a_W\)。原 \(a_{IJ}d\nu_\ell d\nu_k\) 精确消去两区间层的额外权，留下 \(r\rho\,dr\,d\rho\,dh\,dh'\,ds\,dt\)。对最多四条边求和，(2) 额外的 \(\rho\) 放入接收 coarea。出生区间按原全变差计量，\(2\int r\,dr\int\sum_I1\,dh=\int |G_\ell(s)|d\mu\le C D_c(s)\)。接收内区的对应计量为 \(A_{\rm in}(t)\)。原掩码可在**非负上界**中放宽，原净功的加法切分仍在原掩码内执行。于是绝对积分至多
\[
  \frac{C(H^{-1}+H^{-2})}{a_W}
     \int_W D_c(s)\,ds\int_W A_{\rm in}(t)\,dt
  =C(H^{-1}+H^{-2})P_c(W).
 \tag{4}
\]
若 \(a_W=0\)，原接收变差为零，该块原功为零。可预先固定 \(H\) 使 (4) 至多 \(\epsilon_{\rm dist}P_c(W)\)。用 \(D(b,T)\) 代替 (3) 中 \(D(s,t)\) 得同窗统一的更大距离界。由 #308 的接收变差尾和物理能量不等式，该界随晚窗收缩至零。这个支付允许 \(M_j\sqrt d\)、\(r/\sqrt d\) 和原接收读数 \(L_j\) 无界。

## 4. 原接收前缀在窗内新增的质量

先在完整的 \(R_{\rm tr}\) 整对中做本节限制，之后仅在剩余整对里执行 (3)。记 \(s_+=\sup(W\cap\mathcal I_j)\)，\(t_-=\inf(W\cap\mathcal I_n)\)、\(g=n-j\ge J_0\)。空档略去。定义
\[
 h=\max(c_bM_j^{-2},t_--s_+),\quad
 t_+=\min(T,t_{n+1},s_++A_{\rm rec}2^gB_n).
\]
这里 \(B_n=Q_n(T_*)\)、\(Q'_n=N\) 均是 [#287 的同父全历史读数](../xi-receiver-prefix-and-curvature-20261206/README.md)。\(B_n=0\) 或 \(t_+\le t_-\) 时该档对的积分为零。其余令 \(a=A_{\rm rec}2^gB_n/h\)，\(x_\pm=Q_n(t_\pm)/B_n\)，窗内门幅 \(p=a\sqrt{x_+}\)。

原门 \(d<A_{\rm rec}2^g\sqrt{B_nQ_n(t)}\) 与 \(d\ge h\) 使 \(t\in[t_-,t_+]\) 且 \(Q_n(t)/B_n>a^{-2}\)。由 #310 (3)、\(V(t,\sqrt d)/\sqrt d\le 2N(t)/d\) 和 \(d\ge h\)，原绝对整对积分至多
\[
 C S_j(W)\frac{B_n}{h}[x_+-\max(x_-,a^{-2})]_+
 =\frac{C}{A_{\rm rec}}S_j(W)2^{-g}a[x_+-\max(x_-,a^{-2})]_+.
 \tag{5}
\]
链式法则给中括号里的真实接收质量增量，仍适用于 \(Q_n\) 的零平台。旧质量可以使门提前开启，费用只由窗内到达的质量支付。门幅 \(p\le1\) 时无原对。若 \(1<p\le1+\zeta\)，末因子受 \(\sqrt{x_+}(p-p^{-1})\le2\zeta\) 支配。取出 (5) 的末因子 \(\le2\zeta\) 的所有整档对，这包括门刚开启的整对，也包括部分窗内新增质量很小的宽门整对。按 \(g\) 几何求和，再用 \(\sum_j S_j(W)\le C P_c(W)\)，这批整对至多花 \(C\zeta 2^{-J_0}P_c(W)\)。取一个固定 \(\zeta\) 可压至预定的 \(\epsilon_{\rm rec}P_c(W)\)。

## 5. 同一个超额窗的余额

记 \(R_{\rm tr}^{\rm rem}\) 为先剔除 §4 整对、再剔除 §3 原边的剩余有符号功。由原积分精确相加及 (4)–(5)，
\[
 R_{\rm tr}\le R_{\rm tr}^{\rm rem}+(\epsilon_{\rm rec}+\epsilon_{\rm dist})P_c(W).
 \tag{6}
\]
将 (6) 代入 #324 (10)，再用 #323 (2)。令 \(\alpha\) 为 #323 已付三份及 #324 已付两份的系数之和。原高格采用 #323 的同一标签。则
\[
 R_{\rm tr}^{\rm rem}+R_{\rm near,nc}
 +\sum_{\rm low}\mathcal B_C
 +\sum_{\rm low,\ \Theta^{\rm time}>K}\mathcal E_C
 +\sum_{C\in\mathscr J_{\lambda,\gamma}}R_C
 \ge (\tfrac1{256}-\alpha-\epsilon_{\rm rec}-\epsilon_{\rm dist})P_c(W)+1.
 \tag{7}
\]
可按原参数选择先固定 \(\epsilon_{\rm lag},\epsilon_{\rm far},\epsilon_{\rm early}\) 以及早段参数，再选 #323 的阈值和本轮两项小份额，使右侧系数至少 \(1/512\)。同一条整对或边只进入一项费用。固定 \(+1\) 留给完整余额，无法从 (7) 单独归给某一项。

本轮实质推进是给 #324 原先留下的输运失配项做了统一的小份额支付。剩余该项既须在收缩的真实端点距离内，又须有足够的实际接收前缀。旧接收质量是否存在、当前窗是否新增可用质量、这份质量能否贡献原正净功，分别由原门、(5) 和剩余有符号积分判定。下一项优先看距离已近而 \(r/\sqrt d\) 或 \(d^{1/4}\sqrt D/\sqrt d\) 仍大的真实边，能否将其净功压成统一份额。同父晚窗的全部互补余额、\(P_c/256+C\) 与同族 Hall 仍开放。

证据为解析推导和 [14,086 组有限有理复算](check.py)。复算检查原符号与 coarea 系数、径向停止几何、两支距离预算、前缀门幅与剩余净功。连续估计待独立复核。实时 BRK 根契约及前沿同为 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，验收范围为归一化周期光滑瞬时场。
