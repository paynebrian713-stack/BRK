# Ξ v0.20：分离阈值三区质量平衡、frozen far-column separator 与有限正规边界

日期：2026-11-29（Asia/Shanghai）。  
任务：NS-01 / XI-SEPARATED-THRESHOLD-FAR-COLUMN-COMPETITION-01。  
仓库基准：main bd6048fc947ae022d54bff1df895049f33b3fec3。  
直接来源：

- [Ξ v0.19 分离阈值 source-core 符号审计](separated-threshold-source-core-sign-audit-20261129.md)，blob 1e8bf94e5b83374792cf951ed951c0c69868f93a；
- [Ξ v0.16 initial-empty 同阈值非对角分离](initial-empty-offdiagonal-incidence-separator-20261129.md)，blob 87a0f251d44dba805b6f7da102123e3dd296b727；
- [Ξ v0.15 局部匹配余额与有限历史 separator](radial-local-matched-balance-offdiagonal-separator-20261129.md)，blob 18b2a9558e6979cd5ca87bf8261950872f6959df；
- [NS-148 分离源正功](../radial-stretch/NS-148-separated-source-positive-work-20261129.md)，blob 8d8b54b6c55e9427d0c7301d035fedf15ff46df6；
- [NS-155 双时钟记忆障碍](../radial-stretch/NS-155-two-clock-memory-20261129.md)，blob 02a988c09bf80a4d7532e609024b84b9f33b3b72。

证据状态：加权 Hodge 算子的手工解析证明、阈值剖面的显式光滑实现及标准局部强解短时推论；未 Lean、未独立同行复核、未 core/BRK binding。本文 scoped 支付冻结 competition，不构造 initial-empty 的 \(k<\ell\) crossing jet，不建立同父 cofinal first-singular family，不结清 NS、Gate P、Ξ 或 BRK 根义务。

## 1. 问题与精确结论

v0.19 已证明：若 newborn source row 的空间剖面为 \(p\ge0\)，冻结 Hodge 算子

\[
K=-\partial_{zz}A_5^{-1},
\qquad
A_5=-\left(\partial_{rr}+\frac3r\partial_r+\partial_{zz}\right),
\tag{1.1}
\]

满足

\[
\mathcal Q(p)
:=
\langle p,Kp\rangle_{r^2}
>0,
\tag{1.2}
\]

而 source core 上由 \(C_{\ell k}:=\ell^2-k^2>0\) 强迫的 receiver baseline 给负 work。剩余问题是：阈值可实现的 far receiver 能否严格压过整个负 core？

答案是肯定的，而且对每个固定阈值比 \(0<k<\ell\) 都成立。

更精确地，存在光滑紧支撑、离轴、非负函数

\[
p,\ a_A,\ b\in C_c^\infty(\{r>0\}\times\mathbb R),
\qquad
0\le p,a_A,b\le1,
\tag{1.3}
\]

以及 \(0<\theta<1\)，满足：

1. \(a_A=1\) 于 \(\operatorname{supp}p\) 的一个邻域；
2. \(\operatorname{supp}a_A\cap\operatorname{supp}b=\varnothing\)，两者有正空间距离；
3. 若 \(u=Kp\)，则
   \[
   S_A:=\langle u,a_A\rangle_{r^2}>0,
   \qquad
   N_B:=-\langle u,b\rangle_{r^2}>0,
   \qquad
   \theta N_B>S_A.
   \tag{1.4}
   \]

令

\[
a=a_A+\theta b,
\qquad
C_{\ell k}=\ell^2-k^2.
\tag{1.5}
\]

则对充分小的 \(\varepsilon>0\)，可构造光滑紧支撑离轴剖面 \(\mathcal F_0\)，使

\[
H_\ell(\mathcal F_0)=\varepsilon p,
\qquad
H_k(\mathcal F_0)
=
\varepsilon p+C_{\ell k}a,
\tag{1.6}
\]

其中 \(H_q(x)=(x^2-q^2)_+\)。冻结 newborn response 为

\[
\dot U=KH_\ell(\mathcal F_0)=\varepsilon u.
\tag{1.7}
\]

source-near 整块与 far block 的 work 分别为

