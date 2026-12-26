# 正功的方向与幅度门槛

2026-12-26 · NS-01 · [判断](README.md) · [精确分解](pairing.md) · [原前缀](prefix.md)

## 1. 热平均的大小

在[上页](pairing.md) 固定 \(t,L\)，以下省略接收时刻 \(t\)。有
\[
 0< k_l\le(2l)^{-1},\quad k_l\ge(r^2+2l)^{-1},\qquad
 \int k_l P_l^0 g\,d\nu=\int g\,d\mu .                              \tag{6}
\]
前两式来自 \(x/(1+x)\le1-e^{-x}\le x\)，第三式用五维热质量守恒。\(P_l^0\) 相对 \(d\mu(\rho,\zeta)\) 的概率密度为
\[
 \frac{4\pi}{k_l(2\pi l)^{5/2}}\int_0^\pi
 e^{-d^2/(2l)}\sin^2\theta\,d\theta,\qquad
 d^2=r^2+\rho^2-2r\rho\cos\theta+(z-\zeta)^2.
\]
因 \(r\sin\theta\le d\) 且 \((d^2+2l)e^{-d^2/(2l)}\le 2l\)，密度至多为 \(C_P l^{-3/2}\)，\(C_P=\sqrt{2/\pi}\)。用概率密度的一范数与上确界插值到 \(3/2\)，再用物理三维 Sobolev 常数 \(C_S\)，即 \(\|g\|_{6,\mu}\le C_S\|\nabla g\|_{2,\mu}\)，得
\[
 \|R_l\|_\infty\le C_R\,l^{-1/4}\sqrt{V\mathcal D},\qquad
 C_R=C_P^{1/6}C_S .
\]
\(P_l^0\) 与轴向导数交换。由
\(\partial_z R_l=P_l^0(F F_z)/R_l\) 及 Cauchy–Schwarz，
\[
 |\partial_zR_l|^2\le P_l^0 |F_z|^2,\qquad
 \sqrt{2l}\|X_l\|_{2,\nu}\le\sqrt{V\mathcal D_z}.                    \tag{7}
\]

## 2. 三种偏差只在最后取范数

用 \(B=v e_r+b e_z,\ \Omega=\omega e_\theta=\operatorname{curl}B\) 及三维无散正交投影 \(\mathbb P\)。令
\[
 T_l=\|\partial_z\overline F_l-\partial_z F(t)\|_{2,\mu},\qquad
 M_l=\|\mathbb P\,\overline{B\times\Omega}_l\|_{2,\mu},
\quad
 U_l^2=2\int k_l(1-m_l/R_l)P_l^0|F_z(t)|^2d\nu .
\]
对三维向量使用的物理平方范数均为全空间平方积分除以 \(2\pi\)。由 (6) 及 \(0\le m_l\le R_l\)，\(U_l^2\le2V\mathcal D_z\)。还有
\[
 |\partial_z(m_l-R_l)|^2
   \le P_l^0|1-F/R_l|^2\, P_l^0|F_z|^2
   =2(1-m_l/R_l)P_l^0|F_z|^2 .
\]
这里 \(R_l\) 在平均中按输出点固定。故 (3) 前两项的 \(L^2_\nu\) 范数乘 \(\sqrt{2l}\) 后分别至多为 \(U_l,T_l\)。

对第三项直接使用真实子午速度。由柱坐标旋度公式和 \(\operatorname{div}B=0\)，
\[
 \operatorname{curl}(B\times\Omega)
    =(-B\cdot\nabla\omega+v\omega/r)e_\theta
    =-r(B\cdot\nabla G)e_\theta .
\]
三维热演化作用于 \(r g e_\theta\) 给 \(r H_{l/2}g\,e_\theta\)，由
\((\Delta_3-r^{-2})(rg)=r\Delta_5 g\) 和热解唯一性可知。对 \(B\times\Omega\) 先消去梯度部分，再用 Fourier 乘子上界
\(\sup_{s\ge0}s e^{-l s^2/2}=1/\sqrt{\mathrm e l}\)。于是
\[
 \sqrt{2l}\|H_{l/2}\overline{B\cdot\nabla G}_l\|_{2,\nu}
              \le \sqrt{2/\mathrm e}\,M_l .
\]
合计给
\[
 \begin{split}
 \sqrt{2l}\|E_l\|_{2,\nu}&\le U_l+T_l+\sqrt{2/\mathrm e}\,M_l,\\
 \sqrt{2l}\|H_{l/2}\overline q_l\|_{2,\nu}
       &\le\|\partial_z\overline F_l\|_{2,\mu}+\sqrt{2/\mathrm e}\,M_l .
 \end{split}                                                       \tag{8}
\]
上界可以按需使用，原 \(E_l\) 则保留了抵消。\(M_l\) 不是新的耗散预算，不能凭动能不等式认定其平方可积到 \(T_*\)。

