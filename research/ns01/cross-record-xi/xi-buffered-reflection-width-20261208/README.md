# 出生缓冲后的反射差保留两端宽度

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 57dcad285032d524764d24349f2ab40aad08905b。承接 [#309 中点首达反射](../xi-midpoint-reflection-work-20261208/README.md)、[#310 原整对的区间宽度](../xi-pair-width-receiver-gate-20261208/README.md) 和 [#308 同父超额窗](../xi-fresh-signed-work-windows-20261208/README.md)。

把原四端读数拆为从未触达中点、只在切点前触达、以及切点后触达三项。第三项的反射差在比较出生端以前已是同一个有界终端，因而可以同时使用出生宽度、接收宽度和实际漂移反射差。只在早端触达的项受出生尺度上的距离尾界控制。从未触达的同侧项在靠近中点时有线性小性。

## 1. 在同一原配对内切分实际路径

固定原三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解及所有正规前缀。沿用 [#295](../xi-paired-level-interval-sign-20261206/README.md) 原剩余整对 \(\mathfrak R\)，包括 \(B,\eta_t(s),h_\delta(t)\)、\(\ell,k\)、两端区间 \(I,J\)、配对测度 \(d\nu_\ell d\nu_k\)、原 \(H\) 和共同到达集合 \(E\)。以 \(s\in\mathcal I_j\)、\(t>s\)、\(d=t-s\) 记原时刻。设
\[
 \alpha=\min(1,M_j|I|),\qquad
 q=|J|/\sqrt d,\qquad \beta_J=\min(1,q),\qquad
 L(\delta,q)=\min(\delta^{2/3},q\,\delta^{1/3}).
\]
接收中点 \(c\) 固定为 \(J\) 的真实中点。令 \(\Phi=(K_{y_L}-K_{y_R})\mathbf1_E\)，\(x_L,x_R\) 是出生端点，\(a_{I,J}=4g_Ig_J/(m_a\sqrt{r\rho})\)。原四端读数为 \(\mathcal Q_E=a_{I,J}(T_{s,t}\Phi(x_R)-T_{s,t}\Phi(x_L))\)。\(\Phi\) 关于 \(c\) 奇对称，左半域非负。

取原出生缓冲 \(\delta_j=\gamma M_j^{-2}\le d/4\)，其中固定 \(\gamma>0\) 可按原短窗界缩小。切点 \(w\) 遍历 \(A_s=[s+\delta_j/2,s+\delta_j]\)。以 \(\tau\) 计从 \(s\) 起在轴杀死以前的首次中点触达，\(\tau_w\) 计从 \(w\) 起的首次触达。存活到 \(t\) 的终端路径恰好分成以下三项。
\[
 \{\tau>t\},\qquad
 \{\tau<w,\ \tau_w>t\},\qquad
 \{\tau_w\le t\}.
\]
若出生点或 \(w\) 时刻的位置在平面上，对应的首达时刻取该起时。记前两项在实际 \(\Phi\) 上的期望为 \(N_x\) 和 \(E_x(w)\)。令
\[
 C_w(Y)=\mathbb E^b_{w,Y}
   [\mathbf1_{\{\tau_w\le t,\ \kappa>t\}}\Phi(X_t)]
\]
为从切点 \(w\) 开始的后段触达终端，\(\kappa\) 为轴杀死时刻。真实 Markov 性给
\[
 T_{s,t}\Phi(x)=N_x+E_x(w)+T_{s,w}C_w(x).
 \tag{1}
\]
同一个 \(w,c,E\) 同时用于两出生端。对式 (1) 在 \(A_s\) 上取均值时，仍在同一父解上使用原传播与接收时刻。

## 2. 后段反射差乘上两端宽度

对任意切点 \(w\)，从每个 \(Y\) 用 #309 的首达后反射，仍绕同一个 \(c\)。只在触达以后改变比较路径，轴杀死、触达事件和存活质量一致。记
\[
 \Delta_c b(v,R,Z)=
 b(v,R,Z)-(b^r(v,R,2c-Z),-b^z(v,R,2c-Z)),
 \qquad
 K_w=\int_w^t(v-w)^{-1/2}\|\Delta_c b(v)\|_{6,\mu}^{2}\,dv .
\]
从 \(w\) 起的真实扩散核有次概率与 \(L^1\to L^\infty\) Nash 界。插值给 \(T_{w,v}|\Delta_c b(v)|^2(Y)\le C(v-w)^{-1/2}\|\Delta_c b(v)\|_{6,\mu}^2\)。故比较路径律的熵由 \(CK_w\) 一致支配。其存活终端差测度有全变差界 \(C\min(1,\sqrt{K_w})\) 和密度界 \(C(t-w)^{-3/2}\)。前者用 #309 的受限 Hellinger 界并放宽首达质量至一，后者由真实子核及其终端镜像继承。截轴和零轴迹极限与 #309 相同。[Nash 核估计](https://www.numdam.org/item/AIHPB_1987__23_S2_245_0/) · [漂移能量与熵](https://arxiv.org/abs/1101.3958)

按原弱 \(L^3\) 正核及弱 \(L^{3/2}\) 轴向导数核分层，因 \(t-w\ge 3d/4\)，
\[
 \|C_w\|_\infty\le C\frac{\rho}{\sqrt d}
 L\bigl(\min(1,\sqrt{K_w}),q\bigr).
 \tag{2}
\]
处理轴向导数时，\(E\) 由原区间对一次固定，插入 \(J\) 内部的接收坐标时仍用这个 \(E\)。在同一个 \(w\) 的有界终端 \(C_w\) 上使用 [#198 (5)–(7) 的实际短窗梯度](../signed-adjoint-axial-variance-and-receiving-tail-20261203.md)。对 \(w-s\in[\delta_j/2,\delta_j]\)，取起时后 \((w-s)/4\) 的短段。由余下长度可比于 \(\delta_j\) 的轴存活得到权 \(\chi_j(r)=\min(1,M_j^2r^2)\)，共轭后的热梯度界仍为 \(C M_j\)。所以
\[
 |T_{s,w}C_w(x_R)-T_{s,w}C_w(x_L)|
 \le C\chi_j(r)\alpha\,\|C_w\|_\infty .
 \tag{3}
\]

切点均值把起始核的 \((v-w)^{-1/2}\) 换为原时间权。设
\[
 K_c(s,t)=\int_{s+\delta_j/2}^{t}
            (v-s)^{-1/2}\|\Delta_c b(v)\|_{6,\mu}^{2}\,dv ,
 \qquad \delta_{\rm late}=\min(1,\sqrt{K_c(s,t)}).
\]
对 \(s+\delta_j/2<v\le s+2\delta_j\)，\(|A_s|^{-1}\int_{A_s\cap(-\infty,v)} (v-w)^{-1/2}dw\le C\delta_j^{-1/2}\le C'(v-s)^{-1/2}\)。对 \(v>s+2\delta_j\)，每个 \(v-w\ge(v-s)/2\)。Tonelli 给 \(\mathbb E_w K_w\le C K_c(s,t)\)。对 (2) 的两项分别用 Jensen 和截断，再取小，可得 \(\mathbb E_w L(\min(1,\sqrt{K_w}),q)\le C L(\delta_{\rm late},q)\)。所以 (1) 第三项对原四端读数的贡献绝对值至多
\[
 C H\,\alpha L(\delta_{\rm late},q)
 \ \le\ C H\,\alpha\beta_J\min(1,K_c(s,t)^{1/6}).
 \tag{4}
\]
这里 \(a_{I,J}\chi_j(r)\rho/\sqrt d=4H\)。当 \(q\ge1\)，最后一因子还可取 \(\min(1,K_c^{1/3})\)。先把后段反射差写成公共终端，再对两个出生端作差，得到额外的 \(\alpha\)。#309 (5) 的反射项逐出生端估计，#310 的绝对界控制整对。(4) 在后段反射差本身上保留两端宽度和反射因子，并使用对应的后段能量读数。

## 3. 缓冲内触达与始终未触达的部分

在原出生缓冲，真实 \(|b^z|\le C M_j\)，径向比较给轴存活事件的支配，比较过程只用径向布朗噪声。对 \(w\in A_s\)，可用 [v0.57 (57.2)](../xi-v057-comparable-radial-shell-survival-20261202.md) 同一比较式，把长度改为 \(w-s\asymp M_j^{-2}\)。设 \(b_x=|z_x-c|\)。缓冲内触达所需的轴向布朗位移上确界至少达到 \(b_x-C/M_j\)，故独立比较与布朗反射原理给
\[
 \mathbb P_x(\kappa>w,\ \tau<w)
 \le C\chi_j(r)\exp(-c_1 M_j^2 b_x^2).
\]
当 \(M_j b_x\) 有界时增大固定常数即可。由 #295 (7) 的分层证明，\(\|T_{w,t}|\Phi|\|_\infty\le C\rho\beta_J/\sqrt d\)，因为正偶核或其绝对导数先控制 \(|\Phi|\)。故
\[
 |E_x(w)|\le C\chi_j(r)\frac{\rho\beta_J}{\sqrt d}
                              e^{-c_1 M_j^2 b_x^2}.
 \tag{5}
\]

始终未触达的读数满足
\[
 [N_{x_R}-N_{x_L}]_+
 \le C\chi_j(r)\frac{\rho\beta_J}{\sqrt d}\,\gamma_{\rm side},
 \qquad \gamma_{\rm side}=\min(1,M_j\operatorname{dist}(c,\overline I)).
 \tag{6}
\]
当出生夹持接收中点时，\(N_{x_R}-N_{x_L}\le0\)。同侧时，它的正部至多为离平面较近的出生端的 \(|N_x|\)。在时长 \(h=\delta_j\) 内，实际路径留在原半域，蕴含比较的一维过程 \(b_x+C M_j v+\sqrt2 B_v\) 在 \(0\le v\le h\) 保持正值。在 \(b_x\le\sqrt h\)、\(C M_j\sqrt h\) 有界的条件下，其存活率至多 \(C b_x/\sqrt h\)。具体地，吸收热核为带常漂移的自由高斯密度乘 \(1-e^{-b_x y/h}\)，\(y>0\)。用 \(1-e^{-b_x y/h}\le b_x y/h\)，对 \(y\) 积分的高斯一阶绝对矩为 \(O(\sqrt h)\)。大距离用存活率至多一。轴存活的比较只用独立的径向噪声，故两比较概率相乘。再对 \(s+h\) 条件化，用 \(T_{s+h,t}|\Phi|\) 的宽度界即得 (6)。[吸收边界的反射热核](https://people.maths.ox.ac.uk/gilesm/files/basileios.pdf#page=73)

以 \(\gamma_{\rm early}=e^{-c_1 M_j^2 b_{x_L}^2}+e^{-c_1 M_j^2 b_{x_R}^2}\) 记 (5) 的双端尾。合并 (1)–(6) 与 #295 (8) 的全对绝对界，得
\[
 \boxed{\displaystyle
 [\mathcal Q_E]_+\le C H
 \min\left\{\alpha\beta_J,\
    \beta_J(\gamma_{\rm side}+\gamma_{\rm early})
       +\alpha L(\delta_{\rm late},q)\right\}.}
 \tag{7}
\]
可再与原 #309 (5) 在同一对上取小。式 (7) 所用小性只作用于原完整四端净功，未对端点分别截取。若 \(I\) 夹住 \(c\) 且两端在出生尺度上离平面足够远，缓冲内触达指数可很小，即使在完整 \(d\) 内跨越中点的概率较大。具体地，对固定 \(L_0>0\)，若
\[
 I\ \text{夹住 }c,\qquad
 H\beta_J\gamma_{\rm early}\le L_0,\qquad
 H\alpha L(\delta_{\rm late},q)\le L_0 ,
\tag{8}
\]
则该原剩余子集的带符号功统一至多 \(\epsilon P_c+C_{\epsilon,L_0}\)，由 #295 (2) 的两端测度乘积支付。第一项距离条件可用 \(M_j\min(b_{x_L},b_{x_R})\ge C\sqrt{\log(e+H\beta_J/L_0)}\) 保证。此处的距离单位是出生缓冲长度的平方根，后段由反射差另行承担。

## 4. 接回原超额窗与尺度限制

在原剩余整对上取正测度
\[
 d\mathcal M=\eta_t(s)H\alpha\beta_J\,d\nu_\ell d\nu_k .
\]
在 #308 抽取的窗 \(W\) 中沿用 #310 的时间限制 \(d<\tau_0\)，记 \(\mathcal M_W\) 为该域总质量。保留 [#287](../xi-receiver-prefix-and-curvature-20261206/README.md) 的全读数前缀 \(B_nQ_n(t)\)，有 \(\mathcal M_W\le C\sum_j S_j(W)L_j(W;\tau_0)\)。这是 #310 证明中对宽度上界的 coarea 积分。定义同一批配对的两个量
\[
 A_W=\int \min\!\left(1,\frac{\gamma_{\rm side}+\gamma_{\rm early}}{\alpha}\right)d\mathcal M,
 \qquad
 D_W=\int\min(1,K_c(s,t))\,d\mathcal M .
\]
积分限于同一窗口整对，宽度为零的配对权重为零。由 (7) 及 Hölder，原有符号余项在这部分满足
\[
 \mathcal R(W;d<\tau_0)
 \le C\left(A_W+\mathcal M_W^{5/6}D_W^{1/6}\right).
 \tag{9}
\]
若 \(\mathcal M_W=0\)，右侧取零。当 #308 的原预算失败并用 #310 为 \(d\ge\tau_0\) 支付 \(\epsilon P_c(W)\) 时，取 \(0<\epsilon<1/256\)，令 \(Z_W=(1/256-\epsilon)P_c(W)+1\)。同一超额窗至少满足
\[
 A_W\ge Z_W/(2C)
 \quad\text{或}\quad
 D_W\ge \frac{Z_W^6}{(2C)^6\mathcal M_W^5}.
 \tag{10}
\]
其中 \(A_W\) 是前两支的上界所计宽度质量，\(D_W\) 是按同一原宽度测度加权的后段反射量。(10) 的必要性适用于这两个上界量。若宽度总量相对 \(P_c(W)\) 有界，且 \(A_W\) 在超额窗上相对 \(P_c(W)\) 趋零，(10) 就要求以宽度配对计的平均临界反射量维持正下界。

由三维 Sobolev，\(K_c(s,t)\le C\int_{s+\delta_j/2}^t(v-s)^{-1/2}\|\nabla u(v)\|_{2,\mu}^2dv\)。这个上包络具有 NS 尺度不变性。在 #310 的几何档位标量模型上，取 \(M_j=2^j\)、档长可比 \(M_j^{-2}\)、耗散时间密度 \(D(v)=K M_j\)，得到 \(\int_{t_j}^{T_*}D(v)\,dv\asymp K/M_j\to0\)。在档前段出生时，光是 \([s+\delta_j/2,s+\delta_j]\) 就给临界上包络 \(\asymp K\)。取固定足够大的 \(K\) 可同时覆盖 #310 模型中的同量级接收变差密度。该标量检验只说明耗散尾量无法单独使此上包络趋零，实际 \(D_W\) 的大小仍由相应父解的反射差决定。

## 5. 实质进展及接续

实际完成的是原全余项的符号与宽度估计 (7)，以及与原接收前缀、新生窗兼容的必要条件 (10)。后段触达项能再用一整份出生宽度，早端路径只在相应项上计价。(8) 给出原剩余夹持对可支付的条件。原全 \(P_c/256+C\) 与首次奇异同族 Hall 仍开放。

接续优先检验始终未触达的同侧净功。固定 (s,t)、出生半径和水平以及同一个接收区间时，\(g_I,H,E\) 在各个出生区间之间相同，因而可以从这个共同终端恢复同层出生端点的有符号和。#295 (11) 的保留条件依赖区间，需要在原分账内恢复完整同层和或估计被移去的符号贡献。若同侧成本可支付，再检验 (10) 的 \(D_W\) 能否被实际漂移压低到原系数。

证据为手工解析及 [12393 组有理复算](check.py)，另核对原预算分数。独立数学复核待做。BRK 服务端未公开此解析前沿，尚无形式证书。
