# 短滞后内的轴向负带、带外与真实子午输运

2026-12-26 · NS-01 · [判断](README.md) · [偏差界](defect.md) · [合计](prefix.md) · [脉冲](pulses.md)

## 1. 原接收与两段时间

取三维全空间、黏性一、无外力、有限能量的光滑轴对称不可压 NS 强解，初值无散且属 \(H^k,\ k\ge3\)。固定 \(0<a<T<T_*<\infty\)，候选首次奇异时刻为 \(T_*\)，只取非零旋流。沿用[上一稿式 (4)–(9)](../joint-reception-20261226/history.md)。子午速度为 \(B=(v,b)\)，旋流为 \(f\)，\(F=f^2,\ J=F/r^2\)，角涡量 \(\omega=v_z-b_r,\ G=\omega/r\)。本稿约定
\[
 d\mu=r\,dr\,dz,\qquad d\nu=r^3dr\,dz,\qquad
 V(t)=\int F^2d\mu,\quad W=F/\sqrt V,\quad \Pi=W^2,
\]
\[
 \mathcal A=\int\Pi/r^2d\mu,\qquad
 \mathcal D=\int|\nabla W|^2d\mu,\quad \mathcal D_z=\int |W_z|^2d\mu .
\]
这里 \(d\nu\) 是去掉角常数的五维径向测度。令 \(H_s=e^{s\Delta_5}\)，\(\Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)，\(\mathcal U=\partial_z(-\Delta_5)^{-1}\)。实际方程的热输入为
\[
 q(u)=\partial_z J(u)-B(u)\cdot\nabla G(u),\qquad
 (\partial_t-\Delta_5)G=q,\qquad\mathcal U G=-v/r .
\]
在接收时刻 \(t>a\)，设 \(0<L=L(t)\le t-a\)。保留连续滞后而不改源时刻，
\[
 P_L(t)=\int_{t-L}^t\langle \Pi(t),\mathcal U H_{t-u}q(u)\rangle_\mu du . \tag{1}
\]
稍后取 \(L=\min(t-a,1/\mathcal D(t))\)。非零且归一化的 \(W\) 在全空间不可能梯度为零。式 (1) 计算这段真实热输入的合计，包含早期涡量在该段受输运的作用。来源标签与按出生时刻区分的旧、近期源不同。

## 2. 如何同时计入负带和带外的正功

固定 \(t,u\)，写 \(\tau=t-u\)。[上一稿式 (11)](../joint-reception-20261226/kernel.md) 对 \(J\) 的轴向核来自
\[
 \partial_{zz}H_l^5(d)=H_l^5(d)
                    \frac{(z-\zeta)^2-2l}{4l^2},\qquad l\ge\tau .
\]
当 \(|z-\zeta|\le\sqrt{2\tau}\) 时全部为负或零。带外需对 \(l\) 积分，仍有正有负。以下先按同一个 \(l\) 匹配实际源和接收，然后用自伴性。这将把两侧的差合进同一项。

令 \(s_l=\min(L,l)\)，横线表示 \([t-s_l,t]\) 上的时间平均，譬如 \(\overline q_l=s_l^{-1}\int_{t-s_l}^t q(u)du\)。则
\[
 \boxed{\quad
 P_L(t)=-\frac1{V(t)}
 \int_0^\infty s_l
   \left\langle \partial_z H_{l/2}(F(t)^2/r^2),
                     H_{l/2}\overline q_l\right\rangle_\nu dl .
 \quad}                                                            \tag{2}
\]
证明用 \(\mathcal U H_\tau=\int_\tau^\infty \partial_z H_l\,dl\)，将 \(d\mu\) 改成 \(d\nu\) 使接收多一个 \(r^{-2}\)。五维热算子自伴，轴向导数分部积分带来负号。对 \(l\) 固定时，只有 \(t-u\le l\) 的输入可用，因此时间权是 \(s_l\)。这里 \(l\) 是反演所用的热参数，可远大于实际滞后 \(t-u\)。不把 \(l>L\) 去掉。

## 3. 对同一切片取加权均方根

令
\[
 k_l=H_{l/2}(r^{-2})=\frac{1-e^{-r^2/(2l)}}{r^2},\qquad
 P_l^0 g=\frac{H_{l/2}(g/r^2)}{k_l},\qquad
 m_l=P_l^0 F(t),\quad R_l=\sqrt{P_l^0(F(t)^2)} .
\]
第一式可将 \(r^{-2}\) 写成 \(\int_0^\infty e^{-p r^2}dp\)，四维横向热演化后被积函数为
\((1+2lp)^{-2}\exp(-p r^2/(1+2lp))\)，作 \(p/(1+2lp)\) 代换即得。轴上按极限取值。\(P_l^0\) 对每个输出点为概率平均，\(R_l>0\)。定义
\[
 X_l=k_l\,\partial_z R_l,\qquad
 E_l=H_{l/2}\overline q_l-X_l .
\]
将其写成三个可逐项检查的量，
\[
 \begin{split}
 E_l={}&k_l\partial_z(m_l-R_l)\\
 &+k_l P_l^0(\partial_z\overline F_l-\partial_z F(t))\\
 &-H_{l/2}\overline{B\cdot\nabla G}_l .
 \end{split}                                                       \tag{3}
\]
第一项测量空间平均与均方根之差的轴向变化，第二项来自这一段内旋流梯度的改变，第三项为真实子午输运。最后一项先取乘积再平均。第一项即使在同一时刻也不一般为零。

对 \((l,r,z)\) 取 \(d\lambda_t=s_l R_l\,dl\,d\nu\)。因
\(\partial_z H_{l/2}(F(t)^2/r^2)=2R_l X_l\)，有精确式
\[
 \boxed{\quad
 P_L(t)=-\frac{2}{V(t)}\big(\|X\|_{\lambda_t}^2+
                       \langle X,E\rangle_{\lambda_t}\big)
       =\frac{\|E\|_{\lambda_t}^2}{2V(t)}
          -\frac{2}{V(t)}\|X+E/2\|_{\lambda_t}^2 .
 \quad}                                                            \tag{4}
\]
因此正功的充要条件为
\[
                    -\langle X,E\rangle_{\lambda_t}>
                                      \|X\|_{\lambda_t}^2 .          \tag{5}
\]
这比要求带外质量很大多出一个方向条件。若 \(E\) 与 \(X\) 正交，或 \(E=-X\)，都没有正净功。三个偏差必须在同一测度下相加后再比较。单独对三项取有利方向会漏掉交叉项。

**积分合法性。** 可先取 \(0<\epsilon<l<M\) 和光滑截断。对每个固定正规前缀，实际 \(F_z\in L^\infty_tL^2_\mu\)，\(B\times\operatorname{curl}B\in L^\infty_tL^2_\mu\)，来自光滑性和有限能量。下一页[式 (6)–(10)](defect.md) 对未作时间平均的每个 \(u\) 也成立，给出 (2) 的绝对积分上界 \(C_{a,T}\int_0^\infty \min(L,l)l^{-5/4}dl<\infty\)。也给出 (4) 的两个平方可积性。由此可放宽截断、换序。五维径向提升和三维角向向量恒等式在光滑轴端按原场延拓。
