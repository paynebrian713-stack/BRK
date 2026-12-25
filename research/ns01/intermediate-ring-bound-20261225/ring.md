# 从五维 Hodge 核到子午面的速度平均

[主稿](proof.md)的两条空间估计。全篇只切当下标签，不改变历史、真实漂移或原来的接收概率。设 \(U_0=u^r/r=-\partial_z(-\Delta_5)^{-1}G,\ G=\omega^\theta/r\)。沿用[上稿子午面截断](../outer-return-rigidity-20261225/hodge.md)，固定光滑非增函数 \(\chi\) 在 \([0,1]\) 等于一，在 \([2,\infty)\) 等于零。对 \(X=(X',z),\,Y=(Y',s)\in\mathbb R^4\times\mathbb R\) 写
\[
 r=|X'|,\quad r'=|Y'|,\quad D^2=(r'-r)^2+(s-z)^2,\qquad
 N_h[G]=\int \chi(D/h)\partial_s\Gamma_5(Y-X)\,G(Y)\,dY ,
 \qquad \Gamma_5(X)=\frac{|X|^{-3}}{3|\mathbb S^4|}.
\]
\(h\) 在每次读取时固定，可依观测点变化。把被积函数取绝对值得 \(N_h^{\rm abs}[G]\)。令 \(m=\|u(t)\|_\infty\)。下文 \(0<h\le r/128\)。

## 1. 角向积分及误差的导数

