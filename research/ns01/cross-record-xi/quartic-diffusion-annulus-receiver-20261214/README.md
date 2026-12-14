# 四次旋流扩散尺度环带的短滞后结算

2026-12-14（Asia/Shanghai），NS-01。推导基准 da8b99cecb6653420274073bb31187695aa75d8f。固定 [#411 的同一条无力全空间轴对称强解](../quartic-short-inner-gradient-20261214/README.md)、黏性一、原截点 \(a\)、有限候选首次奇异 \(T_*\) 与真实四次接收。用原 [#407 纪录权](../quartic-record-prefix-and-inner-survival-20261214/README.md)。回读 [#412 高幅门审查](../quartic-positive-event-gate-audit-20261214/README.md)，其固定阈值和时钟判别继续用于原门，本文处理门实际非空时的剩余环带。[原四次源–接收公式](https://arxiv.org/html/2610.24142v1#S6)

## 1. 结果与范围

记 \(d=v-s\)、\(h_v=T_*-v\)，取短龄 \(0<d\le h_v\)，固定 \(0<r_-<r_+\) 的扩散尺度环带 \(r_-\sqrt d\le r\le r_+\sqrt d\)。这里从 #411 固定份额扣后、[#408 的移动入口帽](../quartic-cross-entry-cap-20261214/README.md)扣前的实际连续余量 \(Q_{s,v}\le F(s)^2\) 取新份额。\(F=u^\theta/r\)。原共享区间的端点、原接收、真实反向传播和原符号照旧。

核心新增是实际伴随的壳上估计 (4)，以接收角向矩 \(J_\theta(v)=\int r^{-2}d\pi_4(v)\) 区分 \(dJ_\theta\) 的大小。短龄付费 (7) 只使用一份原角向四次耗散。第 4 节还给从真实累计直接保证**整个扩散尺度环带**已付的短龄宽度。原未进连续帽分部积分的分支仍在。

## 2. 接收分布影响扩散尺度梯度

固定接收 \(v\) 和壳尺度 \(D>0\)，取 \(D/2\le v-s\le D\) 的实际部分。以 \(d\mu=r\,dr\,dz\)，\(S_b(t,s)\) 记原 \(L_5-b\cdot\nabla\) 真实传播，物理伴随 \(\varphi_v(s)=r^2p_v(s)\) 沿 \(L_{-1}+b\cdot\nabla\) 反向，有零轴迹。令
\[
 \xi=D J_\theta(v),\quad R_b=2(1+r_+)\sqrt D,\quad
 R_0=4R_b\max(1,\xi^{-1/7}),\quad
 M(t)=\|(u^r/r)_+\mathbf1_{r<R_0}\|_\infty,\quad
 B=\int_{\max(a,v-D)}^v M(t)\,dt.
\]
非零旋流的实际概率 \(\pi_4\) 给 \(0<J_\theta(v)<\infty\) 于正规接收。以下常数可依固定 \(r_\pm\)。

### 四维径向占据的矩界

在四维 \(R_0\) 球内，以径向递减的 \(\mathbf1_{r<R_b}\) 近似作初始值，解 \(\Delta_4-M(t)X\cdot\nabla\) 的 Neumann 问题。沿用 #411 的比较：解 \(w\) 的径向导数非正，在 \(R_0\) 处为零。将 \(w\) 在球外径向恒定延拓。球内相对原真实正向生成元的差为 \((u^r/r-M)r w_r\ge0\)，外侧 \(w_t(t,R_0)=w_{rr}(t,R_0)\ge0\)。延拓没有一阶导数跳跃，给原全空间传播的上解。比较的是辅助上解，真实漂移没有截断。

令 \(I_k(t)=\int_{|X|<R_0}|X|^k w(t,X)\,dX\)，\(k=0,2,4\)。径向积分得
\[
 I_0'\le4M I_0,\qquad
 I_k'\le k(k+2) I_{k-2}+(4+k)M I_k \quad(k=2,4).
\]
扩散的边界项为 \(-k R_0^{k-1}\int_{\partial} w\)，漂移边界项为 \(-MR_0^{k+1}\int_{\partial}w\)，均为非正。初值 \(I_k(s)\lesssim D^{(4+k)/2}\)，在长度至多 \(D\) 的段内依次积分得到 \(I_4(t)\le C e^{8B}D^4\)。径向单调给 \(I_4(t)\ge c r^8 w(t,r)\) 于 \(r\le R_0\)。故对所用正规时间段 \([s,t]\) 有
\[
 S_b(t,s)\mathbf1_{r<R_b}
   \le C e^{8B}\min\bigl(1,(D/\min(r,R_0)^2)^4\bigr).
 \tag{1}
\]
该估计允许 \(R_0\gg\sqrt D\)，常数不随 \(R_0\) 增大。非负初始指示和无界轴向柱可在实际传播内用有界逼近通过比较。

### 单个终端环及真实概率平均

对终端半径 \(\rho\)、轴向位置 \(z_0\) 的单位环，用 \(g_{\rho,z_0}\) 表示 #411 物理伴随的终端环。沿用 [#404 的核](../quartic-physical-entrance-dissipation-20261214/README.md)，其绝对值由 \(r^2\) 乘五维角平均的 \(|X-Y|^{-4}\) 控制。该环在物理 \(L^{3/2,\infty}\) 一致有界，且
\[
 \|g_{\rho,z_0}\|_{7/4,\mu}^{7/4}\le C\rho^{-1/2}.
\]
后式来自单位环附近的二维一阶距离奇性、远场物理半径的倒平方尾及三维物理缩放。物理伴随 \(T=S_b(v,s)^*\) 真实 \(L^\infty\) 收缩。由 [原物理 Nash 界](../quartic-old-source-axis-survival-20261209/README.md) 取 \(L^1\to L^\infty\)，将环函数在高度 \(D^{-1}\) 截成高低两部，得到 \(\|Tg\|_\infty\le C D^{-1}\) 于 \(v-s\asymp D\)。同一界适用于任意截取的环函数，因为其弱范数不增加。

设 \(m=\min(\rho,R_0)\)，先考虑 \(\rho\ge C\sqrt D\) 且 \(m\ge\sqrt D\)。将环分为 \(r<m/2\) 的内片与其余外片。在内片
\[
 |g_{\rho,z_0}|\le C r^2[\rho^2+(z-z_0)^2]^{-2}.
\]
由次马尔可夫 Jensen \(|Tg|^p\le T|g|^p\)、物理对偶及 (1)，内片的 \(Tg\) 在 \(r<R_b\) 的 \(L^2\) 平方至多
\[
 C e^{8B}\rho^{-7}\int_0^\infty r^5\min(1,(D/r^2)^4)dr
 \le C e^{8B}D^{-1/2}(D/m^2)^{7/2}.
\]
用于该积分的 \(r\) 初始处都在 \(R_0\) 内。外片先用 \(p=7/4\) Jensen 与 (1) 给 \(L^{7/4}\) 功率至多 \(C e^{8B}(D/m^2)^4\rho^{-1/2}\)，再用 \(L^\infty\) 界乘 \(D^{-1/4}\)。故外片的局部 \(L^2\) 平方亦由 \(C e^{CB}D^{-1/2}(D/m^2)^{7/2}\) 控制（其实际估计幂为 \(17/4\)）。两片以平方和的两倍合计。在 \(\rho\lesssim\sqrt D\) 时使用 #404 的全场 \(L^2\) 平滑。总之在 \(v-s\in[D/4,D]\) 的实际部分，
\[
 \|Tg_{\rho,z_0}\|_{L^2(r<R_b;d\mu)}^2
 \le C e^{CB}D^{-1/2}\min(1,(D/m^2)^{7/2}). \tag{2}
\]

以 \(r\le r_+\sqrt D\) 为读数圆柱、\(r<R_b\) 为截断支撑，沿用 #411 的物理局部能量。轴端差项有利，扩散截断费用 \(O(D^{-1})\)，真实漂移部分 \(O(M(t))\)。自年龄 \(D/4\) 起积分 (2)，得到
\[
 \|\mathbf1_{r\le r_+\sqrt D}\partial_z S_b(v,s)^*g_{\rho,z_0}\|_{L^2_sL^2_\mu}
 \le C e^{CB}D^{-1/4}\min(1,(D/\min(\rho,R_0)^2)^{7/4}). \tag{3}
\]
年龄范数取实际壳。壳非空时起始年龄 \(D/4\) 已在原截点后。

对真实 \(\pi_4(v)\) 用 Minkowski。式 (3) 的末项平均至多 \(D J_\theta(v)+(D/R_0^2)^{7/4}\)。当 \(\xi\le1\)，所选 \(R_0\) 给第二项 \(O(\sqrt{\xi})\)，第一项 \(\xi\le\sqrt{\xi}\)。结合 #404 全场无漂移的壳梯度界，得
\[
 \boxed{\quad
 \|\mathbf1_{r\le r_+\sqrt D}\partial_z\varphi_v\|_{L^2(D/2\le v-s\le D;\,L^2_\mu)}
 \le C D^{-1/4}\min(1,e^{CB}\sqrt{D J_\theta(v)}) .
 \quad} \tag{4}
\]
\(\pi_4(v)\) 是同一实际概率接收。终端环平均也可先于正规前缀用 \(L^{7/4}\) 近似：由 \(J_\theta(v)<\infty\) 有 \(\int\|g_{\rho,z_0}\|_{7/4}d\pi_4(v)<\infty\)，传播与正时间梯度能量足以通过极限。式 (4) 只有局部正外伸进入 \(B\)，轴向剪切未进入估计。\(D J_\theta(v)\ge1\) 直接使用全场壳界。

## 3. 原角向耗散支付扩散尺度环带

固定 \(x=\tau(s),\,y=\tau(v)\)、\(A(x)=\sqrt{h_s}V_4(s)\)、\(j_\theta(x)=h_sJ_\theta(s)\)。对每个 \(v\) 取 \(D_k=2^{-k}h_v\)、\(D_k/2<d\le D_k\)（\(k\ge0\)），记
\[
 \mathcal M_k(v)=
 \min\bigl((D_kJ_\theta(v))^{-1/2},e^{C_B B_{v,D_k}}\bigr),
 \qquad b_\sigma(u)=u^{1/4}(1+\log(1/u))^{1+\sigma},\quad
 u=d/h_s,\quad \sigma>0 .
\]
\(C_B\) 取 (4) 所需固定常数。只在原实际余量的环带 \(r_-\sqrt d\le r\le r_+\sqrt d\) 上，乘与 \(z\) 无关的同一份额
\[
 \vartheta(s,v)=\min\!\left(1,
          \frac{\eta}{\sqrt{A(x)}\,\mathcal M_k(v)b_\sigma(u)}\right).
 \tag{5}
\]
零旋流切片无该源。真实帽 \(Q\) 及此份额延续原连续端点。

由 \(\|rF^2\|_2^2=V_4J_\theta\)，环带上的 \(\|Q\|_2\le C_{r_-}d^{-1/2}h_s^{-3/4}\sqrt{A(x)j_\theta(x)}\)。将 \(ds\,dv=h_sh_vdx\,dy\) 接入 (4)。令 \(\delta_k=2^{-k}\)。除出生 \(\sqrt{A j_\theta}\) 及份额外，对固定 \(y\) 的核列 \(L^2(dx)\) 上界为
\[
 C h_v h_s^{-1/4}D_k^{-3/4}\min(1,e^{CB}\sqrt{D_kJ_\theta(v)})
 \lesssim \delta_k^{-1/4}\mathcal M_k(v)\sqrt{j_\theta(y)}
 \tag{6}
\]
（壳内 \(h_s\asymp h_v\)，式中 \(h_s\) 可用其壳尺度）。前一式的 \(h_s^{-1/4}\) 含 \(dx=ds/h_s\) 的范数因子。由 (5)，\(\vartheta\sqrt A\,\mathcal M_k\lesssim \eta\,\delta_k^{-1/4}(1+k)^{-1-\sigma}\)。先在出生列用 Cauchy–Schwarz，再在接收用 Cauchy–Schwarz 和 Fubini，\(y-x\) 的壳长度 \(O(\delta_k)\) 提供 \(\sqrt{\delta_k}\)。

记 \(C_{\rm ann}\) 为此份额实际有符号累计，对任意非负非增报告权 \(W\)（包括原 \(W_q\)），可用 \(W(y)\le\sqrt{W(x)W(y)}\)。所以把两端的角向量各取平方根，得到
\[
 \boxed{\quad
 \int W\,|dC_{\rm ann}|
 \le C_{r_\pm,\sigma}\eta\int W j_\theta .
 \quad} \tag{7}
\]
该式也控制逐对绝对配对。所有选择仍从真余量按比例切分。旧出生可越过报告入口。两端相乘后使用的是同一个带权角向积分，其系数选入原剩余角向份额；本式没有独立的线性时间费用。

## 4. 真实临界累计给出的全环带宽度

在首次奇异候选线上，令 \(H,p,P,Q_*,w_*\) 沿用 [#403](../quartic-sparse-prefix-continuation-20261209/README.md) 与 #407，\(P(y)=\max_{0\le r\le y}p(r)\ge0\)。记 \(\delta=d/h_v\)。实际 #403 Hodge 给 \(h\|U\|_\infty\le C e^{p/2}(Q_*w_*)^{1/4}\) 且 \(\int Q_*w_*<\infty\)。因壳的出生到接收的实际对数宽至多 \(C\delta\)，
\[
 B_{v,D_k}\le C_* e^{P(y)/2}\delta^{3/4}.
\]
另按 #407 在 \([x-e^{-2P(x)/3},x]\) 上积分同一 Hodge 上界及原旋流方程，得 \(A(x)\le C_*\sqrt{H(x)}e^{P(x)/3}\) 于 \(x\ge1\)。其中 \(C_*\) 由真实固定截点的积分因子预算决定。故对 \(y\) 足够晚，若
\[
 0<\delta\le
 \delta_*(y)=\frac{c_\eta\,e^{-2P(y)/3}}
 {(1+H(y))[1+P(y)+\log(2+H(y))]^{4(1+\sigma)}} ,
 \tag{8}
\]
则 \(\sqrt A\,\mathcal M_k b_\sigma(u)\le\eta\)，即 (5) 取整份。验证时 \(B\le C_*c_\eta^{3/4}\)，时间因子在足够小的 \(\delta\) 随 \(\delta\) 增加；代入 \(\delta_*\) 后余常数至多 \(C_*e^{C_*c_\eta^{3/4}}c_\eta^{1/4}(1+\log(1/c_\eta))^{1+\sigma}\)，取固定小 \(c_\eta\) 即可。若 \(p(y)=o(y)\)，则 \(P(y)=o(y)\)、\(H(y)=O(y)\)，从而 \(-\log\delta_*(y)=o(y)\)。这是原临界平均分支上一条由实际历史决定、不会指数缩小的相对短龄宽度。

## 5. 纪录前缀与剩余义务

把 (7) 从 #411 的固定余量先扣出，加回 \(C_{r_\pm,\sigma}\eta\) 倍原角向耗散到留存净额，并令它和过去两份角向额度之和小于一。于是 #411 (9) 的原纪录斜率和端点 \(\Phi(S)/4\) 保持。再对跨入口剩余连续帽用 #408 的移动帽，\(O(q^{-1/2})\) 损失仍来自同一报告。原阈值、原实际接收和剩余符号没有重算费用。

**实质进展与范围。** 从 #411 最深近轴层推进到出生半径与扩散长度可比的真实环带。接收逆平方矩小的时候，(4) 利用真实径向占据衰减；接收逆平方矩大时，直接由接收端的原角向读数承担。仍需检验超出 (5) 的出生/接收对、其他径向带和原未迁移分支，尤其与原负相位的同父合计。#412 的早时钟障碍继续保留，并未给这些真实晚窗提供符号结论。

手工连续推导，已逐式自审量纲、径向比较和两端时钟。待外部独立复核，本轮无新 Lean 验收。在线 BRK 的传输／会话故障使三项同头状态未能刷新。下一项用真实累积和接收分布检验 (5) 之外的中间径向及有限龄净功。原 \(\Xi\) 的 \(P_c/256+C\)、续解桥和同族 Hall 开放。
