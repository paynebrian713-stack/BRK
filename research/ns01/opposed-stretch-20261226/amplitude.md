# 一次四次量增长必须把多少接收质量送到高幅度

2026-12-26 · NS-01 · [判断](README.md) · [记号](joint.md) · [脉冲前段](windows.md)

## 1. 先排查已有约束

沿用[上游环量界 (4)](../ns01-maintenance-review-20261225/proof.md)，在同一条解上
\[
       |rf|\le C(1+r),\qquad F=f^2\le C_\Gamma(1+r^{-2}).
\]
这只用固定正截点以后的速度时间一范数和环量方程的比较，不额外假定全空间初始环量有界。由
\[
 V^2=\left(\int |f|\,|f|^3d\mu\right)^2
 \le \|{\bf u}(a)\|_2^2\int F^3d\mu
 \le C_\Gamma\|{\bf u}(a)\|_2^2 V(1+\mathcal A)
\]
已有 \(V\le C_a(1+\mathcal A)\)。[上次修订标量模型 (22)](../short-axial-return-20261226/pulses.md) 在脉冲间指定 \(V\asymp e^{2\sigma/3}\)、\(\mathcal A=e^{\sigma/2}/4\)，违反这条更早就能使用的限制。上次说它通过当时列出的两条切片检验仍成立，但无需等到前段涡量检验就能否定该组完整数据。下面给出一条与实际时间费用相联的加强。

## 2. 截断只作用于增长证明

在任意 \(I=[s,t]\) 上设
\[
 E_B(I)=\int_I Y(u)du,\qquad B_V(I)=\int_I V(u)du,\qquad
                         V(t)\ge2V(s)>0 .
\]
对 \(k>0\) 令 \(T_k(F)=F^2-(F-k)_+^2\)。它是凸函数，导数 \(2\min(F,k)\)。由旋流方程
\[
 (\partial_u+B\cdot\nabla-\Delta_3)F
                  =-2UF-2|\nabla f|^2-2F/r^2 ,
\]
积分链式法则、无散性及扩散的有利符号给
\[
 \begin{split}
 \int T_k(F(t))d\mu
  &\le V(s)+4k\int_I\!\int U_- F\,d\mu du\\
  &\le V(s)+4k\sqrt{E_B(I)B_V(I)} .
 \end{split}                                                       \tag{12}
\]
可先平滑凸函数，在无穷远加截断。\(T_k\le F^2\)，固定正规前缀所有右侧项可积，轴上 \(F=O(r^2)\)，放宽后无轴端输入。若 \(E_B=0\)，让 \(k\to\infty\) 已与增长矛盾。否则取
\[
                         k_I=\frac{V(t)}{16\sqrt{E_B(I)B_V(I)}} .
\]
由于左侧至多为 \(3V(t)/4\)，在接收时刻
\[
 \int_{\{F>k_I\}}Q\,d\mu
      \ge \frac{\int(F-k_I)_+^2d\mu}{V(t)}
      \ge \tfrac14 .                                               \tag{13}
\]
这不是更换接收分布。它约束原 \(Q=F^2/V\) 自己有多少质量必须处于高幅度。

由 \(F\le C_\Gamma(1+r^{-2})\) 和 \(F^2\ge k_I^2\) 于该集合，
\[
 \boxed{\quad
 1+\mathcal A(t)\ge k_I/(4C_\Gamma),\qquad
 \|Q(t)\|_2^2\ge\frac{k_I^2}{4 V(t)}
        =\frac{V(t)}{1024 E_B(I)B_V(I)} .
 \quad}                                                           \tag{14}
\]
后者也给出 \(C_S^3\mathcal D(t)^{3/2}\ge\|Q(t)\|_2^2\)，用 \(W\) 的二、六范数插值。一个时段内若用很少的子午耗散完成四次量翻倍，就需要更集中的实际接收。不能将这一必要耗散再加到[速度切换费用](switching.md) 上。

## 3. 对增长包络的推论

写 \(h(t)=T_*-t,\ \sigma(t)=\log(h(a)/h(t))\)。若在整个晚期有
\[
                 c h^{-\alpha}\le V\le C h^{-\alpha},
                  \qquad 0<\alpha<1 ,
\]
固定充分大的 \(b>0\)，每个晚时刻 \(t\) 取 \(\sigma(s)=\sigma(t)-b\)。则 \(V(t)\ge2V(s)\)，\(B_V(I)\le C_b h(t)V(t)\)。由动能 \(E_B(I)\to0\)。故
\[
 \begin{split}
 (1+\mathcal A(t))h(t)^{(1+\alpha)/2}
      &\ge c_b E_B(I)^{-1/2}\longrightarrow\infty,\\
 h(t)\|Q(t)\|_2^2 &\ge c_b/E_B(I)\longrightarrow\infty,\qquad
 h(t)^{2/3}\mathcal D(t)\longrightarrow\infty .
 \end{split}                                                       \tag{15}
\]
对 \(\alpha=2/3\)，轴商费用必须超过任意固定倍数的 \(h^{-5/6}\)。这比简单地让间隙中的 \(\mathcal A\) 追上 \(V\) 还强。此增长率的时间积分仍可有限。一般首次奇异必要报告只沿一列终点约束增长，没有给出这里的双侧包络。缺少该包络时可直接用 (12)–(14) 检验实际翻倍段。

在同一包络下还可按整数对数时段 \(J_n=\{n<\sigma<n+1\}\) 合计。令 \(I_n^*=\{n-b<\sigma<n+1\}\)，则
\[
 \int_{J_n}\|Q(t)\|_2^2dt\ge c_b/E_B(I_n^*),\qquad
 \sum_{n\ {\rm late}}\left(\int_{J_n}\|Q(t)\|_2^2dt\right)^{-1}<\infty .
\]
第一式按 \(dt/h=d\sigma\) 积分，第二式用 \(I_n^*\) 的有界覆盖。这里合计的是倒数，不是把重叠区间各算一份不交的耗散。