\[
\mathcal W_A^{\rm fr}
=
-\varepsilon^2\mathcal Q(p)
-\varepsilon C_{\ell k}S_A
<0,
\tag{1.8}
\]

\[
\mathcal W_B^{\rm fr}
=
\varepsilon C_{\ell k}\theta N_B
>0.
\tag{1.9}
\]

并且

\[
\boxed{
\mathcal W_{\rm fr}
=
\mathcal W_A^{\rm fr}+\mathcal W_B^{\rm fr}
=
\varepsilon C_{\ell k}(\theta N_B-S_A)
-\varepsilon^2\mathcal Q(p)
>0.
}
\tag{1.10}
\]

所以 far positive work 不只是存在，而是严格大于整个负 source core 的绝对值。机制不是把负 core 改成正号，而是利用 \(Kp\) 的加权零总质量：保留轴向负叶作 receiver，同时漏掉横向正叶。

## 2. 加权对象与合法性

以下配对均取

\[
\langle f,g\rangle_{r^2}
=
\int_{\mathbb H}fg\,r^2\,dr\,dz,
\qquad
\mathbb H=\{(r,z):r>0\}.
\tag{2.1}
\]

所有最终剖面均光滑、紧支撑且离轴。因而 \(Kp\) 在局部光滑；在无穷远由五维核给出 \(O(|(r,z)|^{-5})\) 衰减，在轴附近因 source 离轴而有界，所以 \(Kp\in L^1(r^2drdz)\)，下列 Fubini 与积分分部合法。

五维 lift 中写 \(X=(y,z)\in\mathbb R^4\times\mathbb R\)，\(r=|y|\)。离对角核为

\[
K_0(X,Y)
=
3c_5
\frac{|y-y'|^2-4(z-z')^2}{|X-Y|^7}.
\tag{2.2}
\]

因此：

- 径向／横向分离占优时核为正；
- 轴向分离占优时核为负。

这只用于制造一个严格正的外部叶。压过 core 的定量质量来自下一节的零总质量，而不是从某一个点态负核估计中猜出。

## 3. 引理 A：\(Kp\) 的加权零总质量

设 \(p\in C_c^\infty(\mathbb H)\) 离轴，令

\[
v=A_5^{-1}p,
\qquad
u=Kp=-\partial_{zz}v.
\tag{3.1}
\]

则

\[
\boxed{
\int_{\mathbb H}u\,r^2\,dr\,dz=0.
}
\tag{3.2}
\]

证明。对每个 \(r>0\)，\(v_z(r,z)\to0\) 于 \(z\to\pm\infty\)。由上述可积性及 Fubini，

\[
\int_{\mathbb H}u\,r^2drdz
=
-\int_0^\infty r^2
\left(\int_{\mathbb R}v_{zz}(r,z)\,dz\right)dr
=0.
\tag{3.3}
\]

证毕。

另一方面，令

\[
w=A_5^{-1}\partial_zp.
\tag{3.4}
\]

则 \(Kp=-\partial_zw\)，且 v0.19 的加权分部积分给

\[
\boxed{
\mathcal Q(p)
=
\langle p,Kp\rangle_{r^2}
=
\int_{\mathbb H}
\left(r^2|\nabla w|^2+\frac12w^2\right)drdz.
}
\tag{3.5}
\]

只要 \(\partial_zp\not\equiv0\)，便有 \(\mathcal Q(p)>0\)。

零总质量 (3.2) 与自配对正性 (3.5) 是不同信息：前者强迫 \(Kp\) 在 source 外拥有足够负质量；后者只确定 source-matched 平均符号。

## 4. 引理 B：理想 source set 的三区质量平衡

取一个有界光滑离轴区域 \(D\Subset\mathbb H\)，并使其在 \(z\) 方向非平凡。先用理想剖面

\[
p_0=\mathbf1_D,
\qquad
u_0=Kp_0.
\tag{4.1}
\]

可由光滑逼近定义该对象。式 (3.5) 在 \(H^{-1}\)-\(H^1\) 配对极限中给

\[
S_0
:=
\int_Du_0\,r^2drdz
=
\langle p_0,Kp_0\rangle_{r^2}
>0.
\tag{4.2}
\]

