# 短区间的抵消、长区间的数量及源环量的上下界

记号见[主稿 (1)–(2)](proof.md)。沿[传播稿 (T3)–(T6)](transport.md) 使用 \(\widetilde A_R,F,G\)。写 \(\Delta\widetilde A\) 表示在相同 \(v,r',\lambda\) 和两端点下，把每个 \(A_R\) 换成 \(\widetilde A_R\) 的差。各端点仍只合并 \(\lambda_R<\lambda\) 的档。下文的端点求和始终在同一水平内完成。

## 1. 两个通用估计

若端点差的绝对值受 \(J(z_-)+J(z_+)\) 控制，\(J\ge0\) 允许依 \(v,r'\)，则由[上稿一维换元 (15)–(16)](../exterior-pairing-20261225/phase.md)
\[
 \int\sum\frac{(J(z_-)+J(z_+))^2}{H}d\vartheta
       \le \int\sum\left(\frac{J(z_-)^2}{h_-}+\frac{J(z_+)^2}{h_+}\right)d\vartheta
       \le \int J^2 d\mu\,dv .                                   \tag{E1}
\]
若只用左端，可只保留左项。故由 (T4)–(T5)，在任意端点对的可测子集上，\(\Delta A,\Delta\widetilde A,\Delta A^b\) 两两之差的加权平方积分为 \(o(B)\)，其中权是 \(1/H\)。再乘一次 \(\sqrt{G_z^W}\) 作 Cauchy–Schwarz，差的绝对值积分为 \(o(B)\)。正部亦然。比较时集合可以依原响应选定。

在 \(r'M(v)\ge\kappa\) 上有
\[
      \int_a^T\!\int_{r'M(v)\ge\kappa}\frac{W^2}{r'^2}d\mu\,dv
                                           \le C\mathcal L^2 B . \tag{E2}
\]
确实，固定 \(v\)，令 \(b_v=1/(\kappa M(v))\)。在 \(r'\ge b_v\) 上由 \(\|W(v)\|_2=1\) 得至多 \(b_v^{-2}\)。在 \([\kappa/M(v),b_v]\) 中将 \(W(r',z')\) 连到 \(s\in[b_v,2b_v]\)，对中间的径向积分用带权 Cauchy–Schwarz，得
\[
 |W(r',z')|^2\le2|W(s,z')|^2+
        2\log(2b_v/r')\int_{r'}^{2b_v}|\partial_rW|^2r\,dr .
\]
以 \(s\,ds\) 作概率平均，再用 \(dr'/r'\) 和 \(dz'\) 积分，上界为 \(C\mathcal L b_v^{-2}+C\mathcal L^2\|\partial_rW(v)\|_2^2\)。最后 \(\int b_v^{-2}dv\le\kappa^2 Z\le\kappa B\)。这是截断后的径向估计，仅在端点环量已能保证 \(r'M(v)\ge\kappa\) 时使用。

## 2. 过短的源区间

设 \(\ell=\kappa^\theta r'\)。对 \(d<\ell\)，因两端使用同样的水平门，沿轴用微积分
\[
 |\Delta\widetilde A|^2
       \le \ell\int_{z_-}^{z_-+\ell}G(v,r',s)^2ds .
\]
固定 \(v,r'\) 时由 (T6) 各返回函数在几乎所有这样的直线上有一维 Sobolev 连续代表。若用路径公式的代表，(E1) 保证改动零测集不会影响端点积分。用 (E1) 的单端形式，交换 \(z'\) 与 \(s\) 积分，
\[
   \int\sum_{d<\ell}\frac{|\Delta\widetilde A|^2}{H}d\vartheta
     \le \int\ell^2G^2d\mu\,dv\le\kappa^{2\theta-o(1)}B .           \tag{E3}
\]
两端单独响应可以很大。用端点差才能得到 \(\ell^2\) 的收益。

## 3. 环量过低

只看 \(d\ge\ell\) 的端点对。写
\[
 \lambda_{\rm lo}=\kappa^{3/2+2\theta}/(r'^2\sqrt{V(v)}) .
\]
若 \(\gamma<\kappa^{3/4+\theta}\)，则 \(\lambda<\lambda_{\rm lo}\)。对每个区间，在左右两端各向内取长度 \(\ell/2\) 的小段 \(I_\pm\)。由微积分
\[
       |\widetilde A^\lambda(z_\pm)|
       \le \frac2\ell\int_{I_\pm} F\,dz'
                    +\left(\ell\int_{I_\pm} G^2\,dz'\right)^{1/2}.
\]
后项向相应端点一侧延长到长度 \(\ell\)，同 (E3) 给加权平方上界 \(C\kappa^{2\theta-o(1)}B\)，故对正功至多 \(\kappa^{\theta-o(1)}B\)。前项在固定水平的各小段内不重叠。先按水平内区间合计，再对水平积分，给出上界
\[
  2\int \frac{\lambda_{\rm lo}}{\ell}F\,d\mu\,dv
     =2\kappa^{3/2+\theta}\int\frac{F}{r'^3\sqrt{V(v)}}d\mu\,dv
     \le\kappa^{\theta-o(1)} B .                                 \tag{E4}
\]
用了 (T6) 第三行。此处估计的是低环量端点对的贡献，未对任意微小振幅处的点态 \(\partial_z W\) 作小量假设。

## 4. 环量过高与正差过弱

当 \(\gamma>\kappa^{3/4-\theta}\) 时，(T6) 第二行和端点 \(W=\lambda\) 给
\[
          F(z_\pm)\le\kappa^{2\theta-o(1)}\lambda/r' .
\]
同时 \(r'M(v)\ge\gamma>\kappa\)。因此 (E1)–(E2) 给这一部分
\[
          \int\sum\frac{|\Delta\widetilde A|^2}{H}d\vartheta
                         \le\kappa^{4\theta-o(1)}B .              \tag{E5}
\]
在剩余环量范围，因 \(3/4+\theta<1\)，仍有 \(r'M(v)\ge\kappa\)。若 \((\Delta A)_+\le\kappa^\theta\lambda/r'\)，直接对真实差用 (E1)–(E2) 的单端形式，正差平方积分至多 \(C\kappa^{2\theta}\mathcal L^2 B\)。这给出[主稿 (2)](proof.md) 的第三行。

## 5. 过长的源区间

现在只看满足环量下界、\(d\ge D_*=\kappa^{-\theta}r'\) 的区间。固定 \(v,r'\)，将轴分为长度 \(r'\) 的半开格 \(J_i\)。对每格记
\[
 b_i=\sup_{z'\in J_i} F(v,r',z'),\qquad
 S_i=\{\lambda>0:\text{该水平有符合条件的区间左端落在 }J_i\}.
\]
在固定水平，两个长度至少 \(D_*\) 的不交开区间的左端间距至少为 \(D_*\)，故每格至多一项。同一论证也适用于右端。端点集合可在 \(\partial_z W\ne0\) 的单调分支上作逆函数枚举，临界水平忽略。

一维微积分及 \(|\partial_z F|\le G\) 给
\[
  \sum_i b_i^2\le\frac C{r'}\int_{\mathbb R}(F^2+r'^2G^2)dz'.
\]
对任意水平集合 \(S_i\) 有 \(|S_i|^2\le\int_{S_i}2\lambda\,d\lambda\)，将给定长度的集合移到零旁边使右边最小。固定水平的区间总长至多 \(|\{W>\lambda\}|\)，故
\[
 \sum_i |S_i|^2\le\frac1{D_*}\int_0^\infty 2\lambda|\{W>\lambda\}|d\lambda
                  =\frac1{D_*}\int_{\mathbb R}W^2dz'.
\]
于是左端的绝对贡献在水平积分后至多为
\[
 \sum_i b_i |S_i|
 \le C\kappa^{\theta/2}
       \left(\int(F^2+r'^2G^2)dz'\right)^{1/2}
       \left(\int W^2/r'^2\,dz'\right)^{1/2}.
\]
再对 \(r'M(v)\ge\kappa\) 以 \(r'dr'\,dv\) 作 Cauchy–Schwarz，结合 (E2) 和 (T6)，两端总贡献至多
\[
                       \kappa^{\theta/2-o(1)}B .                 \tag{E6}
\]
这里允许同一物理点参与多个不同的水平，使用了全部水平的面积公式。没有把长区间两端的距离作为梯度能量的可用长度重复支付。

## 6. 合计与误差范围

依次排除过短、环量过低、环量过高、过长及正差过弱的端点对。在前四类中用 (E1) 将 \(\widetilde A\) 换回 \(A\)，最后一类直接用 \(A\)。每项均对任意更小的同类集合一致成立。由 (T4) 和 (E3)–(E6) 得
\[
   \int\sum_{\mathcal C_\theta^c}(\Delta A)_+\,d\vartheta
     \le \left(C/\mathcal L+\kappa^{\theta/2-o(1)}\right)B .
\]
这个上界已经包括原四项筛选的影响。没有将其中的对数误差改写成幂次收益。对每个固定 \(\theta\) 沿原报告渐近成立，不要求同一有限前缀通过任意小的 \(\theta\)。
