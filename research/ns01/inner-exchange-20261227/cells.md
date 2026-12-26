# 当入口四次量乘半径很大时，多少轴向位置必须同时有效

2026-12-27 · NS-01 · [判断](README.md) · [原权重 (34)–(37)](coverage.md)

## 1. 固定份额要在同一时刻出现多少次

考虑 \(a_J\le A_0,\ \alpha\le L,\ \beta\le L_1,\ C_0\ge\gamma\lambda\) 的分量合计占至少 \(\delta X\) 的报告序列，常数均固定。按[上轮选择 (8)](../axial-flux-20261226/selection.md) 保留合计至少 \(\delta X/2\) 的分量，有 \(q_J\le Q_0,\ c\le m_J\le C\)，且 \(|I|\le Q_0\ell\)。由 (37)，对每个固定上限，\(\lambda d\) 不超过它的权重为 \(o(X)\)。以下是在保留分量上直接给出的下界。

按轴向将全空间分为不交条带 \(B_i=\{|z-z_i|<d/2\}\)，其中 \(z_i=id,\ i\in\mathbb Z\)，端点任意分配。置
\[
 \begin{split}
  w_i(z)&=(1+|z-z_i|/d)^{-3/2},\\
  H_i(t)&=d\int w_i\big[\eta^4(|\nabla B|^2+\omega^2+f^4)
         +\eta^2(b_z^2+v_r^2+v^2/r^2)\big]d\mu,\\
  G(t,r,z)&=-d^2 U_{<\sigma}(t,r,z).
 \end{split}
\]
\(B\) 为子午速度。这里把几个平方量写在一起用于约束，不把它们相加计作独立消耗。

