# 合并出生端点后的轴向平移参照

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 8db04f92331eb42c31e653b6595acfa80f087c54。承接 [#314 无漂移参照](../xi-signed-driftless-gap-comparison-20261208/README.md)、[#313 空隙物理支付](../xi-gap-depth-dissipation-payment-20261208/README.md) 与 [#312 完整出生水平](../xi-ordered-source-gaps-20261208/README.md)。

先在实际出生短窗内合并同层两端的符号，再选择一个所有端点共用的轴向平移。晚段漂移误差由剩余出生测度所采样的径向速度与轴向方差控制。若要把扩散带移到指定位置，附加误差有一个精确的二次最小值。

## 1. 先按实际传播合并出生端点

沿用同一三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解及正规前缀。保持 #312 的原 \(\mathcal R_0\)、#295 共同终端 \(E\)、\(B,\eta_t(s),H\)、实际阈值 \(\ell,k\) 和 [#287](../xi-receiver-prefix-and-curvature-20261206/README.md) 的原全档前缀。以下固定原整层组 \(s,t,r,\rho,h,h',J\)。令 \(s\in\mathcal I_j\)、\(d=t-s\)、\(c\) 为接收区间 \(J\) 的中点，\(\Phi=(K_{y_L}-K_{y_R})\mathbf1_E\)。沿用
\[
 q=|J|/\sqrt d,\quad \beta_J=\min(1,q),\quad
 U_J=\rho\beta_J/\sqrt d,\quad
 \chi_j(r)=\min(1,M_j^2r^2),\quad
 S=\sum_I\min(1,M_j|I|).
\]
这里 \(I\) 取同一出生水平的全部分量。共同 \(a_{I,J}\chi_j(r)U_J=4H\beta_J\)。

取原出生缓冲 \(\delta_j=\gamma M_j^{-2}\le d/4\)、\(w=s+\delta_j\) 和 \(v_0=s+\delta_j/2\)。用实际轴杀死核构造有符号测度
\[
 \Sigma_v=\sum_I
     \bigl(T^b_{s,v}(x_R^I,\cdot)-T^b_{s,v}(x_L^I,\cdot)\bigr),
 \qquad v>s.
 \tag{1}
\]
实际整层四端和正好是 \(a_{I,J}\int T^b_{w,t}\Phi\,d\Sigma_w\)。按 [#198 (5)–(7)](../signed-adjoint-axial-variance-and-receiving-tail-20261203.md) 的短窗梯度，以有界公共终端作对偶，得
\[
 m_\Sigma=|\Sigma_w|(\mathbb R^3_{\rm axi})
   \le |\Sigma_{v_0}|(\mathbb R^3_{\rm axi})
   \le C\chi_j(r)S .
 \tag{2}
\]
第一项取实际正次概率传播。若 \(m_\Sigma=0\)，原整层功已等于零。否则取
\[
 \pi_v=m_\Sigma^{-1}|\Sigma_w|T^b_{w,v},\qquad
 p(v)=\pi_v(1),\quad w\le v\le t .
\]
\(\pi_v\) 只在轴存活者上计量，\(p(w)=1\) 且 \(p(v)\ge p(t)>0\) 于固定正规窗。确实，任何离轴始点在有限正规时段有正轴存活概率，可先在远离轴的有限径向通道上用有界漂移与布朗概率比较。用原可测区间枚举及实际转移密度，可对各整层组可测地读取 \(\Sigma_v,|\Sigma_v|,\pi_v\)。

## 2. 共同平移及其精确代价

取可测有界的轴向速度 \(\upsilon(v)\) 于 \([w,t]\)，此前取零。\(P_\upsilon\) 表示轴杀死的 \(L_{-1}+\upsilon(v)\partial_z\) 参照。晚段误差所需的实际路径能量是
\[
 \mathcal K_\Sigma(\upsilon)
     =\int_w^t\pi_v\bigl((b^r)^2+(b^z-\upsilon(v))^2\bigr)\,dv .
 \tag{3}
\]
令 \(\upsilon_*(v)=\pi_v(b^z)/p(v)\)。它只使用同一真实父解的上述采样，并对同层全部端点共用。设
\[
 \mathcal K_*=\int_w^t p(v)
       \left(\mathbb E_{\pi_v/p(v)}[(b^r)^2]
              +\operatorname{Var}_{\pi_v/p(v)}(b^z)\right)dv .
\]
完成平方给
\[
 \mathcal K_\Sigma(\upsilon)
     =\mathcal K_*+\int_w^t p(v)(\upsilon(v)-\upsilon_*(v))^2dv .
 \tag{4}
\]
因此空间共同的轴向平移由参照承接，径向速度和轴向方差进入误差。轴向方差还可写成
\[
 p(v)\operatorname{Var}_{\pi_v/p(v)}(b^z)
   =\frac{1}{2p(v)}
     \iint |b^z(v,X)-b^z(v,Y)|^2\,d\pi_v(X)\,d\pi_v(Y).
\]
这给后续在同一实际采样上检验空间速度差的量。速度选择是对固定原层、在正规接收时间内的事后比较。

进一步，令
\(\Delta=\int_w^t\upsilon(v)dv\)、\(\Delta_*=\int_w^t\upsilon_*(v)dv\)、\(\mathcal H=\int_w^t p(v)^{-1}dv\)。
在给定总位移 \(\Delta\) 的条件下，由带权 Cauchy–Schwarz，
\[
 \boxed{\qquad
 \inf_{\int_w^t\upsilon=\Delta}\mathcal K_\Sigma(\upsilon)
  =\mathcal K_*+\frac{(\Delta-\Delta_*)^2}{\mathcal H},
 \qquad
 \upsilon_\Delta(v)=\upsilon_*(v)+
                 \frac{\Delta-\Delta_*}{\mathcal H\,p(v)} .
 \qquad}
 \tag{5}
\]
等号速度在该正规窗有界，所以可直接用于下述路径比较。若源支撑的轴向极值是 \(z_{\min},z_{\max}\) 且 \(z_{\max}-z_{\min}\le2\sqrt{2d}\)，要使移后的扩散带覆盖完整出生层，可取
\[
 \Delta\in[c-z_{\min}-\sqrt{2d},\ c-z_{\max}+\sqrt{2d}] .
 \tag{6}
\]
将 \(\Delta_*\) 投影到此区间就是该覆盖约束下的最小漂移能量。若区间为空，则保留实际带外参照读数。

## 3. 带符号晚段比较与短窗误差

晚段的共同始点分布取 \(|\Sigma_w|/m_\Sigma\)，另把其符号作为初始标签。截轴上比较实际 \(b\) 与 \(\upsilon(v)e_z\)，布朗方差为二。Girsanov 的路径熵由 \(\mathcal K_\Sigma(\upsilon)/4\) 上界控制。对同一轴存活事件投影带符号的终端差，乘回 \(m_\Sigma\)，其全变差质量至多 \(C m_\Sigma\min(1,\sqrt{\mathcal K_\Sigma(\upsilon)})\)。标签绝对值为一，故终端差的绝对密度受两边无符号密度之和控制，按实际 Nash 和平移后的无漂移 Nash 得 \(C m_\Sigma(t-w)^{-3/2}\)。轴极限按 [#314 §3](../xi-signed-driftless-gap-comparison-20261208/README.md) 的弱核积分界传递。[漂移能量与相对熵](https://arxiv.org/abs/1101.3958)

用原弱 \(L^3\) 核与弱 \(L^{3/2}\) 轴向导数分层。写
\[
 F_q(K)=\frac{\min\{\delta^{2/3},q\delta^{1/3}\}}{\beta_J},
 \qquad \delta=\min(1,\sqrt K).
\]
则 \(F_q(K)\le\min(1,K^{1/6})\)，且 \(q\ge1\) 时可取 \(\min(1,K^{1/3})\)。有同一个带符号初始读数的晚段误差界
\[
 \left|\int (T^b_{w,t}-P_\upsilon(w,t))\Phi\,d\Sigma_w\right|
 \le C m_\Sigma U_J F_q\bigl(\mathcal K_\Sigma(\upsilon)\bigr).
 \tag{7}
\]
此处的出生系数是经过 (1) 符号合并后的总变差，再用 (2) 可接回原宽度 \(S\)。

实际早段与参照早段之差仍用 #314 的带权 Duhamel。参照在 \(w\) 以前无轴向速度，其从 \(v\le w\) 到 \(t\) 的终端只是把无漂移终端的出生 \(z\) 平移 \(\Delta\)。因此 #314 (6) 的两个空间导数范数一致适用，早段整层误差至多 \(C\chi_j U_J S e_{\rm early}\)，其中
\[
 e_{\rm early}=\min(1,\delta_j B_j(s)/\sqrt d),\qquad
 B_j(s)=\sup_{v\in[s,w]}
      \bigl(\|b(v)\|_\infty+M_j^{-1}\|b^r(v)/r\|_\infty\bigr).
\]
早段误差不依赖 \(\Delta\)。晚段也接回 #314 原临界物理量 \(K_b=\int_{s+\delta_j/2}^t(v-s)^{-1/2}\|b(v)\|_6^2dv\)。因为
\(|\Sigma_w|T^b_{w,v}\le|\Sigma_{v_0}|T^b_{v_0,v}\)，由 (2) 与 Nash，
\[
  m_\Sigma\mathcal K_*\le m_\Sigma\mathcal K_\Sigma(0)
                     \le C\chi_j(r)S K_b .
 \tag{8}
\]
例如最小晚段误差 \((m_\Sigma/\chi_j) F_q(\mathcal K_*)\) 由 \(CS\min(1,K_b^{1/6})\) 支配，同时允许符号合并及轴向速度方差带来的额外变小。

## 4. 移后的扩散带、带外净额和原整窗

设 \(B_\Delta\) 为 #314 (3) 中将 \(z\) 换成 \(z+\Delta\) 的同层有符号参照净额，分母仍为 \(\chi_j U_J\)。轴向平移与原轴杀死核对易，故同一 \(\Phi\) 下 \(B_\Delta\) 是纯参照 \(P_{\upsilon_\Delta}(s,t)\) 的原端点和。由 #314 (2)，中心 \(c-\Delta\) 两侧各 \(\sqrt{2d}\) 的带内贡献非正。将源分量按这个带的边界切开，记
\(S_{\rm out}(\Delta)=\sum_A\min(1,M_j|A|)\)，其中 \(A\) 是带外占据分量，则 \(B_\Delta\le C S_{\rm out}(\Delta)\)。实际可使用完整的带符号 \(B_\Delta\) 以保留内带抵消。
 
设
\[
 U_\Delta=S e_{\rm early}
       +(m_\Sigma/\chi_j)
         F_q\!\left(\mathcal K_*+(\Delta-\Delta_*)^2/\mathcal H\right).
\]
由两段比较和 (5)，原整层正功满足
\[
 [\sum_I\mathcal Q_E(I,J)]_+
              \le 4H\beta_J[B_\Delta+C U_\Delta]_+ .
 \tag{9}
\]
这里比较的是原全四端功。真实固定中点的未触达分支仍可使用 #314 的有符号空隙恒等式。

在每层可同时保留 #314 的 \(Y\)，并比较自然位移 \(\Delta_*\) 和可用时 (6) 的最小代价位移。对任一个上述可测位移选择，定义
\[
  Y_\Delta=\min\{Y,\ 4[B_\Delta+C U_\Delta]_+\}.
\]
沿用 #313 的已付空隙，在原窗 \(W\) 的 \(d<\tau_0\) 上有
\[
 \mathcal R_0(W;d<\tau_0)\le
 \int_W Y_\Delta\,dm+
      \frac{C\Lambda}{1-2^{-\sigma}}\mathscr D_z(W).
 \tag{10}
\]
这是同一原层的上界取小，原终端、出生时间门及物理支付保留。若原预算失败，#308–314 的同父抽窗在足够晚时需要
\(\int_W Y_\Delta dm\ge(1/256-\epsilon)P_c(W)+1/2\)。特别地，它要求按同一 \(dm\) 计的 \(S_{\rm out}(\Delta)+U_\Delta\) 达到正量级。这样可区分随平均轴向速度移动后仍在带外的出生宽度，以及径向速度、轴向方差、所选额外位移和早端的误差。

## 5. 实质推进及剩余义务

(1)–(8) 将晚段误差系在同一出生水平已经抵消后留下的实际测度上，并精确扣去共同轴向移动。带外考察以移动后的中心为准，(5) 给出覆盖所需额外移动的价格。若晚段采样的径向速度与轴向方差均为零，自然位移的晚段误差为零，这是实际路径读数上的条件结论。

临界时差仍可使早段项不小，径向活动或轴向方差也可维持临界大小。原 \(P_c/256+C\) 及首次奇异同族 Hall 待证。下一项可在 (10) 的同一超额窗上检验实际径向运动或轴向速度方差能否压到原系数，及较大的带外读数有多少能转成参照正净额。

证据为内部解析及 [8833 组有理复算](check.py)，另核对原预算分数。连续证明待独立复核，BRK 服务端未公开此解析前沿。
