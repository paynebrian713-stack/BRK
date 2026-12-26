# 隔开一整段再接收，怎样计算原来的带符号功

2026-12-26 · NS-01 · [摘要](README.md) · [移动参考解](affine.md) · [真实形变误差](defect.md) · [合并估计](selection.md)

## 1. 固定同一条解和上次的反差

基准 [e81c7f8578caf267f115a2cd49c64bcf1e9ddc44](https://github.com/paynebrian713-stack/BRK/commit/e81c7f8578caf267f115a2cd49c64bcf1e9ddc44)。采用[上次 (23)–(33)](../meridional-pressure-20261226/axial.md)。三维全空间、无外力、黏性一、光滑有限能量轴对称不可压 NS 强解，初值无散且在 \(H^k,\ k\ge3\)。取非零旋流，固定 \(0<a<T<T_*<\infty\)，\(T_*\) 为候选首次奇异时刻。所有演算先在正规前缀上进行。记
\[
 d\mu=r\,dr\,dz,\quad B=(v,b)=(u^r,u^z),\quad f=u^\theta,\quad
 F=f^2,\quad J=F/r^2,\quad V=\int F^2d\mu,\quad W=F/\sqrt V,
\]
\[
 \Pi=W^2,\quad \mathcal A=\int \Pi/r^2d\mu,\quad
 \mathcal D=\int|\nabla W|^2d\mu,\quad
 \mathcal N=\tfrac14\log(V/V(a)),\quad
 S(T)=\log((T_*-a)/(T_*-T)).
\]
\(\mathcal S(t,s)\) 是原漂移下
\[
  (\partial_t+v\partial_r+b\partial_z-\Delta_5)G=0,\qquad
  \Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}
\]
的演化。反演 \(\mathcal U=\partial_z(-\Delta_5)^{-1}\) 以向内为正。记
\(\langle p\rangle_t=\int p\Pi(t)d\mu\)，包括所有符号。真实 \(G=(\partial_z v-\partial_r b)/r\) 的源为 \(\partial_z J\)，\(\mathcal N'=\langle\mathcal U G\rangle_t-\mathcal A-3\mathcal D/4\)。

令 \(h_j=2^{-j}(T_*-a),\ t_j=T_*-h_j,\ I_j=[t_j,t_{j+1})\)，
\[
 e_j=\int_{I_j}\int(J+|f_z|^2)d\mu ds,\qquad \ell_j=C_\varphi e_j/\delta .
\]
沿用上次的非负光滑紧支撑单位质量核 \(\varphi\)，支撑在 \([-1,1]\)，\(C_\varphi=\max(1,\|\varphi'\|_1)\)，\(\delta=\delta_*/4\)。所有结论允许核不对称。对零耗散段取零输入。对有界可测出生权 \(\alpha\)，设
\[
 L_{\ell}=\partial_z(1-\varphi_\ell *_z),\qquad
 q_{j,\alpha}(s)=
      L_{\ell_j}\{\mathbf1_{r<\ell_j}\alpha(s)J(s)\},\quad s\in I_j .
                                                               \tag{1}
\]
这里先选择源，再平均、求导。因此权为一时正好是上次的反差源，权相加时源严格相加。选择在卷积前的轴向点上，卷积后的函数可延伸到邻近位置。绝不在导数之后把同一掩码再乘一遍。按[上次输运能量式 (8)](../meridional-pressure-20261226/transport.md) 或直接用 \(d\mu\) 测试，轴向散度输入可由括号中函数的时空平方范数定义，允许用光滑权逼近。

## 2. 每个出生段只计算一次后续总功

令 \(G_{j,\alpha}\) 从 \(t_j\) 的零入口用 (1) 演化，在 \(t_{j+1}\) 之后按同一无源漂移继续。该标签只为线性分配，真实涡量不重置。接收时刻 \(t\in I_n\) 时，\(j\le n-2\) 属于旧源。对任意终点 \(T\) 定义
\[
 c_j=t_{j+1}+h_j/8,\qquad
 P_j(\alpha;T)=\int_{t_{j+2}}^T\langle\mathcal U G_{j,\alpha}(t)\rangle_tdt .
\]
若 \(T\le t_{j+2}\) 取零。\(c_j\) 位于不接收该标签的中间段。对 \(s\in I_j\)，
\[
 h_j/8\le c_j-s\le5h_j/8,\qquad t_{j+2}-c_j=h_j/8.
\]
用 \(\mathcal R_T\) 表示当段及上一段的原接收积分，即
\(\sum_n\int_{I_n\cap[a,T]}\langle\mathcal U(G_{n,1}+G_{n-1,1})\rangle_tdt\)，负下标为零。假想首次奇异要求在原必要报告 \(\mathcal N(T)\ge(1/8-o(1))S(T)\) 上有
\[
 \boxed{\quad
 \mathcal R_T+\sum_{j:t_{j+2}<T}P_j(1;T)
    -\int_a^T(\mathcal A+9\mathcal D/16)dt
             \ge(3/32-o(1))S(T) .
 \quad}                                                         \tag{2}
\]
这是上次 (32) 的放宽版本。负项在整个前缀只扣一次。对当段若终点尚未到段尾，\(\ell_n\) 仍由整段真实耗散确定，故此分解是事后检验。

## 3. 把已隔开的接收写成有界泛函

令
\[
 \mathcal P_{j,T} H=\int_{t_{j+2}}^T
           \langle\mathcal U\mathcal S(t,c_j)H\rangle_tdt .
\]
有 \(P_j(\alpha;T)=\mathcal P_{j,T}G_{j,\alpha}(c_j)\)。以下常数不依赖 \(j,T\)。由上次 (27) 和 \(\int\Pi d\mu=1\) 得
\[
 |\mathcal P_{j,T}H|\le C_H\log 3\,\|H\|_{1,\mu},\qquad
 |\mathcal P_{j,T}H|\le C h_j^{3/4}\|H\|_{2,\mu} .                 \tag{3}
\]
第一式中 \((T_*-c_j)/(t_{j+2}-c_j)=3\)。第二式用上次 (24) 的迭代从 \(p=4\) 开始，得 \(L^2\to L^\infty\) 界 \(C(t-c_j)^{-3/4}\)。在上次 (25) 的三维核中以 \(\sqrt{t-c_j}\) 分内外，内部用上确界，外部用平方范数和无源平方收缩，得 \(C(t-c_j)^{-1/4}\|H\|_2\)。再对接收时间积分即得。两式也控制时间积分内先取读数绝对值的版本。

因此存在 \(\|\psi_{j,T}\|_\infty\le C_H\log3\)，使
\(\mathcal P_{j,T}H=\int\psi_{j,T}H\,d\mu\)。它由真实后段演化、反演及原 \(\Pi\) 一起确定。后面将保留此泛函的符号，不在每个接收段单独重选方向。即使后段很长，一个出生段的费用也只用一次。
