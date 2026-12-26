# 用同一个径向权控制各档回落后的接收

2026-12-26 · NS-01 · [原量与回落 (1)–(6)](reuse.md) · [回到有符号路径](budget.md) · [摘要](README.md)

这一页独立于原四向比较的整个差额 \(S_*\) 的大小。目标是用同半径向内外功相减后真正缺的部分和两向梯度，再界同一份低层余额。固定一份报告及 \(0<\varepsilon\le1\)，全前缀用同一个参数。允许下一份报告另选。

## 1. 能在所有半径上共用的权

沿用[原回落径向恒等式 (3)–(5)](../full-peak-drop-20261226/proof.md)。本页令 \(D=r\partial_r,\ d\zeta=dr\,dz/r\)。取
\[
 b=1+\varepsilon,\quad A_0=1+b,\quad
 s=\frac{r^2}{r^2+\lambda},\quad y_0=1-s,\quad
 w_\lambda=A_0s-bs^2=1+\varepsilon y_0-b y_0^2,\qquad
 e=\frac{\varepsilon^2}{4b}.
\]
此处的权只用于测试旋流方程，匹配权不变。构造
\[
 M_\lambda(t)=\int w_\lambda F^2d\mu,\quad
 \mathscr H(t)=\max_{\lambda\ge0}M_\lambda(t),\qquad
 V(t)\le\mathscr H(t)\le(1+e)V(t).                               \tag{7}
\]
下界取 \(\lambda=0\)，上界取抛物线顶点。\(M_\lambda\) 连续，\(\lambda\to\infty\) 时趋零。零点右导数为 \(\varepsilon\int F^2/r^2\,d\mu>0\)。支配函数可用 \(C F^2/r^2\)，由 \(\|f\|_\infty<\infty,\ f/r\in L^2(d\mu)\) 可积。故极大点在内部，有 \(\partial_\lambda M_\lambda=0\)。在任意极大点，由 (7) 与 Cauchy–Schwarz 有
\[
 \int y_0^2\Pi_t d\mu\le(\varepsilon/b)\int y_0\Pi_t d\mu
                          \le(\varepsilon/b)^2.                \tag{8}
\]
正规紧前缀上 \(\partial_t(f^4)\) 在时间与空间可积，固定尺度的变化均由 \((1+e)\int|\partial_t(f^4)|d\mu\) 控制，故 \(\mathscr H\) 绝对连续。在可微时刻固定任一当时的极大点，\(\mathscr H-M_\lambda\) 在该时刻取零极小，故 \(\mathscr H'=\partial_t M_\lambda\)。固定尺度的时间微分可由 \(f^4\) 在 \(L^1\) 内的微分同时保证。无需选出可微的极大点轨迹。

## 2. 消去角向项的代价

由
\[
 (\partial_t+(u^r,u^z)\cdot\nabla-\Delta_3)F^2
           =-3|\nabla F|^2-4(U+r^{-2})F^2
\]
和真实子午无散性，在上述极大点加上零项 \(\gamma\partial_\lambda M_\lambda\)，其中 \(\gamma=16/\varepsilon\)，得
\[
 \mathscr H'=\int \chi (U_--U_+)F^2d\mu-3\int w_\lambda|\nabla F|^2d\mu
                                      +\int Q F^2d\zeta,\quad
 \chi=4w_\lambda-Dw_\lambda,\quad
 Q=D^2w_\lambda-4w_\lambda+\gamma r^2\partial_\lambda w_\lambda.
 \tag{9}
\]
\(\gamma\) 只乘尺度偏导数，没有假定尺度以该速度运动。用 \(Ds=2s(1-s),\ r^2\partial_\lambda s=-s^2\) 得
\[
 \begin{split}
 \chi &=4s+2s(1-s)(\varepsilon+2bs)
       =4+6\varepsilon y_0-(2\varepsilon+8b)y_0^2+4b y_0^3,\\
 Q&=-[12(A_0+b)+\gamma A_0]s^2
          +[8A_0+40b+2\gamma b]s^3-24bs^4 .
 \end{split}
\]
特别地 \(0\le\chi\le4+5e\)，因为 \(-Dw_\lambda=2s y_0(\varepsilon-2by_0)\le e\)。取
\[
 C_0=3(A_0+b)+\gamma A_0/4,\qquad H_0=s^2(C_0-4bs),\qquad
 d_\varepsilon=(C_0-4b)^2/12=(9+2\varepsilon+8/\varepsilon)^2/12 .
\]
直接计算
\[
 Q+DH_0=(\gamma\varepsilon-4)s^3=12s^3,\qquad H_0^2\le12d_\varepsilon s^3 .
\]
第二式用 \(C_0-12b=1+8/\varepsilon-6\varepsilon\ge0\)，故 \(s(C_0-4bs)^2\) 在 \([0,1]\) 非降。对 \(d\zeta\)，\(D\) 反对称，因此
\[
 \begin{split}
 \int(d_\varepsilon|DF|^2+QF^2)d\zeta
 &=\int\left\{d_\varepsilon|DF+H_0 F/d_\varepsilon|^2
           +(Q+DH_0-H_0^2/d_\varepsilon)F^2\right\}d\zeta\ge0 .
 \end{split}                                                     \tag{10}
\]
可先在 \(\log r,z\) 截断，因 \(F,DF\in L^2(d\zeta)\) 且固定参数的权及对数径向导数有界，截断项趋零。这里 \(\int|DF|^2d\zeta=\int|\partial_r F|^2d\mu\)，没有把额外系数乘到轴向梯度。

## 3. 只保留同半径实际缺口

在每个 \(t,r\) 上取
\[
 i=\int U_-\Pi_tdz,\quad o=\int U_+\Pi_tdz,\quad
 \sigma_A=(a_{\rm lo}-i+o)_+,\qquad \Sigma_A=\int_a^T\int\sigma_A r\,drdt .
\]
由[原 (15)](../matched-paths-20261226/dense.md)，\(0\le\sigma_A\le\sigma_*=\min(o,S_*)\)，故 \(\Sigma_A\le\Sigma\)。若有未设格的固定早段，可取 \(a_{\rm lo}=0,\ \sigma_A=(o-i)_+\)，与原 \(\Sigma\) 的比较至多另付固定早段常数。

还要用[原低层截断 (1)–(2)](../signed-low-rate-cells-20261225/proof.md) 及[区间分配 (1)](../route-audit-20261226/coverage.md)。
\[
  a_{\rm lo}(t,r)\le k(t)\int\Pi_t dz,\qquad
  k(t)=K_{\rm lo}\kappa M_i^2,\qquad \int_a^T k\,dt\le C_K B .
\]
\(K_{\rm lo}\) 固定，\(M_i\) 是原时间段的速度尺度。该步不能直接用于没有这个截断的高层。令 \(h=\log(\mathscr H/V(a))\)。由 (8)–(10) 得
\[
 \begin{split}
 h'&\ge c_\varepsilon A(t)-p_\varepsilon(t),\quad c_\varepsilon=4/(1+e),\\
 p_\varepsilon&=(4+5e)\int\sigma_A r\,dr+
 [3(1+e)+d_\varepsilon]\|\partial_r W\|_2^2
     +3(1+e)\|\partial_z W\|_2^2
     +(2\varepsilon+8b)(\varepsilon/b)^2 k(t).
 \end{split}                                                     \tag{11}
\]
事实上 \(\chi(i-o)\ge \chi a_{\rm lo}-\chi\sigma_A\)。由 \((4-\chi)_+\le(2\varepsilon+8b)y_0^2\) 和 (8)，损失的正输入由末项控制。除以 \(\mathscr H\) 时正项用 \(V/\mathscr H\ge(1+e)^{-1}\)，负项用 \(V/\mathscr H\le1\)。

## 4. 所有回落时段与密集水平合计一次

令 \(m_h(t)=\max_{a\le s'\le t}h(s')\)，并记 \(J_\varepsilon=c_\varepsilon^{-1}\int_a^T p_\varepsilon\,dt\)。对[回落集 (6)](reuse.md)，只要 \(\tau\ge\log(1+e)\)，
\[
 \boxed{\qquad Y(\mathcal B_\tau)\le\mathfrak D_{\rm lo}(\mathcal B_\tau)
 \le J_\varepsilon+c_\varepsilon^{-1}(1+\log(1+e))N_I .\qquad}    \tag{12}
\]
证明如下。由 \(n\le h\le n+\log(1+e)\)，在 \(d>\tau\) 有 \(h<m_h\)。对全部 \(h<m_h\) 时刻积分，\(\int h'=h(T)-m_h(T)\le0\)。剩余目标时刻满足 \(h=m_h,\ n\in\mathcal I\)，其 \(h'=m_h'\ge0\) 几乎处处，\(m_h\) 的值只在每个入选单位区间向上再延长 \(\log(1+e)\) 所得的并集里。由单调性，积分至多为该并集的长度。将 (11) 积在这两个不交集合上，利用 \(A\ge0\) 即得 (12)。若加入固定早段的初始纪录，取同一初始上界启动 \(m_h\)，另付 \(O_a(1)\)。

固定 \(\tau_*=\log(9/8)\) 同时允许 \(0<\varepsilon\le1\)。费用满足
\[
 \begin{split}
 J_\varepsilon&\le\Sigma_A+\tfrac34G_z+
       C_K[\varepsilon^2(B+\Sigma_A)+G_r/\varepsilon^2],\\
 \inf_{0<\varepsilon\le1}J_\varepsilon
 &\le\Sigma_A+\tfrac34G_z+C_K\sqrt{(B+\Sigma_A)G_r}.
 \end{split}                                                     \tag{13}
\]
取 \(\varepsilon^2=\sqrt{G_r/(B+\Sigma_A)}\)，零时取极限。由 (5) 额外区间费用为 \(o(B)\)，与参数无关。因而若 \(G_r=o(B),\ \Sigma_A=O(B)\)，除 \(\Sigma_A+3G_z/4\) 以外只需 \(o(B)\)。没有使用这两项自然小的假设来证明 (12)。径向费用在一般情形可能很大。本界与原逐时费用 (6) 对同一个集合给出两条备选上界，可以取较小值。
