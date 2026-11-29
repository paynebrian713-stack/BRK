# Ξ v0.36 高斯方差、背景端点与 KNSS 读点

2026-11-29（Asia/Shanghai）。NS-01，基准 main 214d5c66577c2d398f5827839b1db17dffb4d96b。直接依赖 [Ξ v0.35 的常背景 Leray 通量估计](xi-v035-background-gaussian-AH95-gap-20261129.md)、[Ξ v0.14 的物理换算](ah-first-hit-physical-pullback-source-only-no-go-20261129.md) 与 [同一物理历史上的有限能量规范化](finite-energy-owner-replay-descent-20261129.md)。

本轮在规范有限能量 NS 历史上直接证明首达间隙不等式，允许物理读点移动与扣除任意时变的空间常速度。时变背景只通过两端的净变化进入上界。固定读点、每记录固定背景的分支由此可直接处理，包括扣背景后仍在原 KNSS 物理点读取的情况。另有一个独立入口检验，原 KNSS 全速度在记录点的首达对某个固定小阈值必在有界的归一化热龄发生。

## 1. 恢复段落与原始记录

| 来源 | 位置和使用范围 | SHA-256 |
| --- | --- | --- |
| REC-AH-08A | AH55，700–718 行。授权时变平移同时改变常速度和线性压力。 | 0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c |
| REC-AH-08B | AH59，312–340 行。AH60，426–460 行。热龄读数、首达和全固定阈值发散分支。 | 9c561589315fd6c1db5541c4b8624fd99505ecac5abc7dd12e406ba3322dcbdb |
| REC-AH-08F | AH83，340–353 行的记录最大界。AH84，453–492 行的移动热坐标。AH85，548–580 行的 \(a_n+\beta_n\)。 | 474f4ce3c6184c9d21ad400395c89b55bb7e2ed1d2a0ca4649a3b5cc330a5fc5 |
| REC-AH-08G | AH91，684–730 行的输运与残差合计。 | 49801408bdd5057b9f196d259f615edd47569d1d52b539dec2c09109820baa6c |
| REC-AH-08H | AH95，400–490 行的同父梯度和间隙式。AH96，590–620、665–746 行的条件 good-D 抽取与标量分离。 | 3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934 |

[KNSS 原论文 §4 与 (6.2)](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf) 的第 \(n\) 个裸记录取固定空间点 \(x_n\)、记录时间 \(t_n\)、最大量级 \(M_n\)，读取
\[
v_n(y,s)=M_n^{-1}u(x_n+y/M_n,t_n+s/M_n^2),
\qquad
|v_n(0,0)|=1,\quad \sup_{s\le0}|v_n|\le\gamma_n\to1
\]
（过去界取在第 \(n\) 个定义域内）。AH84–85 另有移动热坐标与终端速度 \(a_n\)。本地恢复段落给出了这些对象的作用，但仍缺实际 \(W_n\) 对 \(v_n\) 的完整首层变换式。以下先证明适用的物理定理，再逐项检验可由已读原式辨认的情况。\(\beta_n\) 的源残差定义本身不指定实际读点的运动。

## 2. 物理定理

在整个 \(\mathbb R^3\) 取黏性一、在所读区间有界、正规且有限能量的 NS 解 \(v(y,s)\)，时间以记录点记为 \(s=-A\)。令 \(A\in I=[B_-,B]\)，\(0<B_-\le B\)，\(\delta=(B-B_-)/B\le1/2\)。取绝对连续读点 \(h(A)\)，\(\dot h\in L^2(I)\)，空间常向量 \(b(A)\)，并定义
\[
F(A)=A\,P_A\bigl|v(-A)-b(A)\bigr|^2(h(A)),
\qquad
D=B^{-1/2}\int_I \|\nabla v(-A)\|_2^2\,dA .
\]
\(P_A=e^{A\Delta}\)。假设 \(F(B_-)=\lambda\)、\(F(B)=\kappa\)、\(0<\lambda<\kappa\)，且 \(F\le\kappa\) 于 \(I\)。只用这些读数条件，无须为 \(b\) 假设时间可微性。

