# 从小圆盘出发的伴随密度

供[局部涡量引理 (V8)–(V10)](local.md)使用。这里只用一个正则时间条带。下述核估计采用 Nash 不等式和指数加权方法，可对照 [Hallgren 关于 Nash 与 Fabes–Stroock 方法的讲义](https://maxhallgren.github.io/notes/NashHarnack.pdf)。这里直接推导所用的时变漂移版本，保留漂移在时间上的一次积分。

## 1. 两个所需估计

设 \(0<\epsilon\le1,\ 0<T_0\le1\)。令 \(Q(h,y)=q(-h,y)\) 为二维平面上的光滑截断漂移，
\[
           \int_0^{T_0}(\|Q\|_\infty+\|\operatorname{div}Q\|_\infty)\,dh
                       \le1/128 .
\]
固定 \(\rho_*\in C^\infty_c(B_2)\) 非负、积分一、在 \(B_1\) 上有正下界。令 \(0<d\le1/64\)，解
\[
 \partial_h\rho=\epsilon\Delta\rho+\operatorname{div}(Q\rho),\qquad
 \rho(0,y)=d^{-2}\rho_*(y/d).
\]
质量始终为一，正时间严格为正。需要
\[
 \sup_{0<h\le T_0,\ |y|\ge1/8}\rho(h,y)\le C e^{-c/\epsilon},
 \qquad
 \epsilon\int_0^{T_0}\int_{\mathbb R^2}
           \frac{|\nabla\rho|^2}{\rho}\,dy\,dh\le C\log(e/d).
 \tag{D1}
\]
第一项不能留 \(d^{-2}\) 损失，因为之后还要对任意小的半径求和。

## 2. 远处的密度

固定向量 \(p\)，设 \(v=e^{p\cdot y}\rho\)，则
\[
 \partial_h v=\epsilon\Delta v+(Q-2\epsilon p)\cdot\nabla v+
         (\operatorname{div}Q-p\cdot Q+\epsilon|p|^2)v .
\]
记 \(a(h)=\epsilon|p|^2+|p|\|Q\|_\infty+\|\operatorname{div}Q\|_\infty\)。在任意小段 \([s,t]\) 上，\(v\) 及其按时间倒转的对偶传播均满足
\[
 \frac{d}{dh}\|v\|_1\le a\|v\|_1,\qquad
 \tfrac12\frac{d}{dh}\|v\|_2^2
   \le-\epsilon\|\nabla v\|_2^2+a\|v\|_2^2 .
\]
对偶式的漂移反号且零阶项减去 \(\operatorname{div}Q\)，相关系数按相同时间倒转。可先对非负光滑数据分部积分，一般数据以正性控制。为避免先假设指数尾，可在大圆盘上取零边值，所得常数与圆盘无关，再用穷尽极限。

消去因子 \(\exp(\int_s^t a)\) 后，用二维 Nash 界
\(\|v\|_2^4\le C\|v\|_1^2\|\nabla v\|_2^2\)。此式由傅里叶变换按频率 \(R\) 切分，上界 \(CR^2\|v\|_1^2+R^{-2}\|\nabla v\|_2^2\) 后优化得到。积分平方范数的微分不等式，得到两种传播的 \(L^1\to L^2\) 范数至多为
\(C(\epsilon(t-s))^{-1/2}\exp(\int_s^t a)\)。分时段前半用此界，后半用对偶的 \(L^2\to L^\infty\) 界。于是
\[
 \rho(h,y)\le \frac{C}{\epsilon h}
  \exp\left(-p\cdot y+2d|p|+\epsilon h|p|^2
                +|p|\int_0^h\|Q\|_\infty+\int_0^h\|\operatorname{div}Q\|_\infty\right).
\]
在 \(|y|\ge1/8\)，有 \(|y|-2d-\int_0^h\|Q\|_\infty\ge |y|/2\)。取 \(p=y/(4\epsilon h)\)，得到 \(C(\epsilon h)^{-1}\exp(-|y|^2/(16\epsilon h))\)。这给出第一项。对每一固定前缀的光滑有界漂移，全空间解也可用质量守恒的扩散过程构造，有限时间从大圆盘逃逸的概率趋零。

## 3. 密度梯度

令 \(H(h)=\int\rho\log\rho\)。对方程积分可得
\[
 H'(h)=-\epsilon\int|\nabla\rho|^2/\rho+\int(\operatorname{div}Q)\rho .
\]
漂移项的符号来自 \(-\int Q\cdot\nabla\rho\)。例如可先用
\((\rho+\delta)\log(\rho+\delta)-\delta\log\delta\) 及无穷远截断。固定 \(\delta>0\) 时对扩散项截断余项作二次分部积分，余项消失。漂移项对应的原函数为 \(\rho-\delta\log(1+\rho/\delta)\)，介于零与 \(\rho\) 间。再用上节尾界和单调收敛令 \(\delta\downarrow0\)，初始熵有限。

初始熵为 \(2\log(1/d)+\int\rho_*\log\rho_*\)。上节尾界给二阶矩一致有界，与归一化高斯密度的相对熵非负给 \(H(T_0)\ge-C\)。时间积分即得 (D1) 第二项。
