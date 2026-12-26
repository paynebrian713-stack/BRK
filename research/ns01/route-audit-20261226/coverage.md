# 删源损失能解释原报告的哪一部分

2026-12-26 · NS-01 · [总复盘](README.md) · [尺度与回落](scale.md) · [有限核对](check.py)

本页先给一个固定报告上的代数分解，再用上游估计及一次可通过原来一致误差的换权。[配对稿](match.md) 进一步证明固定比例截断下的匹配下界。全篇的积分若无下标均对 \(d\nu=\Pi_t\,r\,dr\,dz\,dt\) 取，\(\Pi_t=W^2\)。转入这个测度以后不再乘第二次 \(\Pi_t\)。

## 1. 先把原报告写成一份有界权

沿用[同格稿 (3)、(6)–(9)](../signed-low-rate-cells-20261225/proof.md)、[余项核对 (L2)](../outer-return-rigidity-20261225/ledger.md)。固定平移、阈值和全部通过检验的区间。设
\[
 A=-U,\quad D=-U_g,\quad c_r=r^{-2},\qquad q=[\min(A,D)-c_r]_+ .
\]
\(U_g\) 是当前晚块从原纪录起按原高源生成的标签速度除以半径。对每个最终保留的低层区间 \(I\) 写
\[
 T_I=I\cap C_j\cap F_{\rm lo},\quad
 Q_I=\int_{T_I}q\Pi_t\,dz,\qquad
 \Delta_I=Q_I-\int_I\mathcal P_j\,dz>0,\qquad
 \alpha_I=\Delta_I/Q_I .
\]
\(\mathcal P_j\ge0\)，故 \(0<\alpha_I\le1\)。取
\[
 \rho=\mathbf1_{\{q>0\}}\left(\mathbf1_{E_{\rm hi}}+
                 \sum_{I\ {\rm 保留}}\alpha_I\mathbf1_{T_I}\right),
 \qquad
 X=\mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}=\int \rho q\,d\nu .
 \tag{1}
\]
同一 \(t,r\) 的低层区间内部不交，且与高层分开，故 \(0\le\rho\le1\)。这是先扣除整段原余项后按正输入比例分配的一种约定，便于逐点核对。它精确保留合计，不能推断原耗散的空间位置已经移动。另选分配须另报相应的匹配份额。改变源时固定这份 \(\rho\)。

## 2. 配对的覆盖和删源读数

取[外伸稿 §1 的原配对族](../outward-source-return-20261225/proof.md) 或其固定子族 \(\mathcal D\)，原接收积分为 \(\mathcal I_{\mathcal D}\)。按原 \(dz_-dz_+/|P|^2\) 权将所有 \(V_{ij}\times P\) 的指示函数相加积分，得到覆盖密度 \(\chi\)。即
\[
 \mathcal I_{\mathcal D}(\Pi_t H)=\int \chi H\,d\nu .
\]
原稿给 \(0\le\chi\le C\)，没有将其限制到一。所有配对读同一物理点的同一晚块标签，\(h=h_2=\delta r\) 相同。写
\[
 D_h=D+N_h[g_n],\qquad
 l=(A-D)_+,\quad l_h=(A-D_h)_+,\quad q_h=[\min(A,D_h)-c_r]_+ .
\]
由原定义，\(F\) 使用 \(A\)，\(F_h\) 使用 \(\min(A,D_h)\)，轴向扣项相同。故
\[
 L(\mathcal D)=\mathcal I_{\mathcal D}(F-F_h)=\int\chi l_h\,d\nu .
 \tag{2}
\]
即便 \(D_h=D\)，只要 \(A>D\)，这份差也可能为正。原稿把它用于检验移去近场后的损失，(2) 沿用该定义。要问原来取小以后的正功有多少随之消失，还需扣除基准差 \(l\)，并在原正功耗尽时停止。

## 3. 固定一次匹配，得到两个无重叠分解

