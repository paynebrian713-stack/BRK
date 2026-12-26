# 整个历史的旋流源，哪些贡献不需要子午输运

2026-12-26 · NS-01 · [判断](README.md) · [固定柱面](moment.md) · [近期作用](renewal.md)

## 1. 同一个接收泛函，允许完整核或矩主项

沿用 [式 (1)–(2)](moment.md)。源空间写成 \(\mathbb R^4\times\mathbb R\)，\(\rho=|x'|\)，轴向变量 \(\zeta\)，除去四维角面积的体积元为 \(d\nu=\rho^3d\rho d\zeta\)。记 \(\Delta_5=\partial_{\rho\rho}+3\rho^{-1}\partial_\rho+\partial_{\zeta\zeta}\)。对 \(Q=0,*\)，取
\[
 K_0(r,\rho,\tau)=\tfrac34\tau
    \left\langle(r^2+\rho^2+\tau^2-2r\rho\xi)^{-5/2}\right\rangle_{S^3},
 \qquad K_*(r,\rho,\tau)=\tfrac34\tau(r^2+\tau^2)^{-5/2}.
\]
\(\xi\) 为单位球面第一坐标。\(Q\) 是核的选择，不是新的接收密度。定义
\[
 D_Q(t,\rho,\zeta)={\bf1}_{\rho<\sigma}\int_d^R\!\int_{\mathbb R}
                   K_Q(r,\rho,\zeta-z)P(t,r,z)\,dz\,rdr ,
 \qquad C_Q=\int_I\langle G(t),D_Q(t)\rangle_\nu dt .                \tag{8}
\]
由核的奇性，\(D_Q\) 使用 [前页 (5)](moment.md) 的同一接收差。\(C_0\) 正是实际 \(\rho<\sigma\) 对环带的向内功，\(C_*\) 是矩主项。两者均为有符号量。以下结果对每一种核分别成立，不把它们相加。

对 \(\rho<\sigma\le d/2,\ r>d\)，有
\[
 \|K_Q\|_{L^1_\tau}\le C r^{-3},\qquad
 \|\partial_\tau K_Q\|_{L^1_\tau}\le C r^{-4}.
\]
直接用分母下界 \(r^2/4+\tau^2\) 并缩放。写
\(D_Q^{\rm abs}\) 表示在核积分中取绝对值。由 \(P\le2C_\Gamma F/r^2\)，同 [上轮核界](../annular-hodge-20261226/kernel.md)，
\[
 \begin{split}
 \|D_Q^{\rm abs}(t,\rho,\cdot)\|_{L^2_\zeta}
       &\le C_a{\bf1}_{\rho<\sigma}d^{-4}\sqrt{V(t)},\\
 \|\partial_\zeta D_Q(t,\rho,\cdot)\|_{L^2_\zeta}
       &\le C_a{\bf1}_{\rho<\sigma}d^{-5}\sqrt{V(t)},\\
 \|D_Q^{\rm abs}(t)\|_{L^1_\nu}
       &\le C\sigma^4\int_D r^{-3}P(t)d\mu
        \le C\sigma^4\min\left\{d^{-3}\int_D P(t)d\mu,\,
                                d^{-1}\int_D P(t)/r^2\,d\mu\right\}.
 \end{split}                                                       \tag{9}
\]
最后一行的两种上界均从 \(\int_D r^{-3}P\,d\mu\) 推出，使用第二种时直接用 \(r^{-3}\le d^{-1}r^{-2}\)。

## 2. 先去掉固定早时刻留下的齐次场

任取固定 \(p\ge a,\ p<T_*\)。可取 \(p=a\)。若 \(p>a\)，只在 \(s>p\) 的晚分量上用本页论证。上次筛选允许只取 \(\lambda\ge\sqrt X\)，因此对固定 \(p\)，晚期 \(s\) 一致趋于 \(T_*\)。实际方程为
\[
       G_t-\Delta_5G+B\cdot\nabla G=\partial_\zeta(F/\rho^2).
\]
在源空间中 \(B\) 的四维径向分量为 \(v\)，轴向分量为 \(b\)。置 \(G=G^{p}+H\)，其中 \(G^{p}\) 从 \(G(p)\) 出发满足同漂移齐次方程，\(H(p)=0\) 并带上述真实旋流源。固定正则前缀上，轴对称光滑性给出五维延拓和有界漂移，\(G(p)\) 有界且属于 \(L^2_\nu\)，\(\|G(t)\|_{2,\nu}^2=Y(t)\)。齐次场由线性抛物方程得到，其平方空间估计允许常数依赖前缀，因 \({\rm div}_5 B=2v/\rho\) 在前缀有界。最大值原理则给出统一界 \(\|G^{p}(t)\|_\infty\le\|G(p)\|_\infty\)。

因此在 \(a_J\le A\) 上，利用 (9) 的轴商上界，
\[
 \int_I|\langle G^{p}(t),D_Q(t)\rangle|dt
    \le C_p\,\eta_J^4 d^3 a_J\lambda=o(\lambda) .                    \tag{10}
\]
同一上界对在 \(t\) 以前任意时刻 \(w\ge p\) 取 \(G^{p}(w)\)，随后用自由热半群 \(e^{(t-w)\Delta_5}\) 推到 \(t\) 也成立。因为 \(d\le R\to0\)，这里没有要求 \(p\) 随 \(T\) 移动。估计不允许把 \(p\) 直接取成每段入口 \(s\) 并仍沿用同一常数。

## 3. 旋流源仅经自由扩散的全历史读数

对 \(p\le w<t\) 令
\[
   \Psi_Q(t,w)=e^{(t-w)\Delta_5}D_Q(t),\qquad
   S_Q(t,w)=-\langle F(w)/\rho^2,\partial_\zeta\Psi_Q(t,w)\rangle_\nu .
\]
这是将源的轴向导数移到实际接收端后的配对。令
\(H_\sigma(\tau,\rho)=e^{\tau\Delta_4}{\bf1}_{|x'|<\sigma}\)，
\(\Delta_4\) 为四维径向拉普拉斯。有
\[
 \|H_\sigma(\tau)\|_{L^2(\rho\,d\rho)}
 \le C\sigma\min(1,\sigma^3\tau^{-3/2})=:k_\sigma(\tau) .           \tag{11}
\]
当 \(\tau\le\sigma^2\) 时，\(\rho\le2\sigma\) 用一，其余用四维高斯尾 \(C e^{-c\rho^2/\tau}\)。当 \(\tau\ge\sigma^2\) 时用 \(C\sigma^4\tau^{-2} e^{-c\rho^2/\tau}\) 并对 \(\rho\,d\rho\) 积分。这里取的是物理径向测度，因旋流源带有 \(\rho^{-2}\)。

五维热核分离为四维径向与一维轴向热核，后一算子在 \(L^2_\zeta\) 上收缩。由 (9)、(11)，
\[
 |S_Q(t,w)|\le C_a d^{-5}\sqrt{V(t)}\, k_\sigma(t-w)\sqrt{V(w)} .
\]
\(k_\sigma\) 非增，一范数至多 \(C\sigma^3\)。将 \(\sqrt V\) 在 \([a,T]\) 外延零，记 \(\mathcal M^-\) 为向过去取区间平均的极大算子。把非增核分解成从零开始的区间指示函数，得到
\[
  S_Q^{\rm tot}:=\int_I\!\int_p^t |S_Q(t,w)|dw dt
   \le C_a\frac{\eta_J^3}{d^2}
          \int_I\sqrt V\,\mathcal M^-(\sqrt V)dt .                  \tag{12}
\]
绝对值在每个时刻对的空间配对之外。任意截短源时间只会减小此上界。

由 \(Z_J\le16\lambda^2\ell_J,\ d^2\ge c_A\ell_J\) 和 \(\sum_{J\ni t}\lambda\le2V(t)\)，有
\[
 \boxed{\quad
 \sum_{a_J\le A}Z_J\,\frac{S_Q^{\rm tot}}{\lambda}
     \le C_A'\eta^3\int_a^T V^{3/2}\mathcal M^-(\sqrt V)dt
     \le C_A''\eta^3 X .
 \quad}                                                            \tag{13}
\]
最后一步用 \(4/3,4\) 的 Hölder。为核对极大算子输入，向后平均至多为中心极大平均的两倍。对中心极大平均超过 \(b\) 的集合，每个点选一个见证区间，任意紧子集取有限覆盖，按长度从大到小挑不交区间，三倍扩张覆盖紧子集，故测度至多 \(3\|g\|_1/b\)。将 \(g\) 截成 \(|g|>b/2\) 与其余部分，对前者用弱界后对 \(4b^3db\) 积分并换序，即得四范数强界，常数与报告长度无关。

若 \(\eta\to0\)，除权重至多 \(C_A'\eta^{3/2}X\) 的分量，\(S_Q^{\rm tot}\le\eta^{3/2}\lambda\)。这一步从固定 \(p\) 起包括所有滞后。它估计自由扩散项，没有删去旋流源后来受子午漂移作用的部分。

## 4. 一个方向相反的情形

若某对源时刻与接收时刻的 \(F(w,\rho,\cdot)\)、\(P(t,r,\cdot)\) 均关于同一轴向位置对称，且都随离该位置的距离非增，则 \(S_Q(t,w)\le0\)。平移中心到零后，\(D_Q\) 在 \(\zeta>0\) 非负且奇。轴向热核对正半轴上保持奇函数的这个符号，因为与镜像的高斯差非负，径向热核为正。源 \(\partial_\zeta(F/\rho^2)\) 在正半轴非正且奇，故与 \(\Psi_Q\) 的配对非正。这个结论不要求接收时刻等于源时刻，亦未假定真实解总有这种排列。
