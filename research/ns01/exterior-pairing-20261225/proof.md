# 临界外送与外侧旋流的有符号配对

2026-12-25 · NS-01 · [基准 56a4310](https://github.com/paynebrian713-stack/BRK/commit/56a4310129d495a54c5d7b2c20aaa436ea1ef2a5) · [概要](README.md) · [连续访问](excursions.md) · [轴向符号与频率](phase.md) · [复算](check.py)

本次 AI 探索性推导接[上稿 §5–7](../critical-swirl-transport-20261225/proof.md)，连续证明及上游依赖待独立复核。上次按涡量出生时刻分别截取接收旋流。这次对一个接收时刻和半径档内的全部临界出生使用同一份旋流分解，进而可以在 Hodge 作用之前合成实际接收分布。

## 1. 仍在检验的分支

取全空间、黏性一、无外力、有限能量的光滑轴对称有旋流 NS 强解，无散初值属 \(H^k,\ k\ge3\)，假设 \(T_*<\infty\) 是首次奇异时刻。沿上稿同一列 \(a<T<T_*\) 的报告，记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad f=u^\theta,\quad
 \Gamma=rf,\quad U=u^r/r,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad \Pi_t=W^2,\\
 S=\log((T_*-a)/(T_*-T)),\quad
 \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\quad
 B=S+\int_a^T\|\nabla W\|_2^2dt,\quad G_z^W=\int_a^T\|\partial_zW\|_2^2dt,\\
 M=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad Z=1+\int_a^T M^2dt,
 \quad \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad
 \mathcal L=1+L,\quad D=\mathcal L^3 .
 \end{gathered}
\]
仍要求固定外带单独承担至少 \(d_0B\) 的低层余额，移去接收半径固定比例 \(\delta r\) 内的当下高源标签仍损失 \(\beta B\) 以上。首次奇异没有推出这些附加条件。用[上游主稿 (1)–(4)](../outward-source-return-20261225/proof.md) 的保留极小半径配对和权 \(\mathcal I\)，前面各次截断和原有费用不再结算。

