# 将恢复区域与实际压力接收接起来

2026-12-26 · NS-01 · [摘要](README.md) · [同前缀的两项必要条件](share.md) · [压力分解](projection.md) · [距离估计](distance.md)

沿用[式 (25)–(34)](share.md)，特别是 \(\beta=5/4,\ \sigma=\eta=1\)。以下给出一种固定的因果分配，接续那里的两项必要条件。所有系数都从原解读取。它追踪的是四次量等式中一项正贡献的去向，不主张找到了唯一物质来源。没有修改 NS 方程或重解另一条速度历史。

## 1. 配方后仍有局部输运等式

在 \(r>0\) 的子午平面，写
\[
  W=F^2=f^4,\quad m=r^2F,\quad n=(1-rw)_+,\quad x=(rw-1)_+,
  \qquad H=r^2 W=m^2/r^2 .
\]
本页 \(H\) 是密度，\(\int\chi H\,d\xi=M\)，区别于梯度费用 \(H_\chi\)。用[径向配方 (29)](share.md) 的 \(a_0,A_0,J_0,q,\Psi\)，令
\[
 \begin{split}
  d_1&=v+\frac{3}{2r}-\frac{6A_0(m)}{r m^2},\qquad d_2=b,\\
  \mathscr P H&=\partial_t H+\operatorname{div}_{r,z}(dH)-\Delta_{r,z}H,
                \qquad d=(d_1,d_2),\\
  E&=(q+a_0(m))^2+|r\partial_zm|^2,\qquad
  j=\frac3{\beta r^4}\Psi_+(x,m),\\
  k&=\frac3{r^2}\left(x-n-\frac14+\frac{J_0(m)}{m^2}
                               -\frac{\Psi_+(x,m)}{\beta m^2}\right).
 \end{split}
\]
分母 \(m^2\) 处的三个比值都在 \(m=0\) 延拓为零。因为 \(\Psi_+=0\) 在 \(m\le5/4\) 成立，其比值在该区域恒为零。则有
\[
                 \mathscr P H=kH+j-\frac{3E}{r^4}.               \tag{35}
\]
这里 \(j\ge0\) 只出自[式 (31)](share.md) 的同点区域。拆出 \(j\) 时在 \(k\) 中同步减去了对应项。

核对通量可从[四次方程 (7) 之前的原式](storage.md) 出发。先用漂移 \((v+3/r,b)\) 作用于 \(H\)，右侧为 \(3(x-n)W-3r^2|\nabla F|^2\)。径向漂移再减 \(3/(2r)\) 后，右侧变为
\[
   3(x-n-1/4)W-3\{q^2+|r\partial_zm|^2\}/r^4 .
\]
将 \(q\) 换成 \(q+a_0\) 产生 \(3J_0/r^4+6\partial_r(A_0/r^3)\)。把最后的散度移到左边，正好给出 \(d_1\)。这一步改变的是等式中的通量表示，\(d_1\) 不等于真实径向速度。

## 2. 从同一初时刻连续追踪

设 \(D_N=(1/N,N)\times(-N,N)\) 为递增矩形，\(N\ge2\)。对每个正规前缀，在 \(D_N\) 上解零初值、零侧边界的线性问题
\[
 \mathscr P U_{N,\epsilon}
    =\left(k-\frac{3E}{r^2(m^2+\epsilon)}\right)U_{N,\epsilon}+j,
                       \qquad \epsilon>0 .                       \tag{36}
\]
取 \(U_N=\lim_{\epsilon\downarrow0}U_{N,\epsilon}\)，再令 \(U=\lim_{N\to\infty}U_N\)。定义
\[
 \lambda=\frac{U}{H}\quad(H>0),\quad
 \lambda=0\quad(H=0),\qquad
 F_s=\lambda F,\quad F_o=(1-\lambda)F .                           \tag{37}
\]
\(U\) 用的是平面密度 \(H\) 的份额。用同一份额线性分摊压力输入 \(F\)，所以 \(F_s+F_o=F\)。不把 \(F_s^2+F_o^2\) 当作 \(W\)。

**构造及边界。** 固定 \(N,\epsilon,T<T_*\) 时，矩形离轴，漂移及其散度、零阶系数有界，局部 Hölder 连续。矩形的 Dirichlet 热方程迭代给出解。具体可把漂移写成一阶项加散度系数，在短段用热算子的上确界界和梯度界 \(C(t-s)^{-1/2}\) 对 \(U,\nabla U\) 作压缩，再连接有限段。梯度界可由各坐标奇反射后高斯核的一阶导数积分得到。以下积分仅需内部正则性，比较可先减去足够大的指数增长因子再对负部作能量检验。

