# AH25／AH131–133 到 Hall 的精确接口：加权对偶与联合非重复义务

日期：2026-11-28（Asia/Shanghai）。初始 Git 基准：`48ad2bdce3cf7c3834b2283cb7349778edebbfc0`；整合基准：`00733cfeeb7c504326a3a29093bd8521d534f686`。接续 [有限 Hall 容量](finite-hall-capacity-20261128.md)、[AH131–133 work 接口复核](ah131-133-work-ownership-audit.md)、[AH25 work 回拉](ah25-pair-work-binding-20261128.md) 与 [真实二次查询的自伴距离](native-quadratic-distance-20261128.md)。

本篇只做两件事：

1. 把 finite-union Hall cuts 改写成一个对所有非负记录权重成立的精确加权对偶不等式；
2. 将 AH25、AH131–133 的实际 pair work／spectral work 逐项放入该接口，确定哪些对象已经取得、哪些对象仍不足以定义共同 payment regions。

结果为手工解析证明与来源绑定审查；未 Lean 认证、未 core-bound，不结清 NS、Gate P、Ξ 或 BRK 根债务。

## 1. 加权 Hall 对偶定理

令 \((X,\mathcal A,\mu)\) 为有限测度空间，\(I\) 为有限指标集，\(E_i\in\mathcal A\)，需求 \(d_i\ge0\)，并固定 \(\eta\ge0\)。约定空集上的最大值为零。

**定理 1（weighted max-support duality）。** 下列两项等价：

\[
\mu\!\left(\bigcup_{i\in J}E_i\right)
\ge
\eta\sum_{i\in J}d_i
\qquad
\text{对每个 }J\subset I;
\tag{1}
\]

\[
\boxed{
\int_X
\max_{i\in I}
\bigl(\lambda_i\mathbf 1_{E_i}(x)\bigr)
\,d\mu(x)
\ge
\eta\sum_{i\in I}\lambda_i d_i
\qquad
\text{对每个 }\lambda_i\ge0.
}
\tag{2}
\]

这里(2)没有引入新的更强消费者；它与所有 finite Hall cuts 完全等价。

**证明。** 若(2)成立，对给定 \(J\) 取 \(\lambda_i=\mathbf 1_{\{i\in J\}}\)，立即得到(1)。

反之，设(1)成立。对任意 \(\lambda_i\ge0\)，层析公式给

\[
\begin{aligned}
\int_X\max_i(\lambda_i\mathbf1_{E_i})\,d\mu
&=
\int_0^\infty
\mu\!\left(
\bigcup_{\{i:\lambda_i>t\}}E_i
\right)dt\\
&\ge
\eta
\int_0^\infty
\sum_{\{i:\lambda_i>t\}}d_i\,dt\\
&=
\eta\sum_i\lambda_i d_i.
\end{aligned}
\]

有限指标集使全部层析步骤直接合法。证毕。

## 2. 与 fractional／disjoint payment 的关系

若 \(X\) 另为无原子空间，则由既有有限 Hall allocation 定理，(1)–(2)还等价于存在两两不交的可测集

\[
F_i\subset E_i,
\qquad
\mu(F_i)=\eta d_i.
\tag{3}
\]

它们也等价于存在可测 fractional payments \(a_i:X\to[0,1]\)，满足

\[
a_i=0\ \text{于 }X\setminus E_i,\qquad
\sum_i a_i\le1\ \text{几乎处处},\qquad
\int_Xa_i\,d\mu=\eta d_i.
\tag{4}
\]

(3) 给出(4)，只需取 \(a_i=\mathbf1_{F_i}\)。反过来，由(4)，对任意非负 \(\lambda_i\)，

\[
\eta\sum_i\lambda_i d_i
=
\int_X\sum_i\lambda_i a_i\,d\mu
\le
\int_X
\max_i(\lambda_i\mathbf1_{E_i})
\sum_i a_i\,d\mu
\le
\int_X\max_i(\lambda_i\mathbf1_{E_i})\,d\mu,
\]

故(2)成立，再由定理 1 与无原子 Hall allocation 得(3)。

因此，若要把一族 record work densities 当作支付，真正需要的是联合容量 \(\sum_i a_i\le1\) 或其完全等价的 weighted max-support inequality；逐记录有一个正积分只支付 singleton cuts。

## 3. 单记录 work floor 为什么仍不够

设每个记录有非负密度 \(g_i\)，支撑于 \(E_i\)，且

\[
0\le g_i\le1,\qquad
\int_Xg_i\,d\mu\ge\eta d_i.
\tag{5}
\]

