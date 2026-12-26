# 回落总费用和原功的尺度核对

2026-12-26 · NS-01 · [总复盘](README.md) · [有限复算](check.py)

以下两项解析推论分别取自回落估计和双向积分。第一项前半段对任何正规前缀成立，第二项只对指定限额路径成立。符号见[总复盘](README.md)。

## 1. 回落深度可累计

对 \(i(t,r)=\int U_-\Pi_t\,dz,\ o(t,r)=\int U_+\Pi_t\,dz\) 定义
\[
 d\mathfrak R_{\rm net}=\int_0^\infty(o-i)_+r\,dr\,dt,
 \qquad dD_*=\tfrac{17}3d\mathfrak R_{\rm net}+27dG_r+4dG_z .
\]
对每个 \(p<q\)，[完整回落 (3)–(6)](../full-peak-drop-20261226/proof.md) 用随 \(p\) 重启的径向权
\(s=r^2/(r^2+16(t-p)),\ w=4s-3s^2\)。
在其带符号等式中，\(0\le4w-rw_r\le17/3\) 与 \(z\) 无关，先沿轴积分得
\((4w-rw_r)(i-o)\ge-(17/3)(o-i)_+\)。其余配方、边界极限和 \(w\le4/3\) 保持原样，所以
\[
 V(p)\le\tfrac43 V(q)+\int_p^q V\,dD_* .
\]
固定 \(q\)，右边记为 \(H(p)\)。在紧正规段上 \(H>0\) 且绝对连续，\(-H'=VD_*'\le HD_*'\)。故
\[
 V(p)\le\tfrac43V(q)\exp D_*([p,q]).
\]
注意每次重启权会变，\(D_*\) 的密度没有变。对任意有限族内部互不相交的时间段，
\[
 \boxed{\quad\sum_j
  [\log(V(p_j)/V(q_j))-\log(4/3)]_+
 \le D_*([a,T])\le 36(\mathfrak R_{\rm net}+\tfrac34\mathcal G).\quad}       \tag{S1}
\]
在同一固定报告中，[同格未用额 (2)](../full-peak-drop-20261226/overlap.md) 给 \((o-i)_+\le\sigma_*\le o\)，所以还可用
\(D_*\le17\Sigma/3+27G_r+4G_z\le36(\Sigma+3\mathcal G/4)\)，
其中 \(\Sigma=\int\sigma_*r\,dr\,dt\)。这些上界取其一。特别每次从峰顶降至 \(e^{-4}\) 倍，按净反向功加四分之三梯度计，费用至少
\[
 \frac{4-\log(4/3)}{36}>1/10 .
\]
这加强了原来的 \(1/18\)，未追求最优常数。若峰值来自多条轨道或多个环，同一时间段仍只能计一次。正向单调增长不会触发此检验。原始能量有限没有给出这笔归一化费用的统一有限上界。

## 2. 一条受测行能否达到原预算量级

沿用[有符号原功 (1)](../signed-reuse-20261225/proof.md) 的固定选择与端点，\(\kappa\to0,\ L=\log(1/\kappa),\ \mathcal L=1+L\)。写
\[
 \Lambda=(3\epsilon_T L+\ell_T)/4,\qquad
 H_0=1+\log\mathcal L+\epsilon_T L+\ell_T=o(L).
\]
限于 \(E_p\le(2+\epsilon_T)L<E_f\le(2+\epsilon_T)L+\ell_T\)、
\(|\log(V(v)/V(t))|\le\epsilon_T L\) 的原分支和上游其余掩码。记其中一行功为 \(P\)，同样可限于它的快涨部分。由[全部接收的时钟 (B2)](../critical-swirl-transport-20261225/aggregate.md) 与[双向积分 (R2)–(R6)](../signed-reuse-20261225/reuse.md)，
\[
 \sum_R|\mathcal J_R|/R^2\le C\kappa B,\qquad
 J_*=\int r^2(g_t^*)^2\,d\mu\,dt\le C\delta^2\kappa B .
\]
比例截断 \(\delta\) 和所有上游选择固定。保持核非零这一限制到第一次 Cauchy–Schwarz。与[稀疏格 (J1)](../receiver-turnover-20261226/returns.md) 相同，前向沿任一路径在核支撑上 \(R_i(t)>R/2\)，权 \(W_0\le e^\Lambda\)。故前向第一因子在平方后的界为
\[
 \int W_0\mathbf1_{\{g_t^*(X_t)\ne0\}}\frac{dt}{R_i(t)^2}
 \le 4e^\Lambda\sum_R|\mathcal J_R|/R^2
 \le C e^\Lambda\kappa B .
\]
也可用原来 \(4e^\Lambda\) 的上界。反向按同一个终点的逆流，仍用原 \(4e^\Lambda\) 界。由 (R4) 的证明，单端函数平方积分至多 \(C e^{2\Lambda}\min(1,\kappa B)\kappa^{-1}J_*\)。按 (R5) 合并端点，得
\[
 \boxed{\quad
 |P|\le C\delta e^\Lambda
       \sqrt{B G_z\min(1,\kappa B)} .
 \quad}                                                         \tag{S2}
\]
式子对取绝对值的两端包络已成立。若用上游带 \(o(B)\) 误差的等价读取，则另带该误差。当 \(\kappa B\) 大时没有额外收益。

## 3. 为什么一格里的反复回落还不足以排除这条分支

若 \(P\ge cB\)（或快涨部分单独达到该量级），由 (S2) 取 \(\min(1,\kappa B)\le\kappa B\) 得
\[
 G_z\gtrsim \kappa^{-1}e^{-2\Lambda},\qquad
 Z\lesssim e^{2\Lambda} B^2 ,
 \tag{S3}
\]
第二式用 \(G_z\le B,\ \kappa^{-1}=1+Z/B\)。所以若
\(Z/(e^{2\Lambda}B^2)\to\infty\)，该受测行的绝对贡献为 \(o(B)\)。同样由 (S2) 和 \(e^{2\Lambda}=\kappa^{-o(1)}\)，任意固定 \(\nu>0\) 下 \(Z\ge B^{2+\nu}\) 的子列均可排除该行承担固定份额。这里没有排除限额外的路径。

在[快涨检验](../inward-shell-flux-20261226/proof.md) 的条件下，若快涨行达 \(cB\)，取 \(D=e^{2\epsilon_T L+4}\)，[原同端检验](../inward-shell-flux-20261226/budget.md) 强制在某些粗格内有至少
\(n=\lfloor\kappa^{-1}e^{-128H_0}\rfloor\)
个带正读数的细格，同一历史上有至少 \(n-1\) 次内部不交的完整回落。由 (S1) 每个这样的粗格需要至少 \((n-1)(4-\log(4/3))/36\) 的费用。但是 (S3) 同时要求
\[
 n\longrightarrow\infty,\qquad
 \frac nB\ \lesssim\ e^{-128H_0+2\Lambda}\longrightarrow0 .
 \tag{S4}
\]
第一式用 \(H_0=o(L)\)，第二式用 \(H_0\to\infty,\ \Lambda\le H_0\)。**趋零的是当前证明强制的最低次数除以预算。** 实际次数及真实总费用都可能大得多。单格下界乘任何固定常数仍不足以给出 \(B\) 量级矛盾。若走这条路，需要对互不重复的全前缀合计取得更强下界，并和同一份可用上界比较。
