# 旋流压力与离心项的合并，以及带权平方恒等式

2026-12-26 · NS-01 · [上游 76e4f01](https://github.com/paynebrian713-stack/BRK/commit/76e4f01ce904df421ca38fcf0e111fb0aa1cae56) · [摘要](README.md) · [时间接续](storage.md) · [远处来源](distance.md)

## 1. 保持上一次的三次速度矩

三维全空间、无外力、黏性一，取光滑有限能量轴对称不可压 NS 强解，初值无散且在 \(H^k,\ k\ge3\)。固定 \(0<a<T<T_*\) 的正规前缀，\(T_*<\infty\) 是候选首次奇异时刻。记
\[
 d\mu=r\,dr\,dz,\quad d\xi=dr\,dz,\quad
 v=u^r,\quad b=u^z,\quad f=u^\theta,\quad w=-v,\quad
 g=(w-1/r)_+,\quad F=f^2,\quad \Gamma=rf .
\]
本次专用[前稿 (15)–(16)](../inward-pressure-20261226/growth.md) 的 \(\alpha=0\)。在 \(d\mu\) 下令
\[
 A=\tfrac13\int g^3d\mu,\quad B=\int g|\nabla g|^2d\mu,\quad
 D=\int g^3/r^2d\mu,\quad Y=\int g^4/r\,d\mu=\int g^4d\xi .
\]
真压力分为子午速度张量与旋流速度张量两项 \(p=p_b+p_\theta\)，轴对称性使混合项的二次散度为零。沿用[压力稿 (3)–(4)](../inward-pressure-20261226/pressure.md)，写
\[
 I_v=\int_r^\infty v^2\,\frac{d\rho}{\rho},\qquad
 I_f=\int_r^\infty f^2\,\frac{d\rho}{\rho},\qquad
 p_{A,b}=p_b+v^2-I_v,\quad p_{A,\theta}=p_\theta+I_f .
\]
原积分中的 \(v,f\) 在 \((t,\rho,z)\) 取值。令
\[
 P_b=\int g^2\partial_r p_{A,b}\,d\mu,\qquad
 P_\theta=\int g^2(\partial_r p_\theta-F/r)\,d\mu
          =\int g^2\partial_r p_{A,\theta}\,d\mu .
\]
则
\[
 \boxed{\qquad A'+2B+2D+\tfrac12Y=P_b+P_\theta .\qquad}          \tag{1}
\]
这里 \(P_b\) 用了分解后的子午压力。若坚持用真子午压力项，等价写法为
\[
 A'+2B+2D+\int g^2/r^3\,d\mu=\int g^2\partial_r p_b\,d\mu+P_\theta .
\]
第二式没有 \(Y/2\) 这一份。后面的比较选择第一式，不能把第一式的费用拿到第二式再减。\(P_\theta\) 中的离心项已完整计入。

## 2. 在子午平面上得到收缩算子

对固定切片定义
\[
                  Z=\mathcal T F=F-r\partial_r p_\theta .
\]
于是 \(P_\theta=-\langle g^2,Z\rangle_\xi\)。关键是这个等式使用 \(d\xi\)。泊松方程给
\[
 -\Delta_3 p_\theta=-F_r/r,\qquad
 (-\partial_{rr}+r^{-1}\partial_r-\partial_{zz}) Z=-\partial_{zz}F .
 \tag{2}
\]
直接验证可用 \(D_1=-\partial_{rr}-r^{-1}\partial_r+r^{-2}\)，有
\(D_1(F/r)=-\partial_r(F_r/r)\) 以及
\((D_1-\partial_{zz})\partial_rp_\theta=-\partial_r(F_r/r)\)。相减后乘 \(r\) 得 (2)。

对 \(z\) 作酉 Fourier 变换，频率 \(\zeta\ne0\)。固定频率时乘 \(\overline{\widehat Z}\) 取实部，在 \(dr\) 下积分，
\[
 \zeta^2\left(\operatorname{Re}\int\widehat F\overline{\widehat Z}\,dr
                          -\int|\widehat Z|^2dr\right)
   =\int\left(|\partial_r\widehat Z|^2+
                    \frac{|\widehat Z|^2}{2r^2}\right)dr .
 \tag{3}
\]
其中一阶项来自 \(\tfrac12\int r^{-1}\partial_r|\widehat Z|^2dr\)。轴上 \(Z=O(r^2)\)。零频率无需除法，在实线 Fourier 积分中它是零测集。故
\[
 \|\mathcal T F\|_\xi^2\le\langle F,\mathcal T F\rangle_\xi,\qquad
 \mathcal R=1-2\mathcal T,\qquad
 \|\mathcal R F\|_\xi^2
   =\|F\|_\xi^2-4\{\langle F,Z\rangle_\xi-\|Z\|_\xi^2\}
   \le\|F\|_\xi^2 .                                               \tag{4}
\]
没有使用 \(\mathcal T\) 在 \(d\xi\) 中自伴或是幂等投影。

**极限和边界。** 可先取光滑紧支撑、离轴的轴对称标量 \(F\)，用全空间 Newton 解。其压力是二次散度输入的势，远端一阶导数为 \(O(|x|^{-4})\)，轴上径向导数为 \(O(r)\)。于是 \(Z,\partial_r Z,Z/r\in L^2(d\xi)\)。用截断及 Plancherel 在几乎每个频率上作径向分部积分即可得 (3)。紧支撑输入在 \(L^2(d\xi)\) 稠密，(4) 给有界延拓。真实正规切片上 \(F\) 同时属于 \(L^2(d\mu)\) 与 \(L^2(d\xi)\)。后者由近轴 \(f/r\in L^2(d\mu)\)、\(f\) 有界和远离轴的四次可积性得到。可同时在两个范数逼近。压力公式对 \(F e_\theta\otimes e_\theta\) 在三维 \(L^2\) 连续，故离轴分布极限仍是 \(Z=F-r\partial_r p_\theta\)，原积分等式得以保留。

## 3. 保留负的同点重叠

用 \(U_4=\int F^2d\xi,\ C=\int g^2F d\xi\)。由 (4)，
\[
       P_\theta=\tfrac12\langle g^2,\mathcal R F\rangle_\xi
                          -\tfrac12 C
                 \le\tfrac12(\sqrt{Y U_4}-C).                    \tag{5}
\]
同点的大旋流和高速向内运动重合时，对合力正功的上界有一项负贡献。若只对压力和离心项分别取绝对值，此处会丢失这项。

为避免重复使用 \(Y\)，预先选 \(0<\sigma\le1\)。有精确式
\[
 \begin{split}
 P_\theta-\tfrac{\sigma}{2}Y
    &=\tfrac1{8\sigma}U_4-\tfrac12 C-\mathcal L_\sigma,\\
 \mathcal L_\sigma
    &=\frac{\|2\sigma g^2-\mathcal R F\|_\xi^2+
              \|F\|_\xi^2-\|\mathcal R F\|_\xi^2}{8\sigma}\ge0 .
 \end{split}                                                     \tag{6}
\]
\(U_4\) 比[上一轮二次动能稿 (12)](../inward-pressure-20261226/renewal.md) 中的 \(V=\int f^4d\mu\) 多一个 \(1/r\) 权，不能直接宣布时间可积。[时间接续](storage.md) 正面处理这项。