写 \(b_\pm=b(B_\pm)\)，其中 \(B_+=B\)。则
\[
\boxed{
\kappa-\lambda
\le C_\kappa\left(\delta+D+\sqrt D\,\|\dot h\|_{L^2(I)}
+\sqrt B\,|b_+-b_-|\right).
}
\tag{2.1}
\]
如果 \(\delta,D,\sqrt D\,\|\dot h\|_{L^2(I)}\to0\)，还有尖锐的必要条件
\[
\boxed{\liminf\sqrt B\,|b_+-b_-|\ge\sqrt\kappa-\sqrt\lambda.}
\tag{2.2}
\]

在 KNSS 物理换算中，\(A=M_n^2\tau\)，\(R=\sqrt B/M_n\)，\(D=\mu_u(I_{\rm phys})/R=\mathfrak d_n\)，因为切片梯度平方按 \(M_n^{-1}\) 缩放，\(dA=M_n^2d\tau\)。锚点项的 \(L^2\) 速度范数对该缩放不变，且 \(\sqrt B|b_+-b_-|=R|c_+-c_-|\)，其中 \(c(t)\) 是原物理单位中的扣除速度。

## 3. 方差与均值的独立估计

记
\[
m(A)=P_Av(-A)(h(A)),\quad Q(A)=\|\nabla v(-A)\|_2,\quad
Z_A=v(-A)-m(A),\quad V(A)=A P_A |Z_A|^2(h(A)).
\]
热核是概率核，且 \(P_AZ_A(h(A))=0\)。所以严格分解为
\[
F(A)=V(A)+A|m(A)-b(A)|^2,\qquad 0\le V\le F .
\tag{3.1}
\]
这一步消除了 \(b'\) 对真实速度方差的影响。

令 \(N(v)=\mathbb P[(v\cdot\nabla)v]\)。由 \(\partial_sv=\Delta v-N(v)\) 可在正规区间内对高斯平均求导，沿读点有
\[
\begin{split}
m'&=P_A N(v)(h)+\dot h\cdot\nabla P_Av(h),\\
V'&=V/A+2A P_A|\nabla v|^2(h)+2A P_A[Z_A\cdot N(v)](h)
       +2A P_A[Z_A\cdot(\dot h\cdot\nabla)v](h).
\end{split}
\tag{3.2}
\]
第二式可直接对 \(A P_A|v|^2-A|m|^2\) 求导。两式使用 \(v(-A)\) 及规范的全空间压力。对绝对连续读点，链式法则在几乎处处给出 (3.2)，也给两端的积分等式。

由有限能量 Sobolev 及 Riesz 变换，
\[
\|v\|_6\lesssim Q,\quad \|\pi_v\|_3\lesssim Q^2,\quad
|m|\lesssim A^{-1/4}Q,\quad
|P_A N(v)(h)|\lesssim A^{-1}Q^2 .
\tag{3.3}
\]
最后一个估计先写 \(N(v)=\operatorname{div}(v\otimes v)+\nabla\pi_v\)，把导数移到热核并用 \(\|\nabla G_A\|_{3/2}\lesssim A^{-1}\)。

为估计方差中的非线性，写
\(N(v)=N(Z_A)+(m\cdot\nabla)v\)。\(Z_A\) 的高斯均值为零，所以 [v0.35 §2](xi-v035-background-gaussian-AH95-gap-20261129.md) 通量估计中与高斯均值相乘的交叉项为零，从而
\[
|2A P_A[Z_A\cdot N(Z_A)](h)|\lesssim \sqrt V A^{-1/2}Q^2 .
\]
任意空间常向量 \(d\) 满足
\[
|2A P_A[Z_A\cdot(d\cdot\nabla)v](h)|
\lesssim |d|\sqrt V A^{-1/4}Q .
\tag{3.4}
\]
这是加权 Cauchy–Schwarz 与 \(\sup G_A\lesssim A^{-3/2}\)。代入 \(d=m\) 再用 (3.3)，也是 \(C\sqrt V A^{-1/2}Q^2\)。代入 \(d=\dot h\) 则保留真实读点工作。

用 \(A\asymp B\) 和 \(\|\nabla P_A v\|_\infty\lesssim A^{-3/4}Q\) 在时间上积分，得到
\[
\begin{split}
|V(B)-V(B_-)|&\le C_\kappa\bigl(\delta+D+\sqrt D\,\|\dot h\|_2\bigr),\\
\sqrt B\,|m(B)-m(B_-)|&\le C\bigl(D+\sqrt D\,\|\dot h\|_2\bigr).
\end{split}
\tag{3.5}
\]
特别是线性热尺度项由 \(V\le\kappa\) 支付 \(O_\kappa(\delta)\)，黏性项用 \(A\|G_A\|_\infty\lesssim A^{-1/2}\) 支付 \(O(D)\)。

设 \(d_\pm=m(B_\pm)-b_\pm\)。由 (3.1)，\(\sqrt B\,|d_\pm|\le\sqrt{2\kappa}\)。将两个均值偏差项相减并用
\[
\big|B|d_+|^2-B_-|d_-|^2\big|
\le (B-B_-)|d_-|^2+B(|d_+|+|d_-|)|d_+-d_-|
\]
与 (3.5) 即得 (2.1)。在 (2.2) 的极限下，令 \(x=V(B_-)\in[0,\lambda]\)，则 \(\sqrt B(|d_+|-|d_-|)=\sqrt{\kappa-x}-\sqrt{\lambda-x}+o(1)\)，误差对该区间一致。这一差随 \(x\) 增，最小值为 \(\sqrt\kappa-\sqrt\lambda\)。由 (3.5) 的第二行和逆三角不等式得 (2.2)。

### 固定背景和受控移动的推论

固定物理点 \(h\)、每记录固定扣除速度 \(b\) 时，(2.1) 直接成为
\(\kappa-\lambda\le C_\kappa(\delta+D)\)。例如实际读取若为 \(W_n=v_n-a_n\) 且读点固定，正向 NS 方程里的 \(a_n\cdot\nabla W_n\) 可能不在已恢复的 AH95 残差式中，但上述估计已经计入其作用。

更一般地，从 (3.1)、(3.3) 得
\[
\int_I |b(A)|^2\,dA \lesssim D+\kappa\delta .
\tag{3.6}
\]
故若 \(|\dot h|\le C_0|b|\)，真实读点项也由 \(C_{\kappa,C_0}(\delta+D)\) 控制。这涵盖 AH55 同行读点 \(\dot h=-b(A)\)，即使 \(b\) 随时间变动。在该类回放中，\(\delta,D\to0\) 已足以触发尖锐端点必要条件 (2.2)。若 \(b=b_n\) 固定且 \(\inf_n|b_n|>0\)，任意统一有界的读点速度也满足此条件。此时当 \(B\to\infty\)，\(|m|\ge |b_n|-\sqrt{\kappa/A}\) 和 (3.3) 还给 \(D\gtrsim B-B_-\)。所以 good-D 会强迫归一化间隙的绝对宽度趋零。

## 4. KNSS 原记录的终端检验

在足够大的 \(n\) 上，KNSS 记录的定义域包含 \([-2,0]\)，且有统一全空间 \(L^\infty\) 界。其规范 mild 方程在 \([-1,0]\) 给统一的局部连续模，见 [KNSS §4](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。与 \(|v_n(0,0)|=1\) 合用，有固定 \(\rho>0\)、\(A_0>0\)，使 \(|v_n(y,-A_0)|\ge1/2\) 于 \(|y|\le\rho\)。于是
\[
A_0 P_{A_0}|v_n(-A_0)|^2(0)
\ \ge\ (A_0/4)\int_{|y|\le\rho} G_{A_0}(y)\,dy>0
\]
一致。选比该量小的一个固定有理 \(\eta>0\)，裸记录的 \(B_n(\eta)\le A_0\)。因此，AH60 全固定阈值发散的分支与同一 KNSS 终端的裸全速度固定读点不相容。

若读数为 \(v_n(h_n(A)+y,-A)-b_n\)，其中 \(b_n\) 为每记录常向量，\(h_n(0)=0\)，且 \(h_n\) 在 \(A=0\) 有统一连续模，证明给出更精确的必要条件
\[
\lim_{n\to\infty}|b_n-v_n(0,0)|=0.
\tag{4.1}
\]
若差沿子序列至少为 \(\epsilon>0\)，用同一局部连续模与读点连续模选 \(A_0(\epsilon)\) 和球，使该球上 \(|v_n(h_n(A_0)+y,-A_0)-b_n|\ge\epsilon/2\)。又有一个固定有理阈值在有界热龄首达，和全阈值发散矛盾。由 (4.1) 有 \(|b_n|\to1\)，若读点在实际间隙内也具有统一有界的速度，§3 已覆盖这类常背景读取的相对薄 good-D。

这一检验限定了 v0.14 的适用对象。该文的热核缩放对其 (2.1) 明定的读取仍正确。将其指定的完整速度读取直接等同于 AH60 发散分支的裸 KNSS 记录，会与这里的有限热龄下界冲突。回放已选定的物理读点与在新坐标中重新提取首达也需要分开处理。

## 5. 时变背景在正规历史上可独自产生首达间隙

取同一个零速度有限能量父解 \(v=0\)，任取 \(B\to\infty\)、\(L>0\) 且 \(L/B\to0\)，令 \(B_-=B-L\)。在 \(0\le A\le B\) 取
\[
b(A)=\sqrt{\lambda/B_-}\,e^{\sigma(A-B_-)}e_3,\qquad
\sigma=\frac1{2L}\log\frac{\kappa B_-}{\lambda B}>0 .
\]
\(F=A|b(A)|^2\) 严格递增，首达恰为 \(B_-,B\)，\(D=0\)，\(V=0\)，而
\[
\sqrt B\,|b_+-b_-|=\sqrt\kappa-\sqrt{\lambda/(1-\delta)}
\longrightarrow\sqrt\kappa-\sqrt\lambda .
\]
取 \(h'=-b\)，则这是 AH55 所允许的加速坐标读数。事实上 \(W(y,s)=-b(-s)\) 和压力 \(-b'(-s)\cdot y\) 精确满足坐标中的 NS 方程。原父解始终为零。可将 \(b\) 在 \(A>B\) 平滑单调延伸至 \(O(B^{-1/2})\) 的正常量，从而每个固定正阈值都存在首达，且随 \(B\to\infty\) 发散。这个例子证明净端点项不可省，也达到 (2.2) 的常数，作用域为同一正规父解的时变回放。它并未产生 KNSS 最大记录或首次奇异历史。

## 6. 实质进展评估与接续

- **定理层面的推进。** 固定读点、常背景扣除时，不依赖 AH91 残差写法是否省去均匀输运，原物理方程已在逐间隙排除相对薄 good-D。满足 §4 终端条件并在间隙内速度统一有界的常背景读点也在覆盖范围。在真实读点工作的量趋零时，时变背景问题收敛为一条尖锐的端点条件，且正规回放的例子表明该条件有实际内容。
- **首奇异入口。** 裸 KNSS 记录不能直接提供 AH60 的全阈值发散。AH95–96 以所选间隙和 good-D 为输入，恢复段落未给任意同父首次奇异历史产生这些前件的定理。下一步应取得实际 \(W_n\) 的首层坐标与两个端点的读数，核对是常背景、时变背景，还是另有读点运动，再定位 all-threshold 发散与 good-D 进入冻结选择器的具体假设。由 (2.1) 可检验读点工作的 \(\sqrt D\,\|\dot h\|_2\) 和背景的 \(\sqrt B|b_+-b_-|\) 是否同时趋零。
- **证据边界。** 手工解析证明，热核尺度、符号和示例端点做了内部复核，独立复核与形式验收待做。BRK 云端读取已响应。仓库任务 NS-01 未作为本轮服务端研究公开，当前可读的 [NS_INTERACTION_DEV_V01](../radial-stretch/evidence/contract_record.json) 契约为周期瞬时场，不能接收本轮全空间同父历史结论。
