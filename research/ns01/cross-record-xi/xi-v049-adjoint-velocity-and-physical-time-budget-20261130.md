# Ξ v0.49 移动出生截点的速度配对与伴随物理预算

2026-11-30（Asia/Shanghai），NS-01。推导基准 main 7aa6b45ea353969385bbed18743aa2850c78fea2。直接输入为 [Ξ v0.48 的移动出生截点](xi-v048-moving-source-cut-physical-budget-20261130.md)、[Ξ v0.45 的原全空间有符号功](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md)、[NS-147 的轴上共轭](../radial-stretch/NS-147-signed-adjoint-axis-conjugation-20261129.md) 与 [NS-152 的真实齐次传播](../radial-stretch/NS-152-high-amplitude-source-20261129.md)。

原移动截点功可用实际截点子午速度和三维无散伴随速度精确配对。将纯旋向势乘 \(r\) 后得到服从最大值原理的标量。借此可用原物理耗散支付全回溯时段的伴随速度平方积分。固定倍增差的全空间门槛还需要控制移动端点的累计读数。

## 1. 原配对与三维速度形式

沿用 v0.48 的黏性一、无外力、有限能量、环量有界、严格轴对称父解及全部正规前缀条件。用其 \(a,\ell,k,\eta,\theta,\tau_0,m,\mathcal E_*,E_K(t)\)，只计正长的出生区间，记 \(\mathcal A_K=\{t:|E_K(t)|>0\}\)。在 \(\mathcal A_K\) 上写 \(\sigma=\sigma_K(t)\)、\(M=m(\sigma)\)，以及
\[
\phi_t=w(t)H_k(t),\qquad
G_\sigma(v)=S_b(v,\sigma)\Omega(\sigma),\qquad
I_K^w(t)=-\int U[G_\sigma(t)]\phi_t r^2\,dr\,dz .
\]
其中 \(0\le w\le 1\)，\(H_k=(F^2-k^2)_+\)、\(F=u^\theta/r\)、\(U_b=b^r/r\)。沿用 \(d\bar x=dx/(2\pi)\)，以下三维范数及内积皆用 \(d\bar x\)。v0.48 (1.2) 给 \(W_K^w(a,T)=\int_{\mathcal A_K\cap[a,T]}I_K^w(t)\,dt+O(1)\)，余量仍对 \(K,w,T\) 一致。

