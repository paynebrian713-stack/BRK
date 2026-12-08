# 原窗中距反差的继承与旋流耗散读权

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 9eea2d23140f560981253a0f9cb7e1a0827c5cd2。直接承接 [#338 中距反差的继承与生成](../xi-swirl-birth-reflection-production-20261208/README.md) 与 [#335 原带符号中距项](../xi-early-buffer-reflection-transfer-20261208/README.md)。

在 #308 的同父原超额窗内，前切片反差可以回读到不重复计时的前置时段。固定移动柱里的齐次旧反差有定量衰减，持续输入须读取柱界或生成项。同域旋流耗散还可降低 #338 的子午耗散读权，给出原高读权区域的更细判据。

## 1. 同一原层及其前置时段

沿用三维全空间、黏性一、无外力、有限能量、环量有界的同一严格轴对称强父解。保留 #335／#338 的原接收终端、到达掩码、带符号中距出生功、\(\mathscr A_K\)（\(L_j(W;\tau_0)\le K\)）及 #328 跨出生水平共同总位移。以下 \(W=[b_0,T]\) 为该原窗，\(M_j\) 为原出生峰值档，\(R=R_j=M_j^{-1}\)，\(d\mu=r\,dr\,dz\)。采用 #338 的 \(J_{jp},v_{jp},\widehat J_{jp},c_{jpn},\mathcal S_{jpn},\omega_{jpn}\) 与同一个最近中心分派。记 \(a=v_{jp}\) 为其前切片时刻。原功始终读 #335 的真实出生反差。[原接收时权](../xi-pair-width-receiver-gate-20261208/README.md) · [超额窗的原量词](../xi-fresh-signed-work-windows-20261208/README.md)

取固定 \(0<\delta<\min(1,c_0)\)，\(c_0\) 为 v0.50 (50.1) 的倍增间隙常数。对 \(a-\delta R^2\ge b_0\) 的格定义
\[
 V_{jp}=[a-\delta R^2,a],\qquad
 \beta_{jpn}(v)=\omega_{jpn}(a)\frac{v-(a-\delta R^2)}{\delta R^2}
 \quad (v\in V_{jp}).
\]
把 #338 的实际局部平均速度轨迹从 \(a\) 向左解到 \(V_{jp}\)，仍以 \(c_{jpn}(a)=n\eta R\) 为数据。原峰值的单调性保证 \(V_{jp}\cup\widehat J_{jp}\) 中 \(\|b\|_\infty\le CM_j\)，\(\|F\|_\infty+\|\nabla u\|_\infty+\|b^r/r\|_\infty\le CM_j^2\)。旧格点间距在该长度上仍与 \(\eta R\) 可比。对 \(a-\delta R^2<b_0\) 的格保留其原前切片量，记合计为 \(\mathcal H_{\partial W}\)。[v0.45 正规档的旋流上界](../xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md)

固定 \(j\)，各 \(V_{jp}\) 的内点重叠至多二，因相邻前切片相距 \(R^2\)，只有 \(p=0,1\) 共享一个。跨档时，\(t_j-t_{j-1}\ge4c_0R_j^2\) 保证向左延伸至多进入前一档。故除格点时间外，物理时刻只遇有限个前置时段与相邻两档，且所读 \(M_j\) 相差至多因子二。前置时段会越过 \(W\) 左端的格，只出现在窗起始档和紧随的一档。上述延伸全在同一个 \(W\) 和父解上。[v0.50 实际峰值间隙](../xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)

**按 #308 重新选超额窗时可支付左端项。** 固定左端 \(b_0\in\mathcal I_{j_0}\)。在假设的首次奇异父解上，\(b_*=t_{j_0+2}<T_*\) 是一个固定正规截点。由 #308 (2)，出生于 \(s<b_*\) 的所有原剩余整对的绝对功，在任意 \(T<T_*\) 上有统一有限上界。原预算失败时，对这个固定 \(b_0\)，\(\mathcal R_0(b_0,T)-P_c(W)/256\) 仍无统一上界。因此可以先固定 \(b_*\)，再选足够晚的右端 \(T\)，删去这两档出生后仍有净功至少 \(P_c(W)/256+1\) 的原整对。保留同一 \(W\)、原全档前缀和整个 \(P_c(W)\)。对这批整对再做滞后及其余原分账时，\(\mathcal H_{\partial W}=0\)。归纳选不交窗用同一做法，因为每一步处理的是固定的正规 \(b_*\)。对一个已经选定的窗，仍可直接使用下面保留左端项的估计。[#308 固定旧出生的绝对支付](../xi-fresh-signed-work-windows-20261208/README.md)

## 2. 前切片反差的实际旋流费用

对固定中心轨迹，沿用 #338 的 \(A,D\)（真实 \(F=u^\theta/r\) 的偶、奇部），反射缺陷 \(e\)、临界加权平方 \(E[f]\) 与真实生成量 \(\mathcal F_{jpn}\)。令 \(X_c(v)=(0,0,c_{jpn}(v))\)，设 \(y=z-c_{jpn}(v)\)，定义同一尺度的旋流耗散读数
\[
 \mathfrak a(v)=\int e^{-(r+|y|)/(4R)}\,|u^\theta/r|^2\,d\mu,\qquad
 \mathfrak z(v)=\int e^{-(r+|y|)/(4R)}\,|\partial_z u^\theta|^2\,d\mu .
\]
它们是同一个父流角向物理耗散的两部分，中心和尺度与 \(\mathcal F_{jpn}\) 相同。下文两量均随 \(j,p,n\)。

可以把原瞬时反差解读为两种真实耗散的几何平均。由 \(D(r,y)=\frac12\int_{-y}^{y}\partial_z F(v,r,c_{jpn}(v)+x)\,dx\)（\(y>0\)），
\[
 \int_{\mathbb R} e^{-|y|/R} D^2\,dy
 \le C R^2\int_{\mathbb R}e^{-|y|/(2R)}
                |\partial_z F(v,r,c_{jpn}(v)+y)|^2\,dy .
\]
证明将 \(|D(y)|^2\le(y/2)\int_{-y}^{y}|\partial_z F|^2\) 积分，交换顺序后用 \((1+|y|/R)e^{-|y|/R}\le C e^{-|y|/(2R)}\)。对 \(E[D]=\int w_R r^2D^2\,dr\,dy\)，按 \(r\) 与 \(r^3\) 作 Cauchy–Schwarz。\(r\) 权的一支由反射平均估为 \(C\mathfrak a\)，\(r^3\) 权的一支由上式估为 \(C R^2\mathfrak z\)，因为 \(\partial_z u^\theta=r\partial_z F\)。于是
\[
 E_{jpn}[D](v)\le C R\sqrt{\mathfrak a(v)\mathfrak z(v)} .
 \tag{1}
\]
式 (1) 在实际轴向旋流耗散很小时比使用整个旋流幅度更强，且无需用 \(1/r\) 去估计物理轴向导数。

对真实 \(D\) 本身用 #338 (6) 的同一平方测试。从任意 \(u\in V_{jp}\) 推到 \(a\) 后在 \(u\) 上取平均，因 \(M_j^2(a-u)\le\delta\)，得到
\[
 \omega_{jpn}(a) E_{jpn}[D](a)
 \le C_\delta\,\omega_{jpn}(a)M_j
                  \int_{V_{jp}}\sqrt{\mathfrak a(v)\mathfrak z(v)}\,dv
       + C \int_{V_{jp}}\beta_{jpn}(v)\mathcal F_{jpn}(v)\,dv .
 \tag{2}
\]
生成项先由 \(\int_u^a\mathcal F\) 上界，交换 \(u,v\) 给出线性时间权 \(\beta_{jpn}\)。因此连续读取前切片时，只需合计窗左端反差、前置时段实际旋流耗散及其生成量。记 (2) 右边第一类费用（常数外）合计为
\[
 \mathcal Z_W=\sum_{j,p,n:\ V_{jp}\ {\rm 存在}}\omega_{jpn}(a)M_j
               \int_{V_{jp}}\sqrt{\mathfrak a(v)\mathfrak z(v)}\,dv .
 \tag{3}
\]
其底层时间与中心按 §1 的重叠数累加。若再用 \(\sqrt{\mathfrak a\mathfrak z}\le(\mathfrak a+\mathfrak z)/2\)，得到至多固定重叠倍数和 \(M_j\) 倍的物理旋流耗散。式 (3) 保留了角向与轴向两项的共同要求。

## 3. 沿同一移动柱继承的衰减

对同一连续中心轨迹，用 \(r^2D\) 写实际奇部环量。由 \(L_{-1}(r^2 D)=r^2 L_5D\)，
\[
 (\partial_v-L_{-1}+\bar B\cdot\nabla)(r^2D)=-e\cdot\nabla(r^2A).
 \tag{4}
\]
其 \(y=0\) 与 \(r=0\) 迹为零，且 \( |r^2D|\le G_* \)。在一个固定出生尺度 \(R=M_j^{-1}\) 上，以 \(0<y<BR\)（\(B\) 为固定正宽度）取半柱。外边界 \(y=BR\) 读取实际 \(r^2D\)。对这条真实反射方程用同一杀死比较，其原值等于三项之和，即一直留在半柱的初始齐次部分、退出 \(y=BR\) 所读的边界输入和柱内的实际源项。对于有界正规系数，可先截轴及远径并用反时间扩散公式，继而取极限。截轴误差由真实环量的 \(O(r^2)\) 轴迹和次概率性控制。

若沿该轨迹连续 \(N\) 段均有长度 \(R^2\) 且速度界 (1) 成立，只对一直留在半柱的齐次部分有
\[
 |(r^2D)_{\rm stay}(v,r,y)|
    \le C G_*\,\min(1,M_j^2r^2)(1-p_B)^{N-1},\qquad p_B>0 .
 \tag{5}
\]
证明在每段从末端读回。轴向起点至多 \(BR\)，反向轴向漂移的总位移至多 \(CR\)。只要标准布朗增量的 \(\sqrt{2}\) 倍在该段末小于 \(-(B+C+1)R\)，这条路径就在段内被杀死。此事件概率 \(p_B\) 只依赖固定宽度与原速度常数。迭代给全柱上确界的 \((1-p_B)^{N-1}\) 衰减，再对最靠近读出的一段用 v0.57 同一径向比较，\(|\bar B^r/r|\le CM_j^2\) 给存活因子 \(C\min(1,M_j^2r^2)\)。这也使 \(|D_{\rm stay}|/M_j^2\) 在靠轴处同样有统一衰减。

式 (5) 检验的是同一连续柱和同一尺度的齐次继承。柱界实际输入及 \(-e\cdot\nabla(r^2 A)\) 各有独立项。原 #338 在时间格之间重新选中心时，式 (2) 继续适用，跨格的齐次迭代需沿同一中心对接。[v0.57 径向存活](../xi-v057-comparable-radial-shell-survival-20261202.md) · [原轴杀死比较](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)

## 4. 哪些原高读权可以由实际旋流压低

沿 #338 取球平均 \(\dot c\,e_z=b_{\mathbb B_R(X_c)}\) 与固定小指数 \(q_{jpn}(v,X)=\exp(-c_1|X-X_c|/R)\)。取 #338 允许的 \(0<c_1\le1/64\)，本稿的原高读权区均按这个权计算。记 \(\mathfrak b(v)=\int q_{jpn}(v,X)|\nabla b|^2\,d\mu\)。生成量满足
\[
 \boxed{\quad
 \mathcal F_{jpn}(v)\le C M_j\,\psi_{jpn}(v)\,\mathfrak b(v),\qquad
 \psi_{jpn}(v)=\min\{1,(\mathfrak a(v)/M_j)^{2/3}\}.
 \quad}
 \tag{6}
\]
该系数同时适用于 #338 的原时间段和 (2) 的前置时段。

证明用反射对称的 \(r w_R A^2\) 权作 Jensen，将其中 \(|e|^2\) 的积分换为 \(|b-b_{\mathbb B_R(X_c)}|^2\) 的上界。设 \(d_X=|X-X_c|\)，对 \(e^{-d_X/(8R)}(b-b_{\mathbb B_R})\) 作三维 Sobolev，有
\[
 \left\|e^{-d_X/(8R)}(b-b_{\mathbb B_R})\right\|_{6}^{2}
 \le C\mathfrak b .
\]
梯度打在权上的项至多 \(C R^{-2}\int e^{-d_X/(4R)}|b-b_{\mathbb B_R}|^2\)，由 #338 (8) 的同一球均值 Poincaré 消去。具体地在 \(2^mR\) 球上的损失为 \(2^{5m} R^2\)，乘壳权 \(e^{-2^{m-1}/4}\) 后求和被 \(q_{jpn}\) 支配。余下的因子 \(f=r w_R e^{d_X/(4R)}A^2\) 满足
\[
 \|f\|_1\le C R\mathfrak a,\qquad \|f\|_\infty\le C R M_j^4 .
\]
第一式用 \(r w_R e^{d_X/(4R)}\le CR e^{-(r+|y|)/(4R)}\) 和实际反射平均。由 \(\|f\|_{3/2}\le\|f\|_1^{2/3}\|f\|_\infty^{1/3}\)，得 \(C M_j(\mathfrak a/M_j)^{2/3}\) 的读权。与 #338 的峰值上界取小即得 (6)。

令 \(\mathcal M_{\theta,0}\) 为 #338 的原读权 \(\mathcal M_W^{\rm birth}\) 中各中心权乘以同一 \(\psi_{jpn}\) 后的和。令 \(\mathcal M_{\theta,-}\) 为 \(\sum_{j,p,n}\mathbf1_{V_{jp}}\beta_{jpn}M_j\psi_{jpn}q_{jpn}\)。这两个权先按同一物理 \((v,X)\) 求和，分别用于 #338 的生成项和 (2) 的前置生成项。原高读权区 \(\{\mathcal M_W^{\rm birth}>K_b\}\) 中仍可入账 \(\mathcal M_{\theta,0}\)，其点态至多 \(\mathcal M_W^{\rm birth}\)。对 \(\mathfrak a/M_j\le\sigma\le1\) 的中心，这一批合计读权至多同批原读权的 \(\sigma^{2/3}\)。若 \(\mathfrak a\le L^{3/2} M_j^{-1/2}\)，每个符合此条件的中心有 \(M_j\psi_{jpn}\le L\)。由 §1 与 #338 的空间时间重叠，这一批贡献的总读权至多 \(C\eta^{-1}L\)，也覆盖其在原高读权区内的贡献。

该改进也有同尺度的时间积分形式。由正常档速度梯度界和 \(\int q\,d\mu\lesssim R^3\)，\(\mathfrak b\le C M_j\)。对任一所用时间权 \(\alpha\in[0,1]\)，可在真实中心和时段上用 Hölder 得到
\[
 \int \alpha\mathcal F_{jpn}\,dv
 \le C\left(M_j\int \alpha\mathfrak a\,dv\right)^{2/3}
       \left(M_j\int \alpha\mathfrak b\,dv\right)^{1/3}.
 \tag{7}
\]
证明在 (6) 中用 \(\mathfrak b^{2/3}\le C M_j^{2/3}\)，再作时间 Hölder。同域归一化旋流耗散小时，(7) 也能削弱读数集中的生成费用。

## 5. 原超额窗中的合计检验

将 (2)、(3)、(6) 代入 #338 (11)，只估计同一个 \(B_{\mathscr A_K}^{\rm birth,mid}\)。写 \(\mathcal M_\theta=\mathcal M_{\theta,0}+\mathcal M_{\theta,-}\)，有
\[
 \boxed{\quad
 |B_{\mathscr A_K}^{\rm birth,mid}|
 \le C_*\eta K P_c(W)+C_{\delta,K,\eta}\sqrt{P_c(W)}
 \left(\mathcal H_{\partial W}+\mathcal Z_W+
             \int_W\int\mathcal M_\theta|\nabla b|^2\,d\mu\,dv\right)^{1/2}.
 \quad}
 \tag{8}
\]
若该中距功仍提供 \(\theta P_c(W)>0\)，固定 \(\eta\) 使位置误差至多 \(\theta P_c(W)/2\)。对任意 \(K_b\) 可在原 \(\mathcal M_W^{\rm birth}\) 的高读权区检验
\[
 \mathcal H_{\partial W}+\mathcal Z_W
 +\int_W\int \mathcal M_{\theta,-}|\nabla b|^2\,d\mu\,dv
 +\int_W\int_{\{\mathcal M_W^{\rm birth}>K_b\}}
                   \mathcal M_{\theta,0}|\nabla b|^2\,d\mu\,dv
 \ge c_{\delta,K,\eta}\theta^2P_c(W)-K_b\mathscr D_b(W).
 \tag{9}
\]
也可以直接裁剪 \(\mathcal M_\theta\) 的合计读权。式 (9) 把原高读权区内实际被读取的耗散与独立的窗左端项、前置旋流耗散、前置生成量放进同一个原正功检验。若与 #333 的下一段漂移费用同时使用，物理耗散可按同一 \((v,X)\) 合计权重。#335 的原近远份额和实际交叉功按原位置计量。

窗内重复前切片读数可改用 (2) 的真实前置费用，沿一条移动柱的齐次留存满足 (5)。按 #308 重新抽取超额窗时，窗左端项由固定旧出生预算支付。原高读权的新增费用可由同域的实际旋流耗散按 (6) 压低。若尺度 \(R_j\) 的归一化角向、轴向及子午耗散均取常数量级，则相应物理费用为 \(O(R_j)\)，而 (3)、(6) 的归一化费用仍可保持常数。该尺度检验界定了本轮的实质进展。下一项是限制实际选中区域内这三项的共同集中，或证明同父柱界输入的可和界。整份互补余额、\(P_c/256+C\) 和首次奇异同族 Hall 仍开放。

连续推导为手工解析，待独立复核。[2,745 组有限有理复算](check.py) 核对前置时间权、峰值档重叠、旧出生支付、齐次继承、旋流配对及生成读权。BRK 实时根仍限归一化周期瞬时场。
