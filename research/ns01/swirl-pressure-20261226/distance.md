# 按真实距离检验远处旋流的压力功

2026-12-26 · NS-01 · [摘要](README.md) · [算子](projection.md) · [带权演化](storage.md)

用 [式 (1)](projection.md) 的 \(P_\theta\)，其中 \(g=(-u^r-1/r)_+\)，\(F=(u^\theta)^2\)，\(Y=\int g^4dr\,dz\)。令
\[
 R_h=E_a^{1/6}h^{5/12},\qquad
 h=T_*-t,\quad s=\log((T_*-a)/h),\quad S=s(T),\quad
 E_a=\int|u(a)|^2d\mu .
\]
以 \((r,z)\) 表示接收，\((\rho,\zeta)\) 表示来源，\(d^2=(r-\rho)^2+(z-\zeta)^2\) 是子午面距离。关于 \(P_\theta\) 的绝对远处估计只计算 \(\partial_r p_\theta\) 的离点部分，离心项 \(-F/r\) 在原点位保留。

## 1. 绝对距离固定或随末时刻收缩

按[上一轮远处压力公式](../inward-pressure-20261226/test-field.md) 令
\[
 L=\frac1{2\pi}\int_0^{2\pi}
       [d^2+2r\rho(1-\cos\vartheta)]^{-1/2}d\vartheta,\qquad
 K=\tfrac12\partial_r\partial_\rho L .
\]
在 \(d>0\) 上，\(\partial_r p_\theta\) 的离点核对 \(F\,d\rho d\zeta\) 恰为 \(K\)。不将未截断的整个二阶奇异积分解释为普通绝对积分。记
\[
 \mathcal F_\ell(t,r,z)
    =\int_{d\ge\ell}|K|F\,d\rho d\zeta .
\]
对任意固定 \(\ell>0\)，
\[
                \int_a^{T_*}\int g^2\mathcal F_\ell\,d\mu dt<\infty .
 \tag{15}
\]
事实上 \(|K|\le C d^{-3}\)，\(\int g^2d\mu\le E_a\)，而
\(\int Fd\rho d\zeta\le\|f\|_{2,\mu}\|f/r\|_{2,\mu}\) 由真实能量与耗散时间可积。所以上次不同初值能在某一切片产生任意大的远处压力功，与同一解的 (15) 相容。

更强地，对任意固定 \(R_0>0\)，在 \(0<\ell<R_0/4\) 有
\[
 \mathcal F_\ell(t,r,z)
 \le C\|f/r\|_{2,\mu}^2/R_0^2+
 C\min(1,r/\ell)\ell^{-3}
         \{G_0^2[1+\log(R_0/\ell)]+E_a/R_0\} ,                   \tag{16}
\]
其中 \(G_0=\sup_{\rho\le 2R_0}|\Gamma|\) 取同一前缀族的统一上界。
证明用
\[
 |K|\le C d^{-3}\min(1,r/d)\min(1,\rho/d).                      \tag{17}
\]
Newton 核的 \(j\) 阶导数由 \(C_jd^{-1-j}\) 控制。若 \(r<d/4\)，在 \(r=0\) 处混合导数的角均值为零，沿半径积分再得 \(r/d\)。\(\rho<d/4\) 时同理。两者都小时在两半径矩形上积分四阶导数，沿途距离至少为 \(d/2\)。其余区域调常数即得 (17)。

在 \(\rho\le\ell^2/R_0\) 上用 \(|K|\le C\rho/\ell^4\) 和 \(\rho^2\le\ell^4/R_0^2\)，得 (16) 第一项。在 \(\ell^2/R_0<\rho\le R_0\) 上用 \(F\le G_0^2/\rho^2\) 与
\[
 \int_{d\ge\ell}d^{-4}\,d\zeta\le C\ell^{-3}
\]
得到第二项的对数因子。此处积分沿固定 \(\rho\) 进行，\(d\ge\max(\ell,|z-\zeta|)\)。更外部用 \(|K|\le C\ell^{-3}\min(1,r/\ell)\)，\(\int_{\rho>R_0} Fd\rho d\zeta\le E_a/R_0\)。证毕。

