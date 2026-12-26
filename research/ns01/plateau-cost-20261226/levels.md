# 去掉平台假设，按真实越线时段合计

2026-12-26 · NS-01 · [判断](README.md) · [方程和凸截断](cutoff.md) · [原四次量及延拓接口](../joint-quartic-reception-20261225/proof.md)

## 1. 目标与输入

沿用 [cutoff 的第 1 节](cutoff.md) 的物理问题、记号和环量界，**不用其中式 (1) 的快升、平台和任何速率条件**。只取非零旋流分支。记
\[
   M=\|{\bf u}(a)\|_2,\qquad Y=\|\nabla B\|_2^2,\qquad
   X(T)=\int_a^T V^2du,\qquad a<T<T_* .
\]
基本动能和环量界给
\[
 \int_a^{T_*}Ydu\le M^2/2,\qquad \|U\|_2^2\le Y,\qquad
 V\le C_\Gamma M^2(1+\mathcal A).
                                                                    \tag{26}
\]
最后一式由 \(V^2\le\int F\,d\mu\int F^3d\mu\) 得到。若 \(V=0\) 则以后无旋流，以下所有轴商只在 \(V>0\) 时用。唯一需要的上游延拓输入是 [配对涡量式 (3) 及其后续解结论](../paired-production-review-20261214/proof.md)，即 \(X(T_*)<\infty\) 可续解。该稿的 \(V_4\) 是这里的 \(V\)。故如有有限首次奇异，必有 \(X(T)\to\infty\)。以下估计到 (31) 都不需要假定奇异。

## 2. 给每个时刻唯一归档，允许回看的历史重叠

固定 \(\lambda_0>\max(V(a),C_\Gamma M^2,0)\)，令 \(\lambda=\lambda_j=2^j\lambda_0,\ j=0,1,\ldots\)。对任意报告终点 \(T\)，取 \((a,T)\) 中 \(\{V>\lambda\}\) 的每个连通分量 \(J=(s,b)\)。左端满足 \(V(s)=\lambda\)。允许右端就是 \(T\)，不等待回落。定义
\[
 \begin{gathered}
 B_J=\{u\in J:2\lambda<V(u)\le4\lambda\},\qquad
 \ell_J=|B_J|,\qquad Z_J=\int_{B_J} V^2du,\\
 m_J=\inf_{\{u\in J:\ V(u)>2\lambda\}}\mathcal A(u),\qquad
 L_J=\ell_J m_J,\qquad R_J=\sqrt{\lambda}\,L_J .
 \end{gathered}                                                       \tag{27}
\]
\(B_J\) 是一组时间，和子午场 \(B\) 通过下标区分。求和只取 \(\ell_J>0\) 的分量。下确界也看超过 \(4\lambda\) 的切片，尤其 \(L_J\le\int_{B_J}\mathcal A\,du\)。\(\ell_J\) 可以由许多次来回进出组成。\(R_J\) 只作证明读数，不是耗散积分。

\(B_J\) 在所有层之间也互不重叠，恰好覆盖 \(V>2\lambda_0\) 的时刻（忽略报告端点）。每个 \(T\) 的 \(J\) 都在该前缀内计算。层数有限，每层至多可数个分量，可以先取有限子集再单调放宽。

## 3. 每个高切片都须有一段真实的向内供给

