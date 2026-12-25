# 同一条历史上固定轴段的反复正余额与间隔代价

2026-12-25，NS-01。基准 [4ce6536](https://github.com/paynebrian713-stack/BRK/commit/4ce6536df649132d22c97e2713621596fb0b0194)。[概要](README.md) · [跨段接收估计](common.md) · [有限复算](check.py)。本稿为探索性解析候选，依赖的前稿及新证明均待独立复核。

## 1. 结论的范围和原始输入

全空间、黏性一、无外力，三维光滑有限能量轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设 \(T_*\) 为有限首次奇异时刻，固定 \(0<a<T_*\)，取非零旋流。记
\[
 \begin{gathered}
 f=u^\theta,\quad d\mu=r\,dr\,dz,\quad V=\int f^4d\mu,\quad
 W=f^2/\sqrt V,\quad \Pi_t=W^2,\quad d\pi_t=\Pi_t d\mu,\quad
 X=\|\nabla W\|_{2,\mu},\qquad \mathcal N=\tfrac14\log(V/V(a)),\\
 S=\log\frac{T_*-a}{T_*-T},\quad \mathcal G=\int_a^T X^2dt,\quad B=S+\mathcal G,\quad
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\\
 Z=1+\int_a^T M^2dt,\qquad \kappa=B/(B+Z),\qquad L_\kappa=\log(e/\kappa).
 \end{gathered}
\]
取[前稿](../signed-low-rate-cells-20261225/proof.md)的报告列 \(\mathcal N(T)\ge(1/8-o(1))S\)。四次恒等式可对照 [Shahmurov v1 §3](https://arxiv.org/html/2610.24142v1#S3)。在原来的每块 \(I_n=[T_*-h_n,T_*-h_n/4)\)，\(h_n=(T_*-a)4^{-n}\)，沿用 [#414](../paired-production-review-20261214/renewal.md) 的真实子午漂移、高旋流源及从纪录 \(q_n\) 零入口生成的标签。记
\[
 v=\min(-u^r,-rU_g),\qquad q=[v/r-1/r^2]_+.
\]
后文 \(q\) 为净压缩率的正部，完整符号仍用 \(v/r-1/r^2\)。

按[原始时间划分 (A1)](../joint-compression-action-20261225/variation.md)取 \(J_i=[s_i,s_{i+1}]\)，\(s_0=a,\ M_i=M(s_i),\ s_{i+1}=s_i+c_0/M_i^2\)，末段截到 \(T\)。去掉分段端点零测集。若再按 \(I_n\)、标签及 \(\int|\mathcal N'|\) 细分，仍用原段 \(M_i\)。令 \(R_i=1/(M_i\sqrt\kappa)\)，在 \(J_i\) 上简写 \(R=R_i\)。固定前稿全部参数，包括 \(K\ge1,\eta\) 及所有小常数。

### 本次只检查一个条件分支

在同一列或其子列上，假设
\[
 \boxed{\qquad \kappa\to0,\qquad
  \sum_i D_i\ge d B,\quad d>0\ \text{固定}.\qquad} \tag{1}
\]
\(D_i\) 为前稿低层余额 \(\mathfrak D_{\rm lo}\) 在 \(J_i\) 的贡献，亦可只计其中预先指定的可测子族。特别可只计 \(r\ge 2R/\sqrt\sigma\) 的部分。未推断 (1) 必然成立。前稿 (3) 是高层正功和低层余额之和的必要下界，低层可能不足。

回忆[前稿 (6)–(13)](../signed-low-rate-cells-20261225/proof.md)。每一 \(t,r\) 上有不交的小格 \(U\)，长度 \(\ell\)，每个入选格中有区间 \(I\subset U\)。在大格 \(j\) 记 \(C_j=K_j\cap\mathcal C_0,\ H_j=C_j\setminus F\)，其中 \(F\) 是经前稿时间与速率检验的低层点。记 \(A_I=I\cap F\cap C_j\)。前稿辅助函数 \(y\) 在闭集 \(K_j\) 上为零。取 \(\alpha=1/4\)。对 \(I'\subset I\) 的两端都在 \(K_j\) 的情形，前稿分部积分给
\[
 \begin{split}
 \Delta(I')&=\int_{I'}[(g/r^2-\mathbf1_{H_j}q)\Pi_t-\alpha|\partial_z W|^2]dz\\
 &=\int_{A_I\cap I'}q\Pi_tdz-\int_{I'}\mathcal P_j dz,\qquad
 \mathcal P_j=n_j^*\Pi_t+\alpha|D_jW|^2\ge0 .
 \end{split}\tag{2}
\]
这里 \(g\le rv-1/2\)，\(n_j^*\) 是前稿未被端点检验耗掉的反向及缺额余量，\(D_jW=\partial_z W+yW/(\alpha r)\)。所有门、反向流和平方均按实际终端时刻计算。\(D_i=\int_{J_i}\int\sum_I\Delta(I)\,r\,drdt\)。
若 \(P_U=\sup_U\Pi_t\)，由前稿给
\[
 \begin{gathered}
 0<\sigma\ell P_U/R^2\le\Delta(I)\le\int_{A_I}q\Pi_tdz,\quad
 q|_{A_I}\le K/R^2,\qquad r/R\ge b/K,\quad \kappa r M_i\le2/b,\\
 c_1 R^2/r\le\ell\le C_1 R^2/r .
 \end{gathered} \tag{3}
\]
最后一行来自前稿 (5) 及小格等分。确实 \(w\ge w_0\) 时原格长 \(L_0\asymp R\)，再与 \(D_0R^2/r\) 取小并按 \(\rho R\) 等分。因 \(r/R\ge b/K\)，所得 \(\ell\asymp R^2/r\)。常数统一，允许依赖固定参数和 \(d\)。

### 推导出的必要行为

存在至少 \(cZ/m\) 个互不重叠的时间区间 \(Q\)，各由
\(m=\lfloor\delta/\sqrt\kappa\rfloor\) 个连续完整 \(J_i\) 组成，其中 \(\delta>0\) 充分小且固定。同一 \(Q\) 内不换 \(I_n\) 或标签。每个 \(Q\) 中存在正测度的固定半径及固定轴段 \(P=[z_-,z_+]\)，在至少
\[
                    c m/L_\kappa \tag{4}
\]
个不同原段内回访。每次回访都占该原段的固定正比例时间，期间同一个 \(P\) 在 (2) 中有正余额。甚至可以在这些回访之间共用一份贯穿整个 \(Q\) 的接收密度，只减少正项，费用全留。两端点是原同格接触集内重新选出的子区间端点，不宣称它们总是前两轮某一个点位的最短首达端点。

可从中选出多对时间不交的回访，单对相距至多 \(C L_\kappa\) 个原段。有正余额和中间始终为正是两个问题。第 5 节给出对实际间隔的分账。

## 2. 选时间区间时把空档也计入

由 (3)，\(D_i\le K c_0\kappa\)。沿 (1) 有 \(B\asymp\kappa Z\)，\(Z\to\infty\)。用[前稿时间稿 §5](../signed-low-rate-cells-20261225/duration.md)及原段计数，
\[
 \#\{i\}\le C Z,\quad \int_a^T X^2\le C\kappa Z,\quad
 \int_a^T|\mathcal N'|\le C\sqrt\kappa Z,\qquad
 \sum_{i>0}\log_+(M_{i-1}/M_i)\le C Z .
 \tag{5}
\]
最后一项由 \(M_i\le2M_{i-1}\) 和对数比望远镜求和，末个起点至少为 \((T_*-a)^{-1/2}\)。

依次将 \(m\) 个原段分为一组。舍去第一组、最后不足整组的部分，以及内部跨过 \(t_n\) 或本块标签起点的组。因分界数 \(O(1+S)\)，损失至多 \(C(1+S)m\kappa=o(B)\)。每个组多看前一原段，所得 \(Q^+\) 重叠次数至多二。由 (5)，违反[共同密度引理 (C2)](common.md)的组数至多 \(CZ/(C_0 m)\)。先选 \(C_0\) 大，令这些组的损失至多 \(dB/8\)。再舍去 \(\sum_{J_i\subset Q}D_i<d_1m\kappa\) 的组，选 \(d_1>0\) 小，费用至多 \(dB/8\)。常数的选取与 \(\delta\) 无关。

下文固定 \(\epsilon>0\) 小到 \(Kc_0\epsilon\le d_1/8\)。取[共同密度引理](common.md)的 \(\delta\) 并进一步减小，使 \(C_0m\sqrt\kappa<\eta/32\)。这样组内即使有额外变差切点也不影响原段起点和 \(M_i\)，以下只按原段计数。所剩组至少 \(cZ/m\) 个，每个都满足
\[
 \sum_{J_i\subset Q}D_i\ge d_1m\kappa,\qquad
 \Lambda_Q=\min_{v\in Q}\Pi_v,\qquad
 \int(\Pi_t-\Lambda_Q)d\mu\le\epsilon\quad(t\in Q).
 \tag{6}
\]
各组独立取最小密度，不把不同组的最小值接成全历史的一份密度。

## 3. 削减正项，保留负项，然后找可共用的端点

在 (2) 中只把第一项的 \(\Pi_t\) 换成 \(\Lambda_Q\)，保留原 \(\mathcal P_j\)，记结果为 \(\Delta^-(I')\)。这是实际余额的下界，绝非将整个方程换成静态的解。由所有 \(I\) 在每根线上不交，
\[
 \int_{J_i}\!\!\int\sum_I[\Delta(I)-\Delta^-(I)]\,r\,drdt
 \le K\kappa M_i^2\int_{J_i}\!\!\int(\Pi_t-\Lambda_Q)d\mu dt
 \le Kc_0\epsilon\kappa .
 \tag{7}
\]
原来若把概率误差逐段直接与 \(\kappa\) 比较，会漏掉低层正项自身有 \(\kappa M_i^2\) 这个系数。负项可大，不对其作同样的近似。

去掉 \(\Delta^-(I)<\Delta(I)/2\) 的区间，按 (7) 去掉的原余额至多 \(d_1m\kappa/4\)。其余每个 \(I\) 令 \(p_0=\ell P_U\)，有
\[
 \Delta^-(I)\ge \frac{\sigma p_0}{2R^2},\qquad
 \int_{A_I}\Lambda_Qdz\ge\frac{\sigma p_0}{2K}.
\]
令 \(a_*=\sigma/(16K)\)。按轴向次序取 \(A_I\) 中最左与最右各 \(a_*p_0\) 份 \(\Lambda_Qdz\) 质量，记为 \(A_-,A_+\)。密度无原子且至多为 \(P_U\)，故两者长度各至少 \(a_*\ell\)。对任意 \(z_-\in A_-,z_+\in A_+\)，固定 \(P=[z_-,z_+]\)，有
\[
 6a_*\ell\le |P|\le\ell,\quad
 6a_*p_0\le \Lambda_r(P):=\int_P\Lambda_Q(r,z)dz\le p_0 .
 \tag{8}
\]
因 \(A_\pm\subset K_j\)，(2) 对 \(P\) 无新的边界项。截掉的两端在 \(A_I\) 中的共同正项至多 \(2a_*Kp_0/R^2\)，所以
\[
 \begin{split}
 \Delta(P)\ge\Delta^-(P)
 &\ge\int_{A_I\cap P}q\Lambda_Qdz-\int_I\mathcal P_j dz\\
 &\ge 3\sigma p_0/(8R^2).
 \end{split}\tag{9}
\]
即使整段 \(I\) 已付的费用一项不返还，仍有此式。单次取交集却没有这项保证。

取 \(\beta=1/2\)。若 (1) 只计算 \(r\ge2R/\sqrt\sigma\) 的那部分，可取 \(\beta=1\)。因 \(g\le rv-1/2\)，后一情形再扣半份角向黏性至多花 \(\sigma p_0/(8R^2)\)。在所有这些端点对上均得
\[
 \int_P\left[(v/r-\beta/r^2)\Pi_t-\alpha|\partial_zW(t)|^2\right]dz
 \ \ge\ \frac{\sigma}{4R^2}\Lambda_r(P).
 \tag{10}
\]
还可在左侧扣掉 (2) 的其他正项。这里 \(\beta=1/2\) 的局部读数不能直接当作扣完整角向黏性的功。原完整恒等式中另外半份已经用于四向估计。

## 4. 同一对端点能在几个时间段出现

令 \(d\omega=dz_-dz_+/(z_+-z_-)^2\)，只取 \(z_-<z_+\)。每组 \(Q\) 上用测度
\(d\nu_Q=r\,dr\,\Lambda_r(P)d\omega\)。依 (3)、(8)，可用的端点对必有
\[
 c_2 R_i^2/r\le |P|\le C_2 R_i^2/r,\qquad
 c_3\kappa r\le |P|\le C_3 r .
 \tag{11}
\]
后一项用了 \(b/K\le r/R_i\le 2/(b\sqrt\kappa)\)。对任一 \(z\)，含 \(z\) 的区间有
\[
 \int_{\{z\in P,\ l\le|P|\le u\}}d\omega
 =\int_l^u \frac{dh}{h}=\log(u/l).
 \tag{12}
\]
因此按 (11) 第一档对单个 \(i\) 可用的全部端点对有 \(\nu_Q\) 质量至多 \(C\)，按第二档整组至多 \(C L_\kappa\)。使用了 \(\int\Lambda_Qd\mu\le1\)。所有区间和端点族可按可测的轴向积分与分位点选取，零测边界以完备化处理。

令 \(\mathcal T_i(r,P)\subset J_i\) 为该对端点落入上节同一 \(I\) 的 \(A_-\times A_+\) 的时刻集。令 \(a_i(r,P)=M_i^2|\mathcal T_i|\le c_0\)。每个合格 \(I\) 的端点对族有 \(\omega\) 质量至少 \(a_*^2\)，同时 \(\Lambda_r(P)\ge6a_*p_0\) 和 \(\Delta(I)\le Kp_0/R_i^2\)。因每一时刻不同 \(I\) 给出的端点族不交，换序得
\[
 \int\sum_{i\subset Q}a_i\,d\nu_Q
 \ \ge\ \frac{6a_*^3}{K\kappa}
       \int_Q\int\sum_{I\ {\rm 未删}}\Delta(I)\,r\,drdt
 \ \ge\ c_4 m .
 \tag{13}
\]
下标 \(i\subset Q\) 指 \(J_i\subset Q\)。只把 \(a_i\ge a_0\) 的访问算作一次有效回访。由单段质量界，选固定 \(a_0>0\) 小可使损失不超过 \(c_4m/4\)。令 \(n(r,P)\) 为有效回访段数，则 \(\int n\,d\nu_Q\ge c_5m\)。依整组质量界，再去掉 \(n<c_6m/L_\kappa\) 的端点对，取小 \(c_6\) 后余下的族 \(\mathcal R_Q\) 满足
\[
 n\ge c_6m/L_\kappa,\qquad
 \int_{\mathcal R_Q}n\,d\nu_Q\ge c_7m,\qquad
 \nu_Q(\mathcal R_Q)\ge c_7 .
 \tag{14}
\]
这给出 (4)。每次在同一段 \(P\) 内累计 (10) 右侧至少
\((\sigma a_0/4)\kappa\Lambda_r(P)\)。允许同一对端点在不同时间来自不同的原格。所选时刻集可以不连续。

**何时能去掉对数。** 若在 (1) 中只计 \(r/R_i\) 落在固定正有限带 \([d_1',d_2']\) 的贡献，(11) 的第二档可缩至 \([c r,Cr]\)。若只计 \(\kappa r M_i\) 落在这样的固定带内，则可缩至 \([c\kappa r,C\kappa r]\)。在任一假设下，(12) 的整组上界为常数，(4)、(14) 及下节的 \(L_\kappa\) 都可换成一。不能在没有固定份额假设时，直接从一组越来越多的带中挑出固定正比例的一带。

## 5. 两次回访之间是否一直有正功

对每个 \((r,P)\in\mathcal R_Q\)，把有效回访序号依次两两配对，第一个与第二个、第三个与第四个，余下一个可舍。因 \(m/L_\kappa\to\infty\) 且这些配对的序号距离总和至多 \(m\)，去掉序号距离大于 \(8L_\kappa/c_6\) 的对后，至少还留下 \(n/8\) 对。每一对 \(i<j\) 之间没有别的有效回访序号，但可以有完整空档。对同一 \((r,P)\)，各对对应的时间区间 \(V_{ij}=[s_i,s_{j+1}]\) 两两不交至多共享端点。

定义实际局部读数和非负费用
\[
 F_\beta=(v/r-\beta/r^2)\Pi_t-\alpha|\partial_z W|^2,\qquad
 C_\beta=(\beta/r^2-v/r)_+\Pi_t+\alpha|\partial_z W|^2.
\]
令 \(A_{ij}=\mathcal T_i\cup\mathcal T_j\)。由 (10)、\(a_i,a_j\ge a_0\)，整对满足
\[
 \boxed{\quad
 \int_{V_{ij}}\int_P F_\beta dzdt+
 \int_{V_{ij}\setminus A_{ij}}\int_P C_\beta dzdt
 \ge c_8\kappa\Lambda_r(P),\qquad c_8=\sigma a_0/2 .
 \quad}\tag{15}
\]
具体地，两个访问时刻集上总和至少为右端，在其余时刻 \(F_\beta\ge-C_\beta\)。因此若整段保留的有符号读数小于右端一半，两个访问集以外就已有至少右端一半的反向或耗散费用。它可以发生在访问所在原段的其他时刻。该判据不要求整个间隔逐时为正。

还需处理同一物理点被多组端点同时读取。令
\[
 W_+(t,r,z)=\sum_{Q}\int_{\mathcal R_Q(r)}
       \sum_{(i,j)}\mathbf1_{V_{ij}}(t)\mathbf1_P(z)\,d\omega ,
\]
其中 \(\mathcal R_Q(r)\) 是相应半径的端点族。定义 \(W_-\) 时将时间改为 \(V_{ij}\setminus A_{ij}\)。对固定的 \(t,r,z\)，因组不交、同一端点对的各配对不交和 (12)，
\(0\le W_-\le W_+\le C_9 L_\kappa\)。令 \(\omega_\pm=W_\pm/(C_9L_\kappa)\)。对 (15) 以 \(r\,dr\,d\omega\) 积分，右侧已含 \(\Lambda_r(P)\)，因此只形成一次 \(\nu_Q\)。按 (14) 及时间组数，
\[
 \boxed{\quad
 \int_a^T\int(\omega_+ F_\beta+\omega_- C_\beta)d\mu dt
 \ge c_{10}\, B/L_\kappa,\qquad 0\le\omega_-\le\omega_+\le1 .
 \quad}\tag{16}
\]
这里 \(\kappa Z=(1-\kappa)B\)。左侧可以逐点合并为
\[
 \omega_+(v/r-\beta/r^2)_+\Pi_t-(\omega_+-\omega_-)C_\beta .
\]
这说明空档只撤回局部下界中尚未保证的一部分负读数。同一份耗散没有变成额外资源。也可只取 (15) 中未保住一半有符号读数的配对。若这些对的 \(\nu_Q\) 加权总数至少为 \(cZ\)，则按相同换序，单独的空档费用按至多一的权重累计至少为 \(c'B/L_\kappa\)。若是固定带分支，该量级提高到 \(B\)。

## 6. 与原问题之间仍差什么

(9) 保留了实际支付的负项，(14) 排除了所有有效轴段每次都完全换掉的情形。它不证明同一流体质点回返，不认定每个原段都要出现正功，也没有锁定某批出生源。一个 \(Q\) 内的标签相同，构成该标签的后来源仍可更新。

(16) 分出了实际间隔能留下多少、抵消需落在哪里。\(C_\beta\) 包含原有角向、反向和梯度成分，不可再次加到[前稿 (3)](../signed-low-rate-cells-20261225/proof.md)的右侧。即使固定带上必须有 \(B\) 量级的费用，仍须证明它超出了原来已经容许的部分，或被独立的有限预算控制。

下一步直接检查失败配对的空档中，多少费用来自真实反向流，多少仅来自已有角向黏性和梯度。高源标签与真实场的差在全部前缀为 \(o(S)\)，但一般带下不能自动视为 \(o(B/L_\kappa)\)。应优先核对固定带的 \(B\) 量级，并在一般带保留该误差。若大部分配对本身保有正读数，下一项转为同一轴段持续向内速度和真实子午输运怎样同时成立。
