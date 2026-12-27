# 换钟后的体积与原幅度

2026-12-27 · NS-01 · [原权重 (1)–(5)](measure.md) · [任意前段检验](amplitude.md)

## 1. 朝内的深度取正

沿上轮 (10) 的同一条回看路径，写
\[
 q=\int_0^t\frac{dl}{S_l^2},\qquad D_q=-\log S_{t(q)},\quad
 Y_q=Y_{t(q)}^{\rm old},\quad \tau_q=\tau_0-t(q).
\]
这里的 \(\tau_0\) 是回看起点的缩放时间，\(\tau_q\) 下降到零即停。用 \(\mathbf X_q=(D_q,Y_q,\tau_q)\) 标记状态，原场以 \(s=e^{-D}\) 读取。由 Itô 公式
\[
 \begin{split}
  dD_q&=(W_q-2)dq+\sqrt2\,dB_q,\qquad
  dY_q=-s_q^2 g_qdq+\sqrt2\,\eta s_qdB'_q,\qquad d\tau_q=-s_q^2dq,\\
  J_q&=\int_0^q W_l\,dl,\qquad
  Z_q^B=\sqrt 2 B_q-2q,\qquad
  D_q=D_0+J_q+Z_q^B .
 \end{split}                                                       \tag{6}
\]
其中 \(J_q\) 表示净输运，区别于原分量 \(J\) 和上轮的接收输出。\(B,B'\) 是两条独立标准布朗运动。可先在离轴有界区域上换钟，两个随机积分的二次变差均为 \(q\)，交叉变差为零。对任意线性组合用复指数鞅的条件特征函数即得二维布朗律，停下后可另接独立增量。等价地，从 (6) 出发作逆变换就给原方程。原径向漂移中的 \(3/S\) 在对数求导后留下系数二。单个光滑前缀上 \(U/s\) 有界，原回看中 \(S^{-2}\) 的漂移为 \(2(U/S)S^{-2}\)。乘适当时间衰减并停止可知到达任意小半径的概率趋零。大半径处漂移有界，故有限时段可放宽停止，且单条路径换钟长度几乎处处有限。

对任一回看子段 \(I'\)，按原物理时间的正长度 \(dt_{\rm phys}=\sigma^2s^2dq\)，有
\[
  \Delta q=\int_{I'}\frac{dt_{\rm phys}}{\rho^2},\qquad
  \Delta J=\int_{I'}\frac{u^r}{\rho}dt_{\rm phys},\qquad
  \int_{I'} W^2dq=\int_{I'}|u^r|^2dt_{\rm phys}.                     \tag{7}
\]
最后一项是这条扩散轨道上的量，未折算成真实流场的体积耗散。

## 2. 一份对所有起点共同的噪声

在期望与起点积分中，可让所有起点使用同一个 \(B,B'\)，因为每个起点的边际律不变。置
\[
  d\Gamma=\frac{dD\,dy\,d\tau}{NP},\quad d\Lambda=s^2d\Gamma,\quad
  m=s^2\chi M{\bf1}_{s>\delta_{\max}},\quad
  F=s^2|\Omega|,\quad G=|W|/s .
\]
由 (2)–(3)
\[
 \|m\|_1+\|m\|_2+\|m e^D\|_\infty\le C,\qquad
       \|F\|_2^2=\alpha,\qquad \|G\|_2^2\le\beta ,                    \tag{8}
\]
这里的范数都用 \(d\Gamma\)。起点 \(0\le D_0\le 3\log L+\log2\)。

对每个固定钟点 \(q\) 和几乎每个噪声样本，尚未停下的起点到 \(\mathbf X_q\) 的映射单射且保体积。先看 (6) 的漂移散度，
\[
      \partial_D(W-2)+\partial_y(-s^2g)+\partial_\tau(-s^2)
                         =-sW_s-s^2g_y=0 .
\]
为核对随机部分，置
\[
 \xi_q=D_q-\sqrt2 B_q,\qquad
 K_q=\sqrt2\,\eta\int_0^q e^{-\sqrt2 B_l}dB'_l,\qquad
 z_q=Y_q-e^{-\xi_q}K_q.
\]
\(\xi\) 有限变差。代入可知 \((\xi,z,\tau)\) 满足随机系数的普通微分方程，漂移为
\((W-2,-s^2g+e^{-\xi}K(W-2),-s^2)\)，其中各项在
\(D=\xi+\sqrt2 B,\ y=z+e^{-\xi}K\) 取值。额外的两项链式导数相消，散度仍为零。常微分方程流的行列式导数等于散度乘行列式，反向唯一性给单射。回到 \(D,Y,\tau\) 的变换也是行列式一。可在紧区域先做，再对保留下来的轨道放宽。无需从一个固定噪声推断所有起点的事件独立性。

## 3. 最重要的幅度估计

由 (8) 和上述换元，对任意只保留部分起点的指标 \(I_q\)，若在其上 \(J_q\le j\)，则逐噪声有
\[
 \boxed{\quad
 \int_{\rm 存活} m I_q |W_q\Omega_q|\,d\Gamma_0
                       \le C e^{j+Z_q^B}\sqrt{\alpha\beta} .
 \quad}                                                           \tag{9}
\]
因为 \(|W\Omega|=e^D FG\)，由 (6) 可把 \(m e^{D_0}\) 直接以上确界控制。剩下对 \(F G\) 只积一次。此处存活指尚未到入口时间，\(d\Gamma_0\) 为起点测度。

记 \(\bar c=s^2c,\ \bar a=s^2a_n,\ A_q=\int_0^q\bar a(\mathbf X_l)dl\)。换钟后 (4) 在钟点 \(q\) 的输入为 \(e^{-A_q}(\bar c h)_q\,dq\)，有 \(\bar c h\le2|W\Omega|\)。在任一已到达的钟点，条件期望下以后所有输入之和等于 \(e^{-A_q}Z(\mathbf X_q)\)。由此 (9) 既能处理输入，也能处理后面出现的 \(|W_q|Z(\mathbf X_q)\) 的主项。