对 \(u\in J\) 且 \(V(u)>2\lambda\)，先固定常数截断 \(k\)，用 [凸截断式 (4)](cutoff.md) 从 \(s\) 积到 \(u\)，保留原速度的符号。由环量界，
\[
 V(u)-\lambda\le
    \frac{C_\Gamma V(u)(1+\mathcal A(u))}{k}
       +4k\int_s^u\!\int(-U)F\min(1,F/k)d\mu\,dv .
\]
对这个终点取 \(k=4C_\Gamma(1+\mathcal A(u))\)，整个回看区间不变阈值。于是
\[
 \frac{V(u)}{1+\mathcal A(u)}
 \le 64 C_\Gamma W_J,\qquad
 W_J=\sup_{\substack{w\in J\\k>0}}
     \left[\int_s^w\!\int(-U)F\min(1,F/k)d\mu\,dv\right]_+
 \le\int_J\!\int U_- Fd\mu\,dv\le\int_J\sqrt{VY}\,dv .              \tag{28}
\]
这是事后估计，截断并未改变演化方程。由 (26) 及 \(\lambda_0\) 的选择，受测切片都有 \(\mathcal A>1\)。因此 \(\lambda\le64 C_\Gamma m_J W_J\)。又 \(Z_J\le16\lambda^2\ell_J\)，得到
\[
                 \frac{Z_J}{R_J}\le 1024 C_\Gamma\sqrt\lambda\,W_J .
                                                                    \tag{29}
\]
这里取了所有高切片的最小费用，未要求每次穿过该档都重新生成供给。

## 4. 跨层求和只用一次物理耗散

