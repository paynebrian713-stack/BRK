# 实际检验 native 候选：正时间回拉、紧性与高频误差下界

日期：2026-11-28（Asia/Shanghai）。初始基准：`48ad2bdce3cf7c3834b2283cb7349778edebbfc0`；集成基准：`4a726b8bc6bafd7883c6348eab5d96aff23e0cca`，保留并行径向 NS-136 与 Hall 加权对偶记录。本篇接续 [实际二次查询的自伴距离](native-quadratic-distance-20261128.md)，实际测试候选而非继续定义距离。保持 Ξ／Hall 主消费者与原 native catalogue，不结清 PDE 或 NS。

## 1. 范围与历史去重

AH25 原文 §16 要求先检查 pure-heat diagonal baseline。来源仍是用户提供的 AH25.md，SHA-256 `93928bdedb11ab855d6985e1692d8af7fe7a89ff78736ba6bbb72761b2b34982`。manifest 第802行还列出了 `P2Q14C12_A1AH26_TWO_COPY_DIAGONAL_BONDING_NO_GO_v0_1.md`；本轮没有取得 AH26 原件，不把以下结果宣传成未有前人的历史发现，也不重开该历史 no-go。

本篇在已经写准的 quadratic-probe 度量下，独立证明一个具体失败机制，并给出候选在受控 probe 类上的正估计。它与 AH101 的 full-L² endpoint operator-norm 障碍相容，但不以其聊天裁定作为证明前件。

以下 H 是实空间 \(L^2_\sigma(\mathbb R^3)\)，P 为正交 Leray 投影。对对称矩阵场 S，定义

\[
\mathcal A_S=-P M_S\big|_H,
\qquad M_Sw=S(x)w(x).
\]

若 \(S=S_\eta=\operatorname{Sym}\nabla\eta\)，则它是前文的 native source-query 算子 Aη。矩阵点态范数以下均取 Euclidean operator norm。

## 2. 严格散度自由高频探针：native 算子没有紧部分可消去

**引理1。** 若 S 对称、连续有界，则

\[
\boxed{\|\mathcal A_S\|_{\mathrm{ess}}=\|\mathcal A_S\|=\|S\|_{L^\infty(\mathrm{op})}.}
\tag{1}
\]

其中 essential norm 定义为到紧算子的 operator-norm 距离。

**证明。** P 的收缩性给右侧为算子范数上界。下面证明对每个紧 K 都有
\(\|\mathcal A_S-K\|\ge\|S\|_\infty\)。

固定点 x0 和单位极化 a，取单位频率方向 e⊥a，并取常向量 b 使 e×b=a。令非零 \(\varphi\in C_c^\infty\) 支持在 x0 的小邻域，定义真实向量场

\[
w_N=\nabla\times\left[N^{-1}b\,\varphi(x)\sin(Ne\cdot x)\right]
=a\varphi(x)\cos(Ne\cdot x)
+N^{-1}(\nabla\varphi\times b)\sin(Ne\cdot x).
\]

每个 wN 光滑紧支撑且严格散度为零。振荡积分消失给
\(\|w_N\|_2^2\to\tfrac12\|\varphi\|_2^2\)，归一化 \(z_N=w_N/\|w_N\|_2\) 后，\(z_N\rightharpoonup0\) 且

\[
\langle z_N,\mathcal A_Sz_N\rangle
\longrightarrow
-\frac{\int\varphi^2a^{\mathsf T}S(x)a\,dx}{\int\varphi^2dx}.
\]

紧性给 \(Kz_N\to0\)。选择 x0 与 a 使 \(|a^{\mathsf T}S(x_0)a|\) 任意接近 \(\|S\|_\infty\)，再缩小 φ 的支持，由连续性得到所需下界。所有探针属于实际 H，不使用不满足散度约束的平面波。证毕。

## 3. 正时间同父 Oseen 回拉为何紧

考虑 AH25 给定的 smooth preterminal 同父 Oseen evolution

\[
\partial_th+P[(v\cdot\nabla)h]=\Delta h,
\quad \|U_v(t,r)\|_{H\to H}\le1,
\]

