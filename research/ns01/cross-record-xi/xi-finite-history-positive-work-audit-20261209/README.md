# 同一真实有限历史的正两时作用及原峰值门审查

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 main `710eb3d1445102f7a5ee0113bb651e2ad875da9d`。接 [#359 的完整核与符号型](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md)、[#364 的源投影与负自能接口](../xi-source-defect-sign-audit-20261209/README.md)。本轮只检验一个较强的符号捷径，不更换原消费者或分账。

**结论与范围。** 存在一个全空间、无外力、黏性一、有限能量、环量有界的轴对称 NS 光滑父解及正时间矩形 \(I\times J\subset\{0<s<t<T_0\}\)，使完整、未作空间切割的两时作用
\[
 -\mathfrak B\bigl(A^{-1}S_b(t,s)G_0(s),A^{-1}G_0(t)\bigr)>0
 \qquad ((s,t)\in I\times J). \tag{1}
\]
因此，即使保留接收场的负自能，也不能普遍断言这种完整作用非正。本构造中原运行峰值恒定，原远出生门在整个有限窗为空；(1) **不是原门正净功见证，也不反驳原 \(P_c/256+C\) 目标**。它说明对原门前件的使用不能被一个无条件符号断言替代。

以下给连续证明；[辅助复算](check.py)及[精确区间输出](check.json)只检查代数、Gaussian 矩和标量严格符号。没有数值求解 NS，没有计算最小可用频率或具体扰动幅度。

## 1. 精确对象和保留的负项

沿用
\[
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 A=-\Delta_5,\quad \Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},
 \quad d\mu=r\,dr\,dz.
\]

\(S_b(t,s)\) 是**实际子午速度** \(b=(u^r,u^z)\) 的齐次传播：
\((\partial_t+b\cdot\nabla-\Delta_5)Z=0\)。使用 #359 的实能量空间及双线性型
\[
 \|h\|_{\mathscr H}^2=\int(r^2|\nabla h|^2+h^2/2)\,dr\,dz,
\]
\[
 \mathfrak B(p,q)=\int(r^2\nabla p\cdot\nabla q-rp q_r)\,dr\,dz
 =\int r^2pAq\,dr\,dz,
\quad |\mathfrak B(p,q)|\le\tfrac2{\sqrt3}\|p\|_{\mathscr H}\|q\|_{\mathscr H}.
 \tag{2}
\]

五维轴正则提升、Newton 逆和角常数都保持原归一化。#359 的完整核恒等式将 (1) 等同于
\(-\langle G_0(s),T_{s,t}\mathscr P G_0(t)\rangle_\mu\)，其中
\(\mathscr P h=r^2A^{-1}(h/r)\)。此处未施加原 \(\eta\)、接收时间集或任何空间掩码。

记 \(p=A^{-1}S_b(t,s)G_0(s),q=A^{-1}G_0(t),d=q-p\)，则精确地
\[
 -\mathfrak B(p,q)=-\|q\|_{\mathscr H}^2+\mathfrak B(d,q). \tag{3}
\]
我们证明左端可以严格正，因而没有在审查中先丢掉负自能。双线性型两参数的次序始终保持，未以 \(\mathfrak B(q,d)\) 替代 \(\mathfrak B(d,q)\)。

后文反复用 #364 的两个已在原空间中证明的估计：
\[
 \|A^{-1}R\|_{\mathscr H}\le\sqrt2\|r^2R\|_{L^2(dr\,dz)},\qquad
 \|H(P)\|_{\mathscr H}\le\|rP\|_2,
 \quad H(P)=A^{-1}\partial_zP. \tag{4}
\]

## 2. 两个扩散速率的严格负相关