**候选推论。** 存在仅依原参数和父解的 \(0<c<1<C\)。每个这样的分量都有测度至少 \(c\ell\) 的一批时刻 \(t\in I\)，满足 \(t-s\ge c\ell,\ V(t)\le C\lambda\)。在每个这样的时刻，**同时**有至少 \(c\lambda d\) 个不同条带满足
\[
 \begin{split}
  &\int_{D\cap B_i\cap\{r<Cd,\ c\le G(t)\le C\}} f(t)^4d\mu\ge c/d ,\\
  &\sup_{0<q\le t-s}q^{-1}\int_{t-q}^t H_i(w)dw\le C .
 \end{split}                                                       \tag{38}
\]
每条带都读原环带内实际的向内贡献。第一行不对其余点的抵消或耗散作保证。第二行在固定中心成立，回看长度以 \(\sigma^2\) 为单位至少为 \(c'\eta^{-2}\)。没有让轴向条带随历史漂移，也没有证明不同时刻的条带编号必须不同。

## 2. 从有符号功分出可计数的位置

用原接收测度 \(d\nu=f^4d\mu dt/(\lambda\ell)\) 限在 \(I\times D\)。有
\[
 \nu(I\times D)\le Q_0,\quad
 \int Gd\nu=C_0/(\lambda m_J)\ge\gamma/m_J,\quad
 \int_{\{r>Ad\}}G^2d\nu\le C A^{-8}\alpha\quad(A\ge1).              \tag{39}
\]
最后一式用 \(f^4\le C/r^4\) 和[原核在固定半径的二范数界](../annular-hodge-20261226/kernel.md)
\(\|U_{<\sigma}(r,\cdot)\|_2\le C\sigma^2 r^{-3}\sqrt Y\)，再积 \(r^{-9}dr\)。故可取固定 \(A,C_1\) 大、\(c_1\) 小，使 \(r<Ad,\ c_1\le G\le C_1\) 的区域仍有 \(\nu\) 测度至少 \(b>0\)。远端用 Cauchy–Schwarz，高值用二阶矩除以 \(C_1\)，低值对正功的贡献至多 \(c_1 Q_0\)。

在原分量筛选中可预先把 \(q_J(I\cap\{V>N\lambda\})\) 的容差取到小于 \(b/8\)，因为 \(b\) 只依 \(A_0,L,\gamma,Q_0\) 和父解，随后再选 \(N\)。同样的 (35) 保证筛选量。去掉这些时刻，再去掉 \(t-s<\kappa\ell\)，后者至多再失 \(N\kappa\)。固定 \(\kappa>0\) 足够小。

由 \(\sup_z\sum_i w_i(z)<\infty\)、(1) 和各段上界，
\[
        \sum_i\int_I H_i(t)dt\le C\lambda d\,\ell .
\]
把每个 \(H_i{\bf1}_I\) 作单侧时间极大检验，记不通过阈值 \(M\) 的时间集为 \(E_i\)，则
\(\sum_i|E_i|\le C\lambda d\,\ell/M\)。
由环量界，任一时刻
\[
                \int_{D\cap B_i} f^4d\mu\le C/d .
\]
故去掉各自 \(E_i\) 所失的 \(\nu\) 测度合计至多 \(C/M\)，可取 \(M\) 固定而大。另删 \(\sum_i H_i(t)>M'\lambda d\) 的整批时刻，在 \(V\le N\lambda\) 下再失至多 \(C N/M'\)。选定 \(M'\) 后，留下的集合 \(\mathcal E\) 有 \(\nu(\mathcal E)\ge b/2\)。

令 \(p_i(t)=\int_{\mathcal E(t)\cap B_i}f(t)^4d\mu\)。由于 \(\sum_i p_i\le N\lambda,\ |I|\le Q_0\ell\)，在至少 \(c\ell\) 长的时间集上有 \(\sum_i p_i\ge c_2\lambda\)。例如取 \(c_2=b/(4Q_0)\)，这些时刻的长度至少为 \(b\ell/(4N)\)。

## 3. 排除分散到任意多的微弱位置

当 \(z\in B_i,\ r\ge d\)，对 \(\eta\le1/2\)，原核满足
\[
 |K(r,\rho,z-\zeta)|\le C d^{-4}(1+|\zeta-z_i|/d)^{-4}
                      \quad(0\le\rho\le\sigma).
\]
在 \(\rho^2d\rho d\zeta\) 上作带权 Cauchy–Schwarz，给出
\[
 |G(t,r,z)|^2\le C d\eta^4\int w_i\omega^2d\mu\le C H_i(t).        \tag{40}
\]
用到 \(\int_0^\sigma\rho^3d\rho=\sigma^4/4\) 以及
\(\int_{\mathbb R}(1+|y|)^{-8+3/2}dy<\infty\)。因此 \(p_i(t)>0\) 必须有 \(H_i(t)\ge c_3>0\)。按整批时刻的筛选，非零的 \(p_i\) 至多有 \(C_2\lambda d\) 个。去掉 \(p_i<c_2/(2C_2d)\) 的，仍留下合计至少 \(c_2\lambda/2\)。每个至多 \(C/d\)，故至少有 \(c\lambda d\) 个条带通过 (38)。

## 4. 各条带需要邻近的真实轴向速度差

对通过的条带，连续性给 \(H_i(t)\le M\)。在 (40) 中只取 \(|\zeta-z_i|>Ad\) 的源，平方上界多出 \(C A^{-11/2}\) 因子。进一步，原核对轴向差的导数有 \(C d^{-5}(1+|\zeta-z_i|/d)^{-5}\) 上界。将 \(v_\zeta\) 对全轴分部积分，用 \(\int_0^\sigma\rho^5d\rho=\sigma^6/6\)，它对 \(G\) 的贡献至多
\[
 C\eta^3\sqrt{d\int w_i\,v^2/r^2\,d\mu}\le C\eta^2\sqrt M .
\]
余下的 \(-b_\rho\) 项的远端仍有上面的衰减，因 \(H_i\) 也含 \(b_\rho^2\)。先取固定 \(A\) 足够大，再取充分晚报告。每个通过条带至少一个接收点满足 \(G\ge c_1\)，故
\[
       d\eta^4\int_{\{\rho<\sigma,\ |\zeta-z_i|\le Ad\}}
                       |b_\rho(t)|^2\,\rho d\rho d\zeta\ge c_4 .     \tag{41}
\]
可以按编号模大于 \(2A+1\) 的固定整数分组，保留数量最多的一组，仍有至少 \(c_5\lambda d\) 个，且这些源区域在该时刻互不重叠。

**留下的困难。** (38) 把 (13) 的全空间条件换成了许多同时可用的加权局部条件。后者还不足以调用 (14) 的证明。特别是轴向速度的低频部分可能很大，(16) 中的全局六范数界及 (29) 中的无穷远消失需要重新证明或替换。式 (41) 只是同一时刻的空间分离，不能把它逐时刻重复收作新耗散。
