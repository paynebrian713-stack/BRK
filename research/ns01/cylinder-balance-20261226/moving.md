# 不分档的核对，跟随四次量的柱面

2026-12-26 · NS-01 · [判断](README.md) · [固定半径恒等式](identity.md) · [固定环带检验](work.md)

这一页独立于固定环带的选径。另取一族随时间变的半径，使用同一解的原速度和同一报告 \(T\)。目标是检验在这种半径下，真实压缩功扣掉轴商和部分梯度费用后需要剩多少。本页不声称扣完所有梯度，完整扣费结论在 [式 (17)](work.md)。

## 1. 半径随质量变动时的精确修正

用 [式 (7)](excursions.md) 的 \(I,X\)，对每个报告冻结
\[
             L=\big((1+I)\sqrt X\big)^{1/2}.
\]
有限首次奇异假设下 \(I/L\to0,\ L/\sqrt X\to0\)。对 \(k>0\) 令
\[
 m(t,k)=\int (1-k^2r^4)_+P(t)\,d\mu=M_{k^{-1/2}}(t).
\]
每个 \(t\in[a,T]\) 和 \(\beta\in[1,2]\) 唯一确定
\[
   k=\beta M^{3/2}/L,\qquad M=m(t,k),\qquad R=k^{-1/2}.
\]
左侧 \(k\) 增，右侧随 \(k\) 不增且在零处严格为正。正则前缀上 \(V>0\)，否则此后无旋流，已不在假想奇异分支。置
\[
 D=1-\tfrac32 k m_k/M=1+3(V_{<R}-M)/M\ge1 .
\]
正部边缘的权为零，故对 \(k\) 求导无边缘贡献。由隐函数求导，在固定 \(\beta\) 下 \(D\,\dot M=m_t\)，右侧偏导固定 \(k\)。在固定 \(t\) 下 \(d\log\beta=D\,d\log k\)。因此要同时保留半径变化对时间和参数积分的影响。这里只作报告内的事后估计，不宣称因果选择。

## 2. 补量和迹的费用

对每个固定 \(k\)，由 (4)、\(N_R\le V\) 和外圈 \(F\le C_\Gamma(1+k)\)，
\[
       (N_R^{3/2})'\le 6C_\Gamma(1+k)V\sqrt Y .
\]
先从 \(a\) 积到任意终点，再代入该终点的 \(k\)，得
\[
 N_R=V-M\le C(1+I)^{2/3}+C(I/L)^{2/3}V.
\]
于是
\[
 \int_a^T V\sup_{1\le\beta\le2}(V-M)dt=o(X),\qquad
 \int_a^T M^2/D\,dt=X-o(X)                                         \tag{22}
\]
一致成立。第一项用 \(\int V\le\sqrt{(T_*-a)X}\) 及 \(I=o(\sqrt X)\)，第二项用 \(0\le V^2-M^2/D\le5V(V-M)\)。

记端点 \(\beta=i\) 时的半径为 \(R_i(t)\)。对柱面迹 \(T_R=\int P(R,z)dz\)，逐时刻换元得
\[
 \int_1^2\frac{T_R}{D\sqrt M}\,\frac{d\beta}{\beta}
   =2\int_{R_2}^{R_1}\frac{T_r}{r^2\sqrt{m(t,r^{-2})}}\,rdr
   \le \frac{4V}{L}V_{>R_2}.
\]
这里 \(k/\sqrt M=\beta M/L\le2V/L\)，且 \(V_{>R_2}\le V-M(t,\beta=2)\)。由 (22)
\[
        \int_1^2\!\int_a^T\frac{T_R}{D\sqrt M}\,dt\,\frac{d\beta}{\beta}
                          =o(X/L).                                 \tag{23}
\]
此处控制的是补量等式的迹，并未把它解释为移动柱面的物理通量。

## 3. 剩余原压缩功需要超过平方根量级

记 \(G_r^w=\int w_R |F_r|^2d\mu,\ G_z^w=\int w_R |F_z|^2d\mu\)。用 \(z_0=k r^2\)，径向分部积分给出
\[
 \begin{split}
  \tfrac14G_r^w+3k^2J_R-kM
 &=\tfrac14\int w_R|F_r+2kr F|^2d\mu\\
 &\quad+k^2\int_{r<R}(2-2z_0+z_0^2)r^2P\,d\mu\ge0 .
 \end{split}                                                       \tag{24}
\]
展开平方的交叉项为 \(-kM+2k^3\int_{r<R}r^4P\,d\mu\)，因为权在柱面为零。由 (6)，
\[
  \frac{C_R-A_R-\tfrac12G_r^w-\tfrac34G_z^w}{D\sqrt M}
 \ge \tfrac12\frac{d}{dt}\sqrt M
                    +\frac{\beta M^2}{LD}-\frac{T_R}{D\sqrt M}.
\]
对整个前缀及参数积分，入口费用至多 \(\tfrac12\sqrt{V(a)}\log 2\)，终点有利。用 (22)、(23) 得
\[
 \boxed{\quad
 \int_1^2\!\int_a^T
  \frac{C_R-A_R-\tfrac12G_r^w-\tfrac34G_z^w}{D\sqrt M}
           \,dt\,\frac{d\beta}{\beta}
   \ \ge\ (1-o(1))\,X/L .
 \quad}                                                            \tag{25}
\]
右侧除以 \(\sqrt X\) 趋于无穷。这是新的必要读数，带有明确的 \(D\sqrt M\) 分母和参数平均。没有从原动能推出相反上界。也不能把它与 (17) 的固定环带正净功累计。不同报告的移动半径族不同。
