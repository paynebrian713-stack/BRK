# 固定外带上的回访间隔能否失去正功

2026-12-25，NS-01。基准 [cb0248e](https://github.com/paynebrian713-stack/BRK/commit/cb0248e64eee9071a582e18e961111b39b3fe13b)。[概要](README.md) · [选择与流动球](selection.md) · [古解和梯度](ancient.md) · [原有抵消](ledger.md) · [有限检查](check.py)。本稿为探索性解析候选，依赖的前稿及新证明均待独立复核。

## 1. 用哪个量判断间隔成败

仍取全空间、黏性一、无外力、有限能量的三维光滑轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)，非零旋流。假设有有限首次奇异时刻 \(T_*\)，取 \(0<a<T<T_*\)，写
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad\Pi_t=W^2,\quad X=\|\nabla W\|_{2,\mu},\\
 \mathcal N=\tfrac14\log(V/V(a)),\quad S=\log\frac{T_*-a}{T_*-T},\quad
 \mathcal G=\int_a^T X^2dt,\quad B=S+\mathcal G,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad
 Z=1+\int_a^T M^2dt,\qquad \kappa=B/(B+Z).
 \end{gathered}
\]
在[上轮主稿](../fixed-interval-returns-20261225/proof.md)的同一列报告 \(\mathcal N(T)\ge(1/8-o(1))S\) 上，继续检验[固定外带 (O1)](../fixed-interval-returns-20261225/outer.md)。具体假设是 \(\kappa\to0\)，并且只计
\[
                       a_1\le\kappa r M_i\le a_2,\qquad 0<a_1<a_2<\infty
                       \tag{1}
\]
的入选区间，[同格低层余额](../signed-low-rate-cells-20261225/proof.md)仍至少为 \(dB\)，\(d>0\) 固定。\(J_i=[s_i,s_{i+1}]\) 是[原段 (A1)–(A2)](../joint-compression-action-20261225/variation.md)，\(M_i=M(s_i)\)，完整段长 \(c_0/M_i^2\)，段上 \(M(t)\le2M_i\)。上述条件没有从首次奇异推出。

检验的局部量与上轮 \(T_L-A_L\) 完全相同，记其密度为
\[
            F(t,r,z)=(-u^r/r-r^{-2})W^2-\tfrac14|\partial_z W|^2.
            \tag{2}
\]
这包含真实速度、完整角向黏性和原来指定的四分之一轴向梯度。四次恒等式中的其余梯度仍须支付。这里不假定高源标签在两次访问之间也通过检验。

## 2. 从上轮取出的输入

以下局部命题只需真实方程和列出的组、区间与访问条件。设 \(Q\) 是由 \(m=\lfloor\delta/\sqrt\kappa\rfloor\) 个连续完整原段组成的时间组，\(\delta>0\) 固定。其[共同密度引理 (C2)](../fixed-interval-returns-20261225/common.md)给出选组条件，特别有
\[
 \sum_{h\subset Q}\left(1+\log_+\frac{M_{h-1}}{M_h}\right)
 +\frac{1}{\sqrt\kappa}\int_Q|\mathcal N'|dt
 +\frac{1}{\kappa}\int_Q X^2dt\le C_0' m .
 \tag{3}
\]
\(h\subset Q\) 指 \(J_h\subset Q\)。令
\[
 \Lambda_Q=\min_{t\in Q}W(t)^2,\quad P=[z_-,z_+],\quad
 l=|P|,\quad z_c=(z_-+z_+)/2,\quad
 m_P=\int_P\Lambda_Q(r,z)dz>0,\quad w_P=(m_P/l)^{1/2},
 \qquad d\nu_Q=r\,dr\,m_P\,\frac{dz_-dz_+}{l^2}.
\]
取上轮固定带配对 \((r,P,i,j)\)，\(i<j\)，记 \(V_{ij}=[s_i,s_{j+1}]\)。同一 \(r,P\) 的各对不重叠，且

* 两次访问均满足 (1)，\(1\le j-i\le D\) 固定有界，\(l\asymp\kappa r\asymp M_i^{-1}\)。用 \(M_{h+1}\le2M_h\) 从左右两端分别比较，得到 \(M_h\asymp M_i\) 对 \(i\le h\le j\) 成立。于是 \(M_i^2|V_{ij}|\le C_V\)。
* 第一次访问的时刻集 \(\mathcal T_i\subset J_i\) 上有
\[
 M_i^2|\mathcal T_i|\ge a_0,\qquad
 \int_P F(t,r,z)dz\ \ge\ (\sigma/4)\kappa M_i^2 m_P .
 \tag{4}
\]
\(a_0,\sigma>0\) 固定。由上轮主稿 (10) 取 \(\beta=1\)，利用 \(-u^r\ge \min(-u^r,-rU_g)\)。在 (1) 上 \(rM_i\sqrt\kappa\to\infty\)，故完整角向黏性的适用条件满足。第二次访问也有对应不等式。

