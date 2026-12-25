# 同一父解上，旋流和已经生成的涡量怎样传播

接[主稿](proof.md)。本节固定 \(a\le v<t\le T<T_*\)，\(b=(u^r,u^z)\) 为同一真实子午漂移，\(d\mu=r\,dr\,dz\)，\(U=u^r/r\)。使用真实方程的线性传播给场的不同来源加标签，不将任何标签代回 NS 重新求解速度。

## 1. 传播因子的差别

令 \(f=u^\theta,\ \Gamma=rf,\ G=\omega^\theta/r,\ \omega=\omega^\theta\)。记 \(\Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}\)，
\(L_{-1}=\Delta_3-2r^{-1}\partial_r\)。旋流方程及乘 \(r\) 的形式可对照 [Koch、Nadirashvili、Seregin、Šverák，§5 式 (5.7) 及 (5.11) 后的方程](https://arxiv.org/pdf/0709.3599#page=14)。在本记号下
\[
 \begin{split}
  (\partial_t+b\cdot\nabla)f&=\Delta_3 f-(U+r^{-2})f,\\
  (\partial_t+b\cdot\nabla)\Gamma&=L_{-1}\Gamma,\\
  (\partial_t+b\cdot\nabla)\omega
       &=\Delta_3\omega+(U-r^{-2})\omega
                       +r\,\partial_z((f/r)^2).
 \end{split}                                                     \tag{A1}
\]
最后一式由[上游 (L1)](../entry-and-recent-swirl-20261225/local.md) 的 \(G\) 方程乘 \(r\) 得到。有真实源时逐次用 Duhamel 公式，以下讨论每一出生后的齐次传播。

在物理测度下 \(b\) 无散。用三维扩散 \(dX_w=b(w,X_w)dw+\sqrt2\,dB_w\)，角度在轴对称函数中省去，记
\(I=\int_v^t U(w,X_w)dw,\ Q=\int_v^t R_w^{-2}dw\)，\(R_w\) 为路径半径。对终端测试函数的实际配对，旋流速度与方位涡量的因子分别为
\[
                  e^{-I-Q},\qquad e^{I-Q}.                     \tag{A2}
\]
从物理配对的反向方程用 Itô 乘积公式可得，轴端用有界离轴圆筒停止再穷竭，见[上稿 (T2)–(T3)](../outward-source-return-20261225/transfer.md)。正规紧前缀上 \(U\) 有界，\(-r^{-2}\) 为吸收势，原正半径路径几乎处处不触轴。此式中的指数是核内的权，不能把两份终端场的比值直接定为两个指数之比。若[上稿 (7)](../outward-source-return-20261225/proof.md) 中 \(\gamma=0\)，有 \(I=(1+o(1))\log(1/\kappa),\ Q=(1/2+o(1))\log(1/\kappa)\)，两因子分别为 \(\kappa^{3/2+o(1)}\) 和 \(\kappa^{-1/2+o(1)}\)。

## 2. 一片近轴区域能向接收环输送多少旋流

令 \(\mathcal C(t,v)\) 为 (A1) 的环量传播算子。它正，且
\[
                  \|\mathcal C(t,v)h\|_{4,\mu}\le\|h\|_{4,\mu}.
                  \tag{A3}
\]
令 \(p=\mathcal C(t,v)h\)。在离轴有界圆筒先取零边界，乘 \(p^3\) 积分。\(b\) 在物理测度下无散，多出的 \(-2\partial_r/r\) 给两端 \(p^4\) 的边界差，均为零。于是
\[
            \tfrac14(\|p\|_4^4)'=-3\int p^2|\nabla p|^2d\mu .
\]
最大值原理、正数据单调穷竭和 Fatou 给 (A3)，有符号数据由正包络控制。该传播在真实 \(\Gamma\) 上取零轴迹分支。确实，固定正规前缀上 \(\Gamma=O(r^2)\) 于轴附近，远处至多线性增长。将内半径 \(\epsilon\) 上的误差用 \(C_T\epsilon^2\) 控制，外边界距离 \(n\) 的误差用 \(C_T e^{K(t-v)}(1+r^2+z^2)/n\) 控制，\(K\) 足够大。比较后在每个固定点放宽边界得 \(\mathcal C(t,v)\Gamma(v)=\Gamma(t)\)。无须假设整场环量属于 \(L^4\)。

取接收半径 \(R\le r<2R\)、\(0<h\le1\)。定义
\[
 f_{\rm in}(v;t)=r^{-1}\mathcal C(t,v)
                  [\,\mathbf1_{r_0\le hR}\Gamma(v)\,],
 \quad f_{\rm ext}(v;t)= f(t)-f_{\rm in}(v;t),\qquad
 D_{v,R}(t)=\frac Rr\mathcal C(t,v)|f(v)|.
\]
\(r_0\) 为该份旋流在时刻 \(v\) 的半径。依正性和 (A3)，在接收环上
\[
 \boxed{\quad
   |f_{\rm in}|\le hD_{v,R},\qquad
   \int_{R\le r<2R}D_{v,R}^4d\mu\le V(v),\qquad
   \int_{R\le r<2R}|f_{\rm in}|^4d\mu\le h^4 V(v).
        \quad}                                                    \tag{A4}
\]
第一式也控制把该区域内初值先取绝对值后的传播，故对其中任意子区域成立。又由[环量上界 (4)](../ns01-maintenance-review-20261225/proof.md) 和最大值原理，
\[
             |f_{\rm in}|+|f(t)|+|f_{\rm ext}|\le C/R
                   \quad(R\le r<2R,\ R\le R_0).                 \tag{A5}
\]
这是以 \(v\) 的切片区分来源，不断言旋流就在 \(v\) 产生。区域可以含涡量出生半径的全部固定倍数，旋流可沿任意允许路径到达接收环。

## 3. 后面必须补的估计

从 (A4) 不能直接把 \(h^4\) 乘到上稿总功上。每个 \(v\) 的终端函数不同，原出生导数、涡量放大和接收权可以相关。还需处理 \(f(t)^4-f_{\rm ext}^4\) 的混合项。分别见[合计估计](aggregate.md)与[半径分档](shells.md)。
