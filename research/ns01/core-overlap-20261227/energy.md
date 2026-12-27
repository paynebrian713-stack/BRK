# 沿途累计的接收权能有多大

2026-12-27 · NS-01 · [原读数 (1)–(6)](reading.md) · [传到经过密度](density.md)

## 1. 占用时间的伴随问题

对 \(q\le S\) 写 \(I_q^m=\int_0^q m(\mathbf X_v)dv\)。给定逐盒有界且在单个分量上有全局下界的实函数 \(b_1\)，定义 \(P[b_1]\) 使任意 \(\phi\ge0\) 满足
\[
 \int P[b_1]\phi\,d\Gamma =
 \int m\,d\Gamma_0\,\mathbb E\int_0^S
    e^{-\int_0^q b_1(\mathbf X_v)dv}\phi(\mathbf X_q)dq .             \tag{7}
\]
逐分量的确定时限、指数的上界和 (3) 的体积性质保证密度存在。允许 \(b_1\) 为负仅用于估计。记 \(\mathscr A\) 为 (3) 的生成元，\(P=P[b_1]\) 满足
\[
 \begin{split}
 (b_1-\mathscr A^*)P
  &= -s^2 P_\tau-P_{DD}-\eta^2s^2P_{yy}
            +(W-2)P_D-s^2gP_y+b_1P=m .
 \end{split}                                                        \tag{8}
\]
在 \(D=d_*\) 取零，\(\tau=H\) 取零。后者是起点在整个时间区间分布、从较晚时刻向较早时刻传播的结果。原入口 \(\tau=0\) 是流出口。

为明确使用边界的方式，先在 \(-R<D<d_*,\ |y|<R\) 出盒即停，三面增加零边界。在此盒把 (8) 除以 \(s^2\)，改用 \(s=e^{-D}\)，二阶空间部分成为 \(-\partial_{ss}-\eta^2\partial_{yy}\)，一阶项有界。对光滑数据可由矩形 Dirichlet 热核作短时间迭代，再接续到整个有限时段。对光滑紧支撑 \(\phi\)，同法解 \((b_1-\mathscr A)u=\phi\)，空间取零边、\(\tau=0\) 取零初值。对 \(u\) 用停止的 Itô 公式得 (7) 的内层期望。与 (8) 分部积分得对偶恒等式。这里直接对 \(d\Gamma\) 做伴随，不在 (7) 中额外乘 \(s^2\)。

实际有界数据可先光滑逼近，保持统一上界并几乎处处收敛。盒内能量估计可用 \(s^2\) 的正下界、有限时间和积分因子处理负的零阶项。对两次逼近的差应用同样估计，零阶项差乘有界解在二范数趋零，解的界来自逐盒比较。因而得到弱解及相同能量不等式。期望一侧由固定钟点的体积估计、有限时限和支配收敛取极限。最后让盒增大，非负测试下 (7) 由存活时间单调增加得到极限。下文涉及的盒内积分界对大盒一致，使用单调收敛或 Fatou 即可。只在做这些逼近时使用单个前缀的有界常数。

## 2. 在远离轴的地方控制一次累计

给定 \(A\ge1\)，取 \(0\le\xi_A\le1\) 支撑在 \(-A-3<D<-A\)，在 \([-A-2,-A-1]\) 为一。取 \(b_1=\xi_A-t m,\ t>0\)。置
\[
 {\cal E}(P)=\int\big(|P_D|^2+\eta^2s^2|P_y|^2+\xi_A P^2\big)d\Gamma .
\]
在盒内 (8) 乘 \(P\)。时间边界给 \(\tau=0\) 的非负项，空间输运无散，故
\[
 {\cal E}(P)\le \int mP\,d\Gamma+t\int mP^2d\Gamma,\qquad
        \int mP^2d\Gamma\le C_1(1+A){\cal E}(P).                     \tag{9}
\]
第二式在固定 \(y,\tau\) 处，对 \(D\ge0,\ x\in[-A-2,-A-1]\) 写
\(P(D)^2\le2P(x)^2+2(D+A+2)\int_x^D |P_l|^2dl\)。
对 \(x\) 平均，乘 (4) 的 \(Ce^{-4D}\) 后积分。取 \(t=c_1/(1+A)\) 使 \(tC_1(1+A)\le1/2\)。由 \(\int m\le C\) 和 Cauchy–Schwarz，先有 \({\cal E}(P)\le C(1+A)\)，再放宽盒，得
\[
 \int \xi_A P^2d\Gamma\le C(1+A),\qquad
 \int mP^2d\Gamma\le C(1+A)^2,\qquad
 \int mP\,d\Gamma\le C(1+A).                                        \tag{10}
\]
\(P[\xi_A]\le P[\xi_A-tm]\)，所以也可使用 (10)。径向距离的代价只到 \(1+A\)，没有乘以整段深度 \(d_*\)。

## 3. 回到有输入幅度的路径

写 \(B_q^A=\int_0^q\xi_A(\mathbf X_v)dv\)。先算每种符号
\[
 \begin{split}
 \int(1-e^{-B_S^A})\,d\nu_\varepsilon
 &=\int d\nu_\varepsilon\int_0^S e^{-B_q^A}\xi_A(\mathbf X_q)dq\\
 &\le \int \xi_A P[\xi_A]|\Omega|d\Gamma+C L^{-3}\\
 &\le C e^{-2A}\sqrt{1+A}+C L^{-3}.                                 \tag{11}
 \end{split}
\]
在 \(q\) 条件化，用 (5) 和 \(e^{-A_q}\le1\)。超额 \(L^{-3}\) 只乘 \(\int_0^S e^{-B_q^A}\xi_A dq\le1\) 和起点质量。主项在该支撑上有 \(|\Omega|=e^{2D}F\le e^{-2A}F\)，接 (2)、(10)。这里没有删除一切出过外壁的路径。

另一项使用逐路径不等式
\(e^{-B_S^A}(e^{t I_S^m}-1)\le t\int_0^S e^{-B_q^A+tI_q^m}m(\mathbf X_q)dq\)。
仍在 \(q\) 读未来，得
\[
 \int e^{-B_S^A}(e^{t I_S^m}-1)d\nu_\varepsilon
 \le t\int mP[\xi_A-tm]Z^\varepsilon d\Gamma\le C.                    \tag{12}
\]
最后用 \(\int m(Z^\varepsilon)^2d\Gamma\le C\)。这由 (4)–(5) 和 \(m e^{4D}\le C\) 立即得到。在 (11)–(12) 分解一份总质量，取 \(K\ge1,\ A=\sqrt K\)，即有
\[
 \boxed{\quad
 \nu\{I_S^m>K\}
 \le C e^{-2A}\sqrt{1+A}+C L^{-3}+\frac{C}{e^{c_1 K/(1+A)}-1}
 \le C e^{-c\sqrt K}+C L^{-3}.
 \quad}                                                            \tag{13}
\]
\(I_S^m\) 是在过去各点读取**同一个起点密度**所得累计量。它与一条路径上累计的输入权重不同。(11) 和 (12) 的附加因子只拿来估计这项尾部，下一页仍用最初固定的 \(\nu_\varepsilon\)。
