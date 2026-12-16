# 从涡量生产纪录回到原四次净功

本节是[配对涡量分析](proof.md)的应用。取同一条黏性一、全空间、无外力、严格轴对称强解，固定 \(a,T_*\)。只在假设 \(T_*\) 为有限首次奇异时推出必要条件。下文的 \(n\) 一律是 [#382](../cross-record-xi/xi-joint-shear-and-quartic-origin-cut-20261209/README.md) 的原接收块序号。量级常数可依解和固定截点。

**结论。** 每个晚接收块可以配一个真实的涡量生产区间。这些生产区间互不重叠，每段都必须重新产生高幅的 \(G\) 源。接收块若结束得太早，整个块的压缩很小。其余块可以只读该生产区间**结束之后**新产生的高幅源。按原四次概率读取，逐块的绝对误差为 \(o(1)\)，完整前缀误差为 \(o(S)\)，保留原四次耗散。这也限定了“上一段供给下一段”的解释，因为上一段已经产生的全部场，在这个量级的检验里也能够退出。

## 1. 配对的时间和层高

取 \(h_n=(T_*-a)4^{-n},\ t_n=T_*-h_n,\ I_n=[t_n,t_{n+1})\)，按 [证明 (2)、(G1)](proof.md) 的 \(W_G\)。它连续、非降并且趋于无穷。又有 \(\int_a^{T_*}\|F\|_2^2dt<\infty\)。以下选择只用于分析整条真实历史。

先令 \(\hat s_n\) 为 \(W_G\) 首次达到 \(h_n^{-3/2}/(n+1)\) 的时刻，限足够大的 \(n\)，使每个水平都超过起点值。记 \(\ell_0=\sqrt{T_*-a}\)，取
\[
 d_n=\ell_0^{-1}\int_{\hat s_n}^{T_*}\|F\|_2^2dt,\qquad
 \epsilon_n=\max\{(n+1)^{-1},\sqrt{d_n},\epsilon_{n-1}/2\}.
\]
在所取首项前用零初始化。因 \(\hat s_n\to T_*\)，有 \(d_n\to0\)，故 \(\epsilon_n\to0\)。后者也可将递推展开成几何衰减的各旧项最大值，分成固定前段与小尾段验证。令
\[
 B_n^{G}=\epsilon_n h_n^{-3/2},\qquad
 L_n=\epsilon_n^{-1/2}h_n^{-3/2}.
\]
\(B_n^{G}\) 是生产纪录水平，区别于旧稿的四次块积分。令 \(s_n,q_n\) 分别为 \(W_G\) 首次达到 \(B_n^{G},4B_n^{G}\) 的时刻。因 \(B_{n+1}^{G}\ge4B_n^{G}\)，有
\[
 \hat s_n\le s_n<q_n\le s_{n+1},\qquad
 L_n\int_{s_n}^{T_*}\|F\|_2^2dt
 \le\ell_0\epsilon_n^{1/2}B_n^{G}=o(B_n^{G}).
 \tag{1}
\]
这里并不预设 \(s_n,q_n\) 与 \(t_n,t_{n+1}\) 的先后。不能把 \(s_n\) 看作新的原初值或同时移动原截点 \(a\)。

## 2. 每段都重新生成高幅源

写 \(Q_n=(F^2-L_n)_+\)。由 (1) 和 [证明 (G2)–(G3)](proof.md) 的同段估计，
\[
 2\int_{s_n}^{q_n} I_G\,dt=3B_n^{G},\qquad
 -2\int_{s_n}^{q_n}\!\!\int Q_n G_z\,d\mu\,dt
      =(3+o(1))B_n^{G}. \tag{2}
\]
这里的误差经 Cauchy–Schwarz 至多为
\(2\sqrt{2B_n^{G}}\big(L_n\int_{s_n}^{q_n}\|F\|_2^2\big)^{1/2}\)。
令 \(g\) 为同段以零初值、真实漂移和源 \(\partial_z Q_n\) 生成的标签。上一证明的场与耗散合成范数
\((\|g(q_n)\|_2^2+2\int_{s_n}^{q_n} Z(g))^{1/2}\)
至少为 \((1-o(1))\sqrt{B_n^{G}}\)。此下界允许主要贡献发生在段内耗散。

若 \(0<\Gamma_*<\infty\)，则 \(Q_n>0\) 的点满足
\[
 r<\sqrt{\Gamma_*}\epsilon_n^{1/8} h_n^{3/8},\qquad
 F^2>L_n>K_n^2\quad(n\text{ 充分大}).
\]
用了 [#389](../cross-record-xi/quartic-high-amplitude-birth-20261209/README.md) 的 \(K_n^2\le\Gamma_*^2\ell_0^{-1}h_n^{-3/2}\)。这只比对幅度和出生半径，未断言 #411–413 的全部其他门已通过。

## 3. 同一接收块的有符号压缩

定义 \(P_5=(-\Delta_5)^{-1}\)，\(U[g]=-\partial_zP_5g\)，
\(d\pi_4=f^4 d\mu/V_4\)。假奇异分支有 \(V_4>0\)。令 \(g_n^+\) 满足
\[
 D_b g_n^+=\partial_z Q_n,\qquad g_n^+(q_n)=0,\qquad t\ge q_n .
\]
这是从 \(q_n\) 才开始的另一标签。原速度、漂移、接收和所有物理历史保持。对 \(v\in I_n\) 作比较
\[
 c(v)=-\langle U[G(v)],\pi_4(v)\rangle,\qquad
 \tilde c(v)=
 \begin{cases}0&v<q_n,\\
 -\langle U[g_n^+(v)],\pi_4(v)\rangle&v\ge q_n .
 \end{cases}
\]
则有逐块估计
\[
 \boxed{\qquad
 \int_{I_n}|c-\tilde c|\,dv\le C\sqrt{\epsilon_n}\longrightarrow0 .
 \qquad} \tag{3}
\]

**证明。** 接收者是概率，误差可先以真实 Hodge 速度的 \(L^\infty\) 估计。对块内任一子区间 \(J'\) 和标签 \(g\)，由 [#382 物理 Hodge](../cross-record-xi/xi-joint-shear-and-quartic-origin-cut-20261209/README.md) 及 Hölder，
\[
 \int_{J'}\|U[g]\|_\infty\,dv
 \le C h_n^{3/4}\left(\sup_{J'}\|g\|_2^2\int_{J'} Z(g)\right)^{1/4}.
\]
在 \(v<q_n\) 部分，\(W_G\le4B_n^{G}\)，故取 \(g=G\) 得 \(O(\sqrt{\epsilon_n})\)，包括 \(q_n\ge t_{n+1}\) 的整块。

在 \(v\ge q_n\) 部分，真实差 \(g=G-g_n^+\) 满足 \(g(q_n)=G(q_n)\)，源为 \(\partial_z\min(F^2,L_n)\)。对任一 \(q_n\le u<T_*\)，物理能量和 Young 给
\[
 \|g(u)\|_2^2+\int_{q_n}^u Z(g)\,dv
 \le Y_G(q_n)+\int_{q_n}^u\|\min(F^2,L_n)\|_2^2dv
 \le (4+o(1))B_n^{G}.
\]
第一项保留全部继承史，第二项用 (1)。在原块内再用上式，即得 (3)。即使 \(q_n\ll t_n\)，能量估计仍从实际 \(q_n\) 积分，Hodge 的时间长度只取接收块。正部与低帽连续，弱导数分账无幅度界面源。标签可用正规前缀的光滑逼近和同一能量界定义。证明没有交换真实漂移和轴向微分。

若把标签起点改为 \(s_n\)，仍只在 \(v\ge q_n\) 读取，同样证明 (3)。两种标签在这些接收上的差只来自 \([s_n,q_n]\) 的新生部分，它的块累计绝对读数至多 \(O(\sqrt{\epsilon_n})\)。因此 (2) 中必需的高幅正生产与同段标签在后继块的宏观正净功之间，不能直接画等号。不同 \(n\) 对应的后续源范围 \([q_n,v]\) 可以重叠。只把生产区间 \([s_n,q_n]\) 当作不交，(3) 在互不重叠的接收块上求和。

## 4. 完整前缀与检验力度

在未作上述构造的固定前段令 \(\tilde c=c\)。沿用 [原四次恒等式](https://arxiv.org/html/2610.24142v1#S6)，
\[
 \mathcal N(S)=\int_a^{t(S)}(c-D_4/V_4)\,dv=\tfrac14\log(V_4(t(S))/V_4(a)),
 \qquad
 \tilde{\mathcal N}(S)=\int_a^{t(S)}(\tilde c-D_4/V_4)\,dv .
\]
其中 \(D_4=3\int f^2|\nabla f|^2 d\mu+\int f^4/r^2\,d\mu\)。因每块对数长度为 \(\log4\)，(3) 对部分末块仍成立，故
\[
 \sup_{0\le x\le S}|\mathcal N(x)-\tilde{\mathcal N}(x)|=o(S).
 \tag{4}
\]
这是直接对全历史压缩的比较，原黏性费用完整扣一次，不叠加 #407–413 在其他分账中的已用费用。由 [证明 (B)](proof.md) 必有任意晚的 \(S\) 满足 \(h V_4(t(S))^2\ge1/C_4\)，否则 \(H\) 的长期斜率至多一。故
\[
 \limsup_{S\to\infty}\tilde{\mathcal N}(S)/S\ge 1/8 .
 \tag{5}
\]
这给一个原斜率下的必要检验。\(o(S)\) 误差不足以穿过指数和固定正阈值，不能直接把 \(\tilde{\mathcal N}\) 代入原文定理 1.1 的零均值等价或 #403 的精确指数级数。若没有独立上界，(5) 本身没有排除超过它的真实解。

本次解析候选的价值在于同时处理真实早期退出、移动起点和高幅补给，明确标出 (2) 能与不能传递的部分。下一项优先研究 (3) 中 \(q_n<v\) 的实际源能否使 (5) 成立，仍要保留跨块传播及原负项。[复盘与证据](README.md)说明它和其他路线的关系。