设 \(\mathbb P\) 为三维全空间 Leray 投影。给定实际 \(\sigma\)，在 \([\sigma,t]\) 上取无散 \(B_\sigma\) 解
\[
\partial_v B_\sigma-\Delta_3 B_\sigma+
\mathbb P\big[(b\cdot\nabla)B_\sigma+(\nabla b)^{\mathsf T}B_\sigma\big]=0,
\qquad B_\sigma(\sigma)=b(\sigma).
\tag{49.1}
\]
固定正规区间上系数及空间导数有界，线性能量与平滑给唯一速度。绕轴转动及过轴平面反射的对称性使 \(B_\sigma\) 为轴对称子午场。对任意 \(B\)，括号等于 \(\nabla(b\cdot B)-b\times\operatorname{curl}B\)。对 (49.1) 取旋度，得到
\[
\partial_v \operatorname{curl}B_\sigma-\Delta_3\operatorname{curl}B_\sigma+
(b\cdot\nabla)\operatorname{curl}B_\sigma
-(\operatorname{curl}B_\sigma\cdot\nabla)b=0 .
\]
设 \(\operatorname{curl}B_\sigma=\eta_B e_\theta\)，拉伸的旋向分量为 \(U_b\eta_B\)。以 \(r\) 除该分量方程得到 \((\partial_v+b\cdot\nabla-L_5)(\eta_B/r)=0\)，初值为真实 \(\Omega(\sigma)\)。轴正则性及齐次传播唯一性给 \(\eta_B=rG_\sigma\)；实际三维 Hodge 恢复给 \(B_\sigma^r/r=U[G_\sigma]\)。全空间有限能量速度由其散度和旋度唯一确定。余切形式的线性方程可对照 [Constantin，命题 3 的余切方程 (29)](https://web.math.princeton.edu/~const/xlnsF.pdf)。

记 \(V_t(v)\) 为下式在反向时间 \(\tau=t-v\) 的解，右侧 \(b=b(t-\tau)\)，左侧沿 \(\tau\) 微分。
\[
\partial_\tau V_t=\Delta_3 V_t+(b\cdot\nabla)V_t-(V_t\cdot\nabla)b,\qquad
V_t(t)=-\mathbb P(\phi_t e_r),\qquad \operatorname{div}V_t=0 .
\tag{49.2}
\]
无散场的李括号仍无散。对 (49.1) 与 (49.2) 配对，\(\langle B_\sigma(v),V_t(v)\rangle_3\) 在 \(v\) 上恒定。因为 \(-\int B_\sigma^r(t)\phi_t\,d\bar x=I_K^w(t)\)，可得
\[
\boxed{I_K^w(t)=\langle b(\sigma),V_t(\sigma)\rangle_3 .}
\tag{49.3}
\]
这个等号保留原全空间的有符号读数。它只用三维全空间分部积分，\(\phi_t e_r\) 的终端取 \(L^2_3\) 意义，轴上无须给径向单位向量赋值。

## 2. 纯旋向势及轴端

先对光滑、紧支撑且离轴的 \(\phi_t\) 设
\[
A_t(t)=-\partial_z(-\Delta_3)^{-1}(\phi_t e_\theta),\qquad
\partial_\tau A_t=\Delta_3 A_t+(b\cdot\nabla)A_t+(\nabla b)^{\mathsf T}A_t .
\tag{49.4}
\]
纯旋向类在 (49.4) 下不变，转置梯度项为 \(U_b A_t\)。由 \(\operatorname{curl}(\phi_t e_r)=\partial_z\phi_t\,e_\theta\) 和 \(\operatorname{curl}(-\Delta_3)^{-1}\operatorname{curl}=\mathbb P\) 得 \(\operatorname{curl} A_t(t)=-\mathbb P(\phi_t e_r)\)。取 (49.4) 的旋度，按同一叉积恒等式得到 (49.2)，所以 \(V_t=\operatorname{curl} A_t\)。

令 \(p_t=r A_t^\theta\)。原物理速度及标量势满足
\[
V_t^r=-r^{-1}\partial_z p_t,\quad
V_t^z=r^{-1}\partial_r p_t,\qquad
\partial_\tau p_t=b\cdot\nabla p_t+L_{-1}p_t,\quad
L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}.
\tag{49.5}
\]
这里 \(b^r A_t^\theta\) 在 \(b\cdot\nabla p_t\) 中恰好吸收 \(rU_b A_t^\theta\)。光滑纯旋向势给 \(p_t=O(r^2)\) 与零轴迹。这是 [NS-147，式 (147.6)](../radial-stretch/NS-147-signed-adjoint-axis-conjugation-20261129.md) 的截面共轭在本单一终端读数上的势形式。对 \(v<t\)，三维 curl 分部积分给
\[
\langle b(v),V_t(v)\rangle_3
=\langle (\partial_z b^r-\partial_r b^z)e_\theta,A_t(v)\rangle_3
=\int(\partial_z b^r-\partial_r b^z)p_t(v)\,dr\,dz .
\tag{49.6}
\]
若三维积分先加半径 \(R\) 的光滑截断，远端误差由 \(C R^{-1}\|b(v)\|_2\|A_t(v)\|_2\) 控制。以截面变量分部积分时轴项含 \(p_t|_{r=0}=0\)。式 (49.6) 也由 (49.4) 的 \(H^1_3\) 势及物理 \(L^2_3\) 速度的全空间弱旋度配对直接成立。

