# 在核内反射相减后检验实际费用

[预算稿 (1)](budget.md) 用核前输入和整体算子上界。[逐时](proof.md) 和[访问](visits.md) 估计给出了有限的显式比较倍数，但可能很大。本稿保留每个 \(t,R,j\) 的原有符号反射差，并把足以吸收的条件写成一组可在真实历史上复核的区间积分。全程只处理原受测分支。

## 1. 固定原符号后的一次估计

令 \(g_{t,R,j}(p,y)\) 是[原核 (10)](../exterior-pairing-20261225/phase.md) 对 \(m_{t,R,j}\) 的实际输出，\(p\) 是涡量端半径。在档 \(R\) 的原稠密接收时间置
\[
 \mathsf A_R(t)=\frac{3}{\kappa}
       \int p^2\left(\sum_j|g_{t,R,j}(p,y)|\right)^2 p\,dp\,dy,
 \qquad
 \mathsf C_R(t)=\int_R^{2R}C_R(t,r)\,r\,dr .
\]
其余时刻只将 \(\mathsf A_R\) 置零，\(\mathsf C_R\) 仍用扩张后的可用额。模在同一原选择的轴向反射差形成以后才取。三来自 \(R/2<p<3R\) 上的二进档重叠上界。若核关于 \(d\mu\) 的行列上界为 \(C_k\delta\)，则每时每档最多三个原格，故
\[
 \mathsf A_R(t)\le81(C_k\delta)^2 C_m
                     \int_R^{2R}a_*(t,r)\,r\,dr.                 \tag{1}
\]
系数由档重叠三、原格三及 \(p^2/R^2\le9\) 相乘得到。实际检验时可直接计算 \(\mathsf A_R\)，不必把 (1) 的最坏放大系数带回去。

取[时间稿 §2](clock.md) 保留的 \(K_R\)，有
\[
              |P|\le4e^\Lambda\sqrt{G_z
                      \sum_R\int_{K_R}\mathsf A_R(t)dt}+o(B).    \tag{2}
\]
这里的 \(4\) 针对[原始定义 (1)](../signed-reuse-20261225/proof.md) 的单行原功。核本身和全部接收选择已放在 \(g\) 里。核对如下。

* 每端时间与出生系数 \(c_{R,j}\in[0,1]\)，见[时间权定义](../edge-return-20261225/transport.md)。各行原始被积项均可由两端绝对值之和控制。若同时取两种排序，其原始越限事件互斥，每个几何端点仍只出现一次。若有其他额外外系数，应先计入，不能把分别估计的几行相加共用这个常数。
* 对保留项取包络 \(g_t^*=\sum_R\mathbf1_{K_R}\sum_j|g_{t,R,j}|\)。有 \(J_*=\int p^2(g_t^*)^2d\mu\,dt\le\kappa\sum_R\int_{K_R}\mathsf A_R\)。[双向估计 (R4)、(R6)](../signed-reuse-20261225/reuse.md) 给共同的单端包络 \(\mathcal U\) 满足 \(\|\mathcal U\|_2^2\le4 C_F^2 J_*/\kappa\)，\(C_F=2e^\Lambda\)。
* 对一对端点先用[换元 (E1)](../edge-return-20261225/edges.md)，再与 \(\sqrt{G_z}\) 配对，得 \(\sqrt{G_z}\|\mathcal U\|_2\)。不为左右端点再各乘一次系数。加回时间稿的两种删项误差即得 (2)。

## 2. 不让极少的异常读数抬高整个系数

取固定 \(b>0\)，对每档、每原时间组 \(Q\) 定义
\[
 \mathfrak E_{R,Q}(b)=
 \sup_{\{J_l\}}\sum_l
  \left[e^{2\Lambda}\int_{J_l}\mathsf A_R(t)dt
                   -b\int_{J_l^+}\mathsf C_R(s)ds\right]_+,
 \qquad
 \mathfrak E(b)=\sum_{R,Q}\mathfrak E_{R,Q}(b).
\]
上确界取 \(Q\) 内有限组时间区间，扩张 \(J_l^+\) 按[访问稿 (4)](visits.md) 在 \(Q\) 内进行，扩张后内部两两不交。允许空组。对给定 \(R,Q\)，该上确界等于在所有可测 \(E\subset Q\) 中取
\[
     \sup_E\left[e^{2\Lambda}\int_E\mathsf A_R-
                                    b\int_{E^+}\mathsf C_R\right].
\]
一向保留正差区间后取并。反向用[访问稿 §3](visits.md) 中紧集扩张的连通分支及各分支原像的最小闭包区间。对非负可积密度先作紧集内逼近即可。因而同一段可用额不能被许多相邻异常窗口反复扣除。

对 \(E=K_R\cap Q\)，由[时间稿 (3)–(4)](clock.md) 已证 \(E^+\cap\mathcal W_R\subset K\) 至多差零测集。合计给
\[
 e^{2\Lambda}\sum_R\int_{K_R}\mathsf A_R
 \le b(J_0+C N_E)+\mathfrak E(b),\qquad
       J_0=\tfrac{17}9\Sigma+9G_r+\tfrac43G_z .
\]
这里没有把同一 \(R\) 内不同半径的接收时刻分别选取，删项对整个 \(R\) 共同。故
\[
 \boxed{\qquad
      |P|\le4\sqrt{G_z\big(b J_0+\mathfrak E(b)\big)}+o(B).
       \qquad}                                                    \tag{3}
\]
此式中真实 \(e^{2\Lambda}\) 已放入区间需求，未将它舍去。

## 3. 一个允许总超额为正的充分条件

若 \(0<b<23/8748\) 且 \(\mathfrak E(b)=o(B)\)，则 (3) 相当于[预算稿 (4)](budget.md) 的 \(x_*=4\sqrt b\) 版本，系数有严格余量。还可以保留正比例的超额。具体取
\[
                b=1/864,\qquad \theta=3/16.
\]
由 \(4\sqrt{G_z Z'}\le\theta G_z+4Z'/\theta\)，取
\(Z'=bJ_0+\mathfrak E(b)\)，得到
\[
 |P|\le \tfrac29\mathcal G+\tfrac{34}{729}\Sigma+
                          \tfrac{64}3\mathfrak E(1/864)+o(B).
\]
径向系数为 \(2/9\)，轴向系数为 \(3/16+8/243<2/9\)。故若沿同一报告列
\[
                    \mathfrak E(1/864)\le B/200+o(B),              \tag{4}
\]
把 \(B=S+\mathcal G\) 代入[旧未用余额 (3)](../full-peak-drop-20261226/overlap.md)，即得
\[
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ge |P|+\mathcal L_0+\tfrac{13}{4800}S+\tfrac1{225}\mathcal G+
                               \tfrac{695}{729}\Sigma-o(B).        \tag{5}
\]
因此 (4) 足以完成这一项的数值比较。没有验证实际强解满足 (4)。若该充分检验失败，可在子列上从扩张后互不重叠的区间中取出超过 \(B/200\) 的总超额，并保留超过部分的固定比例。那将具体定位到哪些时间段仍有过大的真实核响应平方。检验失败本身不能推出原有符号功一定大。

(5) 与[预算稿 (3)](budget.md) 选择其一，不相加。这里仍须区分实际核响应的平方与原有符号功，后者还含沿真实涡量历史的权、筛选和抵消。也没有把本式左边的正余额、未处理的越限路径和全前缀增长率逐项等同。
