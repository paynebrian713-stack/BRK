# 对全部路径同时使用的接收时间估计

2026-12-26 · NS-01 · [分账及符号](split.md) · [推论](consequences.md) · [有限复算](check.py)

本稿给出同一报告、同一份接收权下的绝对误差上界。允许 \(E\)、四次量比以及径向扩散时钟无预设上限。应用于分账时，原有符号和不变。

## 1. 用实际接收量计算时间

\(a_\xi=w\mathbf1_{\{Y_{\rm rem}>0\}}\) 在整份报告上先固定。每个二进接收档 \(R\) 定义
\[
 \begin{split}
 b_R(t)&=\left(\int_{\xi\ {\rm in}\ R} a_\xi\Pi_t\,|R f(t,r,z)|^4
                                              d\lambda_t^0\right)^{1/2},\\
 h_R&=3\mathcal L^3 R^2,\qquad
 m_R(t)=\int_{\substack{|s-t|\le h_R\\|\log(V(s)/V(t))|\le1}}
                              b_R(s)\frac{ds}{R^2},\\
 M_0&=\sum_R\int_a^T b_R(t)\,\frac{dt}{R^2}.
 \end{split}                                                     \tag{7}
\]
积分均限于 \([a,T]\)。\(b_R\) 是无量纲权，另有子午漂移 \(b\)。它同时反映实际接收质量和旋流强度。\(m_R\) 只看同档、相距至多原回看长度、四次量相差至多 \(e\) 倍的读数。它允许事后查看前后两侧。由有界覆盖、[有界半径的环量上界](../ns01-maintenance-review-20261225/proof.md) 和[活跃时间 (B2)](../critical-swirl-transport-20261225/aggregate.md)，
\[
 0\le b_R(t)\le C\mathbf1_{\mathcal J_R}(t),\qquad
 M_0\le C\kappa B,\qquad 0\le m_R(t)\le\min(M_0,C\mathcal L^3).
\]
接收子集再缩小时仍用这份原权和原时钟。

以 \(p\) 记涡量终点 \(Y\) 的半径。取非负包络
\[
 g^*_{R,t}(Y)=\sqrt{V(t)}\int_{\xi\ {\rm in}\ R}
                  a_\xi\Pi_t\,|k_\xi(Y)|\,d\lambda_t^0 .
\]
它控制任意接收子集上同档各格读数的绝对值之和。按[核估计 (T1)](../outward-source-return-20261225/transfer.md)，
\[
  \int p^2(g^*_{R,t})^2d\mu(Y)
       \le C\delta^2 R^{-2} b_R(t)^2,\qquad R/2<p<3R\ \text{于支撑上}.
 \tag{8}
\]
具体地，令 \(\theta_{R,t}d\mu\) 为 \(a_\xi d\lambda_t^0\) 在该档的投影。由 \(0\le\theta_{R,t}\le C\)，二维卷积上界给
\(C\delta^2 R^2 V(t)\int \theta_{R,t}^2\Pi_t^2d\mu\)，再用 \(V\Pi_t=f^4\) 得 (8)。在 \(b_R=0\) 处包络为零。\(m_R(t)=0\) 而 \(b_R(t)>0\) 只可能在零测集上，由 \(V>0\) 连续和微分定理可知。下文分母为零的无读数项均补零。

## 2. 终点和起点两边使用同一指数

令
\[
 H=\frac{(I-\ell)^2}{4(1+Q)},\qquad
 {\cal M}_q=\exp\{q(I-\ell)-q^2Q\},\qquad
 {\cal M}=\tfrac12\left(1+\frac{e^H}{\sqrt{1+Q}}\right).
\]
\({\cal M}\) 是 \({\cal M}_q\) 按一半零原子、一半密度 \(e^{-q^2}/\sqrt{\pi}\) 混合的结果。对固定出生时刻和起点，\(\mathbb E{\cal M}\le1\)。固定终点 \(Y\) 和时刻 \(t\) 则有
\[
 \mathbb E_{\rm inv,Y}\int_a^t
               \frac{{\cal M}(v,t)}{(1+Q(v,t))^2}\,\frac{dv}{R_v^2}\le1 .
 \tag{9}
\]
这两个界用同一条路径的同一函数，不将两个边缘事件的概率相乘。

