# 只在一端跨过临界上限，能留下多少有符号功

2026-12-25 · NS-01 · [基准 deb28bb](https://github.com/paynebrian713-stack/BRK/commit/deb28bb253035377acadc98ad7ba4d4c81746f8f) · [概要](README.md) · [合计估计](bounds.md) · [贴近上限的路径](occupation.md) · [放回另一端](balance.md) · [有限复算](check.py)

本次 AI 探索性解析推导接[上稿共同接收 §3–4](../edge-return-20261225/overlap.md)，含上游依赖待独立复核。保留给定报告的临界上限 \(K\)，包括取等侧。要回答两个问题。单看临界支，硬筛选造成的单侧读数可以多大？在同一符号配对里放回另一侧已经存在的读数以后，还能留下多少？

## 1. 沿用的历史和消费者

沿用[上稿 §1](../edge-return-20261225/proof.md) 全空间、无外力、黏性一、有限能量的轴对称有旋流光滑 NS 强解，初值无散属 \(H^k,\ k\ge3\)。假定有限首次奇异时刻为 \(T_*\)，取 \(0<a<T<T_*\) 的同一报告列。记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad U=u^r/r,\quad f=u^\theta,\quad
 \Gamma=rf,\quad V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad\Pi_t=W^2,\\
 S=\log((T_*-a)/(T_*-T)),\qquad
 \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\quad
 B=S+\int_a^T\|\nabla W\|_2^2dt,\quad G_z^W=\int_a^T\|\partial_z W\|_2^2dt,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad Z=1+\int_a^T M^2dt,\quad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad \mathcal L=1+L,\quad D=\mathcal L^3 .
 \end{gathered}
\]
仍要求固定外带单独承担至少 \(d_0B\)，去除当下接收半径固定比例 \(\delta r\) 内的高源标签产生至少 \(\beta B\) 损失。这两个附加条件和临界支的正份额均未从首次奇异推出。

在出生时间 \(v\)、出生半径 \(r'\) 固定后，取正的常规水平 \(\lambda\)。令 \((z_-,z_+)\) 遍历 \(\{z':W(v,r',z')>\lambda\}\) 的连通分支，记
\[
    H=|\partial_z W(v,r',z_-)|+|\partial_z W(v,r',z_+)|,\qquad
    d\vartheta=r'dr'\,dv\,d\lambda .
\]
两端以相同方位起步，使用同一三维布朗运动，分别走 \(dX_w=b(w,X_w)dw+\sqrt2\,dB_w\)。记 \(R_w\) 为轨道半径，\(Y\) 为终点的子午面坐标。每条路径都有
\[
 e(w)=(u^r(w,X_w))_+^2,\quad E=\int_v^t e(w)dw,\quad
 I=\int_v^t U(w,X_w)dw,\quad Q=\int_v^t R_w^{-2}dw,\quad
 x=I-Q,\quad K=(2+\epsilon_T)L,\quad \epsilon_T\to0 .
\]
真实接收在 \(t,\ R\le r<2R\)，时间格为 \(j\)，\(R\) 二进。保留[上稿 (T1)–(T3)](../edge-return-20261225/transport.md) 全部时间、出生、四次量比及半径条件，尤其
\[
 |\log(V(v)/V(t))|\le\epsilon_T L,\quad
       \kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T},\quad \omega_T\to0 .
 \tag{1}
\]
对通过原四项路径检验 \(\mathcal P\) 且 \(E\le K\) 的有效读数，(1) 的半径限制已由上游推出。对 \(E>K\) 的读数，本次只取同批档内与临界端配对的部分，其他档保留在原余项中。

## 2. 计量方式

