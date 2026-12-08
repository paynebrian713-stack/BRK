# 真实旋流对中距出生反差的继承与生成

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 5951731dcaf638237ed324102fb1005fadf2a8a9，整合基准 5f28730d56e1cb976419d2b3e57fe0e090424316。承接 [#335 原出生反差](../xi-early-buffer-reflection-transfer-20261208/README.md)、[#328 跨水平共同位移](../xi-reflected-birth-shoulder-20261208/README.md) 与 [#310 原档时权](../xi-pair-width-receiver-gate-20261208/README.md)。

在同一原超额窗内，从实际旋流方程得到中距出生反差的上界。反差可来自前一个出生时间格的实际旋流读数，也可由这个时段的子午速度反射缺陷生成。以局部轴向平均速度移动反射中心后，生成项受同一原窗中带空间读权的物理子午耗散控制。

## 1. 原读取与出生前的移动中心

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，以及 #335 在原超额窗 \(W=[b_0,T]\) 上的原长接收层。\(\mathscr A_K\) 指其出生档时权 \(L_j(W;\tau_0)\le K\) 的完整层，\(1\le K<\infty\)。保持原 \(\eta_t(s),B\)、接收全档前缀、实际 \(E_a\)、原滞后和两端符号。写 \(F=u^\theta/r,\ H_\ell=(F^2-\ell^2)_+,\ G_\ell=\partial_z H_\ell\) 和 \(d\mu=r\,dr\,dz\)。

对正在检验的 #335 中距项使用 #328 已有的跨出生水平共同总位移。具体地，固定 \(s,t,r,\rho,h',J\) 后，同一个接收端的出生镜像中心 \(c_a=\zeta_a-\Delta\) 对参加的出生水平 \(h\) 相同。晚段最省费用的速度曲线仍可各随 \(h\) 而异。此处定量界使用共同中心的版本，逐水平自由取中心的上界仍见 #335。原中心可随 \(r,s,t,J\) 任意可测地变化。[#328 共同总位移与原费用](../xi-reflected-birth-shoulder-20261208/README.md)

对出生档 \(j\) 记 \(R_j=M_j^{-1}\)，原 \(l=\sqrt{t-s}\asymp_\Lambda R_j\)、原出生 \(r\le C_\Lambda R_j\)。把 \(W\cap\mathcal I_j\) 从左起切成长度 \(R_j^2\) 的时间格 \(J_{jp}\)，末格可截短。令 \(v_{jp}\) 为上一格的左端点，第一格取自身左端点。设 \(\widehat J_{jp}=[v_{jp},\sup J_{jp}]\)。这些区间都在同一档和 \(W\) 内。对非首格，任一 \(s\in J_{jp}\) 前有至少 \(R_j^2\) 的实际父史。原峰值档及其过去的平滑给
\[
 \|b(v)\|_\infty\le C M_j,\qquad
 \|\nabla u(v)\|_\infty+\|b^r(v)/r\|_\infty+\|F(v)\|_\infty\le C M_j^2,
 \qquad v\in\widehat J_{jp}.
 \tag{1}
\]
这里 \(u^\theta,b^r\) 在轴上为零，除轴距的界由沿射线积分实际梯度得到。[v0.45 出生切片的实际平滑](../xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) · [v0.57 原峰值档](../xi-v057-comparable-radial-shell-survival-20261202.md)

固定 \(0<\eta\le1\)。从 \(v_{jp}\) 的轴向格点 \(c_{jpn}(v_{jp})=n\eta R_j\) 出发，\(n\in\mathbb Z\)，令
\[
 \dot c_{jpn}(v)=\fint_{\mathbb B_{R_j}(0,0,c_{jpn}(v))} b^z(v,X)\,dX .
 \tag{2}
\]
球的中心在原对称轴上，辅助中心只用于估计出生读数。由 (1)，此平均速度对中心的 Lipschitz 常数为 \(CM_j^2\)，在历时至多 \(2R_j^2\) 的 \(\widehat J_{jp}\) 上，中心间距始终与 \(\eta R_j|n-n'|\) 可比。任一出生时刻的原中心 \(c_a\) 因此离某个 \(c_{jpn}(s)\) 至多 \(C\eta R_j\)。在出生水平积分之前选最近的中心，等距用固定顺序裁决。令 \(\mathcal S_{jpn}\subset J_{jp}\) 是选到该中心的时间集合，具体以逐 \(s\) 的其余原参数纤维有正原测度来读取。原自身净功始终使用原 \(c_a\)。

## 2. 实际旋流生成反差的方程

固定一个 \(j,p,n\)，在 \(y=z-c_{jpn}(v)\) 中记实际 \(F\) 为 \(F_c\)。将其关于 \(y\mapsto-y\) 分成偶部 \(A=(F_c+F_c^\#)/2\) 和奇部 \(D=(F_c-F_c^\#)/2\)。将移动坐标的物理子午速度 \(\widetilde b=(b^r(r,c+y),b^z(r,c+y)-\dot c)\) 如 #333 分成反射对称的 \(\bar B\) 与缺陷 \(e\)。两者物理散度均为零。由轴对称的 \(u^\theta\) 方程除以 \(r\)，
\[
 (\partial_v+\widetilde b\cdot\nabla)F_c
    =L_5 F_c-2(\widetilde b^r/r)F_c,\qquad L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{yy}.
\]
逐项取奇部得到
\[
 (\partial_v-L_5+\bar B\cdot\nabla+2\bar B^r/r)D
      =-e\cdot\nabla A-2(e^r/r)A .
 \tag{3}
\]
这是同一实际旋流在两侧取样的方程。记 \(D^{\rm in}\) 为 (3) 的齐次传播，初值是前一时刻 \(v_{jp}\) 的实际 \(D\)。记 \(D^{\rm gen}=D-D^{\rm in}\)，其初值为零，右侧仍取实际 \(A,e\)。

令
\[
 w_R(r,y)=\exp(2-\sqrt{1+(r/R)^2}-\sqrt{1+(y/R)^2}),\qquad
 E_{jpn}[f](v)=\int w_{R_j}\,r^2 f^2\,dr\,dy .
\]
在下面的单柱计算中写 \(w=w_{R_j}\)、\(M=M_j\)。用 \(w r^2 f\) 测试 (3)，扩散项是
\[
 \int w r^2 f L_5 f
 =-\int w r^2|\nabla f|^2-\tfrac12\int w f^2
   -\int r^2 f\,\nabla w\cdot\nabla f-\tfrac12\int r w_r f^2 .
 \tag{4}
\]
这里最后两项由梯度的一小部分和 \(CM^2 E_{jpn}[f]\) 控制，因为 \(|\nabla w|\le CM w\)、\(|w_r|/r\le CM^2 w\)。物理无散度给 \(\operatorname{div}_{r^2}\bar B=\bar B^r/r\)，所以齐次的平流与反应合计是 \(\int w r^2 f^2(\bar B\cdot\nabla\log w/2-3\bar B^r/(2r))\)，同样受 \(CM^2 E_{jpn}[f]\) 控制。由 \(\operatorname{div}_{r^2}e=e^r/r\)，生成源的平方测试为
\[
 \int w r^2 f(-e\cdot\nabla A-2(e^r/r)A)
 =\int w r^2 A\big[e\cdot\nabla f+
                          f(e\cdot\nabla\log w-e^r/r)\big].
 \tag{5}
\]
最后一项用 (4) 的 \(\int w f^2\) 吸收，其对偶量为 \(\int w r^2 |A|^2 |e^r|^2\)。于是定义
\[
 \mathcal F_{jpn}(v)=\int w r^2 |A(v,r,y)|^2|e(v,r,y)|^2\,dr\,dy .
\]
对 \(f=D^{\rm gen}\) 得
\[
 E_{jpn}[f]' + c\int w(r^2|\nabla f|^2+f^2)
          \le C M^2 E_{jpn}[f]+C\mathcal F_{jpn}(v).
 \tag{6}
\]
对 \(D^{\rm in}\) 用齐次式。正规轴上 \(F\) 光滑偶延拓，(4) 的 \(r^2\) 与 \(r\) 边界项消失。(5) 的径向物理速度为 \(O(r)\)。可在有限圆柱上用平滑截止，再以 \(w\) 的指数尾和正规前缀界取极限。齐次解可在五维径向提升中用有界漂移、势与有界初值构造。由 (6) 和历时上界，所有 \(s\in J_{jp}\) 满足
\[
 E_{jpn}[D^{\rm in}](s)\le C E_{jpn}[D](v_{jp}),\qquad
 E_{jpn}[D^{\rm gen}](s)\le C\int_{v_{jp}}^s\mathcal F_{jpn}(v)\,dv .
 \tag{7}
\]
这一步使用临界旋流测度 \(r^2dr\,dy\)。从 \(L_5\) 多出的径向积分恰产生式 (4) 的无径向权平方项。

## 3. 生成费用怎样读取物理耗散

式 (2) 的球平均是物理三维向量 \(b\) 的平均的轴向分量，横向平均因轴对称为零。\(w_{R_j}\) 为偶轴向权，\(|e|^2\le(|\widetilde b|^2+|\mathscr R\widetilde b|^2)/2\)，\(|A|\le C M_j^2\)。用 \(r w_{R_j}\le C R_j\exp(-c|X-X_c|/R_j)\)，其中 \(X_c=(0,0,c_{jpn}(v))\)，得到
\[
 \mathcal F_{jpn}
 \le C M_j^4 R_j\int \exp(-c|X-X_c|/R_j)
              |b-\dot c_{jpn}e_z|^2\,d\mu .
\]
对所选球的真实平均应用局部 Poincaré。具体地，大球 \(B_m=\mathbb B_{2^mR_j}(X_c)\) 的自身平均和 \(\mathbb B_{R_j}(X_c)\) 的平均之差，用小球上的大球偏差与体积比来控制，得
\[
 \int_{B_m}|b-b_{B_0}|^2
 \le C 2^{5m}R_j^2 \int_{B_m}|\nabla b|^2 .
\]
所以按指数权求和后，可取 \(q_{jpn}(v,X)=\exp(-c_1|X-X_c|/R_j)\)（\(c_1>0\) 固定较小），有
\[
 \mathcal F_{jpn}(v)
 \le C M_j\int q_{jpn}(v,X)|\nabla b(v,X)|^2\,d\mu .
 \tag{8}
\]
这里三维球积分与轴对称物理测度只差固定角因子。式 (8) 中局部平均跟随实际流，在纯轴向平移的局部读数上去掉了均匀速度。留下的是实际物理梯度的付款。

为保留真正发生在生成时刻之后的选中出生，定义
\(\omega_{jpn}(v)=R_j^{-2}|\mathcal S_{jpn}\cap[v,\infty)|\) 于 \(\widehat J_{jp}\)，故 \(0\le\omega_{jpn}\le1\)。定义原窗内前切片的实际反差与生成费用
\[
 \mathcal H_W=\sum_{j,p,n}\omega_{jpn}(v_{jp})E_{jpn}[D](v_{jp}),\qquad
 \mathcal G_W=\sum_{j,p,n}\int_{\widehat J_{jp}}\omega_{jpn}(v)\mathcal F_{jpn}(v)\,dv ,
\]
并定义物理读权
\[
 \mathcal M_W^{\rm birth}(v,X)=
       \sum_{j,p,n}\mathbf1_{\widehat J_{jp}}(v)\omega_{jpn}(v) M_j q_{jpn}(v,X).
\]
除格点端时刻外，同一物理时间至多在一个 \(j\) 的两个预读格内，同格中心间距始终至少为 \(c\eta R_j\)，故 \(\sum_n q_{jpn}(v,X)\le C\eta^{-1}\)。从而
\[
 \mathcal G_W\le C\int_W\int \mathcal M_W^{\rm birth}(v,X)|\nabla b|^2\,d\mu\,dv,
 \qquad
 \mathcal M_W^{\rm birth}(v,X)\le C\eta^{-1}M_j\quad(v\in W\cap\mathcal I_j).
 \tag{9}
\]
空间中心和前读时间先求和，再读取同一份物理耗散。首格的初值和末格的截短都按原窗计入。若用全部 \(n\)，有限正规前缀上这些和仍有定义。尤其 \(\sum_n E[D](v_{jp})\) 由有限重叠和 \(\int r^2 F^2\,dr\,dz=\int |u^\theta|^2\,dr\,dz\) 支配，后一积分由物理能量与角向梯度用 Cauchy–Schwarz 控制。

## 4. 原带符号中距功的上界

保留 #335 (4) 的两端原符号和 \(\lambda_jl\le x\le A_jl\)。在 \(\mathscr A_K\)，\(A_jl\le C_{\Lambda,K,\epsilon_{\rm far}}R_j\)，且比较核在中距 \(|\mathcal W_a(x)|\le C_{\Lambda,*}/l\)。固定 \(s,t,r,\rho,h',J,a\)，共同位移使同一原 \(x\) 的绝对镜像指标差对 \(h\) 的积分至多
\(\left|H_\ell(s,r,c_a+x)-H_\ell(s,r,c_a-x)\right|\)。因此可在原 \(\mathcal W_a\) 和原层掩码的非负上界中使用这个层函数差。原带符号积分仍保留每层各自的终端和核。

先估计把此层函数差移到最近辅助中心所需的上界。由一维差分和 Fubini，
\[
 \int_0^{A_j l}|H_\ell(s,r,c_a\pm x)-H_\ell(s,r,c_{jpn}(s)\pm x)|\,dx
       \le |c_a-c_{jpn}(s)|\int_{\mathbb R}|G_\ell(s,r,z)|\,dz .
 \tag{10}
\]
这条界对每个原接收端只用一次，即使选择的 \(n\) 随 \(r\) 改变。用 \(\chi_j\) 权、两份原区间系数相消和 #310 的 \(V(t,l)/l\)，原窗位置误差合计至多 \(C_{\Lambda,*}\eta\sum_{L_j\le K}P_j^*(W)L_j\le C_{\Lambda,*}\eta K P_c(W)\)。另一个 \(l^{-1}\) 来自 \(|\mathcal W_a|\)，与 \(|c_a-c_{jpn}(s)|\lesssim\eta R_j\) 相乘得到 \(\eta\)。出生变差积分用 \(\int\chi_j|G_\ell|\,d\mu\le C D_j^*\)。

在固定辅助中心，\(|H_\ell(F_c(y))-H_\ell(F_c(-y))|\le4|A(y)D(y)|\)，这里 \(H_\ell(F_c)\) 表示 \((F_c^2-\ell^2)_+\)。原中距及原径向支撑在 \(r\le C_\Lambda R_j,\ |y|\le C_{\Lambda,K,\epsilon_{\rm far}}R_j\)，该盒内 \(w_{R_j}\) 有固定正下界。分派到 \(n\) 的 \(r\) 可在非负上界中扩大至整个盒。利用 \(l\asymp_\Lambda R_j\) 和 \(\chi_j r/l\le C_\Lambda R_j^{-2}r^2\)，可将原出生侧的反差积分估计为
\[
 C_{\Lambda,K}\,R_j^{-2}
 \sqrt{E_{jpn}[A](s)}
 \big(\sqrt{E_{jpn}[D^{\rm in}](s)}+\sqrt{E_{jpn}[D^{\rm gen}](s)}\big).
\]
剩下的接收时权逐档仍为 \(L_j\)。消去原 \(4H\beta_J\,d\lambda\) 中的水平与环量因子后，接收侧留下 \(\rho^2d\rho\,dh'\) 与 \(l^{-1}\)，各长 \(J\) 的 \(\beta_J=1\) 由原 \(V(t,l)\) 计量。出生侧留下 \(\chi_j r\,dr\,dh\) 与 \(|\mathcal W_a|\)。这样可先对实际选中整层扩大非负上界，再按 #310 的全档前缀求和。径向微分均在固定的辅助中心轨迹上进行。[原 coarea 与相消权](../xi-paired-level-interval-sign-20261206/README.md) · [#310 实际接收时权](../xi-pair-width-receiver-gate-20261208/README.md)

对每个时刻，用 \(R_j^{-2}r^2 w_{R_j}\) 的径向有界性和轴向有限重叠，
\(\sum_n R_j^{-2} E_{jpn}[A](s)\le C\eta^{-1}\int F(s)^2\,dr\,dz\)。对 \(s,j,p\) 求和，右侧至多 \(C\eta^{-1}P_c(W)\)。各 \(n\) 在 \(\mathcal S_{jpn}\) 上对 (7) 积分。继承项乘以 \(\omega_{jpn}(v_{jp})\)，生成项交换 \(v,s\) 积分后乘以 \(\omega_{jpn}(v)\)。对应的 \(R_j^{-2}E[D^{\rm in}]\)、\(R_j^{-2}E[D^{\rm gen}]\) 的原时间和分别至多 \(C\mathcal H_W,\ C\mathcal G_W\)。最后在原窗上用 Cauchy–Schwarz，得到
\[
 \boxed{\quad
 |B_{\mathscr A_K}^{\rm birth,mid}|
 \le C_{\Lambda,*}\eta K P_c(W)
 + C_{\Lambda,K,\eta}\sqrt{P_c(W)}
            \big(\sqrt{\mathcal H_W}+\sqrt{\mathcal G_W}\big).
 \quad}
 \tag{11}
\]
常数也允许依赖已经冻结的原空间份额、比较参数。格点只用于 (10)–(11) 的估计。\(\mathscr A_K\) 的实际自身功及其三个分项均按同一原出生、终端、到达掩码与已选位移读取。

## 5. 超额窗的必要条件及剩余义务

假设该原中距项提供 \(B_{\mathscr A_K}^{\rm birth,mid}\ge\theta P_c(W)>0\)。取一次固定 \(\eta\)，使 \(C_{\Lambda,*}\eta K\le\theta/2\)。由 (9) 和 (11)，对任意 \(K_b>0\) 必有
\[
 \mathcal H_W+
 \int_W\int_{\{\mathcal M_W^{\rm birth}(v,\cdot)>K_b\}}
     \mathcal M_W^{\rm birth}(v,X)|\nabla b(v,X)|^2\,d\mu\,dv
 \ge c_{\Lambda,K,\eta}\theta^2P_c(W)-K_b\mathscr D_b(W).
 \tag{12}
\]
写出低读权项是因为它至多 \(K_b\mathscr D_b(W)\)，其中 \(\mathscr D_b(W)=\int_W\int|\nabla b|^2\,d\mu\,dv\)。在同父不交晚窗固定 \(K_b\) 后，该物理尾量趋零。式 (12) 的首项是活跃中心在上一时间格的实际旋流反差，生成项只取同一原窗内高读权处的实际耗散。

若用 (11) 估计原总余额，它只替换 #335 (8) 的中距出生反差上界。近远份额、实际交叉功、出生后的早缓冲生成以及原晚段缺陷作用仍在各自原时段。出生前生成作用和后一段物理读权若同时折算为物理耗散，应在同一 \((v,X)\) 合计两者权重后再付。对 \(L_j>K\) 的档仍可直接用 #335。原 \(P_c/256+C\)、整份互补余额及首次奇异同族 Hall 继续开放。

实质推进是把 #335 的中距正反差追溯到真实父解中可测的前切片和生成费用。式 (12) 量化了前切片反差很小而仍有中距正功时，所需的高读权实际子午耗散。现有统一读权上界仍含 \(M_j\)。尺度关系 \(\mathscr D_b(W\cap\mathcal I_j)\asymp M_j^{-1}\) 可和，且允许归一化生成费用不小。下一项是检验活跃中心的 \(\mathcal H_W\) 是否从前一真实时间格反复继承，以及空间上实际集中读权是否随同一域的旋流耗散被压低。连续推导待独立复核。[1,824 组有限有理复算](check.py) 核对反射方程、临界平方测试、中心和前读时间计数以及原窗计价。BRK 实时根仍限归一化周期瞬时场。
