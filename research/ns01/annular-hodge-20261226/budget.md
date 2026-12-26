# 保留全部原耗散，哪些源还能供给环带

2026-12-26 · NS-01 · [结论](README.md) · [有符号核](kernel.md) · [时间来源](history.md)

## 1. 沿用原分量，先排除档位太低的部分

取同一假想有限首次奇异 \(T_*\) 和正规报告 \(a<T<T_*\)。用 [上轮 (7)–(11)](../cylinder-balance-20261226/excursions.md) 的量
\[
 X=\int_a^T V^2dt\longrightarrow\infty,\quad
 I_*=\int_a^T V\sqrt Y\,dt,\quad
 \epsilon=(1+I_*)/\sqrt X\longrightarrow0 .
\]
使用了[上游延拓输入](../paired-production-review-20261214/proof.md) 及 \(\int_a^{T_*}Ydt<\infty\)。固定足够高的 \(\lambda_0>V(a)\)，\(\lambda=2^j\lambda_0\)。在 \(\{V>\lambda\}\cap(a,T)\) 每个连通分量 \(J=(s,b)\) 中，写
\[
 B_J=J\cap\{2\lambda<V\le4\lambda\},\qquad \ell_J=|B_J|,\quad
 Z_J=\int_{B_J}V^2dt,\quad r_J^2=\sqrt{\lambda}\,\ell_J/\sqrt X .
\]
只取 \(\ell_J>0\)。\(B_J\) 互不重叠，\(\sum Z_J=X-O(1)\)，\(4\lambda^2\ell_J\le Z_J\le16\lambda^2\ell_J\)。允许 \(b=T\)。上轮除合计 \(o(X)\) 的分量外，每段已取 \(I=[s,u]\)，\(u\in B_J\)，及一个固定环带 \(D=\{d<r<R\}\) 满足 [式 (1)](kernel.md)。这些选择全部冻结。

再去掉 \(\lambda<\sqrt X\) 的分量，也只损失 \(o(X)\)。因为它们的归档时刻均有 \(V\le4\sqrt X\)，且 \(\int_a^T {\bf1}_{V\le4\sqrt X}V^2dt/X\to0\)。先看任意固定早段，再用晚段被积函数不超过 \(16\) 及晚段长度趋零。

## 2. 在每个实际接收点保留一段源半径

按固定单位取
\[
 h=h_J=\epsilon^{3/8} r_J,\qquad \delta=\epsilon^{1/3}.
\]
由 \(r_J^2\le\ell_J^{3/4}/(\sqrt2 X^{1/4})\) 得 \(2h<\delta<1\) 一致成立于充分晚的报告。对接收 \((r,z)\in D\) 只保留下列核配对
\[
 \boxed{\qquad
       r<h,\qquad
       \frac{r^2}{2h}\le\rho\le L(r),\quad
       |z-\zeta|\le L(r),\qquad L(r)=\min(2h^2/r,\delta).
 \qquad}                                                          \tag{7}
\]
记其速度为 \(U_{\rm keep}\)，在 \(r\ge h\) 置零。它是逐接收点切分的核读数，未声称产生一个新的物理无散场。沿原 \(I,D\) 记 \(C_{\rm keep}=-\int_I\int_D U_{\rm keep}P\,d\mu dt\)。公式 (7) 的下界随 \(r\) 变动，在 \(r>d\) 的整个环带内排除了源半径小于 \(d^2/(2h)\) 的部分。

## 3. 半径比的衰减怎样抵消接收权

以下在一个时刻推导。记 \(w(\rho)=\|\omega(\rho,\cdot)\|_{L^2_z}\)，\(f_0(\rho)=\rho w(\rho)\)，则 \(\int f_0^2d\log\rho=Y\)。对 \(p>0\)，
\[
 T^-_p f(x)=\int_0^x(\rho/x)^p f(\rho)d\log\rho,\qquad
 T^+_p f(x)=\int_x^\infty(x/\rho)^p f(\rho)d\log\rho .
\]
在对数半径上，两者是核一范数 \(1/p\) 的卷积，故平方空间算子范数至多 \(1/p\)。

对 \(r<h\)，先去掉 \(\rho<x=r^2/(2h)\)。由[核一范数](kernel.md) 的 \(4/r^3\) 界，其绝对核读数 \(U_{\rm small}^{\rm abs}\) 满足
\[
   \frac{\|U_{\rm small}^{\rm abs}(r,\cdot)\|_2}{r}
    \le \frac4{r^4}\int_0^x \rho^2 w(\rho)d\rho
      =h^{-2} T^-_2 f_0(x).
\]
由于 \(d\log x=2d\log r\)，
\[
        \|r^{-2}U_{\rm small}^{\rm abs}\|_{2,r<h}
                         \le C h^{-2}\sqrt Y.                      \tag{8}
\]
这里的左侧是物理测度平方范数，平方后正是沿 \(d\log r\) 积分上式左侧的平方。

