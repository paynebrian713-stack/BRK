# 不重复计数的向外输运下界

2026-12-27 · NS-01 · [原方程检验 (22)–(23)](outward.md) · [判断](README.md)

## 1. 从同一份径向耗散推出多尺度要求

取固定 \(R_*=l_0/2\)。对 \(0<\theta\le1\) 写 \(p=2-\theta\)，并沿用 (9) 的 \(\varepsilon\)。定义
\[
       G_\theta=\{\,\eta<s<R_*,\ W>\theta,\ \varepsilon\Omega>k\,\},
 \qquad
       M_\theta=
       \begin{cases}
         L,&0<\theta<1,\\
         \log L,&\theta=1 .
       \end{cases}
\]
阈值 \(\theta\) 固定，常数可以依赖它。以下均在 (2)–(3)、\(\beta\le B_0\) 上。

**当 \(0<\theta<1\)。** 取 \(b=\eta\)。由 (23) 和 (22)，两项误差分别至多 \(C\eta^{p-1}\) 和 \(C\eta^p L\)。故在
\(R_{\min}=\eta^{(p-1)/(2p)}\le R\le R_*\) 上，统一有
\[
        \int_{b<s<R}\chi\,s^{p-2}(W-\theta)_+F(\varepsilon\Omega)d\Lambda
                          \ge c R^p.                               \tag{24}
\]
这是因 \(R^p\ge\eta^{(p-1)/2}\)。

**当 \(\theta=1\)。** 此时 \(p=1\)。在 \([\eta,\sqrt\eta]\) 上按 \(db/b\) 积分 (23) 的上界，交换顺序并用
\(\int_{b>s}(s/b)db/b\le1\)，结果至多 \(C\sqrt{\alpha\beta}\)。故可取一个共同的 \(b\) 使 (23) 至多 \(C/L\)。另一个误差至多 \(C\eta L\)。在
\(R_{\min}=L^{-1/2}\le R\le R_*\) 上仍得 (24)，整个区间用同一个 \(b\)。

## 2. 只形成一次时空积分

用 \(dR/R^{p+1}\) 积 (24)。对任一固定源点，
\[
 s^{p-2}\int_{\max(s,R_{\min})}^{R_*} R^{-p-1}dR
                  \le s^{-2}/p\qquad(s<R_*).
\]
左端因此被**一次**实际时空积分控制。右端为 \(c\log(R_*/R_{\min})\)。由 \(F(\varepsilon\Omega)\le k|\Omega|{\bf1}_{\varepsilon\Omega>k}\)，得到
\[
 \boxed{\quad
   \int_{G_\theta}\chi\,\frac{(W-\theta)|\Omega|}{s^2}d\Lambda
                     \ge c_\theta M_\theta .
 \quad}                                                            \tag{25}
\]
没有将 (21) 中同一份耗散记为多笔物理耗散。不同 \(R\) 检查的是不同权重。上述积分给出原场必须同时满足它们所需的单个上界对象。两个 \(\theta\) 的结论也不能相加。

## 3. 高涡量与向外输运须有足够的重合

由 (5) 和 Cauchy–Schwarz 立刻有
\[
        \int_{G_\theta}\chi\Omega^2d\Lambda\ge c_\theta M_\theta^2 .
\]
可以把这个结论进一步限制到同点比值很大的区域。取充分小的 \(c'_\theta>0\)，置
\[
       A_\theta=G_\theta\cap
          \left\{\frac{s^2|\Omega|}{W}\ge c'_\theta M_\theta\right\}.
\]
在被删的部分，(25) 的积分至多为 \(c'_\theta M_\theta\int W^2/s^4d\Lambda
\le c'_\theta M_\theta B_0\)。故 (25) 在 \(A_\theta\) 上仍成立，只需改变常数。于是
\[
 \boxed{\quad
      \int_{A_\theta}\chi\Omega^2d\Lambda\ge c''_\theta M_\theta^2,\qquad
      \int_{A_\theta}d\Lambda\le C_\theta .
 \quad}                                                            \tag{26}
\]
后式由 \(W>\theta,\ s<R_*\) 和 (5) 得到。用 (5) 的 \(\int s^2\Omega^2\le A\)，还可在 (26) 中进一步只保留
\(s<C_\theta'/M_\theta\)，取 \(C_\theta'\) 充分大即可。此种缩小仍保留固定比例的下界。

在原坐标，(25)–(26) 所用的同点量是
\[
 W=\rho v,\qquad
 \frac{s^2|\Omega|}{W}=\frac{\sigma^2}{d}\frac{|\omega|}{v}
             \quad(v>0),\qquad
 \int_{A_\theta}\chi\Omega^2d\Lambda
    =\frac{\sigma^6}{d^3 N\ell}
       \int_{\mathrm{对应区域}}\chi\,\frac{\omega^2}{\rho^2}\,d\mu dt .
\]
因此 \(\theta=1\) 时要求在真实 \(u^r>1/\rho\) 处具有增长的相对涡量。这里的单位阈值来自 (22) 的径向检验，未推至 \(2/\rho\) 或任何更高固定阈值。

## 4. 还没有得到什么

这项后果是同段同点的必要条件。它与 (19) 用到同一个父解和接收，但尚未把 (26) 中的点识别为 (19) 中真正被读取的那些命中点。即使符号固定，也不能把全段中所有同号的角涡量都归因到同一接收。基本预算在这里控制的是 \(\int s^2\Omega^2d\Lambda\)，(26) 要求的是去掉 \(s^2\) 的读数。在 \(s\to0\) 时二者可以差很多，尚无超支结论。