**证明。** 真实三维子午漂移无散，加性噪声下按[原逆流 (C3)](../critical-cap-crossing-20261225/occupation.md) 对固定噪声以终点换元，体积保持。固定终点沿逆流走，反向时间 \(\tau=t-v\) 中漂移为 \(-b(t-\tau,\cdot)\)，噪声为从 \(t\) 向前看的布朗增量 \(B_{t-\tau}-B_t\) 乘 \(\sqrt2\)。三维中 \(\log r\) 离轴调和。正向时 \(\ell-I\) 为二次变差 \(2Q\) 的连续局部鞅，逆向时 \(-\ell+I\) 也是二次变差 \(2Q\) 的连续局部鞅，因为 \(\log(R_v/R_t)=-I+\) 噪声积分。故每个固定 \(q\) 给两向的非负局部鞅。正向用超鞅界。逆向用
\[
 d\left(\frac{{\cal M}_q}{1+Q}\right)
   =\frac{d{\cal M}_q}{1+Q}-\frac{{\cal M}_q}{(1+Q)^2}\,dQ,
 \qquad dQ=\frac{d\tau}{R_{t-\tau}^2}.
\]
局部化、取期望、舍去非负末值、用 Fatou 放宽停止时间，再按混合测度积分得 (9)。两向离轴停止均按[原表示 §2](../outward-source-return-20261225/transfer.md) 处理，紧正规段上 \(U\) 有界。无需假定指数为均值一的真鞅。先按三维体积换元，取期望后再做方位平均。

## 3. 出生一侧至多可用多少接收时间