再取 \(y=2h^2/r\ge2r\)。在余下源中先看 \(\rho>y\)，再看 \(\rho\le y,\ |z-\zeta|>y\)。第一组用 \(4/\rho^3\)，第二组用速度核的轴向尾部一范数 \(\tfrac12 y^{-3}\)，因为 \(|K|\le3|\tau|^{-4}/4\)。除以 \(r\) 后，两项的轴向平方范数之和至多
\[
 \frac4{ry}T^+_1 f_0(y)+\frac{1}{2ry}T^-_2 f_0(y).
\]
\(ry=2h^2\)，\(d\log y=-d\log r\)，故两组也满足 (8) 的界。上述估计即使在各自被积核上先取绝对值仍然成立，不会把近处奇核一并取绝对值再冒充原速度。

若 \(\delta<y\)，还须删掉剩余源中 \(\rho>\delta\) 或 \(|\tau|>\delta\) 的部分。在 \(r<h\) 上其总绝对读数逐点至多 \(C\delta^{-3/2}\sqrt Y\)。确实 Cauchy–Schwarz 的核平方因子是 \(\int \rho^3 K^2d\rho d\tau\)。对 \(\rho>\delta\) 用 \(\int K^2d\tau\le C\rho^{-7}\)，对 \(\rho\le\delta,\ |\tau|>\delta\) 用 \(C\int_{|\tau|>\delta}|\tau|^{-8}d\tau\)，两者积分后均至多 \(C\delta^{-3}\)。

## 4. 不重收回看历史，原耗散一项不减

对 \(r<h\) 的 (8) 用 \(P\le2C_\Gamma F/r^2\)。对 \(r\ge h\) 只用真实总场的 \(\|U\|_2\le\sqrt Y\) 和 \(P\le2C_\Gamma h^{-2}F\)。因此
\[
 |C-C_{\rm keep}|\le \int_I\!\int_D |U-U_{\rm keep}|P\,d\mu dt
 \le C_a h^{-2}\int_J\sqrt{VY}\,dt+C\delta^{-3/2} I_* .                \tag{9}
\]
右侧最后一项不超过 \(C\epsilon^{1/2}\lambda\)，用到了 \(\lambda\ge\sqrt X\)。第一项按 \(Z_J/\lambda\) 加权合计。逐时刻有 \(\sum_{j,J:t\in J}\sqrt\lambda\le(1-2^{-1/2})^{-1}\sqrt V\)，所以
\[
  \sum_{j,J}\frac{Z_J}{\lambda h_J^2}\int_J\sqrt{VY}\,dt
   \le C\epsilon^{-3/4}\sqrt X I_*\le C\epsilon^{1/4}X .
\]
因此可再舍去合计 \(O(\epsilon^{1/8}X)\) 的分量，使第一项至多 \(C_a\epsilon^{1/8}\lambda\)。在所有保留分量上
\[
 \boxed{\qquad
 C_{\rm keep}-\mathcal L_D\ge (1/8-o(1))\lambda,\qquad d<h_J .
 \qquad}                                                           \tag{10}
\]
若 \(d\ge h_J\) 则左边非正，故第二个结论也成立。总例外仍为 \(o(X)\)。式 (10) 连 \(r\ge h_J\) 的原耗散也照扣。若需单独考察固定的极内圈 \(\rho<d^2/(2h_J)\) 对**全环带**的作用，在 \(r<h_J\) 用 (8)，在 \(r\ge h_J\) 用 [式 (4)](kernel.md) 的第一项（内半径改为 \(h_J\)，如无此段则跳过），得其绝对功同样为 \(o(\lambda)\)。这个单独结论没有使用被删除项彼此抵消。

## 5. 此结论没有覆盖多大的极内圈

令 \(u_*=\sup B_J,\ a_J=\lambda^{-1}\int_s^{u_*}\int_{r<R}P/r^2\,d\mu dt\)。上次 [式 (17)](../cylinder-balance-20261226/work.md) 给
\[
 d\ge\frac{\sqrt{\ell_J}}{2\sqrt{a_J}(1+32a_J)^{3/4}},\qquad
 \frac{d}{2h_J}\ge
 \frac{\epsilon^{-3/8}(X/\lambda)^{1/4}}
      {4\sqrt{a_J}(1+32a_J)^{3/4}} .
\]
当 \(a_J\) 有界、\(\lambda/X\) 极大时，这个比值仍可很小。式 (10) 没有排除任意 \(\rho=o(d)\) 的所有作用。对于超过上述切口、仍远小于 \(d\) 的源，[同一历史检验](history.md) 继续区分入口、直接新增响应及真实动能下降。
