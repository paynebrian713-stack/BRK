# 旋流承担大份额净功时，原增长积分必须落在哪里

2026-12-26 · NS-01 · [摘要](README.md) · [压力](projection.md) · [旋流演化](storage.md) · [距离](distance.md)

以下只对同一真实前缀积分，采用前文的 \(\sigma=\eta=1,\ \beta=5/4\)。令
\[
 I=\int_a^T Ddt,\quad D=\int x^3\,\frac{d\xi}{r^4},\qquad
 I_Y=\int_a^T Ydt,\quad Y=\int x^4\,\frac{d\xi}{r^4},\qquad
 x=(-ru^r-1)_+,\quad m=|\Gamma|^2=r^2F .
\]
这里 \(I,I_Y\) 都依赖 \(T\)。定义两种**扣除指定费用后**的累计净功
\[
 Q_\theta=\int_a^T(P_\theta-Y/2)dt,\qquad
 Q_b=\int_a^T(P_b-2B)dt-A(T)+A(a).
\]
于是由[原等式 (1)](projection.md)
\[
 Q_\theta+Q_b=2I .                                               \tag{25}
\]
如果有有限首次奇异且旋流非零，沿[原必要报告](storage.md)有
\(I\ge(1/(8C_*)-o(1))S\to\infty\)。以下结论对任何 \(I\to\infty\) 的前缀序列都成立。任选固定 \(0<c<1\)，在每个前缀上至少有一个条件成立
\[
           Q_b\ge(1-c)I,\qquad\text{或}\qquad Q_\theta\ge(1+c)I . \tag{26}
\]
例如 \(c=1/2\)，若子午净功低于 \(I/2\)，旋流净功就要超过 \(3I/2\)。下文检验第二种情况，不假定它自动出现。

## 1. 用 \(D\) 控制恢复和梯度

在[式 (7)](storage.md) 中用
\[
             x\le 1/6+(16/3)x^3\quad(x\ge0).
\]
两侧之差为 \((4x-1)^2(2x+1)/6\)。由 (8)，
\[
 \frac{M(T)}3+\int_a^T\left(\frac{U_4}{12}+H_\chi+N_\chi\right)dt
 \le C_a+\frac{16}{3}\int_a^T\int\chi\,m^2 x^3\frac{d\xi}{r^4}dt
 \le C_a+\frac{16}{3}G_0^4 I .                                    \tag{27}
\]
其中 \(G_0=\sup_{a\le t<T_*,r\le 2R_0,z}|\Gamma|\) 是固定柱上的界。常数 \(C_a\) 与 \(T\) 无关，允许依赖同一条解的数据。特别地
\(\int U_4dt\le C_a+64G_0^4 I\)。
由[式 (5)](projection.md)，只要 \(Q_\theta\ge0\)，就有
\[
                I_Y\le\int_a^T U_4dt\le C_a+64G_0^4 I .           \tag{28}
\]
确实 \(I_Y\le2\int P_\theta dt\le\sqrt{I_Y\int U_4dt}\)，零值另计。这使[相对距离误差 (23)](distance.md) 在这里能压到 \(I\) 的任意小比例加常数。未在所有历史上假设 \(I_Y=O(S)\)。

## 2. 还可用掉原先留下的径向梯度

