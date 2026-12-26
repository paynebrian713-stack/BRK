# 怎样从第二次接收得到每一档实际通量

接[主稿 §2](proof.md)。先用同一父解的正四次密度分账，再回到原有符号检验。为清楚起见，文中大写 \(F_{R,t}\) 指快接收区域，花体 \(\mathcal F_m\) 指净通量。

## 1. 原符号固定以后再分流

用[上稿时间稿 §2–3](../receiver-turnover-20261226/returns.md) 的**未换振幅**版本 \(d\)。因两次有同一出生 \(v\)，积分可限制在
\[
 s,t\in J\cap\mathcal J_R,\qquad t>s+\tau R^2,\qquad
             |\log(V(s)/V(t))|\le2\epsilon_T L .                  \tag{1}
\]
这里以及下文，当前因子为零时整项为零。若 \(d(s)\ne0\)，补入 (1) 不改变原后续积分。记 \(l(s)\) 为该积分为正的指标。对第二次输入用确定的空间份额 \(0\le P_s(t,X)\le p(t,X)\)，将 \(m_{t,R,j}\) 改为
\(a_{t,R,j}\sqrt{V(t)}\,P_s/(r^4 V(t))\)，据此计算信号 \(e_{P_s}(s,t)\)。在条件平均版，先改密度再取条件平均。定义
\[
 {\cal T}(P_s)=2\left\langle\iint_{\rm (1)}
       d(s)\,l(s)\, e_{P_s}(s,t)\,ds\,dt\right\rangle_* .
\]
于是 \({\cal T}(p)=K_\tau(d)\)，分流时 \({\cal T}\) 线性。各项可为负。若先分别取正部就不能得到这条等式。尤其不把原 \(g\) 替换成绝对核再选 \(l\)。

令 \({\cal Q}(e)=\langle\iint_{\rm (1)}|e(s,t)|^2dsdt\rangle_*\)。用[上游 (C4)](../signed-reuse-20261225/coherence.md) 的单端逆流换元，并记 \(d\nu_{R,J}(s)=\mathbf1_{J\cap\mathcal J_R}ds/(hR^2)\)，有
\[
 \begin{split}
 |{\cal T}(P_s)|&\le2\sqrt{C\delta^2h\kappa B}\sqrt{{\cal Q}(e_{P_s})},\\
 {\cal Q}(e_{P_s})&\le C\delta^2 h
    \sum_{R,J}\int d\nu_{R,J}(s)\int_{\rm (1)}
       \int_{F_{R,t}}\frac{P_s(t)}{r^4V(t)}d\mu\,\frac{dt}{R^2}.
 \end{split}                                                     \tag{2}
\]
第一式用 \({\cal Q}(d(s))\le C\delta^2h\kappa B\)。第二式先按 Jensen 降到实际噪声，去掉另一端限制，固定 \(s,t,R,J\) 后的输入不随 \(v\) 改变。原 (C4) 中 \(v\le u\) 的逆流时钟积分至多二。只剩下空间核输入的平方积分，绝对核行列给 \(C\delta^2\)。由 \(V\Pi=f^4\le C/R^4\) 在快接收上成立，且 \(P_s\le p\)，密度平方至多 \(C R^{-4}P_s/(r^4V)\)。代入 \(ds=hR^2d\nu_{R,J}\) 得式。此步无需假设换过的输入也能独立达到正部下界。

按[正传播 (B2)](../receiver-turnover-20261226/balance.md) 将 \(p(t)\) 拆成 \(\rho_s\le AR,\ O_{s,t}\le C_0\) 的近处份额和主稿三项。对近处部分先去除吸收权，正向从半径 \(\le AR\) 出发。按[原向外停止估计 (F2)](../receiver-turnover-20261226/circulation.md)，向外累计首次达到 \(C_0+1\) 前，在 \(F_{R,t}\) 的期望时长至多 \(C\kappa R^2(1+C_0)\)。初始质量至多 \(A^4R^4 V(s)\)。故 (2) 中每个固定 \(s\) 的内积分至多
\[
 C\kappa(1+C_0)A^4 e^{2\epsilon_T L}
    =C\kappa q e^{2\epsilon_T L}\le C e^{-126H_0}.
\]
又 \(\sum_{R,J}\int d\nu_{R,J}\le C\kappa B/h\)，所以
\({\cal Q}\le C\delta^2\kappa B e^{-126H_0}\)，
\(|{\cal T}|\le C\delta^2 h\kappa B e^{-47H_0}=o({\cal B}_*)\)。
余下三项使用同一 \(l(s)\)，即得主稿的三分结论。这里没有使用有符号速度按路径截断后的四次展开。

