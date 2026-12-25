# 真实回访中的指数差可以在入口时共同读取

采用[主稿 (1)–(2)](proof.md) 和[分离稿 §4](cycles.md) 的记号。以下估计独立于 (3) 的次数界，不需要由回访次数推出任何新的能量来源。对同一对确定的起点，在不同接收时刻共用两条轨道的前缀。它们的边缘仍是原来的传播。

## 1. 时间平移误差

令 \(0<h\le1\)。对每个 \(t,R,j\) 预先指定
\[
        \max(a,t-hR^2)\le u_*=u_*(t,R,j)\le t .
\]
\(u_*\) 可以依赖原解、报告和格，独立于出生时刻 \(v\)、两起点与随机路径。接收点的有关选择已合入 \(g\)。在合计之前，先不加 \(\mathcal P_i\)。记 \(Z_i(u)={\cal I}(u)e^{x_i(u)}\)，在 \(u<v\) 补零。以下 \(i=p,f\) 任取。对满足
\[
             J_*=\sum_{R,j}\int R^2\|g^*_{t,R,j}\|_2^2dt<\infty
\]
的非负确定终端包络 \(g^*\)，有
\[
 \boxed{\quad
 \left\|\,|Z_i(t)-Z_i(u_*)|\,g^*_{t,R,j}(Y_i(t))\right\|_{\rm pair}^2
       \le C\mathcal L^3 h\,\kappa^{-1}e^{C H_0}J_* .\quad}          \tag{F1}
\]
这里允许 \(t\) 和 \(u_*\) 中只有一处满足 (2)。核的真实终点保留在 \(t\)，没有同时固定到 \(u_*\)。

## 2. 固定两起点和轨道的比较