**和上次内柱相交。** 取 \(\ell(t)=E_a^{1/3}h^{1/3}\)，\(c>0\) 固定，则
\[
 \boxed{\qquad\int_a^{T_*}\int_{r\le c R_h}
               g^2\mathcal F_{\ell(t)}\,d\mu dt<\infty .\qquad}    \tag{18}
\]
早段按固定距离界。晚段 \(r/\ell\le C h^{1/12}\)，(16) 的第二项乘 \(dt=h\,ds\) 后多项式 \(1+s\) 乘指数衰减可积，第一项用黏性耗散。特别地，在上次必须检验的内柱，距离至少为这一收缩尺度的来源不可能单独累计到 \(S\) 量级。

**全空间。** 去掉 \(r\le cR_h\)，可取
\(\ell_p=E_a^{1/3}h^{1/3}(1+s)^p\)。上界为 \(O(1)+C\int_0^S(1+s)^{1-3p}ds\)，故 \(p>1/3\) 时为 \(o(S)\)，\(p>2/3\) 时为 \(O(1)\)。这条界不需要 \(\int Ydt=O(S)\)。

## 2. 距离相对于接收半径很大，或来源半径特别小

令 \(\mathcal K_{\rm out}\) 对 \(F\,d\rho d\zeta\) 的核为 \(r|K|\)，只读
\[
                    d\ge L_0r\quad\text{或}\quad \rho\le\delta r,
 \qquad L_0\ge4,\quad0<\delta<1/4 .
\]
则在 \(L^2(dr\,dz)\) 上，
\[
           \|\mathcal K_{\rm out}\|\le C(L_0^{-5/2}+\delta^{3/2}).
 \tag{19}
\]
用权 \(r^{-1/2}\) 作两向 Schur 检验。在第一部分写 \(a_0=(\rho^2+(z-\zeta)^2)^{1/2}\)，则 \(a_0\asymp d,\ a_0\ge (L_0-1)r\)，且 \(r|K|\le Cr^2/a_0^4\)。行积分乘 \(\rho^{-1/2}\)，在半平面用极坐标积分，至多
\(C r^2(L_0r)^{-5/2}\)。列积分先在 \(0<r\le a_0/(L_0-1)\) 积 \(r^{3/2}/a_0^4\)，再沿 \(z\) 积 \(a_0^{-3/2}\)，得 \(C L_0^{-5/2}\rho^{-1/2}\)。第二部分有 \(r|K|\le C r\rho/(r^2+(z-\zeta)^2)^2\)。沿轴积分后至多 \(C\rho/r^2\)。行积 \(0<\rho\le\delta r\)，列积 \(r\ge\rho/\delta\)，分别得 \(C\delta^{3/2}r^{-1/2},C\delta^{3/2}\rho^{-1/2}\)。并集只数一次。

由 (19)、时空 Cauchy–Schwarz 和[恢复费用 (9)](storage.md)，
\[
 \int_a^T\int g^2\mathcal K_{\rm out}F\,d\xi dt
 \le C(L_0^{-5/2}+\delta^{3/2})
      \left(\int_a^T Ydt\right)^{1/2}
      \left(C_a+C_{G_0}\int_a^T Ydt\right)^{1/2}.                 \tag{20}
\]
调两个固定参数即可使上界至多 \(\varepsilon\int_a^T Ydt+C_\varepsilon\)。这里没有把该式当成 \(o(S)\)。当 \(\int Ydt\) 比 \(S\) 大得多，需要在原 \(Y/2\) 中明示扣除这一份。

## 3. 很近的来源，保留分界修正

