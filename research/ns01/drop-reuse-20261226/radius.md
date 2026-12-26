# 出生半径的符号更正与稀疏接收的新界

2026-12-26 · NS-01 · [本轮摘要](README.md) · [回落与密集水平](reuse.md) · [预算](budget.md)

## 1. 上游 (R1) 需要缩小删除集

原提交 [8d574d3 的 (R1)–(R4)](https://github.com/paynebrian713-stack/BRK/blob/8d574d3ffe099f5e217c2ead41959f27bc408a3d/research/ns01/outward-source-return-20261225/radius.md) 有一处方向错误。记
\(\Delta=\log(V(v)/V(t)),\ L_V=\Delta/2,\ \ell=\log(R_t/r'),\ L=\log(1/\kappa)\)。
原 (R1) 的 \(\ell+L_V-2\log(1+\ell)\le L/2\) 只能推出
\(e^{\ell+L_V}\le\kappa^{-1/2}(1+\ell)^2\)。
取等号即可看出它不给证明使用的负二次幂。这是代数蕴含失败，不构成真实 NS 反例。

**全域修订。** 若继续使用第四项，只删除
\[
             \ell+L_V+2\log(1+\ell)\le L/2 .                     \tag{R1c}
\]
此时 \(e^{I-Q+L_V}=e^{\ell+L_V}M_1\le C\kappa^{-1/2}(1+k)^{-2}M_1\)，其中 \(M_1=e^{I-\ell-Q}\)，\(2^{-k-1}R<r'\le2^{-k}R\)，\(R/2<R_t<3R\)，故 \(|\ell-k\log 2|\le C\)。由原 (R4)，合计各档各时间格后求和用
\(\sum_{k\ge c\mathcal L}(1+k)^{-2}\sqrt{1+k+\log(\mathrm e+\mathcal L^3)}\le C/\sqrt{\mathcal L}\)。
这样才能得到原 (R2) 的误差阶。对应留下的端只保证
\[
           r'/R_t<\sqrt{\kappa V(v)/V(t)}\,(1+\ell)^2 .
\]
若 \(V(v)/V(t)\le C\kappa^{-\gamma}\)，固定 \(0\le\gamma<1\)，可得 \(r'/R\le C'\kappa^{(1-\gamma)/2}\mathcal L^2\)，将 \(\ell\le L\) 与 \(\ell>L\) 分开即知。原稿该处的除以 \(\mathcal L^2\) 暂停使用。

**影响范围。** [原外伸 (3)–(6)](../outward-source-return-20261225/proof.md) 中第四行、由它推出的半径界和对旧剩余场的删除误差须据此修订。下游若用旧四项合成场的正号或旧删除误差，不能直接沿用，包含[上次 (2)–(6)](../matched-paths-20261226/split.md) 和[上次 (19)](../matched-paths-20261226/consequences.md) 中相应应用。旧筛选集合内的条件性推论与它能代表全部匹配量是两件事。未逐一重验所有历史支线。本修订保留原文和提交，单独恢复本轮需要的推导。

## 2. 本轮实际使用的合成场

本轮直接从[原外伸 (2)](../outward-source-return-20261225/proof.md) 的同一真实漂移、同一入口、同一出生范围出发。只用原 (3) 前三行，恢复仅因第四行被删去的所有端。连 (R1c) 也无需预删。称合成读数为 \(\widehat Y_{\rm rem}\)。前三项仍由[传播 (T5)–(T6)](../outward-source-return-20261225/transfer.md) 控制，合计绝对误差 \(O(\delta\sqrt{BG_z}/\mathcal L)\)。由[上次分账 (2) 的前两步](../matched-paths-20261226/split.md) 与正部的 Lipschitz 性，
\[
 \int|l_h-(\widehat Y_{\rm rem})_+|\,d\lambda=o(B),\qquad
 \widehat a_\xi=w\mathbf1_{\{\widehat Y_{\rm rem}>0\}} .
 \tag{R5}
\]
物理匹配量、逐点比例 \(w\) 与 Hodge 核符号不变。重算一次整个合成场的正号，之后所有子族、端筛选和时间乘子共用该选择。于是对 \(0\le\phi\le1\)，
\[
 \int\phi\,w l_h\,d\lambda
   =\int\phi\,\widehat a_\xi\widehat Y_{\rm rem}\,d\lambda+o(B).
\]
右边按原 (4)–(6) 展开，改用前三项和 \(\widehat a_\xi\)。[全路径 (7)–(14)](../matched-paths-20261226/test.md) 只用有界权、核支撑、出生时间与半径范围及真实正反向传播，均没有用旧 (R1) 的负幂。\(b_R,m_R,M_0,g^*_{R,t}\) 按该稿用 \(\widehat a_\xi\) 重算并固定。(7) 的上界仍由 \(0\le\widehat a_\xi\le1\) 保证，(8) 改用此权后的终端包络仍满足
\[
       \|g^*_{R,t}\|_{2,\mu}\le C\delta b_R(t)/R^2 .
\]
这里用支撑半径至少为 \(R/2\)。证明中的正向、反向积分及两个方向的核估计不随是否通过第四行改变。以上只恢复本页和[预算页](budget.md) 所用的接续。

## 3. 对稀疏且接近前高的接收，重做无时钟上限的半径界

使用[回落稿 (5)–(6)](reuse.md) 的 \(\Lambda=\log(\mathrm e+\mathcal L),\ \sigma=\kappa\Lambda,\ \tau_*=\log(9/8)\)。只要求 \(m_R(t)\le\sigma,\ \Delta\le\tau_*\)。后一条在 \(t\in\mathcal C_{\tau_*}\) 自动成立。则可删去
\[
 \boxed{\qquad \ell+\Delta/4\le L-\log\mathcal L .\qquad}          \tag{R6}
\]
这些端即使先取绝对值，合计也至多
\[
             C\delta\sqrt{\Lambda/\mathcal L}\sqrt{BG_z}=o(B).
 \tag{R7}
\]
允许再附加端、路径或接收条件，不要求 \(E,Q\) 有上界。故剩余端满足 \(r'/R_t<\kappa\mathcal L e^{\Delta/4}\)。这一支上半径的 \(\kappa\) 幂比旧四次量可比情形的 \(1/2\) 更大。

**证明。** 记 \(D=\mathcal L^3\)。对每一档 \(R\) 将接收时刻分入长度 \(3D R^2\) 的格 \(J\)，\(J^*\) 为该格和前一格的并，均截到正规前缀。再按 \(p=\lfloor n(t)\rfloor\) 分组，记
\[
 \mu_{RJp}=\int_{J\cap\{\lfloor n(t)\rfloor=p,\ m_R(t)\le\sigma\}}
                          b_R(t)\,\frac{dt}{R^2} .
\]
每个非空组从组内一个时刻回读就能看到整组，因为用的是双侧时间窗和同一单位水平。故
\[
             \mu_{RJp}\le\sigma,\qquad
             \sum_{R,J,p}\mu_{RJp}^2\le\sigma M_0 .               \tag{R8}
\]
令 \(P\) 为该组终端包络 \(g^*_{R,t}\) 在 \(J^*\) 上经 \(T_{1,0}\) 的反向积分，见[原半径稿 §1](../outward-source-return-20261225/radius.md)。在离轴有界停止域，漂移 \(b-2e_r/r\) 无散，零边值反向方程作能量估计。对任一开始时刻，右侧至多为 \(\sup\|P\|_2\int_{\rm 组}\|g^*_{R,t}\|_2dt\)。先取时间上确界，再从格首积分，得
\[
  \sup_{J^*}\|P\|_2^2+\int_{J^*}\|\nabla P\|_2^2dv
                    \le C\delta^2\mu_{RJp}^2 .
\]
这一步用时间一次积分的平方，保留 (R8) 的小因子。将停止域的零边值函数零延拓，从 \(h/2<r<3h,\ h=2^{-k}R\) 沿半径连到 \([A_1,2A_1]\)，\(A_1=4\sqrt D R\)。径向基本定理和带 \(r\,dr\) 的 Cauchy–Schwarz 给出
\[
 \int_{h/2<r<3h}P^2/r^2\,d\mu
  \le C A_1^{-2}\|P\|_2^2+C\log(2\mathrm e A_1/h)\|\partial_rP\|_2^2 .
\]
确实选外圈点的平均控制第一项，连接线上的差的平方由
\(\int_h^{2A_1}dr/r\) 加固定常数乘径向能量控制。由 \(|J^*|\le6D R^2\)，再放宽停止域取非负极限，
\[
 \|\mathbf1_{h/2<r'\le h}P/r'\|_{L^2(J^*\times d\mu)}
                   \le C\delta\sqrt{1+k+\Lambda}\,\mu_{RJp}.       \tag{R9}
\]

固定整数 \(j=p-\lfloor n(v)\rfloor\ge-1\)，则 \(|\Delta+j|\le1\)。固定 \(k,j\) 后，同一出生半径只属一个 \(R\)，同一出生时刻至多属两个 \(J^*\)，且 \(p\) 唯一。可保留出生的整数水平限制对 (R9) 作平方和。由 (R8) 和 \(e^{I-Q+\Delta/2}=e^{\ell+\Delta/2}M_1\)，这一项的出生侧二范数至多
\[
         C\delta\,2^k e^{-j/2}\sqrt{(1+k+\Lambda)\sigma M_0}.
\]
条件 (R6) 迫使 \(k\log2\le L-\log\mathcal L+j/4+C\)。先对允许的 \(k\ge0\) 作几何级数求和，再对 \(j\ge-1\) 求和，得到
\[
 C\delta\sqrt{\sigma M_0}\,\kappa^{-1}\mathcal L^{-1}
             \sum_{j\ge-1} e^{-j/4}\sqrt{1+L+|j|+\Lambda}
      \le C\delta\sqrt{\Lambda/\mathcal L}\,\sqrt B .
\]
最后与唯一一份 \(|\partial_zW|\) 作 Cauchy–Schwarz，得到 (R7)。按端展开时去掉另一端的限制后，一维面积公式给相同的上界。没有按各个 \(j,k\) 重复领取轴向梯度。证毕。