记 \(d=\min(\rho,\chi)\)，对每个物理点只使用两者能共同覆盖的那一部分。定义
\[
 Y=\int d(q-q_h)_+\,d\nu,\qquad
 R_X=\int\big[(\rho-d)q+d\min(q,q_h)\big]\,d\nu.
\]
在 \(d>0\) 上 \(q>0\)，故 \(q=A-l-c_r\)，\(q_h=[q-(l_h-l)]_+\)。于是
\[
 (q-q_h)_+=\min\{q,(l_h-l)_+\}.
\]
直接分解两个原量，
\[
 \boxed{\quad X=Y+R_X,\qquad L(\mathcal D)=Y+E_L,\quad}
 \tag{3}
\]
\[
 E_L=\int\left[(\chi-d)l_h+
       d\min(l_h,l)+d(l_h-l-q)_+\right]d\nu .
 \tag{4}
\]
每项都非负。三项依次是超出原匹配权的读取（包括未覆盖原正功及重复配对），删源前已有的基准差中仍存在的部分，和跨过原正部零点的过冲。\(R_X\) 只计原报告未匹配的正功和匹配后仍保留的原正功。这里取下降的正部，故 \(Y\) 是原正功中可归给这次下降的总量上界，若另处有增加，净降还会更小。这一诊断不改变后续 Hodge 原符号选择。

单点核对取 \(c_r=\rho=\chi=1\)。若 \(A=5,D=D_h=3\)，则 \(X=L=2\) 而 \(Y=0\)。若 \(A=D=3,D_h=0\)，则 \(X=2,L=3,Y=2\)。若 \(A=D=3,D_h=1\)，则 \(X=L=Y=2\)。三个数值例子只检验代数，没有构造 NS 历史。

## 4. 用真实解的估计缩小差额

单点反例不能直接说明真实好配对能维持这几种差额。事实上在[好配对 (5)](../outer-return-rigidity-20261225/proof.md) 及[原保留条件 (1)–(3)](../intermediate-ring-bound-20261225/proof.md) 下，记
\[
 e(t)=\|U_g-U\|_\infty,\qquad \int_a^T e(t)\,dt=o(S).
\]
由 \(\int \Pi_t\,d\mu=1\) 与有界覆盖，(4) 中间项至多 \(\int d e\,d\nu=o(S)\)。在每个好配对的整个 \(V_{ij}\times P\) 上有
\[
 F=(A-c_r)\Pi_t-\tfrac14|\partial_zW|^2
 \ \ge\ c_0'\kappa M_i^2 m_P/|P|,\qquad
 \Pi_t\le C m_P/|P|,\qquad \kappa rM_i\asymp1 .
\]
故 \(F/\Pi_t\ge c_1 M_i/r\)，\(\Pi_t>0\)。由[空间截断 (K4)–(K5)](../intermediate-ring-bound-20261225/ring.md)、\(M_k\asymp M_i\) 和实际速度界，
\[
 l\le e(t),\qquad l_h\le C_1 M_i/r+C_2 e(t),\qquad
 q\ge A-c_r-l\ge c_1 M_i/r-e(t).
\]
常数与报告无关，可依固定参数。于是对某个固定 \(0<\eta\le1\)，
\[
 q\ge\eta l_h-C_3 e(t),\qquad
 (q-q_h)_+\ge\eta l_h-C_4 e(t)
 \quad\text{在 }d>0\text{ 上}.
\]
最后一步用第 3 节的取小公式。设 \(C_\chi=\max(1,\|\chi\|_\infty)\) 取统一上界，令
\[
 J_{\rm match}=\int\chi\rho l_h\,d\nu .
\]
在 \(\chi>0\) 的原段 \(J_k\) 上 \(M_i/r\le C\kappa M_k^2\)。不带覆盖权只取一次物理并集，利用[原段总长 (1)](../signed-low-rate-cells-20261225/proof.md) 和 \(\kappa Z\le B\)，有
\[
 \int_{\{\chi>0\}}l_h\,d\nu\le C\kappa\sum_k M_k^2|J_k|+C\int_a^T e(t)\,dt\le CB .
\]
由 \(\rho\chi/C_\chi\le d\le\sqrt{\rho\chi}\)，在上式并集上作一次 Cauchy–Schwarz 得
\[
 \boxed{\quad
 \frac{\eta}{C_\chi}J_{\rm match}-o(S)\le Y
 \le\int d l_h\,d\nu\le C\sqrt{B J_{\rm match}} .
 \quad} \tag{4a}
\]
因此 \(Y\) 占固定份额与 \(J_{\rm match}\) 占固定份额等价。即便越过零点的部分较大，也无法把匹配到的整笔同阶损失全部消掉。在 \(L(\mathcal D)\ge c_\beta B\) 的分支，这归结为按 \(\chi l_h\,d\nu/L(\mathcal D)\) 读取原报告权 \(\rho\)，判断其均值是否一致远离零。