取光滑 \(0\le\omega\le1\)，在 \([0,1]\) 等于一，在 \([2,\infty)\) 为零。取小的 \(\tau<1/16\)，写 \(\omega_\tau=\omega(d/(\tau r))\)。先把旋流输入取成 \(F_0=\chi F\)，其中 \(\chi\) 为[带权稿](storage.md) 的固定截断。对 \(F-F_0\)，由 (4) 知 \(F\mapsto r\partial_r p_\theta=(1-\mathcal T)F\) 是 \(d\xi\) 下的收缩，且 \(\int\|(1-\chi)F\|_\xi^2dt<\infty\)。与 \(g^2\) 配对至多花 \(\varepsilon\int Ydt+C_\varepsilon\)。离心项一直保留全部 \(F\)。

对 \(F_0\) 用径向导数留在源上的公式，先取核的一阶导数再分区，只在远离奇点的部分积分一次分部，
\[
 \begin{split}
 r\partial_r p_\theta[F_0]
  ={}&-\tfrac r2\int \omega_\tau(\partial_r L)\partial_\rho F_0\,d\rho d\zeta\\
   &+r\int \left[(1-\omega_\tau)K
          -\tfrac12(\partial_\rho\omega_\tau)\partial_r L\right]F_0\,d\rho d\zeta .
 \end{split}                                                     \tag{21}
\]
\(\partial_r\) 已经在分区前作用于核。最后一项必须保留。离轴可先作紧支撑逼近，轴端 \(F_0=0\)，一阶核在子午面局部可积。在 \(d\le2\tau r\) 内 \(|\partial_r L|\le C/(rd)\)，由角积分 \(\int(d^2+c r^2\vartheta^2)^{-1}d\vartheta\) 得到。第一行作用于 \(\rho\partial_\rho F_0\) 的核绝对值至多 \(C/(d\rho)\)，两个方向的积分都为 \(O(\tau)\)，因为 \(r\asymp\rho\)。而
\[
 \|\rho\partial_\rho F_0\|_\xi^2\le C(H_\chi+U_4),
 \qquad
 \int_a^T(H_\chi+U_4)dt\le C_a+C_{G_0}\int_a^T Ydt
\]
由 (7)–(9) 及截断的固定导数界即得。故第一行合计可压到 \(\varepsilon\int Ydt+C_\varepsilon\)。

第二行中分界修正只在 \(\tau r\le d\le2\tau r\) 出现，此处不会碰到 (19) 的极远或极小半径区域。用 (20) 删掉这两个区域。令 \(P_{\rm mid}\) 为 (21) 第二行余下部分与 \(g^2\) 按 \(d\xi\) 的有符号配对。实际只读
\[
    \tau r\le d<L_0r,\qquad \delta r<\rho\le(1+L_0)r,\qquad
                           \rho<2R_0 .                            \tag{22}
\]
则任取 \(\varepsilon>0\)，依次固定足够大的 \(L_0\) 与足够小的 \(\delta,\tau\)，对每个正规前缀同时有
\[
 \boxed{\quad \int_a^T |P_\theta-P_{\rm mid}+C|\,dt
                  \le\varepsilon\int_a^T Ydt+C_\varepsilon ,
        \qquad C(t)=\int g^2 Fd\xi .\quad}                        \tag{23}
\]
\(C\) 在这里是原离心项。用 \(C_\varepsilon\) 表示与终点无关的常数。定义 \(P_{\rm mid}\) 时如有不同截断，不可沿用原来的数值。

## 4. 能否回到同一个增长目标

例如把 (23) 直接放回 (1)，取 \(0<\varepsilon<1/2\)，得到
\[
 A(T)-A(a)+\int_a^T
       [2B+2D+(1/2-\varepsilon)Y+C]dt
        \le \int_a^T(P_b+P_{\rm mid})dt+C_\varepsilon .           \tag{24}
\]
这是独立于[局部条件 (10)–(14)](storage.md) 的第二条比较。若需要同时用两条，可先对整条等式与不等式取固定凸组合。不能给两条各算一整份 \(Y/2\)。同一历史若在子午项之外还需旋流贡献，则既要通过全前缀恢复检验，也要能在保留的相对距离区内留下相应的带符号功。两次检验并未证明这两批空间点一一对应。
