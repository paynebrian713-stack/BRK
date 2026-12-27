# 保留原接收时可以避开极高的经过密度

2026-12-27 · NS-01 · [累计尾界 (13)](energy.md) · [分段](intervals.md) · [原费用](payment.md)

## 1. 条件化所需的密度

写 \(p^\varepsilon_\infty=P[\bar a]\)，即 (7) 中到 \(S\) 为止、不另加 \(T_0\) 上限的密度。这里的下标只表示放宽时限。上轮的 \(p^\varepsilon\) 满足 \(0\le p^\varepsilon\le p^\varepsilon_\infty\)。在 (7) 的 \(b_1=\bar a\) 被积式上再乘 \({\bf1}_{I_q^m\le K}\)，得 \(p^\varepsilon_{\le K}\)。由
\({\bf1}_{I_q^m\le K}\le e\exp(-I_q^m/K)\) 和 \(\bar a\ge0\)，有
\[
           p^\varepsilon_{\le K}\le e P[m/K]\le eK.                 \tag{14}
\]
第二个不等式可在 (8) 中用常数 \(K\) 比较。它满足同一右侧 \(m\)，在零边界及终端都在上方。先在盒中比较再取极限。

(14) 限制的是到达当前点之前已经积累很少的那部分密度。为从密度传到整条路径，需防止一条路径在罕见区域来回停留很多次。

## 2. 从末端分配一次权重

固定 \(R\ge2e,\ K=R/(2e)\)，令 \(E=\{p^\varepsilon_\infty>R\}\)，\(w=n{\bf1}_E,\ n>0\)。对每条路径定义
\[
 J_n=1-\exp\!\left(-\int_0^S w(\mathbf X_q)dq\right)
   =\int_0^S w(\mathbf X_q)
               \exp\!\left(-\int_q^S w(\mathbf X_v)dv\right)dq .    \tag{15}
\]
同一条路径即使多次进入 \(E\)，总量也至多为一。把右侧积分内另乘 \({\bf1}_{I_q^m\le K}\) 得 \(J_n^{\rm low}\)。

令 \(U_w(x)\) 为从状态 \(x\) 重新计算**条件期望**时，对 (5) 的整份未来输入再乘到达 \(S\) 之前的 \(e^{-\int_0^S w}\) 所得读数。未到达末层的路径没有输入。在任意固定 \(q<S\) 用 Markov 性，\(\int_q^S w\) 属于以后这一段。故
\[
 \begin{aligned}
 \int J_n\,d\nu_\varepsilon
       &=\int w p^\varepsilon_\infty U_w\,d\Gamma,\\
 \int J_n^{\rm low}\,d\nu_\varepsilon
       &=\int w p^\varepsilon_{\le K} U_w\,d\Gamma
         \le \tfrac12\int J_n\,d\nu_\varepsilon .                    \tag{16}
 \end{aligned}
\]
因 \(U_w\ge0\) 且在 \(w>0\) 处有 (14)。用的是相同的衰减、输入及同一父解的后续历史。此处若把 \(p^\varepsilon_\infty\) 换成预先截至 \(T_0\) 的密度，右侧的未来因子一般会依赖已用时钟。也不能先按所有命中门槛筛选再作 (16)。

若 \(I_S^m\le K\)，则 \(J_n=J_n^{\rm low}\)。在其余路径上差至多为一。故 \(\int J_n d\nu_\varepsilon\le2\nu_\varepsilon\{I_S^m>K\}\)。让 \(n\to\infty\)，再由 (13) 合并两符号，得到
\[
 \boxed{\quad
 \sum_{\varepsilon=\pm1}\nu_\varepsilon
   \left\{\int_0^S{\bf1}_{p^\varepsilon_\infty(\mathbf X_q)>R}dq>0\right\}
                       \le C e^{-c\sqrt R}+C L^{-3}.
 \quad}                                                            \tag{17}
\]
这是按钟长的本质上确界。没有把末次经过当成停止时刻。密度选不同零测代表不影响 (17)，因为 (7) 对零测集给零，乘后续读数仍为零。

## 3. 两种使用方式

* 取固定 \(R\) 足够大使第一项小于 \(\gamma/8\)。对充分晚的报告，和上轮保留集相交，按原核合回的向内功仍至少为 \(\gamma\lambda/2\)。这些路径在 \(q<S\) 几乎处处有 \(p^\varepsilon\le p^\varepsilon_\infty\le R\)。\(R\) 无需随 \(L\) 增长。
* 若要求新增误差趋零，可取任意 \(R_L\to\infty\)。例如 \(R_L=C_2(\log L)^2\) 对充分大的固定 \(C_2\) 使新增损失为 \(O(L^{-3})\)。此时可保留 \(C_0/\lambda+o(1)\) 的原读数。

(17) 不给 \(p^\varepsilon_\infty\) 在整个时空的统一上界。也不控制上轮 (36) 最右端无衰减 \(p^0\) 的高值。被删路径的质量小，不保证其未截断的 \(\int W_+dq\) 加权总和也小。下一步先在保留路径上重做下界。