固定原选择 \(0\le a_\xi\le1\)，始终在原四次权 \(\Pi_t\) 下使用同一份[有符号 Hodge 接收 \(g=g_{t,R,j}\)](../edge-return-20261225/transport.md)。例如比较整个余项的正部时，先按原有符号总和取 \(a_\xi=\mathbf1_{Y_{\rm rem}>0}\)。若只考察[前稿全程外侧主导的接收集 \(\mathcal O\)](../exterior-pairing-20261225/proof.md)，给同一选择再乘 \(\mathbf1_{\mathcal O}\)，其余接收另留。由于在该集上 \(|w_O-\Pi_t|\le C\kappa^\tau\Pi_t\) 对某个固定 \(\tau>0\) 成立，原临界读数的替换误差为 \(o(B)\)，见[前稿 (2)–(4)](../exterior-pairing-20261225/proof.md)。没有将这一误差界扩展到 \(E>K\) 的部分。

对每个端点对记
\[
 {\cal R}(F)=\frac1{r'}\sum_{R:\lambda_R<\lambda}
  \sum_j\int_v^T c_{R,j}\sqrt{V(v)/V(t)}\,\mathbb E[F]dt,\qquad
 {\cal N}(F)=\int\sum_{(z_-,z_+)}{\cal R}(|F|)\,d\vartheta .
 \tag{2}
\]
这里 \(c_{R,j}\) 为上稿的非负时间权和出生门，加上 (1)，\(\lambda_R=L_{N(R)}r'^2/\sqrt{V(v)}\)。所有积分均保留原 \(\mathcal I\) 中的覆盖，已经计入 \(g\)。约定以下定义在单侧事件的量在其外补零。\({\cal N}\) 取绝对值只作误差上界。

在一端 \(E_p\le K\)、另一端 \(E_f>K\) 的事件上，以 \(p\) 表示通过端，\(f\) 作下标时表示超过上限的端。令 \(s=1\) 当 \(p\) 为左端，否则 \(s=-1\)。记
\[
         A=s\mathbf1_{\mathcal P_p}e^{x_p}g(Y_p),\qquad
         C=s\mathbf1_{\mathcal P_f}e^{x_f}g(Y_f).
\]
在这对路径上，临界支读到 \(A\)，整个原余项读到 \(A-C\)。两端都通过或都超限的事件分别照旧保留。由共同布朗运动的边缘分布、上稿的有符号换元和线性性，\(\int\sum{\cal R}(A-C)d\vartheta\) 是原配对中这一子项的精确贡献。这里按 \(E\) 区分单侧。若 \(E\) 都通过而仅有一端通过 \(\mathcal P\)，只由旧四项剔除造成的**总读数变化**由[上稿 §4](../edge-return-20261225/overlap.md) 控制，不能据此把单独通过的那一端也判为小量。

为核对相消，记
\[
  S_p=(A_+-C_+)_+-(A_--C_-)_+,\qquad
  S_f=(C_--A_-)_+-(C_+-A_+)_+ .
 \tag{3}
\]
即只在同一对路径内消去相反读数的等量部分，\(S_p+S_f=A-C\)。约定 \(x_\pm=\max(\pm x,0)\) 用于正负部分，路径指数用 \(x_p,x_f\)。此分法依赖指定的共同噪声和相消次序，完整符号和无此任意性。下面同时给出无需这项归属约定的完整配对界。

## 3. 两个结论

任取固定 \(0<\alpha<1/20\)，令 \(\eta=\kappa^\alpha,\ h=\eta^3\)。用 \(o(1)\) 作幂次上界时，允许任意固定的正幂次损失，含固定对数幂。

**临界支单独的读数。** 在 \(0<E_f-E_p\le h\) 的单侧事件上，除去 \({\cal N}\) 下至多 \(\kappa^{\alpha/2-o(1)}B\) 的 \(A\)，可以同时要求

* 在通过端出生处，\(r'(u^r)_+\le\eta\)。从出生开始长度 \(\eta\kappa^2R^2\) 的时间内，沿该路径的向外速度平方积分至多 \(h\)。
* 在两条轨道的终点，分别有 \(R(u^r)_+\le\eta\)。两条轨道在接收前长度 \(\eta R^2\) 的时间内，向外速度平方积分也各至多 \(h\)。
* 若 \(|Y_p-Y_f|\le R/8\)，出生处的两项条件对落选端也成立。

各时段限于 \([v,t]\)。证明见[时间占用稿](occupation.md)。这部分没有借用另一端的反号功。对于累计上限附近两头向外运动都很弱的路径，还不能判定单支读数小。

**放回同一次配对中的另一侧。** 不限 \(E_f-E_p\) 大小，由[相消稿](balance.md) 有
\[
 \boxed{\begin{split}
 {\cal N}\big(\mathbf1_{\{|Y_p-Y_f|\le\eta R,\ x_p-x_f\le\eta\}}S_p\big)
       &\le (C/\mathcal L+\kappa^{\alpha-o(1)})B,\\
 {\cal N}\big(\mathbf1_{\{|Y_p-Y_f|\le\eta R,\ |x_p-x_f|\le\eta\}}(A-C)\big)
       &\le (C/\mathcal L+\kappa^{\alpha-o(1)})B .
 \end{split}}                                                     \tag{4}
\]
两式对应[前稿轴向端点平方](../exterior-pairing-20261225/phase.md) 的误差也为 \(o(B)\)。第一式允许落选端指数比通过端大得多，这时必须单独保留 \(S_f\)。第二式直接约束二者的整体。两式均不要求累计量在 \(K\) 附近有密度。

特别地，定义每条轨道的非负量
\[
 {\cal D}=E/4-x=
    \int_v^t\left[\tfrac14\big((u^r)_+-2/R_w\big)^2+
                            (u^r)_-/R_w\right]dw .
\]
若单侧事件的 \(S_p\) 能留下固定份额的正功，去掉上述小误差后，须在以下并集内提供
\[
 \boxed{\quad
 |Y_p-Y_f|>\eta R\qquad\text{或}\qquad
 {\cal D}_f-{\cal D}_p>(E_f-E_p)/4+\eta .
 \quad}                                                          \tag{5}
\]
落选端有更大的正向速度平方积分。要让它在终点接近时反倒无法抵消通过端，(5) 要求它相对于 \(u^r=2/r\) 的累计偏差还要多出指定数量。此处使用真实指数差，没有通过移动 \(K\) 制造新的路径分组。

**中途的半径限制。** [径向比较 (R1)–(R6)](radius.md) 进一步给出，在
\[
       |Y_p-Y_f|\le\eta^2R,\qquad
       J_r=\int_v^t(1/R_{p,w}-1/R_{f,w})^2dw\le\eta^8
\]
上，\(S_p\) 的合计绝对误差为 \(o(B)\)。若再有 \(E_f\le K+\ell_T,\ 0\le\ell_T=o(L)\)，整个 \(A-C\) 的合计绝对误差也为 \(o(B)\)。这涵盖上面的窄跨越。两式都控制对应的端点平方量。即使中途角度由同一三维噪声带出差异，仍可使用这里的纯半径条件。

## 4. 实质评估

(4) 给出一个可直接放回原余项的排除结果。若终点和传播指数都近，硬筛选造成的大读数落差不能同样大地出现在原有符号和中。第一项时间检验还限制了靠极窄的上限跨越独自提供读数的能力。二者检验的对象不同，不能重复相减。

这一步没有证明全部单侧读数为 \(o(B)\)。两端的真实传播仍可能分化，且 \(S_f\)、双过、双超、其他读权与非临界出生仍须原样计入。未证明临界支必然承担正份额，未缩小整个 \(D_+^2\) 到 \(o(B)\)，没有得到全前缀严格 \(1/8\) 或续解。下一项建议在终点接近的分支，估计中途半径差从产生到回落的过程，检验它能否与 (5) 第二项所需的偏差差额在同批路径上反复出现。
