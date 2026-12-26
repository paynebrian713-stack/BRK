# 远处旋流要反复做功，必须在哪里恢复四次量

2026-12-26 · NS-01 · [摘要](README.md) · [算子和符号](projection.md) · [距离限制](distance.md)

使用[式 (1)–(6)](projection.md) 的真实解和记号，特别是 \(d\mu=r\,dr\,dz,\ d\xi=dr\,dz,\ F=f^2,\ g=(-u^r-1/r)_+\)。\(P_\theta\) 已含离心项。固定非负光滑径向截断 \(\chi\le1\)，在 \(r\le R_0\) 为一，在 \(r\ge2R_0\) 为零。全前缀都用同一个截断，不随着选出的接收点重启。

## 1. 旋流自身的带权演化

记
\[
 \begin{gathered}
 M=\int\chi r f^4d\mu,\quad
 U_\chi=\int\chi F^2d\xi,\quad
 J_\chi=\int\chi\, r g F^2d\xi,\quad
 N_\chi=\int\chi(1-rw)_+F^2d\xi,\\
 H_\chi=\int\chi r
       \left[\left|\partial_r F+\frac{F}{2r}\right|^2+|\partial_zF|^2\right]d\mu .
 \end{gathered}
\]
由[原旋流方程的四次式 (3)](../full-peak-drop-20261226/proof.md)，
\[
 (\partial_t+v\partial_r+b\partial_z-\Delta_3)F^2
              =-3|\nabla F|^2-4(v/r+r^{-2})F^2 .
\]
乘 \(r\chi\) 用真实无散输运，\(\Delta_3(r\chi)=\chi/r+3\chi'+r\chi''\)，得到
\[
 M'/3+\int \chi r|\nabla F|^2d\mu
  =J_\chi-N_\chi+\tfrac13\int(vr\chi'+3\chi'+r\chi'')F^2d\mu .
\]
配方的交叉项是 \(\int\chi F\partial_rF\,d\mu=-\tfrac12\int(\chi'+\chi/r)F^2d\mu\)。因此
\[
 \boxed{\quad M'/3+\tfrac14U_\chi+H_\chi+N_\chi=J_\chi+e_\chi,\qquad
 e_\chi=\int(\tfrac13vr\chi'+\tfrac12\chi'+\tfrac13r\chi'')F^2d\mu .\quad} \tag{7}
\]
固定截断的误差满足
\[
       \int_a^{T_*}(|e_\chi|+U_{1-\chi})dt<\infty.                \tag{8}
\]
确实在截断导数支撑上，固定柱环量界使 \(f\) 一致有界。于是 \(\int |v| f^4d\mu\) 在该环内由动能和环上 \(f\) 的一致界控制。另有 \(U_{1-\chi}\le R_0^{-1} V(t)\)，用[上次 (12)](../inward-pressure-20261226/renewal.md) 的 \(\int Vdt<\infty\)。轴上的分部积分可先离轴截断再放宽，因光滑轴对称速度有 \(f=O(r)\)，各轴商由正规切片的梯度和高阶正则性控制。

**直接后果。** 固定 \(G_0=\sup_{r\le2R_0,\,a\le t<T_*,\,z}|\Gamma|\)。以 \(U_4=\int F^2d\xi\) 和 \(Y=\int g^4d\xi\) 计，
\[
 J_\chi\le G_0 Y^{1/4}U_\chi^{3/4},\qquad
 \frac{M(T)}{3}+\frac18\int_a^T U_4dt
       \le C_a+54G_0^4\int_a^T Ydt .                            \tag{9}
\]
第一式用 \(rg F^2=g|\Gamma||f|^3\)，第二式来自
\(xy^3\le y^4/8+54x^4\) 和 (7)–(8)。\(C_a\) 可依赖数据、截断及有限早段，独立于 \(T\)。这里不要求事先知道 \(\int Ydt\) 的规模。

## 2. 和三次速度矩相加，保留两个终值

预先固定 \(0<\sigma\le1,\ 0\le\eta<2,\ \beta>0\)，令
\[
 x=rg=( -ru^r-1)_+,\qquad y=|\Gamma|,\qquad
 \Phi(x,y)=\left(\beta x+\frac1{8\sigma}-\frac\beta4\right)y^4
                    -\tfrac12 x^2 y^2-\eta x^3 .
\]
将 (7) 乘 \(\beta\) 与[原压力 (1)、(6)](projection.md) 相加，定义
\[
 \begin{split}
 R_\pm(t)&=\int\chi\,(\pm\Phi(x,y))_+\,\frac{d\xi}{r^4},\qquad
 L=A+\tfrac\beta3 M,\\
 \mathcal D_0&=2B+\tfrac{1-\sigma}2Y+
       \mathcal L_\sigma+\beta(H_\chi+N_\chi)
      +\int(1-\chi)(\tfrac12 g^2F+\eta g^3/r)\,d\xi+R_-,\\
 e&=\beta e_\chi+U_{1-\chi}/(8\sigma).
 \end{split}
\]
则得到完整逐时等式
\[
 \boxed{\qquad L'+(2-\eta)D+\mathcal D_0=P_b+R_++e .\qquad}       \tag{10}
\]
其中 \(\mathcal D_0\ge0,\ e\in L^1(dt)\)。核对内柱的幂次只需
\[
 F^2=y^4/r^4,\quad rgF^2=xy^4/r^4,\quad
 g^2F=x^2y^2/r^4,\quad g^3/r=x^3/r^4 .
\]
分配给旋流的是 \(\sigma Y/2+\eta D\)，余下 \((1-\sigma)Y/2+(2-\eta)D\) 仍在左边。没有把一笔耗散扣两次。

在任一前缀积分，右侧与原增长直接有关的数量是
\[
 (2-\eta)\int_a^T Ddt
   =\int_a^T(P_b+R_+-\mathcal D_0+e)dt+L(a)-L(T).                 \tag{11}
\]
因此早先的 \(M(a)\) 和 \(A(a)\) 只进入一次。分窗时前一窗终值正好抵消后一窗初值。对不相邻的挑选窗必须保留中间历史，不能把每一扇窗当作新起点再领取初值。\(M\) 是真实场的带权四次量，不是已知全程有界的动能。

## 3. 剩余正项的同点必要条件

选 \(z_*>0\) 为 \(z_*+2\eta z_*^2=1/\sigma\) 的正根，再取
\[
 \beta=z_*+3\eta z_*^2,\qquad
 \gamma_*^2=\frac{1}{4z_*}
            =\frac{\sigma}{8}\left(1+\sqrt{1+8\eta/\sigma}\right).
\]
若 \(y>0\)，写 \(z_0=x/y^2\)。此处 \(z_0\) 是一个无量纲比值，与空间轴向坐标不同。代入得
\[
 \Phi=y^4\left[
    y^2(\beta z_0-z_0^2/2-\eta z_0^3)
         -(\beta/4-1/(8\sigma))\right].
\]
括号中的三次函数在 \(z_0=z_*\) 取最大值 \(K_*=z_*^2/2+2\eta z_*^3\)。又
\(\beta/4-1/(8\sigma)=K_*/(4z_*)\)。所以
\[
       \Phi\le K_* y^4(y^2-\gamma_*^2).
 \tag{12}
\]
在 \(y=0\) 时也成立。因而只有同一点同时满足
\[
 \boxed{\quad y>\gamma_*,
   \qquad \frac14-\frac1{8\sigma\beta}<x<2\beta y^2,
   \qquad \Phi(x,y)>0\quad}                                     \tag{13}
\]
才能进入 \(R_+\)。第二条件分别由正的 \(y^4\) 系数、以及正项需超过 \(x^2y^2/2\) 得出。最后一项是精确条件，可继续限制 \(x\)。单有环量大不能提供这项收入。无论旋流压力实际在哪个远处接收，此处检验的是整个前缀上恢复带权旋流四次量所需的同点条件。没有断言每个物理接收点都属于 (13)。

**一组便于核对的数字。** 取 \(\sigma=1,\eta=1\)，有 \(z_*=1/2,\ \beta=5/4,\ K_*=3/8,\ \gamma_*^2=1/2\)。此时
\[
 \Phi=(5x/4-3/16)y^4-x^2y^2/2-x^3,\qquad
 |\Gamma|>1/\sqrt2,\quad 3/20<x<5|\Gamma|^2/2 .
\]
仍留下一份 \(D\)，全部 \(Y/2\) 已分配。若要同时给子午压力保留 \(Y/4\)，可取 \(\sigma=1/2\) 并重算相应的阈值。不能将两种选择中各自较好的系数直接拼用。这些数字来自当前分配，在给定 \(\sigma,\eta\) 下，上述选择使这一个多项式的统一环量门槛最大。事实上固定 \(z_0=z_*\)、\(y^2=1/(4z_*)\) 时 \(x=1/4\)，原 \(\Phi\) 对任意 \(\beta\) 都等于零，沿 \(x=1/4\) 增大 \(y\) 则变正。这不证明 NS 的临界常数。

## 4. 对原 \(1/8\) 目标的含义

取[上一次增长稿 (14)](../inward-pressure-20261226/growth.md) 的
\[
 \mathcal N(T)=\tfrac14\log(V(T)/V(a)),\qquad
 S=\log((T_*-a)/(T_*-T)),\quad
 C_*=128C_S^3/243,\quad \mathcal N'\le C_* D .
\]
\(C_S\) 为 \(d\mu\) 归一化的三维轴对称 Sobolev 常数。若存在有限首次奇异，在同一列 \(\mathcal N(T)\ge(1/8-o(1))S\) 上必有
\[
 \boxed{\quad
 \int_a^T(P_b+R_+-\mathcal D_0)dt-L(T)
     \ge \left(\frac{2-\eta}{8C_*}-o(1)\right)S .
 \quad}                                                         \tag{14}
\]
常数初值和可积误差均并入 \(o(S)\)。所以只要左边除以 \(S\) 的全前缀上极限严格小于所示常数，即可延拓。更宽的检验可以去掉左侧的负项，条件随之变强。

特别地，若子午部分 \(\int(P_b-\mathcal D_0)dt-L(T)\) 在这些报告上与右侧相差至少 \(cS\)，则 \(R_+\) 必须贡献至少 \((c-o(1))S\)。由 (12) 与固定柱环量界，这还要求 (13) 内 \(\int\chi f^4d\xi dt\) 至少同阶。反过来，若该区域的四次量是 \(o(S)\)，则只需再核对子午部分。即使证明 \(R_+=0\)，(14) 仍允许子午部分单独承担增长。\(P_b\) 是压力分解后的量，含由 \(v^2-I_v\) 引入的局部项。不能直接由二次动能上的真压力界替代。
