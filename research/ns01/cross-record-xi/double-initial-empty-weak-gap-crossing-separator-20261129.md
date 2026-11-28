# Ξ v0.21：双阈值同时初空的弱分离 crossing jet 与 far-dominance separator

日期：2026-11-29（Asia/Shanghai）。  
任务：NS-01 / XI-SEPARATED-THRESHOLD-INITIAL-EMPTY-JET-REALIZATION-01。  
仓库基准：main 4a8ccdc952bd404c67cedbdfac1549e27b614afe。  
直接来源：

- [Ξ v0.20 分离阈值三区质量平衡](separated-threshold-frozen-far-column-separator-20261129.md)，blob 19840a8f7265739080502c1fa5f4302cd3a8847a；
- [Ξ v0.19 source-core 符号审计](separated-threshold-source-core-sign-audit-20261129.md)，blob 1e8bf94e5b83374792cf951ed951c0c69868f93a；
- [Ξ v0.16 initial-empty 同阈值 separator](initial-empty-offdiagonal-incidence-separator-20261129.md)，blob 87a0f251d44dba805b6f7da102123e3dd296b727；
- [NS-154 matched threshold memory](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob 90405af8e071566bfc9b5a1077b7c1795fb36a34。

证据状态：真实全空间光滑轴对称 NS 的手工局部强解构造、统一短时 Taylor 展开、actual source partition 的 Duhamel 渐近与 v0.20 Hodge 三区质量平衡；未 Lean、未独立同行复核、未做本命题的穷尽新颖性检索、未 core/BRK binding。本文构造的是每个参数各自的一条有限正规历史，不是同一首次奇异父解上的 cofinal family。

## 1. 量词纠正与本轮结论

v0.20 的下一步只写了高源阈值初空：

\[
\|\mathcal F(a)\|_\infty<\ell.
\tag{1.1}
\]

但 NS-154 §7 的实际量词更强：先选

\[
k>\|\mathcal F(a)\|_\infty,
\qquad
\ell\ge m k,
\tag{1.2}
\]

所以起点不仅 \(H_\ell\) 为空，低阈值 receiver \(H_k\) 也为空。若直接把 v0.20 的 far receiver 放进初值，就会违反 (1.2)。

本轮先完成严格但弱间隙的双初空版本。固定黏性 \(\nu>0\) 与任意有限 aperture \(C_0<\infty\)。存在 \(\delta_0>0\)，使每个 \(0<\delta<\delta_0\) 都有一条真实三维全空间无外力光滑轴对称 NS 有限正规历史，阈值

\[
k_\delta=1,
\qquad
\ell_\delta=1+\delta,
\qquad
C_\delta:=\ell_\delta^2-k_\delta^2=2\delta+\delta^2,
\tag{1.3}
\]

两个正距离分离的离轴区域 \(A,B\)、actual high-source row \(\Omega_p\)、固定 receiver columns \(q_A,q_B\)，以及

\[
t_\delta=O(\delta),
\qquad
h_\delta=\delta^{3/2},
\qquad
T_\delta=t_\delta+h_\delta,
\tag{1.4}
\]

满足：

1. **双阈值同时初空**
   \[
   \|\mathcal F^\delta(0)\|_\infty<1=k_\delta<\ell_\delta,
   \tag{1.5}
   \]
   因而
   \[
   H_{k_\delta}(\mathcal F^\delta(0))
   =
   H_{\ell_\delta}(\mathcal F^\delta(0))
   =0.
   \tag{1.6}
   \]

2. **同一 actual high-source row 有终端到达**
   \[
   \int_A|\Omega_p(T_\delta)|\,dA>0.
   \tag{1.7}
   \]

3. **source-near 整列严格为负**
   \[
   \mathcal W_A^\delta
   :=
   -\int_0^{T_\delta}
   \int q_AU_pH_{k_\delta}(\mathcal F^\delta)r^2dA\,dt
   <0.
   \tag{1.8}
   \]

4. **far column 严格为正并压过 near column**
   \[
   \mathcal W_B^\delta
   :=
   -\int_0^{T_\delta}
   \int q_BU_pH_{k_\delta}(\mathcal F^\delta)r^2dA\,dt
   >
   |\mathcal W_A^\delta|.
   \tag{1.9}
   \]

5. **同一行的 global matched work 严格为正**。若 \(q_R=1-q_A-q_B\)，则
   \[
   \mathcal W_R^\delta=o(C_\delta h_\delta^3),
   \tag{1.10}
   \]
   且
   \[
   \mathcal W_p^\delta
   =
   \mathcal W_A^\delta+\mathcal W_B^\delta+\mathcal W_R^\delta
   >0.
   \tag{1.11}
   \]

6. **跨过任意固定抛物 aperture**
   \[
   \operatorname{dist}(A,B)
   >
   4C_0\sqrt{\nu T_\delta}
   \tag{1.12}
   \]
   对充分小 \(\delta\) 成立。

所以即使 low receiver 与 high source 在起点同时为空，只要

\[
\frac{\ell_\delta}{k_\delta}=1+\delta\downarrow1,
\tag{1.13}
\]

严格的 threshold separation 仍不产生 source-near 正 incidence。真正尚未检验的是 NS-154 的统一强分离 \(\ell/k\ge m\ge2\)。

## 2. 复用的 frozen 三区几何

从 v0.20 固定一次光滑离轴函数

\[
p,\ a_A,\ b\in C_c^\infty(\mathbb H),
\qquad
0\le p,a_A,b\le1,
\qquad
\mathbb H=\{r>0\},
\tag{2.1}
\]

及 \(0<\theta<1\)，使：

\[
a_A=1
\quad\text{于 }\operatorname{supp}p\text{ 的邻域},
\tag{2.2}
\]

\[
\operatorname{supp}a_A
\cap
\operatorname{supp}b
=
\varnothing,
\tag{2.3}
\]

并且若

\[
K=-\partial_{zz}A_5^{-1},
\qquad
u=Kp,
\tag{2.4}
\]

则

\[
S_A:=\langle u,a_A\rangle_{r^2}>0,
\qquad
N_B:=-\langle u,b\rangle_{r^2}>0,
\tag{2.5}
\]

\[
\Delta:=\theta N_B-S_A>0.
\tag{2.6}
\]

记

\[
a=a_A+\theta b.
\tag{2.7}
\]

因为两支撑分离，\(0\le a\le1\)。取互不相交的离轴开集 \(A,B\)，分别包含 \(\operatorname{supp}a_A\) 与 \(\operatorname{supp}b\)，并保持

\[
d_0:=\operatorname{dist}(A,B)>0.
\tag{2.8}
\]

若 \(b\) 的支撑有有限多个分量，把 \(B\) 理解为这些分量的有限并；下面在每一分量使用相同的局部压缩率。

## 3. 目标剖面与真实子午压缩场

### 3.1 双阈值 crossing 时刻的目标剖面

取光滑离轴 cutoff \(\chi\)，满足

\[
0\le\chi\le1,
\qquad
\chi=1
\quad\text{于 }\operatorname{supp}a\text{ 的邻域},
\tag{3.1}
\]

并在 \(A\cup B\) 的稍大互不相交邻域内支撑。定义目标剖面

\[
\mathcal F_*^\delta
=
\chi\sqrt{1+C_\delta a}.
\tag{3.2}
\]

因为 \(\chi=1\) 于 \(\operatorname{supp}a\)，而 \(a=0\) 时 \(\chi\le1\)，精确有

\[
H_1(\mathcal F_*^\delta)=C_\delta a,
\tag{3.3}
\]

\[
H_{\ell_\delta}(\mathcal F_*^\delta)=0.
\tag{3.4}
\]

在 source core 上 \(a_A=1,b=0\)，故

\[
\mathcal F_*^\delta=\ell_\delta
\quad\text{于 }\operatorname{supp}p.
\tag{3.5}
\]

在 far block 上

\[
(\mathcal F_*^\delta)^2
\le
1+\theta C_\delta
<
\ell_\delta^2,
\tag{3.6}
\]

所以 far receiver 在目标时刻仍有 order-\(\delta\) 的严格 sub-\(\ell_\delta\) 余量。

### 3.2 有限能量真实子午场

在 \(A\) 和 \(B\) 各分量的稍大内核中，取互不相交 cutoff \(\zeta_i\)，并令

\[
\psi_0(r,z)
=
\sum_i
\alpha(z-z_i)\zeta_i(r,z),
\qquad
\alpha>0.
\tag{3.7}
\]

定义

\[
b_0^r=-r\partial_z\psi_0,
\qquad
b_0^z=2\psi_0+r\partial_r\psi_0.
\tag{3.8}
\]

则

\[
\partial_rb_0^r+\frac{b_0^r}{r}+\partial_zb_0^z=0.
\tag{3.9}
\]

在包含 \(\operatorname{supp}\chi\) 的各个内核上，

\[
U_0:=\frac{b_0^r}{r}=-\alpha,
\tag{3.10}
\]

且 \(b_0\) 是光滑、紧支撑、有限能量的真实子午初值。

可把 \(\chi\) 的高位平台取得足够平，使对

\[
\mathcal G_0F
:=
-b_0\cdot\nabla F
+\nu\mathcal L_5F
-2U_0F
\tag{3.11}
\]

存在固定 \(\eta,\gamma>0\)，满足

\[
\mathcal G_0\chi\ge\gamma
\quad\text{于 }\{\chi\ge1-\eta\}.
\tag{3.12}
\]

这是一个 cutoff 设计条件，不是额外 PDE 假设：在 \(\chi=1\) 的平台上，梯度与 \(\mathcal L_5\chi\) 均为零，故 \(\mathcal G_0\chi=2\alpha\)；把平台边缘取得平坦，(3.12) 由连续性保持。区域 \(\{\chi\le1-\eta\}\) 自带固定的 sub-\(1\) 振幅余量。

## 4. 引理 A：一阶反向 Taylor 准备使 low threshold 也初空

选固定 \(M>0\)，使

\[
\frac{M\gamma}{2}>2,
\tag{4.1}
\]

并令

\[
t_\delta=M\delta.
\tag{4.2}
\]

定义真实初始旋流比

\[
\boxed{
\mathcal F_0^\delta
=
\mathcal F_*^\delta
-
t_\delta\mathcal G_0\mathcal F_*^\delta.
}
\tag{4.3}
\]

在 \(\{\chi\ge1-\eta\}\) 上，由 (3.12) 及
\(\mathcal F_*^\delta=\chi+O_{C^2}(\delta)\)，小 \(\delta\) 时

\[
\mathcal G_0\mathcal F_*^\delta\ge\frac\gamma2.
\tag{4.4}
\]

又 \(\mathcal F_*^\delta\le1+\delta\)，所以

\[
\mathcal F_0^\delta
\le
1+\delta-\frac{M\gamma}{2}\delta
<1.
\tag{4.5}
\]

在 \(\{\chi\le1-\eta\}\) 上，

\[
\mathcal F_*^\delta
\le
(1-\eta)(1+\delta)
\le
1-\frac\eta2
\tag{4.6}
\]

对小 \(\delta\) 成立，而 \(t_\delta\mathcal G_0\mathcal F_*^\delta=O(\delta)\)。因此该区也有

\[
|\mathcal F_0^\delta|<1.
\tag{4.7}
\]

所有剖面支撑离轴，故

\[
\mathbf u_0^\delta
=
b_0+r\mathcal F_0^\delta e_\theta
\tag{4.8}
\]

是光滑、紧支撑、散度自由、有限能量的真实三维 NS 初值，并满足 (1.5)–(1.6)。

这些初值在任意固定高阶 Sobolev 范数中对小 \(\delta\) 一致有界。局部强解理论于是给一个与 \(\delta\) 无关的正规区间 \([0,T_0]\)。

令 \(\mathcal F^\delta(t)\) 为该真实解的旋流比。统一二阶时间 Taylor 展开给

\[
\mathcal F^\delta(t_\delta)
=
\mathcal F_0^\delta
+
t_\delta
\mathcal G_0\mathcal F_0^\delta
+
O_{C^2}(t_\delta^2).
\tag{4.9}
\]

\(\mathcal G_0\) 对 \(F\) 线性，所以由 (4.3)

\[
\mathcal F_0^\delta
+
t_\delta\mathcal G_0\mathcal F_0^\delta
=
\mathcal F_*^\delta
-
t_\delta^2\mathcal G_0^2\mathcal F_*^\delta.
\tag{4.10}
\]

故

\[
\boxed{
\|\mathcal F^\delta(t_\delta)-\mathcal F_*^\delta\|_{C^2}
\le C\delta^2.
}
\tag{4.11}
\]

这里真实 \(b(t)\)、压力导致的子午演化及黏性全部包含在 Taylor 余项；没有把 \(b_0\) 当作外加或冻结漂移。

## 5. 引理 B：high-source crossing 与 actual row 的 Duhamel 展开

取

\[
h_\delta=\delta^{3/2},
\qquad
T_\delta=t_\delta+h_\delta.
\tag{5.1}
\]

于是

\[
\delta^2\ll h_\delta\ll C_\delta\asymp\delta.
\tag{5.2}
\]

由 (4.11)，在 \(\operatorname{supp}p\) 上

\[
\mathcal F^\delta(t_\delta)
=
\ell_\delta+O_{C^2}(\delta^2).
\tag{5.3}
\]

又由 (3.10)、真实场的时间连续性及 source core 上的平坦性，

\[
\partial_t\mathcal F^\delta(t_\delta)
=
2\alpha\ell_\delta+O_{C^1}(\delta).
\tag{5.4}
\]

同一统一短时估计还给
\(\partial_t\mathcal F^\delta\ge\alpha\) 于
\([0,t_\delta+h_\delta]\times\operatorname{supp}p\)；
所以 source core 不会在更早的 order-\(\delta\) 时段越过后再返回。
其实际首次 crossing 与 \(t_\delta\) 的差只有 \(O(\delta^2)\)。

令

\[
c_*=4\alpha.
\tag{5.5}
\]

则对 \(0\le s\le h_\delta\)，

\[
pH_{\ell_\delta}
\bigl(\mathcal F^\delta(t_\delta+s)\bigr)
=
c_*s\,p+R_\delta(s),
\tag{5.6}
\]

其中正部只把 \(O(\delta^2)\) crossing-time 偏移放入误差，并且

\[
\int_0^{h_\delta}
\|R_\delta(s)\|_{W^{1,\infty}}\,ds
=
o(h_\delta^2).
\tag{5.7}
\]

可能发生在 \(t_\delta\) 前 \(O(\delta^2)\) 薄层内的 row birth，其累计 source 也是 \(o(h_\delta^2)\)。

定义从 \(t=0\) 真正零初生的 physical source row

\[
(\partial_t+b^\delta\cdot\nabla-\nu\mathcal L_5)\Omega_p
=
\partial_z
\left(
pH_{\ell_\delta}(\mathcal F^\delta)
\right),
\qquad
\Omega_p(0)=0,
\tag{5.8}
\]

\[
U_p=-\partial_zA_5^{-1}\Omega_p.
\tag{5.9}
\]

由真实传播子的 Duhamel 公式、(5.7) 与短时强连续性，

\[
\boxed{
\Omega_p(T_\delta)
=
\frac{c_*}{2}h_\delta^2\partial_zp
+
o_{L^1(A)}(h_\delta^2).
}
\tag{5.10}
\]

由于 \(\partial_zp\not\equiv0\)，(1.7) 成立。

同样地，在 \(A\cup B\) 的局部加权 \(L^2\) 中，并在与 source 分离的 \(B\) 上一致地，

\[
\boxed{
U_p(t_\delta+s)
=
\frac{c_*}{2}s^2Kp+\rho_\delta(s),
}
\tag{5.11}
\]

其中

\[
\sup_{0\le s\le h_\delta}
\|\rho_\delta(s)\|_{L^2(A\cup B,r^2dA)}
=
o(h_\delta^2).
\tag{5.12}
\]

\(t_\delta\) 前薄层、真实漂移和黏性传播都包含在 \(\rho_\delta\) 中。

## 6. 引理 C：low receiver 恢复到 frozen 三区剖面

由 (3.3)、(4.11) 和强解时间连续性，对 \(0\le s\le h_\delta\)，

\[
H_1(\mathcal F^\delta(t_\delta+s))
=
C_\delta a+E_\delta(s),
\tag{6.1}
\]

在固定相关紧集上有

\[
\|E_\delta(s)\|_{L^\infty}
\le
C(\delta^2+s).
\tag{6.2}
\]

在该紧集外，初值有固定 sub-\(1\) 余量；阈值附近只可能产生同一 \(O(\delta^2+s)\) 误差。因此也有足够的加权 \(L^2/L^1\) 版本用于下节配对。

在 \(B\) 上，由 (3.6) 与

\[
\delta^2+h_\delta=o(C_\delta),
\tag{6.3}
\]

可保证整个观察窗内

\[
H_{\ell_\delta}(\mathcal F^\delta)=0
\quad\text{于 }\operatorname{supp}b.
\tag{6.4}
\]

所以 far block 是低阈值 receiver，不是该 high-source row 的另一个出生区。

取固定光滑 receiver partition

\[
q_A+q_B+q_R=1,
\tag{6.5}
\]

使 \(q_A=1\) 于 \(\operatorname{supp}a_A\) 的邻域、\(q_B=1\) 于 \(\operatorname{supp}b\) 的邻域，且 \(q_A,q_B\) 支撑分离。于是 leading receiver densities 精确为

\[
q_AH_1=C_\delta a_A+E_{A,\delta},
\tag{6.6}
\]

\[
q_BH_1=C_\delta\theta b+E_{B,\delta},
\tag{6.7}
\]

\[
q_RH_1=E_{R,\delta},
\tag{6.8}
\]

其中全部误差满足 (6.2) 的配对版本。

## 7. 定理 D：真实 far work 压过严格负 near work

把 (5.11) 与 (6.6) 代入完整历史 work。\(t_\delta\) 以前只有 \(O(\delta^2)\) crossing 薄层，其贡献低于下列主阶。由

\[
\int_0^{h_\delta}\frac{c_*}{2}s^2\,ds
=
\frac{c_*}{6}h_\delta^3,
\tag{7.1}
\]

得到

\[
\boxed{
\mathcal W_A^\delta
=
-\frac{c_*C_\delta}{6}
S_Ah_\delta^3
+
o(C_\delta h_\delta^3).
}
\tag{7.2}
\]

误差包括：

- source core 上 \(H_{\ell_\delta}=O(s)\) 产生的 \(O(h_\delta^4)\) 同源项；
- receiver 恢复误差 \(O(\delta^2h_\delta^3+h_\delta^4)\)；
- \(\rho_\delta\) 与 prehistory 薄层。

因为

\[
\frac{h_\delta}{C_\delta}\to0,
\qquad
\frac{\delta^2}{C_\delta}\to0,
\tag{7.3}
\]

这些量均为 \(o(C_\delta h_\delta^3)\)。由 \(S_A>0\)，故 (1.8) 成立。

在 far block 上，

\[
\boxed{
\mathcal W_B^\delta
=
\frac{c_*C_\delta}{6}
\theta N_Bh_\delta^3
+
o(C_\delta h_\delta^3)
>0.
}
\tag{7.4}
\]

rest column 只有 (6.8) 的恢复误差，故

\[
\mathcal W_R^\delta
=
o(C_\delta h_\delta^3).
\tag{7.5}
\]

因此

\[
\mathcal W_B^\delta-|\mathcal W_A^\delta|
=
\frac{c_*C_\delta}{6}
(\theta N_B-S_A)h_\delta^3
+
o(C_\delta h_\delta^3),
\tag{7.6}
\]

即

\[
\mathcal W_B^\delta-|\mathcal W_A^\delta|
=
\frac{c_*C_\delta}{6}
\Delta h_\delta^3
+
o(C_\delta h_\delta^3)>0.
\tag{7.7}
\]

并且

\[
\boxed{
\mathcal W_p^\delta
=
\frac{c_*C_\delta}{6}
\Delta h_\delta^3
+
o(C_\delta h_\delta^3)
>0.
}
\tag{7.8}
\]

这证明 (1.8)–(1.11)。与 v0.16 的 equal-threshold 阶数差不同，本轮 near 与 far baseline 都是三阶；符号分离完全由 v0.20 的加权零质量三区几何提供。

## 8. 抛物分离、缩放与有限历史边界

\(A,B\) 的距离 \(d_0>0\) 固定，而

\[
T_\delta=M\delta+\delta^{3/2}=O(\delta).
\tag{8.1}
\]

所以任意固定 \(C_0<\infty\) 下，小 \(\delta\) 时

\[
d_0>4C_0\sqrt{\nu T_\delta},
\tag{8.2}
\]

得到 (1.12)。

自然 NS 缩放同步改变 \(k_\delta,\ell_\delta\)，保留：

- 初始双阈值为空；
- 阈值比 \(1+\delta\)；
- work 符号、比例与无量纲抛物分离；
- 同一 source-row identity。

同时 terminal \(\Omega_p\) 截面 \(L^1(dA)\) 按缩放参数线性放大。因此可把 (1.7) 提高到任意预设正 arrival level；这仍然只是不同有限正规父解组成的族。

## 9. 与 NS-154 §7 的准确关系

本轮比 v0.20 的 initial-high 短时推论更强，因为真正满足

\[
k_\delta>\|\mathcal F^\delta(0)\|_\infty,
\qquad
\ell_\delta>k_\delta.
\tag{9.1}
\]

所以以下捷径被严格排除：

\[
\boxed{
\text{low/high 双初空}
+
\text{仅仅 }\ell>k
\not\Rightarrow
\text{source-near 正 incidence}.
}
\tag{9.2}
\]

本轮 scoped 支付

\[
\boxed{
\textbf{XI-SEPARATED-THRESHOLD-INITIAL-EMPTY-JET-REALIZATION-01}
\quad
\text{（weak-gap finite-history scope）}.
}
\tag{9.3}
\]

但 NS-154 §7 选择的是任意 \(m_j\ge2\) 后再取

\[
\ell_j\ge m_jk_j.
\tag{9.4}
\]

本轮却有

\[
\log\frac{\ell_\delta}{k_\delta}
=
\log(1+\delta)
=
O(\delta).
\tag{9.5}
\]

\(\mathcal F\) 方程沿真实轨道的主增长是乘法型：

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\mathcal F
=
-2U\mathcal F.
\tag{9.6}
\]