另一个可直接检验的量是原好配对内的实际 \(F\) 正功下降，保留完整角向项与指定轴向项。逐点 \(F_h=F-l_h\Pi_t\)，从而
\[
 \mathcal I_{\mathcal D}\big(F-(F_h)_+\big)
 =\int\chi\min(F/\Pi_t,l_h)\,d\nu
 \ \ge\ \eta L(\mathcal D)-o(S)
\]
（可调小同一个 \(\eta\)）。右边若达固定份额，左边也达固定份额。这里的 \(F\) 只计指定轴向扣项，覆盖权仍是 \(\chi\)。缺口在从 \(\chi\) 到原报告 \(\rho\) 的匹配，以及从局部功到全前缀。不能把这份下降再加在 \(Y\) 上。

## 5. 可以传递到真实入口的量

[外伸稿 (1)](../outward-source-return-20261225/proof.md) 的关键量词是对子族一致。它允许把 (3) 中的 \(Y\) 单独送回真实入口。置
\[
 w=\frac{d(q-q_h)_+}{\chi l_h}
\]
并在分母零处取零，故 \(0\le w\le1\)。对原配对索引 \(\gamma\)（含半径、端点和两次访问）取一个数
\[
 \omega_\gamma=
 \frac{\int_{V_{ij}}\int_P w\,\Pi_t l_h\,dz\,dt}
      {\int_{V_{ij}}\int_P \Pi_t l_h\,dz\,dt}
\]
仍以零补零。这个数只乘整对，配对内不变。以 \(\mathcal I_\omega\) 表示加入该系数的原积分。Tonelli 换序给
\[
 \mathcal I_\omega(\Pi_t l_h)=Y,\qquad
 Y=\mathcal I_\omega\!\left(\Pi_t
       (\mathcal T\mathcal S(t,s)G(s))_+\right)+o(B).
 \tag{5}
\]
第二式将 \(\omega_\gamma=\int_0^1\mathbf1_{\{\omega_\gamma>u\}}du\) 代入。所有水平子族共用原有一致的 \(o(B)\) 界。这里 \(\mathcal T=N_{h_0}-N_{h_2}\)，\(\mathcal S\) 为真实漂移下的无源演化，\(s\) 为原入口。平均权只保存 (5) 所需的标量等式。不能在任意另一被积量上把 \(\omega_\gamma\) 换回 \(w(t,r,z)\)，也没有证明新的路径筛选、核平方或响应超额在这个权下依然满足相同数值界。此处允许事后读取整个报告。

## 6. 怎样判定下一步是否推进

冻结[原路径稿 (1)](../signed-reuse-20261225/proof.md) 中的一行有符号功 \(P_{\rm row}\)。无需改动它，恒有
\[
 X-|P_{\rm row}|=R_X+\big(L(\mathcal D)-P_{\rm row}\big)
                 -E_L-\big(|P_{\rm row}|-P_{\rm row}\big).
 \tag{6}
\]
若要逐项解释中间差，须保证取的是相应配对族、选择函数、入口和总符号，另计所有未经过该行的路径。若改用 (5) 中的新权，应重做同权比较，不能直接把旧行移入。

由[原核响应 (4)–(5)](../visit-transfer-20261226/response.md)，若在同一序列真能证明 \(\mathfrak E(1/864)\le B/200+o(B)\)，则
\[
 X-|P_{\rm row}|-\mathcal L_0-\tfrac{695}{729}\Sigma
 \ \ge\ \tfrac{13}{4800}S+\tfrac1{225}\mathcal G-o(B)
 \ \ge\ \tfrac{13}{4800}B-o(B).
 \tag{7}
\]
这是余量的**下界**。若另有严格小于 \(13/4800\) 的归一化上界，才在该分支矛盾。上式左边是代数差，在缺少相同权的分解时没有逐点剩余功的意义。若 \(R_X\) 与未覆盖路径仍允许同阶贡献，单独将这行功压到零也不够。

[配对稿 (M1)](match.md) 已在附加删源分支将匹配到的量推到 \(Y\ge cB\)。下一步应在 (5) 的同一权下将真实入口分成互斥的路径项，检验是否确有固定份额落在受测行。另追踪 (3) 的两类剩余，区分高层、低层其他半径、同一位置删源后留存。若连固定外带和删源损失前件都不满足，则应回到 (1) 分解，不能从空的配对族取得排除结论。
