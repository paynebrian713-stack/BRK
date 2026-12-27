# 实际径向耗散上的新要求

2026-12-27 · NS-01 · [经过密度 (17)](density.md) · [半径求和 (28)](radii.md) · [判断](README.md)

## 1. 在有接收的路径上重新作下界

保留 (17) 第 3 节中的固定 \(R\)，并合入 (18) 的例外删除。对充分晚的报告，原有符号向内功仍至少为 \(\gamma\lambda/2\)。可在这批路径中再固定一个给原核有符号贡献至少为 \(\gamma/4\)（除以 \(\lambda\) 后）的符号 \(\varepsilon\)。记其保留集为 \(\mathcal G\)，质量 \(M_*=\nu_\varepsilon(\mathcal G)\) 满足
\[
          \gamma/4\le M_*\le C,\qquad
          p^\varepsilon(\mathbf X_q)\le p^\varepsilon_\infty(\mathbf X_q)
                \le R\quad\text{对几乎每个 }q<S.                     \tag{29}
\]
符号允许逐原分量选，后面在各层保持不变。没有要求其它符号的功非负。

用 (6)、(22) 的同一层 \(I_i\)，记 \(\mathcal B_i=\mathcal B\cap\{D\in I_i\}\)。对 \(E\subset\mathcal B\) 可测，由[上轮 (34)–(35)](../crossing-clock-20261227/budget.md)
\[
 \begin{split}
 &\int_{\mathcal G}\!\int_{q_b}^{q_*}
       {\bf1}_{E}(\mathbf X_q)(W_q-\theta')_+dq\,d\nu_\varepsilon\\
 &\quad\le\int_E {\bf1}_{p^\varepsilon_\infty\le R}
                         p^\varepsilon r_\varepsilon\,d\beta_{\rm rad}
        +\frac{R L^{-3}e^{-2ad_*}}{\theta'}\int_E d\beta_{\rm rad}.
 \end{split}                                                       \tag{30}
\]
在左边先加上 (29) 的指标，再把非负积分放宽到**完整**正测度及 \(0<q<S\wedge T_0\)。到这一步才可以使用上轮条件化。直接以 \(Z^\varepsilon\le h_++L^{-3}\) 换元，余项由 \(s^2/W\le e^{-2ad_*}/\theta'\) 得到。各层求和时误差只计一份。

给定充分小的固定 \(\delta>0\)，定义
\[
 E_i=\mathcal B_i\cap\{p^\varepsilon_\infty\le R,\
                  p^\varepsilon r_\varepsilon\ge\delta L\},\quad
 B_i=\int_{E_i}p^\varepsilon r_\varepsilon\,d\beta_{\rm rad},\qquad
 D_i=\int_{\mathcal B_i\cap\{r_\varepsilon\ge\delta L/R\}}
                      r_\varepsilon\,d\beta_{\rm rad}.              \tag{31}
\]
\(B_i\le R D_i\)。\(D_i\) 只读实际流场。定义 \(A_i^+\) 为 (22) 在该层再乘 \({\bf1}_{E_i}\) 的值。因 (29)–(30)，
\[
 \int_{\mathcal G}\sum_i(A_i-A_i^+)\,d\nu_\varepsilon
                           \le\delta L B_0+o(1).
\]
函数 \(l_L\) 非减、凹、斜率不超过一。由 (28) 选 \(\delta\) 使 \(\delta B_0<c_0\gamma/32\)，得
\[
     \int_{\mathcal G}\sum_i l_L(A_i^+)\,d\nu_\varepsilon
                                   \ge \tfrac12 c_0 LM_* .         \tag{32}
\]
还可用 Markov 不等式直接删除 \(\sum_i(A_i-A_i^+)>c_0L/2\) 的整条路径，损失至多 \(2\delta B_0/c_0+o(1)\)。保留的这个符号仍有至少 \(\gamma/8\) 的原有符号贡献，且在每条所留路径上 \(\sum_i l_L(A_i^+)\ge c_0L/2\)。无须为此重算 \(p^\varepsilon\)。

## 2. 只使用一次真实场上的耗散

每层对 \(\nu_\varepsilon|_{\mathcal G}/M_*\) 作 Jensen，(30) 给
\[
 \int_{\mathcal G}l_L(A_i^+)\,d\nu_\varepsilon
 \le M_* l_L\!\left(\frac{B_i+e_i}{M_*}\right)
 \le \max(1,M_*)l_L(B_i)+e_i,\qquad \sum_i e_i=o(1).
\]
这里 \(e_i\) 为 (30) 在 \(E_i\) 的最后一项。结合 (31)–(32)，得到同一符号的两级必要条件
\[
 \boxed{\quad
     \sum_i\log(1+\min\{B_i,C_*L^3\})\ge c_1' L,\qquad
     \sum_i\log(1+\min\{D_i,C_*L^3\})\ge c_2' L .
 \quad}                                                            \tag{33}
\]
第二项只用 \(l_L(Rx)\le Rl_L(x)\)（\(R\ge1\)）。不把这两项相加。第一项保留了实际密度在同一位置的限制。第二项明确要求高相对涡量在深层的真实径向耗散上有足够分布。所有集合同时依赖半径、轴向和原时刻。整个积分仍用同一份 \(d\beta_{\rm rad}\)。

取充分小的固定 \(u_0>0\)，每个求和中 \(<u_0\) 的自变量合计只能给 \(O(u_0 L)\)。单项至多 \(O(\log L)\)，故至少 \(cL/\log L\) 个**不同实际半径层**有 \(B_i\ge u_0\)，相应层也有 \(D_i\ge u_0/R\)。按 (32) 后的路径结论，相同计数还适用于保留路径上的 \(A_i^+\)。层的选择允许随路径变化。若 \(D_i\) 一致有界，(33) 第二式迫使固定正比例的层达到固定正阈值。

## 3. 一个可直接反驳集中解释的检验

对任意层集 \(J'\) 有
\[
 \sum_i l_L(D_i)
 \le \sum_{i\notin J'}D_i+
     |J'|\log\left(1+\min\left\{C_* L^3,\
                    |J'|^{-1}\sum_{i\in J'}D_i\right\}\right),        \tag{34}
\]
空集时第二项取零。若外面合计 \(o(L)\)，里面只有 \(o(L)\) 层且总量 \(O(L)\)，则右侧为 \(o(L)\)。更一般地，若只有 \(k=o(L)\) 层承担其余量，里面至少需要
\(k(\exp(cL/k)-1)\) 的合计，且 \(k\gtrsim L/\log L\)。例如 \(k\asymp L/\log L\) 时需要每层平均至少达到 \(L\) 的某个固定正幂。只要求线性总量不能推出这些条件。

## 4. 仍有真实的缺口

由 \(r_\varepsilon d\beta_{\rm rad}\le e^D F(|W|/s)d\Gamma\)，记
\(\alpha_i=\int_{\mathcal B_i}F^2d\Gamma,\ \beta_i=\int_{\mathcal B_i}d\beta_{\rm rad}\)，目前仅有
\[
  D_i\le e^{\sup I_i}\sqrt{\alpha_i\beta_i},\qquad
             \sum_i\alpha_i\le A_0,\quad \sum_i\beta_i\le B_0.        \tag{35}
\]
这些标量约束容许 \(n\asymp L\) 个层各取 \(\beta_i=1/L,\ \alpha_i=C L e^{-2\sup I_i}\)，同取 \(D_i\) 为固定正数，选足够大的 \(C\) 即可。若需匹配更小的固定 \(B_0>0\)，把 \(\beta_i\) 同比缩小并相应放大 \(C\)。这只是检验 (35) 的强弱，无速度场、同父演化、原核贡献或存在性结论。要排除这一分支，仍需在 (33) 给出真正的 \(o(L)\) 上界，或从别的方程推得矛盾。