在每个组内将配对的大小记为 \(\mathcal M_Q=\int\sum_{(i,j)}d\nu_Q\)，可在求和内加指示函数。由上轮 (12)，上述 \(l\) 范围内 \(\nu_Q\) 总质量至多固定数 \(C_\nu\)，因为 \(\int\Lambda_Qd\mu\le1\)。总配对大小 \(\mathcal M=\sum_Q\mathcal M_Q\asymp Z\)，组数至多 \(CZ/m\)，沿用上轮 (O3) 后的保留族也满足这两条。以下结论对单组给出一致误差，不需要将两个不同组的 \(\Lambda_Q\) 拼接。

## 3. 命题和证明

**命题。** 对每个预先固定的 \(A\ge1\)，令 \(x_c=(r,0,z_c)\)。将 (2) 按轴对称标量读取。除去 \(\mathcal M_Q=o(m)\) 的配对，以下整块区域都在正规时间内、远离轴，且在其中逐点有
\[
 \begin{gathered}
   s_i-A/M_i^2\le t\le s_{j+1},\qquad |x-x_c|\le A/M_i,\\
   \boxed{\quad F(t,x)\ge(\sigma/8)\,\kappa M_i^2 w_P^2.\quad}
 \end{gathered}\tag{5}
\]
可取 \(A\) 大于 \(lM_i/2\) 的统一上界，覆盖原来的整个 \(V_{ij}\times P\)。更精确地，对任何固定 \(\eta>0\)，在同一意义下，该区域内下面各量的振幅都小于 \(\eta\)
\[
 \frac{u}{M_i},\qquad
 \frac{W}{w_P},\qquad
 \frac{\nabla W}{M_i\sqrt\kappa\,w_P},\qquad
 \frac{F}{\kappa M_i^2 w_P^2}.
 \tag{6}
\]
振幅是区域内任意两点取值之差的范数上确界。误差允许依赖 \(A,\eta\) 及全部固定参数。没有给出 \(A\) 随 \(\kappa\) 增长的速率。

**证明。** 固定 \(A,\eta\)，先把 \(A\) 扩大到覆盖 \(P\)。若某条结论不成立，沿子列每次可在一组中标出大小至少 \(p m\) 的失败配对，\(p>0\) 固定。[选择引理](selection.md)从这些失败配对中取出一列，按
\[
 x=x_c+y/M_i,\qquad t=s_i+\tau/M_i^2,\qquad
 \tau_e=M_i^2(s_{j+1}-s_i)
\]
放大。旧轴距为 \(rM_i\ge a_1/\kappa\)。放大后的正规时间向过去覆盖任意紧区间，\(\tau_e\) 可取子列收敛到 \(e\in[c_0,C_V]\)，并有统一的后续时间余量。令 \(\lambda=\lim\kappa r M_i\in[a_1,a_2]\)。

[极限引理](ancient.md)给出在 \(-\infty<\tau\le e\) 上的局部一致收敛，也覆盖移动端点 \(\tau_e\)。存在常向量 \(b,L\) 和常数 \(w\ge1\)，使
\[
 U=u/M_i\longrightarrow b,\qquad
 \mathcal W=W/w_P\longrightarrow w,\qquad
 \nabla_y\mathcal W/\sqrt\kappa\longrightarrow L.
\]
写 \(\rho=M_i r(x)\) 为观测点到放大轴的距离，\(e_r(x)\) 为径向单位向量。于是
\[
 \frac{F(t,x)}{\kappa M_i^2 w_P^2}
 =
 \left(-\frac{U\cdot e_r(x)}{\kappa\rho}
       -\frac1{\kappa\rho^2}\right)\mathcal W^2
       -\frac14\left|\frac{\partial_{y_3}\mathcal W}{\sqrt\kappa}\right|^2
 \longrightarrow
 -\frac{b_1}{\lambda}w^2-\frac14|L_3|^2 .
 \tag{7}
\]
右端在整个紧区域上相同。(4) 给出左端在第一次访问时的轴段平均至少为 \(\sigma/4\)，因为 \(m_P=l w_P^2\)。故极限至少为 \(\sigma/4\)。充分晚时 (5)、(6) 全部成立，与所选配对失败矛盾。证毕。

