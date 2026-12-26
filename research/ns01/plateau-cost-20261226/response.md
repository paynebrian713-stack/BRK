# 两种方向的功由哪段历史承担

2026-12-26 · NS-01 · [判断](README.md) · [平台和两份权 (1)–(7)](cutoff.md) · [投影](projection.md)

## 1. 固定真实漂移的线性分解

用三维无散正交投影 \(\mathbb P\)。轴对称 NS 子午方程精确写作
\[
  B_x-\Delta B+\mathbb P[(B\cdot\nabla)B]=\mathbb P H,\qquad
  H=(F/r)e_r .
\]
角向对流给出 \(+F/r\) 的右端，向量拉普拉斯已含径向分量的轴商。把真实的 \(B(t+x)\) 固定在输运系数中，设
\[
 \mathcal L C=C_x-\Delta C+\mathbb P[(B\cdot\nabla)C],\qquad
 B=B^0+B^1,\qquad
 \begin{array}{ll}
 \mathcal L B^0=0,& B^0(0)=B(t),\\
 \mathcal L B^1=\mathbb P H,& B^1(0)=0 .
 \end{array}                                                        \tag{8}
\]
时间自入口起算。两场均无散且为轴对称子午场。固定正则前缀上，可用热方程积分式在 \(C_x L^2\) 短段迭代。将输运写成散度，热算子的梯度在平方空间的算子范数至多 \(C x^{-1/2}\)，由 Fourier 乘子即得。系数 \(B\) 有界，从而小段收缩，再逐段接续。投影、演化和初值保持轴旋转和过轴平面反射对称性。能量等式由光滑逼近和无散性得到，差方程的能量估计给出唯一性及相加恢复。以下所有等式都可以先在远离首次奇异时刻的光滑前缀上计算。

\(B^0\) 是由入口数据经同一真实漂移和投影演化的部分。漂移本身仍受平台内旋流影响。这一分解不等于把真实方程的旋流关掉重跑，也没有把旧的角涡量标签等同于 \(B^0\)。

## 2. 从零入口得到带时间权的真实能量界

令 \(C=B^1,\ y=x+\rho,\ \rho>0\)。用 \(C/y\) 测试其方程。输运无贡献，投影可移除，故
\[
 \frac12\left(\frac{\|C\|_2^2}{y}\right)'
       +\frac{\|\nabla C\|_2^2}{y}+\frac{\|C\|_2^2}{2y^2}
 =\langle H,C/y\rangle
 \le \|H\|_2^2+\frac{\|C\|_2^2}{4y^2}.
\]
积分，入口为零，舍去有利的终点项，令 \(\rho\downarrow0\) 得
\[
 \boxed{\quad
 \int_I\left(\frac{\|\nabla B^1\|_2^2}{x}
       +\frac{\|B^1\|_2^2}{4x^2}\right)dx
       \le\int_I V\mathcal A\,dx\le 2 V_*\alpha .
 \quad}                                                             \tag{9}
\]
此处 \(V,\mathcal A\) 均在 \(t+x\) 取值。两个方向的权都满足
\[
 |g_i|\le F\min(F,K)/V_*,\qquad
 \int_I x\|g_i\|_2^2dx\le
     \frac{\eta}{V_*^2}\int_I\!\int F^3d\mu dx
                   \le 2C_\Gamma\eta\alpha/V_* .                    \tag{10}
\]
第一处估计使用 \(\min(F,K)^2\le KF\)，没有要求 \(F\le K\)。三维角导数给出 \(\|U^1\|_2\le\|\nabla B^1\|_2\)，其中 \(U^j=(B^j)^r/r\)。由 (9)、(10) 同时得到
\[
 \int_I\!\int |U^1 g_i|d\mu dx
           \le 2\sqrt{C_\Gamma\eta}\,\alpha=o(1),\qquad i=1,2.       \tag{11}
\]
因此对于 \(\eta=1\) 或 \(\sqrt\alpha\)，两项 \(\int_I\int U^0g_i\,d\mu dx\) 都至少为 \(1/16-o(1)\)。对于 \(\eta=\Lambda\alpha\) 则都至少为 \(c_0=1/32\)。这排除了仅靠本段直接新增的离心力响应承担这两项工作的方案。对未截上端的 \(q\)，[式 (7)](cutoff.md) 只传递总速度的净功，尚不能分别估计两部分在 \(F>K\) 的原始读数。

## 3. 把要求拉回同一个入口

令 \(D_i=\mathbb P(g_i e_r/r)\)。对每个 \(i\) 在同一段上解
\[
        -\partial_x X_i-\Delta X_i-\mathbb P[(B\cdot\nabla)X_i]
                       =D_i,\qquad X_i(L)=0,\quad\operatorname{div} X_i=0 .
\]
反转时间后用与 (8) 相同的构造。由分部积分，
\[
        \int_I\!\int U^0 g_i\,d\mu dx=\langle B(t),X_i(0)\rangle .
\]
故对上述三个 \(\eta\) 的任一选择，充分晚时均需
\[
 \|B(t)\|_2\,\operatorname{dist}_{L^2}
       (0,[X_1(0),X_2(0)])\ge c_0 .                                 \tag{12}
\]
方括号表示闭线段。若两个反传测试在入口互相抵消到线段经过零，即使各自很大也无法履约。这项检验依赖真实的后续历史，只作事后证明。入口动能可以多次被读，不能按平台数累计它。

## 4. 低幅要求可以向前追溯多久

对早于 \(t\) 的任意正则时刻 \(r_0\ge a\)，把 (8) 的零入口改在 \(r_0\)，新生场记为 \(C_{r_0}\)。在整个 \([r_0,t+L]\) 用自身测试，利用
\(\langle H,C_{r_0}\rangle\le\sqrt V\,\|\nabla C_{r_0}\|_2\)，有
\[
 \int_{r_0}^{t+L}\|\nabla C_{r_0}\|_2^2du\le\int_{r_0}^{t+L}Vdu .
\]
因 \(|g_1|\le kF/V_*\)，得到
\[
 \int_I\!\int |(C_{r_0}^r/r)g_1|d\mu dx\le
       \sqrt2\,\eta\left(\frac{\int_{r_0}^{t+L}Vdu}{h V_*}\right)^{1/2}. \tag{13}
\]
若 \(\eta=\Lambda\alpha\)，即使把新生范围追到快升起点 \(s\)，右侧仍趋零。若在 \([r_0,t]\) 也有 \(V\le C V_*\)，同样可追溯到 \(t-r_0=o(h/\alpha^2)\)。只在实际可取得的正则时间内使用。高尾权 \(g_2\) 在平台入口附近没有同样的常数截断，故 (13) 没有把它的来源也提前。
