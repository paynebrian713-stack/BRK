# 直接向原预算核对密集接收

2026-12-26 · NS-01 · [入口](split.md) · [接收量定义](test.md) · [分支合计](consequences.md)

这里只处理原报告中的非负量，不要求某一端的 \(E\) 有上限。核心是用原低层余额的精确位置，避免把配对内未被原低层选中的全部接收都视为可单独结算。

## 1. 点位上的余额

固定同一平移和全部原选择。按[同格稿 (7)–(9)](../signed-low-rate-cells-20261225/proof.md) 及[分解稿 (1)](../route-audit-20261226/coverage.md)，令
\[
 a_{\rm lo}(t,r)=\sum_{I\ {\rm 最终保留}}\Delta_I
                 =\int\rho_{\rm lo}q\Pi_t\,dz,\qquad
 i=\int U_-\Pi_t\,dz,\quad o=\int U_+\Pi_t\,dz .
\]
沿用[未用额 (1)–(2)](../full-peak-drop-20261226/overlap.md) 的 \(B_*,L_*,\sigma_*=\min(o,B_*-L_*)\)。有两条上界
\[
 a_{\rm lo}\le i,\qquad a_{\rm lo}\le B_* .
\]
第一条用 \(q\le U_-\) 和 \(\rho_{\rm lo}\le1\)。第二条因为 \(B_*\) 包含删除前所有候选区间 \((\Delta_I)_+\)，另有非负高层等项及边界上界。由 \(L_*\le i-o\)，
\[
 \boxed{\quad
 a_{\rm lo}\le\min(i,B_*)\le i-o+\sigma_* .
 \quad}                                                       \tag{15}
\]
对匹配量的轴向积分 \(\int d(q-q_h)_+\Pi_t dz\) 同样成立，因为它至多是 \(a_{\rm lo}\)。这一步使用实际低层区间中分配的 \(d\)，若只用每对平均的 \(\omega_\gamma\)，未必有这种逐点归属。没有把上一轮的接收平方缺额 \(\Omega\) 设为零。

## 2. 有限个时段和四次量区间

设 \(\mathcal D\) 为 \(t,r\) 的可测集。它落在 \(N\) 个矩形的并集内，每个矩形形如 \(J\times[R,2R)\)，其中 \(|J|\le R^2/16\)。再假定只要 \((t,r)\in\mathcal D\)，\(\log(V(t)/V(a))\) 就落入某一组共 \(N_V\) 个单位区间的并集。令
\[
 A(t)=\int_0^\infty\mathbf1_{\mathcal D}a_{\rm lo}\,r\,dr,\qquad
 d_0(t)=\tfrac{17}3\int_0^\infty\sigma_*\,r\,dr+
       27G_r'(t)+4G_z'(t)
\]
其中 \(G_j(t)=\int_a^t\|\partial_jW\|_2^2,\ \Sigma=\int_a^T\int\sigma_*r\,drdt\)。此处 \(d_0(t)\) 为费用率，与原固定外带份额常数分开。则
\[
 3\int_a^T A(t)dt\ \le\
 \int_a^T d_0(t)dt+2N\log(4/3)+(1+\log(4/3))N_V.               \tag{16}
\]
即使不同尺度、时间矩形重叠，右边的连续费用也只用一次。

**证明。** 将所有边界时刻连同 \(a,T\) 排序去重。固定相邻边界之间的任意 \(p<q_1\)，用[径向回落 (4)–(6)](../full-peak-drop-20261226/proof.md) 在 \(p\) 重启。对目标处 \(p<t<q_1\)，有 \(t-p\le r^2/16\)，故原径向变量 \(s_r=r^2/(r^2+16(t-p))\ge1/2\)。径向乘数 \(w_r^*=4s_r-3s_r^2\) 对应的
\(\chi_r^*=4w_r^*-r\partial_r w_r^*\)
在这里至少为四，在全域属于 \([0,17/3]\)。由 (15)
\[
 \chi_r^*(i-o)\ge 4\mathbf1_{\mathcal D}a_{\rm lo}-\tfrac{17}3\sigma_* .
\]
回落配方的其余部分保持不动，得
\[
 V(p)+\int_p^{q_1}V(t)(4A(t)-d_0(t))dt\le\tfrac43V(q_1).
\]
按[全部接收 §2–3](../full-peak-drop-20261226/returns.md) 的运行最大值构造，在每段左端 \(l\) 重新设
\[
 F(t)=\int_l^t V(4A-d_0),\qquad
 H(t)=F(t)+\max_{l\le p\le t}\{V(p)-F(p)\},\qquad
 h(t)=\log(H(t)/V(a)).
\]
于是 \(V\le H\le4V/3,\ h'\ge3A-d_0\) 几乎处处。取右连续版本，至多 \(2N\) 次向下跳，每次至多 \(\log(4/3)\)。令 \(m(t)=\min_{t\le w\le T} h(w)\)。它连续非降、分段绝对连续，在 \(h>m\) 处 \(m'=0\)，在 \(h=m\) 处 \(m'=h'\)，均按几乎处处解释。
因 \(h(T)=m(T),\ h(a)\ge m(a)\)，
\[
 \int_{\{h>m\}} h'\,dt
   =\int_a^T(h'-m')dt\le2N\log(4/3).
\]
在 \(\{h=m,A>0\}\) 上，\(m\) 的值只落在原 \(N_V\) 个区间向上延长 \(\log(4/3)\) 所得的并集。此处的 \(h'\) 积分即 \(m'\) 积分，至多该并集长度。在 \(\{h=m,A=0\}\) 上没有目标量。不重复计算 \(d_0\)，即得 (16)。

