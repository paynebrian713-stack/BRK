# 三个有符号读取及其源估计

2026-12-26 · NS-01 · [摘要](README.md) · [压力与旋度](pressure.md) · [输运](transport.md) · [后果](gates.md)

## 1. 压力用的两个加权算子

采用[式 (4)–(5)](pressure.md)。对输入 \(q\) 记 \(\|q\|_w=\|r q\|_{2,\xi}\)。有
\[
       \|\mathcal A q\|_w\le\tfrac23\|q\|_w,\qquad
       \|\mathcal R q\|_w\le\tfrac{\sqrt3}2\|q\|_w .               \tag{12}
\]
第一式由 \(\partial_r\mathcal A q=-q/r\) 和分部积分
\(\int r^2(\mathcal A q)^2dr=\tfrac23\int r^2(\mathcal A q)q\,dr\) 得出。

第二式先取离轴紧支撑光滑输入。按轴向频率 \(\zeta\) 写 \(p=\widehat{\mathcal R q}\)，则
\[
 (-\partial_{rr}-r^{-1}\partial_r+r^{-2}+\zeta^2)p
                          =i\zeta\,\partial_r\widehat q .
\]
乘 \(r^2\overline p\) 积分取实部。令 \(a_1=\|r p'\|_2^2,\ b_1=\|p\|_2^2,\ W=|\zeta|\|rp\|_2\)，范数取 \(dr\)。于是
\[
 a_1+b_1/2+W^2
  \le|\zeta|\|r\widehat q\|_2\|rp'+2p\|_2,\quad
 \|rp'+2p\|_2^2=a_1+2b_1\le3(a_1+b_1/2).
\]
末步用 \(b_1\le4a_1\)，可由 \(\int (r|p|^2)'dr=0\) 及 Cauchy–Schwarz 得到。左端至少为 \(2W\sqrt{a_1+b_1/2}\)，故非零频率上有目标界，Plancherel 给出 (12)。零频率为零测集。紧支撑输入的 Newton 解在轴上径向导数为 \(O(r)\)，在远端该混合导数为 \(O(|X|^{-3})\)，再求一阶导数多一阶衰减。故相应加权平方量有限，可在几乎每一频率上先截断分部积分，再放宽。稠密性给出加权延拓。同时在普通三维 \(L^2\) 和此权下逼近，和真实切片的压力公式相符。

## 2. 直接与间接压力读取

在任意有限正规前缀，给同一批出生点权重 \(\alpha\)，定义
\[
 \begin{split}
  \mathsf B_T(\alpha)&=\int_a^T\int g^2\mathcal P[h_\alpha]\,d\mu dt,\\
  \mathsf D_T(\alpha)&=\int_a^T\int g^2\{\partial_r p_\theta[\alpha F]
                                     -\alpha F/r\}\,d\mu dt .
 \end{split}
\]
第一项用真实漂移生成的 \(h_\alpha\)，第二项按同一权在出生时刻直接读取，含全部相应离心项。\(\mathsf B_T^{\rm old}\) 另读入口涡量。记
\[
 \begin{split}
 dM_b &=\Lambda_T(s)(r+R_T(s))^2 J^2\,d\mu ds,\qquad
 dM_d =r^3 J^2\,d\mu ds=F^2\,d\xi ds,\qquad
 M=M_b+M_d .
 \end{split}
\]
下文 \(M_i(E)\) 表示积分在时空集合 \(E\) 上，无自变量表示该前缀总量。这里 \(M\) 记源的测度，与上次的带权终值不同。则
\[
 \begin{split}
 |\mathsf B_T(\alpha)|&\le C_b\sqrt{Y_T\int\alpha^2dM_b},
                   \qquad C_b=5\sqrt6/3,\\
 |\mathsf D_T(\alpha)|&\le\sqrt{Y_T\int\alpha^2dM_d},\\
 |\mathsf B_T(\alpha)+\mathsf D_T(\alpha)|
                   &\le C_p\sqrt{Y_T\int\alpha^2dM},
                   \qquad C_p=\sqrt{53/3},\\
 |\mathsf B_T^{\rm old}|&\le C_a\sqrt{Y_T}.
 \end{split}                                                     \tag{13}
\]
确实 \(g^2\) 的时空 \(L^2(d\xi dt)\) 范数为 \(\sqrt{Y_T}\)，另一个因子为 \(r\mathcal P[h_\alpha]\)。由 (12) 和[式 (11)](transport.md)，后者的范数至多
\(\sqrt3(1+2/3)\sqrt{2\int\alpha^2dM_b}\)。对入口只有 \(\Lambda_T(a) E_{\rm old}(a)\)，由[式 (6)、(8)](transport.md) 一致有界。直接项用[上次式 (2)–(4)](../swirl-pressure-20261226/projection.md) 的收缩
\(q\mapsto q-r\partial_r p_\theta[q]\) 在 \(L^2(d\xi)\) 上的结论。最后用两维 Cauchy–Schwarz。即使对每一项先取接收时空积分的绝对值上界，估计也成立。分解后真正使用的仍然是原符号之和。

## 3. 不经过压力的检验

定义
\[
 \begin{split}
  \mathsf W_T(\alpha)&=-2\int_a^T\int g g_z h_\alpha\,d\mu dt,\\
  l_1(s)&=\int_s^T\|g(t)\|_\infty dt,\qquad
  l_2(s)=\left(\int_s^T\int g^2\,d\xi dt\right)^{1/2},\\
  l(s)&=\min(l_1(s),2l_2(s)),\qquad
  dM_w=l(s)(r+R_T(s))^2 J^2d\mu ds .
 \end{split}
\]
令 \(\mathsf W_T^{\rm old}\) 对应入口部分。由[式 (3)](pressure.md)
\[
 H=I+2\mathcal B=\mathsf W_T^{\rm old}+\mathsf W_T(1),\qquad
 |\mathsf W_T^{\rm old}|\le C_a\sqrt{\mathcal B_z},\qquad
 |\mathsf W_T(\alpha)|\le 2\sqrt{2\mathcal B_z\int\alpha^2dM_w}.   \tag{14}
\]
证明先控制 \(\int g h_c^2d\mu dt\)。直接用 \(E_c(t)\le N_c([a,t])\) 并交换时间顺序，得到上界 \(\int l_1 dN_c\)。另按平面测度将 \(g\) 和 \(r h_c^2\) 配对，由[式 (9)–(10)](transport.md) 得
\[
 \int_a^T\int g h_c^2d\mu dt
 \le\sqrt2\int_a^T\|g\|_{2,\xi}\sqrt{E_c Z_c}\,dt
 \le2\int_{[a,T]}l_2\,dN_c .
\]
要把两个权的较小值放在积分内，先按出生时刻 \(l_1\le2l_2\) 与其补集分开演化，再用 \((h_1+h_2)^2\le2(h_1^2+h_2^2)\)。由此上界为 \(2\int l\,dN_c\)，与 \(g_z\) 配对即得 (14)。没有交换最小值和积分。入口用任一条界即可。

若 \(E_a=\int|u(a)|^2d\mu\)，则
\[
 l_2(s)\le E_a^{1/4}(T-s)^{1/4}
       \left(\int_s^T\|v/r\|_{2,\mu}^2dt\right)^{1/4} .           \tag{15}
\]
这是 \(\int g^2d\xi\le\|v\|_{2,\mu}\|v/r\|_{2,\mu}\) 再对时间用 Cauchy–Schwarz。特别地，取上端 \(T_*\) 时 \(l_*(s)=o((T_*-s)^{1/4})\)。该权在两种压力分支均有效。

## 4. 三项的含义和范围

\(\mathsf B_T\) 读同一份旋流通过涡量对后来子午压力的作用，\(\mathsf D_T\) 读它当时的压力和离心作用，\(\mathsf W_T\) 读它后来在原向内区域与 \(g_z\) 的有符号配合。前两项按 (1) 合并，第三项用于检验 \(H\)，不能另加在 (1) 上。这些是固定真实系数后的线性等式，若真的改变初值，漂移和接收也会改变，以上公式不作这种推断。
