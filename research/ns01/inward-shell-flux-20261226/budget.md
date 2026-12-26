# 什么时候快涨会成为必须反复支付的回落

接[主稿 §3](proof.md)。在下面的检验中，归属始终按同一端、同一出生和同一格 \(J\) 确定。不能用各处分别找到的快涨拼接成一条历史。

## 1. 必须有多少个不同时间格留下净正读数

令 \(D=e^{2\epsilon_T L+4}\)，\(n_*=\lfloor q\rfloor\)，\(q=\kappa^{-1}e^{-128H_0}\to\infty\)。用[接收后稿 §1](arrival.md) 的全部细格 \(I\)，此处无需删除任何格。若 \(P_{\rm rise}(D)\ge cB\)，将
\[
               \mathbf1_{\{N_I^+(t)>D V(t)\}}
\]
放在[上游 (C1)](../signed-reuse-20261225/coherence.md) 中。这是父解及 \(R,t\) 确定、对各原格 \(j\) 相同的指标。上游的前向与反向误差均可在它以前取绝对值，冻结的是路径权，未平移此指标。故 (C2)–(C6) 仍成立。对其中选出的同一端，记 \(d\) 为加此限制的实际信号或其条件平均，
\[
 \begin{split}
 \mathcal M(d)&=\left\langle\left(\int_J d(t)\,dt\right)_+^2\right\rangle_*
         \ge c_1{\cal B}_*,\\
 \mathcal J(d)&=\left\langle R^2\int_J|d(t)|^2dt\right\rangle_*
           \le C\delta^2\kappa B,\qquad
 |K_\tau(d)-\mathcal M(d)|\le2\tau\mathcal J(d).
 \end{split}                                                      \tag{1}
\]
其中 \({\cal B}_*=\kappa hB/(\mathcal L^4 e^{2\Lambda})\)。固定 (1) 平均号中的一份历史，令 \(N_+\) 为满足 \(\int_I d(t)dt>0\) 的细格数。由只在上界中丢掉非正积分，再用 Cauchy–Schwarz，
\[
 \mathbf1_{\{N_+< n_*\}}\left(\int_J d(t)dt\right)_+^2
      \le n_* \xi R^2\int_J |d(t)|^2dt,\qquad
                n_*\xi\le e^{-64H_0}.
\]
因此这些历史的 \(\mathcal M\) 至多为 \(C\delta^2\kappa B e^{-64H_0}=o({\cal B}_*)\)。由 (C5) 的逐历史恒等式及误差，限制在 \(N_+\ge n_*\) 后，(1) 的 \(\mathcal M,K_\tau\) 都保留至少 \((c_1-o(1)){\cal B}_*\)。整个格的历史选择放在平方或双积分外面，没有按正读数逐点重新挑选。结论也可用于不加快涨限制的原功，届时只推出很多格有正时间积分。

条件平均版选择看的是已取平均后的信号，实际版才给出同一条涡量轨道。细格中正积分针对 (C1) 的带符号信号，未断言每个细格的未冻结原功也都为正。两版都只用同一 NS 父解的 \(V\)。

## 2. 回落时段互不重叠，且角向费用只能在更小半径补足

在这样的历史内按时间顺序取 \(n_*\) 个正积分细格，各选一个 \(d(t_i)>0\) 的时刻 \(t_i\)，可避开格端点。在该细格内或右端有 \(v_i>t_i\)，使 \(V(v_i)>D V(t_i)\)。因每次读取都满足同一出生的四次量比门，
\[
 |\log(V(t_{i+1})/V(t_i))|\le 2\epsilon_T L,\qquad
 \mathcal N(v_i)-\mathcal N(t_{i+1})>
            (\log D-2\epsilon_T L)/4=1,\qquad i<n_* .             \tag{2}
\]
这些下降段 \([v_i,t_{i+1}]\) 内部两两不交。没有假设单调下降，也没有用晚时刻第一次入格去代替 \(v_i\)。令 \(E\) 为下降段的并。由[主稿 (1)](proof.md) 的积分形式，
\[
   \mathfrak R(E)+\tfrac34\mathcal G(E)+\mathfrak A(E)
                              \ge n_*-1+\mathfrak I(E).
\]
由于 \(\int\Pi\,d\mu=1\)，任意 \(\lambda>0\) 下
\[
       \mathfrak A(E,\ r\ge\lambda R)\le h/\lambda^2 .
\]
取 \(\lambda=\sqrt{8h/n_*}=\kappa^{1/2+o(1)}\)，得到更局部的
\[
 \boxed{\quad
 \mathfrak R(E)+\tfrac34\mathcal G(E)+\mathfrak A(E,\ r<\lambda R)
              \ \ge\ 7n_*/8-1+\mathfrak I(E).
 \quad}                                                          \tag{3}
\]
所以若抵消和梯度两项在这些时段合计不足 \(n_*/4\)，更靠近轴的角向费用至少要达到 \(5n_*/8-1\)。外部半径上的角向费用无法靠反复计时弥补。对向上的时段 \([t_i,v_i]\)，由
\(U_- -1/r^2\le \|u\|_\infty^2/4\)，可另得
\(\int_J\|u\|_\infty^2dt\ge n_*\log D\)。这是对上升的检验，不能再抵扣下降费用。

