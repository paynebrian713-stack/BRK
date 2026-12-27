# 同一条路径在多少个后续半径层必须经过局部高峰

2026-12-27 · NS-01 · [峰值检验](peaks.md) · [余段 (15)–(20)](passage.md)

## 1. 速度、相对涡量和两个格内峰值

仍假设前段剪切读数 \({\cal S}_-<c_s L\)。令 \(n_+=|\mathcal I_+|=d_*/4+O(1)\)，故有固定 \(c_n>0\) 使 \(n_+\ge c_n L\)。取充分小的固定数 \(u,v_1>0\)，令
\[
 K_i'=u L M s_i^4,\qquad
 \mathcal D_i'=Q_i\cap\{p_\infty\le R,\ Z\ge\xi M,\
       W>K_i',\ p s^2 Z/W\ge v_1 L\}\cap\mathcal P_i(K_i').           \tag{21}
\]
只有 \(W>K_i'>0\) 时才读比值。\(M\) 为 (13) 的固定门槛。因 \(s_i\ge e^{-d_*}\)，
\[
 K_i'\asymp L^5\eta^{-2}e^{-D_c}s_i^4\longrightarrow\infty .
\]
它与[前稿两行阈值](../core-overlap-20261227/shear.md) 相比有
\[
 \frac{K_i'}{z L\eta^{-1}s_i^2}\asymp L^4\eta^{-1} e^{-D_c}s_i^2\to\infty,
 \qquad
 \frac{K_i'}{K_i}\asymp L^2 e^{-D_c}s_i\to0.                        \tag{22}
\]
两式都在后段一致。因此下文保证的速度超过第一行，尚未保证逐层越过原第二行。

对每条 \(\mathcal G_1\) 路径，在 (20) 各段内 \(0<W\le K_i'\) 的正量之和至多
\[
             \sum_i K_i't_i'\le u C_0' L .                          \tag{23}
\]
取 \(u\) 使它不超过 \(n_+/32\)。其余部分中，相对有效幅度 \(p s^2 Z/W<v_1 L\) 的正量之和按 \(\nu_\varepsilon|_{\mathcal G_1}\) 积分，至多 \(v_1 L B_0\)，由 (12) 的 \(W\) 版本。对 \(W>K_i'\) 且未同时通过两项峰值的部分，正量之和的积分至多 \(C\sqrt L\)。确实由 (17) 保留 \(Z\ge\xi M\)，放宽到完整正测度后，在满足这个指标的位置仍有 \(Z\le2h_+\)。用 \(p\le R\) 并调用 (8)。

由 Markov 不等式，取 \(v_1\) 充分小后，对充分晚的报告只需再扣去不超过 \(\gamma/64\) 的正质量，就能使后两种遗漏在每条余下路径上合计至多 \(n_+/16\)。其余指标由 (17)、[前稿 (29)](../core-overlap-20261227/payment.md) 的保留条件和[前稿 (36)](../core-overlap-20261227/shear.md) 满足。记最后保留集为 \(\mathcal G_2\)。由 (20)、(23) 和上述扣除，至少一半后段全层有
\[
 \boxed{\quad
      \int_{J_i'}{\bf1}_{\mathcal D_i'}(\mathbf X_q)W_q\,dq
                        \ge\frac12 .
 \quad}                                                            \tag{24}
\]
若一层不足 \(1/2\)，该层遗漏的正量至少 \(1/2-O(L^{-3})\)。因此坏层不可能过半。所留原同号功除以 \(\lambda\) 仍至少
\(\gamma/4-3\gamma/32-\gamma/64-o(1)>\gamma/8\)。
这是对同一符号内的分量陈述。每条路径通过的层可不同，式 (18) 对这一批路径仍成立。

## 2. 层上必须留下多少实际贡献

令 \(\mathcal F_i\subset\mathcal G_2\) 为通过 (24) 的路径。由 \(\sum_i\nu_\varepsilon(\mathcal F_i)\ge n_+\nu_\varepsilon(\mathcal G_2)/2\)，至少 \(n_+/3\) 个层满足 \(\nu_\varepsilon(\mathcal F_i)\ge\nu_\varepsilon(\mathcal G_2)/4\)。将 (24) 积分再用完整测度投影，得这些层各有
\[
 \boxed{\qquad
      \int_{\mathcal D_i'}p W Z\,d\Gamma\ge \gamma/64,\qquad
      \int_{\mathcal D_i'}p r_\varepsilon\,d\beta_{\rm rad}
                                      \ge \gamma/128 .
 \qquad}                                                          \tag{25}
\]
第二式用 \(h_+\ge Z/2\)，且 \(p r_\varepsilon\ge (v_1/2)L\)。这里未求和再取平均来替代逐层下界。若把 \(\mathcal D_i'\) 中的 \(Z\ge\xi M\) 和相对有效幅度要求改为对应的实际 \(h_+\ge\xi M/2,\ p r_\varepsilon\ge(v_1/2)L\)，保留其它条件，第二式仍成立。

这就把原有符号读数、后段同一路径穿越和实际时空格连接起来。进一步用 (2) 和 Cauchy–Schwarz，任何这些层的集合 \(\mathcal I'\) 都有
\[
 \int_{\bigcup_{i\in\mathcal I'}\mathcal D_i'}s^2\Omega^2d\Gamma
                         \ge c|\mathcal I'|^2 .                     \tag{26}
\]
如取全部通过层则为 \(c L^2\)。原 \(\alpha\) 控制的是再多乘 \(s^2\) 的积分，不能用 (26) 宣布超支。

## 3. 余下的峰值尺度

由 (7)、(13) 和 (21)，在这些实际到访点所在的扩格，同一原时刻须有
\[
 \begin{split}
     A_{ik}&\ge c L^{11}\eta^{-2}e^{-2D_c}s_i^{11},\\
     B_{ik}&\ge c L^{9}\eta^{-2}e^{-2D_c}s_i^7 .
 \end{split}                                                       \tag{27}
\]
两项分别至少为 \(cL^{11}\eta^{-2+(25/2)\mu_*}\) 和 \(cL^9\eta^{-2+(17/2)\mu_*}\)，一致发散。但 (5) 只使通过第二项的后段格时总长度除以 \(NP\) 至多为 \(C L^{-9}\eta^{2-(17/2)\mu_*}\)。路径可在极短时间通过，格中心也可变化。这里没有把不同时刻的瞬时动能相加。

因此有一个更直接的否证目标。若能使 (25) 中第二个积分达到 \(\gamma/128\) 的后段层只有 \(o(L)\) 个，便强制前段剪切 \(\mathcal S_-\ge c_s L\)。这个检验不要求先在所有半径证明原 (3) 为小量。即使通过，仍须另行排除真实径向剪切的供给。
