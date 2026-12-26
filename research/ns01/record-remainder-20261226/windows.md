# 在四次量突破前高时检验半径 \(c E_a^{1/6}h^{5/12}\) 内的增长

2026-12-26 · NS-01 · [摘要](README.md) · [未匹配收入](balance.md) · [终端动能](trace.md) · [短时检验](example.md)

本页给出一个条件性延拓判据和逆否形式。依赖文末列出的上游输入，属解析候选。本页不需要固定外带、删源损失、\(\kappa\to0\) 或 \(B=O(S)\)。

## 1. 只看同一真实历史

取三维全空间、无外力、黏性一、轴对称的光滑有限能量 NS 强解，无散初值属 \(H^k,\ k\ge3\)。固定 \(0<a<T_*\)，其中 \(T_*<\infty\) 为候选首次奇异时刻。非零旋流分支上记
\[
 \begin{gathered}
 h=T_*-t,\quad s=\log((T_*-a)/h),\quad dt=h\,ds,\quad
 d\mu=r\,dr\,dz,\quad E_a=\int |u(a)|^2d\mu>0,\\
 f=u^\theta,\quad U=u^r/r,\quad \Gamma=rf,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad \Pi=W^2,\qquad
 \mathcal N=\tfrac14\log(V/V(a)).
 \end{gathered}
\]
若旋流在某时刻恒为零，后续直接走无旋流分支。以下 \(V>0\)。用[原四次恒等式和固定柱环量界](../joint-quartic-reception-20261225/proof.md)
\[
 \mathcal N'(t)=\int p\,d\mu,\quad
 p=(-U-r^{-2})\Pi-\tfrac34|\nabla W|^2,\qquad
 G_0=\sup_{a\le t<T_*,\,0<r\le R_0,\,z}|\Gamma|<\infty .           \tag{1}
\]
\(R_0>0\) 任意固定。这里撇号是物理时间微分。只需局部环量界。上游证明用 \(\int_a^{T_*}\|u\|_\infty dt<\infty\) 及环量方程的线性上解，不加全空间初始环量界。下文在 \(r>R_0\) 令 \(b_0(t)=\|u(t)\|_\infty/R_0\)，它可积。

令 \(M(t)=\max_{a\le v\le t}\mathcal N(v)\)，\(\mathcal C=\{\mathcal N=M\}\)。在任一正规紧前缀上 \(M\) 绝对连续，几乎处处
\(M'=\mathbf1_{\mathcal C}\mathcal N'\ge0\)。
本页使用到每时刻为止的历史最高值，包含之后可能回落的高度。[前稿 (20)](../drop-reuse-20261226/budget.md) 为精确读取特定终值另加了 \(M<\mathcal N(T)\) 的限制，此处不加。

