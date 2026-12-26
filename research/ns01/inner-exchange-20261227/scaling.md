# 两个长度下的单时刻检验

2026-12-27 · NS-01 · [判断](README.md) · [完整压力](pressure.md) · [非零读数](reception.md)

这条证明独立于[双柱面检验](annulus.md)和上轮的峰值估计。只用[记号 (1)、Hodge 核及矩 (5)](exchange.md)。为便于复核，先提出一个不需要越线档位或 \(\lambda\) 的命题。

## 1. 单时刻命题

取一列无外力、黏性一、光滑轴对称全空间 NS 正则时段，场可不同。要求每个闭时段上有上述有限能量和正则性，压力按全空间归一化。以下量可随序号改变。选终点 \(t\)、长度 \(d>0,\ \sigma=\eta d\)，记
\[
 H_{\eta,d}(w)=d\,[\eta^4(Y(w)+V(w))+\eta^2 A_z(w)] .
\]
设 \(\eta\to0,\ L\to\infty\)，正则时段包含 \([t-L\sigma^2,t]\)，并有固定 \(M<\infty\) 使
\[
   \sup_{0<q\le L\sigma^2}\frac1q\int_{t-q}^t H_{\eta,d}(w)dw\le M .
                                                                    \tag{13}
\]
则本稿的候选结论是
\[
 \boxed{\qquad d^2\sup_{r\ge d,\ z\in\mathbb R}
          |U_{<\sigma}(t,r,z)|\ \longrightarrow\ 0 .\qquad}         \tag{14}
\]
这里 \(U_{<\sigma}\) 是当时真实角涡量只取内圈后作 Hodge 反演的速度商 \(v/r\) 的贡献。它对源积分保留符号。若先对每个源点取绝对值，此结论没有证明。

等价的有限说法为，给定 \(M\) 和正容差 \(\epsilon\)，存在 \(L_0<\infty,\eta_0>0\)，只要 \(0<\eta\le\eta_0\)，在末端长度 \(L_0\sigma^2\) 上满足 (13)，则 (14) 左侧不超过 \(\epsilon\)。若无这种常数，取 \(L_0=n,\eta_0=1/n\) 即构成反例序列。没有给出有效常数或收敛速率。

## 2. 尺度变换

横向坐标 \(x\in\mathbb R^2,\ s=|x|\)，轴向坐标 \(y\in\mathbb R\)，时间 \(-L\le\tau\le0\)。在原坐标
\[
   (r,z,w)=(\sigma s,z_0+d y,t+\sigma^2\tau)
\]
读取场，轴向中心 \(z_0\) 可逐个时段任意平移一次。置
\[
 U=\sigma v e_r,\qquad g=\sigma^2 b/d,\qquad
 j=\sigma^2 f/d,\qquad \Pi=\sigma^4p/d^2 .
\]
\(U\) 是二维横向向量，与原速度商 \(U_{<\sigma}\) 区分。以下空间积分按 \(dx\,dy/(2\pi)\)，角向不变时为 \(sdsdy\)。直接由不可压和轴向动量得
\[
 \operatorname{div}_x U+g_y=0,\qquad
 g_\tau+ U\cdot\nabla_x g+g g_y
        =\Delta_x g+\eta^2 g_{yy}-\partial_y\Pi .                   \tag{15}
\]
速度的两种缩放不同，因此压力的二次数据也要一起变换，详见[压力页](pressure.md)。

对 \(0<T\le L\)，置 \(J_T=[t-T\sigma^2,t]\)。根据 \(rdr\,dz\,dw=\sigma^4 d\,sds\,dy\,d\tau\)，
\[
 \begin{split}
 \int_{-T}^0\|\nabla_x g\|_2^2d\tau
    &=\eta^2 d^{-1}\int_{J_T}\|b_r\|_{2,\mu}^2dw,\\
 \int_{-T}^0\|g_y\|_2^2d\tau
    &=d^{-1}\int_{J_T} A_z\,dw
      =\int_{-T}^0\|\nabla_x U\|_2^2d\tau,\\
 \int_{-T}^0\|j^2\|_2^2d\tau
    &=\eta^4d^{-1}\int_{J_T}V\,dw .
 \end{split}
\]
其中 \(\|\nabla_x U\|_2^2\) 含 \(\|U/s\|_2^2\)。故
\[
 \boxed{\quad
 \int_{-T}^0 \big(\|\nabla g\|_2^2+\|g\|_6^2+
                \|U/s\|_2^2+\|\nabla_x U\|_2^2+
                 \eta^{-2}\|j^2\|_2^2\big)d\tau\le C M T .
 \quad}                                                           \tag{16}
\]
\(\nabla g\) 包含三方向，六范数用三维齐次 Sobolev 不等式。因原场在各自正则前缀上平方可积，缩放后的 \(g\) 也可应用该式，不需要统一的二范数。由 (13) 和连续性，(16) 中被积量在 \(\tau=0\) 也至多 \(C M\)。

供核对，所用 Sobolev 界可由三次一维积分给出。紧支撑光滑函数 \(F\) 满足
\(\int |F|^{3/2}\le\prod_{i=1}^3\|\partial_i F\|_1^{1/2}\)，
将 \(|F|\) 分别以上述三个方向的导数沿线绝对积分控制，三者相乘后开方。先在第一变量作 Cauchy–Schwarz，再在其余两变量作一次 Cauchy–Schwarz 即得该式。取 \(F=|g|^4\) 得
\[
  \|g\|_6\le C\prod_i\|\partial_i g\|_2^{1/3}
       \le C\|\nabla_x g\|_2^{2/3}\|g_y\|_2^{1/3}.                  \tag{17}
\]
再以紧支撑光滑函数在 \(H^1\) 中的逼近推广到一般 \(H^1\) 函数。后面还要把 (17) 用在超水平截断上。

这里没有令 \(d=\sigma\)。保留下来的横向扩散有系数一，轴向扩散有系数 \(\eta^2\)。时间区间在横向扩散时间单位下向过去延长。
