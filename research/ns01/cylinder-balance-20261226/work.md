# 正净功必须在哪里产生

2026-12-26 · NS-01 · [判断](README.md) · [柱面恒等式](identity.md) · [同次越线的固定细柱](excursions.md)

## 1. 全额扣除原耗散，限制同一段中的反复上升

取[合格分量](excursions.md) \(J=(s,b)\)，\(R\) 取 (13) 的半径，仍以 \(\lambda\) 为入口四次量，\(e_J\le\epsilon^{1/4}\lambda\)。在任何径向集合 \(D\) 上记
\[
 \begin{split}
 \mathcal P_D(t)
 &=\int_D\left[(-rv-1)\frac{P}{r^2}-\frac34|\nabla F|^2\right]d\mu ,\\
 \mathcal P_{<R}&= C_R-A_R-\tfrac34G_R,\qquad
 \mathcal P_{<R}+\mathcal P_{>R}=V'/4 .
 \end{split}
\]
这里的 \(P=F^2=(u^\theta)^4\)。\(\mathcal P\) 保留 \(v\) 的两个符号，轴商和全部梯度费用均按原方程扣除。无柱面项混入此定义。

对 \(J\) 内任意有限族内部不交的上升段 \([p_i,q_i]\)，全空间恒等式和外圈正功上界给
\[
 \sum_i\int_{p_i}^{q_i}\mathcal P_{<R}\,dt
          \ge\sum_i\frac{V(q_i)-V(p_i)}4-e_J,\qquad
 \int_J(\mathcal P_{<R})_+dt\ge\tfrac14\operatorname{Var}^+_J V-e_J .
                                                                    \tag{15}
\]
第二项可将上升分段取上确界得到。这里只有一次 \(e_J\)。即使多次跌回两倍线以下，整个外圈也不能分别给每次上升提供一份新的额度。[式 (13)–(14)](excursions.md) 还限制通过柱面的两种真实通量。

## 2. 建立与维持在同一份有符号预算中出现

令 \(u_*=\sup B_J\)，若为报告终点用连续延拓到该端点的值。则 \(V(u_*)\ge2\lambda\)。定义实际的无量纲轴商费用
\[
       a_J=\lambda^{-1}\int_s^{u_*} A_R(t)dt .
\]
由 (11)，在 \(B_J\) 上 \(V_{<R}\ge(1-4\epsilon^{1/4})\lambda\)。所以
\[
 \begin{split}
 a_J&\ge(1-4\epsilon^{1/4})\ell_J/R^2
       \ge(1-4\epsilon^{1/4})\epsilon^{-1/4}\sqrt{X/\lambda},\\
 \int_s^{u_*}(C_R-\tfrac34G_R)dt
    &\ge\lambda\left(\tfrac14-\epsilon^{1/4}+a_J\right).
 \end{split}                                                       \tag{16}
\]
第二式只将 (15) 在 \([s,u_*]\) 上使用一次，把原来扣去的轴商搬到右侧。不能在计算 \(\mathcal P\) 以后再收一次 \(a_J\)。若 \(\lambda/X\) 有界，所需压缩功相对于入口 \(\lambda\) 必须无界。若 \(\lambda/X\) 很大，第一行右侧可能小。因此以下直接用实际 \(a_J\)。

## 3. 核心结论，一条有内半径下界的原净功环带

充分晚时可假设 \(e_J\le\lambda/32\)。令
\[
     d_+=\sqrt{\frac{\ell_J}{4a_J}},\qquad
     d_-=\frac{d_+}{(1+32a_J)^{3/4}} .
\]
由 (16) 有 \(0<d_-<d_+<R\)。存在**同一个时刻** \(u\in B_J\) 及一个在整个 \([s,u]\) 固定的 \(d\in[d_-,d_+]\)，使
\[
 \boxed{\qquad
     V_{<d_+}(u)\le\lambda/4,\qquad
     \int_s^u\mathcal P_{\{d<r<R\}}dt\ge\lambda/8 .
 \qquad}                                                           \tag{17}
\]
只有 \(V_{<d_+}\) 的小量在这个端点上断言。环带净功按整段、同一解、固定内外半径计算。证明不将环带外的工作换算为带内功，也不把一个端点的读数外推到后续时刻。

**选时刻。** 因
\[
  \int_{B_J}V_{<d_+}(t)dt\le d_+^2\int_s^{u_*}A_Rdt
                     =\lambda\ell_J/4 ,
\]
可取这样的 \(u\in B_J\)。对所有 \(0<d\le d_+\)，
\(N_d(u)\ge V_{>d}(u)\ge7\lambda/4,\ N_d(s)\le\lambda\)。