## 3. 短段功的精确归一化

令 \(d\chi_L(l)=\frac{3}{16L^{3/4}}\min(L,l)l^{-5/4}dl\)。这是概率测度，因
\[
 \int_0^\infty \min(L,l)l^{-5/4}dl
    =(\tfrac43+4)L^{3/4}.
\]
记 \([p]_L=(\int |p_l|^2d\chi_L)^{1/2}\)，定义
\[
 H_*=\tfrac83 C_R L^{3/4}\sqrt{V\mathcal D},\qquad
 b_*=\sqrt{V\mathcal D},\qquad
 x=\frac{\|X\|_{\lambda_t}}{\sqrt{H_*}b_*},\qquad
 s=-\frac{\langle X,E\rangle_{\lambda_t}}
                        {\|X\|_{\lambda_t}\sqrt{H_*}b_*}.
\]
分母为零取零。对任意场 \(Y_l\)，
\[
 \|Y\|_{\lambda_t}^2\le H_*[\sqrt{2l}\|Y_l\|_{2,\nu}]_L^2.           \tag{9}
\]
故
\[
 0\le x\le\sqrt{\mathcal D_z/\mathcal D},\qquad
 |s|\le m_*:=\frac{[\sqrt{2l}\|E_l\|_{2,\nu}]_L}{b_*}
   \le\frac{[U_l+T_l+\sqrt{2/\mathrm e}M_l]_L}{b_*}.
\]
\(s\) 是与 \(X\) 反向的实际投影。写 \(\eta=L\mathcal D,\ C_*=\tfrac{16}3 C_R\)，则[原式 (4)](pairing.md) 精确成为
\[
 \boxed{\qquad \frac{P_L(t)}{\mathcal D(t)}
 = C_*\,\eta^{3/4}\frac{\sqrt V}{\mathcal D^{1/4}}\,x(s-x).
 \qquad}                                                         \tag{10}
\]
在 \(x>0\) 时，若要超过 \(\mathcal D/4\)，必须且只需
\[
 s>x+\frac{\mathcal D^{1/4}}{4C_*\eta^{3/4}\sqrt V\,x}.
\]
若仅有范数信息，\(x(s-x)\le m_*^2/4\)。这给出可以直接吸收的充分条件。即使三种偏差中某种很大，仍须检验投影方向。

## 4. 分辨旋流与子午项能各自承担多少

有时 \(V/\sqrt{\mathcal D}\) 很小。为避免把大的偏差平方后放大，直接用 (2)、(7)–(9)。令
\[
 B_\theta(t)=\frac{[\|\partial_z\overline F_l\|_{2,\mu}]_L}{\mathcal D(t)^{3/4}},
 \qquad
 B_m(t)=\frac{\sqrt{2/\mathrm e}\,[M_l]_L}{\mathcal D(t)^{3/4}}.
\]
若按 \(q=\partial_z J-B\cdot\nabla G\) 将 (1) 线性拆成 \(P_{\theta,L}+P_{m,L}\)，则
\[
 \boxed{\quad
 \frac{|P_{\theta,L}|}{\mathcal D}\le C_*\eta^{3/4}x B_\theta,\qquad
 \frac{|P_{m,L}|}{\mathcal D}\le C_*\eta^{3/4}x B_m .
 \quad}                                                          \tag{11}
\]
例如第一项用 \((2/V)\|X\|_{\lambda_t}\sqrt{H_*}[\|\partial_z\overline F_l\|_2]_L\)。第二项同理。这里
\[
 B_\theta\le\frac{\sup_{t-L\le u\le t}\sqrt{V(u)\mathcal D_z(u)}}{\mathcal D(t)^{3/4}} .
\]
因此在 \(L\mathcal D\le1\) 且这一比值趋零的一组时刻，旋流源的带外正功扣掉带内与带外的全部反向项后，净功绝对值为 \(o(\mathcal D)\)。若此时仍有 \(P_L>\mathcal D/4\)，就必须有 \(P_{m,L}>(1/4-o(1))\mathcal D\)，并且 \(x B_m\ge (1/4-o(1))/C_*\)。后一条仅为必要的幅度条件，子午项的正号须由原式检验。
