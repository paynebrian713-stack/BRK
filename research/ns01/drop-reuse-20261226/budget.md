# 区分回落中的正功和在新纪录上留下的净增长

2026-12-26 · NS-01 · [摘要](README.md) · [上游修订](radius.md) · [逐时恒等式](reuse.md) · [径向估计](envelope.md)

## 1. 对旧的有符号回落项还能说什么

先只在本节沿用[上次 (19)](../matched-paths-20261226/consequences.md) 的旧接收权、旧稀疏条件 \(m_R\le\kappa\mathcal L^4\) 和两个旧有符号数的定义。写
\[
 A_{\rm eff}=E/2+\Delta_+,\qquad
 A_*=2L-14\log\mathcal L,\qquad D_L=L/2-14\log\mathcal L .
\]
\(P_{\rm drop}^{\rm old}\) 取 \(A_{\rm eff}>A_*, E\le3L\)，每个这样的端都满足 \(\Delta>D_L\)。故接收时刻 \(t\) 落在 \(O_{D_L}=\{d>D_L\}\)。[旧半径条件的更正](radius.md) 不影响这类端能否通过第四行，因为
\[
 \ell\ge L/3-\log\mathcal L-O(1),\quad
 \ell+\Delta/2-2\log(1+\ell)>L/2
\]
在充分晚时成立。用到 \(\ell-2\log(1+\ell)\) 在 \(\ell>1\) 时递增及 \(1/3+1/4>1/2\)。这不表示重算合成场后接收符号一定相同。

以 \(P_{\rm fast}^{+4,\rm old}(O_{D_L})\) 指在同一旧接收权、旧稀疏接收和这些时刻上，取 \(A_{\rm eff}>A_*, E>3L\)，并**恢复**只因第四行失败的端。上标 \(+4\) 仅表示这个恢复。可以直接界
\[
 \boxed{\quad
 P_{\rm drop}^{\rm old}+P_{\rm fast}^{+4,\rm old}(O_{D_L})
 \le Y(O_{D_L})+o(B)
 \le \min\left\{\int_{O_{D_L}}D_0\,dt,\ \inf_\varepsilon J_\varepsilon\right\}+o(B).
 \quad}                                                         \tag{14}
\]
确实，在旧稀疏集上用[旧 (14)](../matched-paths-20261226/test.md)，取其参数 \(s=\log\mathcal L\)，仍能删掉 \(A_{\rm eff}\le A_*\) 的端。这只用了旧接收权有界、原支撑和双向检验，允许把第四行失败的端放回。余下的和正是左边两项。旧权 \(a_\xi\in[0,w]\)，故
\(a_\xi\widehat Y_{\rm rem}\le w(\widehat Y_{\rm rem})_+\)，由新 (R5) 得第一界。再用 (3) 与 (12) 的无密集水平版本。不能在这里写等号，也不能丢掉可能为负的快项。例如同一接收数由 \(100\) 和 \(-99\) 合成时，对净和的上界 \(1\) 无法分别控制两项。这只是符号检验。

## 2. 回到物理匹配量，剩下的端需要什么