## 2. 先把实际接收压到首次到达

令 \(P_s^{\rm far}\) 表示 \(\rho_s>AR,\ O_{s,t}\le C_0\) 的正份额，暂不限制 \(N_s(t)\)。记
\[
 M_{R,J}(s)=\int_s^{b_J}\!\int_{F_{R,t}}
               U_-\,\frac{P_s^{\rm far}(t)}{r^4 N_s(t)}d\mu\,dt,\qquad
 \mathcal M_F=\sum_{R,J}\int M_{R,J}(s)d\nu_{R,J}(s).
\]
在第三项有 \(1/V(t)\le D/N_s(t)\)，接收区域有 \(U_-\ge b_0/(2\kappa R^2)\)。由 (2)，第三项 \({\cal Q}\le C\delta^2 h\kappa D\mathcal M_F\)。若其 \({\cal T}\ge c_2{\cal B}_*\)，则
\[
 \mathcal M_F\ge c\,\frac{B}{D\mathcal L^8 e^{4\Lambda}} .         \tag{3}
\]
常数可依固定 \(\delta\)。以下上界扩大时间和接收区域时只扩大非负量。

从 \(X_s\) 用旋流正向路径出发，\(\sigma=\inf\{w\ge s:\rho_w\le3R\}\)。令 \(L_{s,w}\) 为存活且乘上吸收权的路径因子，按 (B2) 的单调极限定义。以
\[
 H_{R,J}(s)=
 \int_{\rho_s>AR}p(s,X_s)\,
 \mathbb E_{s,X_s}\!\left[
    \mathbf1_{\sigma\le b_J}\frac{L_{s,\sigma}}{N_s(\sigma)}
                     \right] d\mu(X_s)
\]
记录首次到达，未命中时被积量取零。充分晚时 \(A>32\)。任一快接收都在 \(\sigma\) 之后，之前 \(\chi_R=0\)。到达后 \(L_{s,t}/N_s(t)\) 不增，且环上 \(r\ge R\)。在 \(\sigma\) 用强 Markov 性及 (F2) 的向内累计估计，直到 \(O\) 首次达到 \(C_0+1\)，得
\[
 M_{R,J}(s)\le C(1+C_0)R^{-4} H_{R,J}(s).                         \tag{4}
\]
这里用的是 \(\int\chi_R (u^r)_-dt/R\)，无须以速度上界乘停留时长。对同一起点、同一 \(s,R,J\)，不论后续读数有多少，(4) 右边只记一次首次到达。

## 3. 在抵达以前逐环测试

