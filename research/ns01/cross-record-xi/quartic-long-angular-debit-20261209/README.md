# 共享长区间的四次角向耗散与新旧源合计

2026-12-09（Asia/Shanghai），NS-01。推导基准 main 256ce0f82a2d0cb3b07f98e6cf0fb859503b40d1，整合基准 93c1ba8f630cf841d47871fbc41e0d400d611a5b。固定 [#393](../quartic-shared-birth-axial-components-20261209/README.md) 的同一严格轴对称、无力、黏性一的强父解、原截点 \(a\)、候选有限终点 \(T_*\)、同一四次旋流接收和共享长轴向区间。用实际全段漂移和未重置的源历史。原延拓条件为 [Shahmurov 定理 1.1](https://arxiv.org/html/2610.24142v1)。

记 \(f=u^\theta\)、\(F=f/r\)、\(U=b^r/r\)、\(V(s)=V_4(s)\)、\(d\mu=r\,dr\,dz\)、\(h_s=T_*-s\)、\(\ell_s=\sqrt{h_s}\)。\(p_v(s)\) 为 [#389 (21)](../quartic-high-amplitude-birth-20261209/README.md#5-真正的接收伴随与仍未支付的有符号平方) 的真实五维伴随。保留 #393 的 \(m(s)=(s+T_*)/2\)、共同出生区域 \(E(s,r)\)、短／长区间投影 \(P_S,P_L\) 和已经筛出的近期时间子集。\(T<T_*\) 为报告前缀，下文的时空内积在 \([a,T]\times d\mu\) 上。回读并发 [#393 用途预览](../../../brk/ns393-preview-trial-20261209/README.md) 的四个结果。未付交叉仍在原净额里；本轮对分账部分提供另行证明的有符号配对及实际角向上界。

## 1. 在同一共享长区间上转移轴向导数

设 \(I\) 是 #393 的一个共同长区间，\(N(s)=n(m(s))\)。其两端均满足 \(f^2=r^2K_{N(s)}^2\)。对一个接收 \(v\)，定义旧源与高系数近期源使用的连续余量
\[
 a_{s,v}(r,z)=
 \begin{cases}
 (f(s,r,z)^2-r^2K_{n(v)}^2)_+, & v\ge m(s),\\
 f(s,r,z)^2-r^2K_{N(s)}^2,&s<v<m(s)\ \text{且为原高系数近期接收}.
 \end{cases}
\tag{1}
\]
只在 \(I\) 上使用，其他接收不参与。本轮的 \(K_n\) 一律沿用 #389。旧源的阈值不低于端点阈值，故两种余量都在 \(I\) 的端点为零。在旧源分支，
\(\partial_z a_{s,v}=2f f_z\mathbf1_{\{|F|>K_{n(v)}\}}\)；在高系数近期分支，
\(\partial_z a_{s,v}=2f f_z\)，因为 #393 的联合标记在该共享区间上恒为一。两种导数都按实际弱导数理解。

记 \(\mathcal M_*(s,v,r)\) 为旧源所用的原 \(\mathcal M(s,v,r)\)，或高系数近期分支的 \(1\)，其他接收为 \(0\)。取任意 \(s,v,r\) 的分账系数 \(0\le q(s,v,r)\le1\)。令 \(Y_q^\angle\) 表示在 \(P_L\) 上选中的原旧源与高系数近期读数，逐对乘 \(q\)。这份是原净额中的实际部分。其余源、此前用轴向预算支付的近期源和短区间都依原式留在完整合计内。

定义原角向耗散向量
\[
 W(s,r,z)=\frac{f(s,r,z)^2}{r\sqrt{V(s)}},\qquad
 \|W\|^2=\mathcal D_\theta(T)=\int_a^T J(s)\,ds,\qquad
 J(v)=\int r^{-2}d\pi_4(v).
\]
在长共同区间的并集 \(E_L\) 上定义
\[
 C_q(s,r,z)=r\sqrt{V(s)}\,\mathbf1_{E_L}(s,r,z)
       \int_s^T q\,\mathcal M_*(s,v,r)
                    \frac{a_{s,v}(r,z)}{f(s,r,z)^2}\,
                       \partial_z p_v(s,r,z)\,dv .
\tag{2}
\]
\(E_L\) 外取零，实际积分只用 (1) 的两个分支。比值在实际区间内介于零和一。固定 \(s,v,r\) 先在各 \(I\) 分部积分，端点项为零。\(q\mathcal M_*\) 不依赖 \(z\)，\(P_L\) 所减去的均值与原 \(f f_z\) 正交。由此得到精确配对
\[
 \boxed{\qquad -2\langle X,Y_q^\angle\rangle=\langle W,C_q\rangle .\qquad}
\tag{3}
\]
这里同一个接收导数同时读旧源和高系数近期源，角向耗散仍是一份。先在正规前缀截断时间和空间，并对有限个区间积分。第 2 节的绝对范数上界给分账系数下的支配，可还原全区间与 \(v\downarrow s\) 端点。对任意固定正规前缀的未折扣 \(q=1\)，可用 #389 (26) 所述五维 \(H^1\) 界还原分部积分，因为 \(\|r\partial_z p_v(s)\|_{2,\mu}=\|\partial_z p_v(s)\|_{2,5}\)。特别地，(1) 是连续超额幅度，求导并未加入幅度界面源。

## 2. 跨全部源龄用一份角向耗散支付

设 \(d=v-s\) 与 \(\lambda=\tau(v)-\tau(s)\)，\(\tau(t)=\log((T_*-a)/(T_*-t))\)。由 [#393 (3)](../quartic-shared-birth-axial-components-20261209/README.md#2-真实伴随在共同区间上的轴向变化) 和 [#388 (1)](../quartic-recent-axial-absorption-20261209/README.md#2-终端势的轴向估计和反向扩散) 的 \(\sqrt{Z(v)}\,\chi_{\beta}(v)\le\sqrt{J(v)}\)，真实伴随满足
\[
 \|\partial_z p_v(s)\|_{2,\mu}
    \le C d^{-5/4}e^{2B_+(s,v)} B_z(s,v)\sqrt{J(v)} .
\tag{4}
\]
\(B_+\) 为原实际外伸上界的时间积分，\(B_z\) 是原后半段实际剪切系数。式 (4) 是同父的全源龄估计。近期的半窗限制在先前只用于时间 Schur，并未加入这一逐对梯度式。

定义无量纲系数
\[
 \gamma(s,v,r)=
  \frac{r}{\sqrt d}\sqrt{\ell_s V(s)}\,e^{2B_+(s,v)}B_z(s,v).
\]
对任意 \(\varepsilon>0\) 与 \(0\le\sigma<1/2\)，在 (2) 取
\[
 q_{\varepsilon,\sigma}(s,v,r)
    =\min\!\left(1,\frac{\varepsilon e^{\sigma\lambda}}
                         {\gamma(s,v,r)}\right).
\tag{5}
\]
它给长区间的两类原读数按实际大小分账。\(\gamma\le\varepsilon e^{\sigma\lambda}\) 的整份读数进入角向支付，其余读数按 (5) 保留对应比例。它使用固定父史、固定候选终点及 #393 的原长区间门，适用范围为事后延拓判据。

另将 \(A(s,v)=\sqrt{\ell_sV(s)}e^{2B_+(s,v)}B_z(s,v)\) 单独读出。实际剩余径向门 \(r<R_{n(v)}\) 给
\[
 \gamma(s,v,r)\le C A(s,v)\,
       \frac{e^{\tau(s)/8}c_{n(v)}e^{-3\lambda/8}}
            {\sqrt{1-e^{-\lambda}}}.
\]
用的是 \(R_{n(v)}\le C L^{1/4}h_v^{3/8}c_{n(v)}\) 与 \(d=h_s(1-e^{-\lambda})\)。因此尚有角向余量的超长滞后必须使 \(A(s,v)\) 超过
\(c\varepsilon\,e^{-\tau(s)/8}e^{(\sigma+3/8)\lambda}
\sqrt{1-e^{-\lambda}}/c_{n(v)}\)。这一条件绑定真实幅度与剪切，尤其可检验它们能否抵消远端半径缩小。

用 (4)、\(q_{\varepsilon,\sigma}\gamma\le\varepsilon e^{\sigma\lambda}\) 和 Minkowski，在出生切片上有
\[
 \|C_q(s)\|_{2,\mu}
 \le C\varepsilon\int_s^T
   h_s^{-1/4}(v-s)^{-3/4}e^{\sigma(\tau(v)-\tau(s))}
                          \sqrt{J(v)}\,dv .
\tag{6}
\]
此处径向长度 \(r\) 来自原角向耗散的归一化，并非轴向短区间估计。该界也适用于以绝对值放入时间积分的版本。

采用 \(w(s)=h_s^{-1/2}\) 的加权 Schur。对固定 \(s\) 以 \(u=(v-s)/h_s\) 换元，对固定 \(v\) 以 \(h_s=h_v/(1-u)\) 换元。统一行列常数是
\[
 B_\sigma=\int_0^1 u^{-3/4}(1-u)^{-1/2-\sigma}\,du<\infty.
\]
等价地，\(\sqrt{h_s}\) 把时间 \(L^2(ds)\) 归一化为对数时间 \(L^2(d\tau)\)，核变为
\[
 k_\sigma(\lambda)=e^{-(1/2-\sigma)\lambda}(1-e^{-\lambda})^{-3/4},
 \qquad \lambda>0 .
\tag{7}
\]
由此得到所有正规前缀上的原角向支付，
\[
 \boxed{
  \|C_q\|\le C B_\sigma\varepsilon \sqrt{\mathcal D_\theta(T)},\qquad
  |\langle W,C_q\rangle|
       \le C B_\sigma\varepsilon\,\mathcal D_\theta(T).
 }
\tag{8}
\]
两边使用同一真实角向耗散。固定较大的对数源龄门 \(\lambda\ge\Lambda\ge\log 2\)，(7) 的尾部常数还按
\(C(1/2-\sigma)^{-1}e^{-(1/2-\sigma)\Lambda}\) 衰减。对这个时间上界，\(\sigma=1/2\) 是临界值。取对数时间输入 \(\mathbf1_{[0,R]}\)，核至少为一，输出在 \([0,R]\) 至少为 \(R-\tau\)，故算子范数增长至少为 \(R/\sqrt3\)。该边界是时间包络的精确诊断，作用范围限于此算子。

同一证明允许将 (5) 的 \(e^{\sigma\lambda}\) 换成非负时间权 \(b(\lambda)\)。这个全前缀时间算子的一致有限性，恰要求
\[
 M_b=\int_0^\infty e^{-\lambda/2}
                (1-e^{-\lambda})^{-3/4}b(\lambda)\,d\lambda<\infty .
\]
上界由时间卷积给出。下界取 \(\mathbf1_{[0,R]}\)，在 \([0,R-A]\) 上输出至少为核在 \([0,A]\) 内的质量，先令 \(R\to\infty\)，再令 \(A\to\infty\)，因此全前缀算子范数恰为 \(M_b\)。特别地，临界指数 \(1/2\) 可配 \(b(\lambda)=e^{\lambda/2}(1+\lambda)^{-p}\)，恰在 \(p>1\) 时可统一支付。纯指数版本 \(B_\sigma=(1/2-\sigma)^{-1}+O(1)\)（\(\sigma\uparrow1/2\)），因为抽去指数尾后其余核可积。这个精确阈值作用于所用的正时间包络。

## 3. 完整净额、角向负相位和剩余交叉

沿用 #393 在整个共同区域去掉旧源均值后的实际合计 \(Y\)。令 \(R=Y-Y_q^\angle\)，则由 (3)
\[
 \begin{split}
 N_{\rm joint}(T)
 &=\|R\|^2-\|X+R\|^2-\mathcal D_r(T)
                  +\langle W,C_q\rangle-\|W\|^2\\
 &=\|R\|^2-\|X+R\|^2-\mathcal D_r(T)
                  +\tfrac14\|C_q\|^2-\|W-C_q/2\|^2 .
 \end{split}
\tag{9}
\]
\(\mathcal D_r\) 是原 \(3\int f^2 f_r^2\,d\mu/V\) 的累计。\(\|Y\|^2\) 和 \(-\|X+Y\|^2\) 中与已分账部分共有的 \(2\langle R,Y_q^\angle\rangle\) 正好相消，该部分的实际净功由 (3) 归入角向平方。\(R\) 的平方及负相位仍含原全部未付交叉，包括残余旧源和高系数近期源。证明没有将它们各记一份耗散。对一段共同长区间，剩余两类源的交叉要求两侧都留下非零读数。对每一侧，这至少要求存在对应实际接收满足 \(\gamma>\varepsilon e^{\sigma\lambda}\)。判断最后的相位仍需实际伴随。

由 (8)，记 \(\delta_\theta=C B_\sigma\varepsilon\)，有
\[
 N_{\rm joint}(T)
 \le \|R\|^2-\|X+R\|^2-\mathcal D_r(T)
                    -(1-\delta_\theta)\mathcal D_\theta(T).
\tag{10}
\]
可把 \(\delta_\theta\) 选到任意预设的正小比例。原轴向负相位保留在第一行两平方内。若再使用先前的轴向吸收上界，应从 \(R\) 中单独展开已付小项，全部费用保持一份。由 #389 统一有界差和原延拓定理，(10) 右侧的全前缀对数增长严格低于 \(1/8\) 足以续解。若不能续解，它在某个同父前缀序列上至少达到 \(\tau(T_i)/8-C\)。这是有符号上界的验收条件，当前缺少剩余实际净相位的严格估计。

## 4. 实质进展与证据范围

跨全部源龄证明了长共同区间的一份角向支付，且给出远接收的指数时间尾部。相比 #393 的短区间轴向估计，(5) 可在长区间上结算实际薄径向或足够长源龄的读数。分账后的同一净额保留了轴向与角向两种负相位。原能量条件仍允许 \(\ell_s V(s)\) 保持临界量级，且当前不能统一控制后半程实际剪切与所有 \(\gamma\)。全前缀 \(1/8\) 缺口、Ξ 原 \(P_c/256+C\)、续解桥与同族 Hall 开放。下一项在 (9)–(10) 中比较尚未结清的真实联合相位，尤其是近期 \(v-s\) 很短及残余长区间的径向位置；成功标准仍是原全前缀斜率。

有限复算涵盖 17,576 组连续幅度帽的精确分部积分、65,000 组一次角向耗散的代数身份和上界、4,005 组时间尺度替换。连续部分待独立复核。BRK 的状态、契约与前沿已同头回读，恢复快照仍是历史瞬时场范围。

## 5. BRK 标量分账验收

冻结 (9)–(10) 中的标量步骤，以 \(a=\|W\|^2\)、\(b=\|C_q\|^2\)、\(p=\langle W,C_q\rangle\) 和 \(r\) 代表保留部分的有符号净额。由 \(a,b,\delta\ge0\)、\(p^2\le ab\)、\(b\le\delta^2a\) 得到角向负平方的非负代数值 \(a-p+b/4\)、精确分账身份及 \(r+p-a\le r-(1-\delta)a\)。

- 研究头和工作区为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`、`ws_48904b12b58a4eef8f1129f2b7c3df28`。
- 修订、正式任务和尝试为 `31bc00d6fb0310f48d433fb075207c49dcd8f2870a277eb95b1766c3156115d4`、`lean_442115f53dfb48eda001ece3b10ff925`、`attempt_778a68768bff4fa594cbf2cc2e43fde4`。
- 回读状态为 `verified-lemma`、`current=true`。五个独立验收阶段均通过，实际公理 `Classical.choice、Quot.sound、propext`。有效正式尝试测得 33.09375 秒用户态 CPU。
- 已回读生成源码并复算 SHA-256 `22e2a7d27b6d242a64bae4de52db043bba722d2d3a2fffd0e3b066d60692fe48`。审计工件 SHA-256 `eab7be0327c2c18a2c568674753385810cbbb9c878c28f461cb05742cb81d4f0`，验收标识 `5fa83bb701243a31a815abb40effca178bc4115bef864c5d4b2570817f45af6a`。

初次完整内积空间目标的准备超过单次运行时限。改为标量目标，修正到实际安装的 Real 导入路径，并依据编译日志修正加法引理的实参次序后完成独立验收。当前证书覆盖上述标量前件下的分账，真实导数转移、时间 Schur 估计及 NS 对象绑定仍属连续推导。既有根义务保持开放。
