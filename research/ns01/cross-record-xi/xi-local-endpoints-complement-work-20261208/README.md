# 高负载格之外的原门净功

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 1d352d6b6e0a1a6448a5ec4f04206c38e2a18e15。承接 [#323 整窗分账](../../ns01-signed-budget-retrospective-20261208.md)、[#321 同格净功](../xi-gated-local-cell-signed-work-20261208/README.md)、[#320 实际占据尾](../xi-signed-occupation-shell-load-20261208/README.md)。

对原不可比组，可在真实扩散、径向位置和出生峰值尺度可比时，消除出生外壳过宽及接收区间宽度不合的限制。改按原端点定位后，远处配对在原窗内有一份明确可小的绝对功。原低负载格的早段误差在接收时间读数有界时也可付一个任意小的固定份额。

## 1. 原分账和实际输运尺度

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解及原 \(\mathcal R_0\)。固定 #308、#312 的同父晚超额窗 \(W=[b,T]\)，仅读 \(s,t\in W\) 的 \(d=t-s<\tau_0(W)\)。原 \(\eta_t(s),B,\rho<h_\delta(t)\)、#291 高权和 #295 的共用实际到达域 \(E\) 均在原积分中。使用物理测度 \(d\mu=r\,dr\,dz\)，\(F=u^\theta/r\)、\(H_q=(F^2-q^2)_+\)、\(G_q=\partial_z H_q\) 及 \(\chi_j(r)=\min(1,M_j^2r^2)\)。记
\[
 D(s,t)=\int_s^t\|\nabla u(v)\|_{2,\mu}^2\,dv,\qquad s\in\mathcal I_j.
\]
固定 \(\Lambda\ge1\)，考虑原不可比组中满足
\[
 r+d^{1/4}\sqrt{D(s,t)}\le\Lambda\sqrt d,\qquad
 M_j\sqrt d\le\Lambda
 \tag{1}
\]
的组。原倍增间隙另给 \(M_j\sqrt d\ge\sqrt{c_b}\)。此处仍允许完整出生水平的外壳很大，也允许任意接收宽度。取二进长度 \(L=2^\kappa\) 使 \(r+\sqrt d+d^{1/4}\sqrt{D(s,t)}\le L<2(r+\sqrt d+d^{1/4}\sqrt{D(s,t)})\)，故 \(d\asymp L^2,\ d\le L^2,\ M_jL\asymp1\)。可比常数只取决于固定 \(\Lambda\) 与原常数。

对原出生区间 \(I=(z_L^I,z_R^I)\)，其带符号端点测度为 \(\delta_{x_R^I}-\delta_{x_L^I}\)。

- \(|I|\le L\) 时用完整端点差，中心取中点，出生系数取 \(\alpha=\min(1,M_j|I|)\)。
- \(|I|>L\) 时将右端与左端各自作为一个带原符号的项。每项以自身轴坐标为中心，出生系数为 \(\alpha=1\)。

对原接收区间 \(J\)，\(|J|\le L\) 时保留 \((K_{y_L}-K_{y_R})\mathbf1_E\)，中心 \(\zeta_0=c_J\)，系数 \(\beta_L=|J|/L\)。\(|J|>L\) 时分别读取 \(K_{y_L}\mathbf1_E\) 与 \(-K_{y_R}\mathbf1_E\)，各以其端点 \(\zeta_0\) 为中心，系数 \(\beta_L=1\)。所有这些项仍使用**该原 \((I,J)\) 的同一个 \(E\)**、原时空掩码与同一个系数 \(a_{I,J}\)。线性性给出原四端净功的精确重组。也可以只对 #323 的原不可比组执行，整层掩码在重组前冻结。以下端点估计独立推导。[原四端公式](../xi-paired-level-interval-sign-20261206/README.md)

## 2. 一条对所有宽度有效的实际距离界

以每个出生项的中心定轴格 \(z_{\rm src}\in[iL,(i+1)L)\)，\(z_i=(i+1/2)L\)，出生时间格为 \(s\in[pL^2,(p+1)L^2)\)，记 \(C=(\kappa,i,p)\)。记 \(\sigma_t\) 为该带符号出生项的实际传播，用 \(\phi\) 表示一个上述接收项，定义 \(D_{\rm ax}=\rho+|\zeta_0-z_i|\)。有
\[
 \boxed{\qquad
 \left|\int \phi\,d\sigma_t\right|
 \le C\,\chi_j(r)\alpha\,\frac{\rho\beta_L}{L}
             (1+D_{\rm ax}/L)^{-3}.
 \qquad}
 \tag{2}
\]

**实际占据。** #320 (2)–(3) 的证明只需出生端落在给定轴心柱。对短 \(I\) 在半径和轴向半长 \(O(L)\) 的柱内作局部出生梯度，保留 \(\alpha\)。对于单端，出生存活及位移尾直接给 \(\chi_j(r)\) 倍且 \(\alpha=1\)。实际短段径向比较和后段的两段实际／对偶核组合于是对两种出生项均成立。具体得 \(|\sigma_t|\) 的质量至多 \(C\chi_j(r)\alpha\)，密度至多 \(C\chi_j(r)\alpha L^{-3}\)。在以 \(z_i\) 为中心、半径与半长 \(C_0 2^mL\) 的柱外，两者还各有 \(e^{-c2^m}\) 因子。由此
\[
   \int R^2\,d|\sigma_t|(R,Z)\le C\chi_j(r)\alpha L^2.
 \tag{3}
\]
这里只要真实终点的质量、密度和径向矩，无需晚段力的补偿。

**角向核。** 当 \(D_{\rm ax}\le C_1L\) 时，直接对 \(\sigma_t\) 的质量和密度用 #295 的弱 \(L^3\) 和弱 \(L^{3/2}\) 估计。短接收区间先积分相同 \(E\) 下的轴向核导数，给 \(\rho|J|/L^2\) 乘出生系数。单接收端给 \(\rho/L\) 乘同一出生系数。现在设 \(D_{\rm ax}>C_1L\)。取柱内 \(R\le c_0D_{\rm ax}\)、\(|Z-z_i|\le c_0D_{\rm ax}\)，其中 \(c_0>0\) 足够小。对短 \(J\) 中的每个插入点，或该单端，距离到其旋转圆至少为 \(cD_{\rm ax}\)。

令 \(A=R^2+\rho^2+(Z-\zeta)^2\)。在原旋向 Newton 核中配对相反角，配对后的分母为 \(A\pm2R\rho u\)，\(0\le u\le1\)。两者都至少为 \(cD_{\rm ax}^2\)。差的中值公式给 \(C R\rho D_{\rm ax}^{-3}\) 的上界，乘旋向投影外系数 \(R\) 后为 \(C\rho R^2D_{\rm ax}^{-3}\)。轴向导数的同一配对给 \(C\rho R^2|Z-\zeta|D_{\rm ax}^{-5}\le C\rho R^2D_{\rm ax}^{-4}\)。因此用 (3) 积分可对单端取得 \(C\chi_j\alpha\,\rho L^2D_{\rm ax}^{-3}\)，对短 \(J\) 取得 \(C\chi_j\alpha\,\rho|J| L^2D_{\rm ax}^{-4}\)。

柱外质量和密度上界可取 \(m_o,a_o\)，带 \(e^{-cD_{\rm ax}/L}\) 的衰减。对应弱核分层分别给 \(C\rho\,m_o^{2/3}a_o^{1/3}\) 和 \(C\rho|J|m_o^{1/3}a_o^{2/3}\)。例如后者从 \(\int_0^\infty\min(m_o,Ca_o(\rho|J|/x)^{3/2})dx\) 得到。与柱内估计合并即得 (2)。[原旋向正核](../xi-whole-gate-axial-sign-20261206/README.md) · [原两端弱核界](../xi-paired-level-interval-sign-20261206/README.md)

## 3. 宽度任意时仍只读一次局部费用

用 #321 (2) 的必要接收时间并集 \(U_{\kappa p}\)，其中比较常数按 (1) 选取。它仍由实际 \(d,\ s\in\mathcal I_j,\ n\ge j+J_0\) 和全档 \(B_nQ_n(t)\) 得出，且只用于扩大非负上界。令
\[
\begin{split}
 w_{i,L}(\rho,z)&=(1+\rho/L+|z-z_i|/L)^{-3},\\
 A_i(t)&=\mathbf1_B(t)\int_{\rho<h_\delta(t)}w_{i,L}(\rho,z)\rho|G_k|\,d\mu,\qquad
 N_i(t)=\mathbf1_B(t)\int_{\rho<h_\delta(t)}w_{i,L}(\rho,z)\rho H_k\,d\mu,\\
 \Theta_C^{\rm loc}&=L^{-1}\int_{U_{\kappa p}}\min(A_i,N_i/L)\,dt,\qquad
 \Theta_{\kappa p}^{\rm time}=L^{-1}\int_{U_{\kappa p}}\min(A_{\rm in},N_{\rm in}/L)\,dt .
\end{split}
 \tag{4}
\]
只在估计接收测度时使用新权。短 \(J\) 的整个区间与端点权在固定倍数内。同一个 \(\beta_L w_{i,L}(\rho,c_J)\) 可由端点变差计量，也可由 \(L^{-1}\int_J w_{i,L}\,dz\) 支配。长 \(J\) 的每个端点可用区间内部相邻的 \(L/4\) 长度计量，权依然可比，两个内部小段不交。这样两个端点权的和可同时由该区间的加权端点变差与同一个加权质量除以 \(L\) 计量。对每个接收时刻在全部 \(J\) 上做 coarea 与 layer cake，得到 (4) 的较小项。该论证覆盖宽度任意的真实接收层。

令 \(S_C^{\rm loc}\) 为新轴格中出生项的 \(\chi_j(r)\alpha\) 对 \(r\,dr\,dh\,ds\) 的积分，放宽至原时间格、可比峰值档和 \(r\le CL\)。其中短 \(I\) 按中点归属，大于 \(L\) 的区间按各自端点归属。令 \(\mathcal P_C\) 为原时间格内可比档的局部物理区域 \(r<CL,\ |z-z_i|<CL\)，\(P_C\) 是该区域的原临界出生耗散。每一出生项的计数同样可用两种方式控制。

- 短 \(I\) 用局部端点变差，或者用整段内的 \(M_j|I|\)。
- 长 \(I\) 的每个已读端点用自己的变差，或者用内部相邻 \(L/4\) 段的 \(CM_j\) 倍长度。后一估计用 \(M_jL\) 的固定下界。两个端点所用的内部段不交。

所有用于质量的子段都在 \(\mathcal P_C\) 内。固定 \(s,r,h\) 时，不同 \(I\) 对应的子段也不交。故
\[
 S_C^{\rm loc}\le C\min\{P_C,1,L^{-1}\mathscr D_\theta(\mathcal P_C)\},
 \qquad \sum_C P_C\le C_*P_c(W).
 \tag{5}
\]
其中常数支由 \(\chi_j F^2\le C M_j^4\) 和 \(O(L^5)\) 的物理时空体积给出，物理旋流支用 \(M_jF^2\) 和实际 \(\mathscr D_\theta(\mathcal P_C)=\int_{\mathcal P_C}|\nabla(u^\theta e_\theta)|^2\,d\mu\,ds\) 的角向部分。有限重叠来自固定尺度空间柱、出生时间格以及每一出生档仅参与固定有限个可比尺度。原四端系数消去原区间测度里的 \(g_I,g_J,m_a\)，在 (2) 中留下 \(r\rho^2\chi_j\,dr\,d\rho\,dh\,dh'\,ds\,dt/L\) 乘实际出生、接收权。由此在该格选择的原组中，所有重组项的绝对功至多
\[
 C S_C^{\rm loc}\Theta_C^{\rm loc}.
 \tag{6}
\]
同一 \(r,z\) 的轴格权可求和，\(\sum_i w_{i,L}(\rho,z)\le C(1+\rho/L)^{-2}\)。在固定正规前缀上，有效 \(d\) 有正下界，(5)–(6) 保证这里的重新排列绝对可积。净功合计仍用各项原符号。

## 4. 可以支付的空间余项

在同一格，把 \(D_{\rm ax}\ge A_{\kappa p}L\) 的重组项纳入远处功，用 (2) 中 \((1+A_{\kappa p})^{-3}\) 代替距离权，并用无距离权的同一宽度计量控制。其绝对值至多 \(C(1+A_{\kappa p})^{-3} S_C^{\rm loc}\Theta_{\kappa p}^{\rm time}\)。给定 \(\epsilon_{\rm far}>0\)，取
\[
 A_{\kappa p}=\max\{1,(C_{\rm far}\Theta_{\kappa p}^{\rm time}/\epsilon_{\rm far})^{1/3}\}
 \tag{7}
\]
且 \(C_{\rm far}\) 吸收 (5) 的重叠常数。原条件 (1) 的不可比组中，全部远处项的绝对功合计至多 \(\epsilon_{\rm far}P_c(W)\)。近处项继续使用原符号。只用实际接收内区 \(A_{\rm in}\) 的尾量就可给近处项统一的收缩距离。设 \(a_W=\int_W A_{\rm in}\)，按 #310 选 \(\sqrt{\tau_0}=C_{\rm lag}a_W/\epsilon_{\rm lag}\) 支付一次 \(\epsilon_{\rm lag}P_c(W)\) 的原长滞后。超额窗有 \(a_W>0\)。因为 \(L\le C_\Lambda\sqrt{\tau_0}\) 且 \(\Theta_{\kappa p}^{\rm time}\le a_W/L\)，
\[
 A_{\kappa p} L\le L+C(\epsilon_{\rm far}^{-1}a_W)^{1/3}L^{2/3}
      \le C_{\Lambda,\epsilon_{\rm far},\epsilon_{\rm lag}}a_W\longrightarrow0.
 \tag{8}
\]
\(A_{\rm in}\) 的总时间积分受真实物理旋流耗散限制，使用 \(\rho|G_k|\le F^2+|\partial_z u^\theta|^2\)。式 (8) 定位的是短接收区间的中点或长接收区间的相应端点，原权重、另一端和完整到达域继续由原重组公式计量。尺度倍数 \(A_{\kappa p}\) 可以增大，(8) 给出的收缩在物理空间中。[原滞后支付](../xi-pair-width-receiver-gate-20261208/README.md) · [物理轴向变差，Shahmurov §6](https://arxiv.org/html/2610.24142v1)

## 5. 原低负载格的早段功

回到 #323 原可比组。此节的 \(S_C,\Theta_{\kappa p}^{\rm time},dm\) 均按 #321 的原格定义。使用 #315 的共同平移，所有出生端共用同一参照。明确选择一次 \(\delta_j=\gamma M_j^{-2}\)，\(0<\gamma\le\gamma_0\) 且 \(\delta_j\le d/4\)。早段参照的速度取零，后段的共同平移仍由原定义选取。新的统一估计为
\[
 |\mathcal E_C|\le C\sqrt\gamma\int_C S_\xi\,dm
       \le C\sqrt\gamma\,S_C\Theta_{\kappa p}^{\rm time}.
 \tag{9}
\]
这里 \(C\) 对 \(0<\gamma\le\gamma_0\) 一致。沿用 #314 (6)–(7)，在早窗内参照终端有带轴权的空间梯度，对比的 Duhamel 源 \(b\cdot\nabla g_v\) 受 \(C\chi_j U_J B_j/\sqrt d\) 支配，\(B_j\le CM_j\)。令 \(\zeta_j=M_j^2r^2/(1+M_j^2r^2)\)，将早段差除以 \(\zeta_j\)。五维共轭方程的源上界为 \(F_0=C U_JB_j/\sqrt d\)，漂移与零阶项分别为 \(CM_j,CM_j^2\)，初值为零（反向时间从 \(w=s+\delta_j\) 开始）。最大值原理给 \(\|f(h)\|_\infty\le C hF_0\)。对 \(Y=\sup_{0<h\le\delta_j}h^{-1/2}\|\nabla_5 f(h)\|_\infty\) 应用热 Duhamel，漂移项的吸收系数不超过 \(C M_j\sqrt{\delta_j}\)。这是将 \(Y\sqrt v\) 放入 \((h-v)^{-1/2}\) 卷积并除以 \(\sqrt h\) 得到的。零阶项由上确界控制，因而 \(Y\le C F_0\)，常数对 \(\gamma\) 一致。可先光滑逼近公共终端并按 #314 的共轭轴极限取值。

于是每个完整 \(I\) 的早段端点差有
\[
 C\chi_j \frac{U_J B_j}{\sqrt d}
       \min(\delta_j,\sqrt{\delta_j}|I|)
 \le C\chi_j U_J\sqrt\gamma\,\min(1,M_j|I|).
\]
用到 \(M_j\sqrt d\ge\sqrt{c_b}\) 及 \(\min(1,x/\sqrt\gamma)\le\gamma^{-1/2}\min(1,x)\)。乘原四端系数并取和得 (9)。它保留实际终端和平移后的参照，两端的共同位移不进入早窗导数常数。[#314 早窗 Duhamel](../xi-signed-driftless-gap-comparison-20261208/README.md) · [#315 移动参照](../xi-moving-axial-reference-20261208/README.md)

对任意固定 \(K<\infty\)，可先选同一个 \(\gamma\)，使 #323 的低负载格中 \(\Theta_{\kappa p}^{\rm time}\le K\) 部分的实际早段误差合计至多 \(\epsilon_{\rm early}P_c(W)\)。使用这份支付时，在该固定 \(\gamma\) 下重新读取原移动参照和晚段平方和常数，再选 #323 的低负载阈值。晚段常数无需对 \(\gamma\downarrow0\) 一致。

## 6. 回到互补余额

仍用 #323 的原可比格定义低负载标签。将原不可比部分按 (1) 分解。记 \(R_{\rm tr}(W)\) 为违反 (1) 的原不可比净功，\(R_{\rm near,nc}(W)\) 为通过 (1) 后留下的近处重组净功。则在原失效窗上，
\[
 R_{\rm other}(W)\le R_{\rm tr}(W)+R_{\rm near,nc}(W)
 +\sum_{\rm low}\mathcal B_C
 +\sum_{\substack{\rm low\\\Theta_{\kappa p}^{\rm time}>K}}\mathcal E_C
 +(\epsilon_{\rm far}+\epsilon_{\rm early})P_c(W).
 \tag{10}
\]
长滞后的 \(\epsilon_{\rm lag}\) 已在 #323 的外层计算。两份新费用各自从 (10) 内的一块得出。在通过 (1) 的原不可比组中，宽度与整个出生外壳已可任意，仍有 (6) 的局部读数及 (8) 的统一收缩距离。真正剩下的输运失配可来自半径、按物理耗散刻画的路径位移或者归一化滞后过大。近处重组项的符号及低格参照和高接收读数下的早段余项仍须估计。

一个尺度检验取 \(L_q=2^{-q}\) 及每窗 \(a_W\asymp L_q\)，则物理尾可和，(8) 允许 \(\Theta^{\rm time}\asymp1\)，中心附近的 (6) 仍容许常数量级净功。另可使两个短出生峰分离得任意远，各自保持同一局部尺度。旧完整外壳会随着分离变大，端点定位按各自真实的可达距离计量。这些比较分别属于标量尺度与切片几何检验。持续同父净功仍待证明。

实质推进是对原互补项给出一次实际空间支付，并控制有界接收时间读数下的早段误差。整份 \(R_{\rm other}\) 的严格份额仍开放。下一项宜优先检验新近处项的完整参照净功，以及违反 (1) 的组能否承担未付比例。原 \(P_c/256+C\) 和首次奇异同族 Hall 仍开放。

证据为内部解析及 [6,968 组有理复算](check.py)，覆盖四端符号重组、宽度计量、角向核幂次、早缓冲参数及原费用。连续推导待独立复核。实时 BRK 根契约仍限历史恢复快照中的归一化周期瞬时场。
