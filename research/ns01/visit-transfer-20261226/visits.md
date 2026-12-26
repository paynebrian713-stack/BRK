# 用两次访问的余额估计整段接收输入的平方

接[逐时稿](proof.md)。本稿只比较原有符号功之后用到的**核前密度平方积分**。涡量路径、真实接收时刻、Hodge 差核、原正部选择、分母 \(V(t)\) 全部原样保留。不把中途的有符号读数挪到两次访问上。

## 1. 从原材料恢复的访问条件

固定一个[原时间组](../fixed-interval-returns-20261225/proof.md) \(Q\) 和二进档 \(R\le r<2R\)，只用当前极小接收族。[整个时间组](../outer-return-rigidity-20261225/proof.md) 由连续原段 \(J_l\) 构成且
\[
 \operatorname{osc}_Q\log V\le 4\int_Q|\mathcal N'|dt
              \le4C'_0 m\sqrt\kappa\le C_Q                        \tag{1}
\]
一致成立，\(m\) 为组内原段数，\(C_Q\) 可取与组无关的常数。

一项配对写作 \(p=(P,i_1,i_2)\)，其中 \(P=[z_-,z_+]\)，\(i_1<i_2\) 为两次实际访问的原段号。记
\[
 d\omega=dz_-dz_+/|P|^2,\qquad
 \int d\eta(p)=\int d\omega\sum_{(i_1,i_2)},\qquad
 \Lambda_Q=\min_{t\in Q}\Pi_t,\qquad m_P=\int_P\Lambda_Q dz>0 .
\]
对 [完整接收区间](../intermediate-ring-bound-20261225/proof.md) \(V_p=[s_{i_1},s_{i_2+1}]\subset Q\)，取统一常数
\[
 \begin{gathered}
 |V_p|\le C_V\kappa^2r^2,\qquad
 \int_P\Pi_t\,dz\le C_P m_P\quad(t\in V_p),\\
 \int\mathbf1_{V_p}(t)\mathbf1_P(z)d\eta(p)\le C_{\rm cov}.
 \end{gathered}                                                    \tag{2}
\]
第一项用原段数差有界及 \(\kappa rM_l\asymp1\)。第二项来自原好配对在整个 \(V_p\times P\) 上的 \(\Pi_t\le C m_P/|P|\)。第三项用同一 \(r,P\) 的配对时段不重叠及 \(c\kappa r\le |P|\le C\kappa r\) 的覆盖公式。\(d\eta\) 中没有再次乘 \(m_P\)。

由[原回访稿 (3)、(8)–(14)](../fixed-interval-returns-20261225/proof.md)，对 \(l=i_1,i_2\) 各有实际访问集合 \(\mathcal T_l(p)\subset J_l\)，
\[
                   M_l^2|\mathcal T_l(p)|\ge a_0>0 .
\]
在 \(s\in\mathcal T_l(p)\) 时，\(P\subset I\subset U\) 对应该时刻某个入选同格区间，且
\[
        \Delta(I)\ge\sigma\kappa M_l^2 |U|\sup_U\Pi_s,\qquad
        \Delta(I)\le\int_{I\cap F\cap C_j}q\Pi_s\,dz
                              \le\int_I U_-\Pi_s\,dz.             \tag{3}
\]
此处 \(U\) 作区间名时是旧小格，\(U_-\) 是实际向内速率。两端都用原有的强度门 \(\sigma\)。以下不在 \(V_p\setminus(\mathcal T_{i_1}\cup\mathcal T_{i_2})\) 要求 (3)。

## 2. 去重的两侧比较

令 \(D_R=4C_V\kappa^2R^2\)，对 \(Q\) 内时间集合 \(E\) 定义
\(E^{+}=\{s\in Q:\operatorname{dist}(s,E)\le D_R\}\)。把该档所有原稠密细格的并向两侧各扩 \(D_R\)，与 \([a,T]\) 相交，记为 \(\mathcal W_R\)。\(\mathcal W_R\) 用全报告的细格定义，不按 \(Q\) 另分。记
\[
          C_R(s,r)=\mathbf1_{\mathcal W_R}(s) C_*(s,r).
\]
下文只在 \(R\le r<2R\) 用这个记号。对几乎每个这样的固定 \(r\)，任一 \(Q\) 内可测 \(E\) 都有
\[
 \boxed{\quad \int_E a_*(t,r)dt
      \le\lambda_{\rm vis}\int_{E^+} C_R(s,r)ds,\qquad
 \lambda_{\rm vis}=\frac{C_w^2 C_{\rm cov}^2
                    C_\Gamma^4 C_P C_V}{2a_0\sigma C_m} .\quad}    \tag{4}
\]
\(C_\Gamma\) 是接收区 \(|\Gamma|\) 的统一上界。\(C_w\) 是下面投影的固定系数，包含若有的原格重复。