上述计算可传到任意 \(0\le\phi_t\le H_k(t)\) 的原接收权。固定正规 \(t\)，\(F(t)\in L^2_3\cap L^\infty\)，故 \(\phi_t\in L^{6/5}_3\cap L^2_3\)。取空间截断离开轴与无穷远、对 \(w(t)\) 作保持 \([0,1]\) 的轴对称平滑、对正部作从下平滑逼近，得到光滑 \(\phi_{t,n}\) 且 \(0\le\phi_{t,n}\le H_k(t)\)，在这两个范数均收敛。势的终端由一阶 Riesz 势的 Hardy–Littlewood–Sobolev 界及 Riesz 变换在 \(L^2_3\) 有界得到 \(H^1_3\) 收敛。线性抛物能量在每个正规紧时间段上传递这一收敛，包含势的连续 \(H^1_3\) 时间迹以及速度的连续 \(L^2_3\) 时间迹。此处可用正规系数界证明合法性，下一节的预算不使用这些系数界作为一致先验。

## 3. 终端势与全回溯物理预算

写 \(D_c(t)=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz\)，\(P_c(a,T)=\int_a^T D_c(t)\,dt\)，以及
\[
\Lambda_t=\min\{C_G m(t)^2,\ C D_c(t)\},\qquad
\mu(s,t)=\int_s^t\|U_b(v)\|_2^2\,dv .
\]
常数 \(C_G\) 允许依赖固定环量界 \(G_*\)，另一个常数为绝对常数。对原终端接收者，
\[
\|A_t(t)\|_2\le C\|\phi_t\|_{6/5},\qquad
\|p_t(t)\|_\infty\le \Lambda_t,\qquad
\|\phi_t\|_{6/5}^2\le C\|\phi_t\|_1 D_c(t).
\tag{49.7}
\]
第一式为上节的一阶势界。按 v0.45 正规切片平滑与环量界，\(\phi_t\le C_G m(t)^4(1+m(t)r)^{-4}\)。终端势核绝对值由 \(C|x-y|^{-2}\) 控制。先积 \(z_y\)，余下横截面的卷积为尺度 \(m(t)\) 下的 \(|x_\perp-y_\perp|^{-1}\) 与 \((1+|y_\perp|)^{-4}\) 的卷积。在单位尺度上分 \(|y_\perp|\le|x_\perp|/2\)、\(|x_\perp-y_\perp|\le|x_\perp|/2\) 和两者的余区，得到上界 \(C(1+|x_\perp|)^{-1}\)。乘回 \(r\) 与缩放因子即得 \(C_G m(t)^2\)。

另一个上界使用终端核的角积分。固定 \(x=(r,0,z)\)、\(y=(\rho\cos\alpha,\rho\sin\alpha,\zeta)\)，在 \(A_t^\theta(t,x)\) 的核出现 \((z-\zeta)\cos\alpha/|x-y|^3\)。若 \(r\le 2\rho\)，乘 \(r\) 后绝对值由 \(2\rho/|x-y|^2\) 控制。若 \(r>2\rho\)，成对积分 \(\alpha,\alpha+\pi\)。令 \(Q=r^2+\rho^2+(z-\zeta)^2\)，两平方距离 \(Q\mp2r\rho\cos\alpha\) 都与 \(Q\) 可比，幂函数均值定理使相减后的配对核绝对值乘 \(r\) 至多 \(C r^2\rho |z-\zeta| Q^{-5/2}\le C\rho/Q\)。由 \(\phi_t\) 轴对称，
\[
|p_t(t,x)|\le C\int\frac{\rho\,\phi_t(y)}{|x-y|^2}\,d\bar y.
\]
这与 NS-147 §4 的直接角核估计一致，接收密度在此为原全空间 \(\phi_t\)。设 \(g=\sqrt r\,F(t)\)。有 \(\|\nabla g\|_2^2\le C D_c(t)\) 和 \(\|g/r\|_2^2\le 2D_c(t)\)，由物理测度直接计算。截去 \(r<\epsilon\) 时，新增梯度平方至多 \(C\int_{r<2\epsilon}|F|^2\,dr\,dz\)，故可以传到整轴的 \(H^1_3\) 梯度。用三维平移 Hardy 不等式及 \(\rho\,\phi_t(y)\le |g(y)|^2\) 得 \(C D_c(t)\) 势上界。最后 \(\|\phi_t\|_{3/2}\le\|g\|_6\|g/r\|_2\le C D_c(t)\)，与 \(L^1_3\) 插值得 (49.7)。