特别地，极限 \(b_1<0\)。局部速度变平仍允许持续向内的非零速度。证明没有把这个常数设为零。

## 4. 上轮的三类中还剩哪一类

取 \(A\) 覆盖原区间。各组 (5) 的例外合计为 \(o(Z)\)。对其余配对，先在整段上积分
\[
          \int_{V_{ij}}\int_P F\,dzdt
              \ge(\sigma c_0/8)\kappa m_P .
          \tag{8}
\]
对照[上轮 (O4)–(O6)](../fixed-interval-returns-20261225/outer.md)，仍记 \(h_0=\sigma a_0/4,\ H=h_0\kappa m_P\)，\(U_P\) 为固定 \(\Lambda_Q\) 权下的真实向内平均速度。由 (5) 逐点有 \(-u^r>0\)，故 \(U_P\) 在整个 \(V_{ij}\) 均为正。为核对上轮按阈值截出的较短区间 \(L\)，还要保证它包含第一次访问的时刻集。

由 (O4) 和 \(\theta M_i|V_{ij}|/r\le h_0\kappa/8\)，必有 \(\sup_{V_{ij}}U_P\ge(15/2)\theta M_i\)。再由 (6) 对 \(u/M_i\) 取误差小于 \(\theta\)，固定权下的 \(U_P\) 在整个间隔均大于 \(\theta M_i\)。因此上轮 \(A_i,A_j\) 分别就是 \(\mathcal T_i,\mathcal T_j\)，\(L\) 包含它们至多差零测集。利用 (4) 的长度及 (5)，
\[
           T_L-A_L=\int_L\int_P F\,dzdt
           \ge(\sigma a_0/8)\kappa m_P=H/2 .
           \tag{9}
\]
这超过第一类的 \(H/4\) 门槛。故在上轮 (O3) 保留族中
\[
            \mathcal M_2+\mathcal M_3=o(Z),\qquad
            \mathcal M_1\asymp Z .
            \tag{10}
\]
按 \(r\,dr\,dz_-dz_+/l^2\) 对满足 (8) 的配对积分，使用上轮固定带覆盖上界，除以该固定上界后有可测 \(0\le\chi\le1\)，满足
\[
                  \int_a^T\int\chi F\,d\mu dt\ge c B.
                  \tag{11}
\]
使用了 \(\kappa Z=(1-\kappa)B\)，没有再乘一次 \(m_P\)。[原有分账](ledger.md)证明在上轮保留族中，失败配对的真实反向功至多为 \(o(B)\)，并给出高源标签在整段上的转移。没有推断那批配对的轴向梯度总量也是 \(o(B)\)。

## 5. 速度持续向内时，质点能否原地不动

另有一个与固定点读数不同的结论。对每个固定 \(A>0\)，除去 \(o(Z)\) 的配对，经过 \(x_c\) 的真实质点满足
\[
 r(\Phi_{s_i,s_i-A/M_i^2}(x_c))-r(x_c)\ \ge\ c_* A/M_i,
 \qquad c_*>0
 \tag{12}
\]
其中 \(c_*\) 可与 \(A\) 无关。事实上，由主稿上游[端点选取 (8)](../fixed-interval-returns-20261225/proof.md)，第一次访问时 \(m_P\ge6a_*\,\ell P_U,\ l\le\ell\)，\(P_U\) 是小格内 \(W^2\) 上确界。故在放大极限中 \(w^2\le 1/(6a_*)\)。由 (7) 和 (4) 得 \(-b_1\ge 6a_*a_1\sigma/4\)。极限引理给出真实轨线在放大后趋于 \(\mathbf b\tau\)，放大半径增量趋于第一坐标增量。若 (12) 以 \(c_*=6a_*a_1\sigma/8\) 失败达到固定比例，同样用选择引理取失败子列即矛盾。

(12) 表明每个固定倍数的速度长度 \(1/M_i\) 都能被穿过。相对环半径的位移在固定 \(A\) 下仍只有 \(O_A(\kappa)\)，不能把 \(A\) 擅自取成 \(1/\kappa\)。也没有证明两次访问之间更换了哪一批源。下一项应追问维持这段近常数向内速度的空间来源，以及维持时间增长时其贡献是否还足以覆盖原梯度。