记 \(P_s^\circ(w)\) 为从 \(\rho_s>AR\) 出发、带吸收且到 \(w\) 尚未达到 \(3R\) 的正密度。于是 \(0\le P_s^\circ(w)\le p(w)\)。这里允许所有尚在途的这批路径，未要求每一条最终接收。对 \(8\le m=2^n\le A/4\)，置 \(Y=mR\)，
\[
 \begin{gathered}
 \psi_Y(r)=\int_r^\infty\chi_Y(x)x^{-5}dx,\qquad
 c_\chi=\int_0^\infty\chi(x)x^{-5}dx>0,\\
 \psi_Y(3R)=c_\chi Y^{-4},\quad
 \psi_Y(\rho_s)=0\quad(\rho_s>AR),\qquad
 \psi_Y''+3\psi_Y'/r=2\chi_Y/r^6-\chi_Y'/r^5 .
 \end{gathered}
\]
在 \(\sigma\wedge b_J\) 停止，对 \(\psi_Y(\rho_w)L_{s,w}/N_s(w)\) 用 Itô 公式。设 \(k_0=12|\nabla\Gamma|^2/\Gamma^2\) 在 \(\Gamma\ne0\) 上定义，零点取零。记 \(\int_s^{b_J}\!\int\) 的测度为 \(d\mu\,dw\)。保留吸收损失，舍去非负未到达末值及由 \(N_s\) 上升产生的损失，得到
\[
\begin{split}
 F_{m,R,J}(s)&=\int_s^{b_J}\!\int
       \chi_Y (U_--U_+)\,\frac{P_s^\circ}{r^4 N_s},\\
 D_{m,R,J}(s)&=\int_s^{b_J}\!\int
       \psi_Y k_0\,\frac{P_s^\circ}{N_s},\\
 F_{m,R,J}(s)&\ge c_\chi Y^{-4}H_{R,J}(s)+D_{m,R,J}(s)-C h/m^2 .
\end{split}                                                       \tag{5}
\]
漂移项来自 \(u^r\psi_Y'=-\chi_Y U/r^4\)。二阶项的绝对值以 \(C Y^{-6}\) 乘支撑环上 \(p/N_s\) 积分控制，每时至多 \(C/Y^2\)。

**通过极限。** 先将初始区域限制在有界圆筒内，取 (B1) 的 \(k_\varepsilon\)，在更大离轴圆筒出界时也停止并丢掉非负末值。固定有界初始区域及 \(\varepsilon\)，穷竭圆筒时各项沿存活路径非负单调取极限，漂移与二阶项先按正负分开。再令 \(\varepsilon\downarrow0\)。路径吸收权递减，命中项及漂移、扩散项可用初始有限质量与固定前缀的有界系数控制。吸收项由 Fatou 从下方保留，零点只取下界零。最后扩大初始区域。极限在途测度由 (B2) 支配，各项在支撑环上的积分有限，因而可分别取极限再相减。对 (4) 也可先限有限初始质量。第一次到达后使用 (F2) 时已去掉后续吸收，零点处没有除以吸收权的步骤。

定义
\[
 \mathcal F_m=\sum_{R,J}\int F_{m,R,J}(s)d\nu_{R,J}(s),\qquad
 \mathcal D_m=\sum_{R,J}\int D_{m,R,J}(s)d\nu_{R,J}(s).             \tag{6}
\]
每个 \(R,J\) 中 \(\nu_{R,J}(J)\le1\)，总质量至多 \(C\kappa B/h\)。由 (4)–(5)，
\[
 \boxed{\quad \mathcal F_m\ge
     \frac{c m^{-4}}{1+C_0}\mathcal M_F+\mathcal D_m-C\kappa B/m^2 .\quad}     \tag{7}
\]
无需只留稠密时间格。因 \(m^2\le A^2\le\kappa^{-1/2}e^{-64H_0}\) 及
\(D\mathcal L^8 e^{4\Lambda}\le e^{20H_0}\)，(3) 下末项与第一项的比一致趋零。这给出[主稿 (4)](proof.md)，还可在下界中保留 \(\mathcal D_m\)。

## 4. 哪些量可对照原账本

固定 \(m\) 时，\(Y=mR\) 二进，扩环支撑重叠至多固定次。把 (6) 的在途权写成
\[
 \Theta_m(w,X)=\sum_{R,J:w\in J}\chi_{mR}(r)
  \int_{s<w}\frac{P_s^\circ(w,X)}{p(w,X)}
                   \frac{V(w)}{N_s(w)}\,d\nu_{R,J}(s),\qquad
                 0\le\Theta_m\le C_\chi ,
\]
约定 \(0/0=0\)。于是
\[
 \mathcal F_m=\iint\Theta_m(U_--U_+)\Pi
  \le C_\chi\mathfrak I,\qquad
 C_\chi(\mathfrak I-\mathfrak R)\ge
        \mathcal F_m-\iint(C_\chi-\Theta_m)U_+\Pi .
\]
第二式明列了没有配上的反向功。若用整环正净功替代在途净功，这一项就会被漏掉。吸收项同样可比。令 \(w_Y=r^4\psi_Y\)。有
\[
 \frac{\psi_Y k_0 p}{V}
   =3 w_Y|\nabla W+2W e_r/r|^2
   \le 6w_Y|\nabla W|^2+C\Pi/Y^2 .
\]
由 \(\sum_R w_{mR}\le C_\chi/4\) 和 (7) 的同一时间计数，
\(0\le\mathcal D_m\le C\mathcal G+C\kappa B/m^2\)。
没有证据表明它必然占固定比例。

不同 \(m\) 可用总和至多一的非负系数作平均。若不作平均，同一物理环可对应多个较小的目标 \(R\)。即使只看固定 \(R\) 的不同外环，\(\sum_{n\ge3}2^{-4n}=1/3840\)，没有随档数增长的下界。幂次源于 \(p=r^4 f^4\)。一单位存活环量四次质量在半径加倍处只对应十六分之一的局部旋流四次质量。这说明本次穿越计数的限度，尚不能断定真实 NS 允许以这样的低代价反复实现穿越。