先在轴向热方程计算平方的谐波，随后局部化到真实全空间。由
\(f_0(z)=\cos z-\cos3z\)，时刻 \(\tau\) 的热演化是
\(a\cos z-b\cos3z\)，其中 \(a=e^{-\tau},b=e^{-9\tau}\)。平方的常数及 \(2,4,6\) 次余弦系数是
\[
 C_0=(a^2+b^2)/2,\quad C_2=a^2/2-ab,
 \quad C_4=-ab,\quad C_6=b^2/2.
\]
初始平方为 \(1-\frac12\cos2z-\cos4z+\frac12\cos6z\)。将这个平方齐次热传播到 \(\tau\)，其对应系数为
\[
 P_0=1,\quad P_2=-\tfrac12e^{-4\tau},\quad
 P_4=-e^{-16\tau},\quad P_6=\tfrac12e^{-36\tau}.
\]
所以振荡部分的平均相关为
\[
 C(\tau)=\tfrac12\sum_{m=2,4,6}P_mC_m
 =-\tfrac18e^{-6\tau}+\tfrac14e^{-14\tau}
       +\tfrac12e^{-26\tau}+\tfrac18e^{-54\tau}. \tag{5}
\]
固定 \(\tau=1/5\)。严格的有理区间给
\[
 -0.019685928685<C(1/5)<-0.019685928684<-1/64,
\]
\[
 0<C_0(1/5)<0.348821884242<3/8. \tag{6}
\]
这些小数是向外取整的有理端点，并非浮点符号判定。具体算法：对每个正有理数 \(y\in\{2,6,14,18,26,54\}/5\)，以 40 阶正 Taylor 和 \(S_{40}\) 为 \(e^y\) 的下界，尾项以上界
\[
 \frac{y^{41}/41!}{1-y/42}
\]
控制；倒数后得到 \(e^{-y}\) 的有理上下界，再按 (5) 的符号传播。

## 3. 全空间 Gaussian 局部化和完整双线性型极限

令
\[
 \Phi_L=e^{-r^2-z^2/(4L^2)},\quad f_L=\Phi_L^2,
 \quad F_{0,N}=\Phi_L(\cos Nz-\cos3Nz),\quad t_N=\tau/N^2.
\]
这里 \(N\) 先趋于无穷以证明存在一个**有限**可用值；之后固定这个值。设
\[
 F_N^h(t)=e^{t\Delta_5}F_{0,N},\quad
 P_N=e^{t_N\Delta_5}F_{0,N}^2,\quad Q_N=(F_N^h(t_N))^2,
 \quad p_N=H(P_N),\ q_N=H(Q_N).
\]
将证明
\[
 \lim_{N\to\infty}\mathfrak B(p_N,q_N)
 =C_0(\tau)\|H(f_L)\|_{\mathscr H}^2+C(\tau)M_L,
 \quad M_L=\int r^2f_L^2dr\,dz=\frac{\pi L}{32}. \tag{7}
\]
这一步保留径向部分和反对称部分；单独的周期相关 (5) 不是全空间证明。

**高频势的控制。** 对固定轴正则 Schwartz 包络 \(f\) 和 \(k>0\)，令 \(v_k=-f\sin(kz)/k\)。直接微分得
\[
 Av_k-\partial_z(f\cos kz)
 =\partial_z(f_z\sin(kz)/k)+\Delta_{r,5}f\sin(kz)/k.
\]
由 (4)，
\[
 \|H(f\cos kz)-v_k\|_{\mathscr H}
 \le\frac{\|rf_z\|_2+\sqrt2\|r^2\Delta_{r,5}f\|_2}{k}. \tag{8}
\]
而 \((v_k)_z=-f\cos kz-f_z\sin(kz)/k\)，径向导数及函数本身为 \(O(1/k)\)。于是对固定正整数 \(m,n\)，由 (2)、(8) 和 Riemann–Lebesgue 引理，
\[
 \mathfrak B(H(f\cos mNz),H(f\cos nNz))
 \longrightarrow\mathbf1_{m=n}\,\frac12\int r^2f^2dr\,dz. \tag{9}
\]
与固定低频势 \(H(f)\) 的两种次序交叉项均趋零：其主项是轴向导数的振荡积分，其余含一个 \(1/N\)。反对称项同样含一个 \(1/N\)，并没有假设 \(\mathfrak B\) 对称。

