# 光滑短时检验｜即使轴向总流量返回，原四次权仍能留下正功

2026-12-25，NS-01。此处只用真实场，以 \(v_1=-u^r\) 读取。目的是检验能否仅凭低相对速率、大相对半径、无散、有限动能、环量有界和轴向返回就断言原有符号功必被抵消。下述每个参数对应一条不同的短时强解。没有 #414 标签、首次奇异假设或同一历史反复出现的结论。

## 1. 来自远小于半径的横截面

给定小参数 \(0<\varepsilon\ll1\)，取
\[
 r_0=\varepsilon^2,\qquad M=\varepsilon^{-4},\qquad
 R=\varepsilon^3,\qquad L=D R,\qquad Q=M/r_0=R^{-2}.
\]
\(D\) 为充分大的固定数，先固定再令 \(\varepsilon\to0\)，使 \(4L<r_0\)。这里 \(R,M\) 是此例直接规定的长度、速度，与主稿分段量只作尺度比较。令 \(x=(r-r_0)/L,\ y=z/L\)，选光滑紧支撑的 \(\chi,\phi\)，支撑于 \((-2,2)\)，在 \([-1,1]\) 上 \(\chi(x)=1,\ \phi(y)=y\)。取非零光滑函数 \(F\) 支撑于 \((-1/2,1/2)^2\)，定义
\[
 \psi=ML\chi(x)\phi(y),\quad
 u^r=-\partial_z\psi,\qquad u^z=\partial_r\psi+\psi/r,\qquad
 f=\varepsilon^{-2}F(x,y).
\]
初值光滑，轴邻域为零，\(\partial_r(ru^r)+\partial_z(ru^z)=0\)。每个半径都有 \(\int_{\mathbb R}(-u^r)dz=0\)，返回流有真实符号。在旋流支撑内却处处有 \(-u^r=M\)。整个支撑的物理体积为 \(O(r_0 L^2)\)，于是
\[
 \|u(0)\|_2^2\le C M^2 r_0 L^2\le C D^2,\quad
 \|rf(0)\|_\infty\le C,\quad
 V(0)\asymp \varepsilon^{-8}r_0L^2=D^2 ,
\]
最后一个等号只对中间的尺度表达式。常数可取与 \(D\) 无关。速度峰值与 \(M\) 同阶。因 \(q_{\rm real}=[-u^r/r-r^{-2}]_+\)，在旋流支撑内
\[
 q_{\rm real}\asymp Q,\qquad q_{\rm real}/M^2\asymp\varepsilon^2,
 \qquad r/R\asymp\varepsilon^{-1},\qquad rM\asymp\varepsilon^{-2}.
\]
下文验证这种正功对很短的一段真实演化仍有余量。

## 2. 短时间内四次净增长仍然为正

取 \(0\le t\le c/M^2\)，\(c>0\) 是充分小的固定常数。三维场记 \(\mathbf w=f\mathbf e_\theta,\ \mathbf u_m=u-\mathbf w\)。有
\[
 \|u(t)\|_\infty\le C M,\qquad
 \|\nabla u(t)\|_\infty\le C M/L,\qquad
 \|\nabla\mathbf w(t)\|_4\le C\|\mathbf w(0)\|_4/L .
 \tag{A}
\]
说明这些界的时间一致性。初始各梯度满足对应界，角导数的 \(1/r\) 费用由 \(C/L\) 控制。用[前稿附录 A、B](../joint-compression-action-20261225/variation.md)的积分式，热传播后投影散度核的 \(L^1\) 范数至多 \(C(t-s)^{-1/2}\)。先由首次到达法界速度，再将一个空间导数移到 \(u\otimes u\) 上，梯度上确界前的系数至多 \(CM\sqrt t\)，选小 \(c\) 吸收。上述估计先在光滑解存在区间推导。若在所列短段内提前终止，标准整数阶能量估计
\[
 \frac d{dt}\|u\|_{H^k}^2\le C_k\|\nabla u\|_\infty\|u\|_{H^k}^2
\]
与局部强解延拓给出矛盾。该估计由乘积展开、无散消去最高阶输运和中间阶插值得到。也可直接用核界在 \(L^\infty_t(L^2\cap L^\infty)\) 做短时迭代，对每个固定阶数逐级将导数移到乘积上，以同样的小时间吸收最高阶项。

旋流的四次恒等式给 \(\|\mathbf w(t)\|_4\le e^{Cc}\|\mathbf w(0)\|_4\)。再对前稿反射差的张量 \(\mathbf u_m\otimes\mathbf w+\mathbf w\otimes\mathbf u_m\) 求一个空间导数，含 \(\nabla\mathbf u_m\) 的项用刚得的梯度界，其余项的系数仍为 \(CM\sqrt t\)，得到 (A)。

由热核平移和非线性积分界，
\[
 \|u(t)-u(0)\|_\infty\le C\sqrt t(M/L+M^2)\le M/2
\]
可由选小 \(c\) 和 \(\varepsilon\) 保证。为估计旋流变化，用其三维向量方程
\((\partial_t-\Delta)\mathbf w=-\mathbf u_m\cdot\nabla\mathbf w-(u^r/r)\mathbf w\)。
由于角向导数给 \(|\mathbf w|/r\le|\nabla\mathbf w|\)，由不带投影的热公式和 (A) 得
\[
 \|\mathbf w(t)-\mathbf w(0)\|_4
 \le C(\sqrt t+Mt)\|\mathbf w(0)\|_4/L
 \le C (ML)^{-1}\|\mathbf w(0)\|_4 .
\]
因此 \(V(t)\asymp V(0)\)，初始旋流支撑外的四次概率至多 \(C(ML)^{-4}\)。在该支撑内，\(-u^r/r\ge c_1 Q\)，外部绝对值由 (A) 和轴上 \(u^r=0\) 控制在 \(CM/L\)。外部可能带来的反向费用相对 \(Q\) 至多 \(C(r_0/L)(ML)^{-4}=O(\varepsilon^3/D^5)\)。这一处已把真实返回流计入。

最后，\(f^4/r^2\le f^2|\nabla\mathbf w|^2\)，\( |\nabla(f^2)|^2\le4 f^2|\nabla\mathbf w|^2\)，故原四次梯度及角向黏性合计至多 \(C L^{-2}=C Q/D^2\)。先选大 \(D\)，再选小 \(\varepsilon\)，得到
\[
 \frac14\frac d{dt}\log V(t)\ge c_2 Q,\qquad
 \frac14\log\frac{V(c/M^2)}{V(0)}\ge c_3\varepsilon^2 .
 \tag{B}
\]
常数 \(c_1,c_2,c_3\) 均为正。由支撑内外的同样上界，后一量也至多 \(C\varepsilon^2\)。

## 3. 它排除了哪种论证

任意小的相对速率和很大的相对半径可以与原四次正净功并存，即使起初每根轴向线的全段速度积分都为零。返回流去到四次权很低的位置，整线的抵消就不足以压住这个短时读数。此例没有要求每个小格都已返回。它不反驳[主稿 (10)](proof.md)的同格充分抵消条件。

\(\varepsilon^2\) 只与局部比值 \(q_{\rm real}/M^2\) 同阶，不能直接指定为主稿的历史量 \(\kappa_T\)。没有证明这些数据能在同一条解上被反复产生，或这个速度来自同一高源标签。每段正增量本身趋零，不能由此推断任何首次奇异结论。
