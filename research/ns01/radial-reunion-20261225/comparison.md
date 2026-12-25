# 同一起点半径和方位下，径向与角度分离的联合估计

承接[主稿 (1)](proof.md)。本节只需两起点在子午面内初始半径相同、方位相同，轴向位置可以不同。两条路径用同一三维布朗运动。固定排序和 \(v\)，一切概率估计都先对原布朗分布成立，最后才与路径条件取交集。

## 1. 真实漂移与临界漂移的差别

记 \(a_i=R_i^{-1}\)，\(dq=(a_p^2+a_f^2)dw\)，
\[
 b_i=(u_i)_+-2a_i,\qquad n_i=(u_i)_-,\qquad
 dF=(a_p b_p-a_f b_f-a_p n_p+a_f n_f)dw .
\]
这里 \(b_i\) 是标量偏差，未改动真实漂移 \(b\)。有
\[
  \int_v^t (b_p^2+b_f^2)dw\le4{\cal D},\qquad
  \int_v^t(a_p n_p+a_f n_f)dw\le {\cal D},\qquad
               {\cal D}={\cal D}_p(t)+{\cal D}_f(t).
\]
令 \(z=\log(R_p/R_f)\)，\(\phi\) 为沿路径连续提升的方位角之差，\(m=\tanh z,\ y=1-\cos\phi/\cosh z\)。由[上稿径向与方位表示](../critical-cap-crossing-20261225/radius.md)，
\[
 \begin{split}
   dz&=-2m\,dq+dF+dN,\qquad d\phi=dM_\phi ,\\
   d\langle N\rangle&=d\langle M_\phi\rangle=2y\,dq,\qquad
             d\langle N,M_\phi\rangle=0,\\
   d(x_p-x_f)&=-m\,dq+dF .
 \end{split}                                                      \tag{C1}
\]
确实 \((a_p^2-a_f^2)/(a_p^2+a_f^2)=-m\)。横向噪声的两个差向量相差同一个九十度旋转，因此等长且正交。只用二次变差关系。先在离轴有界域停止，正规前缀上两条轨道几乎处处不碰轴，可穷竭。空间算子为
\[
            {\cal L}_0=y(\partial_z^2+\partial_\phi^2)-2m\partial_z
\]
并在 Itô 公式中另加 \(\partial_z(\cdot)\,dF\)。若仅用 \(z\)，即使 \(z=0\) 也可能 \(y>0\)。所以必须处理方位误差。

## 2. 一个带角度校正的函数

令 \(A=\cosh z-\cos\phi,\ b_0=m^2\)。先在 \(A>0\) 上定义
\[
         H=b_0/y,\qquad G=\log A-H/7 .
\]
以下的 \(A,H,G\) 均为本节的辅助函数。因 \(y=A/\cosh z\) 且 \(b_0\le y(2-y)\)，有 \(0\le H\le2\)。直接求导得
\[
 \begin{array}{ll}
 {\cal L}_0\log A=-2H, & y|\nabla\log A|^2=2-y,\\
 {\cal L}_0 H=2-6H-4b_0+2(H+b_0)^2,
     & y|\nabla H|^2=(1-b_0)H(4-b_0-2H)\le2 .
 \end{array}                                                      \tag{C2}
\]
例如 \(\partial_z m=1-b_0,\ \partial_z y=m(1-y)\)，
\((\partial_\phi y)^2=1-b_0-(1-y)^2,\ \partial_{\phi\phi}y=1-y\)。代入链式法则即可复算。最后一项用 \(H(4-2H)\le2\)。

由于 \(b_0\le2H\)，
\[
 {\cal L}_0 G=\frac{-2-8H+4b_0-2(H+b_0)^2}{7}\le-2/7,\qquad
    y|\nabla G|^2\le128/49 .                                    \tag{C3}
\]
校正前在半径相同、角度不同的位置，\({\cal L}_0\log A\) 恰好为零。校正后该处仍有严格负漂移。

取 \(p_0=1/12\) 及
\[
     P=\frac1{p_0}\log(1+\exp(p_0 G)),\qquad
     l=\frac{\exp(p_0 G)}{1+\exp(p_0 G)} .
\]
由 \(0\le H\le2\) 和 \(\cosh z\le1+A\)，有 \(l\asymp\min(1,A^{p_0})\asymp y^{p_0}\)。据 (C3)
\[
 {\cal L}_0 P
 =l{\cal L}_0 G+p_0 l(1-l)y|\nabla G|^2
 \le -(2/7-128p_0/49)l\le-c y^{p_0},\qquad
 y|\nabla P|^2\le C y^{2p_0}.                                  \tag{C4}
\]
本节选择的 \(1/12\) 仅为满足正余量的方便幂次，未主张最优。