(5) 只推出 \(\mu(E_i)\ge\eta d_i\)。若同一小区域被许多 \(g_i\) 重复使用，\(\sum_i g_i\) 可以任意大，(2)可以失败。即使 \(g_i\) 来自一个 signed work pairing 的绝对值或 total variation，也没有自动得到 joint nonduplication；取绝对值还改变了原来的 cancellation-sensitive consumer。

这精确解释了“每条记录有 provenance／work”与“所有有限记录族有 Hall margin”之间的差别。前者是 singleton statement，后者是对全部非负权重同时成立的 joint statement。

## 4. AH25 已经支付什么

AH25 及其两份接入工件已经给出：

- 同一物理父轨迹上的 finite-energy quadratic pair \(v(r)\otimes v(r)\)；
- one-sided Oseen two-copy 回拉；
- 对固定实际测试的有界 signed quadratic query；
- self-similar chart 到物理 chart 的条件换元、时间 Jacobian 与尺度成本；
- 固定 native catalogue 下，真实 quadratic pairs 可见的自伴 minimax 距离。

这些结果把“pair provenance”从口号变成了类型正确的单记录 signed functional。它们仍未给出：

- 一个跨记录共同的有限正测度 \(\mu_P\)；
- 每条 quotient record 的可测 payment region \(E_r\)；
- signed query 到非负 fractional payment \(a_r\) 的 canonical 转换；
- 对有限记录族同时成立的 \(\sum_ra_r\le1\) 或(2)。

因此 AH25 回拉本身不是 Hall carrier construction。自伴距离 \(\mathfrak b_{\rm quad}\) 控制一个查询能否由固定 native catalogue 统一逼近；它不控制不同记录是否重复消费同一父预算。

## 5. AH131 的实际 best transport 与 work/address split

来源边界：REC-AH-04B 原件 SHA-256 为 `f5590c432330c6acf4f132a19b6cc724fbd5a1a75fbb527ac690e423d36ccbfc`。另从源线程 `6a85c9e9-3f40-83ea-846f-6ab2764c0f65` 取得 AH131 回复前 20,000 字符（23,432 UTF-8 字节，SHA-256 `1a1abb6fd3fb46c4e904a90625206acc4482c2b8b0bd99ffe9ccaf53a18122c7`，工具标记 truncated）。下述(6)–(8)及 moving-annulus 定义均位于已取得前缀；不声称 AH131 完整回复已经恢复。

从恢复卡及本地取得的 AH131 原回复，实际对象为

\[
V_n=Z_n+c_n,\qquad
Q_n=P\nabla\!\cdot(V_n\otimes V_n),
\]

并在 Gaussian source space 的每个 smooth slice 取 minimum-norm best transport

\[
d_n^*(\tau)\in
\operatorname*{argmin}_{d}
\|Q_n-d\cdot\nabla V_n\|_{L^2(\gamma)},
\qquad
R_n^{\rm src}=Q_n-d_n^*\cdot\nabla V_n.
\tag{6}
\]

随后 corner 分解为 signed residual pair work 与 address flux：

\[
\mathfrak W_{n,R}^{BF}
=
2\rho_n\int_0^{\delta_n}
\langle R_n^{\rm src},G_{\Theta_n}\chi_RZ_n\rangle\,d\tau,
\tag{7}
\]

\[
\mathfrak A_{n,R}^{addr}
=
-\rho_n\int_0^{\delta_n}
(d_n^*-c_n)\cdot
\left[\int|Z_n|^2\nabla(G_{\Theta_n}\chi_R)\right]d\tau.
\tag{8}
\]

PAIR-RICH 给某个 moving radius 上 \(|\mathfrak W_{n,R}^{BF}|\gtrsim1\)，并推出单记录 residual action 下界；ADDRESS-RICH 则迁入 address／holonomy 腿。

(6)–(8)解决了 owner 与纯 transport 的类型分离，但仍是每条记录自己的 signed scalar work。moving annular label 的存在不定义跨记录共同 \(E_r\)，更不证明不同 annuli／charts／queries 的物理支付不重复。

## 6. AH132 的 positive work variation 仍是 recordwise currency

AH132 不再用 raw source norm，而定义每条记录、每个 adapted Hermite degree 的 positive work variation

\[
p_{n,m}
=
2\rho_n\int_0^{\delta_n}
\left|
\operatorname{Re}
\left\langle
P_m^{\Theta_n}R_n^{\rm src},
P_m^{\Theta_n}Z_n
\right\rangle
\right|d\tau,
\qquad
\sum_mp_{n,m}\ge w_*>0.
\tag{9}
\]