取与 \(D\) 同一 \(z\)-高度、径向距离足够大的外部小开集 \(L\)。由 (2.2)，对 \(X\in L\)、\(Y\) 位于 \(D\) 的五维 lift，均有

\[
|y-y'|^2>4(z-z')^2,
\tag{4.3}
\]

故 \(u_0>0\) 于 \(L\)。于是外区正质量严格非零：

\[
P_{\rm out}
:=
\int_{D^c}(u_0)_+\,r^2drdz
>0.
\tag{4.4}
\]

由 (3.2) 的逼近版本，

\[
0
=
S_0+\int_{D^c}u_0\,r^2drdz.
\tag{4.5}
\]

记

\[
N_{\rm out}
:=
\int_{D^c}(u_0)_-\,r^2drdz.
\tag{4.6}
\]

则精确得到

\[
\boxed{
N_{\rm out}=S_0+P_{\rm out}>S_0.
}
\tag{4.7}
\]

这就是三区竞争的承重等式：

1. source 区的总 \(Kp_0\) 质量为 \(S_0>0\)，因此 baseline work 为负；
2. source 外存在会产生负 work 的正叶 \(P_{\rm out}>0\)，可不放 receiver；
3. 为补偿前两项，source 外负叶总质量必须达到 \(S_0+P_{\rm out}\)，严格大于整个 source 正质量。

由 \(L^1(r^2drdz)\) 的内正则性，并用开集
\(D^c\cap\{u_0<0\}\) 中递增的有限光滑子域并逼近负质量，可取一个有限个光滑紧子域之并

\[
B\Subset D^c\cap\{u_0<0\},
\qquad
\operatorname{dist}(B,D)>0,
\tag{4.8}
\]

使

\[
N_B^0:=-\int_Bu_0\,r^2drdz>S_0.
\tag{4.9}
\]

再取 \(\theta<1\) 足够接近 \(1\)，仍有

\[
\theta N_B^0>S_0.
\tag{4.10}
\]

\(\theta<1\) 很重要：它让 far receiver 严格停在 \(\ell\) 以下，而不是依赖 \(|\mathcal F|=\ell\) 的无余量等号。

## 5. 引理 C：光滑化保留严格竞争

从 \(D\) 内部取 \(p_n\in C_c^\infty(D)\)，\(0\le p_n\le1\)，使 \(p_n\to\mathbf1_D\)。令 \(u_n=Kp_n\)。

在离轴紧集上使用标准 Calderón–Zygmund 局部收敛，在 \(B\) 与横向叶上使用离对角核的一致收敛，在轴附近和无穷远分别使用 source–axis 正距离与 \(O(R^{-5})\) 尾，即得所需的加权局部 \(L^1\) 收敛和统一尾控制。

取 \(a_{A,n}\in C_c^\infty(D)\)，满足

\[
0\le a_{A,n}\le1,
\qquad
a_{A,n}=1
\quad\text{于 }\operatorname{supp}p_n\text{ 的邻域},
\tag{5.1}
\]

并令 \(a_{A,n}\to\mathbf1_D\)。再取 \(b\in C_c^\infty(B^\circ)\)，\(0\le b\le1\)，充分逼近 \(\mathbf1_B\)。

由于 (4.10) 是严格不等式，固定足够大的 \(n\) 并略调 \(b\) 后，可同时得到

\[
S_A:=\langle Kp_n,a_{A,n}\rangle_{r^2}>0,
\tag{5.2}
\]

\[
N_B:=-\langle Kp_n,b\rangle_{r^2}>0,
\tag{5.3}
\]

\[
\boxed{\theta N_B>S_A.}
\tag{5.4}
\]

以后固定

\[
p=p_n,\qquad a_A=a_{A,n},\qquad u=Kp.
\tag{5.5}
\]

因 \(a_A,b\) 支撑分离，

\[
a=a_A+\theta b
\tag{5.6}
\]

满足 \(0\le a\le1\)、\(a=1\) 于 source support，而

\[
\boxed{
\langle u,a\rangle_{r^2}
=
S_A-\theta N_B<0.
}
\tag{5.7}
\]

