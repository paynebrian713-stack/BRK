# 在更小的柱面停止，保留真实漂移

2026-12-27 · NS-01 · [方程 (4)](setup.md) · [接收 (6)–(9)](receiver.md) · [首次命中上界](hitting.md)

## 1. 只截断回看，不重启原解

取 \(\eta\le\delta<1\)，在 \(s>\delta\) 处理 \(\Theta=\chi\Omega\)。它的初值为零，内侧边界为 \(\chi(\tau)\Omega(\delta,y,\tau)\)。对任一源读点 \((s,y,\tau)\)，在回看时间 \(0\le h\le\tau\) 用两条独立标准布朗运动，取
\[
 \begin{split}
   dS_h&=\left(3/S_h-U(S_h,Y_h,\tau-h)\right)dh+\sqrt 2\,dB_h^1,\\
   dY_h&=-g(S_h,Y_h,\tau-h)dh+\sqrt 2\,\eta\,dB_h^2,\qquad (S_0,Y_0)=(s,y).
 \end{split}                                                       \tag{10}
\]
\(Y_h\) 仅为这里的轴向随机坐标。令 \(h_\delta\) 为首次碰到 \(S_h=\delta\) 的时间，未到记为无穷大。写
\[
 T_\delta b=\mathbb E\big[{\bf1}_{h_\delta<\tau}
                b(Y_{h_\delta},\tau-h_\delta)\big],\qquad
 P_\delta=T_\delta 1 .
\]
\(b\) 在本式代表柱面给定函数。\(T_\delta\) 的输出在 \(s\le\delta\) 统一延零。其正性给 \(|T_\delta b|\le P_\delta\sup |b|\)。这是一条从反演源点向过去的辅助扩散。径向项中的 \(3/S_h\) 来自涡量商算子。读到的边界值已经包含所有早期历史。

由 (4) 与乘积法则，
\[
 \begin{split}
  \Theta|_{s>\delta}&=T_\delta(\chi\Omega|_\delta)+E_\delta,\qquad
                   E_\delta=E_{\rm in}+E_{\rm sw},\\
  {\cal L}E_{\rm in}&=\chi'\Omega,\qquad
  {\cal L}E_{\rm sw}=\partial_y(\chi j^2/s^2).
 \end{split}                                                       \tag{11}
\]
两项 \(E\) 均取零初值和零内侧边界。\(E_{\rm in}\) 计入把整条历史平滑接进来的代价。它包含接入时刻的全部真实角涡量。\(E_{\rm sw}\) 计入接入以后按 \(\chi\) 读取的外域直接旋流源。不能用此分解排除早期或更小半径内的旋流影响。

**构造。** 沿用[离轴矩形构造](../swirl-pressure-20261226/transfer.md) 的办法。固定正则前缀、\(\eta,\delta\)，先在 \((\delta,n)\times(-n,n)\) 取零外边。对光滑的右侧和零数据，矩形 Dirichlet 热传播通过奇反射有一致范数界和 \(C_\eta t^{-1/2}\) 的空间一阶导数界。短时在函数及一阶导数的一致范数中迭代漂移项，再逐段延长。对平滑相容的侧边数据先减去光滑延拓。可先将右侧在时间零附近光滑化或截去，随后取极限。内部用热核正则性，积分估计也可对光滑逼近作出。

在每个这样的域里，沿 (10) 对解在 \((S_h,Y_h,\tau-h)\) 的值用 Itô 公式，漂移正是 \(-{\cal L}\) 作用于解。停到首次出域或初时刻取期望，得到边界和沿途右侧积分的表示。对 \(\Theta\) 直接停下时保留所有外边读数。因单个闭前缀上 \(s\ge\delta\) 的漂移、涡量商及右侧有界，有限时间内路径跑到外边的概率随 \(n\to\infty\) 趋零。故得到 (11)，也得到 \(E\) 的零边问题极限。在后面的能量界中，用各矩形解延零后取下极限。对 \(P_\delta\) 可用在内边上从零开始、单调增至一的光滑相容数据逼近，先在矩形中做估计。只需处理 \(h_\delta<\tau\) 的事件。

## 2. 外域的两项主动输入

令 \({\sf B}(e)=\sup_{0\le\tau\le H} (NP)^{-1}\int e^2 sdsdy\)，
\({\sf D}(e)=\int (|e_s|^2+\eta^2|e_y|^2)d\Lambda\)。对任一零数据解
\({\cal L}e=f_1+\partial_y f_2\)，有
\[
 {\sf B}(e)+{\sf D}(e)
       \le C\left(H\int f_1^2d\Lambda+\eta^{-2}\int f_2^2d\Lambda\right).
                                                                    \tag{12}
\]
在每个矩形从零积到任意时刻，输运项由无散性消失，轴向源移一个导数后吸收一半轴向耗散。径向扩散比二维径向 Laplace 多出的项给 \(\int\partial_s(e^2)ds\)，两壁都为零。剩下 \(\int |ef_1|d\Lambda\le\sqrt{H{\sf B}(e)}\|f_1\|_2\)，取时间上确界并吸收。再取整个时段得耗散界。由 (5)，
\[
 {\sf B}(E_{\rm in})+{\sf D}(E_{\rm in})\le C\eta^2 L^2/\delta^2,\qquad
 {\sf B}(E_{\rm sw})+{\sf D}(E_{\rm sw})\le C\eta^6/\delta^2 .          \tag{13}
\]
第一式用 \(\int_{s>\delta}\Omega^2d\Lambda\le\alpha/\delta^2\)。第二式使用
\(\int_{s>\delta}j^4/s^4d\Lambda\le C\eta^8/\delta^2\) 后实际支付 \(\eta^{-2}\)，没有把轴向黏性视为常数一。

## 3. 从耗散回到接收

任一在 \(s=\delta\) 为零的 \(w\)，在 \(\delta<s<1\) 满足
\[
 |w(s,y,\tau)|^2\le \log(s/\delta)\int_\delta^s |w_l(l,y,\tau)|^2l\,dl .
\]
故在 (8) 中直接代入，得
\[
 \boxed{\quad {\cal R}(|E_{\rm in}|)+{\cal R}(|E_{\rm sw}|)
             \le C\sqrt{\log(1/\delta)}\,\frac{\eta L+\eta^3}{\delta}.\quad}
                                                                    \tag{14}
\]
这里的径向零边界很重要。没有假设 \(\Omega\) 在内壁为零，真实内壁值由 \(T_\delta\) 保留。
