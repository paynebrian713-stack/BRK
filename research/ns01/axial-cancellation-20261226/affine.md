# 移动中心上的轴向反差和两种有效扩散

2026-12-26 · NS-01 · [摘要](README.md) · [接收泛函](history.md) · [形变误差](defect.md) · [接回原目标](selection.md)

## 1. 按出生点选参考流，留下真实余项

固定 \(s\in I_j,\ y_0=(\rho,\zeta),\ 0<\rho<\ell_j\)。写 \(\ell=\ell_j,\ h=h_j\)。沿真实子午轨迹
\[
 R'=v(u,R,Z),\quad Z'=b(u,R,Z),\quad (R(s),Z(s))=(\rho,\zeta)
\]
定义
\[
 a_0(u)=v(u,R,Z)/R,\quad A(u)=R(u)/\rho,\quad
 P(u)=\int_s^u A^{-2}dv_0,\qquad Q(u)=\int_s^u A^4dv_0 ,
\]
两个积分中的 \(A\) 在 \(v_0\) 取值。固定正规段上 \(R>0\)。取与该点速度相同、按物理体积无散的参考场
\[
 B_0(u,r,z)=(a_0 r,\ Z'-2a_0(z-Z)).
\]
它只匹配速度和所选径向伸缩。其他剪切、转动、应变差均放进 \(B-B_0\)。在坐标 \(x=r/A,\ y=A^2(z-Z)\) 下，\(d\mu=x\,dx\,dy\)，参考场沿物质导数消失，剩余扩散为
\(A^{-2}(\partial_{xx}+3x^{-1}\partial_x)+A^4\partial_{yy}\)。

令 \(H_P(x,\rho)\) 为四维径向热核，按 \(\rho^3d\rho\) 归一化，\(k_Q(y)=(4\pi Q)^{-1/2}e^{-y^2/(4Q)}\)。定义
\[
 D_{\ell,Q}=\partial_y(k_Q-\varphi_\ell*k_Q),\qquad
 K(u;r,z)=\rho^2 H_{P(u)}(x,\rho)D_{\ell,Q(u)}(y).                  \tag{4}
\]
于是 \(K\) 解参考场的无源方程，初始分布对 \(d\mu\) 为 \(L_\ell[\delta(r-\rho)\delta(z-\zeta)/\rho]\)。因出生积分用 \(\rho\,d\rho d\zeta\)，系数是 \(\rho^2\)。角向平均已包括在径向热核内。取 \(c=c_j\)，真实演化对这一点的响应为
\[
 K(c)+E(c),\qquad
 E(c)=-\int_s^c\mathcal S(c,u)((B-B_0)\cdot\nabla K)(u)\,du.        \tag{5}
\]
即使流场很强，(5) 的余项后面仍用真实输运。将 (5) 对
\(\mathbf1_{\rho<\ell}\alpha J\,d\mu(y_0)ds\) 积分，得到 \(G_{j,\alpha}(c)\)。符号由 \(K\) 满足真实算子的右侧为 \(+(B-B_0)\cdot\nabla K\) 确定。先在 \(s+\varepsilon\) 起算 Duhamel 式，再取弱极限。初始分布的处理、余项可积性及一般掩码的极限见[误差稿末节](defect.md)。

## 2. 恰好保留了什么抵消

以下 \(P,Q,A\) 未标时间时取 \(c\)。对称性和四维热核积分给
\[
 \int_0^\infty\rho^2 H_P(x,\rho)x\,dx
   =1-e^{-\rho^2/(4P)} .                                         \tag{6}
\]
确实左侧等于 \(\rho^2 e^{P\Delta_4}(|\cdot|^{-2})(\rho)\)。将 \(|X|^{-2}\) 写成 \(\int_0^\infty e^{-v|X|^2}dv\)，热演化后积分为
\(\rho^2\int_0^\infty(1+4Pv)^{-2}\exp[-v\rho^2/(1+4Pv)]\,dv\)，换元即得 (6)。

令 \(k=2\) 当 \(\int y\varphi(y)dy=0\)，其余取 \(k=1\)。则
\[
 \int D_{\ell,Q}dy=0,\quad
 \|D_{\ell,Q}\|_1\le C_\varphi' Q^{-1/2}
                   \min\{1,(\ell/\sqrt Q)^k\}.                   \tag{7}
\]
这是 \(k_Q'\) 的平移差估计。一次矩消失时减去线性项再用 \(\|k_Q'''\|_1=CQ^{-3/2}\)。不对未经说明的核强加对称性。

从[接收稿 (3)](history.md) 可得更精细的带符号公式
\[
 \mathcal P_{j,T}K(c)=
 \rho^2\int H_P(x,\rho)x\,dx
       \int D_{\ell,Q}(y)\{\psi_{j,T}(Ax,Z+A^{-2}y)-m(x)\}dy .    \tag{8}
\]
\(m(x)\) 是任意有界的轴向常量，可按 \(x\) 选取。若核为偶核，则 \(D_{\ell,Q}\) 为奇函数，内积分也可写成 \(y>0\) 上 \(D_{\ell,Q}(y)\) 乘
\(\psi_{j,T}(Ax,Z+A^{-2}y)-\psi_{j,T}(Ax,Z-A^{-2}y)\) 的积分。它要读的是经过后续真实漂移后的接收差。不能假设实际接收自动对称。

## 3. 轴向扩散过弱时，径向扩散必增强

令 \(\tau=c-s\)。由 Hölder，
\[
 \tau=\int_s^c(A^{-2})^{2/3}(A^4)^{1/3}du\le P^{2/3}Q^{1/3},
 \qquad P\sqrt Q\ge\tau^{3/2}.                                   \tag{9}
\]
所以不论该真实轨迹伸缩比有多大，
\[
 \boxed{\quad
 \|K(c)\|_{1,\mu}
 \le C(1-e^{-\rho^2/(4P)})Q^{-1/2}\min\{1,(\ell/\sqrt Q)^k\}
 \le C\frac{\rho^2}{h^{3/2}}\min\{1,(\ell/\sqrt Q)^k\} .
 \quad}                                                         \tag{10}
\]
第二式用 \(\tau\ge h/8\)。定义 \(P_j^0\) 为[接收稿](history.md) 的 \(P_j\) 只读 (5) 中 \(K(c)\) 的部分。于是对 \(|\alpha|\le1\)，
\[
 |P_j^0(\alpha;T)|
 \le C h^{-3/2}\int_{I_j}\int_{\rho<\ell}
       |\alpha| F \min\{1,(\ell/\sqrt Q)^k\}d\mu ds
 \le C(e_j/\sqrt h)^3.                                          \tag{11}
\]
用了 \(\rho^2J=F,\ \int_{I_j}\int_{\rho<\ell}F\le\ell^2 e_j\)。常数可依固定 \(\delta,\varphi\)。若所选点的 \(Q\ge\gamma h\) 且 \(e_j/\sqrt h\le1\)，上界可改成 \(C_\gamma(e_j/\sqrt h)^{3+k}\)。特别是零一阶矩核给出五次幂。若 \(Q\) 很小仍有三次幂。这里尚未估计真实余项 \(E(c)\)，也没有从 \(\sum e_j<\infty\) 推出这两个比值小。

## 4. 真实轨迹何时能使 \(Q\) 很小

若 \(Q\le q_0\) 且 \(16q_0\le c-s\)，则在 \([s,s+16q_0]\) 上必有 \(R\le\rho/2\)。否则该段 \(A^4>1/16\)。到首次减半时刻 \(u_0\) 有
\[
          \int_s^{u_0}(-v/R)(u,R,Z)du=\log2 .
\]
令 \(m(s,\rho,\zeta)\) 为沿此真实轨迹从 \(s\) 到 \(s+d\le c\) 的 \((-v/r)_+\) 时间平均值对 \(d>0\) 取上确界。取 \(q_0=Q\) 或用 \(Q\ge(c-s)/16\)，得
\[
        Q^{-1}\le C(h^{-1}+m),\quad
        \int_{I_j}\int m^2d\mu ds
              \le C\int_{t_j}^{c_j}\int |v/r|^2d\mu du .          \tag{12}
\]
第二式是沿保持 \(d\mu\) 的流将一维极大函数平方界拉回，见[误差稿](defect.md)。例如零一阶矩时，令 \(U\) 为 (11) 所积分的出生集合，\(d_j^-=\int_{t_j}^{c_j}\int (v/r)_-^2d\mu du\)，则
\[
 |P_j^0(\mathbf1_U;T)|\le C\frac{\ell^2}{h^{3/2}}
   \left[\frac1h\int_U Fd\mu ds+
           \left(\int_U F^2d\mu ds\right)^{1/2}\sqrt{d_j^-}\right]. \tag{13}
\]
(12) 可只用负速度部分。各 \([t_j,c_j]\) 至多重叠两次。这是对贡献大小的限制，没有给每条减半轨迹分配一份互不重叠的动能。
