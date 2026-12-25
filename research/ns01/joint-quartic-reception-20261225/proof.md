# 同点压缩的四向积分、原四次接收与剩余梯度

2026-12-25。NS-01 探索性解析候选。[结论和研究范围](README.md)。基准 [b65a17c](https://github.com/paynebrian713-stack/BRK/commit/b65a17c661bc19ac4dc82345db6a9a3e88702ef3)。证明中所有时间积分均用物理时间，所有空间方向均在同一时刻取。对数为自然对数。

## 1. 方程输入和高振幅接收

考虑全空间无外力、黏性一、光滑有限能量的三维轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设 \(T_*\) 是有限首次奇异时刻，固定 \(0<a<T_*\)，取非零旋流分支。令
\[
 f=u^\theta,\quad U=u^r/r,\quad d\mu=r\,dr\,dz,\quad d\nu=dr\,dz/r,\quad
 V(t)=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad d\pi_4=W^2d\mu.
\]
记 \(S(t)=\log((T_*-a)/(T_*-t))\)，在报告终点 \(T\) 简写 \(S=S(T)\)。径向和轴向方向导数记 \(D_r=r\partial_r,\ D_z=r\partial_z,\ D=(D_r,D_z)\)。两者对 \(\nu\) 都反对称。以 \(\mathcal G(T)=\int_a^T\|\nabla W\|_{2,\mu}^2dt\) 记梯度累计。由旋流方程乘 \(f^3\)，真实无散输运消失，得到
\[
 \mathcal N(T)=\tfrac14\log\frac{V(T)}{V(a)},\qquad
 \mathcal N'(t)=\int(-ru^r-1)W^2d\nu-\tfrac34\int|DW|^2d\nu,\qquad
 \int|DW|^2d\nu=\|\nabla W\|_{2,\mu}^2 .
 \tag{1}
\]
这里 \(3f^2|\nabla f|^2/V=3|\nabla W|^2/4\)。参见 [Shahmurov v1，§1、§3](https://arxiv.org/html/2610.24142v1#S3)。首次奇异要求 \(\limsup\mathcal N/S\ge1/8\)。否则有 \(\delta>0\) 使晚前缀 \(V^2\le C e^{(1-8\delta)S}\)，换元后 \(\int_a^{T_*}V^2dt<\infty\)，由[配对涡量估计 (3)](../paired-production-review-20261214/proof.md)及其续解结论矛盾。以下使用同一列 \(T_i\uparrow T_*\) 满足 \(\mathcal N(T_i)\ge (1/8-o(1))S(T_i)\)。这一选列无需上次的位移下界。

沿用 [#414，§1–3](../paired-production-review-20261214/renewal.md)。在每个晚块 \(I_n\) 上，用同一真实漂移从 \(q_n\) 的零入口及源 \(\partial_z((f/r)^2-L_n)_+\) 生成标签 \(g_n^+\)，令 \(U_g=-\partial_z(-\Delta_5)^{-1}g_n^+\)，在 \(q_n\) 以前取零，固定早块取 \(U_g=U\)。所用输入是该稿 (3) 证明中取接收概率以前的速度差界
\[
 \int_a^T\|U-U_g\|_\infty dt=o(S).
 \tag{2}
\]
确实，在 \(q_n\) 前用 \(W_G\le4\epsilon_n h_n^{-3/2}\)，在其后用差场的低帽能量，分别由时间 Hodge 界给 \(C\sqrt{\epsilon_n}\)。因 \(\epsilon_n\to0\)，逐块求和（含部分末块）得 (2)。这个版本允许 \(q_n\) 远早于接收块，标签出生时段可重叠。

令 \(E_0=\int |u(a)|^2d\mu>0\)，固定 \(R>0\)。定义
\[
 b=\min(-ru^r,-r^2U_g),\qquad
 \mathcal H(t)=\{0<r\le R,\ f^2>(1+S(t)) V(t)/E_0\},\qquad
 B=\mathbf1_{\mathcal H} b_+,\quad h=(B-1)_+,\quad d=(1-B)_+.
\]
\(b_\pm=(\pm b)_+\)。\(B\) 只取正向部分，遗漏的反向项会完整放回。逐点有
\[
 -ru^r-1=h-d-b_-+\underbrace{(-ru^r-b)+\mathbf1_{\mathcal H^c} b_+}_{e\ \ge0}.
\]
设 \(\mathcal E(T)=\int_a^T\int eW^2d\nu\,dt\)。第一项用 (2)。第二项在 \(r>R\) 处至多花 \(R^{-1}\int_a^{T_*}\|u\|_\infty dt<\infty\)。在其余低振幅点有
\[
 \int_{\{r\le R\}\setminus\mathcal H} b_+ W^2 d\nu
 \le \frac{1+S(t)}{E_0} \int_{r\le R}|U| f^2d\mu
 \le \frac{(1+S(t))\Gamma_R}{E_0}\|u^r/r\|_{2,\mu}\|f/r\|_{2,\mu},
\]
其中 \(\Gamma_R=\sup_{a\le t<T_*,r\le R,z}|rf|<\infty\)。这两项基础界见[上次附稿 §2](../ns01-maintenance-review-20261225/proof.md)。具体地，加权涡量能量给 \(\int\|\Delta u\|_2^2/(1+\|\nabla u\|_2^2)^2dt<\infty\)，分频与时间 Hölder 得 \(\int\|u\|_\infty dt<\infty\)。再用环量方程的上解 \(\|f(a)\|_\infty(r+\int_a^t\|(u^r)_-\|_\infty dv)\) 同时界 \(\pm rf\)，故无需全空间初始环量界。两轴商范数的平方时间可积，来自真实动能。对任一非负 \(L^1\) 时间函数 \(g\)，按固定早段和任意小的晚尾分割有 \(\int_a^T(1+S(t))g(t)dt=o(S)\)。从而
\[
 \boxed{\quad 0\le\mathcal E(T)=o(S).\quad} \tag{3}
\]
这里在原四次密度上直接限制正功，保留整个耗散与反向功。与 [#418 的隐式振幅阈值](../cross-record-xi/quartic-high-swirl-receiver-20261217/README.md) 可分别检验，不能把两边的负项相加。

## 2. 四条方向上的标量比较

取
\[
 a_1=1/8,\quad a_0=3/8,\qquad \theta=1/8,\qquad
 \lambda=\sqrt{\theta/a_1}=1,\qquad H=h-\theta d .
\]
在每个时刻，令 \(D_i\) 依次为 \(+D_r,-D_r,+D_z,-D_z\)，\(\Phi_i^s\) 为相应的流。它们分别沿 \((re^{\pm s},z)\) 和 \((r,z\pm rs)\) 运动。定义
\[
 y_i(x)=\inf_{L\ge0}\int_0^L e^{-\lambda s} H(\Phi_i^{-s}x)\,ds,\qquad
 \chi_i=\mathbf1_{\{y_i=0\}},\quad k=\sum_i(1-\chi_i),\qquad
 \mathcal C_0(t)=\{h>0,\ k=0\}.
 \tag{4}
\]
每个时刻 \(B\le R\|u^r\|_\infty\)。积分对长度连续，取非负有理长度的下确界已足够。各方向的集合按几乎处处理解，\(-\theta/\lambda\le y_i\le0\)。\(\chi_i=1\) 等价于该方向的全部线段积分非负。

沿任一方向，用流参数 \(x'\) 书写，令 \(F(x')=\int_{-\infty}^{x'}e^{\lambda s}H(s)ds\)。则
\[
 y_i(x')=e^{-\lambda x'}\big(F(x')-\sup_{s\le x'} F(s)\big).
\]
运行最大值局部绝对连续。在 \(y_i<0\) 的开集上它局部恒定，在 \(y_i=0\) 处其导数几乎处处等于 \(F'\ge0\)。因此在接触集上几乎处处 \(H\ge0,\ d=0\)，得到
\[
 D_i y_i=(1-\chi_i)h-\theta d-\lambda y_i .
 \tag{5}
\]
这个推导可逐根直线用 Fubini。没有对高振幅门的指示函数求导，毋需假设界面光滑。

写 \(Y=(y_{r+}-y_{r-},y_{z+}-y_{z-})\)。求和得
\[
 D_rY_r+D_zY_z=kh-\tfrac12d+\lambda\sum_i |y_i|,\qquad
 |Y|^2\le\sum_i y_i^2\le(\theta/\lambda)\sum_i|y_i|=a_1\lambda\sum_i|y_i|.
 \tag{6}
\]
第一个不等式用同轴两个 \(y_i\) 同为非正，这使两个相反方向能共用一份梯度。第二个用 (4) 的范围。角向缺额按四份 \(\theta d\) 计入，共使用 \(d/2\)。

## 3. 轴向两侧的有符号端点差

### 3.1 还剩下多少角向和梯度损失

令
\[
 \begin{split}
 L_1(t)={}&\int\left[(k-1)_+h+\lambda\sum_i|y_i|-|Y|^2/a_1\right]W^2d\nu
        +a_1\int|DW+YW/a_1|^2d\nu,\\
 g={}&\mathbf1_{\mathcal C_0}h-\tfrac12 d-b_-,\qquad \alpha=1/4 .
 \end{split}
\]
\(g\) 在本节只表示标量积分密度，与 #414 的涡量标签 \(g_n^+\) 分开。由 (6) 有 \(L_1\ge0\) 且
\[
 \mathcal N'=\int gW^2d\nu-\tfrac58\int|DW|^2d\nu-L_1+\mathcal E'.
 \tag{6a}
\]
确实 \(h-d-b_-=g-(k-1)_+h+D_rY_r+D_zY_z-\lambda\sum_i|y_i|\)。对散度项分部积分得到 \(-2\int W Y\cdot DW\,d\nu\)，与 \(a_1\) 那一份梯度完成平方。正则前缀上 \(W,DW\in L^2(d\nu)\)，\(Y\) 有界，可先以 \(\log r,z\) 紧截断再取极限。先去 \(z\) 截断时 \(r\) 在紧环上，后去 \(\log r\) 截断时其方向导数一致有界。也可在 (5) 的每条线上单独积分。

直接丢弃 \(b_-\) 会失去轴向的反向流。以下保留全部 \(b_-\) 和余下的 \(d/2\)，并用 \(\alpha\) 那一份轴向梯度。

### 3.2 一个两侧同时检验的原函数

固定时刻及半径，用 \(x=z/r\) 为轴向参数，\(\partial_x=D_z\)。置 \(\beta=c=1/4\)，有 \(c^2=\alpha\beta\)。令 \(P\) 为 \(g+\beta\) 在此参数上的原函数，并定义
\[
 A(x)=P(x)-\inf_{v\le x}P(v),\qquad
 B_1(x)=\sup_{v\ge x}P(v)-P(x),\qquad
 K=\{A\ge c,\ B_1\ge c\}.
\]
在每个正规切片，旋流随 \(|z|\to\infty\) 衰减，高振幅门最终关闭，故两尾 \(g+\beta\le-1/4\)。上、下极值均能取到。以下按几乎处处的直线读数使用，\(A,B_1\) 局部绝对连续。取
\[
 d_*=\min(c,(A+B_1)/2),\qquad
 y=\min(A,d_*)-\min(B_1,d_*).
\]
则 \(|y|\le c,\ y=0\) 于 \(K\)，且
\[
 D_z y\ge\mathbf1_{K^c}(g+\beta)\quad\text{几乎处处}. \tag{6b}
\]
证明如下。\(A>0\) 时 \(A'=P'\)，在 \(A=0\) 处几乎处处 \(A'=0,\ P'\le0\)。\(B_1>0\) 时 \(B_1'=-P'\)，在 \(B_1=0\) 处几乎处处 \(B_1'=0,\ P'\le0\)。故 \(A',-B_1'\) 均至少为 \(P'\)。在 \(A+B_1\le2c\) 时 \(y=(A-B_1)/2\)。在 \(A+B_1>2c\) 且不属 \(K\) 时恰有一个值小于 \(c\)，\(y'\) 等于 \(A'\) 或 \(-B_1'\)。在 \(K\) 上 \(y'=0\) 几乎处处。分界集合用绝对连续函数在等值集上导数几乎处处为零。这样同一处负流只使用一次。

令 \(\mathcal C=\mathcal C_0\cap K\)，定义非负余量
\[
 \begin{split}
 L_2(t)={}&\int\left[D_z y-\mathbf1_{K^c}(g+\beta)
                 +\beta\mathbf1_{K^c}-y^2/\alpha
                 +\mathbf1_K(\tfrac12d+b_-)\right]W^2d\nu\\
         &+\alpha\int |D_zW+yW/\alpha|^2d\nu,\qquad
 \mathcal L(T)=\int_a^T\left(L_1+L_2+\tfrac14\int|D_rW|^2d\nu\right)dt .
 \end{split}
\]
用 (6b) 和 \(y=0\) 于 \(K\) 逐组检查非负性。\(|D_zy|\le |g+\beta|\) 几乎处处，且 \(b_-W^2\) 的积分由 \(\|U\|_\infty+\|U_g\|_\infty\) 控制，故分部积分合法。沿轴向完成平方有
\[
 \int gW^2d\nu-\alpha\int |D_zW|^2d\nu
 =\int_{\mathcal C} hW^2d\nu-L_2.
\]
写 \(q=h/r^2,\ p=rq\)。代入 (6a) 得
\[
 \boxed{\quad
 \mathcal N(T)=\int_a^T\int_{\mathcal C(t)}q\,d\pi_4dt
       -a_0\mathcal G(T)-\mathcal L(T)+\mathcal E(T).
 \quad} \tag{7}
\]
径向和轴向各用 \(1/8\) 做四向检验，轴向又用 \(1/4\) 读两侧端点，径向的另 \(1/4\) 原样留作负项。两项都还剩 \(a_0=3/8\)。多个方向失效的重叠由 \((k-1)_+h\) 记录。

### 3.3 两个场必须共用一对端点

在 \(\mathcal C_0\) 上，四条曲线各自对所有 \(L>0\) 满足
\[
 \int_0^L B(\Phi_i^{-s}x)\,ds\ge\theta(1-e^{-\lambda L})/\lambda . \tag{8}
\]
因为 \(H\le B-\theta,\ B\ge0\)。对 \(L=1\)，两条轴向曲线左端恰为各自物理长度 \(r\) 上 \(\min(-u^r,-rU_g)_+\mathbf1_{\mathcal H}\) 的线积分，两条径向曲线则在 \([r/e,r]\) 和 \([r,er]\) 上对相应半径的同一量积分。界 (8) 只作必要检验，原式 (4) 更强。

还有 \(g+\beta\le b-1/4\)。在 \(b\le0\) 时等号成立。在 \(b>0,\ 0\le B\le1\) 时用 \(-d/2+\beta=B/2-1/4\)，在 \(B>1\) 时用 \(h+\beta=B-3/4\)。取两场的轴向原函数
\[
 \partial_z P_j=-rU_j,\qquad U_1=U,\quad U_2=U_g.
\]
它们可由定积分给出，也可用流函数 \(r(-\Delta_5)^{-1}\) 作用于相应涡量，允许加只依赖 \(r,t\) 的函数。在 \(\mathcal C\) 的几乎每个有效点，按 \(A,B_1\) 选择同一对端点 \(z_-<z<z_+\)，写 \(L_\pm=|z_\pm-z|/r\)。对 \(j=1,2\) 同时有
\[
 \boxed{\quad P_j(z)-P_j(z_-)\ge(1+L_-)/4,\qquad
 P_j(z_+)-P_j(z)\ge(1+L_+)/4 .\quad} \tag{8a}
\]
这是因为在每一段 \(D_zP_j\ge b\ge g+\beta+1/4\)，而 \(g+\beta\) 的积分至少为 \(c\)。此处保留了端点之间的反向流。由真实无散，\(P_1\) 可取 \(r^{-1}\int_0^r \rho u^z(\rho,z)d\rho\)。所以受测点两侧的实际圆盘平均轴向速度也必须分别增加至少 \((1+L_\pm)/(2r)\)。

两段上各自用 Cauchy 得
\(\int |u^r|^2 dz\ge(1+L_\pm)^2/(16rL_\pm)\ge1/(4r)\)。
令 \(\mathcal R(t)=\{r:|\{z:(r,z)\in\mathcal C(t)\}|>0\}\)。每个半径只计一次，两段在轴向互不重叠，从真实动能得到
\[
 \int_a^{T_*}\int_{\mathcal R(t)}\frac{dr}{r^2}dt
 \le2\int_a^{T_*}\|u^r/r\|_{2,\mu}^2dt\le E_0. \tag{8b}
\]
这对同时激活的半径施加一份可积限制。它既不能按同一半径的不同 \(z\) 重复计费，也没有在 (7) 中作为额外负项扣除。

设 \(m(t)=\operatorname{ess\,sup}_{\mathcal C(t)}p\)，空集取零。先有 \(\int_{\mathcal C}q\,d\pi_4\le m\int W^2drdz\le 2m\|\partial_rW\|_{2,\mu}\)，最后一步沿 \(r\) 分部积分用 \(\|W\|_{2,\mu}=1\)。因此 (7) 已给 \(\mathcal N(T)\le a_0^{-1}\int_a^T m^2dt+o(S)\)。若首次奇异，所选报告上 \(\liminf\int_a^{T_i}m^2dt/S(T_i)\ge3/64\)。这项读数比上次的 \(m_R\) 限制了更多位置，不能把上次的 \(S\log S\) 下界直接转移到这里。

## 4. 真正付费的小半径和低压缩部分

以下 \(T>a\) 任意。设
\[
 E_c(T)=\int_a^T m^2dt,\quad \Lambda=\max\{1,E_c(T)/S\},\quad
 \ell=\log(e\Lambda),\quad \epsilon=(1024\Lambda\ell)^{-1}.
\]
若 \(m(t)>0\)，取
\[
 \mathcal I_T(t)=\{x\in\mathcal C(t):\ rm\ge\epsilon,\quad q\ge m^2/(1024\Lambda)\}.
 \tag{9}
\]
否则取空集。因 \(\mathcal C\) 上 \(q\le m/r\)，受测点也有 \(rm\le1024\Lambda\)。所有量可忽略零测集。再设 \(\mathcal R_T(t)=\{r:|\{z:(r,z)\in\mathcal I_T(t)\}|>0\}\)，以一维 Lebesgue 测度 \(w_T(t)=|\mathcal R_T(t)|\) 读实际半径宽度。只保留
\[
 \mathfrak T_T=\{t\in[a,T]:m(t)w_T(t)\ge 1/(4096\ell)\},\qquad
 \mathcal A_T(t)=
 \begin{cases}\mathcal I_T(t)&t\in\mathfrak T_T,\\
 \varnothing&\text{其余时刻}.\end{cases} \tag{9a}
\]
定义
\(\mathcal W_T=\int_a^T\int_{\mathcal A_T(t)} q\,d\pi_4dt\)。未过 \(q\) 门的总正功至多 \(E_c/(1024\Lambda)\le S/1024\)。对 \(rm<\epsilon\) 做如下估计。

固定一个 \(m>0\) 的时刻。令
\[
 X=\|\partial_r W\|_{2,\mu},\quad J^2=X^2+m^2/\Lambda,\quad
 R_0=\sqrt\Lambda/m,\qquad F_0(r)=\|W(r,\cdot)\|_{2,z}.
\]
由归一化，在 \([R_0,2R_0]\) 上有一点 \(r_0\) 满足 \(F_0(r_0)^2\le2/(3R_0^2)\)。以 \(L^2_z\) 范数沿半径积分，用加权 Cauchy 再用二项 Cauchy，得
\[
 F_0(r)\le\sqrt{2/3}/R_0+X\sqrt{\log(2R_0/r)},\quad
 F_0(r)^2\le (2/3+\log(2R_0/r))J^2,\qquad 0<r\le R_0.
 \tag{10}
\]
所以
\[
 \begin{split}
 \int_{\mathcal C\cap\{rm<\epsilon\}} q\,d\pi_4
 &\le m\int_0^{\epsilon/m} F_0(r)^2\,dr\\
 &\le\epsilon(5/3+\log(2\sqrt\Lambda/\epsilon))J^2
 \le (10/1024)J^2 .
 \end{split}
\]
最后用 \(\log\ell\le\log\Lambda\)，\(5/3+\log 2048<10\) 和 \(\Lambda\ge1\)。积分得 \(\int_a^T J^2dt\le\mathcal G(T)+S\)，其中 \(m=0\) 时仍定义 \(J^2=X^2\)。

还可控制过窄的半径集合。在整个 \(\epsilon/m\le r\le1024\Lambda/m\) 上，从同一 \(r_0\) 积分，用 \(|\log(r/r_0)|\le\log(2\sqrt\Lambda/\epsilon)\) 和 (10) 的证明得 \(F_0(r)^2\le9\ell J^2\)。若未过宽度门，则
\[
 \int_{\mathcal I_T(t)}q\,d\pi_4\le m\int_{\mathcal R_T(t)}F_0(r)^2dr
 \le (9/4096)J^2.
\]
三种剔除按并集上界合计。代入 (7) 得到任意报告上
\[
 \mathcal N(T)\le \mathcal W_T-(3/8-49/4096)\mathcal G(T)
             -\mathcal L(T)+(53/4096)S+\mathcal E(T).
 \tag{11}
\]
这里的 \(49/4096\) 从剩余 \(a_0\) 支出。由 \(3/8-49/4096>1/3,\ 53/4096<1/64\)，在第一节选定的同一列报告上有
\[
 \boxed{\quad \mathcal W_T\ge (7/64-o(1))S+\tfrac13\mathcal G(T)+\mathcal L(T).\quad} \tag{12}
\]
这是一列晚前缀的必要条件。若要反证，(11) 也给出直接的充分检验。例如若所有晚前缀都能使
\(\limsup(\mathcal W_T-\mathcal G(T)/3-\mathcal L(T))/S<7/64\)，就违背 (12)。不能把相同历史在不同报告所选的环带正功相加。

宽度门还把 (8b) 接到同一批有功时段。因 \(\mathcal R_T\subset\mathcal R\) 且 \(r\le1024\Lambda/m\)，在 \(\mathfrak T_T\) 上有
\[
 \int_{\mathcal R_T(t)}\frac{dr}{r^2}\ge
 \frac{m(t)}{4096\cdot1024^2\Lambda^2\ell},\qquad
 \int_{\mathfrak T_T}m(t)dt\le4096\cdot1024^2\Lambda^2\ell E_0.
 \tag{12a}
\]
右侧依赖报告，且速度本身已有 \(L^1_t\) 控制。这个推论标明真实计费的区域和单位，未加强速度的全局时间可积性。\(m\) 的一次积分可有限而平方积分发散。

## 5. 受测点有多少原概率，能读到多少当地速度

令
\[
 P(t)=\pi_4(\mathcal A_T(t)),\qquad
 Z(t)=\int_{\mathcal A_T(t)}p^2d\pi_4,\qquad
 \mathcal M_T=\int_a^T m^2P\,dt,\quad \mathcal Z_T=\int_a^T Z(t)dt .
\]
以下均只需 \(m>0\) 的时刻。内环 \(\epsilon/m\le r\le R_0\) 的对数长度为 \(\log(\sqrt\Lambda/\epsilon)\le 7\ell\)。由 (10) 得 \(F_0(r)^2\le 9\ell J^2\)，用了 \(2/3+\log2048<9,\ \log1024<7\)。

令 \(G_0(r)=\int\mathbf1_{\mathcal A_T\cap\{r\le R_0\}} W^2dz\)。按两个半径的先后次序拆平方，再用以上一致界，有
\[
 \left(\int G_0dr\right)^2
 =2\int G_0(r)\int_0^r G_0(v)dv\,dr
 \le18\ell J^2\int rG_0(r)dr\le18\ell J^2P .
\]
外环 \(r>R_0\) 对 \(\int_{\mathcal A_T}r^{-1}d\pi_4\) 的贡献至多 \(P/R_0\le J\sqrt P\)。另对二阶逆半径矩，内环用对数长度，外环用 \(1/R_0^2\)，故
\[
 \int_{\mathcal A_T} r^{-1}d\pi_4\le6J\sqrt{\ell P},\qquad
 \int_{\mathcal A_T} r^{-2}d\pi_4\le (63\ell^2+1)J^2\le64\ell^2J^2 .
\]
第一式乘 \(m\)，第二式与当地 \(p\) 做 Cauchy，分别在时间上再作 Cauchy。得到两个可单独使用的上界
\[
 \mathcal W_T\le6\sqrt{\ell\,\mathcal M_T(\mathcal G(T)+S)},\qquad
 \mathcal W_T\le8\ell\sqrt{\mathcal Z_T(\mathcal G(T)+S)} .
 \tag{13}
\]
(12) 右端至少为 \((7/64-o(1))(\mathcal G(T)+S)\)。即使梯度累计远大于 \(S\)，仍可用 (13) 除掉一份，得到
\[
 \liminf_i \frac{\ell\,\mathcal M_{T_i}}{S+\mathcal G(T_i)}\ge\frac{(7/64)^2}{36},\qquad
 \liminf_i \frac{\ell^2\,\mathcal Z_{T_i}}{S+\mathcal G(T_i)}\ge\frac{(7/64)^2}{64}.
 \tag{14}
\]
\(S,\ell\) 随 \(T_i\) 取值。在环带上 \(p=\min(-u^r,-rU_g)-1/r\)，因此 \(q=p/r\le (p+1/r)^2/4\)。若读共同向内速度的全值，尚有
\[
 \int_a^T\int_{\mathcal A_T}\min(-u^r,-rU_g)^2d\pi_4dt
 \ge4\mathcal W_T .
\]
三个量各自检验同一个正功，不能将它们作为互不重叠的消耗相加。

对上次附稿式 (15)–(17) 的 \(m_R\)，由集合包含直接得 \(E_c\le E_R\)。若本节这列报告上 \(E_R=O(S\log S)\)，则 \(\Lambda=O(\log S),\ \ell=O(\log\log S)\)。由 (14) 得 [概要中的质量下界](README.md)。对于更快增长的分支，保留真实 \(\Lambda\) 即可。若希望完全用上次 \(m_R\) 定标，亦可从本稿第 4 节起把 \(m\) 换成 \(m_R\)，同步重算全部 \(\Lambda,\ell,\mathcal A_T,\mathcal M_T,\mathcal Z_T\)。所用的唯一逐点输入是 \(\mathcal C\) 上 \(p\le m\)。

## 6. 两个真实初值切片和一次误用检查

本节只核查空间估计，在 \(t=0\) 读真实全场，即 \(U_g=U\)，不设高振幅或半径门，取 \(B=b_+\)。此时 (7) 的逐时版本 \(\mathcal E'=0\)。以下数据在远离轴的紧集内光滑，给真实的经典局部演化。它们不代表 #414 的新生标签，也不说明同一条解的晚期反复行为。

取 \(\chi\in C_c^\infty((1,2))\)，\(0\le\chi\le1\)，在内侧某个开环带上等于一。取 \(\phi\in C_c^\infty((-1,1))\)，在零附近 \(\phi(s)=s\)。令
\[
 \Psi=M\delta\chi(r)\phi(z/\delta),\qquad
 u^r=-r\Psi_z,\quad u^z=2\Psi+r\Psi_r.
\]
于是 \(\partial_r(ru^r)+\partial_z(ru^z)=0\)。取非零光滑旋流 \(f\) 紧支撑于 \(\chi=1,\ \phi'(z/\delta)=1\) 的内点。那里 \(-U=M,\ b=Mr^2\)。

**高度任意大而全部吸收。** 令 \(\delta=M^{-2}\)，取 \(M>1\)。有 \(\pi_4(b>1)=1\)，\(\int(b-1)_+r^{-2}d\pi_4\ge M-1\)。但沿任一轴向线段，\(\int_0^1 B\,ds\le8M\delta\|\phi'\|_\infty\)，因为 \(1<r<2\) 且有贡献的物理轴长至多 \(2\delta\)。充分大 \(M\) 时违反 (8)，故 \(\mathcal C\) 为空，(7) 给 \(\mathcal N'(0)\le-3\|\nabla W\|_{2,\mu}^2/8<0\)。同时 \(\|(u^r)_-\|_{3,\mu}^3\gtrsim M^3\delta=M\)，仅凭该全局范数小的充分条件无法得出此结论。

**宽峰能留下正净功。** 取 \(\delta=1\)，保持 \(f,\chi,\phi\) 固定。此时 \(D_4/V\) 与 \(M\) 无关。(1) 直接给 \(\mathcal N'(0)=M-D_4/V>0\) 对充分大 \(M\) 成立。故不能用本稿的方向估计排除所有真实瞬时正功。两例都可由短时连续性保持严格净功符号。

**不能只看四个方向的总积分。** 某一侧的近段亏空可被更远的高峰盖过。比如沿一条参数线，\(H\) 在 \([0,0.01)\) 取 \(1\)，在 \([0.01,1)\) 取 \(-1/8\)，在 \([1,2)\) 取 \(10\)，以后取 \(-1/8\)。加权积分到无穷为正，积到一却为负。(4) 检查全部长度，能识别这个差别。

## 7. 核验及限制

2026-12-25，Python 3.11.0，运行 `python check.py`。通过 2322 组四向分账，其中 432 组能检出漏扣多方向重叠的错误。另查 3125 个单向剖面、625 个正反交替或单向的轴向剖面（20000 个分段）和 4096 个径向剖面。(14) 两个常数分别复算为 \(49/147456\) 与 \(49/262144\)。这些是给定推导后的辅助检查，未做事前预测。

[有限检查](check.py)用有理数核对方向分账、接触与非接触情况、轴向两侧截断、未过门的反向功、径向分层的次序估计和常数。对分段常值的线上输入，另用指数权重的直接积分与递推交叉比较。有限测试不涉及求解奇异 NS 历史，没有替代沿线绝对连续、分部积分、真实前缀和延拓论证。式 (14) 是必要下界。尚未从动能预算推出与其矛盾的上界，也未证明这些位置每次都由不同空间结构维持。