把 \(Y'\) 的三个角变量积掉，含 \(r'^3\) 的有效核为
\[
 K(r,z;r',s)= -\frac{3(s-z)r'^3}{2\pi}
  \int_0^\pi\frac{\sin^2\theta\,d\theta}
       {(D^2+2rr'(1-\cos\theta))^{5/2}} .
\]
系数用 \(|\mathbb S^2|/|\mathbb S^4|=3/(2\pi)\)。令
\(b=D/(2\sqrt{rr'})\)，换 \(v=\sin(\theta/2)/b\)，有
\[
 K=K_2(r,z;r',s)(r'/r)^{3/2}J(b),\qquad
 K_2=-\frac{s-z}{2\pi D^2},\qquad
 J(b)=3\int_0^{1/b}\frac{v^2\sqrt{1-b^2v^2}}{(1+v^2)^{5/2}}\,dv.
 \tag{K1}
\]
当 \(0<D\le2h\)，有 \(0\le J\le J(0)=1\) 及
\[
 |J'(b)|\le 3b\int_0^{1/b}
   \frac{v^4\,dv}{(1+v^2)^{5/2}\sqrt{1-b^2v^2}}\le Cb\log(e/b).
\]
第一步为可积端点的求导，亦可先以 \(bv\) 固定积分端点再分部积分。第二步按 \(1,1/(2b)\) 分割，末段用 \(bv\) 换元。故 \(|1-J(b)|\le Cb^2\log(e/b)\)。用 \(r'\asymp r,\ |\nabla_{r',s} b|\le C/r\)，可得
\[
 |K|\le C/D,\qquad
 |K-K_2|\le C/r,\qquad |\nabla_{r',s}(K-K_2)|\le C/(rD).
 \tag{K2}
\]
在同一 \(r',s\) 上核不随方位改变符号，故第一项也适用于积分前取绝对值。

## 2. 结合真实涡量估计控制小尺度

令 \(L_1=\max(L(t),1/r)\)，其中 \(L\) 见[局部引理 (V1)](local.md)。以 \(L_1\) 替代 \(L\) 时，(V3) 和时间范围仍成立，故 (V2) 可用。令 \(d=h/r\)。在 \(2^{-j}h<D\le 2^{1-j}h\)，(K2) 与 (V2) 的圆盘平均给
\[
 \int_{\text{该环}} |K G|\,dr'ds
 \le C\,2^{-j}h\frac{L_1}{r^2}
        \sqrt{rL_1\big(\log(e/d)+j\big)} .
\]
逐项相加即得
\[
       N_h^{\rm abs}[G]\le C\,d\sqrt{\log(e/d)}
                             \frac{L_1^{3/2}}{\sqrt r}.
       \tag{K3}
\]
这是对真实涡量的绝对核界。对标签 \(g\)，[上稿 (H2)](../outer-return-rigidity-20261225/hodge.md) 可应用于差 \(g-G\)，给
\[
              |N_h[g]-N_h[G]|\le C\|U_g-U_0\|_\infty .
              \tag{K4}
\]
这里的绝对值在积分外，(K3) 没有转移到 \(N_h^{\rm abs}[g]\)。

## 3. 任意固定外截断的有符号公式

对二维子午面标量 \(v\)，令
\[
 \mathcal A_h v(r,z)=
 \int_1^2[-\chi'(a)]\,\frac1{2\pi}\int_0^{2\pi}
           v(r+ah\cos\theta,z+ah\sin\theta)\,d\theta\,da .
\]
这是正的概率平均。以下估计独立于局部涡量引理
\[
 \boxed{\quad
      \left|N_h[G]-\frac{u^r-\mathcal A_h u^r}{r}\right|
          \le C\frac{h}{r}\frac{m}{r} .
       \quad}\tag{K5}
\]
因 \(\omega^\theta=\partial_s u^r-\partial_{r'}u^z\)，将误差核
\(\chi(D/h)(K-K_2)/r'\) 与这份旋度配对。对速度分部积分。由 (K2)，误差核的梯度 \(L^1(dr'ds)\) 范数至多 \(Ch/r^2\)。具体地，截断导数项至多 \(C/(hr^2)\) 乘面积 \(Ch^2\)，核导数项按 \(C/(r^2D)\) 积分，对 \(1/r'\) 的导数更小。挖去中心小圆后边界项趋零。因此将 \(K\) 换成 \(K_2\) 的误差至多 \(Chm/r^2\)。

定义紧支撑的二维径向原函数
\[
 \Phi_h(D)=\int_D^\infty \frac{\chi(v/h)}{2\pi v}\,dv,\qquad
 \partial_s\Phi_h=\chi(D/h)K_2,\qquad
 -\Delta_2\Phi_h=\delta_{(r,z)}+\frac{\chi'(D/h)}{2\pi hD}.
\]
由 \(\Delta_5 U_0=\partial_sG\)，有
\(\partial_sG=\Delta_2U_0+(3/r')\partial_{r'}U_0\)。故
\[
 \int\chi(D/h)K_2 G\,dr'ds
    =U_0-\mathcal A_h U_0+
           3\int U_0\,\partial_{r'}(\Phi_h/r')\,dr'ds .
\]
用 \(\|\Phi_h\|_1\le Ch^2,\ \|\nabla\Phi_h\|_1\le Ch\)，最后一项至多 \(Chm/r^2\)。平均内将 \(1/r'\) 换成 \(1/r\) 的误差也至多 \(Chm/r^2\)，得 (K5)。这里所有导数均对积分变量求。即使 \(h=\delta r\)，也不对接收点的 \(h\) 求导。

特别地，\(h_1\le h_2\le r/128\) 时，由 (K4)–(K5)
\[
 N_{h_2}[g]-N_{h_1}[g]=
  \frac{\mathcal A_{h_1}u^r-\mathcal A_{h_2}u^r}{r}
    +O\left(\frac{h_2 m}{r^2}+\|U_g-U_0\|_\infty\right).
 \tag{K6}
\]
整个中间环带用一次差处理，误差没有乘上档数。右侧为带符号径向速度，若内圈更向内，差为负，对向内功有正贡献。

## 4. 两圈均值差要求的真实梯度

沿同一方位及同一 \(a\in[1,2]\) 积分径向导数，用权 \(s\,ds\) 作 Cauchy 不等式，再按方位及 \(-\chi'\) 作 Jensen，得到
\[
 \left|\mathcal A_{h_1}u^r-\mathcal A_{h_2}u^r\right|^2
 \le\frac{\log(h_2/h_1)}{2\pi}
       \int_{h_1\le D\le 2h_2}|\nabla_{r',s} u^r|^2\,dr'ds .
 \tag{K7}
\]
这个费用在真实动能耗散中。它与四次恒等式里的 \(\nabla W\) 使用不同的场和单位。如何对原配对权去重并比较实际剩余预算，见[主稿](proof.md)。