对一个可能非零的读数，\(v\le t\le v+h_R,\ r'<\kappa^{1/3}\mathcal L R<R\)。记
\[
 k=\log(R/r')>0,\qquad
 m(v,r',R,t)=\min\{M_0,(1+k)^2(1+|\Delta|)^2m_R(t)\}.
\]
对每个固定 \(v,r'\)，
\[
 \sum_{R:r'<\kappa^{1/3}\mathcal L R}
   \int_v^{\min(T,v+h_R)}
       \frac{b_R(t)}{m(v,r',R,t)}\frac{dt}{R^2}\le C .
 \tag{10}
\]
第一分母 \(M_0\) 直接给一。第二分母按整数 \(n\) 将 \(\Delta=\log(V(v)/V(t))\) 分到 \([n,n+1)\)。同一 \(R,n\) 内任意两次候选接收时间差不超过 \(h_R\)，对数四次量差不超过一。故 \(m_R(t)\) 至少为这个集合上 \(b_R(s)ds/R^2\) 的总量。相除后积分至多一，再乘 \(C(1+|n|)^{-2}(1+k)^{-2}\) 并求和。\(R\) 二进使 \(k\) 等距。这证明 (10)，没有假定 \(V\) 单调。

## 4. 全部出生、接收和两端共用的删除界

对任意 \(s\ge0\)，一次性标出满足下式的端读数，
\[
 \boxed{\qquad
 e^{x+\Delta/2}
 \le \kappa^{-1/2}e^{-s}\frac{{\cal M}}{(1+Q)\sqrt{m(v,r',R,t)}} .
 \qquad}                                                         \tag{11}
\]
则这些读数在[分账 (4)–(6)](split.md) 中，连同两端、所有配对和时刻，先取绝对值的合计至多
\[
                     C\delta e^{-s}\sqrt{B G_z}.                 \tag{12}
\]
可以再加限制，包括端点远近或另一端的事件。只对被标出的端使用此界。

**证明。** 先丢掉该端之外的限制，以 \(g^*_{R,t}\) 包住同档各格，保留时间范围、出生半径及 \(R/2<R_t<3R\)。代入 (11)，出生侧每个端的包络为
\[
 {\cal U}(v,X)=\frac{\kappa^{-1/2}e^{-s}}{r'}
      \sum_R\int\mathbb E_{v,X}
      \left[\frac{{\cal M}\,g^*_{R,t}(X_t)}{(1+Q)\sqrt m}\right]dt .
\]
此处各档积分有刚列的支撑。按 \(R,t\) 和概率作一次 Cauchy–Schwarz。在平方后的第一因子内使用
\({\cal M}\, b_R(t)/(m R_t^2)\)，由 \(R_t>R/2\)、正向均值界和 (10)，合计至多 \(C\)。故
\[
 {\cal U}^2\le\frac{C e^{-2s}}{\kappa r'^2}\sum_R\int
  \mathbb E_{v,X}\left[
   \frac{{\cal M}}{(1+Q)^2}
     \frac{R_t^2 (g^*_{R,t}(X_t))^2}{b_R(t)}\right]dt .
\]
在这个非负上界中可放宽其余出生限制。以 \(dv\,d\mu(X)\) 积分，用 (9) 做逆流换元。对固定 \(t,Y\)，所有 \(v\) 共用同一前史，\(dv/r'^2\) 给反向时钟。由 (8) 得
\[
 \|{\cal U}\|_2^2
 \le \frac{C e^{-2s}}{\kappa}\sum_R\int\frac{\|p\,g^*_{R,t}\|_2^2}{b_R(t)}dt
 \le C\delta^2 e^{-2s}\frac{M_0}{\kappa}\le C\delta^2 e^{-2s}B .
\]
原源与 \(|\partial_z W|\) 配对即得 (12)。若先用端点换元，在丢掉另一端限制以后，左右端的包络总和按一维面积公式同样至多 \(\int|\partial_zW|{\cal U}\,d\mu\,dv\)，见[原端点 (E1)](../edge-return-20261225/edges.md)。因此这份上界没有把消去的两端重新算成可用正功。最后选择 \(s\to\infty\) 即得 \(o(B)\)。

## 5. 写成速度、四次量和扩散偏差的要求

定义
\[
 D_x=E/4-x=\int_v^t\left[\frac{((u^r)_+-2/R_w)^2}{4}
                                    +\frac{(u^r)_-}{R_w}\right]dw\ge0.
\]
对未被 (11) 标出的端，取对数并用 \({\cal M}\ge e^H/(2\sqrt{1+Q})\)，得
\[
 E/2+\Delta>
 L+\log(1/m)-2s+2D_x+2H-3\log(1+Q)-\log4 .                      \tag{13}
\]
这保留了完整的比值符号和偏差。再由 \(I\le\sqrt{EQ}\)，
\[
 D_x\ge(\sqrt Q-\sqrt E/2)^2,\quad Q\le E/2+2D_x,\qquad
 k\le\ell+\log2\le I+1+Q+H+\log2 .
\]
所以 \(1+k,1+Q\le C(1+E+D_x+H)\)。用 \(5\log(1+y)\le y+C\) 吸收 \(y=D_x+H\) 的对数项，得到对同一批端读数同时成立的必要条件
\[
 \boxed{\begin{split}
 E/2+\Delta+5\log(2+E)+2\log(1+|\Delta|)
 &\ge L+\log(1/m_R(t))-2s+D_x+H-C,\\
 E/2+\Delta+3\log(2+E)
 &\ge L+\log(1/M_0)-2s+D_x+H-C .
 \end{split}}                                                    \tag{14}
\]
第一行用局部分母，第二行只用全局分母，不能相加。若 \(M_0=0\)，读数全零。\(H\) 检验实际对数位移与漂移积分的差，\(D_x\) 检验传播指数相对于实际向外速度平方的不足。它们在这里只降低路径的有效贡献，未向 NS 的能量恒等式追加两笔扣款。