给 \(c>0\)，令
\[
 \begin{gathered}
 R_c(t)=c E_a^{1/6}h^{5/12},\qquad
 O_c(t)=\int_{r\ge R_c(t)}p_+\,d\mu,\qquad
 J_c(t)=\mathbf1_{\mathcal C}\,[\mathcal N'-O_c]_+,\\
 0\le J_c\le\mathbf1_{\mathcal C}\min\{\mathcal N',
             [\int_{r<R_c}p\,d\mu]_+\}\quad\text{几乎处处}.
 \end{gathered}                                                   \tag{2}
\]
在接触集外最后的乘积按零计。\(J_c\) 给外部所有正贡献优先分配新增高度的机会，剩下的高度必须由内部供给。定义使用原积分的空间写法，未把 \(p\) 解释成已经包括局部输运通量的能量密度。特别地 \(\mathbf1_{\mathcal C}\int_{r<R_c}p_+\,d\mu\) 也可作较宽的判据输入。

## 2. 一个固定长度的窗口判据

取对数窗长 \(\ell>0\) 和 \(0<\alpha<1/8\)，记
\[
 d=1/8-\alpha,\qquad
 K_c=\frac{e^{2\alpha\ell}G_0^2}{d\,c^3},
 \qquad C_4 K_c^4<3/2 .                                         \tag{3}
\]
\(C_4\) 是[配对涡量稿 (3)](../paired-production-review-20261214/proof.md) 的固定常数。总能选足够大的固定 \(c\) 通过 (3)。若
\[
 \boxed{\qquad
  \limsup_{s\to\infty}\int_{t(s)}^{t(s+\ell)}J_c(t)\,dt
                               \ \le\ \alpha\ell ,
 \qquad}                                                        \tag{4}
\]
则可越过 \(T_*\) 延拓。等价的必要检验为，若 \(T_*\) 是首次奇异，任取满足 (3) 的 \(\ell,\alpha,c\)，上述上极限严格大于 \(\alpha\ell\)。这是任意晚仍有超额窗的陈述，不要求每窗都超额。

**外部估计。** 在 \(R_c\le r\le R_0\)，用 \(\int\Pi d\mu=1\) 和动能上界，
\[
 \begin{split}
 O_c&\le b_0+\sqrt{E_a}\left(\int_{R_c\le r\le R_0}
                                      \frac{\Pi^2}{r^2}\,d\mu\right)^{1/2}\\
 &\le b_0+\frac{\sqrt{E_a}\,G_0^2}{R_c^3\sqrt V}
   =b_0+\frac{G_0^2}{c^3 h^{5/4}\sqrt V}.                         \tag{5}
 \end{split}
\]
这是因为 \(\Pi/r^2=\Gamma^4/(Vr^6)\)。若该环为空只用第一项。这里没有把每个时刻的动能上界相加当成总耗散。指数 \(5/12\) 来自立方根，在临界尺度 \(\sqrt V\asymp h^{-1/4}\) 时使乘以 \(h\) 的外部上界为常数。保留 \(E_a^{1/6}\) 后，半径在 NS 缩放下具有长度量纲。

**保持临界幅度。** 记
\[
 w(s)=h^{1/4}\sqrt{V(a)}\,e^{2M(t(s))},\qquad w(s)^4\ge hV(t)^2 .
\]
只在 \(\mathcal C\) 上用 \(w=h^{1/4}\sqrt{V(t)}\)。由 (2)、(5)，在全前缀几乎处处有
\[
 \frac{dw}{ds}\le
  2\{h(J_c+b_0)-1/8\}\,w+\frac{2G_0^2}{c^3}.                    \tag{6}
\]
在未接触时 \(dw/ds=-w/4\)，无需把真实 \(V\) 换为更大的过去纪录来估计 (5)。这是引入运行最大值的理由。

取 \(\alpha<\beta<1/8\)。由 (4) 和 \(b_0\in L^1(dt)\)，所有充分晚的长 \(\ell\) 的窗上 \(J_c+b_0\) 积分至多为 \(\beta\ell\)。非负性保证任意晚段 \(x<y\) 有
\[
 \int_x^y h(J_c+b_0)ds\le\beta(y-x)+\beta\ell .
\]
将整窗和最后余窗分开即可，不需在线断言。对 (6) 用积分因子，
\[
 w(y)\le e^{2\beta\ell}e^{-2(1/8-\beta)(y-x)}w(x)
       +\frac{e^{2\beta\ell}G_0^2}{(1/8-\beta)c^3}.
\]
先固定足够晚的 \(x\)，取 \(y\to\infty\)，再取 \(\beta\downarrow\alpha\)，得到 \(\limsup w\le K_c\)。这一步保留幅度常数，没有从 \(o(S)\) 推出临界指数可积。

## 3. 为什么小幅度够用

用[原配对涡量 §2](../paired-production-review-20261214/proof.md) 的
\(J=\omega^r/r,\ G=\omega^\theta/r\) 的平方和 \(Y\)，梯度平方及轴迹和 \(Z\)，满足
\[
 Y'+Z\le C_4 V^2Y,\qquad
 \|U\|_\infty\le C_H(YZ)^{1/4},\qquad
 \int_a^{T_*}V^2dt<\infty\ \Longrightarrow\ \text{可延拓}.
\]
这些是本推导使用的上游解析输入。\(Y,Z\) 在本段专指配对量。由 (3) 可取 \(0<p_0<3/2\) 使晚时 \(C_4 h V^2\le p_0\)。Gronwall 给 \(Y\le C h^{-p_0}\)，再由上式在 \(h\in[H/2,H]\) 的一段上积分，\(\int Zdt\le C H^{-p_0}\)。故该段
\[
 \int\|U\|_\infty dt\le C H^{3/4}
              (\sup Y)^{1/4}(\int Zdt)^{1/4}
                         \le C H^{3/4-p_0/2}.
\]
按二进段可和。由 (1) 得 \(V\) 有界，再用上述延拓输入。证毕。常数 \(3/2\) 用在 \(C_4 h V^2\) 的严格上界上，没有声称最优。

## 4. 两个范围不同的推论

1. 对任一固定 \(c>0\)，只假定 (4) 仍得 \(\limsup hV^2\le K_c^4\)，一般不能仅靠这个有限上界延拓。[终端动能稿](trace.md) 说明若终点轴上没有相对于轴长奇异的动能分量，则任意固定 \(c>0\) 下 (4) 已足够。
2. 若只要求严格小于 \(5/12\) 的幂，可直接在 \(R(t)=C h^\lambda,\ 0<\lambda<5/12\) 上用同一定义。此时 (6) 的外力改成 \(2\sqrt{E_a}G_0^2 C^{-3}h^{5/4-3\lambda}\to0\)，故 (4) 给 \(w\to0\)。对 \(5/12\) 本身要保留 (3) 的常数或给出其他依据。
