# 保留原 Hodge 核、接收符号与半径

2026-12-27 · NS-01 · [原段 (1)–(5)](setup.md) · [外域分解](exterior.md)

## 1. 线性读数和用于估计误差的正测度

在原接收点用 \(q=r/d,\ z'=z/d\)。对缩放的涡量商输入 \(h(s,y,\tau)\)，置
\[
 \begin{split}
 {\cal K}h&=\int_0^1\!\int_{\mathbb R}
          K(q,\eta s,z'-y)\,s^3 h(s,y,\tau)\,dy ds,\\
 K(q,l,u)&=\tfrac34 u\left\langle(q^2+l^2+u^2-2ql\xi)^{-5/2}
                                               \right\rangle_{S^3},\\
 {\cal C}(h)&=-\frac1{\lambda d^2}\int_I\int_D ({\cal K}h)f^4\,d\mu dt.
 \end{split}                                                       \tag{6}
\]
由[原核 (2)](../annular-hodge-20261226/kernel.md)，\({\cal K}\Omega=d^2 U_{<\sigma}\)，\({\cal C}(\Omega)=C_0/\lambda\)。直接核对，\(\omega=(d/\sigma^3)s\Omega\)，核、源测度、外乘数分别贡献 \(d^{-4},\sigma^3d,d^2\)。原段的 \(s<1\) 约束一直保留在最后反演的源点上。输运历史可以离开该范围。

将 \(-K\) 换成 \(|K|\)，得正线性读数 \({\cal R}(h)\)（只用于 \(h\ge0\)）。其对 \(d\Lambda\) 的密度记为 \(M\)，于是
\[
 |{\cal C}(h)|\le {\cal R}(|h|),\qquad
 0\le M\le C s^2{\bf1}_{s<1},\qquad
 {\cal R}({\bf1}_{s<l})\le C l^4,\qquad
 {\cal R}(s^{-2})\le C\quad(0<l\le1).                              \tag{7}
\]
证明如下。对 \(q\ge1,\ s\le1,\ \eta\le1/2\)，核的轴向一范数至多 \(4q^{-3}\)，无穷范数有统一上界。在 \(D\) 上有[原环量界](../annular-hodge-20261226/kernel.md) \(f^4\le C r^{-4}\)。固定 \(s,y,\tau\) 后，\(\int_D |K|f^4d\mu\le C/d\)，因 \(d\mu=d^3q\,dq\,dz'\)。故
\(M\le C NP\sigma^2 s^2/(\lambda d^3)=C m_J s^2\)。
另按接收点固定、先积分源轴向和半径，最后用 \(\int_I Vdt\le Q\lambda\ell\)，得 (7) 另两式。特别地
\[
 \begin{split}
  {\cal R}(|h|{\bf1}_{s<l})&\le C l^2\left(\int_{s<l}s^2 h^2d\Lambda\right)^{1/2},\\
  {\cal R}(|h|)&\le C\left(\int_{s<1} h^2d\Lambda\right)^{1/2}.
 \end{split}                                                       \tag{8}
\]
前者在 \(M d\Lambda\) 中先用 Cauchy–Schwarz。核没有根据输入另行选择。对有符号功的后续替换，只要 \({\cal R}\) 的误差小，原先的抵消仍保留。

## 2. 需要多少真实涡量

由 (3) 或在 (7) 的证明中只计早段，
\[
 |{\cal C}((1-\chi)\Omega)|\le C\sqrt{e_J},\qquad
 {\cal R}(|\Omega|{\bf1}_{s<l})\le C l^2 .
\]
在 \({\cal C}(\chi\Omega{\bf1}_{l<s<1})\) 中可固定 \(l=l_0>0\) 足够小，使余下的有符号功不低于 \(\gamma/2\)。将输入分为两种符号。至少有 \(\varepsilon\in\{1,-1\}\) 使
\[
     {\cal C}\!\left(\varepsilon\chi(\varepsilon\Omega)_+
                                      {\bf1}_{l_0<s<1}\right)\ge\gamma/4 .
\]
符号可以逐分量选择，选定后不随测试半径变。取 \(k>0\) 足够小，去掉 \(\varepsilon\Omega\le 2k\) 的损失由 \(2k{\cal R}(1)\) 控制。再用 \(M\le C\) 和 (5) 的二范数上界得
\[
       \boxed{\quad
       \int_{\{l_0<s<1,\ \varepsilon\Omega>2k\}}\chi\,d\Lambda\ge c>0 .
       \quad}                                                     \tag{9}
\]
这里保留的是在原接收上确有净向内贡献的一个输入符号。后面的[径向必要条件](outward.md) 对这个固定符号使用，不声称其中每个点都单独给出正功。
