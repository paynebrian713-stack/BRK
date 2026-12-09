# 真实旋流源演化的投影无统一符号

2026-12-09（Asia/Shanghai），NS-01 / Ξ。初始基准 main `cd5eb79f0d3fb1650bd34bfb7757c2ed512d7edd`，接 [#359 演化失配](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md) 与 [#360 双门审查](../xi-common-birth-two-gate-audit-20261209/README.md)。本轮是一次有限的反向审查：能否先给真实演化源一个逐时耗散符号，再累计原门？

**结果。** 对可作为真实无外力 NS 光滑初值的纯旋流场，联合源 \(\Sigma\) 在当前源势方向的投影既可严格负，也可严格正。两例的环量上界相同，正例可取明确有限频率 \(N=1024\)。因此，不能从“来自黏性”推出该源投影逐时非正。另给出只检验实际接收方向的精确能量接口，保留负自能，不要求先控制整个失配范数。本稿没有证明深开原门的累计估计。

## 1. 保持原算子、测度和符号

沿用全空间、黏性一、无外力、有限能量、环量有界的严格轴对称光滑父解。写
\[
 F=u^\theta/r,\quad Q=F^2,\quad G_0=\partial_zQ,
 \quad U=b^r/r,\quad A=-\Delta_5,
 \quad\Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\]
原源满足
\[
 (\partial_t+b\cdot\nabla-\Delta_5)G_0=\Sigma,
\qquad
 \Sigma=-2\partial_z|\nabla F|^2
        -4\partial_z(UQ)-(\partial_zb)\cdot\nabla Q. \tag{1}
\]
使用 #359 的实能量空间及双线性型，角常数同原稿省略：
\[
 \|h\|_{\mathscr H}^2=\int(r^2|\nabla h|^2+h^2/2)\,dr\,dz,
\]
\[
 \mathfrak B(p,q)=\int(r^2\nabla p\cdot\nabla q-rp\,q_r)\,dr\,dz
 =\int r^2pAq\,dr\,dz.
\]
于是 \(\mathfrak B(h,h)=\|h\|_{\mathscr H}^2\)。反对称部分为
\[
 \mathfrak K(p,q)=-\int p(rq_r+q/2)\,dr\,dz,
\quad
 |\mathfrak K(p,q)|\le\|p\|_{\mathscr H}\|q\|_{\mathscr H}/\sqrt3,
\]
\[
 |\mathfrak B(p,q)|\le(2/\sqrt3)\|p\|_{\mathscr H}\|q\|_{\mathscr H}. \tag{2}
\]
本轮审查的逐时量是
\[
 \mathcal J(F,b)=\mathfrak B(A^{-1}\Sigma,A^{-1}G_0). \tag{3}
\]
它是原演化源在当前未阈值化源势方向的投影，不是原 \(\mathcal R_0\)，也不是 \(\int a_t\|d_t\|^2dt\)。量的方向和区别不能省略。

对一个未施加原门的真实短时对，Duhamel 给
\(A^{-1}[G_0(t)-S_b(t,s)G_0(s)]=(t-s)A^{-1}\Sigma(s)+o(t-s)\)
（在固定光滑父解的 \(\mathscr H\) 中）。所以 (3) 是这类演化差投向当前源势的一阶系数。这个检验不保证原出生门在该短时对非空。

## 2. 两个有权椭圆估计

若 \(h=A^{-1}R\)，由 \(\mathfrak B(h,h)=\int r^2hR\) 得
\[
 \|A^{-1}R\|_{\mathscr H}\le\sqrt2\|r^2R\|_{L^2(dr\,dz)}.
\]
若 \(R=\partial_zP\)，先在 \(z\) 分部积分，则
\[
 \|A^{-1}\partial_zP\|_{\mathscr H}
 \le\|rP\|_{L^2(dr\,dz)}. \tag{4}
\]
以下输入是 Gaussian 及其导数，势取五维 Newton 解，均属于该空间。可先在轴正则提升、有限远端上积分，再按 (4) 取极限；这里没有假设 \(F\) 在轴上为零。

令初值纯旋流
\[
 u_0(x,y,z)=(-yF_0(r,z),\ xF_0(r,z),\ 0).
\]
下面的 \(F_0\) 对 \(r^2\) 光滑且快速衰减，故 \(u_0\) 是真实 Cartesian 散度零 Schwartz 场，轴上正则。其局部唯一光滑 NS 解存在；经典轴对称局部解类可参见 [Chen–Fang–Zhang §3](https://arxiv.org/html/1505.00905v1)。这不是一个强迫标量模型。

初时 \(b=0\)、\(U=0\)、\(\partial_zb=0\)，所以真实联合源在这一截面恰为
\[
 \Sigma(0)=-2\partial_z|\nabla F_0|^2. \tag{5}
\]
子午速度之后通常会生成；不把它设为全历史恒零。

## 3. 负投影的显式 Gaussian

取 \(F_0^-=e^{-c(r^2+z^2)}\)，\(c>0\)。令 \(R=\sqrt{r^2+z^2}\)，则
\[
 h_c=A^{-1}\partial_z(F_0^-)^2=z f_c(R),
\quad f_c(R)=-R^{-5}\int_0^R s^4e^{-2cs^2}ds.
\]
\(f_c'\) 为正，且
\[
 f_c'(R)=4cR^{-6}\int_0^R s^6e^{-2cs^2}ds.
\]
直接微分 Gaussian 得
\[
 A^{-1}\Sigma(0)=4c^2\partial_ch_c,
 \qquad \partial_ch_c=\frac{zR}{2c}f_c'(R).
\]
对任意相应衰减的径向 \(f,g\)，在 \(r=R\sin\alpha,z=R\cos\alpha\) 上作角积分，
\[
 \mathfrak B(zg,zf)=\frac\pi2\int R^3gf\,dR
 +\frac\pi8\int R^4fg'\,dR
 +\frac\pi8\int R^5g'f'\,dR.
\]
代入 \(g=Rf_c'/(2c)\) 并分部积分，边界项均为零，得到
\[
 \mathfrak B(\partial_ch_c,h_c)
 =-\frac{3\pi}{16c}\int_0^\infty R^5(f_c')^2dR.
\]
该径向积分可精确算为
\[
 \int R^5(f_c')^2dR
 =c^{-2}\int_0^{\pi/4}\sin^6\alpha\,d\alpha
 =\frac{15\pi-44}{192c^2}.
\]
因此
\[
 \boxed{\mathcal J(F_0^-,0)
       =-\frac{\pi(15\pi-44)}{256c}<0.}\tag{6}
\]

## 4. 正投影的真实初值与有限频率

取
\[
 \Phi(r,z)=e^{-r^2-z^2/4},\quad f=\Phi^2=e^{-2r^2-z^2/2},
\qquad F_{0,N}^+=\Phi\cos(Nz).
\]
记
\[
 l=\tfrac12A^{-1}\partial_zf,\qquad
 o_N=\tfrac12A^{-1}\partial_z(f\cos(2Nz)),\qquad
 h_N=A^{-1}G_0=l+o_N.
\]
由 \(|\nabla(\Phi\cos Nz)|^2\) 的精确展开，
\[
 \frac{A^{-1}\Sigma(0)}{N^2}=-2l+2o_N+e_N,
\]
\[
 e_N=\frac1N A^{-1}\partial_z(f_z\sin2Nz)
 -\frac1{N^2}A^{-1}\partial_z(|\nabla\Phi|^2(1+\cos2Nz)). \tag{7}
\]
这保留的是同一个真实 \(F_{0,N}^+\) 的全部初始联合源；不是给三项分别任意指定符号。

令 \(t_N=-f\sin(2Nz)/(4N)\)。可以直接检查
\[
 At_N-\tfrac12\partial_z(f\cos2Nz)
 =\partial_z\!\left(\frac{f_z\sin2Nz}{4N}\right)
 +\frac{\Delta_{r,5}f\sin2Nz}{4N},
\quad\Delta_{r,5}=\partial_{rr}+3r^{-1}\partial_r.
\]
故由 (4)，\(\|o_N-t_N\|_{\mathscr H}\le C_e/N\)，其中
\[
 C_e=\frac{\sqrt\pi+\sqrt{114\pi}}{32}\le\frac23.
\]
下面所有常数可由一维 Gaussian 矩算出，\(N\ge1\) 时成立：

| 实际量 | 足够的显式界 |
| --- | --- |
| \(M_f=\int r^2f^2dr\,dz\) | \(\pi/32\) |
| \(\|l\|_{\mathscr H}\) | \(L_0=\sqrt{3\pi}/32\le1/10\) |
| \(\|t_N\|_{\mathscr H}\) | \(T=\tfrac12\sqrt{\pi/32}+\sqrt{21\pi}/32\le1/2\) |
| \(\|f\|_2\) | \(\sqrt\pi/2\le9/10\) |
| \(\|e_N\|_{\mathscr H}\) | \(R_0/N\)，\(R_0=\sqrt\pi/8+2\sqrt{267\pi/2048}\le8/5\) |
| \(\|t_N\|_{\mathscr H}^2\) 的下界 | \(M_f/8-C_1/N\)，\(C_1=3\sqrt\pi/512\le1/80\) |

例如 \(\|A^{-1}\partial_zf\|^2\le2\|r^2f_z\|_2^2=3\pi/256\)，给出表中的 \(L_0\)。最后一行来自将 \(\cos^2(2Nz)\) 写成常数加 \(\cos(4Nz)\)，对振荡项分部积分一次，再估计 \(f f_z\) 交叉项；其余导数平方非负。

由反对称性，保留共同源的交叉项得
\[
 \frac{\mathcal J(F_{0,N}^+,0)}{N^2}
 =-2\|l\|^2+2\|o_N\|^2
       +4\mathfrak K(o_N,l)+\mathfrak B(e_N,l+o_N). \tag{8}
\]
这里所有范数均为 \(\mathscr H\) 范数。对 \(t_N\) 用原变量的反对称式，有
\[
 |\mathfrak K(t_N,l)|
 \le\frac{\|f\|_2}{4N}(1+1/\sqrt2)L_0,
\]
\[
 |\mathfrak K(o_N-t_N,l)|\le C_eL_0/(\sqrt3N).
\]
结合表中界及 \(1/\sqrt3\le3/5\)、\(1+1/\sqrt2\le7/4\)，(8) 的总误差系数不超过
\[
 2C_1+4TC_e
 +4\left[\tfrac14\|f\|_2(1+1/\sqrt2)L_0+C_eL_0/\sqrt3\right]
 +\tfrac2{\sqrt3}R_0(L_0+T+C_e)
 \le\frac{24647}{6000}<5.
\]
常数项由 \(M_f/4-2\|l\|^2\ge\pi/512\) 保留。所以
\[
 \boxed{\frac{\mathcal J(F_{0,N}^+,0)}{N^2}
       \ge\frac\pi{512}-\frac{24647}{6000N}
       >\frac\pi{512}-\frac5N.}\tag{9}
\]
明确取 \(N=1024\)，即得
\[
 \mathcal J(F_{0,1024}^+,0)>1024(2\pi-5)>1024>0.
\]
这个正号由解析余项界保证，不依赖高频 NS 数值模拟或一次未证明的极限交换。

两族初值的 \(\|\Gamma_0\|_\infty\) 在 \(c=1\) 时均为 \(1/e\)。正例的旋流能量满足
\[
 \|u_{0,N}^\theta\|_{2,\mu}^2
 =\frac{\sqrt{2\pi}}{16}(1+e^{-2N^2}),
\]
对 \(N\) 一致有限；其高阶初值范数随频率增长。没有把这些不同初值拼成一条父历史。局部解中相关投影在起点连续：在固定光滑短窗，五维提升后的旋流方程系数及所需导数有界。对有限个多项式权导数作能量估计，得到 \(F\) 的相应带权连续性，从而 \(r^2G_0,r^2\Sigma\) 在 \(L^2(dr\,dz)\) 连续（近轴的 \(r^4\) 平方权弱于五维 \(r^3\) 权，远端由多项式权控制），再用 (4)。因此两个严格符号也在各自足够短的正时间内保留，但没有宣称共同、尺度一致的保持时长。这里传播的是旋流的有限带权范数，不假设整个 NS 速度在后续仍是 Gaussian 或 Schwartz。

## 5. 固定阈值不能消除这项逐时反例

对任一上述固定初值作 NS 缩放 \(u_\lambda(x,t)=\lambda u(\lambda x,\lambda^2t)\)，则
\[
 F_\lambda=\lambda^2F(\lambda x),\quad
 G_{0,\lambda}=\lambda^5G_0(\lambda x),\quad
 \Sigma_\lambda=\lambda^7\Sigma(\lambda x),
\quad \mathcal J_\lambda=\lambda^6\mathcal J.
\]
环量界不变，物理能量乘 \(\lambda^{-1}\)。若实际接收阈值 \(k>0\) 固定，写
\[
 q_{k,\lambda}=A^{-1}\partial_z(F_\lambda^2-k^2)_+
             =A^{-1}G_{0,\lambda}-z_{k,\lambda}.
\]
#359 的同源阈值界给
\(\|z_{k,\lambda}\|_{\mathscr H}\le k\sqrt{N_Q}\)，其中
\(N_Q=\int r^2F^2dr\,dz\) 在此缩放下不变。故
\[
 \lambda^{-6}\mathfrak B(A^{-1}\Sigma_\lambda,q_{k,\lambda})
 =\mathcal J+O(k\lambda^{-2}). \tag{10}
\]
正、负两种符号对充分大的 \(\lambda\) 都保留。这个结论只处理不同真实初值的逐时投影；不是同父累计估计的反例，也没有证明原 \(\eta\) 或深开门在这些短窗非空。

## 6. 保留负自能的方向性接口

回到 #359 的原正规窗与**仅选时间对**的原权 \(w_t(s)=\mathbf1_B\eta_t(s)\theta(s,t)\)。保持其 \(a_t,g_t,p_t,q_t,d_t,z_t\) 的实际定义，特别是
\(q_t=p_t+d_t-z_t\)。于是完整时间读数精确满足
\[
 -a_t\mathfrak B(p_t,q_t)
 =a_t[-\|q_t\|^2+\mathfrak B(d_t,q_t)
                         -\mathfrak B(z_t,q_t)]. \tag{11}
\]
对固定 \(\eta_0\in(0,1)\)，只对已知可付的阈值项用 Young，得到
\[
 \mathcal R_0(W;\theta)
 \le\epsilon P_c(W)+C_{\epsilon,\eta_0,b_0}
 +\int_W a_t\left[\mathfrak B(d_t,q_t)
                       -(1-\eta_0)\|q_t\|^2\right]dt. \tag{12}
\]
用的是 \((2/\sqrt3)\|z\|\|q\|\le\eta_0\|q\|^2+\|z\|^2/(3\eta_0)\)，以及原 \(\int a_t\|z_t\|^2<\infty\)。本稿没有给 (12) 最后一项新的累计上界；它是一个比先控制全 \(\|d_t\|^2\) 更有方向性的待证接口。

调用 #359 的真实伴随公式时必须注意双线性型的顺序。定义反自伴 \(K\) 使 \(\mathfrak K(p,q)=(p,Kq)_{\mathscr H}\)。令
\[
 q_t^\dagger=(I-K)^{-1}(I+K)q_t.
\]
由 \(\|K\|\le1/\sqrt3<1\)，该算子有定义；Cayley 变换给
\[
 \|q_t^\dagger\|=\|q_t\|,
\qquad \mathfrak B(q_t^\dagger,d_t)=\mathfrak B(d_t,q_t). \tag{13}
\]
所以可在原三项联合伴随作用中用这个实际接收方向检验 (12)。先取紧支撑光滑势逼近 \(q_t^\dagger\)，按原有界联合泛函取极限；不宣称三项分别绝对收敛。直接把测试势取成 \(q_t\) 而交换 \(\mathfrak B\) 的两参数，会遗漏反对称项。

## 7. 本轮排除什么，仍需证明什么

本轮排除的是对全部正规轴对称 NS 历史普遍成立的逐时源投影单符号捷径。它不否定额外原门前件下的条件符号定理，也不否定 #359 的全失配范数充分估计。它更没有提供首次奇异历史或原门正净功见证。

后续在一个深开的同档／相邻档**整时间组**上，直接检验 (12) 的方向性超额，保留 (1) 三项的联合符号与负自能。若使用 #360 的空间细分，先支付 #359 的核恢复误差；不能将空间掩码直接塞进整时间组的符号算子。对角、相邻项、完整余额和同族 Hall 义务均保留。

[辅助检查](check.py)与[输出](check.json)完成 73 项命名检查，其中包含16组联合源多项式身份、Gaussian 矩、明确余项的有理上界、有限维转置身份及3组径向数值交叉检查（各直接积分 \(\mathfrak B\) 与径向平方积分）。数值积分不作区间证书，没有进行 NS 数值模拟。连续证明在正文给出；这些有限检查不认证所有上游 PDE 估计。特别是 (12) 的空间核恢复费用沿用 #359 的解析证据，本轮没有把它升级为独立证书。

本文为本会话内部解析推导与严格自审，没有独立同行评议、原创性确认或新 Lean 验收。BRK state／contract／frontier 本轮均会话终止，无法刷新；没有恢复节点或更改形式契约。既有静态三消费者及 Gaussian 历史修复边界均不改变。