实际接收在 \(R\le r<2R\)，\(R\) 为二进档，接收时刻 \(t\)。以 \(v,X=(r',z')\) 表示源的出生，先按上游保留 \(q_N\le v\le s\)、时间权 \(\psi(v)\)、高幅门 \((f/r')^2>L_N\) 和 \(r'<\kappa^{1/3}\mathcal L R\)。\(s\) 及 \(\psi\) 依 \(R\) 和[时间格](../entry-and-recent-swirl-20261225/windows.md) 而定。三维真实漂移扩散从出生运行到 \(t\)，半径记为 \(R_w\)，终点 \(Y=(R_t,y)\) 在速度差核的支撑内，\(R/2<R_t<3R\)。采用[上游 (3)](../outward-source-return-20261225/proof.md) 四项路径检验。

本次的临界部分 \(\mathcal F\) 对所有接收统一用
\[
    |\log(V(v)/V(t))|\le \epsilon_T L,\qquad
       E_+=\int_v^t(u^r(w,X_w))_+^2dw\le(2+\epsilon_T)L ,
       \quad \epsilon_T\to0 .                                    \tag{1}
\]
由上稿，\(r'/R=\kappa^{1+o(1)}\) 一致。它对应沿径向扩散时钟接近 \(ru^r=2\) 且向外速度平方接近最低代价。未断言该部分一定承担固定份额。下文需要合并轴向接收时，(1) 及上述路径筛选在固定 \(t,R\) 和时间格后不依赖核内的具体接收点 \((r,z)\)。对接收点可另取任意可测权 \(0\le a_\xi\le1\)。

写 \(Y_{\mathcal F}\) 为单个接收合并这批出生和路径的有符号读数。检验
\[
     P_{\mathcal F}(a)=\mathcal I(a_\xi \Pi_t Y_{\mathcal F}) .
\]
可取 \(a_\xi=\mathbf1_{\{Y_{\rm rem}>0\}}\) 同步读取整个余项在原取小损失中的各部分，或取 \(\mathbf1_{\{Y_{\mathcal F}>0\}}\) 检验这一支可有多少正部。两种读数不相加，前者不保证临界项本身为正。这里的损失是原中间环带贡献，和全空间净增长不同。

## 2. 同一接收使用共同的旋流起点

令 \(\mathcal J_R\) 为存在这批接收的时间集合。由[上稿 (B1)–(B2)](../critical-swirl-transport-20261225/aggregate.md)
\[
 t-v\le3DR^2,\quad \int_v^t M\le C_\rho DR/\kappa,\qquad
 \sum_R\int_{\mathcal J_R} dt/R^2\le C\kappa B .
\]
固定 \(t,R\)，取满足
\[
 a\le w\le t,\quad t-w\le3DR^2,\quad \int_w^t M\le C_\rho DR/\kappa,
                \qquad V(w)\le e^{\epsilon_T L}V(t)
\]
的最早时刻 \(v_0\)。这里首个 \(a\) 指正规截点。由连续性，闭集非空且最早时刻可测。每一允许出生 \(v\) 都符合，所以 \(v_0\le v\)。仅将接收旋流从 \(v_0\) 传播，不移动涡量的生产纪录或标签起点。

写 \(Q=\int_v^t dw/R_w^2,\ I=\int_v^t U(w,X_w)dw\)。以 \(\mathcal B_{\mathcal F}(w)\) 表示[上稿 (B1)](../critical-swirl-transport-20261225/aggregate.md) 的正包络，即只在上游完成真实历史截断之后，把轴向源导数和核各取绝对值，以 \(w\) 代替 \(\Pi_t\)，允许更小的非负选择权。这是同一正测度对 \(w\) 的积分。

**共同终端估计。** 设 \(w\ge0\) 在固定 \(t,R\) 下不依出生，且
\[
     \int_{R\le r<2R}V(t)w^2d\mu\le C R^{-4}m,\qquad m\ge0 .
\]
若有标签依赖，只要求一个满足上式的共同上界。则
\[
       \boxed{\quad\mathcal B_{\mathcal F}(w)
                   \le\kappa^{-o(1)}\sqrt m\,B .\quad}             \tag{2}
\]
以下 \(\kappa^{p-o(1)}\) 作上界时表示对每个固定 \(\varepsilon>0\) 终可用 \(C_\varepsilon\kappa^{p-\varepsilon}\) 控制。

证明。按[上游 (T1)–(T4)](../outward-source-return-20261225/transfer.md)，以 \(d\lambda_t^0\) 表示 \(\mathcal I\) 在时刻 \(t\) 的覆盖测度，投影后受 \(C\,d\mu\) 控制。令 \(k_\xi(Y)\) 为物理测度下速度差核再除 \(r_Y\)，
\[
   g_{t,R}(Y)=\sqrt{V(t)}\int_{\xi\ {\rm in}\ R}|k_\xi(Y)|w\,d\lambda_t^0 .
\]
由 (T1) 中的卷积界及输出环有界重叠，
\[
 \int_a^T\|r_Y\sum_R g_{t,R}\|_2^2dt
    \le C\delta^2\sum_R\int_{\mathcal J_R} R^2\int_{\rm ring}V(t)w^2d\mu\,dt
    \le C\delta^2 m\kappa B .
\]
取 \(d=1/\mathcal L\)，(1) 和 \(I\le\sqrt{E_+Q}\) 给
\[
     e^{I-Q}\sqrt{V(v)/V(t)}
        \le \kappa^{-1/2-o(1)}e^{-dQ}.
\]
将所有终端相加，应用 (T4) 的 \(q=0\) 情形，所得出生侧包络二范数至多
\(C\delta d^{-1}\kappa^{-1/2-o(1)}\sqrt{m\kappa B}\)。再乘一次 \(\sqrt{G_z^W}\) 即得 (2)。这里和下文的 \(L^2\) 均用相应物理测度。此证明同样适用于一族只依 \(t,R\) 和有限重叠格的有符号终端输入，先在终端求绝对值和，再用 (T4)。

设要去掉的旋流 \(F=F_{t,R}\) 满足 \(|F|\le C/R,\ \int_{\rm ring}|F|^4d\mu\le m V(t),\ 0\le m\le1\)。上游给出 \(|f(t)|\le C/R\) 于环上。对 \(w_i=|f|^{4-i}|F|^i/V(t)\)，\(i=0,2,4\) 在 (2) 分别可取 \(1,m,m\)。用 \(w_1=\sqrt{w_0w_2},\ w_3=\sqrt{w_2w_4}\)，得到
\[
 \boxed{\quad\mathcal B_{\mathcal F}
        (|f^4-(f-F)^4|/V(t))\le\kappa^{-o(1)}m^{1/4}B .\quad}      \tag{3}
\]
对任意接收点集 \(E_{t,R}\)，若 \(\int_{\rm ring\cap E}\Pi_t\,d\mu\le m\)，其原读数绝对包络至多 \(\kappa^{-o(1)}\sqrt m B\)。若 \(|rf|\le\kappa^\tau\) 于该集，不限质量，可取 (2) 的 \(m=\kappa^{4\tau}\)。这些都是在一个接收内先保留符号再作误差比较可用的上界。

## 3. 两类接收怎样分账

固定 \(0<\eta<1,\ 0<\sigma<1/16\)，令 \(\tau=\min(\sigma^2,\eta)/8\)。取 \(h=\kappa^{1+o(1)}\) 统一包住 (1) 的出生半径与其预定固定倍数，\(a_h=hR,\ \Lambda=\kappa^{-2+\eta}\)。以下内外以 \(a_h\) 为界。由[连续访问证明](excursions.md)，从同一 \(v_0\) 向 \(t\) 传播环量，保留两类旋流振幅。

* \(f_O\) 在 \([v_0,t]\) 一直位于外侧。它允许在 \(v_0\) 以前有任意真实历史。
* \(f_H\) 曾经进入内侧。每次进入之前，按[该稿 (4)](excursions.md) 的时钟，至少整整一单位上 \(V>\Lambda V(t)\)。它在 \(v_0\) 的半径至少为 \(\kappa^\sigma R\)，且通过该稿的向内速度检验。这个分类指环量传播中的路径事件。

令 \(f_*=f_O+f_H\)。存在共同接收点集 \(\mathcal E_{t,R}\)，其外原读数合计绝对包络为 \(o(B)\)，其内 \(|f_*-f|\le C\kappa^\tau |f|\)。分成
\[
 \mathcal O=\mathcal E_{t,R}\cap\{|f_H|\le\kappa^\tau|f_*|\},
 \qquad \mathcal H=\mathcal E_{t,R}\setminus\mathcal O ,
 \quad
 w_O=\mathbf1_{\mathcal O}f_O^4/V(t),\quad
 w_H=\mathbf1_{\mathcal H}(f_O+f_H)^4/V(t).
\]
两权均不超过 \(C\Pi_t\)，由 (2)
\[
 \boxed{\quad
 \mathcal I\!\left(|(\Pi_t-w_O-w_H)Y_{\mathcal F}|\right)
        \le \mathcal B_{\mathcal F}(|\Pi_t-w_O-w_H|)
        \le \kappa^{\tau-o(1)} B .\quad}                           \tag{4}
\]
在 \(\mathcal H\) 必须保留
\(f_O^4+4f_O^3f_H+6f_O^2f_H^2+4f_Of_H^3+f_H^4\)。
故第二项是有显著内侧振幅参与的接收。两种振幅可能互相抵消，不能由 \(w_H\) 反推 \(f_H^4\) 的单独净功。两类也都没有重算分母。

## 4. 反复正功的必要条件

固定一个原接收选择 \(a_\xi\)。如果 \(P_{\mathcal F}(a)\ge c B\)，则由 (4)，至少一类的原符号配对达到 \(c B/3\)。[轴向配对证明](phase.md)给出这类必须同时通过的两个检验。

1. 把实际选择和覆盖计入接收权后，轴向频率 \( \kappa^\sigma\le R|\zeta|\le\kappa^{-\sigma}\) 内必须保留足够的平方积分。固定该选择后，去掉两端频带引起的有符号积分变化量至多为 \(\kappa^{\sigma-o(1)}B\)。
2. 对每段源的轴向超水平区间，向小 \(z'\) 一端返回的响应减去大 \(z'\) 一端的响应，必须有足够的正差。先按同一出生和水平合并所有将来的接收，再计算这个差。其加权正差平方至少为 \(c'B\)。

若沿途四次量均不超过 \(\Lambda V(t)\)，这些必要条件全部落在 \(w_O\)。一般情况下，\(\mathcal H\) 还要求一次高四次量的升降和一段真实向内速度，见[连续访问 §3–4](excursions.md)。上述必要条件没有给出相容性或不相容性结论。

对[上稿 §6](../critical-swirl-transport-20261225/proof.md) 的重复配对，在原余项中把临界部分的 \(\Pi_t Y_{\mathcal F}\) 换成 \((w_O+w_H)Y_{\mathcal F}\)，非临界部分原样保留。按该节的面积和加权计数论证，失去一半点集上一半下界的坏对每对耗去至少 \(c'\kappa m_P\) 的绝对误差。(4) 使其总权为 \(o(B/\kappa)=o(Z)\)。因此仍余同阶反复为正的**总和**。这里只使用点态可比较的 (4)。轴向频带截断必须在固定选择后使用，不能据此在每个回访点重选正部。也未证明反复正功中必有固定份额来自 (1)。
