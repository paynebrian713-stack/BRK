# 从同一段源的两个端点出发，能否反复留下向内正功

2026-12-25 · NS-01 · [基准 8e7c03e](https://github.com/paynebrian713-stack/BRK/commit/8e7c03eb13f6ee0906f1c8b9c157cd008f2ceb4c) · [概要](README.md) · [传播估计](transport.md) · [端点筛选](edges.md) · [共同接收](overlap.md) · [复算](check.py)

本稿为 AI 探索性解析推导，含上游依赖均待独立复核。接[上稿 §4](../exterior-pairing-20261225/proof.md) 的问题。两端出发时相距很近，若大部分权重在同样的终点被读取，它们在源的轴向导数里会相消。以下给出尚能贡献正功的源的轴向宽度、环量和两端传播差异的必要条件。

## 1. 同一条件分支

沿用全空间、无外力、黏性一、有限能量三维轴对称有旋流光滑强解，无散初值属 \(H^k,\ k\ge3\)。假定 \(T_*<\infty\) 首次奇异，\(0<a<T<T_*\)。记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad U=u^r/r,\quad f=u^\theta,\quad
 \Gamma=rf,\quad V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad\Pi_t=W^2,\\
 S=\log\frac{T_*-a}{T_*-T},\quad \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\quad
 B=S+\int_a^T\|\nabla W\|_2^2dt,\qquad G_z^W=\int_a^T\|\partial_z W\|_2^2dt,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad Z=1+\int_a^T M^2dt,
 \quad\kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad
 \mathcal L=1+L,\quad D=\mathcal L^3 .
 \end{gathered}
\]
取[上游极小环带的同一批配对](../outward-source-return-20261225/proof.md)，保留原固定外带独自承担 \(d_0 B\) 和去除当下 \(\delta r\) 内高源造成至少 \(\beta B\) 损失的要求。首次奇异尚未推出这些附加条件。

接收为 \(t,\ R\le r<2R\) 和时间格 \(j\)，\(R\) 是二进档。涡量从 \(v,X=(r',z')\) 出生，沿原三维漂移 \(dX_w=b(w,X_w)dw+\sqrt2\,dB_w\) 到 \(t\)。记半径 \(R_w\)，
\[
 I=\int_v^t U\,dw,\quad Q=\int_v^t R_w^{-2}dw,\qquad
 E=\int_v^t (u^r)_+^2dw .
\]
速度取在路径上。使用[上稿 (1)](../exterior-pairing-20261225/proof.md) 的统一临界族 \(\mathcal F\)，含[前稿 (3)](../outward-source-return-20261225/proof.md) 四项路径检验，另要求
\[
        |\log(V(v)/V(t))|\le\epsilon_T L,\qquad
        E\le K=(2+\epsilon_T)L,\qquad \epsilon_T\to0 .
\]
未加额外依起点轴向坐标的任意路径掩码。真实出生门、时间权、原 Hodge 差核、接收选择 \(0\le a_\xi\le1\) 均保留。终点是速度核的读取位置，和实际接收点分开。上游给出
\[
  t-v\le 3DR^2,\qquad r'/R=\kappa^{1+o(1)},\qquad
  \sum_R\int_{\mathcal J_R}dt/R^2\le C\kappa B,
\]
其中 \(\mathcal J_R\) 是该档有接收的时间。半径结论见[临界时钟 (7)](../outward-source-return-20261225/proof.md)，只对实际保留且在核支撑内的路径使用。

以[上稿的全程外侧权 \(w_O\)](../exterior-pairing-20261225/proof.md) 为主。证明也适用于含混合项的 \(w_H\)、两者合计或原 \(\Pi_t\)，只用这些非负终端读权与出生无关且 \(w\le C\Pi_t\)。各次检验不相加。读数为
\[
                         P(w)=\mathcal I(a_\xi w Y_{\mathcal F}).
\]
这里 \(Y_{\mathcal F}\) 是同一接收内所有临界出生的有符号总和。若要读其正部，先固定 \(a_\xi=\mathbf1_{Y_{\mathcal F}>0}\)。若要看整个余项的正部中临界支的实际份额，固定 \(a_\xi=\mathbf1_{Y_{\rm rem}>0}\)。二者可能不同。

## 2. 真正需要保留的端点