若需合并不同 \(R,J\)，一条合法的全前缀检验是对实际出现的任意有限组不同格选 \(a_{R,J}\ge0\)，要求
\(\sum a_{R,J}\mathbf1_J\le1\) 几乎处处。每格只取一条符合条件的历史。于是对
\(E_0=\bigcup E_{R,J}\)，
\(\Omega_0=\bigcup(E_{R,J}\times\{r<\lambda R\})\) 有
\[
 (7n_*/8-1)\sum a_{R,J}
     \le\mathfrak R(E_0)+\tfrac34\mathcal G(E_0)+\mathfrak A(\Omega_0).
\]
也可用实际选出的 \(E_{R,J}\) 而非 \(J\) 作重叠约束。这里 \(\Omega_0\) 取并集，只读一次。尚无足够大的不重叠组数下界。如果把历史的个数当作 \(\sum a_{R,J}\)，同一段下降可能被重复要求很多次。

## 3. 和原同格账本作一次明确比较

记 \(x=C_1\delta e^\Lambda\sqrt D\)，其中 \(C_1\) 为[接收后稿 (6)](arrival.md) 的常数。由 \(G_z^W\le\mathcal G\) 和 Young 不等式，任意 \(\theta>0\) 下
\[
 |P_{\rm calm}(D)|\le
    (\theta+\tfrac34\mu)\mathcal G+\mu\mathfrak R+o(B),
                \qquad \mu=x^2/(4\theta).
\]
在这一步取 \(\theta=\sqrt3\,x/4\)（\(x=0\) 时直接取零界），则梯度和反向功的系数为
\[
                      b_G=\tfrac{\sqrt3}2 x,\qquad b_R=x/\sqrt3 .
\]
沿用[上稿 (B9)–(B10)](../receiver-turnover-20261226/balance.md) 的原同格未使用额，\(\mathfrak R=\mathfrak R_{\rm free}+\mathfrak R_{\rm rest}\)，不改其原时间格、平移、区间或覆盖。代入同一 (B9) 得
\[
\begin{split}
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ge{}&\tfrac7{64}S+\mathcal L_0+|P_{\rm calm}(D)|
       +(\tfrac13-b_G)\mathcal G\\
      &+(1-b_R)\mathfrak R_{\rm free}
                 -b_R\mathfrak R_{\rm rest}-o(B).
\end{split}                                                       \tag{4}
\]
若 \(x<2/(3\sqrt3)\)，两项剩余系数为正。要在报告列上一致留余量，须与该阈值有统一距离。即便如此，\(\mathfrak R_{\rm rest}\) 的负项仍在。若另有
\(\mathfrak R_{\rm rest}\le a_G\mathcal G+a_R\mathfrak R_{\rm free}+o(B)\)，则可直接检验 \(b_G+b_R a_G<1/3,\ b_R(1+a_R)<1\) 的统一版本。目前未获这样的控制，也未核实 \(x\) 小。特别地，选择 §1 的 \(D\) 能强迫 (2)，也会增加这里的费用。

(4) 是在原数值预算内的比较，未将 \(P_{\rm calm}\) 与左边正项逐项配平。不能据此把原轴向梯度再拿一次，或将 §2 要求的负功叠加到本式右边。无论取哪一支，都还需要原消费者的严格斜率检验。
