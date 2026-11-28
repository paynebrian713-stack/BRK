# AH25 附属定理：真实二次查询的自伴 bonding 距离

日期：2026-11-28（Asia/Shanghai）。初始基准：`acbc7ce47a4dd3316bbc9044c31ec4fe400de9d0`；整合时对齐 `295b1f930461e482083ba433b2d710d022911f0d`，保留并发径向交接。本篇继续 [AH25 work 接口及量词修订](ah25-pair-work-binding-20261128.md)，保留既定 native catalogue 和 Ξ／Hall 主消费者。它把已经固定的二次查询误差度量写准确，不声称首次奇异 Hall margin 已付。

来源为用户提供的 AH25 原文，26434字节、1940行，SHA-256 `93928bdedb11ab855d6985e1692d8af7fe7a89ff78736ba6bbb72761b2b34982`；使用 §9–15 的 projective pair/native query 接口。本篇没有取得 AH131 最佳输运优化域的额外原文，不把该未付前件补成任意一种 selector。

## 1. 固定对象与不改变的目录

全篇使用实 Hilbert 空间 \(H=L^2_\sigma(\mathbb R^3;\mathbb R^3)\)，内积为普通 Lebesgue L² 内积，P 为其正交 Leray 投影。所有 query、同父 Oseen evolution 和 catalogue 均先在一条实际父历史上冻结。

设 η 为散度自由光滑测试，且其梯度有界，定义

\[
S_\eta=\tfrac12(\nabla\eta+\nabla\eta^{\mathsf T}),
\qquad
A_\eta k=-P(S_\eta k),\quad k\in H.
\tag{1}
\]

乘法和 P 的有界性给 \(\|A_\eta\|\le\|S_\eta\|_{L^\infty(\mathrm{op})}\)。对 h,k∈H，

\[
\langle h,A_\eta k\rangle=-\int h\cdot S_\eta k
=\langle A_\eta h,k\rangle.
\]

故 Aη 是有界自伴算子。分布分部积分给出实际二次查询

\[
\boxed{\langle P\nabla\!\cdot(v\otimes v),\eta\rangle
=-\int(v\otimes v):\nabla\eta
=\langle v,A_\eta v\rangle.}
\tag{2}
\]

即实际正二次 pair 只看见对称应变，不看见反对称部分。这没有将目录增加为全部自伴算子。

对 AH131 的固定 cutoff 测试 φ=GχZ，须先用 η=Pφ；前一篇已证明固定光滑紧支撑 φ 的梯度投影有界。其算子是 \(A_{P\phi}\)。Pφ 是否属于预定 native family 仍需另外证明，不因(1)–(2)自动成为合法 native label。

## 2. 同父回拉及时间积分仍是自伴形式

取 AH25 中已给定的有界 one-copy evolution U=U_v(t,r)。对固定终端查询 η，令

\[
B_{t,r}=U^*A_\eta U.
\tag{3}
\]

它自伴，并且

\[
\langle v(t),A_\eta v(t)\rangle
=\langle v(r),B_{t,r}v(r)\rangle,
\quad \|B_{t,r}\|\le\|U\|^2\|A_\eta\|.
\]

这是原 two-copy adjoint 在实际 quadratic pairs 上的精确算子表示，不是另一个 source-evolution 方程。

若时间积分的 work 在物理坐标上是
\(J=\int a(t)\langle Q_v(t),\phi_t\rangle dt\)，且 scalar pairings 可测、\(\int|a(t)|\|A_{P\phi_t}\|dt<\infty\)，则定义有界对称形式

\[
\langle h,B_Jk\rangle
=\int a(t)\langle U_v(t,r)h,A_{P\phi_t}U_v(t,r)k\rangle dt.
\tag{4}
\]

由实 Hilbert 的有界形式表示得到一个有界自伴 BJ，且

\[
J=\langle v(r),B_Jv(r)\rangle,
\quad \|B_J\|\le\int|a(t)|\|U_v(t,r)\|^2\|A_{P\phi_t}\|dt.
\]

这里通过 scalar forms 定义积分，不暗中要求 adjoint 族在算子范数中 Bochner 连续。父历史和 φ_t 必须共同冻结，不能据此跨不同父轨迹免费复用同一查询。物理 chart 与 self-similar owner 之间的 λ、时间 Jacobian 和尺度成本继续使用前一篇的准确换元，不省略它们。

## 3. 自伴算子的 quadratic norm 等式

**引理。** 对非零实 Hilbert 空间上的任意有界自伴 C，

\[
\boxed{\|C\|=\sup_{\|w\|=1}|\langle w,Cw\rangle|.}
\tag{5}
\]

**证明。** 记右侧为 m，显然 m≤∥C∥。令 q(w)=⟨w,Cw⟩。自伴性给实 polarization：

\[
4\langle x,Cy\rangle=q(x+y)-q(x-y).
\]

对单位 x,y，使用 \(|q(z)|\le m\|z\|^2\) 与平行四边形恒等式，得到

\[
|\langle x,Cy\rangle|
\le\tfrac m4(\|x+y\|^2+\|x-y\|^2)=m.
\]

对单位 x,y 取上确界，得 ∥C∥≤m，证毕。该证明不需假设最大特征向量存在。

