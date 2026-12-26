# 合并时间格和实际两次读取的有符号检验

接[主稿](proof.md)。符号沿[上稿时间和 (C1)–(C6)](../signed-reuse-20261225/coherence.md)。\(M=e^{8H_0},h=e^{-32H_0},\tau=e^{-48H_0},\eta=e^{-8H_0}\)，\(J\) 长至多 \(hR^2\)，左端 \(u\)。原接收格仍记为 \(j\)，不要用新格替换原时间权。

## 1. 可以在全前缀舍去哪些格

令 \(\mathcal J_R\) 为该档全部原保留接收的时间集合，不依赖本轮事后的符号与路径筛选。由[上游 (B2)](../critical-swirl-transport-20261225/aggregate.md)
\[
                       \sum_R|\mathcal J_R|/R^2\le C\kappa B .
\]
按 \(|\mathcal J_R\cap J|\ge\tau R^2\) 留格，格数至多 \(C\kappa B/\tau\)。对主稿的确定出生半径档，固定 \(v,r'\) 至多 \(C\mathcal L\) 个 \(R\)，每个 \(R\) 与 \([v,v+3\mathcal L^3 R^2]\) 相交的格至多 \(C\mathcal L^3/h\) 个。每档内出现 \(v>u\) 但 \(v\le t\) 的格至多一个。在涡量端的支撑上，\(dt/R_i(t)^2\le4dt/R^2\)。故被删格及跨出生的读数，前向时钟总长至多
\[
                       C(\mathcal L^4\tau/h+\mathcal L h).
\]
应用[上稿两向积分 (R4)–(R6)](../signed-reuse-20261225/reuse.md)，前向用该长度乘权的上界 \(e^\Lambda\)，反向仍用 \(Ce^\Lambda\)，得到绝对功至多
\[
             C\delta e^\Lambda
          (\mathcal L^4\tau/h+\mathcal L h)^{1/2}B=o(B).           \tag{J1}
\]
这一步只用于直接的原功估计。下面检验两个实际时刻时，直接在所有格上操作，不需要另删稀疏格。

## 2. 用第一次实际接收作为旋流切片

若[上稿 (C1) 表](../signed-reuse-20261225/coherence.md) 的选定行有 \(P\ge cB\)，由该稿 (C6)，可选一个排序和一个端 \(i\)，其符号为 \(\sigma_i\)。写 \(a_i(t)\) 为该行实际噪声下的信号，\(\bar a_i(t)\) 为给定入口前史的条件平均。每项均在涡量端 \(Y_i(t)\) 使用同一 \(\sigma_i\lambda_i(u)\) 和当时的 \(g_{t,R,j}\)，其中 \(0\le\lambda_i(u)\le z_i(u)=\mathbf1_{v\le u}{\cal I}(u)e^{x_i(v,u)-K'/4}\)。保留该稿的全部时间及活动指标。记
\[
 \begin{gathered}
 \langle F\rangle_*=
   \int\sum_{\rm 对}\frac{1}{r'^2 H}\sum_{R,J}\mathbb E[F]\,d\vartheta,\qquad
 {\cal B}_*=\frac{\kappa h B}{\mathcal L^4e^{2\Lambda}},\\
 K_\tau(d,e)=2\left\langle
        \int_J d(t)\left(\int_{t'\in J,\ t'>t+\tau R^2} e(t,t')dt'\right)_+dt
                         \right\rangle_* .
 \end{gathered}
\]
对 \(d=a_i,\bar a_i\) 分别取 \(e(t,t')=d(t')\)，都有 \(K_\tau(d,e)\ge c_1{\cal B}_*\)。此时每一对能同时读到的时刻自动满足
\[
             |\log(V(t)/V(t'))|\le2\epsilon_T L                   \tag{J2}
\]
因为有同一出生 \(v\)。在内积分加上 (J2) 无损。若当前外因子为零无需讨论，否则当时有至少一项原权非零，而四次量比指标不依噪声。

在第一次读数的 \(g_{t,R,j}\) 上仅加[空间稿 (S7)](space.md) 的方格限制 \(d_Q>d_*\)。第二次读数也加同样限制，并改用
\[
                g^{t,>}_{t',R,k}
         =k\left(a_{t',R,k}\, f_{>q}(t;t')^4/\sqrt{V(t')}\right).  \tag{J3}
\]
这里 \(k\) 作算子时指原有符号差核，作下标时指第二次的原格。切片现在就是第一时刻 \(t\)。[环量稿 (F3)](circulation.md) 只检验 \([t,t']\) 上的接收旋流路径，和用于 \(a_i\) 的涡量路径不同。所得信号记为 \(d^\sharp(t),e^\sharp(t,t')\)，条件平均版本先替换再取条件平均。始终保留 (J2)。有
\[
              K_\tau(d^\sharp,e^\sharp)\ge (c_1-o(1)){\cal B}_* . \tag{J4}
\]

## 3. 先验证有符号下界，再取同号上界

对二时刻输入定义
\[
 {\cal Q}(e)=\left\langle
     \iint_{\substack{t,t'\in J\cap\mathcal J_R\\t'>t+\tau R^2,\ {\rm (J2)}}}
                       |e(t,t')|^2dt\,dt'\right\rangle_* .
\]
原信号 \(d(t)\) 和 \(e(t,t')=d(t')\) 各有 \({\cal Q}\le C\delta^2 h\kappa B\)，由[上稿 (C4)](../signed-reuse-20261225/coherence.md) 积分掉另一个时间即可。对替换误差，条件平均由 Jensen 降到实际噪声。每个信号平方先由三格、\(z_i(u)^2\) 和该端的空间输入平方控制，去掉所有另一端限制并保留确定的 (J2)、\(v\le u\)。按上稿 (C4) 同一逆流换元，\(v\) 的积分至多二。因为 (J3) 中的旋流标签在固定 \(t,t',R\) 后是确定的空间函数，此处没有让它随 \(v\) 改变。

* (S5) 在低费用方格上有 \(e^{-16H_0}\) 的范数收益。两次空间删除分别给 \({\cal Q}\le C\delta^2 e^{-32H_0}h\kappa B\)，对第二次先删原 \(g\) 的低费用部分。
* 保留方格上，按[环量稿 (F6)](circulation.md) 用 \(s=t,\ m_0=2\epsilon_T L\)，有 \(\theta\le e^{-126H_0}\)。先对 \(t'\) 积分，再对 \(t\) 用 \(\sum_R|\mathcal J_R|/R^2\le C\kappa B\)，得到
\[
 C\sum_{R,J}\int_{J\cap\mathcal J_R}\!\!\!dt
    \int_{\substack{t'\in J,\ t'>t\\ {\rm (J2)}}}
         \sum_k\|g_{t',R,k}-g^{t,>}_{t',R,k}\|_2^2dt'
   \le C\delta^2\kappa B(\sqrt{h\theta}+\theta)
   \le C\delta^2 e^{-47H_0} h\kappa B .
\]

由正部的 Lipschitz 性及两个时间一起作 Cauchy–Schwarz，
\[
 |K_\tau(d,e)-K_\tau(d^\sharp,e^\sharp)|
     \le C\delta^2 e^{-16H_0}h\kappa B=o({\cal B}_*),
\]
因为 \(\mathcal L^4 e^{2\Lambda}\le e^{6H_0}\)。这证明 (J4)。第二次输入依赖第一次时刻，替换以后的表达式不能再当作单个信号的时间积分平方。

更具体地，对实际噪声版本，按[上稿接收检验 (T1)–(T2)](../signed-reuse-20261225/test.md) 的次序，在 (J4) 右侧所要求的量上用同号读数作上界，得到
\[
 \sum_{R,J}\iint_{\substack{t,t'\in J\\ t'>t+\tau R^2,\ {\rm (J2)}}}
   \left\langle G^\sigma_{R,t},
       P_{t,t'}^{[\eta]}G^{\sigma,t,>}_{R,t'}\right\rangle_\mu dt\,dt'
                      \ge c_2{\cal B}_*.                         \tag{J5}
\]
\(G^\sigma\) 是先限制到慢速端与 \(d_Q>d_*\)，再将各原格 \((\sigma g)_+\) 相加，后一个 \(G\) 用 (J3)。\(P^{[\eta]}\) 沿真实涡量端扩散，只读增量 \(E_i/4+{\cal D}_i\le\eta\) 的路径，不归一化。上界中两次的 \(\lambda_i(u)\) 共用，按上稿 (C4) 去掉另一端后积分值至多二。两次的 \(g\) 均在正部之前完成[轴向反射相减](../exterior-pairing-20261225/phase.md)。所以 (J5) 要求相同方向的优势反复出现，没有要求两次是同一个空间点或同一批旋流。不能把 (J5) 的两个正部用于计算 (J4) 的净功。

## 4. 两种来源都要求短时段内积累向内漂移

在 (J3) 还可对接收旋流路径加上
\[
 \begin{gathered}
 N=q^{1/5},\qquad
 I^-_{t,t'}=\int_t^{t'} (u^r(w,X_w))_-\,dw/R>N/4 ,\\
 \int_t^{t'} (u^r(w,X_w))_-^2dw\ \ge\ \frac{N^2 R^2}{16(t'-t)}
                                     \ \ge\ \frac{N^2}{16h}.
 \end{gathered}                                                    \tag{J6}
\]
两式只限制第二次读取所用的旋流来路，第一式推出第二式。这里 \(X_w\) 在本节指旋流路径，和两次读取之间满足 \(E_i/4+{\cal D}_i\) 增量上限的涡量扩散分开。加上 (J6) 后 (J4)、(J5) 仍成立，允许减小正的常数。

**证明。** 从实际接收点 \(X_{t'}\) 反向运行[环量稿 §1](circulation.md) 的路径。存活至 \(t\) 时，反向的径向漂移为 \(-u^r-1/\rho_w\)，噪声为一维 \(\sqrt2\,dB^{\rm rad}\)，其中一维布朗运动由平面噪声在径向投影得到。到轴后用固定单位方向接续投影即可估计无条件尾概率。写 \(a_0=\rho_t/R,\ Z_0=\sqrt2 B^{\rm rad}_{t'-t}/R\)，由向外速度的全部积分至少为 \(O_{t,t'}\) 得
\[
                  a_0+O_{t,t'}\le 2+ I^-_{t,t'}+Z_0 .
\]
在保留路径 \(a_0^4(1+O_{t,t'})>q\) 上，\(a_0+1+O_{t,t'}>N\)。若 \(I^-_{t,t'}\le N/4\)，则充分晚时 \(Z_0>N/2\)。若还满足 \(a_0\ge 2N\)，则 \(Z_0\ge a_0/2\)。没有假定这个噪声与早期半径或速度积分独立。

把上述例外按 \(a_0<2N\) 和 \(2^jN\le a_0<2^{j+1}N\)（\(j\ge1\)）分组，第一组记 \(j=0\)。每组从任一实际接收点反向出发的概率至多
\[
                     p_j=\exp(-4^jN^2/(16h)).
\]
只用 \(t'-t\le hR^2\) 的单次正态尾界。不能仅用小概率忽略远处的环量。设 \(F_j\) 是该组例外对 **旋流速度** 的贡献。用带事件的 Hölder 和[环量传播的一范数收缩](../critical-swirl-transport-20261225/visits.md)，
\[
 \int_{R\le r<2R}|F_j|^4d\mu
 \le \frac{p_j^3}{R^4}\int_{\rho_t<2^{j+1}NR}|\Gamma(t)|^4d\mu
 \le p_j^3 (2^{j+1}N)^4 V(t).
\]
先取四次根再求和。又由同一上游的 \(|\Gamma(t)|\le C(1+r)\)，有 \(R|F_j|\le C(1+2^{j+1}NR)p_j\)。因此所有例外之和 \(F_*\) 满足
\[
         \int_{R\le r<2R}|F_*|^4d\mu\le C e^{-cN^2/h} V(t),
         \qquad R|F_*|\le C .
\]
用 (J2) 和 (F6) 同一四次展开，这笔附加误差满足 §3 所用的界。因 \(N^2/h\) 比 \(H_0\) 增长得快，(J4) 的损失仍为 \(o({\cal B}_*)\)。若 \(O_{t,t'}\le C_0\) 固定，把 \(a_0\ge(q/(1+C_0))^{1/4}\) 直接代入同一噪声估计，可在这一子集把 \(N\) 改为 \((q/(1+C_0))^{1/4}\)。这并不保证此子集有固定份额。

(J6) 还给确定时段的必要条件 \(\int_t^{t'}\|(u^r(w))_-\|_\infty dw\ge NR/4\)。这是沿两次真实接收之间的同一短段得出的，不能用所有回访的次数去乘。其尺度仍低于上游允许的总位移，未得出矛盾。