从 \(k\) 以下到 \(\ell\ge mk\) 需要 order-\(\log m\) 的累计相对压缩；对固定 \(m>1\) 这不是本轮 \(O(\delta)\) Taylor jet。把初始 strain 振幅简单放大并不会恢复小参数：时间缩短的同时二阶演化按 strain 的平方放大，归一化累计 strain 仍为 order \(1\)。

因此本轮不否定 NS-154 的强分离、同父、统一 demand 版本，也没有支付：

- first-singular \(P_{c,j}\) 规模的正 demand；
- 同父 cofinal 选择与跨窗口 nonduplication；
- moving-cutoff leakage、rest-source rows 与 AH Gaussian first-hit；
- 对固定 \(m\ge2\) 的 scale-uniform separator 或 coercivity。

## 10. 债务迁移与唯一下一步

新的承重问题是

\[
\textbf{XI-UNIFORM-RATIO-DOUBLE-EMPTY-COMPETITION-01}.
\tag{10.1}
\]

固定 \(m>1\)（首先 \(m=2\)），在

\[
\|\mathcal F(0)\|_\infty<k,
\qquad
\ell\ge mk
\tag{10.2}
\]

下二选一：

1. 构造一段真实 finite-energy 局部 affine strain，在 order-\(\log m\) 累计压缩后仍保留 v0.20 的 source/far Hodge 三区 margin，并得到 fixed-ratio separator；
2. 证明该有限应变必支付一个可由 matched dissipation、source-row work 或共同 carrier 消费的统一成本，从而形成真正的强分离 incidence 候选。