从这里起一律用[修订 (R5)](radius.md) 和[回落稿 (5)–(6)](reuse.md) 的新权与水平。固定 \(0\le\tau\le\tau_*=\log(9/8)\)。在 \(\mathcal C_\tau\) 上，所有档都满足 \(m_R\le\kappa\Lambda,\ \Lambda=\log(\mathrm e+\mathcal L)\)。并且对所有出生时刻 \(a\le v\le t\)，
\[
 \Delta=n(v)-n(t)\le\tau-[m(t)-m(v)] .
\]
按[上次分账 (4)–(6)](../matched-paths-20261226/split.md) 的单端有符号和定义 \(P_\tau(\phi)\)。具体用修订后的 \(\widehat a_\xi\)，接收乘任一固定 \(0\le\phi(t)\le1\)，只取 \(t\in\mathcal C_\tau\)，负端和正端各按原符号加入。对每个端另保留下列三个条件的交集
\[
 \begin{split}
       &E>4L-11\log\mathcal L,\qquad \ell+\Delta/4>L-\log\mathcal L,\\
       &E/2+\Delta+5\log(2+E)+2\log(1+|\Delta|)
          \ge 2L-3\log\Lambda+D_x+H-C_1 .
 \end{split}                                                     \tag{15}
\]
这里 \(E=\int_v^t(u^r)_+^2dw\) 沿真实子午漂移扩散路径，\(I=\int_v^t U\,dw,\ Q=\int_v^t R_w^{-2}dw,\ \ell=\log(R_t/r')\)，
\(D_x=E/4-I+Q\ge0,\ H=(I-\ell)^2/[4(1+Q)]\)。常数 \(C_1\) 取原全路径检验允许的固定值。终端仍用原 Hodge 差核与真实接收分布。则
\[
        \int_{\mathcal C_\tau}\phi(t)y(t)dt=P_\tau(\phi)+o(B).   \tag{16}
\]
**证明。** 在[全路径 (11)–(14)](../matched-paths-20261226/test.md) 取 \(s=\log\Lambda\)。先删去已标记的端，绝对误差至多 \(C\delta\sqrt{BG_z}/\Lambda\)。由局部分母 \(m_R\le\kappa\Lambda\) 得 (15) 第二行。若 \(E\le4L-11\log\mathcal L\)，因 \(x+2\log(1+|x|)\) 在 \(x\le\tau_*\) 上有界，左侧至多 \(2L-\tfrac12\log\mathcal L+C\)。充分晚时与第二行矛盾。最后用 (R6)–(R7) 删去半径不合格端，(R5) 即给 (16)。乘子只缩小绝对误差上界，不重算整组接收时钟，也不对每个端重取正部。

于是对同一个 \(P_{\tau_*}(1)\) 有
\[
 \boxed{\qquad
 Y_{\rm lo}\le
 \min\left\{\int_{\mathcal B_{\tau_*}}D_0\,dt,\ \inf_{0<\varepsilon\le1}J_\varepsilon\right\}
       +P_{\tau_*}(1)+o(B) .\qquad}                               \tag{17}
\]
这用 (6)、(12) 和 \(N_I=o(B)\)。对 \(\tau=0\) 可直接用第一项相应的 \(\int_{\mathcal B_0}D_0\,dt\)，不能照抄第二项。若 \(Y_{\rm lo}\) 超过 (17) 中较小费用至少 \(c B\)，则保留端的净和至少为 \((c-o(1))B\)。一个特例是 \(G_r=o(B),\ \Sigma_A=O(B)\) 且 \(Y_{\rm lo}-\Sigma_A-3G_z/4\ge cB\)。这些额外条件均未证明普遍成立。

**若刚好达到速度门。** 对满足 (15) 且 \(E\le(4+o(1))L\) 的任意序列，第二行及 \(\Delta\le\tau_*\) 给
\[
 |\Delta|+D_x+H=o(L),\qquad m(t)-m(v)=o(L).
\]
用 \(x+2\log(1+|x|)\le C-(-x)_+/2\) 于 \(x\le\tau_*\) 即可。再用
\(D_x\ge(\sqrt Q-\sqrt E/2)^2\) 和 \(I=E/4+Q-D_x\)，得
\[
       Q/L\to1,\qquad I/L\to2,\qquad \ell/L\to2,\qquad
                     r'/R=\kappa^{2+o(1)} .                     \tag{18}
\]
最后一步用终点在 \(R/2<R_t<3R\)。还须有
\(\int_v^t[((u^r)_+-2/R_w)^2/4+(u^r)_-/R_w]dw=o(L)\)。
(18) 是保留下来的近门端的必要条件。远高于 \(4L\) 的端仍在 (15) 中，不能全部放到这个窄半径范围。

## 3. 净增长本身可以不计回落，但要保留其他收入

令 \(T\) 满足 \(n(T)>0\)，令
\[
 C_T=\{t:n(t)=m(t),\ m(t)<n(T)\}.
\]
因 \(\min(m,n(T))\) 绝对连续，其导数几乎处处等于 \(\mathbf1_{C_T} n'\ge0\)，所以
\(\mathcal N(T)=\int_{C_T}\mathcal N'\,dt\)。这一次只读首次达到终值所需的每一层。重复穿越和达到终值以后的回落都保留在历史里。若要加入早于 \(a\) 的固定初始纪录，初始至多差一份固定高度。

在 \(C_T\) 上把 \(\mathcal N'=y+u_0-D_0\) 这一笔净增长分给两项收入，每项至多分到自身的非负收入。对 \(y\) 的最小和最大分配率恰为
\[
     r_{\min}=(y-D_0)_+,\qquad r_{\max}=\min(y,\mathcal N').
 \tag{19}
\]
因为可分量 \(r\) 同时满足 \(0\le r\le y,\ 0\le\mathcal N'-r\le u_0\)，反过来满足这两项的任意 \(r\) 都可用。这是允许同一时刻总额内分配的数学范围，不主张任意分配都有局部物理实现。若改变格边界或其余收入的定义，范围也会变。

取两端或其间任一可测 \(r\)，令 \(\phi=\mathbf1_{C_T}r/y\)，分母为零时取零。密集水平内 \(\int_{C_T\cap\{n\in\mathcal I\}} r\,dt\le N_I/4\)，因为在纪录上每单位水平的净增量至多为 \(1/4\)。其余部分属于 \(\mathcal C_0\)。故由 (16)
\[
 \boxed{\qquad
 \mathcal N(T)=\int_{C_T}(\mathcal N'-r)dt+P_0(\phi)+o(B).
 \qquad}                                                        \tag{20}
\]
对于 \(r=r_{\min}\)，第一项就是 \(\int_{C_T}\min(\mathcal N',u_0)dt\)，保留了其余收入至多可分得的全部净增长。在 \(\mathcal C_0\) 上所有端均有 \(\Delta\le0\)。因此没有依靠大正 \(\Delta\) 的回落端可直接进入 (20) 的有符号项。它们仍可能通过改变以后的真实场间接影响新纪录。该表示可事后计算，未作在线性或改变源以后新解的结论。

**量级限制。** (20) 的原始分配恒等式精确，但换成路径后的误差是 \(o(B)\)。若 \(B/S\) 无界，不能当作 \(o(S)\)。即使 \(B=O(S)\)，也没有证明其他收入或纪录上的高速有符号项足够小。因此既不能从 \(Y_{\rm lo}\ge c_\beta'B\) 直接推断 \(r_{\min}\) 有正份额，也没有把全前缀斜率压到严格低于 \(1/8\)。

## 4. 不通过格边界上界，直接核对实际剩余收入

从[原四次恒等式 (1)–(2)](../joint-quartic-reception-20261225/proof.md) 出发。将同一低层匹配量投回物理点，记
\[
 Y_x=d_{\rm match}(q-q_h)_+\Pi_t,\quad
 d_{\rm match}=\min(\chi_{\rm cov},\rho_{\rm lo}),\quad
 q=[\min(-U,-U_g)-r^{-2}]_+,\quad
 p_x=(-U-r^{-2})\Pi_t-\tfrac34|\nabla W|^2 .
\]
此处 \(d_{\rm match}\) 用[上次逐点分配 (1)](../matched-paths-20261226/split.md)，与回落深度区分。\(\int Y_xd\mu=y(t)\)，\(0\le Y_x\le q\Pi_t\)，\(\int p_xd\mu=\mathcal N'\)。取
\[
 u_x(t)=\int(p_x-Y_x)_+d\mu,\qquad D_x^{\rm phys}(t)=\int(Y_x-p_x)_+d\mu .
\]
这里 \(D_x^{\rm phys}\) 是时刻 \(t\) 的物理空间差额，与 (15) 沿随机路径的 \(D_x\) 无关。于是
\[
             \mathcal N'=y+u_x-D_x^{\rm phys}.                   \tag{21}
\]
在固定被积式 \(p_x\)、固定匹配分配下，这是将逐点差额拆为两非负项时各自最小的一对。物理空间积分后才取正部会允许跨点相消，范围不同。它还保留了原来的两向梯度和角向项，不用放宽的端点上界。可在 (3)、(6) 的 \(Y\) 版本、(14)、(17)、(19)–(20) 里成对替换 \((u_0,D_0)\)。若要在同一时刻选较小上界，用
\((\min(u_0,u_x),\min(D_0,D_x^{\rm phys}))\) 仍保持等式，因为两对差相同。不能把两笔扣费相加。

用标签场可以把实际剩余收入写成只看未匹配部分的量。令
\[
 R_{\rm rest}(t)=\int [q\Pi_t-Y_x-\tfrac34|\nabla W|^2]_+\,d\mu .
\]
将 \(p_x\) 中的 \(-U\) 换为 \(\min(-U,-U_g)\) 后，余项的正部恰为此被积式。理由是当取小后输入非正时两式正部都为零。由正部的单调性和 Lipschitz 性，
\[
 0\le u_x-R_{\rm rest}\le\|U-U_g\|_\infty,\qquad
                 \int_a^T(u_x-R_{\rm rest})dt=o(S) .             \tag{22}
\]
因此取 (21) 下的最小分配 \(r_{\min}^x=(y-D_x^{\rm phys})_+\)，在纪录上有
\[
 \boxed{\quad
 \int_{C_T}r_{\min}^x\,dt=
 \mathcal N(T)-\int_{C_T}\min(\mathcal N',R_{\rm rest})dt+o(S).
 \quad}                                                         \tag{23}
\]
从 (19) 算出 \(\mathcal N'-r_{\min}^x=\min(\mathcal N',u_x)\)，再用 (22) 即得。特别地，若末项积分至多 \((1/8-c)S\)，则物理分配下这份匹配至少须给 \((c-o(1))S\) 净增长。只有换成 (20) 的路径表达式时才另外产生 \(o(B)\) 的误差。若 \(B=O(S)\)，上述条件还迫使 (15) 的纪录端提供相应正净和。

式 (23) 把“其他收入能否独自解释新增高度”落到一个可直接检查的剩余量。这里用的是每时刻原四次恒等式的一种固定空间写法，局部通量已在全空间积分时消去。它没有给出删除真实源后的新 NS 历史，也没有证明该剩余量小。下一项应分解纪录上 \(q\Pi_t-Y_x\) 的未匹配部分，先核对它在扣除两向梯度后仍为正的区域对 (23) 的贡献。
