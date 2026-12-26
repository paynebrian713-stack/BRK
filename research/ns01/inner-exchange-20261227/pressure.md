# 缩放后压力的全空间分布估计

2026-12-27 · NS-01 · [判断](README.md) · [缩放 (13)–(17)](scaling.md) · [取极限](limit.md)

## 1. 压力源及测试算子

令 \(D_\eta=(\partial_{x_1},\partial_{x_2},\eta\partial_y)\)。在[式 (15)](scaling.md) 中
\[
 -(\Delta_x+\eta^2\partial_{yy})\Pi
        =D_{\eta,i}D_{\eta,k}F_{ik},\qquad
 F=(\eta U,g)\otimes(\eta U,g)+ j^2 e_\theta\otimes e_\theta .       \tag{18}
\]
这里 \((\eta U,g)\) 是子午速度整体乘同一个因子 \(\sigma^2/d\)。轴对称交叉张量的第一次散度为纯角向，第二次为零。也可从原压力方程先删去交叉项再变换。采用全空间 Fourier 乘子
\[
 P_{ik}^\eta=D_{\eta,i}D_{\eta,k}
                  (-\Delta_x-\eta^2\partial_{yy})^{-1},
\]
按 \(L^2\) 对偶移至固定光滑紧支撑测试 \(\varphi(x,y)\)。测试可穿过轴线。每个原场的压力由这个乘子确定，不留任意谐函数。

## 2. 三项统一测试界

对 \(0<\eta\le1\)，有
\[
 \begin{split}
  \||x|^2 P_{ik}^\eta\varphi\|_\infty+
  \||x| P_{ik}^\eta\varphi\|_3 &\le C_\varphi,\\
                \|P_{33}^\eta\varphi\|_{3/2}&\le C_\varphi\eta^{2/3}.
 \end{split}                                                       \tag{19}
\]
第一行在有界横向区域内，由乘子模至多一，用 Plancherel 和 Fourier 反演得全空间二范数与无穷范数界，再插值得三范数。为核对远尾，记 \(z\) 为测试卷积中轴向的差变量。基本解为
\[
 G_\eta(x,z)=(4\pi\eta)^{-1}(|x|^2+z^2/\eta^2)^{-1/2}.
\]
在 \(x\ne0\) 上有
\[
 \int |D_{\eta,i}D_{\eta,k} G_\eta(x,z)|dz\le C|x|^{-2},
 \qquad
 \int |D_{\eta,3}G_\eta(x,z)|dz\le C|x|^{-1}.
\]
只对与测试横向支撑分离的点用二阶核点值。若 \(s=|x|\) 大于测试横向支撑半径两倍且大于一，轴向卷积给
\(\|P_{ik}^\eta\varphi(x,\cdot)\|_{L^p_y}\le C_\varphi s^{-2}\)
对 \(p=3,\infty,3/2\) 成立。由 \(\int_1^\infty s^{-3}sds<\infty\) 得第一行的远尾。

对 \(P_{33}^\eta\)，将一个轴向导数留在测试上，使用
\(P_{33}^\eta\varphi=D_{\eta,3}G_\eta*(\eta\partial_y\varphi)\)。
一阶核局部可积，此式包括分布导数在重叠区域的全部贡献。因 \(|x|^{-1}\) 在二维局部可积，轴向 \(3/2\) 范数在有界横向区内为 \(O_\varphi(\eta)\)，远处为
\(O_\varphi(\min\{\eta/s,s^{-2}\})\)。
取 \(3/2\) 次方按 \(sds\) 积分，以 \(1/\eta\) 为分界，用
\[
 \int_1^{1/\eta} (\eta/s)^{3/2}sds+
 \int_{1/\eta}^\infty s^{-3}sds\le C\eta .
\]
常数可依测试支撑半径，取 \(2/3\) 次方得 (19)。这些估计没有假定速度在轴向有紧支撑，也没有应用未缩放的压力核去代替 \(G_\eta\)。

## 3. 逐项检验

对 (18) 的横向、混合、轴向和旋流项分别作 Hölder 估计，
\[
 \begin{split}
 |\langle\Pi,\varphi\rangle|
 \le C_\varphi\big(&\eta^2\|U/s\|_2^2+
       \eta\|U/s\|_2\|g\|_6+
       \eta^{2/3}\|g\|_6^2+\|j^2\|_2\big).
 \end{split}                                                       \tag{20}
\]
其中混合项使用 \(1/2+1/6+1/3=1\)，角向项使用乘子的二范数收缩。根据 (16)，在任意 \(0<T\le L\) 上
\[
  \boxed{\quad
  \int_{-T}^0 |\langle\Pi,\varphi\rangle|d\tau
      \le C_\varphi T\big[(\eta^2+\eta+\eta^{2/3})M+\eta\sqrt M\big] .
  \quad}                                                           \tag{21}
\]
对时间可变且处于同一紧支撑、有限阶测试范数统一受控的光滑测试同样成立。换成 \(\partial_y\varphi\) 可直接处理轴向方程中的压力梯度。

(21) 控制固定缩放测试上的分布读数。它不允许把测试换成随解剧烈变化的 \(h_z\)，也没有断言柱内全部压力交换很小。下一页先在动量方程中取极限，再证明极限的标量耗散关系。