用[上稿 (13)–(15)](../exterior-pairing-20261225/phase.md) 的返回响应，以下 \(A_R\) 始终用原有符号核 \(g\)。投影版另记 \(A_R^b\)。具体公式见[传播稿 (T1)](transport.md)。固定 \(v,r'\) 和正的常规水平 \(\lambda\)，令 \((z_-,z_+)\) 遍历 \(\{z':W(v,r',z')>\lambda\}\) 的连通分支，写
\[
 \begin{gathered}
 d=z_+-z_-,\quad h_\pm=|\partial_z W(v,r',z_\pm)|,\quad H=h_-+h_+,\quad
 \gamma=|\Gamma(v,r',z_\pm)|=r' V(v)^{1/4}\sqrt\lambda,\\
 \lambda_R=L_{N(R)}r'^2/\sqrt{V(v)},\quad
 A^\lambda=\sum_{R:\lambda_R<\lambda}A_R,\quad
 \Delta A=A^\lambda(v,r',z_-)-A^\lambda(v,r',z_+),\quad
 d\vartheta=r'dr'\,dv\,d\lambda .
 \end{gathered}
\]
两端的 \(\gamma\) 完全相同。上稿一维换元给出
\[
          P(w)=\int\sum \Delta A\,d\vartheta,\qquad
          G_z^W=\int\sum H\,d\vartheta .                         \tag{1}
\]
在此之前就合并所有以后回访。以下仅把端点对的正差用于上界，也不能将各次回访的正部独立添加。

**必要条件。** 任取固定 \(0<\theta<1/40\)。保留同时满足下列三行的端点对，记其集合为 \(\mathcal C_\theta\)。
\[
 \boxed{\begin{aligned}
       \kappa^\theta r'&\le d\le \kappa^{-\theta}r',\\
       \kappa^{3/4+\theta}&\le\gamma\le\kappa^{3/4-\theta},\\
       \Delta A&>\kappa^\theta\lambda/r'.
 \end{aligned}}                                                  \tag{2}
\]
则
\[
 \int\sum_{\mathcal C_\theta^c}(\Delta A)_+\,d\vartheta=o(B),\qquad
 P(w)\le\int\sum_{\mathcal C_\theta}\Delta A\,d\vartheta+o(B).       \tag{3}
\]
因此若 \(P(w)\ge c_0B,\ c_0>0\) 固定，保留部分必须满足
\[
 \int\sum_{\mathcal C_\theta}\frac{(\Delta A)_+^2}{H}\,d\vartheta
                    \ge (c_0-o(1))^2 B .                         \tag{4}
\]
这用到 \(G_z^W\le B\)。[传播稿](transport.md) 提供含真实漂移和硬筛选的估计，[端点稿](edges.md) 证明 (3)。对过短区间或过高环量，连 (4) 形式的平方量都可压到 \(o(B)\)。对过长区间和过低环量，当前只用到正功积分界。上稿的频带版与原版响应在端点平方根范数中相差 \(o(\sqrt B)\)，故在**同一集合**上的 (4) 对频带版也成立。

## 3. 两端必须出现多大的差异

由[共同接收稿](overlap.md)，每个保留端点对在几乎处处意义下都能找到一个通过生产门的 \(R\)，在总长度至少 \(\kappa^{5\theta}R^2\) 的未来接收时刻，两端的有符号读取有指定方向的差异。按该稿统一归一化以后，至少发生以下一项。

* 通过路径检验后，两端总权重相差至少 \(\kappa^{6\theta}\)。
* 即使把能配对的质量全部配上，任何这种配对仍有至少 \(\kappa^{6\theta}\) 的质量在终点相距至少 \(\kappa^{6\theta}R\)。

还可在同一布朗运动下追踪原因，分别检验仅一侧通过、同过而指数权不同、两条轨道分离的贡献。不同接收时刻可以共享同一段历史。这里没有将这些时长跨出生相加，也没有从条件推出现实中必存在这些事件。

## 4. 实质评估和未结义务

这一步把有能力承担正功的端点收紧到两个同时成立的尺度。源的轴向宽度和出生半径须在同一幂级，源端点环量须在 \(\kappa^{3/4}\) 幂级。后者来自两条独立估计在同一指数相接，尚无可利用的严格间隔。端点的环量不能代表超水平区间内部的最大环量。

(4) 仍可能和 \(\kappa^{-o(1)}B\) 的上界相容。下一项应区分同一布朗运动下两端**筛选与指数权的差异**和**共同通过后的真实空间分离**，先核算路径筛选不同这一项能否在原有符号功中长期占固定份额。若仅用单端上界，无法判断相消。非临界支、其他带、完整前缀的严格 \(1/8\)、旧 Ξ、同族 Hall 与续解仍开放。