**实际 Gaussian 热流。** 精确公式为
\[
\begin{split}
 e^{t\Delta_5}(e^{-\alpha r^2-\beta z^2}\cos kz)
 ={}&(1+4\alpha t)^{-2}(1+4\beta t)^{-1/2}\\
 &\cdot\exp\!\left[-\frac{\alpha r^2}{1+4\alpha t}
 -\frac{\beta z^2}{1+4\beta t}-\frac{k^2t}{1+4\beta t}\right]
 \cos\!\left(\frac{kz}{1+4\beta t}\right).
\end{split} \tag{10}
\]
取 \(t=t_N\)，继承平方和当前平方的包络均趋于 \(f_L\)；相应谐波系数趋于上节的 \(P_m,C_m\)。与 \(mNz\) 的频率差为 \(O(1/N)\)，所以各平方与
\(f_L\sum_m P_m\cos mNz\)、\(f_L\sum_m C_m\cos mNz\) 的差在 \(\|r\cdot\|_2\) 中为 \(O(1/N)\)。Gaussian 乘以 \(z\) 仍可积，因而这个相位误差是有控制的。用 (4) 传到势空间，再用 (9)，即得 (7)。

低频项由 (4) 的第一个估计控制：
\[
 \|H(f_L)\|_{\mathscr H}^2\le2\|r^2(f_L)_z\|_2^2
 =\frac{3\pi}{256L}. \tag{11}
\]
固定 **\(L=4\)**。结合 (6)、(7)、(11)，得到严格余量
\[
 \lim_{N\to\infty}\mathfrak B(p_N,q_N)
 <\frac38\frac{3\pi}{1024}-\frac1{64}\frac\pi8
 =-\frac{7\pi}{8192}<0. \tag{12}
\]
因此存在有限 \(N_0\)，使每个整数 \(N\ge N_0\) 都给 \(\mathfrak B(p_N,q_N)<0\)。例如可要求更弱的严格余量 \(-7\pi/16384\)。本文**没有算出 \(N_0\)**；不能把 #364 另一种逐时例子的 \(N=1024\) 移植为本构造已验收的频率。

## 4. 从热构造到同一条真实 NS 父历史