**补量与环带的差。** 令 \(y=\log d\)，\(s_d=(r/d)^4\)，固定上述同一时间段，定义
\[
 B_0(y)=\int_s^u\!\int_{r<d}s_d P/r^2\,d\mu dt,\qquad
 T_0(y)=\int_s^u\!\int_{\mathbb R} P(t,d,z)\,dzdt .
\]
则 \(0\le B_0\le a_J\lambda\)，\(B_0'=T_0-4B_0\)。[式 (3)](identity.md) 和其内侧配方给
\[
 \begin{split}
 \int_s^u\mathcal P_{>d}dt&=\tfrac14(N_d(u)-N_d(s))+H_0(y),\\
 H_0(y)&=\frac34\int_s^u\!\int_{r<d}s_d
           \left(|F_r+2F/r|^2+|F_z|^2\right)d\mu dt-\tfrac12T_0(y).
 \end{split}                                                       \tag{18}
\]
\(H_0\) 可负。仅用 \(N_d\) 在端点的增长，不足以确认外侧有足额的原净功。

**半径方向的估计。** 再作一次精确配方。将 \(F_r+2F/r\) 写成 \(F_r+2F/(3r)+4F/(3r)\)。展开后用
\(2\int_{r<d}s_d F_r F/r\,d\mu=T_d-4\int_{r<d}s_dP/r^2\,d\mu\)，得到
\[
 \begin{split}
 H_0(y)
 &=\frac34\int_s^u\!\int_{r<d}s_d
       \left(|F_r+2F/(3r)|^2+|F_z|^2\right)d\mu dt
           +\tfrac12T_0-\tfrac43B_0\\
 &\ge\tfrac12\left(B_0'+\tfrac43 B_0\right).
 \end{split}                                                       \tag{19}
\]
若在从 \(d_-\) 到 \(d_+\) 的整段几乎处处 \(H_0<-\lambda/32\)，将
\(B_0'+4B_0/3<-\lambda/16\) 乘 \(e^{4y/3}\) 积分，得
\[
 B_0(\log d_-)\ \ge\
   \frac{3\lambda}{64}\left((d_+/d_-)^{4/3}-1\right)
             =\tfrac32 a_J\lambda ,
\]
与 \(B_0\le a_J\lambda\) 矛盾。故可取 \(H_0\ge-\lambda/32\) 的半径。利用 \(\int_s^u\mathcal P_{>R}dt\le e_J\) 和 (18)，环带原净功至少为
\(3\lambda/16-\lambda/32-\lambda/32=\lambda/8\)。证毕。

## 4. 扩散的时间尺度究竟留下什么

* 若 \(a_J\le A\) 一致，则 \(d\ge[2\sqrt A(1+32A)^{3/4}]^{-1}\sqrt{\ell_J}\)。只有远小于 \(\sqrt{\ell_J}\) 的极细内圈在这段历史中产生正净功，无法满足 (17)。
* 若 \(a_J\) 很大，\(d_-\) 可低至常数倍的 \(\sqrt{\ell_J}\,a_J^{-5/4}\)。此时 (16) 要求相应增大的同段压缩功。没有证明基本动能足以否定它。

(16)、(17) 是同时必要的两种检验。不能把 (17) 的 \(\lambda/8\) 额外加到 (16)。不同 \(J\) 的源历史也可能重叠。这里只用 (9) 的跨层控制来筛选分量，未声称 \(\sum_J\lambda/8\) 是不可重复使用的物理耗散。

## 5. 用同一环带的真实向内耗散做跨层检查

可以把 (17) 转成同一解上可直接相加的费用。记
\[
  D_J^{\rm ring}=\{d<r<R\},\qquad
  V_J^{\rm ring}=\int_{D_J^{\rm ring}}P\,d\mu,\quad
  Y_J^-=\int_{D_J^{\rm ring}}U_-^2d\mu .
\]
\(d,R,u\) 使用 (17) 同一组见证，只在 \([s,u]\) 积分。令
\[
 \rho_\lambda(t)=\sqrt{\lambda/V(t)},\qquad
 H_J^{\rm ring}=\int_s^u \rho_\lambda V V_J^{\rm ring}dt,\qquad
 E_J^-=\int_s^u \rho_\lambda Y_J^-dt .
\]
由环量界，在充分晚的报告上，环带内 \(F\le2C_\Gamma/d^2\)。先由 (17) 得正的原净功，再向上估计向内部分，故
\[
 \frac{\lambda d^2}{16C_\Gamma}
    \le\int_s^u\!\int_{D_J^{\rm ring}}U_- Fd\mu dt
    \le\lambda^{-1/2}\sqrt{H_J^{\rm ring} E_J^-}.
\]
于是对同一报告上的全部合格分量
\[
 \boxed{\quad
 \sum_{j,J}\frac{\lambda^3 d^4}{H_J^{\rm ring}}
 \le 256 C_\Gamma^2 C_d\int_a^T\!\int_{r<R_{\max}} U_-^2d\mu dt=o(1),
 \qquad
 \sum_{j,J}H_J^{\rm ring}\le C_d X ,
 \quad}                                                            \tag{20}
\]
其中 \(R_{\max}=\sup_J d_J\to0,\ C_d=(1-2^{-1/2})^{-1}\)，\(d_J\) 是 [外侧选径上限](excursions.md)，区别于环带内半径 \(d\)。求和使用逐时刻的 \(\sum_{j,J:t\in J}\rho_\lambda(t)\le C_d\)。端点可忽略。\(U_-^2\) 全时空可积，故缩柱上的积分趋零。这里 \(H_J^{\rm ring}>0\) 由正功保证，包含实际回看段，不能直接当成 \(Z_J\)。

特别地，用 \(d\ge d_-\) 和 \(Z_J\le16\lambda^2\ell_J\)，再作 Cauchy–Schwarz 可得
\[
 \sum_{j,J}\frac{Z_J}{\sqrt\lambda\,a_J(1+32a_J)^{3/2}}
                           =o(\sqrt X).                             \tag{21}
\]
因此若固定正比例 \(X\) 的合格分量能使
\(\sqrt\lambda\,a_J(1+32a_J)^{3/2}\le K\sqrt X\)，首次奇异就会矛盾。不过 (16) 已能限制部分此类情形，(20) 的额外信息在于它只读**选定的环带内、真实向内的那部分耗散**。当内半径很小，\(d^4\) 也可很小，尚无相反方向的统一下界。