比较给 \(U_{N,\epsilon}\ge0\)，减小 \(\epsilon\) 时它单调下降。对相同的 \(\epsilon\)，扩大矩形时解单调增加。由 (35)，\(H\) 满足 (36) 的右侧再减去
\[
                 \frac{3E}{r^4}\frac{\epsilon}{m^2+\epsilon}.
\]
在每个固定紧矩形和时间段上 \(E\le C_{N,T}m\)，因为 \(m=(rf)^2\)，故该误差一致为 \(O_{N,T}(\sqrt\epsilon)\)。零阶系数的上界与 \(\epsilon\) 无关，初值和侧边界上 \(U_{N,\epsilon}-H\le0\)。比较得 \(U_{N,\epsilon}\le H+C_{N,T}\sqrt\epsilon\)。因此两次单调极限存在且
\[
                0\le U\le H,\qquad 0\le F_s,F_o\le F .
\]
在 \(\{H>0\}\) 的每个内部紧集上，(36) 的系数收敛，局部弱式给出相同的输运及吸收率 \(k-3E/(r^2m^2)\)。\(U\) 的正输入只有 \(j\)。零点上 \(U=0\)，无需假设商的光滑延拓。若某前缀内从无 \(j\)，该前缀上 \(U=0\)。定义在不同终点的解按唯一性限制到同一早段，因而没有事后选取初值。

## 3. 其余输入的四次量不能自行补回这笔净功

令 \(H_o=r^2F_o^2\)。对任意非负光滑、在开半平面紧支撑的空间检验 \(\varphi\)，有
\[
 \begin{split}
  \int\varphi H_o(T)d\xi+\mathcal G_\varphi
  &\le \int\varphi H(a)d\xi+
   \int_a^T\int\{k\varphi+d\cdot\nabla\varphi+\Delta_{r,z}\varphi\}H_o\,d\xi dt,\\
  \mathcal G_\varphi
  &=\left(\int_a^T\int\varphi\,r^2
                 (|\nabla F_o|^2-2|\nabla F|^2)d\xi dt\right)_+\ge0 .
 \end{split}                                                     \tag{38}
\]
证明用二元函数 \(B(h,u)=h(1-u/h)_+^2\)，\(h>0,\ u\ge0\)。它一次齐次且凸。写 \(\theta=(1-u/h)_+\)，则 \(0\le B_h\le1,\ B_h+B_u=-\theta^2\)，扩散给出 \(2h|\nabla\theta|^2\) 的非负费用。在 \(u=h\) 处一阶导连续，可用正部平方的弱链式法则。

先固定矩形和 \(\epsilon\)，令 \(h=H+\delta,\ u=U_{N,\epsilon}\)。设 \(k_\epsilon\) 为 (36) 中的系数。由 (35) 得
\(\mathscr P h\le k_\epsilon h+j+\delta(\operatorname{div}d-k_\epsilon)\)。利用一次齐次性抵消散度系数，得到
\[
  \mathscr P B(h,u)+2h|\nabla\theta|^2
       \le k B(h,u)-\theta^2 j + O_{N,T,\epsilon}(\delta).
\]
右侧的 \(j\) 项非正。并且
\(r^2|\nabla(F\theta)|^2\le 2r^2|\nabla F|^2+2h|\nabla\theta|^2\)。
先测试并积分，再按 \(\delta\downarrow0,\ \epsilon\downarrow0,\ N\uparrow\infty\) 的次序取极限。零点上 \(F\theta=0,\ B\le H+\delta\)，其余点逐点收敛。对梯度项用局部弱下半连续性，终点项按有界收敛取极限。得到 (38)。特别地，梯度估计没有假定份额在零点可微。