在固定 \([r,t]\) 上 \(M=\sup_s\|v(s)\|_\infty<\infty\)，\(\tau=t-r>0\)。沿用该 evolution 的存在性前件；以下从光滑数据推导，再以密度延拓。

对 \(y(s)=\|\nabla h(s)\|_2^2\)，与 −Δh 配对给

\[
\tfrac12y'+\|\Delta h\|_2^2
\le M\sqrt y\,\|\Delta h\|_2
\le\tfrac12\|\Delta h\|_2^2+\tfrac12M^2y.
\]

故 \(y'\le M^2y\)。结合 L² 能量等式 \(\int_r^t y\le\tfrac12\|h(r)\|_2^2\)，对 \((s-r)y(s)\) 使用积分因子，得到

\[
\boxed{\|\nabla U_v(t,r)h\|_2^2
\le\frac{e^{M^2\tau}}{2\tau}\|h\|_2^2.}
\tag{2}
\]

这只给每个固定正时间区间的平滑；常数没有被宣称在 common diagonal 上统一。

若终端 \(S_\eta\) 连续且趋于0于空间无穷远，则 \(M_{S_\eta}U_v(t,r):H\to L^2\) 紧：截到固定球后，由(2)和局部 Rellich 紧性得到紧性；球外 operator norm 由 \(\sup_{|x|>R}|S_\eta|\|U\|\to0\) 控制。因此

\[
\boxed{B=U_v(t,r)^*A_\eta U_v(t,r)\text{ 是紧自伴算子。}}
\tag{3}
\]

Schwartz native η 满足此局域性。前文实际 cutoff 测试 η=Pφ、\(\phi\in C_c^\infty\)，也满足它：Fourier 中 \(i\xi P(\xi)\widehat\phi\in L^1\)，其逆变换连续且趋零。这里仍不把 Pφ 自动加入原 native catalogue。

## 4. 一个可核对的统一 bonding 下界

对任何 native ζ，其 \(S_\zeta\) 连续有界。由(1)和 B 紧，

\[
\|B-A_\zeta\|\ge\|A_\zeta\|_{\rm ess}=\|A_\zeta\|.
\]

三角不等式于是给

\[
\|B\|\le\|B-A_\zeta\|+\|A_\zeta\|
\le2\|B-A_\zeta\|.
\]

对原固定 catalogue 取下确界，得到

\[
\boxed{\mathfrak b_{\rm quad}(B,\mathcal N_r)\ge\tfrac12\|B\|.}
\tag{4}
\]

下界甚至对所有具有上述 regularity 的 ζ 成立；用较大的测试类验证下界不等于授权扩大 native catalogue。若原 catalogue 含0，还具有 \(\mathfrak b_{\rm quad}\le\|B\|\)，但下界不需要该条件。

若同一实际父轨迹在该终端查询上 \(|\langle v(t),A_\eta v(t)\rangle|\ge w_*>0\)，且根能量 \(\|v(r)\|_2^2\le E\)、\(E>0\)，则

\[
\|B\|\ge w_*/E,
\qquad
\boxed{E\mathfrak b_{\rm quad}\ge w_*/2.}
\tag{5}
\]

因此，localized sharp query 的**整个根能量 probe ball 上的统一 native 逼近**不能趋于零。若实际 chart 已将 E 写成 \(E_0/\ell\)，(5)排除该 uniform contract 下 \(b_{\rm quad}=o(\ell)\)。

这不排除只在单条实际 pair 或较小的紧 source-image bundle 上 bonding。高频探针是固定 Oseen 算子的线性初始数据，不是宣称它们分别产生满足全部 AH 条件的 first-singular NS 父轨迹。也没有从(5)推出 Hall margin、source tax 或 NS 不可能。

## 5. 实际候选 ητ=e^{τΔ}η 的结果

现在真的取一个候选，而不只定义距离。令 η 为固定 Schwartz 散度自由查询，\(K_\eta=\|S_\eta\|_\infty>0\)，\(L_\eta=\|\Delta S_\eta\|_\infty\)，并在纯热基线取

\[
B_\tau=e^{\tau\Delta}A_\eta e^{\tau\Delta},\qquad
\eta_\tau=e^{\tau\Delta}\eta.
\]

ητ 仍为 Schwartz 且散度自由；它是否属于原预声明 catalogue 还须另核。即便允许它作为候选，(1)及 Bτ 紧仍给

\[
\boxed{\|B_\tau-A_{\eta_\tau}\|
\ge\|S_{\eta_\tau}\|_\infty
\ge K_\eta-\tau L_\eta.}
\tag{6}
\]

第二步由 \(S_{\eta_\tau}-S_\eta=\int_0^\tau e^{s\Delta}\Delta S_\eta ds\) 及 heat 的 L∞ 收缩得到。该候选在 τ↓0 时的 uniform operator-norm error 不趋零。

但它对真实 H¹ probes 有明确正估计。对 \(w\in H\cap H^1\)，Plancherel 与 \(1-e^{-s}\le\sqrt{s}\) 给
\(\|(e^{\tau\Delta}-I)w\|_2\le\sqrt\tau\|\nabla w\|_2\)。所以

\[
\boxed{
|\langle w,(B_\tau-A_{\eta_\tau})w\rangle|
\le2K_\eta\sqrt\tau\|w\|_2\|\nabla w\|_2
+\tau L_\eta\|w\|_2^2.
}
\tag{7}
\]

证明只需在 \(\langle e^{\tau\Delta}w,A_\eta e^{\tau\Delta}w\rangle\) 中加减 \(\langle w,A_\eta w\rangle\)，再估计查询变化。若一族 probes 已满足 \(\|w\|_2^2\le E\)、\(\|\nabla w\|_2^2\le G\)，统一误差至多

\[
2K_\eta\sqrt{\tau EG}+\tau L_\eta E.
\tag{8}
\]

因此 fixed smooth probe 可有小误差，而整个能量球没有小误差；二者不矛盾。给出实际同父记录的相应 G、频谱紧性或 source-image compactness，是一个尚未支付的 PDE 输入。有限时间耗散积分不能不经证明就变成指定 root 时刻的统一 H¹ 上界。

纯热基线也可视为零 NS 父场的 one-sided Oseen，但其实际 parent pair 为0，不满足 sharp collision。故(6)不能伪装成 first-singular NS 反例；有实际 sharp query 时，适用的是有明确前件的(5)。

## 6. 本轮结论与停止边界

本轮完成了一次具体候选检验：heat-smoothed native test 在 unrestricted uniform quadratic norm 中失败；同时证明 bounded smooth-parent Oseen 的局域查询回拉紧性及(4)–(5)的下界，并给出 H¹ 受控类上的候选上界(7)–(8)。不能再仅靠“更好地选择一个 native 测试”期待解决整个能量球的统一逼近。

新结论属于手工解析／未 Lean／未 core binding；无数值实验、新证书或数学债务结清。它只停止本篇明确的强 uniform norm contract，不停止 actual-pair／restricted-bundle 路线，不改变消费者，不将既有 AH26/AH101 scoped no-go 升级为 NS no-go。

仍缺：本篇回拉与 AH131 最佳输运残差、原测试目录的完整绑定；真实 source-image 上可用的统一频谱/梯度输入；跨记录需求发散及 Hall 联合容量。集成时主线已取得 [AH25／AH131–133 到 Hall 的加权对偶](ah25-ah133-hall-dual-adapter-20261128.md)，其 common base、record map、demand binding 与 joint nonduplication 仍开放。本篇下界不替代这些输入；当前执行主任务以 STATUS 的 XI-FIRST-SINGULAR-HALL-DUAL-01 为准，隶属既有 Hall-margin 主目标。

接续的具体责任是验证原 first-singular 记录是否真的提供(8)要求的、量纲与 chart 一致的 source-image 控制，或用另一个有独立物理前件的估计替代它。没有该输入，不继续优化 unrestricted native operator-norm approximation，也不把抽象紧性或 source provenance 当成 Hall cuts。

本轮 BRK state／contract／frontier head 均为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；生产契约只覆盖周期光滑瞬时场，未被本篇全空间历史论证修改或扩展。
