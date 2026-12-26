# 把圆盘平均速度和它的真实动能一起扣除

2026-12-26 · NS-01 · [判断](README.md) · [选段与时窗](selection.md) · [压力估计](pressure.md)

## 1. 固定原解，明确哪一部分压力还要计算

沿用[上轮原解与接收](../signed-stress-20261226/slice.md)。三维全空间、无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，无散初值属 \(H^m,\ m\ge3\)，旋流非零。先在任一正则前缀内计算。写
\[
 \mathbf u=v e_r+f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 \omega=v_z-b_r,\quad d\mu=r\,dr\,dz,\quad Y=\int \omega^2d\mu,\quad
 A_z=\int b_z^2d\mu,\qquad V=\int f^4d\mu .
\]
角面积 \(2\pi\) 除去。\(p=p_B+p_\theta\) 取全空间衰减规范，\(-\Delta p_B=\partial_i\partial_j(B_iB_j)\)，另一项用 \(f^2e_\theta\otimes e_\theta\)，[交叉项二次散度为零](../signed-stress-20261226/supply.md)。记
\[
 {\cal M}g(r,z)=2r^{-2}\int_0^r g(\rho,z)\rho d\rho,\quad
 {\cal T}=1-{\cal M},\quad m={\cal M}b,\quad h=b-m,\quad W=v e_r+h e_z .
\]
此页 \(m\) 用作平均速度。由不可压及圆盘积分
\[
 m_z=-2v/r,\qquad m_r=2h/r,\qquad h_z=-v_r+v/r .                    \tag{1}
\]
在每个 \(R>0\) 上逐轴向位置有
\[
 \int_0^R |{\cal T}g|^2rdr=\int_0^R |g|^2rdr-\tfrac12R^2|{\cal M}g(R)|^2,
 \qquad {\cal M}(h^2)={\cal M}(b^2)-m^2 .                          \tag{2}
\]
对 \(r^2|{\cal M}g|^2/2\) 求导即得第一式。由紧支撑逼近，\({\cal T}\) 在全空间二范数上等距，\(\|{\cal M}\|_{2\to2}\le2\)。均值随半径而变。

**压力恒等式。** 有
\[
 \boxed{\quad -\Delta p_B=\partial_i\partial_j(W_i W_j) .\quad}       \tag{3}
\]
事实上，两个张量之差的二次散度为
\[
 \partial_z[\,2 r^{-1}\partial_r(r v m)+\partial_z(2bm-m^2)\,]
 =2\partial_z[v m_r+h m_z]=0
\]
用到 (1)。轴端由光滑性 \(v=O(r), h=O(r^2)\) 处理。\(W\) 有界且平方可积，故 \(W\otimes W\) 平方可积，压力唯一性可在平方空间中由 Fourier 变换确认。这里保留整个非局部压力。一般 \(\operatorname{div}_3 W=2v/r\)，不能把 \(W\) 当成另一条不可压解。

## 2. 在同一个柱面作差

定义
\[
 \begin{split}
 K_R^W&=\tfrac12\int_{r<R}|W|^2d\mu,\\
 G_W&=v_r^2+v_z^2+v^2/r^2+h_r^2+h_z^2+4h^2/r^2,\qquad
 D_R^W(S)=\int_S\int_{r<R}G_W\,d\mu dt,\\
 H_W&=\tfrac12(v^2+h^2)-{\cal M}(h^2)+{\cal T}p_B .
 \end{split}
\]
则对 \(S=[t_1,t_2]\)，有精确恒等式
\[
 \boxed{\begin{split}
 K_R^W(t_2)-K_R^W(t_1)+D_R^W(S)
  &=-R\int_S\int v(H_W+{\cal T}p_\theta)(R,z)\,dzdt\\
  &\quad+R\int_S\int(vv_r+hh_r)(R,z)\,dzdt
         +\int_S\int_{r<R}(v/r)f^2d\mu dt .
 \end{split}}                                                       \tag{4}
\]
证明从[上轮子午动能式 (32)](../signed-stress-20261226/supply.md) 出发。轴向方程取圆盘平均给
\[
 m_t+2vb/R+\partial_z{\cal M}(b^2+p)
       =2b_r/R+m_{zz}
\]
各项均在 \(R\) 读取。乘 \(R^2m/2\) 积 \(z\)，得到
\[
 \frac{d}{dt}\frac{R^2}{4}\int m^2dz
  =-R\int v[mb+{\cal M}(b^2+p)]dz
       +R\int m b_r dz-\tfrac12 R^2\int m_z^2dz.
\]
相减后储量按 (2) 化为 \(K_R^W\)，轴向梯度按 (2) 用在 \(b_z\) 上。对流括号用
\(b^2/2-mb-{\cal M}(b^2)=h^2/2-{\cal M}(h^2)-3m^2/2\)。
最后的 \(m^2\) 项由 \(\int v m^2 dz=-R\int\partial_z(m^3)dz/6=0\) 消失。径向耗散用
\[
 \int_0^R b_r^2rdr=\int_0^R(h_r^2+4h^2/r^2)rdr+2h(R)^2.
\]
边界 \(R h b_r=R h h_r+2h^2\) 正好消掉末项，得到 (4)。沿轴分部积分可先加截断，正则前缀的平方范数与有界性保证极限。离轴迹也可按几乎处处半径使用。

\({\cal T}p_B\) 是柱面压力和圆盘平均压力的差。实际原压力 \(p_B\) 和 (4) 的压力差将在后面分别估计。(4) 本身没有单独消去原流穿柱时携带的平均动能。

## 3. 消费者与成本

系统满足
\[
 \begin{split}
 &\omega^2=(v_z-h_r-2h/r)^2\le3G_W,\qquad
 \int G_Wd\mu=Y,\qquad
 K_R^W\le \tfrac12 R^2\int_{r<R}G_Wd\mu,\\
 &\int(v_r^2+v^2/r^2)d\mu=A_z,\qquad \int h_z^2d\mu=A_z .
 \end{split}                                                       \tag{5}
\]
全局等式由 (2)、上式径向耗散和全局无散恒等式。径向边界 \(h(R)^2\) 积 \(z\) 后可取一列趋于无穷的半径使之消失，正积分取极限即可。式 (5) 保留了原极内圈角涡量，未假设平均速度费用 \(\chi\) 小。

记 \(E(S)=\int_S Ydt,\ A(S)=\int_S A_zdt,\ P(S)=\int_S Vdt\)。\(P(S)\) 表示旋流四次量的时间积分。由 (2)、(5)，用 \(dR/R\) 积分柱面上的绝对误差有
\[
 \begin{split}
 \int_0^\infty R\int_S\int |v v_r+h h_r|dzdt\,\frac{dR}{R}
                  &\le C E(S),\\
 \int_0^\infty R\int_S\int |v{\cal T}p_\theta|dzdt\,\frac{dR}{R}
                  &\le\sqrt{A(S)P(S)},\\
 \int_S\int |v/r| f^2d\mu dt&\le\sqrt{A(S)P(S)}.
 \end{split}                                                       \tag{6}
\]
原 \(p_\theta\) 也满足第二行，因 \(\int p_\theta^2d\mu\le V\)。第一行直接用 \(W/r,\partial_r W\) 的二范数。这些界无需上轮对平均速度和半径对数的估计。