## 4. 保留原目录的准确 bonding 距离

固定非空的预声明 native family \(\mathcal N_r\)，其每个测试均定义有界 Aη。对一个已经冻结的回拉算子 B，定义

\[
\mathfrak b_{\rm quad}(B,\mathcal N_r)
=\inf_{\eta\in\mathcal N_r}\|B-A_\eta\|.
\tag{6}
\]

对每个指定 η 及 \(E>0\)，(5)和齐次性给出准确等式

\[
\sup_{\|w\|^2\le E}|\langle w,(B-A_\eta)w\rangle|
=E\|B-A_\eta\|.
\]

因此

\[
\boxed{
\inf_{\eta\in\mathcal N_r}\sup_{\|w\|^2\le E}
|\langle w,(B-A_\eta)w\rangle|
=E\mathfrak b_{\rm quad}(B,\mathcal N_r).
}
\tag{7}
\]

**量词不能交换。** 这里同一个候选 η 必须对整个 probe ball 起作用；不是让 η 对每个 w 任意另选。若最近点未取得，则对任意 ε>0选 ε-optimal η，保证所有 ball 中的 w 的误差≤E(bquad+ε)；不能把 bquad 直接当成任意候选的误差上界。

若在同一 root chart 已确切绑定 \(E=E_0/\ell\)，E0为固定正数，则“该 uniform quadratic-probe 最坏误差为 o(1)”当且仅当 \(\mathfrak b_{\rm quad}=o(\ell)\)。物理父场的能量上界与 self-similar V 的能量上界不能不经 adapter 交换。

这个 ball 是冻结 Oseen 下的解析探针类，不是所有替代 probe 都生成另一条实际 NS 父轨迹。它提供统一充分接口，没有把原 NS 问题追加成一个更强的全 probe-ball 消费者。对单条实际 owner pair 的误差而言，bquad=o(ℓ)仍非已证明的必要条件。

## 5. 与 AH25 全 projective-dual 距离的关系

任一有界双线性形式 F 只通过
\(F_s(h,k)=\tfrac12(F(h,k)+F(k,h))\) 作用于 w⊗w。对称化不增加范数。于是当原回拉泛函 Θ、native forms 与 B、Aη 是上述准确对应时，

\[
\mathfrak b_{\rm quad}
\le\inf_{\eta\in\mathcal N_r}\|\Theta-\Xi_\eta\|_{(H\widehat\otimes_\pi H)^*}
=\mathfrak b_{\rm full}.
\tag{8}
\]

两者不必相等。有限维例子 F(h,k)=h1k2−h2k1、native family={0}给 bfull=1，但所有 F(w,w)=0，所以 bquad=0。它说明全 projective-dual 范数会计入对实际 quadratic pairs 不可见的反对称方向。这是泛函量词例子，不是满足 AH first-hit 条件的 NS 反例。

另一个有限维量词例子是 B=diag(0,1)、native={0}、所选 probe w=e1，其误差0，但 bquad=1。因此即使改用准确的 quadratic 距离，仍不能从某个 pair 的小误差反推出 uniform norm 小；此例同样不是 NS realization。

这里没有自动改写 native catalogue、选择新的消费者或删除研究历史。式(6)–(8)只是固定二次查询在原目录下的可观测误差刻画；将原预定 catalogue 扩大到全部有界自伴算子仍是未经授权的不同问题。

## 6. 已付的局部数学与尚未付的 PDE 输入

本篇已手工证明：实际 quadratic-source query 的对称应变算子表示；同父及时间积分回拉的自伴结构；精确 uniform quadratic-probe minimax 等式；与 full tensor-dual 距离的比较及两个量词边界例子。

尚未证明对实际 AH131 查询有 \(\mathfrak b_{\rm quad}=o(\ell)\)，也没有给出一族满足该误差的 native 测试。这个距离的定义本身不是误差估计、coercivity 或新的 first-paid PDE 输入。

最佳输运 d* 的优化域／度量仍待完整原文；\(\langle(Q-d^*\cdot\nabla V),\phi\rangle\) 中的线性输运 leg 和 address flux 没有被(2)变成纯二次 source token。先前已证明的 cutoff 容量估计也不支付时间 connection、统一 native catalogue closure 或 dual efficiency。

更未得到实际 source quotient、支付区域、Ξ 需求发散或有限子族 Hall margin。当前主目标仍按 STATUS 为 `XI-FIRST-SINGULAR-HALL-MARGIN-01`；本篇是实际查询接口的附属推进，不重复普通 packing。

来源及证据状态：手工解析／未 Lean 认证／未 core-bound；没有数值实验、新证书或生产账本写入。本轮 BRK state、contract、frontier 均刷新到 head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`，契约仍只覆盖周期光滑瞬时场，不能冒充本篇 whole-space history 验收。

下一项具体数学责任是：用完整实际 query、物理 chart 和固定 native catalogue，构造一个候选 η 并估计 \(\|B-A_\eta\|\)，或在同一实际类别内证明该统一估计失败。没有这一步，不将(7)的正确误差公式宣称为 bonding 已完成，也不把单记录 provenance 当成 Hall joint payment。
