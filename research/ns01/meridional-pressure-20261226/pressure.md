# 子午净功越过 \(I/2\) 的精确条件

2026-12-26 · NS-01 · [摘要](README.md) · [同父涡量输运](transport.md) · [源的读取](sources.md) · [全前缀](gates.md)

## 1. 原来的两份净功

基准 [ace64200071cd6a5419003a09208189d091321c0](https://github.com/paynebrian713-stack/BRK/commit/ace64200071cd6a5419003a09208189d091321c0)。仍取三维全空间、黏性一、无外力的光滑有限能量轴对称不可压 NS 强解，无散初值在 \(H^k,\ k\ge3\)。固定 \(0<a<T<T_*<\infty\)，\(T_*\) 为假定的首次奇异时刻。本文在任意正规前缀上先做恒等变形，不预设有奇异解存在。记
\[
 d\mu=r\,dr\,dz,\quad d\xi=dr\,dz,\quad v=u^r,\quad b=u^z,\quad
 w=-v,\quad f=u^\theta,\quad F=f^2,\quad \Gamma=rf,\quad
 g=(w-1/r)_+,\quad \omega=\partial_z v-\partial_r b .
\]
旋流对缩放涡量 \(G=\omega/r\) 的源为 \(\partial_z J,\ J=F/r^2\)。与上次按组计量的 \(J_i\) 不同。令
\[
 \begin{split}
 A&=\tfrac13\int g^3d\mu,\quad D=\int g^3/r^2\,d\mu,\quad
 B_i=\int g|\partial_i g|^2d\mu,\quad B=B_r+B_z,\quad
 Y=\int g^4d\xi,\\
 I&=\int_a^T Ddt,\quad \mathcal B_i=\int_a^T B_i dt,\quad
 \mathcal B=\mathcal B_r+\mathcal B_z,\quad Y_T=\int_a^T Ydt .
 \end{split}
\]
采用[上次 (1)](../swirl-pressure-20261226/projection.md) 及[式 (25)](../swirl-pressure-20261226/share.md)。真压力为 \(p_b+p_\theta\)，子午项用分解后的
\[
 p_{A,b}=p_b+v^2-\mathcal A(v^2),\qquad
 \mathcal A h(r,z)=\int_r^\infty h(\rho,z)\,\frac{d\rho}{\rho}.
\]
记 \(P_b=\int g^2\partial_r p_{A,b}d\mu,\ P_\theta=\int g^2(\partial_r p_\theta-F/r)d\mu\)。则
\[
 \begin{split}
 Q_b&=\int_a^T P_bdt-2\mathcal B-A(T)+A(a),\qquad
 Q_\theta=\int_a^T P_\theta dt-Y_T/2,\qquad Q_b+Q_\theta=2I,\\
 L&=2I+2\mathcal B+Y_T/2+A(T)
     =A(a)+\int_a^T(P_b+P_\theta)dt .
 \end{split}                                                     \tag{1}
\]
\(L=L(T)\) 不要求单调。原 \(Y_T/2\) 已归于旋流项，下文用 \(Y_T\) 作接收函数的平方范数时不再扣它。

## 2. 只对子午压力完成平方

在每个 \(g>0\) 的径向连通区间按 \(gr\,dr\) 减均值，记 \(\pi=p_{A,b}-\overline p_{A,b}\)。在区间内
\[
 Z=2g_r+g/r=2\partial_z b-g/r,\qquad
 P_b=-\int g\pi Z\,d\mu,\qquad
 \int gZ^2d\mu=4B_r+D .
\]
这是[原压力稿 (5)–(6)](../inward-pressure-20261226/pressure.md) 的分部积分，交叉项为 \(4\int g^2g_r\,drdz=0\)。定义
\[
 \mathcal O_b=\int_a^T\int g\{\pi^2-(\pi+Z)^2\}\,d\mu dt .
\]
由此
\[
 \boxed{\quad Q_b-I/2=\mathcal O_b/2-2\mathcal B_z-A(T)+A(a).\quad} \tag{2}
\]
因此超过半份的充要条件是
\(\mathcal O_b\ge4\mathcal B_z+2[A(T)-A(a)]\)。终值的符号不可省略，压力平方很大本身也不充分。

**有限时段不能排除此分支。** 取离轴小环内光滑紧支撑的流函数 \(\psi\)，\(v=-\psi_z/r,\ b=\psi_r/r\)。令 \(\psi_z>1\) 于一个开集，另取非零光滑轴对称旋流支撑在 \(f e_\theta\) 光滑的离轴处并把幅度乘 \(\epsilon\)。这些是光滑无散有限能量初值，\(D(0)>0,\ Y(0)>0\)。在初时 \(P_\theta=O(\epsilon^2)\)，所以当 \(\epsilon>0\) 充分小，\(P_\theta-Y/2<0\)。由短时强解连续性，同一解的一段正时间内仍有该符号且 \(D>0\)。在其中取 \(0<a<T\)，(1) 给 \(Q_b>2I\)。这只是局部解举例，不是 \(I\to\infty\) 的反例。它也说明不能按 \(Q_b/(2I)\) 解读物理能量份额，另一项可能为负。

## 3. 另一个直接检验，向内速度需要什么涡量

由无散和旋度定义，有
\[
  (-\Delta_3+r^{-2})w=\partial_z\omega,\quad
  \Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}.
\]
在离轴处同一算子消去 \(1/r\)。用 \(g^2\) 测试得到
\[
  2B+D=-2\int g g_z\omega\,d\mu,\qquad
  \tfrac12\int g\omega^2d\mu
     =2B_r+D+2\int g(g_z+\omega/2)^2d\mu .                       \tag{3}
\]
正规前缀的活跃区离轴，远端可按[原正部检验](../inward-pressure-20261226/pressure.md) 截断。第二式由第一式展开平方。令 \(H=I+2\mathcal B\)，则
\[
 H^2\le4\mathcal B_z\int_a^T\int g\omega^2d\mu dt .
\]
若 \(Q_b\ge I/2\)，可再用 (2) 将 \(4\mathcal B_z\) 放宽为 \(\mathcal O_b-2[A(T)-A(a)]\)。这只是一条必要条件。(3) 本身对两个分支都成立。下一步将它的右侧原符号积分接回产生涡量的源。