可同时令 \(a=0\) 于前述横向正叶 \(L\)。因此不是把所有外区响应都当作 receiver，而是只选择有利的负核列；被漏掉的正叶正是 (4.7) 中产生严格余量的来源。

## 6. 引理 D：任意 \(0<k<\ell\) 的阈值可实现性

固定 \(0<k<\ell\)，写

\[
C=C_{\ell k}=\ell^2-k^2.
\tag{6.1}
\]

令

\[
h=\varepsilon p+Ca.
\tag{6.2}
\]

因 \(a_A=1\) 于 \(\operatorname{supp}p\)、\(b=0\) 于该处，

\[
h=C+\varepsilon p
\quad\text{于 }\operatorname{supp}p.
\tag{6.3}
\]

在 source 外则 \(0\le h\le C\)。

取 \(\chi\in C_c^\infty(\mathbb H)\)，\(0\le\chi\le1\)，在 \(\operatorname{supp}h\) 的一个邻域恒为 \(1\)，且仍离轴。定义

\[
\mathcal F_0
=
\chi\sqrt{k^2+h}.
\tag{6.4}
\]

在 \(\chi<1\) 的过渡区，\(h=0\)，故 \(|\mathcal F_0|=k\chi\le k\)。因此

\[
H_k(\mathcal F_0)=h.
\tag{6.5}
\]

在 source support 上，

\[
\mathcal F_0^2
=
k^2+C+\varepsilon p
=
\ell^2+\varepsilon p,
\tag{6.6}
\]

而 source 外 \(\mathcal F_0^2\le\ell^2\)。故

\[
H_\ell(\mathcal F_0)=\varepsilon p.
\tag{6.7}
\]

这证明 (1.6)。特别地：

- source core 被强迫承担完整 baseline \(C\)；
- far \(B\) 上的 baseline 至多为 \(\theta C<C\)，所以有严格 sub-\(\ell\) 余量；
- 横向正叶可保持 \(H_k=0\)；
- 外层可在 sub-\(k\) 区光滑截断到零。

## 7. 定理 E：far column 严格压过整个负 core

由 (6.7)，

\[
\dot U
=
KH_\ell(\mathcal F_0)
=
\varepsilon u.
\tag{7.1}
\]

source-near receiver density 为

\[
h_A=\varepsilon p+Ca_A,
\tag{7.2}
\]

far receiver density为

\[
h_B=C\theta b.
\tag{7.3}
\]

于是

\[
\begin{aligned}
\mathcal W_A^{\rm fr}
&=
-\langle\varepsilon u,\varepsilon p+Ca_A\rangle_{r^2}\\
&=
-\varepsilon^2\mathcal Q(p)-\varepsilon CS_A
<0,
\end{aligned}
\tag{7.4}
\]

\[
\mathcal W_B^{\rm fr}
=
-\langle\varepsilon u,C\theta b\rangle_{r^2}
=
\varepsilon C\theta N_B
>0.
\tag{7.5}
\]

相加得

\[
\mathcal W_{\rm fr}
=
\varepsilon C(\theta N_B-S_A)
-\varepsilon^2\mathcal Q(p).
\tag{7.6}
\]

因 \(\theta N_B-S_A>0\)，只要

\[
0<\varepsilon
<
\frac{C(\theta N_B-S_A)}{\mathcal Q(p)},
\tag{7.7}
\]

便有 \(\mathcal W_{\rm fr}>0\)。等价地，

\[
\boxed{
\mathcal W_B^{\rm fr}>
|\mathcal W_A^{\rm fr}|.
}
\tag{7.8}
\]

这完成 v0.19 留下的 frozen competition。结论不是“source-near work 可忽略”，而是：

\[
\boxed{
\text{source-near 整块严格为负，far block 严格为正，
且 far block 可严格支配。}
}
\tag{7.9}
\]

所以不存在仅由 threshold admissibility、\(H_k=H_\ell+C_{\ell k}\) 和 Hodge 自配对正性推出的 aggregate near-incidence inequality。

## 8. 单条真实有限正规历史的短时推论

本节只记录冻结结论的标准局部实现边界，不作为 initial-empty 或同父 cofinal 结论。

