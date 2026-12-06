# BL-01｜把 Cartan 余圈与层析不尽拆成可检验命题

2026-12-06（Asia/Shanghai）。研究基准为 20865a9691dcca9c6e7f5e7da56142f61e94c9ab。对照用户提供的总表页首 v1.5 修订、§1 和 §6。所读文件的 SHA-256 为 B5990264A964C86F3D76D19DE30C56F18219C74CBAC321E0F6C7BCAC6DF8BF64。本文沿用 §6 将 GPT 局部层析作为类比的处理，并把其中的两个数学问题各自写明。定向复盘中已有过同类拆分，压缩规则的可组合性和它对实际查询的预测充分性需要分别证明。[原 BL-01 定向复盘](https://github.com/paynebrian713-stack/BRK/blob/20865a9691dcca9c6e7f5e7da56142f61e94c9ab/research/bl01/pure-boundary-constructible-stability-review-20261201.md)

## 1. 原先的等号混合了两个输入

原表 §1 把“对角截面未能层析的剩余”、Cartan 余圈类和 GPT 局部层析的破坏量写在同一行。按 v1.5 页首，若选原稿的正规化子生成代数 \(\mathcal M_{\mathcal A}\)，在其中使用 Feldman–Moore 余圈还需核对对角的最大交换性和忠实正规条件期望。以下在有可分前对偶的 Cartan 对 \(A\subset M\) 上推导，记其条件期望为 \(E_A\)。下列两个问题的量词不同。

1. **指定读出能否决定目标。** 固定 \(M\)、允许态族和观测 \(T\)，问 \(\omega|_A=\omega'|_A\) 是否蕴含 \(\omega(T)=\omega'(T)\)。GPT 局部层析则给定复合态空间和两侧的产品效应，以这些效应的统计为读出，问复合态是否被唯一决定。
2. **指定正规化子怎样提升成相干算子。** 固定并标记基底 \((X,\mu,\mathcal R)\)，问规范化二余圈能否由可测的箭头相位改写为 \(1\)。二余圈进入正规化子提升的乘法，并满足保证乘法结合的余圈恒等式。允许更换基底标记时，还须比较关系同构及其诱导的类。

第二个命题使用 Feldman–Moore 表示 \(A=L^\infty(X,\mu)\subset M(\mathcal R,\sigma)\)。只有在指定了比较对象、态或操作和可读数据之后，才有可检验的“能够取得 \([\sigma]\)”命题。原表关于给定公理能否确定取值的主张，还需固定其允许的模型类与等价关系。[Feldman–Moore II，§2 与定理 1](https://bpb-us-e1.wpmucdn.com/sites.northeastern.edu/dist/4/7815/files/2024/07/FeldmanMoore2.pdf) · [Hardy–Wootters 的局部层析](https://arxiv.org/abs/1005.4870)

## 2. 平凡余圈上的精确预测损失

对含幺 von Neumann 子代数 \(A\subset M\) 和 \(T=T^*\in M\)，在全体正规态上，指定查询的最坏绝对预测误差为

\[
 \inf_f\,\sup_{\omega\in\mathcal S_{\rm n}(M)}
      |f(\omega|_A)-\omega(T)|=\operatorname{dist}(T,A_{\rm sa}).
\]

上界用 \(A\) 中逼近 \(T\) 的自伴算子。下界用自伴正规泛函的弱星分离。距离是 \(T\) 在 \(A_{\rm sa}\) 的预零化子上所诱导泛函的范数。取范数至多 1 的自伴正规泛函 \(f_0\) 消去 \(A\)。它在单位元上为零，所以 Jordan 正负部质量相等，各自归一化给两份同读出的正规态。它们在 \(T\) 上的分离使同一个报告的最坏误差至少为 \(|f_0(T)|\)。对 \(f_0\) 取上确界即可。指定后续操作及评分观测变成一个已给定的 Heisenberg 查询后，也可用这条公式评价当前读出。

若评分为实际测量 \(T\) 的平方损失，则报告 \(a\) 的风险为 \(R_\omega(a)=\omega((T-a1)^2)\)，其超过知晓 \(\omega\) 时条件最优风险的部分恰为 \((a-\omega(T))^2\)。因此，在全体正规态上，最坏额外平方风险的下确界为上述距离的平方。

在 \(M_2(\mathbb C)\) 的对角 Cartan 上，标记等价关系是两点全关系，取平凡余圈 \(\sigma=1\)。令

\[
 T=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 \rho_\pm=\tfrac12(I\pm\eta T),\qquad 0<\eta<1 .
\]

两份忠实态的每个对角统计完全相同，目标期望分别为 \(\pm\eta\)。任何只读对角数据的同一个报告，对这两份期望的最坏绝对误差至少为 \(\eta\)。若评分为实际测量 \(T\) 的平方损失，两态的条件最优风险为 \(1-\eta^2\)，而共同报告的最坏额外风险至少为 \(\eta^2\)。若取 \(\eta\to1\)，任意自伴对角逼近的误差至少为 1，取零达到这个值。

这个见证在原来的 Type III₁ 对象类中也有实例。取 Kosloff 的自由非奇异 Type III₁ Bernoulli 移位 \(S\)，以 Krieger 的型判别取交叉积 \(M=L^\infty(X,\mu)\rtimes_S\mathbb Z\)。其 Cartan 对角为 \(A=L^\infty(X,\mu)\)，所用轨道关系的余圈为平凡类。取正测度集合 \(D\) 使 \(D\cap S(D)\) 为空，令 \(e=1_D\)、\(v=U_S e\)，\(v^*v=e\)、\(vv^*=1_{S(D)}\)。这样的 \(D\) 可取自一个被 \(S\) 实质移动的集合与其逆像之差，必要时取该集合的补。\(T=v+v^*\) 自伴且范数 1。对 \(eMe\) 上的正规态 \(\tau\)，令

\[
 r_\pm=(e\pm v)/\sqrt2,\qquad
 \omega_\pm(X)=\tau(r_\pm^* X r_\pm).
\]

有 \(r_\pm^*r_\pm=e\)。交叉项在 \(a\in A\) 上消失，所以 \(\omega_+|_A=\omega_-|_A\)，而 \(Tr_\pm=\pm r_\pm\)。两态在目标 \(T\) 上分别给 \(+1,-1\)。若要求忠实态，可分别和同一忠实正规态作相同的凸混合，保留严格分离。因此，在有完整对角数据的意义下，零余圈类和严格的指定查询误差能够同时成立。[Kosloff 的 Type III₁ 移位](https://arxiv.org/abs/0912.1094) · [Krieger 比率集与交叉积型](https://link.springer.com/chapter/10.1007/BFb0060653)

同一见证也可只安排后续对角测量。令 \(p=vv^*\)、\(D_0=e-p\in A\)、\(W=\exp[(\pi/4)(v-v^*)]\)。在 \(e+p\) 的二阶矩阵角内，\(v\) 是矩阵单位，故 \(W D_0 W^*=T\)。两态现在对整个 \(A\) 给相同结果，若先施加同一个 \(W^*\) 再测对角观测 \(D_0\)，实际结果却分别确定为 \(+1,-1\)。只读初始 \(A\) 的最坏额外平方风险恰为 \(1\)。此处约定 \(W^*\) 为允许操作，其反自伴指数的算子范数为 \(\pi/4\)。

对给定的 Heisenberg 转移 \(\Phi:M\to M\)（正规保幺正映射），在全体正规态上，当前对角数据能预测所有后续对角观测，当且仅当 \(\Phi(A)\subseteq A\)。充分性由代入得到，必要性由上面的距离公式和 \(A_{\rm sa}\) 的范数闭性得到。这一条件也适用于逐步保 \(A\) 的有限转移序列。正规化子共轭满足保 \(A\)，上例用的 \(W^*\) 则把后续查询 \(D_0\) 拉回 \(T\)。

## 3. 复合态产品读出的检验

若两个含幺复 von Neumann 子代数 \(N_1,N_2\) 互相对易，所有产品效应 \(ab\) 的联合统计决定 \(N_1\vee N_2\) 上的正规态。理由是两侧的效应线性张成各自的代数，而 \(N_1N_2\) 的线性张成是含幺的 \(*\)-代数，超弱闭包正是生成代数。即使取 Type III 因子 \(N_1\) 与其交换子 \(N_2=N_1'\)，它们生成 \(\mathcal B(\mathcal H)\)，上述读出也成立。此时若要 split，所需的 Type I 中间因子必须夹在 \(N_1\) 与 \(N_2'=N_1\) 之间，因而不存在。于是正规态产品读出的单射性与 split 各有自己的量词。[Longo 关于 split 的定义，§7.1](https://www.mat.uniroma2.it/~longo/Lecture-Notes_files/LN-Part2.pdf#page=28)

两实量子位则给出产品读出的一个明确失败例。令 \(J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\)、\(Q=J\otimes J\)、\(\rho_\pm=(I\pm\eta Q)/4\)。\(Q\) 为实对称、迹零、平方为 \(I\)。对任意实对称局域效应 \(a,b\)，

\[
 \operatorname{Tr}\big((\rho_+-\rho_-)(a\otimes b)\big)
 =\frac{\eta}{2}\operatorname{Tr}(Ja)\operatorname{Tr}(Jb)=0 .
\]

联合观测 \(Q\) 给出期望 \(\pm\eta\)。允许复自伴局部效应时，\((\mathrm iJ)\otimes(\mathrm iJ)=-Q\) 是两项局部可观测量的积，可分开这对密度矩阵。改变允许效应就改变了这次层析检验。[实量子理论与双局部层析](https://arxiv.org/abs/1005.4870)

## 4. 给定相干正规化子提升时的重建引理

固定标记的标准概率空间和可数非奇异等价关系 \((X,\mu,\mathcal R)\)。给定一个可数的变换群，轨道关系为 \(\mathcal R\)。对每个群元素 \(\theta\)，取固定的正规化子幺正 \(U_\theta\)，其符号支撑在图 \((x,\theta^{-1}x)\)，图上相位为 \(u_\theta(x,\theta^{-1}x)\in\mathbb T\)，恒等元取 \(U_{\rm id}=1\)。共轭 \(U_\theta a U_\theta^*=a\circ\theta^{-1}\) 只用基底变换。固定 \((X,\mu,\mathcal R)\) 后，对任意 \(\sigma\)，正规态在 \(A\) 上的全体限制也都是 \(\mathcal S_{\rm n}(A)\)，因为每个对角态 \(\rho\) 都能经 \(\rho\circ E_A\) 延拓。[Levene 等，定义 2.7 与 2.12](https://arxiv.org/abs/1409.2649)

**充分条件。** 假设可相干控制这些固定提升及其逆元，并能从一个对角限制为 \(\mu\) 的正规态 \(\varphi\) 上取得下述投影的完整期望数据。则可在固定标记的 \(\mathcal R\) 上重建 \([\sigma]\)。

给群元素排序，恒等元列首。对每条箭头 \((x,y)\)，选第一个满足 \(\theta y=x\) 的标号 \(s(x,y)\)，并令
\(b(x,y)=u_{s(x,y)}(x,y)\)。可数性使 \(s,b\) 可测。对三条箭头 \((x,y),(y,z),(x,z)\)，分别取标号 \(\theta,\eta,\kappa\)。令 \(F_{\theta,\eta,\kappa}\) 为所有具有这三个选定标号的起点 \(x\)，其中 \(y=\theta^{-1}x\)、\(z=\eta^{-1}y\)。这样在 \(F_{\theta,\eta,\kappa}\) 上有 \(z=\kappa^{-1}x\)。这个选择也适用于多种群元素在某点表示同一箭头的情形。

令 \(V_{\theta,\eta,\kappa}=U_\theta U_\eta U_\kappa^*\)。对每个可测 \(E\subset F_{\theta,\eta,\kappa}\)，图支撑卷积给出

\[
 1_E V_{\theta,\eta,\kappa}
 =1_E\, b(x,y)b(y,z)\overline{b(x,z)}\,\sigma(x,y,z)\in A .
\]

具体地，前两个符号卷积后，在 \((x,z)\) 上的系数为 \(u_\theta(x,y)u_\eta(y,z)\sigma(x,y,z)\)。乘第三项的伴随，等价于在 \(E\) 上将此系数除以 \(u_\kappa(x,z)\)。故

\[
 \varphi(1_E V_{\theta,\eta,\kappa})
 =\int_E ((\delta b)\sigma)(x,\theta^{-1}x,\eta^{-1}\theta^{-1}x)\,d\mu(x).
\]

对每个标号三元组，所有 \(E\subset F_{\theta,\eta,\kappa}\) 的数据确定这个复测度的 Radon–Nikodym 密度。可数标号三元组覆盖可合成箭头对，\(\mu\) 的准不变性使相应的几乎处处结论也成立于关系上的计数测度。重建的余圈代表元为 \((\delta b)\sigma\)。将箭头相位变更视为等价后，得到 \([\sigma]\)。[图支撑卷积，定义 2.7–2.12](https://arxiv.org/abs/1409.2649) · [Feldman–Moore 的分类](https://bpb-us-e1.wpmucdn.com/sites.northeastern.edu/dist/4/7815/files/2024/07/FeldmanMoore2.pdf)

单次查询可用一个 \(\lvert+\rangle\) 辅助量子位实现。令 \(V=V_{\theta,\eta,\kappa}\)，施加辅助位控制的 \(V\)，然后测辅助位的 Pauli \(X\) 或 \(Y\) 与 \(1_E\) 的乘积。两项期望分别是 \(\varphi(1_E V)\) 的实部和虚部。固定提升的可重复性、相干控制、对角投影和可取得的完整期望数据都是引理前件。同调类的重建使用整个数据族。固定有限采样下的稳健判据仍有待证明。

在三点无扭曲例中，令 \(P\) 为循环置换矩阵。两次基本提升取 \(P\)，合成提升在两种规范中分别取 \(P^2\) 和 \(\mathrm i P^2\)，三次乘积便分别为 \(I\) 和 \(-\mathrm i I\)。这两个读数对应同一个 Cartan 对和同一个平凡类。三点全关系的任何二余圈都是余边界，因为固定基点 \(o\) 后，余圈恒等式给出 \(\sigma(x,y,z)=\sigma(x,y,o)\sigma(y,z,o)/\sigma(x,z,o)\)。此例检验一个单独的相位统计是不是同调类的见证。

## 5. 这次拆分改变的证明任务

平凡余圈的 Type III₁ 例已经给出了在更新后发生的预测失败。沿预测问题推进时，给定允许的后续操作和查询族，检查 Heisenberg 查询到当前读出代数的距离。沿余圈问题推进时，先为实际模型确定 Cartan 对和标记关系。若关系超有限，按 Feldman–Moore 的消失定理，此处的同调类恒为零，指定查询的风险仍可为正。要在 \(U(1)\) 浴或另一个物理模型中检验可能变化的类，先须给出允许该变化的关系与模型族，再构造可执行的相干控制、限制读出次数，并在同一历史上界定估计误差。[Feldman–Moore I，定理 6](https://bpb-us-e1.wpmucdn.com/sites.northeastern.edu/dist/4/7815/files/2024/07/FeldmanMoore1.pdf)

有限矩阵复算使用整数复矩阵和有理数。核对了二阶角内的转移与 17 个平方风险取值、两实量子态在九个实对称产品基元上的统计，以及三点置换作用的 27 组三项回路读数和 81 条余圈恒等式。其中有 6 组以不同标号表示逐点相同的合成箭头。Type III₁ 的对象与距离公式依赖上述解析证明。BRK 接口未返回 BL-01 的现行契约或前沿，独立形式验收待完成。

自由唯一性和三层框架另有各自的量词和论证。固定正强度下预测风险的量词仍从 [PR #265 的量词与对照](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md) 接续。
