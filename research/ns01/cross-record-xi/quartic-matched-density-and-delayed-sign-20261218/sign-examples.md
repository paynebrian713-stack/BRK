# 有限滞后的两种符号见证

本文沿用[主稿](README.md)的物理测度 \(d\mu=r\,dr\,dz\) 与向内功约定 \(-2\langle U,Q\rangle_\mu\)。第一个见证只使用自由黏性比较，但可以把空间剖面从头到尾固定。第二个见证由真实无外力 NS 解产生，源剖面随方程演化。以下均取黏性一。

## 1. 固定剖面仍可出现正的累计向内功

先在 \(z\) 上取周期 \(2\pi\)，径向保持全空间。令 \(B=-\partial_{rr}-3r^{-1}\partial_r,\ A_1=B+1\)。存在实 \(\phi\in C_c^\infty(0,\infty)\) 使
\[
                 \int \phi A_1^2\phi\,r\,dr=-\kappa<0 .            \tag{A}
\]
对支撑远离轴的测试函数，两次分部积分给
\[
 \int\phi B^2\phi\,r\,dr=\int r(\phi'')^2dr-3\int(\phi')^2\,dr/r,\qquad
 \int\phi B\phi\,r\,dr=\int r(\phi')^2dr .
\]
写 \(\phi(r)=r\chi(\log r)\)。第一式变为 \(\int[(\chi'')^2-2(\chi')^2-3\chi^2]\,dy\)。取 \(p(x)=(1-x^2)_+^6\)，此处下标正部作用于 \(1-x^2\)，\(\chi(y)=p(y/L)\)。记 \(a_0=\int p^2,\ a_1=\int(p')^2,\ a_2=\int(p'')^2\)。精确值为
\[
 a_0=8388608/16900975,\qquad
 a_1=25165824/7436429,\qquad a_2=20971520/323323 .
\]
取 \(L=3\) 后 \(a_2/L^3-2a_1/L-3La_0=-21688745984/5019589575<-4\)。再取 \(\phi_\varepsilon(r)=\varepsilon\phi(r/\varepsilon)\)，\(\varepsilon=10^{-3}\)。上面的四阶型不变。其余二项为 \(2\varepsilon^2\int r(\phi')^2+\varepsilon^4\int r\phi^2\)，由 \(|\phi'|\le5\) 及支撑 \(r\le e^3\) 得上界 \(25e^6\varepsilon^2+e^{12}\varepsilon^4/4<1/40\)。缩放后仍支撑于一条离轴紧环带。对该环带作 \(H^2\) 光滑逼近，二次型连续，严格余量给 (A)。[有理数核算](check.py)

令 \(h=A_1^2\phi\)，取同样离轴的 \(q_0\in C_c^\infty\)，满足 \(q_0\ge2|h|\)，置 \(Q=q_0+h\cos z\ge0\)。由主稿 (3)，
\[
  \langle T_dQ,Q\rangle_{\mu,\rm per}
       =\pi\int h(1-e^{-dA_1})\phi\,r\,dr .
\]
常数轴模的 Hodge 响应为零。由自然测度 \(r^3dr\) 的热收缩，右侧与 \(-\pi\kappa\) 的差至多 \(\pi C_1e^{-d}\)，其中 \(C_1=\|h/r^2\|_{2,r^3dr}\|\phi\|_{2,r^3dr}\)。故 \(d>\log(2C_1/\kappa)\) 已有严格向内功。累计到 \(D\) 的原配对至多为 \(\pi(-D\kappa+C_1)\)，故 \(D>C_1/\kappa\) 时整个区间的向内功也严格为正。若取 \(D\) 同时满足这两条不等式，终点和累计量同时反号。出生斜率由主稿 §3 严格向外。

可以让这个冻结比较发生在全空间的紧支撑剖面上。取实的非零 \(\eta\in C_c^\infty(\mathbb R)\)，令 \(Q_M(r,z)=\eta(z/M)^2(q_0+h\cos z)\)。固定上述有限 \(D\)，再使 \(M\to\infty\)。对每个 \(d\in[0,D]\)，由 (3) 的谱乘子，\(T_{\xi,d}\) 在 \(\xi\to\pm1\) 时强收敛到 \(T_{1,d}\)，在 \(\xi\to0\) 时强收敛到零（自然 \(L^2\) 中 \(B\) 的零特征空间为空），范数至多 \(D\)。对三个移频中心分别取轴向 Plancherel，再对重标频率取支配收敛，得到
\[
 \|T_dQ_M-\eta(z/M)^2[(1-e^{-dA_1})\phi]\cos z\|_{L^2(r^3dr\,dz)}
       =o(\sqrt M).
\]
由于 \(\|Q_M/r^2\|_{2,r^3dr\,dz}=O(\sqrt M)\)，物理配对除以 \(M\) 后收敛到
\(\tfrac12\int\eta^4\int h(1-e^{-dA_1})\phi\,rdr\)。同一有界包络允许对 \(0\le d\le D\) 积分。两种严格符号都可在固定的足够大有限 \(M\) 实现。对任意指定的 \(k>0\)，取光滑紧支撑 \(0\le\zeta\le1\)，在 \(Q_M\) 支撑的一个邻域恒为一，令 \(F=\zeta\sqrt{k^2+Q_M}\)。于是 \((F^2-k^2)_+=Q_M\)，且 \(rF e_\theta\) 是合法的纯旋流切片。这个例子的持续定形供给是主稿 (3) 的比较律。

## 2. 有限真实 NS 解上，同一标签的两种作用可以共存

存在有限能量、光滑紧支撑的轴对称纯旋流初值，真实无外力解的一个正规时刻 \(t_0>0\)，及固定 \(k>0\)，满足以下性质。零初生标签 \(g_k\) 从时间零开始，依真实 \(b\) 与 \(\partial_z Q_k\) 产生，\(Q_k=(F^2-k^2)_+\)。在 \(t_0\)，有
\[
 -2\langle U[g_k],Q_k\rangle_\mu>0,\qquad
 -2\langle U[g_k],\,|F|(|F|-k)_+\rangle_\mu>0,\qquad
 \langle U[g_k],a^2\rangle_\mu>0                                  \tag{B}
\]
对下述固定的非负探针 \(a^2\) 成立。末式保证一块正测度集合有向外漂移。首式在标签出生后的足够短时段具有相反的严格符号。

沿用 [NS-134 §2–4](../../radial-stretch/NS-134-pure-swirl-compression-reversal-20261128.md) 的高低频纯旋流构造。改用物理测度、非零阈值和同一标签后，需要重新检验下列严格符号。设 \(H_t=e^{-tA}\)，\(K=-\partial_{zz}A^{-1}\)。选非零实非负光滑 \(a,b_0\)，在四维横向变量 \(y\) 中径向，支撑在 \(1<|y|<2\)。在轴向拉开两者，使 \(X=(y,z)\in\mathrm{supp}\, b_0,\ X'=(y',z')\in\mathrm{supp}\,a\) 时 \(|y-y'|^2<4(z-z')^2\)。离源处 \(K\) 的核为 \(3c_5(|y-y'|^2-4(z-z')^2)/|X-X'|^7\)，故 \(Ka^2<0\) 于 \(\mathrm{supp}\,b_0\)。另一方面，主稿 §3 的轴端恒等式给 \(\int (Ka^2)a^2d\mu>0\)。由短时热连续性，固定同一个充分小的 \(t_0>0\)，有
\[
  \int(H_{t_0}Ka^2)(H_{t_0}b_0)^2d\mu<0,\qquad
  \int(H_{t_0}Ka^2)a^2d\mu>0 .
\]
取 \(f_N=a\cos Nz+N^{-2}b_0,\ F_{1,N}(s)=H_sf_N,\ U_{2,N}(t)=\int_0^t H_{t-s}K(F_{1,N}(s)^2)ds\)。在固定 \(t_0\)，
\[
 N^2 F_{1,N}(t_0)\longrightarrow H_{t_0}b_0 \quad\hbox{于 }H^1(\mathbb R^5),
 \qquad N^2 U_{2,N}(t_0)\longrightarrow\tfrac14 H_{t_0}Ka^2
                       \quad\hbox{一致}.
\]
第一式由高频热衰减得到。第二式把高频平方的供给时间写作 \(s=\tau/N^2\)，包络系数是 \(\int_0^\infty e^{-2\tau}/2\,d\tau=1/4\)。两倍频项经过正时间热传播趋零。NS-134 给出了 Fourier 尾的一致控制。对每个 \(z\) 用四维 Hardy，\(\int |w|^2/r^2\,dy\le\int|\nabla_y w|^2dy\)，所以第一式亦在 \(L^2(d\mu)\) 收敛。于是
\[
 N^6\int U_{2,N}F_{1,N}^2d\mu\ \longrightarrow\
 \tfrac14\int(H_{t_0}Ka^2)(H_{t_0}b_0)^2 d\mu<0,\qquad
 N^2\int U_{2,N}a^2d\mu\longrightarrow\tfrac14\int(H_{t_0}Ka^2)a^2d\mu>0 .
\]
先固定满足两条严格符号的有限 \(N\)。取真实初值 \(u_0=\gamma r f_N e_\theta\)。固定区间上的 Sobolev mild 展开给 \(U^\gamma=\gamma^2 U_{2,N}+O(\gamma^3)\) 于 \(L^\infty\)，\(F^\gamma=\gamma F_{1,N}+O(\gamma^2)\) 于 \(L^2(d\mu)\)。第二个范数由三维梯度中的角向导数控制，\(\|u^\theta/r\|_{2,\mu}\le C\|\nabla u\|_{2,\mathbb R^3}\)。故固定足够小的 \(\gamma>0\) 时同一条真实解满足 \(\int U^\gamma(F^\gamma)^2d\mu<0,\ \int U^\gamma a^2d\mu>0\)。

初始 \(G=0\)。在这条解上，\(G-g_k\) 以相同的真实漂移由 \(\partial_z\min(F^2,k^2)\) 从零产生。以自身测试得
\[
 \sup_{s\le t_0}\|G(s)-g_k(s)\|_{2,\mu}^2
 \le\int_0^{t_0}\|\min(F^2,k^2)\|_{2,\mu}^2 ds
 \le k^2\int_0^{t_0}\|F\|_{2,\mu}^2ds .
\]
在 \(t_0\)，物理 Hodge 界给 \(U[g_k]\to U^\gamma\) 于 \(L^6(d\mu)\)。两个接收密度均由 \(F^2\in L^{6/5}(d\mu)\) 支配，且当 \(k\downarrow0\) 时在此范数收敛到 \(F^2\)。三个严格余量可选同一个有限 \(k>0\)，得到 (B)。还可使初始 \(\partial_zQ_k\ne0\)，随后由零初生标签的 \(g_k(s)/s\to\partial_z Q_k(0)\) 于 \(L^2_\mu\) 得出生时的严格向外斜率。在这一步可取 \(k\) 为 \(|F(0)|\) 的正规值，使用正规解的短时连续性、阈值弱链式法则与同漂移强连续传播。若要从一个严格正的正规截点开始，删去 \([0,q]\) 产生的标签后传播至 \(t_0\)，其 \(L^2_\mu\) 误差由收缩及 \(g_k(q)\to0\) 可任意小，(B) 仍然严格。

这个真实例子检验固定阈值和真实有限历史，也同时覆盖 [#423](../quartic-recent-inward-production-20261218/README.md) 原来的高旋流密度。由 (B) 及主稿 (11)，同一段实际历史上 \(\mathcal J(0,t_0)>t_0 I(Q_k(t_0))\)。探针 \(a^2\) 给出的向外读数没有验证 #423 的实际时序门、两次共同出生和坏壳大小。构造中的正规截点也未按首次涡量纪录选取。它说明单凭新生涡量在一处向外，无法推出对同时高旋流的净向内功非正。该功超过同一段四次耗散、在一条父解上反复出现、对 \(S\) 产生线性增长，分别仍需对象层估计。