以 (6.4) 为初始旋流比，取三维纯旋流初值

\[
\mathbf u_0=r\mathcal F_0\,e_\theta.
\tag{8.1}
\]

它光滑、紧支撑、散度为零，故产生一条真实全空间无外力轴对称 NS 的短时光滑强解。令 actual high-source label 从 \(t=0\) 零初生：

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\Omega_A
=
\partial_zH_\ell(\mathcal F),
\qquad
\Omega_A(0)=0,
\tag{8.2}
\]

\[
U_A=-\partial_zA_5^{-1}\Omega_A.
\tag{8.3}
\]

则强连续性给

\[
\frac{U_A(t)}t
\longrightarrow
KH_\ell(\mathcal F_0)
=
\varepsilon u
\tag{8.4}
\]

于局部 \(L^2(r^2dA)\)。因 \(H_k\) 是 Lipschitz 截断且 \(\mathcal F(t)\to\mathcal F_0\)，instantaneous work rate

\[
w(t)=-\langle U_A(t),H_k(\mathcal F(t))\rangle_{r^2}
\tag{8.5}
\]

满足

\[
w(0)=0,
\qquad
w'(0)=\mathcal W_{\rm fr}>0.
\tag{8.6}
\]

用固定的 source-near／far cutoffs 分解，同样有

\[
w_A'(0)=\mathcal W_A^{\rm fr}<0,
\qquad
w_B'(0)=\mathcal W_B^{\rm fr}>|\mathcal W_A^{\rm fr}|.
\tag{8.7}
\]

故足够小 \(T>0\) 时，

\[
\int_0^Tw(t)\,dt
=
\frac12\mathcal W_{\rm fr}T^2+o(T^2)>0,
\tag{8.8}
\]

且 far 累积功仍严格压过负 core。与此同时

\[
\Omega_A(T)
=
T\varepsilon\partial_zp+o_{L^1(A)}(T),
\tag{8.9}
\]

所以 source 区有非零 terminal arrival。因 \(\operatorname{dist}(A,B)>0\)，对任意预设有限 aperture \(C_0\)，再缩小 \(T\) 可令

\[
\operatorname{dist}(A,B)>4C_0\sqrt{\nu T}.
\tag{8.10}
\]

这个推论与 v0.15 的定理 C 不同：v0.15 使用较早 source interval 与较晚 observation interval，观察时 source 区 \(H_k\) 可为零，且写定 \(\ell=4k\)；这里对任意 \(0<k<\ell\)，source 与 receiver 同一初始 cut 上并存，source core 被强迫承担完整 baseline 且整块为负，far column 仍支配。

但本构造明确满足

\[
H_\ell(\mathcal F_0)=\varepsilon p\ne0.
\tag{8.11}
\]

因此它只是一条 finite regular history，不是 v0.16／NS-154 的 initial-empty event，更不是同一首次奇异父解上的 cofinal family。本文不把 (8.8) 升级为这两个更强结论。

## 9. 对 v0.19 与 common-carrier 消费者的裁定

v0.19 的成功标准有两个分支：

1. far admissible receiver 能压过负 core；
2. 所有 admissible receivers 都不能压过，从而形成正向 incidence 候选。

定理 E 选择了第一分支。故 scoped 支付

\[
\boxed{
\textbf{XI-SEPARATED-THRESHOLD-FAR-COLUMN-COMPETITION-01}.
}
\tag{9.1}
\]

支付内容仅为：

> 对每个 \(0<k<\ell\)，存在阈值可实现的光滑离轴 source／receiver 三区剖面，使整个 source-near column 严格负、远区 column 严格正且超过其绝对值；机制由 \(Kp\) 的加权零总质量及被漏掉的横向正叶提供。

它排除的是不使用真实 first-singular 选择、共同父预算或额外 PDE 约束的 universal separated-threshold near-incidence。

以下义务全部保持开放：