**接收侧。** 令 \(n(t,z)=\int\mathbf1_{V_p}(t)\mathbf1_P(z)d\eta(p)\)。由[投影定义 (9)](../exterior-pairing-20261225/phase.md)，原选择在零一之间，相对四次权有固定上界，固定 \(t,R\) 至多三格。故
\[
 \sum_k\theta_{t,R,k}\le C_w n(t,z),\qquad
       \sum_k\theta_{t,R,k}^2\le C_w^2 C_{\rm cov} n(t,z).
\]
第二步在投影合并以后作上界，没有假设不同配对密度彼此正交。令 \(E_0\) 为 \(E\) 中该档原稠密接收时间。按[逐时稿 (6) 前的恒等式](proof.md)，用 (2) 得
\[
 \int_E a_*dt
 \le\frac{C_w^2 C_{\rm cov} C_\Gamma^4}{C_m\kappa r^2}
      \int d\eta(p)\int_{E_0\cap V_p}\int_P\Pi_t\,dzdt
 \le\frac{C_w^2 C_{\rm cov} C_\Gamma^4 C_P C_V}{C_m}
                   \int_{\mathcal P_E}\kappa m_P\,d\eta(p),
                                                                    \tag{5}
\]
其中 \(\mathcal P_E=\{p:|E_0\cap V_p|>0\}\)。若一对在许多细格被读取，末式只计这一对一次。

**访问侧。** 对 \(p\in\mathcal P_E\)，整个 \(V_p\) 包含在 \(E^+\cap\mathcal W_R\)。置
\[
  b_E(s)=\int_{\mathcal P_E}\kappa m_P
       \sum_{l=i_1,i_2}M_l^2\mathbf1_{\mathcal T_l(p)}(s)d\eta(p).
\]
积分下界为 \(2a_0\int_{\mathcal P_E}\kappa m_P d\eta(p)\)。上界须按同一 \(s,r\) 计算。去掉原段端点后每时仅一个 \(J_l\)。按 (3) 将配对归入它所在的入选区间 \(I\)。在这一组内由覆盖界和 \(P\subset I\) 得
\[
 \int_{p\text{ 归入 }I}m_P\,d\eta(p)
       \le C_{\rm cov}\int_I\Lambda_Q\,dz
       \le C_{\rm cov}|U|\sup_U\Pi_s .
\]
不同入选区间内部互不重叠。故
\[
 b_E(s)\le \frac{C_{\rm cov}}{\sigma}\sum_{I\text{ 入选}}\Delta(I)
     \le\frac{C_{\rm cov}}{\sigma}\min(i,B_{\rm vol})
     \le\frac{C_{\rm cov}}{\sigma} C_* .
\]
最后一步用[逐时稿 (2)、(4)](proof.md)。合并上下界和 (5) 即得 (4)。选择各集合的可测代表，零测差异用切片与非负积分换序处理。此处没有先把一笔 \(\Delta(I)\) 分给每一对，再对配对数求和。

## 3. 一个可在实际时间轴上复核的系数

对本档、组和固定 \(r\)，取
\[
 \lambda(Q,r)=\sup_{J\subset Q\ {\rm 区间}}
       \frac{\int_J a_*(t,r)dt}{\int_{J^+} C_R(s,r)ds},
 \qquad 0/0:=0 .
\]
由 (4) 不会出现正数除以零。按[逐时稿 (5)](proof.md)，\(a_*\le\lambda_\partial C_R\) 在该档成立。定义 \(\lambda_{\rm loc}\) 为全报告所有 \(Q,R\) 及相应 \(r\) 上 \(\lambda(Q,r)\) 的本质上确界。积分对区间端点连续，可用可数稠密端点集和组端点验证，故
\[
             0\le\lambda_{\rm loc}\le\min(\lambda_\partial,\lambda_{\rm vis}).
                                                                    \tag{6}
\]
这里 \(\lambda_{\rm loc}\) 允许随报告改变。没有假定它不超过一。

(4) 的所有可测集合版本也能用 \(\lambda_{\rm loc}\)。先取紧集，扩张后的各连通分支是区间，因 \(D_R>0\) 且 \(Q\) 有限，只需有限个分支。取产生每一分支的原紧集部分的最小闭包区间。其扩张正好是该分支（在组端作截短），原区间所含需求至少为相应紧集部分的需求。对这些区间应用定义，扩张部分按并集只付一次。一般可测集用 \(a_*dt\) 的紧集内逼近，右侧用整个扩张集作上界。成立的最小统一系数也不能小于区间测试的上确界。这一精确性只针对所给的同组时间扩张比较，未构造新的 NS 路径或更换任何历史。
