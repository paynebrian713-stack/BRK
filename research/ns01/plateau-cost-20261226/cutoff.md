# 让上截断随离开入口的时间下降

2026-12-26 · NS-01 · [判断](README.md) · [上次平台条件 (21)](../opposed-stretch-20261226/after.md) · [同一漂移](response.md)

## 1. 只假定一次快升和一段平台

沿用[同一父解及记号](../opposed-stretch-20261226/joint.md)。三维全空间无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，初值无散且属 \(H^m,\ m\ge3\)。固定正截点 \(a\)，在假想有限首次奇异时刻 \(T_*\) 前推导。写
\[
 {\bf u}=v e_r+f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 U=v/r,\quad F=f^2,\quad d\mu=r\,dr\,dz,\quad V=\int F^2d\mu .
\]
三维范数除去角因子，取 \(\|g\|_2^2=(2\pi)^{-1}\int_{\mathbb R^3}|g|^2\)。记
\[
 \mathcal A=\int F^2/r^2\,d\mu\,/V,\qquad
 \mathcal D=\int|\nabla F|^2d\mu\,/V,\qquad
 \mathcal D_z=\int|F_z|^2d\mu\,/V .
\]
沿用[环量界 (4)](../ns01-maintenance-review-20261225/proof.md)，取固定 \(C_\Gamma\ge1\) 使 \(F\le C_\Gamma(1+r^{-2})\)。

逐个考察 \(s=s_n<t=t_n<t+h<T_*\)，令 \(V_*=V(t)>0\)。本次的具体条件为
\[
 \begin{gathered}
 t-s\le C e^{-n}4^{-n},\qquad V_*\asymp e^{2n/3},\qquad
 V(s)\le 2V_*/3,\quad \sup_{[s,t]}V\le C V_*,\qquad h\asymp e^{-n},\\
 \epsilon=\sup_{[t,t+h]}|V/V_*-1|\longrightarrow0,\qquad
 \alpha=h+\int_t^{t+h}\mathcal A\,du\longrightarrow0,\qquad
 d=\int_t^{t+h}\mathcal D\,du\longrightarrow0,\quad
 d_z=\int_t^{t+h}\mathcal D_z\,du .
 \end{gathered}                                                       \tag{1}
\]
\(h\) 专指平台长度。首次奇异并未推出 (1)。以下在平台用 \(x=u-t\) 表示经过的时间。取同一个 \(L\in[h/2,h]\) 使 \(\mathcal A(t+L)\le2(\alpha-h)/h\)，令 \(I=(0,L]\)。平台上 \(V\le2V_*\) 对充分大的 \(n\) 成立。

对 \(k>0\) 置
\[
 m_k(F)=\min(1,k/F),\quad m_k(0)=1,\qquad
 T_k(F)=F^2-(F-k)_+^2,\qquad Z_k(x)=\int T_k(F(t+x))d\mu/V_* .
\]
[上次截断式 (12)](../opposed-stretch-20261226/amplitude.md) 给
\[
 Z_k(0)\le \tfrac23+\frac{4k}{V_*}
     \left(\int_s^t\|\nabla B\|_2^2du\int_s^t Vdu\right)^{1/2}\le \tfrac34
                   \quad(0<k\le1/h) .                              \tag{2}
\]
最后误差至多 \(C h^{-1}\sqrt{(t-s)/V_*}=o(1)\)。这里把阈值放低，直接重用不等式，不受上次展示区间的下端限制。对任意 \(k\) 还有
\[
 V(t+x)/V_*-Z_k(x)\le \frac{\int F^3d\mu}{kV_*}
                  \le\frac{2C_\Gamma}{k}(1+\mathcal A(t+x)).
                                                                    \tag{3}
\]

## 2. 移动截断的费用

令 \(0<\eta\le1,\ k=\eta/h,\ K(x)=\eta/x\ge k\)。在 \(x=0\) 令 \(K=+\infty\)，\(Z_K(0)=1\)。下标 \(K\) 一律表示代入当前阈值。对固定或移动的 \(j=k,K\)，由
\((\partial_u+B\cdot\nabla-\Delta_3)F=-2UF-2|\nabla f|^2-2F/r^2\)
和凸截断链式法则，
\[
 Z_j'=-4\int U m_j F^2\,d\mu/V_* -R_j-M_j ,
\]
\[
 \begin{split}
 R_j &=\frac1{V_*}\int\left[4\min(F,j)(|\nabla f|^2+F/r^2)
                     +2{\bf1}_{F<j}|\nabla F|^2\right]d\mu,\\
 0\le R_j&\le(V/V_*)(4\mathcal A+3\mathcal D),\quad
 M_k=0,\qquad M_K=\frac{2K^2}{\eta V_*}\int(F-K)_+d\mu .
 \end{split}                                                        \tag{4}
\]
正则前缀上可先平滑凸截断、取空间截断再放宽。轴上 \(F=O(r^2)\)，无轴输入。空间梯度在等值集上几乎处处为零。固定一个平台，靠近 \(x=0\) 时 \(K\) 高于该前缀的有界幅度，故入口无跳项。由 \(K^2(F-K)_+\le F^3\) 得
\[
                    \int_I M_K dx\le 4 C_\Gamma\alpha/\eta .       \tag{5}
\]
控制的是阈值移动本身产生的损失。不能把它并入原方程当成有利的物理耗散。

## 3. 同一时段的两份净功

取有符号的实际权
\[
 g_1=-m_k F^2/V_*,\qquad
 g_2=(m_K-m_k)F^2/V_*,\qquad
 p_i(x)=\int U g_i\,d\mu,\qquad P_i=\int_I p_i dx .
\]
第一项有利方向向内，包括降权后的高幅度。第二项只在 \(F>k\) 非零，有利方向向外，在 \(F>K\) 仍有权重。由 (2)–(5) 得
\[
 \begin{split}
 P_1&\ge \tfrac1{16}-\epsilon/4-C_\Gamma\alpha/\eta,\\
 P_1-P_2&=\tfrac14\left(Z_K(L)-1+\int_I(R_K+M_K)dx\right),\\
 P_2&\ge\tfrac1{16}-\epsilon/2-2C_\Gamma\alpha/\eta-2(\alpha+d).
 \end{split}                                                         \tag{6}
\]
另令 \(q(x)=\int U(1-m_k)F^2d\mu/V_*\) 为原高尾读数。把 \(j=\infty\) 与 \(j=K\) 的式 (4) 相减，入口差为零，终点用 (3)，且 \(0\le R_\infty-R_K\le R_\infty\)。故
\[
          \left|\int_I(q-p_2)dx\right|
                  \le 2 C_\Gamma\alpha/\eta+2(\alpha+d).             \tag{7}
\]
这是对真实总速度的有符号误差。它不控制绝对功或任意分解后各部分的高尾误差。

* 取 \(\eta=1\) 或 \(\sqrt\alpha\)，两项均至少为 \(1/16-o(1)\)，(7) 趋零。
* 取 \(\eta=\Lambda\alpha,\ \Lambda=256(1+C_\Gamma)\)，晚期仍有 \(\eta\le1\)。此时 (6) 的两个下界都大于 \(3/64\)。这个选择给出更强的[平台费用](projection.md)，只使用固定的正余量。

两次选择分别作必要性检验，不合计它们的功。若不满足 (1)，仍可以使用 (4) 的实际端点差和实际费用。