(49.5) 的标量最大值原理给 \(\|p_t(v)\|_\infty\le \Lambda_t\) 对 \(v\le t\) 成立。对上节的光滑近似，固定正规段上 \(A_t\) 有界，\(p_t\) 至多线性增长且在轴上为零。可在有界离轴区域比较，加入 \(\epsilon e^{c\tau}(1+r^2+z^2)\) 后把外边界推至无穷远，轴边界推至零，再令 \(\epsilon\downarrow0\)。因为 \(L_{-1}(1+r^2+z^2)=2\) 且 \(b\) 有界，该屏障在 \(c\) 足够大时为上解。两侧比较传回任意原接收权。

物理能量给下一关键步。纯旋向 \(A_t\) 无散，因此 \(\|\nabla A_t\|_2=\|\operatorname{curl} A_t\|_2=\|V_t\|_2\)。向量角导数给 \(\|A_t/r\|_2\le\|\nabla A_t\|_2\)。对 (49.4) 测试 \(A_t\)，由 \(\operatorname{div} b=0\) 得
\[
\frac12\frac{d}{d\tau}\|A_t\|_2^2+\|V_t\|_2^2
=\int U_b |A_t|^2\,d\bar x
\le \Lambda_t\|U_b\|_2\|A_t/r\|_2
\le \tfrac12\|V_t\|_2^2+\tfrac12 \Lambda_t^2\|U_b\|_2^2 .
\]
因而对任意 \(a\le s\le t\) 有
\[
\boxed{\;
\|A_t(s)\|_2^2+\int_s^t\|V_t(v)\|_2^2\,dv
\le \|A_t(t)\|_2^2+\Lambda_t^2\mu(s,t).
\;}
\tag{49.8}
\]
\(\mu(s,t)\le\int_s^t\|\nabla u\|_2^2\,dv\)，因为 \(u\) 的三维角导数中有 \(u^r/r\)。用于吸收的范数是全三维实际伴随速度，式 (49.8) 的常数无需 \(\int\|\nabla b\|_\infty\) 的先验。

## 4. 移动截点读数与剩余累计量