现在固定上节一个有限 \(N\ge\max\{N_0,1\}\)，设 \(T_0=2t_N<1\)。取实际初值
\[
 u^\epsilon_0(x,y,z)=\epsilon(-yF_{0,N}(r,z),xF_{0,N}(r,z),0).
 \tag{13}
\]
它是 Cartesian 散度零 Schwartz 场，对 \(r^2\) 光滑，轴上正则。初始环量满足
\(\|r u^\theta_0\|_\infty\le2\epsilon/e\)，物理能量有限。经典轴对称局部唯一光滑解的背景参见 [Chen–Fang–Zhang §3 开头](https://arxiv.org/html/1505.00905v1#S3)；以下还需明确的小幅度连续性，而不能只引用局部存在。

在一个固定高阶 \(H^m(\mathbb R^3)\)、\(m\ge8\) 中，对 NS mild 方程在固定 \([0,T_0]\) 作通常的收缩估计。因为 \(N,T_0\) 已经固定，对充分小 \(\epsilon>0\) 得
\[
 \|u^\epsilon\|_{C_tH^m}=O_N(\epsilon),\qquad
 \|u^\epsilon-\epsilon v^h\|_{C_tH^m}=O_N(\epsilon^2),
 \quad v^h=e^{t\Delta_3}u^1_0. \tag{14}
\]
具体地，双线性 mild 项在这个空间的界为 \(C_{m,T_0}\|u\|^2\)，小球收缩半径为初值范数的固定倍数，给出两条估计。线性热流仍为纯旋流，且 \(v^{h,\theta}/r=F_N^h\)，由
\(\Delta_3(rFe_\theta)=r(\Delta_5F)e_\theta\) 得到。因此实际
\[
 \|b^\epsilon\|_{C_tL^\infty}
 +\|U^\epsilon\|_{C_tL^\infty}=O_N(\epsilon^2),
 \qquad U^\epsilon=b^{\epsilon,r}/r. \tag{15}
\]
轴上的商由 Cartesian 轴正则及梯度界解释。子午流在之后通常不为零；没有把热构造宣称为一条 \(b\equiv0\) 的真实 NS 解。

环量在同一有限历史中也有界：实际 \(\Gamma=r u^\theta\) 满足
\(\partial_t\Gamma+b\cdot\nabla\Gamma=(\partial_{rr}-r^{-1}\partial_r+\partial_{zz})\Gamma\)，轴迹为零。由 \(u\) 有界，远端 \(|\Gamma|\le r\|u\|_\infty\) 只有线性增长，可用任意小的二次增长远端屏障证明通常的最大值原理，再让屏障趋零。因此 \(\sup_{[0,T_0]}\|\Gamma\|_\infty\le\|\Gamma_0\|_\infty\)。这不需要假定全速度的后续 Schwartz 衰减。

下面给出传播和势空间连续性的具体控制，避免由全速度的非局部压力衰减臆测后续仍为 Schwartz。

**实际传播的一个有权能量估计。** 令
\(\|Z\|_Y^2=\int r^4Z^2dr\,dz\)。对轴正则光滑核函数，径向 Hardy 不等式给
\[
 \int r^2Z^2dr\,dz\le\frac49\int r^4Z_r^2dr\,dz.
\]
由真实物理散度零，\(\partial_rb^r+\partial_zb^z+4b^r/r=3U\)。对 \(D_bZ=R\) 分部积分得
\[
\begin{split}
 \tfrac12\frac d{dt}\|Z\|_Y^2
 ={}&-\int r^4|\nabla Z|^2+\tfrac32\int r^2Z^2
       +\tfrac32\int r^4UZ^2+\int r^4ZR\\
 \le{}&\tfrac32\|U\|_\infty\|Z\|_Y^2+\|Z\|_Y\|R\|_Y.
\end{split} \tag{16}
\]
扩散实际还保留至少三分之一的径向梯度耗散。光滑核函数截断逼近及该估计将演化延拓为 \(Y\) 上的有界强连续传播，范数至多 \(\exp(\frac32\int\|U\|_\infty)\)。这里轴上边界因 \(r^3\) 或 \(r^4\) 消失，不要求 \(Z(0,z)=0\)。

令 \(Z^\epsilon=S_{b^\epsilon}(t,0)G_N(0)\)，其中 \(G_N(0)=\partial_zF_{0,N}^2\) 不含 \(\epsilon\)；令 \(Z^h=e^{t\Delta_5}G_N(0)\)。二者之差在实际 \(D_{b^\epsilon}\) 下的源为 \(-b^\epsilon\cdot\nabla Z^h\)。\(Z^h\) 是固定有限 Gaussian 谐波的导数，故 \(\sup_{[0,T_0]}\|\nabla Z^h\|_Y<\infty\)。由 (15)、(16)，
\[
 \|Z^\epsilon-Z^h\|_{C_tY}=O_N(\epsilon^2). \tag{17}
\]

**当前真实源的连续性。** 对任一轴正则速度，其旋流分量 \(w=u^\theta\) 满足
\(\|w/r\|_\infty\le C\|u\|_{C^1}\)。又
\[
 r^2G_0=2w\partial_zw,\qquad
 \|w\partial_z\widetilde w\|_{L^2(dr\,dz)}
 \le(\|w\|_\infty\|w/r\|_\infty)^{1/2}
          \|\partial_z\widetilde w\|_{L^2(d\mu)}. \tag{18}
\]
这个双线性界及 (14) 给
\(\|\epsilon^{-2}G_0^\epsilon(t_N)-\partial_z(F_N^h(t_N))^2\|_Y=O_N(\epsilon)\)。结合 (4)、(17)，有
\[
 \epsilon^{-2}p^\epsilon=p_N+O_{\mathscr H,N}(\epsilon^2),
 \quad \epsilon^{-2}q^\epsilon=q_N+O_{\mathscr H,N}(\epsilon),
\]
\[
 \mathfrak B(p^\epsilon,q^\epsilon)
 =\epsilon^4\mathfrak B(p_N,q_N)+O_N(\epsilon^5)<0 \tag{19}
\]
对充分小的正 \(\epsilon\) 成立。这里
\(p^\epsilon=A^{-1}S_{b^\epsilon}(t_N,0)G_0^\epsilon(0)\)、
\(q^\epsilon=A^{-1}G_0^\epsilon(t_N)\)。式 (19) 保留了**同一真实历史的实际传播**，并未用热传播替换结论中的算子。

所有常数允许依赖已经固定的 \(N\)；先 \(N\) 后 \(\epsilon\) 的次序不可交换。没有声称相同 \(\epsilon\) 对所有 \(N\) 都适用。用到 \(O(\epsilon^5)\) 已足够，不需要未经额外证明的六次余项。

由 (16)、(18) 及光滑解连续性，(19) 的严格符号在 \((s,t)=(0,t_N)\) 的一个相对邻域持续。可以取 \(I\Subset(0,t_N)\)、\(J\Subset(t_N/2,T_0)\)，使 \(\sup I<\inf J\) 且 (1) 在 \(I\times J\) 上处处成立。因此正净作用既不是仅在初始截面上的导数，也不是在单个零测度时间对上的符号；对该矩形以非负非零时间权积分仍严格为正。

## 5. 固定源和接收阈值也可恢复，但原峰值门仍为空

本节将两类条件分开审查。

**固定阈值。** 对刚选定的一个父解做 NS 缩放
\(u_\lambda(x,t)=\lambda u(\lambda x,\lambda^2t)\)。固定原数值 \(\ell\ge k>0\)，在基准坐标内它们变为 \(\ell/\lambda^2,k/\lambda^2\)。对 \(G_\delta=\partial_z(F^2-\delta^2)_+\)，弱链式法则给
\(G_\delta=\mathbf1_{|F|>\delta}G_0\)，且
\[
 \|G_\delta-G_0\|_Y\longrightarrow0\quad(\delta\downarrow0). \tag{20}
\]
这是支配收敛：\(G_0\in Y\) 由 (18) 保证，在 \(F=0\) 集合上 \(G_0=2FF_z=0\)。用 (16) 传播出生端收敛，再由 (4) 传到两势。因此固定 \(\ell,k\) 的完整两时作用满足
\[
 \lambda^{-4}\big[-\mathfrak B(p_{\ell,\lambda},q_{k,\lambda})\big]
 \longrightarrow-\mathfrak B(p,q)>0. \tag{21}
\]
在任一固定内部正时间对可先选足够大的有限 \(\lambda\)，再以连续性取一个正时间矩形。这里只恢复阈值，未恢复原时空门。

尺度复算为：\(F_\lambda=\lambda^2F\)、\(G_{0,\lambda}=\lambda^5G_0\)、势为 \(\lambda^3\)，所以单对 \(\mathfrak B\) 为 \(\lambda^4\)，双时间积分为 \(\lambda^0\)，原
\[
 P_c(W)=\int_W\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz\,dt
\]
也是 \(\lambda^0\)。环量上界不变，物理能量为 \(\lambda^{-1}\)。其中径向权 \(r^2\) 的换元贡献是 \(\lambda^{-2}\)，不能误取正二次幂。

**原峰值门。** 峰值定义回读[原支付稿 (R.1) 后](../hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md#1-原消费者和本轮验收对象)，幅值条件回读 [v0.54 §1](../xi-v054-long-lag-signed-endpoints-transport-20261201.md#1-同一父解与长滞后区间)。在 (19) 选择 \(\epsilon\) 时进一步缩小，使
\(\sup_{0\le v\le T_0}\|u^\epsilon(v)\|_\infty<1\)，这与固定 \(N\) 的严格正作用相容。取任一 \(0<a<\inf I\)。因 \(T_0<1\)，原运行峰值
\[
 m(v)=\max\{a^{-1/2},\sup_{0\le w\le v}\|u^\epsilon(w)\|_\infty\}
 =a^{-1/2}\quad(a\le v\le T_0). \tag{22}
\]
所以对任一原固定 \(J_{\rm far}\ge1\)，必要的远出生条件
\(m(s)\le2^{-J_{\rm far}}m(t)\) 对所有这些时间对都失败。原 \(\eta_t(s)\) 在这个窗中为零。无需再用其他门条件来解释这种排除。

缩放同时取 \(a_\lambda=a/\lambda^2\)，则 \(m_\lambda(v/\lambda^2)=\lambda m(v)\)，其比值仍为一。故 (21) 的阈值恢复不能激活原远出生门。没有时间依赖的 Galilean 加速，也没有用 \(F\) 的幅度偷换全速度运行峰值。

## 6. 严格自审与原任务的关系

| 易混淆的事项 | 本轮实际处理和限制 |
| --- | --- |
| 轴正则、全空间与有限能量 | (13) 是 Cartesian 散度零 Schwartz 初值；后续用真实 NS 局部解，不假设速度继续快速衰减。轴上不强加 \(F=0\) 或势为零。 |
| 周期算例与完整核 | (5) 只是谐波计算；(7)–(12) 给 Gaussian 局部化、低频费用、反对称部分及完整 \(\mathfrak B\) 的连续证明。 |
| 同一历史和实际传播 | (14)–(19) 在一个固定 \(N\)、一个固定小 \(\epsilon\) 的同一解上证明。实际 \(b^\epsilon\) 的影响由 (16)–(17) 支付，未设为全程零。 |
| 逐时正源与有限两时正作用 | #364 只检验源投影；本轮保留 (3) 的负自能，并得到正时间矩形上的完整正作用。 |
| 极限与有限见证 | 严格负极限余量给存在有限 \(N\) 的证明；没有给显式 \(N_0\)、\(\epsilon\)、\(\lambda\) 数值，也没有 NS 数值模拟。 |
| 固定阈值与原门 | (20)–(21) 仅恢复固定阈值；(22) 证明原峰值门为空。不得称为原门失效史或原 \(\mathcal R_0\) 的反例。 |
| 尺度与累计 | 单对作用为四次幂，双时间积分和原 \(P_c\) 都尺度不变；未把不同缩放解拼成一条无限级联历史。辅助检查首次运行发现径向换元幂在检查式中误写为正，已改为 \(r^2\mapsto\lambda^{-2}r^2\) 后复算。 |
| 新上界、证书和文献 | 本轮没有取得原累计上界。局部存在引用是背景，不能当本构造的已发表证明；未完成新颖性调查、独立同行评议或 Lean 验收。 |

严格符号证明排除的只是“所有正规轴对称父历史、所有未门控时间对，完整作用恒非正”这一断言。它不否定 #359 的条件夹角判据、#364 的方向性接口，或带额外原门前件的累计估计。

**原消费者保持开放：** 所有正规前缀统一的 \(\mathcal R_0\le P_c/256+C\)，深开整时间组的方向性超额累计，对角／相邻项、续解连接及同族 Hall 均没有在本轮结清。有限窗正作用可由该窗的加性常数容纳；它自身不产生任何前缀一致上界的矛盾。

下一有限任务应回到原实际时间权，而不能继续扩大无条件符号假设：先在 \(m(t)\ge2^{J_{\rm far}}m(s)\) 的实际出生—接收组中，将峰值再生的非线性 Duhamel 必要份额与 #364 的方向性超额配到**同一个父解、同一时间组**；检验能否由原 \(P_c\) 给出一次累计支付。仅有峰值翻倍的必要条件或单窗小误差，均不等于该累计支付已经成立。

## 7. 证据状态与交接

这是探索后整理的内部解析证明和自审。使用 Python 与 SymPy，在本目录运行 `python check.py` 可重生成检查输出。检查脚本完成 37 项命名检查，覆盖平方谐波、完整 Gaussian 热方程身份、高频椭圆修正身份、Gaussian 矩、有理指数区间、传播能量系数、Cartesian 散度和尺度。其结果不自动认证上述连续 PDE 证明或任何上游核恢复。

BRK state／contract／frontier 本轮均返回 `Session terminated`，无法刷新；没有新建形式任务或恢复节点，也未使用旧 head 冒充当前证书。历史有限周期瞬时契约不涵盖此处的同父真实历史。既有静态三个 minimax 消费者、NS-127 形式证书、NS-128/129 Gaussian 历史修复及其形式组合边界均不改变。本稿不宣称独立同行评审、原创性确认或完整 Lean 认证。