## 3. 对实际密集时刻应用

按[接收量 (7)](test.md)，取 \(\sigma>0\)，令
\[
 \mathcal D_\sigma=\{(t,r):R\le r<2R,\ m_R(t)>\sigma\},
\]
对全部二进 \(R\) 取并。在 \(t\) 方向按 \(h_R=3\mathcal L^3R^2\) 分格，在 \(\log(V(t)/V(a))\) 方向按单位长度分格。每个含密集点的 \(R\)、时间格、值格三元组，在该时间格及左右各一格、该值格及上下各一格内，必有 \(b_R(s)ds/R^2\) 总量超过 \(\sigma\)。每次实际读取只可能进入至多九个这样的邻域。因此三元组数至多 \(9M_0/\sigma\)。每个时间格再切到长度不超过 \(R^2/16\)，故可取
\[
 N\le C\mathcal L^3 M_0/\sigma,\qquad N_V\le9 M_0/\sigma .
\]
由 (15)–(16)，在相应接收子集 \(\mathcal A_{\rm den}=\{\xi:m_R(t)>\sigma\}\) 上，
\[
 \boxed{\quad Y_{\rm lo}(\mathcal A_{\rm den})
 \le\int_{\mathcal D_\sigma}a_{\rm lo}\,r\,drdt
 \le J_0+C\mathcal L^3\kappa B/\sigma,\qquad
 J_0=\tfrac{17}9\Sigma+9G_r+\tfrac43G_z .\quad}                     \tag{17}
\]
该估计只依赖原低层与接收量，未假定密集接收来自哪类路径。取 \(\sigma=\kappa^\alpha,\ 0<\alpha<1\)，误差即为 \(o(B)\)。\(J_0\) 不保证小，和已有使用它的预算估计不能叠加。

## 4. 单个密集读数要求多少次邻近访问

若 \(m_R(t)>\sigma\)，由 \(b_R\le C\)、每个原段 \(J_i\) 在该档有接收时 \(|J_i|\le C\kappa^2 R^2\)，相邻窗口中至少有 \(c\sigma/\kappa^2\) 个不同原段出现有效接收。它们都在同档，且相应读数满足 \(|\log(V(s)/V(t))|\le1\)。可以仅计 \(b_R(s)\ge c'\sigma/\mathcal L^3\) 的读数，较低者对 (7) 的贡献不到一半。时段的选择依赖该次读取，不能再按中心个数相乘。

更直接地，令 \(E_t\) 为 (7) 的时间范围中 \(b_R(s)>0\) 的时刻，\(I_t\) 为其本质闭包的最小包围区间。其长度至多 \(2h_R\)，由连续性两个端点的 \(\log V\) 相差至多二。由 [快接收 (S1)](../receiver-turnover-20261226/space.md)、归一化环量界及有界覆盖，
\[
 \int (-U-r^{-2})_+\Pi_s\,d\mu\ge c\,b_R(s)^2/(\kappa R^2).
\]
这是因为原支撑上 \(-u^r\ge b_0/(\kappa R)\)，充分晚时可扣完 \(1/r^2\)，且 \(b_R^2\) 至多是该支撑上原概率的固定倍。由 Cauchy–Schwarz，\(I_t\) 上的正功至少为 \(c\sigma^2/(\kappa\mathcal L^3)\)。于是[原四次恒等式](../route-audit-20261226/README.md) 要求
\[
 \int_{I_t}\!\int (U+r^{-2})_+\Pi_s\,d\mu\,ds+
      \tfrac34\mathcal G(I_t)
 \ge \frac{c\sigma^2}{\kappa\mathcal L^3}-\tfrac12 .               \tag{18}
\]
若 \(0<\alpha<1/2\) 且 \(\sigma=\kappa^\alpha\)，这里的必要抵消量趋于无穷。它含角向项，不能整笔再算作 \(\Sigma\) 或与 (17) 相加。不同窗口可能使用同一次抵消，没有得到可用费用的统一有限上界。