同一层的 \(J\) 不交。对任意时刻 \(v\)，有
\(\sum_{j:\lambda_j<V(v)}\sqrt{\lambda_j}\le (1-2^{-1/2})^{-1}\sqrt{V(v)}\)。
所以
\[
 \boxed{\quad
 \sum_{j,J}\frac{Z_J}{R_J}
 \le C\sum_{j,J}\sqrt{\lambda_j}\,W_J
 \le C'\int_a^T\sqrt V\!\int U_- Fd\mu\,dv
 \le C'\int_a^T V\sqrt Y\,dv .
 \quad}                                                            \tag{30}
\]
因此右侧不超过 \(C'\sqrt{X(T)\int_a^T Y}\)。若 \(X(T)\to\infty\)，实际有
\[
             \int_a^T V\sqrt Y\,dv=o(\sqrt{X(T)}).                  \tag{31}
\]
先在固定 \(T_0<T_*\) 之前除以 \(\sqrt{X(T)}\) 再取极限，之后那段的比值至多 \((\int_{T_0}^{T_*}Y)^{1/2}\)，最后令 \(T_0\uparrow T_*\)。没有把跨层重复出现的 \(\int_J Y\) 直接相加。

## 5. 首次奇异对绝大部分四次量平方积分的要求

假设有限首次奇异。由 (30)、(31) 对任意固定 \(K>0\)，
\[
 \boxed{\quad
 \frac{1}{X(T)}
   \sum_{j,J:\ R_J\le K\sqrt{X(T)}} Z_J\longrightarrow0 .
 \quad}                                                            \tag{32}
\]
因为受测项之和至多 \(K\sqrt X\sum Z_J/R_J\)。未归档的 \(V\le2\lambda_0\) 部分对 \(X\) 贡献有界。故对几乎全部 \(V^2du\) 权重，\(R_J/\sqrt X\) 超过任意固定常数。这里的极限按各报告的权重理解，不保证每个时刻、每个分量或几乎全部物理时间都满足。

更直观地，由 \(4\lambda^2\ell_J\le Z_J\le X\) 得
\[
   R_J\le 2^{-1/2} Z_J^{1/4}\,\ell_J^{3/4} m_J .
\]
于是按同一种权重，
\[
       \frac{\ell_J m_J}{\ell_J^{1/4}X(T)^{1/4}}
                 \longrightarrow+\infty \quad\text{依权重测度}.       \tag{33}
\]
这要求同次越线后、处在两倍线以上的切片连其最低轴商都足够高。一次冲高的最大值无法替代这项维持条件。它没有断言源必须切换，也没有证明实际的 \(\mathcal A\) 达不到该规模。

## 6. 条件延拓与停止线

由 (32) 或 (33)，有以下**充分条件**。若一个固定常数 \(C\) 对所有足够晚报告的所有有效分量满足
\[
                    \ell_J m_J\le C\,\ell_J^{1/4},                 \tag{34}
\]
则 \(X(T_*)<\infty\)，由上游输入可续解。也可只要求对每个晚报告中承载固定正比例 \(X(T)\) 的那些分量成立。甚至允许 (34) 的右端另乘 \(X(T)^{1/4}\) 而保持上述结论。使用实际积分 \(\int_{B_J}\mathcal A\) 作为左侧也充分，但条件会更强。

作为推论，若 \(\mathcal A\) 在物理时间属于弱 \(L^{4/3}\)，则 (34) 成立。按定义 \(\sup_{q>0}q|\{\mathcal A>q\}|^{3/4}<\infty\)，对 \(q<m_J\) 使用 \(|\{\mathcal A>q\}|\ge\ell_J\)，令 \(q\uparrow m_J\) 即得。这里没有假定动能直接提供该弱范数。更没有把 \(\int\mathcal A\) 当作 \(\int Y\) 的一部分。

**式 (32) 给出一个可用的反证目标。** 具体可在同一 \(J\) 内，研究旋流输运和轴向扩散能否迫使某个 \(V>2\lambda\) 的切片满足
\(\mathcal A\le C\sqrt X/(\sqrt\lambda\,\ell_J)\)，并让这些分量承载固定正比例的 \(X\)。找到零星便宜端点或证明某一档的费用可和都不足以推出矛盾。

## 7. 直接按不可重复的耗散结算

(30) 够推出 (32)。若要给每个分量分配一笔不会在别层重复使用的费用，可取
\[
  \rho_J(v)={\bf1}_J(v)\sqrt{\lambda/V(v)},\qquad
  H_J=\int_J\rho_J V^2dv,\qquad e_J=\int_J\rho_J Ydv .
\]
在 \(J\) 外约定权为零。逐时刻有 \(\sum_{j,J}\rho_J\le C_d=(1-2^{-1/2})^{-1}\)。对 (29) 右侧，
\[
 \sqrt\lambda\, W_J\le \int_J\rho_J V\sqrt Y\,dv
                           \le\sqrt{H_J e_J}.
\]
故有带实际交叠修正的下界
\[
 \boxed{\qquad
 \sum_{j,J}\frac{Z_J^2}{R_J^2 H_J}
      \le (1024C_\Gamma)^2 C_d\int_a^T Ydv,\qquad
                    \sum_{j,J}H_J\le C_d X(T).
 \qquad}                                                           \tag{35}
\]
每段实际分到的是 \(e_J/C_d\)。\(H_J\) 包含回看时读到的更高层，不能无条件改成 \(Z_J\)。但 \(\sum_{H_J>K Z_J}Z_J\le C_d X(T)/K\)。同一报告内的代价可以这样合计，不同 \(T\) 的报告不可再相加。

另由 [投影式 (15)](projection.md)，对固定 \(k\)，\(F\min(1,F/k)\) 关于 \(F\) 的导数至多为二。因此 \(W_J\le2M\int_J\sqrt{V\mathcal D_z}\,dv\)。在上面的单段估计中还可以把 \(e_J\) 换成 \(4M^2\int_J\rho_J\mathcal D_z\,dv\)，两者分别必要。没有使用 \(\int_a^{T_*}\mathcal D_z<\infty\)。

## 8. 幂次检验

只作标量力度检查。若 \(V\asymp h^{-2/3}\) 单调按幂律增长，\(h=T_*-u\)，一个完整档的 \(\ell_J\asymp h,\ \lambda\asymp h^{-2/3},\ Z_J\asymp h^{-1/3}\)。取随时间单调增长的 \(\mathcal A\asymp h^{-\beta}\)，则 \(R_J/\sqrt{Z_J}\asymp h^{5/6-\beta}\)。在报告抵达该档上边界时，此档占 \(X\) 固定正比例。因此 \(\beta\le5/6\) 不行，而 \(\beta=9/10\) 仍允许比值趋于无穷且 \(\int\mathcal A\) 有限。这个对照只检验 (32) 对完整档的力度，没有构造符合 NS 方程的历史。

## 9. 保留实际截断损失，排除仅靠极少量近轴尾部

这里可以进一步加强 (32)。在 \(V(u)>0\) 的切片定义 \(k_*(u)\) 满足
\[
      \int(F(u)-k_*(u))_+^2d\mu=V(u)/4 .
                                                                    \tag{36}
\]
左侧随 \(k\) 连续，从 \(V\) 降到零，在其为正时严格下降。因此 \(k_*\) 存在且唯一。直接有
\[
 \int_{\{F>k_*\}}\frac{F^2}{V}\,d\mu\ge1/4,\qquad
 k_*\le4 C_\Gamma(1+\mathcal A).
\]
第二式来自 \((F-k)_+^2\le F^3/k\)。现在在 (28) 之前的推导中，直接取快照 \(u\) 的 \(k_*(u)\) 作为整段 \([s,u]\) 的固定阈值。左端 \(T_{k_*}(F(s))\) 的积分至多 \(\lambda\)，右端恰为 \(3V(u)/4\)。对每个 \(V(u)>2\lambda\) 的切片，
\[
       V(u)/4\le 3V(u)/4-\lambda\le4k_*(u)W_J.
\]
定义
\[
 \widehat m_J=\inf_{\{u\in J:\ V(u)>2\lambda\}} k_*(u),\qquad
 \widehat R_J=\sqrt\lambda\,\ell_J\widehat m_J .
\]
则 \(\lambda\le8\widehat m_J W_J\)，因此 (29) 和 (35) 中以 \(\widehat R_J\) 代替 \(R_J\)，常数 \(1024 C_\Gamma\) 可换成 \(128\)。相同求和得到
\[
 \boxed{\quad
       \sum_{j,J:\ \widehat R_J\le K\sqrt{X(T)}} Z_J=o(X(T))
       \qquad\text{对每个固定 } K>0 .
 \quad}                                                            \tag{37}
\]
这里仍假设首次奇异。到这一步，新推导只用了截断、物理耗散和 \(X(T)\to\infty\)。线性环量界用于下一步把高幅度转成小半径。受测高切片上 \(1+\mathcal A\le2\mathcal A\)，故 \(\widehat R_J\le 8 C_\Gamma R_J\)。反向比较未用也无需假设。

**对真实空间的含义。** 记
\[
        \theta_J=\frac{\sqrt{X(T)}}{\sqrt\lambda\,\ell_J},\qquad
        r_J=\theta_J^{-1/2}.
\]
由 \(4\lambda^2\ell_J\le X(T)\)，有
\(\theta_J\ge\sqrt2\,X(T)^{1/4}/\ell_J^{3/4}\)，因而在有限时间上统一趋于无穷。固定任意 \(\delta>0\)，取 \(K=2 C_\Gamma/\delta^2\)。在 (37) 以外的分量上，**每个** \(V(u)>2\lambda\) 的切片都满足 \(k_*(u)>K\theta_J\)。充分晚时，若 \(r\ge\delta r_J\)，则
\(F\le C_\Gamma(1+\theta_J/\delta^2)\le K\theta_J\)。所以
\[
 \boxed{\qquad
     \int_{\{r<\delta r_J\}}\frac{F(u)^2}{V(u)}\,d\mu\ge1/4
          \qquad(u\in J,\ V(u)>2\lambda).
 \qquad}                                                           \tag{38}
\]
违反这一全段要求的分量，其 \(Z_J\) 之和为 \(o(X)\)。\(\delta\) 固定后再取极限，不在一个有限报告里同时令 \(\delta\) 趋零。圆柱沿整条轴，不限定同一 \(z\)，也没有跟踪相同的流体粒子。这个结论排除了仅用任意小权重撑起巨大轴商的解释。

**改变目标比例时的量词。** 对任意固定 \(0<q<1\)，取固定 \(\sigma>1/(1-q)\)，档位改为 \(\sigma\lambda<V\le2\sigma\lambda\)，高切片改为 \(V>\sigma\lambda\)，(36) 右端改为 \(q V\)。每个时刻仍只归一档。上面的 \(3V/4-\lambda\) 换为
\((1-q)V-\lambda\ge(1-q-1/\sigma)V\)，\(Z_J\le4\sigma^2\lambda^2\ell_J\)，几何重叠权不变。重算 \(\ell_J,Z_J,r_J\) 后 (38) 的下界可换成 \(q\)。这没有证明在原来的两倍线分量上同时保持所有 \(q\)，也不能把不同档位方案的下界相加。

**由此得到更直接的停止条件。** 若有固定的 \(\delta,c>0\)，在一列晚报告中，承载至少 \(cX\) 的分量各自有一个 \(V>2\lambda\) 的切片，其 \(r<\delta r_J\) 中四次量占比严格小于 \(1/4\)，则首次奇异假设矛盾。下一项应检查同次越线中能否发生这样的径向扩散或向外输运。仅仅找到很小质量的近轴高峰不足以通过 (38)。

## 10. 不划分档位也能检查单次切片

另给出一条短证明。对固定 \(k>0\)，记
\[
   P_k(u)=\int T_k(F(u))d\mu,\qquad I(u)=\int_a^u V\sqrt Y\,dv .
\]
由 (4) 的固定截断方程，\(P_k'\le4k\sqrt{VY}\)，而 \(0\le P_k\le V\)。故 \((P_k^{3/2})'\le6k V\sqrt Y\)。在任意给定终点 \(u\) 及半径 \(R>0\) 取 \(k=C_\Gamma(1+R^{-2})\)，仍把这个常数用于整个前缀。因 \(r\ge R\) 时截断没有损失，
\[
 \boxed{\quad
 \left(\int_{r\ge R} F(u)^2d\mu\right)^{3/2}
       \le V(a)^{3/2}+6 C_\Gamma(1+R^{-2}) I(u) .
 \quad}                                                            \tag{39}
\]
它对任意正则前缀成立。首次奇异时 \(I(T)=o(\sqrt{X(T)})\)。固定 \(\delta>0\)，在报告 \(T\) 内令 \(R_T(u)=\delta X(T)^{1/4}V(u)^{-3/4}\)，代入并除以 \(V(u)^{3/2}\) 得
\[
 \left(\frac{\int_{r\ge R_T(u)} F^2d\mu}{V(u)}\right)^{3/2}
 \le\frac{V(a)^{3/2}+6C_\Gamma I(T)}{V(u)^{3/2}}
       +\frac{6 C_\Gamma I(T)}{\delta^2\sqrt{X(T)}} .
\]
在 \(V(u)\ge X(T)^{1/3}\) 上右侧一致趋零。其余时间对 \(X\) 的贡献至多 \((T_*-a)X^{2/3}\)。因此
\[
  \frac{1}{X(T)}\int_a^T V(u)\int_{r\ge R_T(u)}F(u)^2d\mu\,du
                              \longrightarrow0 .                  \tag{40}
\]
而且 \(R_T(u)\) 按 \(V^2du/X\) 权重趋零，因为 \(R_T\) 超过任意固定正数时 \(V\le C X^{1/3}\)。这个半径随切片变动。它不替代 (38) 中由整档实际用时确定的半径，也没有约束集中位置沿轴的移动。

## 11. 半径缩小与扩散时间是两道检验

由 (38) 的定义，
\[
          \frac{(\delta r_J)^2}{\ell_J}
                =\delta^2\sqrt{\lambda/X(T)} .
\]
若 \(\lambda/X(T)\to\infty\)，即使 \(\delta\) 固定得很小，所取圆柱的扩散时间仍可远大于该档的实际用时。例如第 8 节幂律在完整档刚结束时，这一比值的量级为 \(\delta^2 h^{-1/6}\)。该档用时又未必是一段连续时间。这说明仅凭 (38) 的半径趋零，不能断言径向扩散来得及破坏集中。后续检验须保留同一越线段的实际停留、离开、再进入和前后通量，也可另找更小的实际集中半径。