## 4. 把子午压力化为对涡量的线性读取

[原压力稿 (3)](../inward-pressure-20261226/pressure.md) 中的子午部分给出
\[
 -\Delta_3 p_{A,b}
 =\partial_z\{2(\partial_r+r^{-1})(vb)+\partial_z(b^2-v^2+\mathcal A(v^2))\}.
\]
因 \(v_r+v/r=-b_z\)，括号中的 \(bb_z\) 抵消，故
\[
 \boxed{\quad-\Delta_3 p_{A,b}
         =2\partial_z\{-v\omega+\mathcal A(v\,v_z)\}.\quad}        \tag{4}
\]
对任意标量角向涡量 \(h\)，令
\[
 \mathcal V h=\partial_z(-\Delta_3+r^{-2})^{-1}(-\partial_z h),
 \qquad \mathcal R=\partial_r(-\Delta_3)^{-1}\partial_z,
 \qquad \mathcal P[h]=2\mathcal R\{-v h+\mathcal A(v\,\mathcal V h)\}.
                                                                    \tag{5}
\]
在真场上 \(\mathcal V\omega=v_z,\ \mathcal P[\omega]=\partial_r p_{A,b}\)。这里 \(\mathcal V\) 通过向量的全空间 Fourier 乘子 \(\xi_z^2/|\xi|^2\) 作用在 \(h e_\theta\) 上再取角向分量，正号来自两次轴向导数及一个负号。也可对径向向量作相同计算。全空间 \(L^2\) 代表排除额外的调和分量。

式 (5) 的另一个速度因子 \(v\) 总是原解。分拆 \(h\) 后各项线性相加，混合贡献仍保留。它给出一种固定的分配，不表示用该部分涡量另解一次 NS 得到的压力。