取 \(\varphi\to\chi\)。在每一正规前缀，\(|k|H\) 由常数倍的
\((1+x+n)W\) 控制，常数可依赖该正规前缀的柱环量界。靠轴截断在 \(\rho<r<2\rho\) 上的导数误差由常数倍的 \((1+r|v|)W\) 控制，随 \(\rho\downarrow0\) 消失。这里用到 \(A_0/m^2\) 有界。轴向远端用 \(H\le4R_0^2 W\) 和该正规段上的速度有界性。可先去轴端再去轴向截断，梯度用 Fatou。剩下的固定截断误差
\[
   \int_a^T\int (d_1\chi'+\chi'')H_o\,d\xi dt
\]
绝对值一致有界，理由同[式 (8)](storage.md)。这些步骤先对固定 \(T\) 取极限，只有最后的外环误差需要独立于 \(T\)。

记 \(M_o=\int\chi H_o d\xi\)，\(\theta=1-\lambda\)。由 (38)
\[
 \tfrac\beta3\{M_o(T)-M(a)+\mathcal G_\chi\}
 \le C_a+\int_a^T\int\frac{\chi\theta^2}{r^4}
   \left[\beta(x-n-1/4)m^2+\beta J_0(m)-\Psi_+\right]d\xi dt.      \tag{39}
\]
方括号等于
\[
         \min(\Psi,0)-m^2/8+x^2m/2+x^3-\beta n m^2 .
\]
用 \(P_\theta[G]\) 表示压力及离心项**一起**对输入 \(G\) 的线性作用，接收 \(g^2\) 始终用原解。对 \(F_o\) 用[配方 (6)](projection.md)，扣除 \(Y/2\) 后上界为 \(\int(F_o^2/8-g^2F_o/2)d\xi\)。和 (39) 相加，\(m^2\) 项在柱内相消，剩余的 \(x^2m\) 系数为 \((\chi\theta^2-\theta)/2\le0\)，而 \(\chi\theta^2x^3\le x^3\)。外环的正误差由 \(\int U_{1-\chi}dt\) 控制。于是
\[
 \boxed{\quad
 \int_a^T\{P_\theta[F_o]-Y/2\}dt+
             \tfrac5{12}\{M_o(T)+\mathcal G_\chi\}\le I+C_a .
 \quad}                                                         \tag{40}
\]
费用 \(Y/2\) 仅扣这一遍。\(M(a)\) 只在 \(C_a\) 内出现一次，\(M_o(T)\) 是分配后剩余输入的终值。整体的两项终值仍见[式 (25)、(30)](share.md)。

## 4. 同一份额确实要在接收区留下正功

从 \(P_\theta[F]=P_\theta[F_o]+P_\theta[F_s]\) 和 (40) 直接得到
\[
 Q_\theta\ge(1+c)I\quad\Longrightarrow\quad
 \boxed{\quad
 \int_a^T P_\theta[F_s]dt\ge cI+\tfrac5{12}\{M_o(T)+\mathcal G_\chi\}-C_a .
 \quad}                                                         \tag{41}
\]
这比两群位置各占正比例多出了一项信息。即使允许其余输入共享全部接收端 \(Y/2\) 费用，扣除后超过 \(I\) 的部分仍要由从 \(j\) 追踪来的份额承担，包括它自己的负离心功。

还可对 \(F_s\) 用[距离检验 (21)–(23)](distance.md)。关键是近距离的导数不能从 \(F_s\le F\) 推出。由 (39) 丢掉非正项并用
\(x^2m\le x^3+m^3\)、\(m^3\le G_0^2m^2\) 及[式 (27)](share.md)，得
\[
   \mathcal G_\chi\le C_a+C_{G_0}I,\qquad
   \int_a^T\int\chi r^2|\nabla F_s|^2d\xi dt\le C_a+C_{G_0}I .
\]
第二式使用 (38) 中 \(\mathcal G_\chi\) 的定义，\(F_s=F-F_o\)，以及由 (27) 控制的 \(H_\chi+U_4\)。所以 \(\rho\partial_\rho(\chi F_s)\) 在时空 \(L^2(d\xi dt)\) 中的平方范数同阶有界。对这种输入，(21) 可先在紧环上平滑逼近，靠轴截断导数乘 \(\rho\) 后有界，误差由 \(F_s\) 的平方可积性消失。利用 (19) 及近距离两向积分界即可取极限。

当 \(Q_\theta\ge(1+c)I\) 时仍有 (28)。按[式 (33)–(34)](share.md) 同一顺序选择固定的距离、速度及来源环量参数，把总误差压到 \(cI/2+C_a\)。记 \(P_{\rm sel}[F_s]\) 为该区域内对 \(\chi F_s\) 的有符号压力积分，含分界修正。再记 \(\mathcal C_s=\int g^2 F_s d\xi\)。得
\[
 \boxed{\qquad
 \int_a^T P_{\rm sel}[F_s]dt
   \ge cI/2+\int_a^T\mathcal C_sdt+\tfrac5{12}\{M_o(T)+\mathcal G_\chi\}-C_a .
 \qquad}                                                        \tag{42}
\]
可同时让 (34) 成立，只需按两式中较严的误差要求选同一组参数。此处压力的来源必含 (36) 所追踪的历史份额。某时刻接收正功的地方无须当时正在产生 \(j\)。

**边界。** 上述分配依赖指定的通量、配方和吸收率。它不能说明物质粒子身份、独立旋流源数目、必然存在切换或每次切换的耗散下界。方程 (35) 从原解恒等变形而来，\(j\) 并非新外力。也没有证明 (41) 或 (42) 左边实际达不到所需数值。若 (26) 第一种情形成立，所有压力增长仍可由子午项承担。

## 5. 分成许多来源后，恢复和接收能否落在完全不同的组

仍以 \(Q_\theta\ge(1+c)I\) 为前提。可以防止一个问题，即第一组提供全部恢复量，后一组提供全部正功，分组越细这种错位越严重。

固定一个前缀，取任意有限组非负光滑权重 \(\omega_i(t,r,z)\)，和为一。它们作用在**产生 \(j\) 的点和时刻**，可以细分时间及空间。令 \(U_i\) 为 (36) 中只把右侧的 \(j\) 换成 \(\omega_i j\) 的结果。必须保持原来的 \(k,E,d\) 不变。令 \(F_{s,i}=F U_i/H\)，在零点取零。由有限矩形的线性及有限和的极限，\(\sum_i U_i=U,\ \sum_i F_{s,i}=F_s\)。定义
\[
 \begin{split}
  J_i&=\int_a^T\int\chi\omega_i\Psi_+\,d\lambda_{\!r}dt,\qquad
  I_i=\int_a^T\int_{\mathcal A}\chi\omega_i x^3\,d\lambda_{\!r}dt,
                  \qquad d\lambda_{\!r}=r^{-4}d\xi,\\
  P_i&=\int_a^T\left(P_{\rm sel}[F_{s,i}]-\int g^2F_{s,i}d\xi\right)dt .
 \end{split}
\]
这里 \(\mathcal A\) 是[式 (32)](share.md) 的正项区域，\(P_i\) 允许为负。\(P_{\rm sel}\) 按原解一次性选择，包括其分界修正，不能各组另选或丢掉负功。则有
\[
             \boxed{\quad\sum_i \min(J_i,P_i)\ge cI/2-C_a .\quad} \tag{43}
\]
常数和接收范围都可以在分组前选好，不依赖组数。

**证明。** 任取一批组 \(B\)，令 \(\omega=\sum_{i\in B}\omega_i\)，用 \(\omega j\) 作 (36) 的输入。比较及极限不变。第 3 节凸函数计算中原来的 \(-\theta^2j\) 变成
\[
          (B_h+\omega B_u)j=-\omega\theta^2j+(1-\omega)B_h j
                       \le (1-\omega)j .
\]
此行 \(B_h,B_u\) 是第 3 节函数的偏导数。于是 (39)、(40) 右侧只需增加
\(\frac\beta3\int\chi(1-\omega)j\,d\xi dt=\sum_{i\notin B}J_i\)。
它至多是 \(K_0 I\)，所以导数及所有删区误差仍可用**同一组参数**压到 \(cI/2+C_a\)，没有权重的导数或组数。应用 (41)–(42) 的计算得到
\[
             \sum_{i\in B}P_i+\sum_{i\notin B}J_i\ge cI/2-C_a .
\]
事后取 \(B=\{i:P_i<J_i\}\)，即得 (43)。这是对全历史的检验，给定权重的输运仍然只读取历史前缀。

**按原增长量读出。** 设 \(\mathcal G=\{i:J_i>0,\ P_i\ge c I_i/4\}\)。因 \(J_i\le K_0 I_i,\ \sum_i I_i\le I\)，由 (43)
\[
                   K_0\sum_{i\in\mathcal G} I_i\ge cI/4-C_a .     \tag{44}
\]
还可取一组权重在任意固定 \(a_1<T_*\) 前恒为一，随后在固定 \(a_2<T_*\) 前降为零。该组 \(J_i\) 一致有界，在 (43) 中最多留下一个常数。故任何固定早段都不能独自支撑这项随 \(I\) 增长的共同贡献。在假想奇异报告上，晚于任意固定时刻的来源仍须留下同阶的共同贡献。

这一结论允许同一个空间结构持续恢复，也允许许多组切换。它没有证明不同时间组对应不同物质源，不能由 (43) 推出各组耗费互不重用的黏性耗散。