记 \(d\lambda=r^{-4}d\xi,\ q=r\partial_rm-3m/2\)，则
\[
 H_\chi=\int\chi\{q^2+|r\partial_z m|^2\}d\lambda .
\]
以一个有上限的函数完成平方
\[
 a_0(m)=\tfrac3{10}m\min(m,5/4),\qquad
 A_0(m)=\int_0^m a_0(v)dv,\qquad
 J_0(m)=a_0(m)^2+6A_0(m)-3m a_0(m).
\]
交叉项在径向积分后满足
\[
 \int\chi\,2q a_0(m)\,d\lambda
 =\int\chi(6A_0-3ma_0)d\lambda-2\int r\chi'A_0\,d\lambda .
\]
径向权是 \(r^{-4}dr\)，故分部积分系数为 \(6\)。轴上 \(m=O(r^4)\)，外端有截断。也可先限于紧的轴向区间，再按正规切片的可积性放宽。于是
\[
 -H_\chi=-\int\chi\{(q+a_0)^2+|r\partial_zm|^2\}d\lambda
           +\int\chi J_0(m)d\lambda-2\int r\chi'A_0\,d\lambda .    \tag{29}
\]
最后一项在时间上绝对可积，因为 \(A_0\le3m^2/16\) 且 \(\chi'\) 只在固定外环非零。分段计算得到
\[
 J_0(m)=\begin{cases}
  9m^4/100-3m^3/10,&m\le5/4,\\
  9m^2/64-75/128,&m\ge5/4.
 \end{cases}
\]
将 (29) 代入[全前缀式 (10)](storage.md)，把原 \(\Phi\) 的正负两项先合并，改用
\[
 \Psi(x,m)=(5x/4-3/16)m^2-x^2m/2-x^3+\tfrac54J_0(m).
\]
用 \(\mathcal C(t)=\int g^2F d\xi\) 表示同点离心功的大小。这次配方后保留的所有非负费用为
\[
 \begin{split}
 \mathcal J(t)={}&\mathcal L_1+\tfrac54N_\chi
       +\int(1-\chi)(g^2F/2+g^3/r)d\xi\\
     &+\tfrac54\int\chi\{(q+a_0)^2+|r\partial_zm|^2\}d\lambda .
 \end{split}
\]
其中 \(\mathcal L_1\) 见[式 (6)](projection.md)，已经包含配方中的部分离心效应，\(\mathcal C\) 不另行扣除。令
\(e_1=e-(5/2)\int r\chi'A_0d\lambda\)，则有精确等式
\[
 Q_\theta-I+\tfrac5{12}\{M(T)-M(a)\}+\int_a^T\mathcal Jdt
      =\int_a^T\int\chi\,\Psi(x,m)d\lambda dt+\int_a^T e_1dt .   \tag{30}
\]
未同时再扣原 \(H_\chi\)，\(M(T)\) 非负，\(e_1\) 可积。

**正项只能出现在更窄的区域。** 对固定 \(m\)，\(5xm^2/4-x^2m/2-x^3\) 在 \(x=m/2\) 处达到 \(3m^3/8\)。故 \(0\le m\le5/4\) 时
\[
   \Psi(x,m)\le m^2(-3/16+9m^2/80)\le-3m^2/256 .
\]
在 \(m>5/4\) 时有
\[
   \Psi=(5x/4-3/256)m^2-x^2m/2-x^3-375/512 .
\]
所以 \(\Psi>0\) 要求
\[
             |\Gamma|>\sqrt5/2,\qquad 3/320<x<5m/2 .              \tag{31}
\]
环量下限比[未用径向梯度的 (13)](storage.md) 高，\(x\) 的下限却更低。这是另一条配方的条件，不能直接要求两式在同一点都成立。

记 \(\mathcal A=\{r<2R_0,\ \Psi(x,m)>0\}\)，定义
\[
 I_{\mathcal A}=\int_a^T\int_{\mathcal A}\chi x^3d\lambda dt,
 \qquad K_0=\tfrac54(320/3)^2G_0^4.
\]
在 \(\mathcal A\) 上 \(\Psi\le5xm^2/4\le K_0x^3\)。从 (30) 得
\[
 \boxed{\qquad Q_\theta\le I+K_0 I_{\mathcal A}+C_a,\qquad
 Q_\theta\ge(1+c)I\ \Longrightarrow\
             K_0 I_{\mathcal A}\ge cI-C_a .\qquad}                 \tag{32}
\]
若 \(G_0=0\)，第二种情形在 \(I\to\infty\) 时直接排除。对固定解和非零 \(G_0\)，(32) 要求原 \(D\) 的正比例落在同点区域，比例可很小。该结论也适用于任意固定的小柱，截断费用依赖柱半径，不能把它改成逐窗重选的半径。

## 3. 靠近轴且距离可比的有符号压力功也必须够大

仍在 \(Q_\theta\ge(1+c)I\) 的前缀上工作。给定 \(\epsilon>0\)，由 (28) 和[式 (23)](distance.md) 可把 \(P_\theta+\mathcal C\) 换为 \(P_{\rm mid}\)，累计绝对误差至多 \(\epsilon I+C_\epsilon\)。所有参数先于终点固定。下面将接收速度及来源环量也限制住。

写 \(P_{\rm mid}=\int g^2\,K_{\rm mid}(\chi F)d\xi\)，其中 \(K_{\rm mid}\) 包括[式 (21)](distance.md) 的分界修正。取核的绝对值仍有
\[
 \||K_{\rm mid}|H\|_{2,\xi}\le C_{\rm mid}\|H\|_{2,\xi},\qquad
 |K_{\rm mid}|(\chi F)\le C_{\rm mid}G_0^2/r^2 .                 \tag{33}
\]
这里 \(|K_{\rm mid}|\) 表示核先取绝对值。确实在 (22) 上核至多 \(C_{\rm mid}/r^2\)，两个方向的截面积分别为 \(O(r^2),O(\rho^2)\)，且 \(r\) 与 \(\rho\) 之比有界。第二式还用了 \(F(\rho,\zeta)\le G_0^2/\rho^2\)。常数随已经选定的 \(\tau,\delta,L_0\) 变化。

* 删掉 \(x\le l\) 的接收，因 \(\int_{x\le l}g^4d\xi dt\le l I\)，由 (27)、(33) 损失至多 \(C_{\rm mid}\sqrt{l I(C_a+64G_0^4 I)}\)。
* 删掉 \(x\ge L\) 的接收，因 \(x^2\le x^3/L\)，损失至多 \(C_{\rm mid}G_0^2 I/L\)。
* 只对留下的接收，删掉 \(|\Gamma(\rho,\zeta)|\le b_0\) 的来源，第二个 (33) 可用 \(b_0\) 代 \(G_0\)。损失至多 \(C_{\rm mid} b_0^2 I/l\)。

先选 \(l>0\) 小和 \(L<\infty\) 大，再选 \(b_0>0\) 小。把这三项及 (23) 的误差总和压到 \(cI/2+C_a\)。令 \(P_{\rm sel}\) 为留在 (22)、\(l<x<L\)、\(|\Gamma(\rho,\zeta)|>b_0\) 中的有符号积分，保留原修正。于是
\[
 \boxed{\quad \int_a^T P_{\rm sel}dt
 \ge (1+c/2) I+\tfrac12 I_Y+\int_a^T\mathcal Cdt-C_a .\quad}       \tag{34}
\]
这里常数和各距离、速度界可以依赖 \(c\) 和固定解。式 (34) 的接收也占 \(I\) 的正比例，因为其绝对贡献由 (33) 至多是对应 \(D\) 积分的 \(C_{\rm mid}G_0^2/l\) 倍。若再删去 \(d\ge\ell_p,\ p>1/3\)，在首次奇异必要报告上只多 \(o(I)\) 的误差。对分界修正也成立，因为该核除去 \(r\) 后在 \(d\asymp\tau r,\ \rho\asymp r\) 上同样满足[式 (17)](distance.md)，常数可依赖 \(\tau\)。

## 4. 两次检验之间还缺什么

(32) 和 (34) 在同一条历史、同一批前缀上同时必要，二者使用同一份 \(Q_\theta\)，不能相加。(32) 找到维持旋流四次量的同点区域，(34) 找到实际接收正功所需的源和接收范围。两群各占正比例仍可能完全错开，连发生时段重合都尚未证明。也没有从大 \(D\) 反推实际 \(\mathcal N\) 增长。

[后续的局部输运证明](transfer.md) 继续把 (34) 的接收检验固定，将源上的 \(F\) 按来自 (32) 区域的演化份额和其余份额拆开，保留原符号。在这项明确的分配下，式 (40)–(44) 把恢复和接收接了起来。另一条必查分支是 (26) 中的 \(Q_b\)，它尚未得到小于 \((1-c)I\) 的上界。