从 (49.2) 的物理速度能量得到
\[
\frac12\frac{d}{d\tau}\|V_t\|_2^2+\|\nabla V_t\|_2^2
=-\int V_t\cdot (V_t\cdot\nabla)b\,d\bar x,\qquad
\frac{d}{d\tau}\|V_t\|_2^2\le C\|b\|_\infty^2\|V_t\|_2^2 .
\tag{49.9}
\]
第二式在非线性配对项上把导数移给 \(V_t\)，再用 Young 不等式。若 \(m(t)\ge2M\)，有 \(t-\sigma\ge c_0/M^2\)，在 \([\sigma,\sigma+c_0/M^2]\) 上 \(\|b(v)\|_\infty\le 3M/2\)。事实上在 \(\sigma\) 重启原 NS mild 公式，用 \(\|u(\sigma)\|_\infty\le M\) 和形如 \(C\sqrt{\delta}\|u\|_\infty^2\) 的 Duhamel 界，取 \(c_0\) 足够小。由连续性，达到 \(2M\) 之前必须经过这一段。见 [KNSS，第 4 节的有界 mild 构造](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。

在这一段内 (49.9) 给 \(\|V_t(\sigma)\|_2^2\le C\|V_t(v)\|_2^2\)。取平均并用 (49.8)，得到
\[
\|V_t(\sigma)\|_2\le C M\big(\|\phi_t\|_{6/5}+\Lambda_t\mu(\sigma,t)^{1/2}\big).
\tag{49.10}
\]
这是速度读数本身的上界。对原功可直接用 (49.6) 及 (49.8)。以 v0.48 的 \(D_\sigma=\int_{\sigma-1/(2M^2)}^\sigma\|\nabla u(v)\|_2^2\,dv\) 记真实过去缓冲。v0.48 §2 的一阶能量式 \(d_v\|\nabla u\|_2^2\le C M^2\|\nabla u\|_2^2\) 在该缓冲成立，平均得到 \(\|\omega^\theta(\sigma)\|_2\le C M D_\sigma^{1/2}\)。于是对每个活跃截点，
\[
|I_K^w(t)|\le C M D_\sigma^{1/2}
       \big(\|\phi_t\|_{6/5}+\Lambda_t\mu(\sigma,t)^{1/2}\big).
\tag{49.11}
\]
此界用截点之前的真实涡量耗散和之后的真实伴随势预算，两段均在同一原父解上。和 v0.48 (3.2) 的 Hodge 界可以逐时择小。

合并 (49.7)、(49.11) 与 v0.48 (1.2)，记 \(\mathcal A_{K,T}=\mathcal A_K\cap[a,T]\)，可得累计充分界
\[
\begin{split}
|W_K^w(a,T)|&\le C_0+C P_c(a,T)^{1/2} B_1(T)^{1/2}+C B_2(T),\\
B_1(T)&=\int_{\mathcal A_{K,T}} M^2D_{\sigma(t)}\,\|\phi_t\|_1\,dt,\qquad
B_2(T)=\int_{\mathcal A_{K,T}} \Lambda_t M\sqrt{D_{\sigma(t)}\mu(\sigma(t),t)}\,dt .
\end{split}
\tag{49.12}
\]
\(\int_a^T \|\phi_t\|_1 dt\le\int_a^T\|F(t)\|_2^2dt\le\int_a^T\|\nabla u(t)\|_2^2dt\) 是原物理预算。\(B_1\) 中同一个实际过去耗散元 \(d\mu_u(v)=\|\nabla u(v)\|_2^2dv\) 按下式被读取
\[
B_1(T)=\int_0^T\left(\int_{\mathcal A_{K,T}}
\mathbf 1_{\{\sigma(t)-1/(2M^2)\le v\le\sigma(t)\}}
       M^2\|\phi_t\|_1\,dt\right)d\mu_u(v).
\tag{49.13}
\]
式 (49.12) 目前没有给出使其达到 \(P_c/12+C_J\) 所需的同父累计小性。

原有符号配对还满足一个精确的时间替换式。实际 \(b\) 在 (49.1) 左侧的源为 \(\mathbb P(r F^2 e_r)\)，因为加上的 \((\nabla b)^{\mathsf T}b\) 是梯度，旋流的向心项移到右侧给 \(rF^2 e_r\)。对固定终端 \(t\)，
\[
\langle b(s),V_t(s)\rangle_3
=\langle b(t),V_t(t)\rangle_3
 -\int_s^t\langle rF(v)^2e_r,V_t(v)\rangle_3\,dv .
\tag{49.14}
\]
可在原移动 \(\sigma(t)\) 上用这个带符号等式检验是否抵消 (49.12) 的重复收费。

## 5. 实际阈值终端的速度能量可增长

(49.9) 的有符号拉伸项在真实正规 NS 与 \(w=1\) 的原阈值终端上可超过扩散。固定 \(k>0\)。选非零光滑非负 \(\phi_L(r,z)=g_0(r)h(Lz)\)，其中 \(g_0\) 紧支撑于离轴环带，\(h\) 紧支撑。令 \(V_L=-\mathbb P(\phi_L e_r)\)。在傅里叶变量 \((\xi_\perp,L\zeta)\) 上，Leray 矩阵随 \(L\to\infty\) 对 \(\zeta\ne 0\) 逐点趋于水平投影。变换轴向变量后支配收敛给 \(\|V_L\|_2/\|\phi_L\|_2\to1\) 和 \(\|(V_L)_z\|_2/\|V_L\|_2\to0\)。固定 \(L\) 使 \(\|(V_L)_\perp\|_2^2-2\|(V_L)_z\|_2^2>\|V_L\|_2^2/2\)。

构造紧支撑子午初值 \(b_0\)。设 \(\psi=\lambda z\chi((r^2+z^2)/R^2)\)，其中 \(\chi=1\) 于 \([0,1]\)，支撑于 \([0,4)\)，取 \(b_0^r=-r\psi_z\)、\(b_0^z=2\psi+r\psi_r\)。这个场光滑无散，在 \(B_R\) 上为 \(\lambda(-x_1,-x_2,2x_3)\)，且 \(\|\nabla b_0\|_\infty\le C\lambda\) 独立于 \(R\)。先取 \(R\) 足够大，使 \(B_R^c\) 的 \(V_L\) 平方质量任意小，再取 \(\lambda>0\) 足够大，便有
\[
-\int V_L\cdot(V_L\cdot\nabla)b_0\,d\bar x>\|\nabla V_L\|_2^2 .
\tag{49.15}
\]
取光滑离轴紧支撑的 \(0\le \chi_0\le1\)，在 \(\phi_L\) 的支撑上为一，令 \(F_0=\chi_0\sqrt{k^2+\phi_L}\)。实际初值 \(u_0=b_0+r F_0 e_\theta\) 光滑、紧支撑、无散且有界环量，并满足 \((F_0^2-k^2)_+=\phi_L\)。

局部强解的唯一性保持轴对称。取接收时刻 \(t>0\) 足够小，\(b(t)\to b_0\) 的一阶导数在 \(L^\infty\) 收敛，\(H_k(t)e_r\to\phi_L e_r\) 在 \(H^1_3\) 收敛。后者由旋流分量在轴上消失及 \(\nabla u(t)\to\nabla u_0\) 的一致收敛先得 \(F(t)\to F_0\) 一致，使 \(H_k(t)\) 支撑在固定离轴紧集；再用该紧集上 \(F(t)\) 的 \(C^1\) 收敛和正部映射的 \(H^1\) 连续性。于是 (49.15) 的严格符号在 \(V_t(t)=-\mathbb P(H_k(t)e_r)\) 保持。由于线性解的 \(H^1_3\) 时间迹连续，(49.9) 给回溯起点 \(\tau=0\) 右侧的严格正能量导数。这个见证排除一般的全速度伴随能量单调性。原 \(W_K^1\) 的累计符号、固定倍增差测试和同父首次奇异结论仍待各自检验。

## 6. 实质进展与接续

- v0.48 的涡量切片已在原接收密度上精确降为真实速度配对，轴与远端的合法性已核对。取得 (49.8) 的物理回溯预算和 (49.11) 的实际截点功界。它们沿用已知余切与径向共轭结构，新增范围为本移动出生截点的物理速度查询。
- 对真实阈值接收者构造 (49.15) 的严格增长，关闭以伴随速度 \(L^2_3\) 单调性读取截点的通用办法。已有 (49.8) 的区间平方积分控制。
- 固定 \(w=1,K(t)=2^{-J}m(t)\)，下一有限项用 (49.13) 审计同一过去耗散元的累计读取次数，保留 (49.14) 的符号检验。以 \(W_{\mathrm{远}}^{(J)}\le P_c/12+C_J\) 为验收式，继续沿用原 \(H_k,P_c\) 与实际出生区间。固定 \(J\) 时，去掉短物理滞后下端后的出生集合随 \(t\) 递增，故其上端在活跃接收时刻非减，可能存在平台。累计权重仍须随实际历史估计。Ξ 的首达共同载体及 AH/Gate P 跨记录桥接义务仍开放。
- 证据为正规前缀上的手工解析及恒等式、尺度和严格符号复算。待独立数学复核。在线 BRK 研究状态、契约、前沿未能刷新，本次 NS-01 推导绑定所列仓库基准。
