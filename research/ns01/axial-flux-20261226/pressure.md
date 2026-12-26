# 子午压力的方向性上界

2026-12-26 · NS-01 · [判断](README.md) · [圆盘恒等式 (1)–(6)](disk.md) · [远近合并](scales.md)

## 1. 局部源，完整空间中的输出

令 \({\cal P}T\) 为 \(-\Delta p=\partial_i\partial_j T_{ij}\) 的全空间平方可积解，Fourier 乘子为 \(-k_i k_j/|k|^2\)。在任一正则时刻，取支撑在 \(s/2<r<2s\) 的光滑径向截断 \(\phi\)，满足 \(|\phi|+s|\phi'|\le C\)。置 \(a=\phi v,\ c=\phi h,\ w=a e_r+c e_z\)，
\[
 K_s=\int_{s/2<r<2s}|W|^2d\mu,\quad
 A_s=\int_{s/2<r<2s}(v_r^2+v^2/r^2+h_z^2)d\mu,\quad
 E_s=\int_{s/2<r<2s}G_Wd\mu .
\]
使用的 \(s\) 是源环层尺度。则
\[
 \boxed{\begin{split}
 \|{\cal P}(w\otimes w)\|_{2,\mu}
              &\le C (K_s/s)^{1/2} A_s^{1/2},\\
 \||w|^2\|_{2,\mu}
              &\le C (K_s/s)^{1/2} (A_s E_s)^{1/4}.
 \end{split}}                                                      \tag{12}
\]
这里 \(\int h_z^2=A_z\)。第一式不消耗 \(v_z\) 或 \(h_r\)，也没有对 \(h\) 的截断求径向导数。第二式可对 \({\cal M}(c^2)\) 再用 \(\|{\cal M}\|_{2\to2}\le2\)。所有角面积和 Fourier 归一化写入常数。先用光滑紧支撑数据，沿轴的截断可用正则性放宽。

## 2. 径向应力 \(a^2 e_r\otimes e_r\)

横向坐标为 \(x'\in\mathbb R^2\)，频率写作 \((k,\xi)\in\mathbb R^2\times\mathbb R\)。对仅有横向分量的张量 \(F\)，压力乘子范数不超过 \(|k|^2/(|k|^2+\xi^2)\)。先对 \(z\) 的 Fourier 积分用 Minkowski，再用
\(\int_{\mathbb R}|k|^4/(|k|^2+\xi^2)^2d\xi=C|k|\)，得到
\[
 \|{\cal P}F\|_2\le C\int_{\mathbb R}
  \left(\int_{\mathbb R^2}|k||\widehat F_{x'}(k,z)|^2dk\right)^{1/2}dz
 \le C\int \|F(z)\|_{2,x'}^{1/2}\|\nabla_{x'} F(z)\|_{2,x'}^{1/2} dz .
\]
取 \(F=a^2 e_r\otimes e_r\)。固定 \(z\)，一维基本定理及支撑半径给
\[
 \|a\|_{\infty,r}^2\le C s^{-1}\|a\|_{2,x'}\|a_r\|_{2,x'} .
\]
于是上式被积量至多
\(C s^{-1/2}\|a\|_{2,x'}(\|a_r\|_{2,x'}+\|a/r\|_{2,x'})\)。角基导数已计入 \(a/r\)，截断导数由 \(v/r\) 控制。积 \(z\) 后得第一式所需上界。

## 3. 轴向应力 \(c^2 e_z\otimes e_z\)

在 \(z\) 上作 Fourier 变换。固定 \(\xi\ne0\) 后，压力算子除符号外为
\(S_\xi=\xi^2(-\Delta_{x'}+\xi^2)^{-1}\)。由乘子，
\(\|S_\xi g\|_2\le\|g\|_2,\ \|\nabla_{x'} S_\xi g\|_2\le|\xi|\|g\|_2/2\)。
对径向 \(g\)，从 \(r\) 往无穷远积平方的导数得到
\[
 |S_\xi g(r)|^2\le C r^{-1}\|S_\xi g\|_2\|\nabla_{x'} S_\xi g\|_2 .
\]
因源和输出径向对称，对偶测试只需径向 \(g\)。在源支撑内取上界得到
\[
 \|S_\xi\widehat{c^2}_z(\cdot,\xi)\|_{2,x'}
     \le C (|\xi|/s)^{1/2}\|\widehat{c^2}_z(\cdot,\xi)\|_{1,x'} .
\]
对 \(\xi\) 积平方并用 Minkowski，从而
\[
 \|{\cal P}(c^2 e_z\otimes e_z)\|_2
 \le C s^{-1/2}\int_{\mathbb R^2}
      \left(\int|\xi||\widehat{c^2}_z(x',\xi)|^2d\xi\right)^{1/2}dx'
 \le C s^{-1/2}\|c\|_2\|c_z\|_2 .
\]
最后一步逐 \(x'\) 用 Fourier Cauchy–Schwarz 和
\(\|c\|_{\infty,z}^2\le2\|c\|_{2,z}\|c_z\|_{2,z}\)，再在 \(x'\) 上用 Cauchy–Schwarz。零频不影响二范数。

## 4. 混合项和未投影的动能

对混合项直接用压力算子的二范数界，以及
\[
 \int a^2c^2d\mu
 \le \left(\int\sup_r |a|^2dz\right)
      \left(\int\sup_z |c|^2 r dr\right)
 \le C s^{-1}\|a\|_2\|a_r\|_2\|c\|_2\|c_z\|_2 .
\]
合并三项证明 (12) 第一式。对 \(g=a,c\) 各自重复最后一个乘积估计，得
\(\int g^4d\mu\le Cs^{-1}\|g\|_2^2\|g_r\|_2\|g_z\|_2\)。
其中 \(a_r,c_z\) 由 \(A_s\) 控制，\(a_z,c_r\) 由 \(E_s\) 控制，后者包括截断需要的 \(h/r\) 项，故第二式成立。

**适用范围。** 式 (3) 是在未截断的真实场上成立。这里分解的是 \(W\otimes W\) 产生的压力，不能把每个 \(w\) 都当成一条新的无散流，也不能先截断 \(B\) 再无代价变换。