下一轮先做第一个 bounded test：把全空间非有限能量的精确 affine strain 与大核局部化比较，检查在一个固定累计应变时段内，边界、压力、黏性和两个相隔 cell 的相互作用能否在三区 margin 以下。若只能得到短时 Taylor 或随 \(m\downarrow1\) 消失的误差，不记作 fixed-ratio 推进。

## 11. BRK 与证据边界

本轮只读刷新在线研究 **NS_INTERACTION_DEV_V01**：

- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- scope：normalized periodic smooth instantaneous fields；
- 19 candidates，consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五根均未单独认证。

related-debt 文本检索仍无匹配；这只是关键词结果。history/budget/intuition 的部分只读调用本轮出现连接初始化冲突，不产生新的兼容性、预算或价值证据。既有契约本就不覆盖真实全空间 finite-history NS、双阈值 crossing 或同父无限历史。

本轮关键步骤是局部强解 Taylor 准备、阈值正部渐近与真实 source-row Duhamel，不是当前有限代数模板适合认证的对象。因此不新建 Lean 工作区、不修改生产 contract、不把 Git 合并记作 BRK settlement。

## 12. 结论

\[
\boxed{
\begin{array}{c}
k_\delta=1,\qquad \ell_\delta=1+\delta,\\
\|\mathcal F^\delta(0)\|_\infty<k_\delta,\\
\text{故 low receiver 与 high source 在起点同时为空},\\
\text{真实 NS 在 }O(\delta)\text{ 时间内到达 v0.20 三区剖面},\\
\text{同一 actual high-source row 在 }A\text{ 有 terminal arrival},\\
\mathcal W_A^\delta<0,\qquad
\mathcal W_B^\delta>|\mathcal W_A^\delta|,\qquad
\mathcal W_p^\delta>0,\\
\operatorname{dist}(A,B)\gg\sqrt{\nu T_\delta},\\
\text{所以双初空与严格但弱阈值分离仍不产生 near incidence},\\
\text{但 }\ell_\delta/k_\delta\downarrow1,\text{ fixed-ratio }m\ge2\text{ 仍开放}.
\end{array}
}
\]

这一步把 frozen far-column competition 真正升级为双阈值初空的有限正规 NS crossing jet，同时精确识别出不能跨越的量词：uniform relative threshold separation。它不关闭 Ξ 墙，也不构造奇异解。