- **XI-SEPARATED-THRESHOLD-INITIAL-EMPTY-JET-REALIZATION-01**；
- **XI-FIRST-SINGULAR-SOURCE-ROW-COHERENCE-01**；
- **XI-FIRST-SINGULAR-ROW-NEAR-COLUMN-01**；
- **XI-RADIAL-CARRIER-LEAKAGE-PAYMENT-01**；
- umbrella **XI-FIRST-SINGULAR-COFINAL-INCIDENCE-01**；
- 后续 full-velocity **XI-COMMON-CARRIER-TO-AH-FIRST-HIT-01**。

## 10. 唯一下一步：initial-empty crossing jet

把本轮 frozen profile 放入 v0.16 的 crossing 标度。若在 source crossing 后

\[
H_\ell(t_\ell+s)=c_As\,p+R(s),
\tag{10.1}
\]

并在 leading order 保持 separated-threshold receiver baseline \(Ca\)，则

\[
U_A(t_\ell+s)
=
\frac{c_A}{2}s^2Kp+o(s^2).
\tag{10.2}
\]

长度 \(h\) 的 aggregate work 主项将是

\[
\boxed{
\mathcal W(h)
=
-\frac{c_AC}{6}
\langle Kp,a\rangle_{r^2}h^3
-\frac{c_A^2}{8}\mathcal Q(p)h^4
+o(Ch^3+h^4).
}
\tag{10.3}
\]

本轮已经构造

\[
\langle Kp,a\rangle_{r^2}<0.
\tag{10.4}
\]

所以 (10.3) 的三阶项严格为正，而 source core 的三阶项仍严格为负；在冻结渐近层，far dominance 已与 v0.16 的 newborn 时间阶数兼容。

下一步不再重做 kernel 选择，而只检查真实动力学实现：

1. 起点满足 \(\|\mathcal F(a)\|_\infty<\ell\)，故 high-source label initial-empty；
2. source 区按 (10.1) 越过 \(\ell\)，far 区保持 \(k<|\mathcal F|<\ell\) 的严格余量；
3. 真实漂移、黏性传播、阈值 collar 与 profile 变形均落入 (10.3) 的余项；
4. terminal arrival 仍来自同一 physical source row；
5. 固定 near/far cutoffs 的 leakage、rest-source work 和其他 rows 不被免费删除。

只有这五项完成，才能登记真正的 \(k<\ell\) initial-empty finite-NS separator。即使完成，也仍不能自动升级为同父 cofinal first-singular 反例。

## 11. BRK 与证据边界

本轮只读刷新在线研究 **NS_INTERACTION_DEV_V01**：

- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- scope：normalized periodic smooth instantaneous fields；
- 19 candidates，consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五项根义务均开放；
- real dynamics、infinite history、cross-object binding 与 mathematical bound mapping 未建立。

本轮对象是全空间离轴 Hodge 算子、阈值剖面与真实局部 NS，不在该冻结 periodic contract 的直接作用域内。相关债务文本检索无匹配只表示当前关键词未命中，不表示数学等价或独立。当前结论不适合冒充已有 BRK formal acceptance；不新建 Lean 工作区、不修改生产 contract、不把 Git 合并记作 settlement。

## 12. 结论

\[
\boxed{
\begin{array}{c}
\displaystyle \int Kp\,r^2drdz=0,
\qquad
\langle p,Kp\rangle_{r^2}>0,\\[1mm]
\text{source 外的正叶使外部负质量严格大于 source 正质量},\\
\text{选择负叶作 far receiver、漏掉正叶，}\\
\text{可使 }\langle Kp,a\rangle_{r^2}<0,\\
\text{而 }a=1\text{ 于 source、}0\le a\le1
\text{ 完全符合 separated-threshold 约束},\\
\text{故对每个 }0<k<\ell,\text{ source core 严格负，}\\
\text{far column 严格正并可压过整个 core},\\
\text{frozen threshold algebra 不提供 universal near incidence},\\
\text{单条 initial-high finite NS 历史可短时实现该符号},\\
\text{但 initial-empty crossing、同父 cofinal family、leakage 与 AH bridge 仍开放}.
\end{array}
}
\]

这一步完成了 v0.19 指定的 frozen far-column competition，并把下一条承重命题缩成真实 \(k<\ell\) initial-empty jet realization。它不重复 v0.15 的先源后接收 separator，不把瞬时场冒充 first-singular 历史，也不关闭 Ξ 墙。