AH133 随后明确修正：实际 corner work 使用的是 \(\chi_{R_n}Z_n\)，不是裸 \(Z_n\)；moving cutoff 与 Hermite projector 会混合 degree。因此(9)记录的是 AH132 的 recovered work currency，接入实际查询时还须使用 AH133 的 cutoff／projector adapter。该修正不提供跨记录 joint capacity。

(9) 是合法的 singleton positive currency，但还不是(4)中的 joint fractional payment，原因有四个：

1. \(P_m^{\Theta_n}\)、Gaussian center、collision clock 与 physical chart 均依记录而变；
2. 时间已经在每条记录内部取 total variation，跨记录 cancellation 与重复使用信息被抹去；
3. \(\sum_mp_{n,m}\ge w_*\) 没有提供一个共同有限 measure space 上的 pointwise capacity；
4. source dual action可随 collision layer 发散，不能未经证明地绑定为同一有限父耗散预算。

Gaussian cutoff 容量估计支付单记录实际测试态的条件上界；AH133 支付条件 endpoint response 分叉。两者都没有补上跨记录 weighted max-support inequality。

## 7. 当前最小 adapter

对同一实际父历史 \(P\)，Hall 主轨现在只需要、也至少需要下列对象：

1. **COMMON BASE：**一个由父历史定义的有限无原子测度空间 \((X_P,\mu_P)\)，而不是每条记录各自的 Gaussian／Hermite 账本；
2. **RECORD MAP：**每个 authorized source-quotient record \(r\) 给出可测 \(E_r\subset X_P\)，并在合法 replay 下保持记录对应；
3. **DEMAND BINDING：**
   \[
   d_r=c_0\Xi(r)^{-1};
   \]
4. **JOINT CERTIFICATE：**存在统一 \(\eta_0>0\)，使对每个有限记录族 \(\mathcal F\) 和所有 \(\lambda_r\ge0\)，
   \[
   \boxed{
   \int_{X_P}
   \max_{r\in\mathcal F}
   \bigl(\lambda_r\mathbf1_{E_r}\bigr)
   \,d\mu_P
   \ge
   \eta_0c_0
   \sum_{r\in\mathcal F}
   \lambda_r\Xi(r)^{-1}.
   }
   \tag{10}
   \]
5. **GROWTH：**存在有限子族 \(\mathcal F_N\) 使
   \[
   \sum_{r\in\mathcal F_N}\Xi(r)^{-1}\to\infty.
   \]

(10) 与 uniform finite Hall margin 等价，不是额外加强。若实际 work 更自然地产生 densities \(a_r\)，则证明 \(\sum_{r\in\mathcal F}a_r\le1\) 与 \(\int a_r\ge\eta_0c_0\Xi(r)^{-1}\) 即可。

反方向的真实 Hall-margin-collapse 也必须在同一个 \(X_P,\mu_P\) 与完整 record map 上构造；仅让各记录的 Hermite degree、moving annulus 或 query label 重合，不构成物理重复支付的证明。

## 8. BRK 与证据边界

本轮回读 BRK research `NS_INTERACTION_DEV_V01`：

- contract 为 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`；
- head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；
- joint-budget 仍为 unknown singleton，无证书边、无 settlement；
- mathematical bound mapping 为 not-established；
- general sharing or measure overlap 为 not-supported；
- real dynamics、infinite scale 与 cross-component object binding 均未建立。

这些回执与(10)概念相邻，但没有 BRK transport/binding，不能把本篇 theorem 记作债务支付。

## 9. 结论与下一项

\[
\boxed{
\begin{array}{c}
\text{finite Hall cuts}
\\[1mm]\Longleftrightarrow\\[-1mm]
\text{weighted max-support inequality (10)}
\\[1mm]\Longleftrightarrow\\[-1mm]
\text{joint fractional nonduplication on every finite family}.
\end{array}}
\]

AH25 已支付单记录 pair provenance；AH131 已支付 work/address 类型分离；AH132 已支付 recordwise positive work variation。它们共同仍未定义 common parent carrier，也未支付 joint nonduplication。

当前执行子目标可精确写为：

\[
\texttt{XI-FIRST-SINGULAR-HALL-DUAL-01}.
\]

它隶属于既有 \(\texttt{XI-FIRST-SINGULAR-HALL-MARGIN-01}\)，成功标准是对 actual source quotient／payment regions 证明(10)，或在完整同父首次奇异约束下构造(10)失败的真实 Hall-margin-collapse。没有 common base、record map 与 demand binding 时，不再把新的单记录 work floor 记为 fresh-carrier 进展。