## 3. 初始时 \(A=0\) 的处理

取光滑截断 \(\chi\)，在 \([0,1]\) 为零，在 \([2,\infty)\) 为一，取值在 \([0,1]\)。对 \(0<\delta<1/4\)，令 \(P_\delta=\chi(A/\delta)P\)，在 \(A=0\) 处补零。这是真正沿原路径使用的光滑非负函数，起始值为零。

在 \(\delta\le A\le2\delta\) 有 \(y\asymp\delta\)，
\[
 P=O(\delta^{p_0}),\quad
 |\nabla A|=O(\sqrt\delta),\quad |{\cal L}_0 A|=O(\delta).
\]
最后两式可从 \(|\nabla A|^2=A(\cosh z+\cos\phi)\) 和 \({\cal L}_0 A=y(\cosh z+\cos\phi)-2m\sinh z\) 读出。因此截断的一阶导数至多 \(C/\sqrt\delta\)，其 \({\cal L}_0\) 至多常数。用乘积公式和 (C4)，包括 \(A\le\delta\) 和 \(A\ge2\delta\) 两侧，得到
\[
 \begin{split}
  {\cal L}_0P_\delta&\le-c y^{p_0}+C\delta^{p_0},\\
  y|\nabla P_\delta|^2&\le C y^{2p_0}\le C' y^{p_0},\\
  |\partial_z P_\delta|^2&\le C\delta^{p_0-1}y^{p_0},\qquad
  |\partial_z P_\delta|\le C\delta^{p_0-1/2}.
 \end{split}                                                       \tag{C5}
\]
在 \(A\ge\delta\) 用 \(y\ge\delta/(1+\delta)\)。这避免了直接从奇异初值对 \(\log A\) 作积分。

## 4. 同一对轨道的全部前缀

记 \(Y_0(u)=\int_v^u y^{p_0}dq\)，\({\cal D}(u)={\cal D}_p(u)+{\cal D}_f(u)\)。令 \(M_\delta\) 为 \(P_\delta\) 的 Itô 局部鞅部分。由 (C5)
\[
 \langle M_\delta\rangle_u\le C Y_0(u),\qquad
 \left|\int_v^u\partial_zP_\delta\,dF\right|
  \le C\sqrt{\delta^{p_0-1}Y_0(u){\cal D}(u)}
             +C\delta^{p_0-1/2}{\cal D}(u).
\]
第一项将 \(a_i\) 放入 \(dq\)，对 \(b_i\) 用平方积分。第二项对负速度只用一阶带权积分。吸收第一项的一部分后，
\[
  P_\delta(u)+\tfrac c2 Y_0(u)
    \le C\{\delta^{p_0}q(u)+\delta^{p_0-1}{\cal D}(u)\}+M_\delta(u).
\]
选固定且充分小的 \(\xi>0\)，使 \(\xi\langle M_\delta\rangle_u/2\le cY_0(u)/4\)。对非负局部鞅 \(\exp(\xi M_\delta-\xi^2\langle M_\delta\rangle/2)\) 停在首次越界时。故对任意 \(b_*>0\)，除去概率至多 \(\exp(-\xi b_*)\) 的事件，所有 \(u\in[v,T]\) 同时满足
\[
 \boxed{\qquad
     Y_0(u)\le C\{\delta^{p_0}q(u)
                 +\delta^{p_0-1}{\cal D}(u)+b_*\}.
       \qquad}                                                    \tag{C6}
\]
只在这之后选取满足某项路径检验的时刻。该式还适用于控制项不小的轨道，但右边可能失去改进。

特别取[主稿](proof.md) 的 \(\delta=\delta_0=H_0/L,\ b_*=B_0=L\delta_0^{1/12}\)。一旦 \(q(u)\le C L,\ {\cal D}(u)\le128H_0\)，就有 \(Y_0(u)\le C'B_0\)。两项前件沿时间非降，因此这次概率估计对同一前史上所有合格的接收共用。例外概率能否压过 \(e^{x_i}\) 的放大，需要再用[分离稿 §4](cycles.md) 的加权积分检验。