记 \(d=1/\mathcal L,\ c_d=1/(4(1-d))\)，取充分晚的报告使 \(2d<1/2\)。设 \(P_*=e^{c_{2d}K'}\)。若 \({\cal I}(u)=1\)，则 (1) 与配方给
\[
          0\le Z_i(u)\le P_* e^{-2d Q_i(u)} .
\]
而且 \(P_*^2 e^{\epsilon_T L}\le\kappa^{-1}e^{C H_0}\)。在同一实现上，(2) 的通过时段为至多一个区间，因为 \(E_p,E_f\) 同时非降。等号的归属不变。若该区间为空，\(Z_i\) 恒为零。

先看 \(v\le u_*\)。令 \(d|\mathrm{Var}\,Z_i|\) 表示总变差测度，包括端点跳跃，若遇到单点取值可把两侧跳跃均计入。定义正测度
\[
               d\zeta_i=P_*^{-1}e^{d Q_i(u)}d|\mathrm{Var}\,Z_i|(u)
                        \quad (v\le u\le T).
\]
两处边界总贡献至多二。激活区间内部 \(|dx_i|\le\frac12 dE_i+\frac32 dQ_i\) 在 \(u_i\ge0\) 时成立。若 \(u_i<0\)，还须加入 \((u_i)_-/R_i\) 的时间积分。统一使用
\[
       |dx_i|\le \tfrac12 dE_i+\tfrac32 dQ_i+\frac{(u_i)_-}{R_i}\,du .
\]
负向项不能由 \(E_i\) 控制。为此写出非负累计量
\[
   D_i^*=c_{2d}E_i-x_i-2dQ_i,\qquad
   dD_i^*=\left[
       c_{2d}\big((u_i)_+-2(1-2d)/R_i\big)^2+
                    (u_i)_-/R_i\right]du .
\]
故在激活区间内，\(P_*^{-1}e^{dQ_i+x_i}\le e^{-d Q_i-D_i^*}\)。用 \(\int_{{\cal I}=1}dE_i\le K'\)、\(\int e^{-d Q_i}dQ_i\le1/d\) 和 \(\int e^{-D_i^*}dD_i^*\le1\) 得
\[
                             \zeta_i([v,T])\le C\mathcal L .        \tag{F2}
\]
也可直接用 \(dx_i=c_{2d}dE_i-2d\,dQ_i-dD_i^*\) 得到同一个界。

设 \(D_{t,j}=P_*^{-1} e^{d Q_i(u_*)}|Z_i(t)-Z_i(u_*)|\)。由单调时钟和 (F2)，
\[
 0\le D_{t,j}\le 2,\qquad
 D_{t,j}\le\zeta_i([u_*,t]),\qquad
 \sum_j\int_{\substack{\rm 活跃格\\v\le u_*}}D_{t,j}^2dt
                      \le C\mathcal L h R^2 .                     \tag{F3}
\]
最后一步先在每一条轨道上交换积分。每个变差点 \(w\) 只会被 \(t\in[w,w+hR^2]\) 读取，且每时刻至多三格。这里的活跃格指原配对覆盖中有接收的格，不要求 (2) 在 \(t\) 成立。

## 3. 在返回一侧只用一次梯度

对固定起点对，沿 \(t,j\) 和布朗概率作一次 Cauchy–Schwarz。由 (F3)，在 \(v\le u_*\) 上，单档返回包络平方至多为
\[
 \frac{C\mathcal L h R^2 P_*^2 e^{\epsilon_T L}}{r'^2}
      \mathbf1_{\text{出生半径档}}\sum_j\int_{v\le u_*}
   \mathbb E_{v,X_i}\!\left[e^{-2dQ_i(v,u_*)}g^*_{t,R,j}(Y_i(t))^2\right]dt.
                                                                    \tag{F4}
\]
这里 \(Q_i(v,u_*)\) 按区间写时钟。右边已经只依单端。原 \(c_{R,j}\) 和水平门按上界去掉，保留档和时间覆盖条件。固定 \(t,R,j\) 后，\(u_*\) 已定。以 \(dv\,d\mu/r'^2\) 积分其中的期望，沿[上稿 (C3)](../critical-cap-crossing-20261225/occupation.md) 的三维保体积逆流换元，先把终点固定在 \(t\)。对同一条前史
\[
    \int_a^{u_*} e^{-2dQ_i(v,u_*)}\frac{dv}{R_i(v)^2}\le (2d)^{-1}.
\]
故结果至多 \((2d)^{-1}\|g^*_{t,R,j}\|_2^2\)。没有要求 \(t\) 到 \(u_*\) 之间的轨道一直留在接收环。

对 \(u_*<v\le t\)，\(Z_i(u_*)=0\)，且 \(t-v\le hR^2\)。直接用 \(Z_i(t)\le P_*e^{-dQ_i(v,t)}\) 和这个时间长度。此时用到 \(t\) 的完整时钟作同样的逆流积分，不能对出生前的区间使用 \(Q_i(v,u_*)\)。

最后按[上稿 (B2)](../critical-cap-crossing-20261225/bounds.md) 用单端换元，固定出生半径至多 \(C\mathcal L\) 个档。乘上 (F3) 的 \(\mathcal L\) 和时钟积分的 \(1/d\)，即得 (F1)。

## 4. 在原有符号功中使用

在[主稿 §3](proof.md) 的终点接近事件上，先按[上稿 (B4)](../critical-cap-crossing-20261225/bounds.md) 放回 \(\mathcal P\) 失败路径，误差至多 \(C B/\mathcal L\)。令 \(A^0=s Z_p(t)g(Y_p(t)),\ C^0=s Z_f(t)g(Y_f(t))\)。把 \(C^0\) 中的 \(g(Y_f(t))\) 替换成 \(g(Y_p(t))\)，误差包络至多
\[
              Z_f(t)\,\Omega_{\kappa^{2\alpha}}g(Y_f(t)).
\]
用[上稿 (B3)–(B5)](../critical-cap-crossing-20261225/bounds.md)，其中允许的 \(K'\) 只多出 \(e^{C H_0}\) 的次幂因子，合计至多 \(\kappa^{2\alpha-o(1)}B\)。此处必须用 \(E_f(t)\le K'\)，未将该界用于任意超限端。

现在两份输入有相同的 \(s g(Y_p(t))\)，且均乘非负数。故整对的代数差与通过端的相消剩余，分别为
\[
 s[Z_p(t)-Z_f(t)]\,g(Y_p(t)),\qquad
 s[Z_p(t)-Z_f(t)]_+\,g(Y_p(t)).
\]
[上稿 (3)](../critical-cap-crossing-20261225/proof.md) 的相消剩余对两实变量各是一阶 Lipschitz，以上两次替换的误差也控制该剩余。

用 (F1) 将时间权换到 \(u_*\)。\(p\) 端输入取 \(|g|\)，\(f\) 端用终点接近事件上的包络 \(G_{1/8}^*(Y_f(t))\)，见[上稿 (B5)](../critical-cap-crossing-20261225/bounds.md)。故两者共用 \(J_*\le C\mathcal L^2\kappa B\)。由 (F1) 和 \(\mathcal N\le\sqrt B\|\cdot\|_{\rm pair}\)，[主稿 (5)](proof.md) 中两项误差分别至多
\[
          \left(C/\mathcal L+\kappa^{2\alpha-o(1)}
                        + C\mathcal L^{5/2}\sqrt h\,e^{C H_0}\right)B .
                                                                    \tag{F5}
\]
[原入口 (W2)](../entry-and-recent-swirl-20261225/windows.md) 对同一 \(R,j\) 可取 \(h=5\rho\kappa\)。新格也可取 \(h=\exp(-\sqrt{LH_0})\)，在 \([a,T]\) 分格，以格左端作 \(u_*\)。两者均有 \(\sqrt h\,e^{C H_0}\mathcal L^{5/2}\to0\)。后者满足 \(h/\kappa\to\infty\)。不主张固定正比例的 \(R^2\) 时长也可这样处理。

## 5. 还需要计算的同一份后续读数

取上面新格 \(J\)，左端 \(u_J\)。在固定 \(v,r',\lambda\) 和 \(R\) 后，令 \(X,X'\) 为两端在 \(u_J\) 的三维位置。定义
\[
 H_{J,R,v}(X,X')=
   \sum_j\int_J c_{R,j}(v,r',t)\sqrt{V(v)/V(t)}
   \,\mathbb E_{u_J,X,X'}\!
     \left[\mathbf1_{\{|Y_p(t)-Y_f(t)|\le\kappa^{2\alpha}R\}}
                               g_{t,R,j}(Y_p(t))\right]dt .
\]
这里 \(r'\) 在记号中略去。条件期望使用同一未来噪声。\(c_{R,j}\) 中保留了原出生条件和所有时间门。对 \(v\le u_J\)，在该格上 (5) 第一行替换项的**有符号**返回为
\[
   \frac{s}{r'}\,
     \mathbb E\!\left[\Delta_J
         H_{J,R,v}(X_p(u_J),X_f(u_J))\right],
     \qquad \Delta_J=Z_p(u_J)-Z_f(u_J).
\]
第二行将 \(\Delta_J\) 换成 \((\Delta_J)_+\)。这是固定出生和接收选择后由 Markov 性得到的等式。\(v>u_J\) 的替换项为零。每个 \(R\) 仍只在 \(\lambda_R<\lambda\) 上求和。该表示将 \(u_J\) 以前的权差与之后整组接收的有符号读数分开，二者通过真实的入口位置相关，不能当独立量相乘。

一个供后续比较的上界是
\[
 \int \sup_{X'}|H_{J,R,v}(X,X')|^2d\mu(X)
    \le C |J| e^{\epsilon_T L}
             \sum_j\int_J\|g_{t,R,j}\|_2^2dt .
\]
可将左边的上确界理解为逐点被同一可测包络控制。忘掉接近指标后，以从 \(X\) 出发的真实无势传播作用于 \(|g|\) 作为包络，时间 Cauchy–Schwarz 和无散漂移的二范数收缩给出该式。这一步丢掉了组内相消，故不能由它断言合计为 \(o(B)\)。
