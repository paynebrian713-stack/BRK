# 外环上涡量的局部均方上界

2026-12-25，NS-01。[基准 206ee1f](https://github.com/paynebrian713-stack/BRK/commit/206ee1fe58b252a854a7e91b682b64c43ed07bb0)。[主结果](proof.md) · [伴随密度估计](density.md)。这是本次需要独立复核的新解析候选。局部引理不需要回访或首次奇异假设。

## 1. 命题及缩放

在三维全空间、黏性一、无外力的光滑有限能量轴对称不可压 NS 强解上，固定正规截点 \(a>0\)、时间上界 \(T_*<\infty\) 以及空间上界 \(R_0>0\)。只在正规时间 \(a\le t\le T<T_*\) 工作。记
\[
 f=u^\theta,\qquad G=\omega^\theta/r,\quad
 \omega^\theta=\partial_z u^r-\partial_r u^z,\qquad
 L(t)=1+2R_0/a+\sup_{\ell>0}\frac1\ell
       \int_{t-\ell}^{t} \mathbf1_{[a/2,T]}(v)\|u(v)\|_\infty\,dv .
 \tag{V1}
\]
积分中对区间外的函数作零延拓。\(L(t)\) 不依赖未来的速度值。由[前稿 §2 (4)](../ns01-maintenance-review-20261225/proof.md)有 \(\sup_{a/2\le v<T_*,\,r'\le 2R_0}|r'f|\le C_\Gamma\)，仅需在所考察前缀上有一致界。该稿的证明可从 \(a/2\) 重启。

**局部命题。** 对任意中心 \((r,z)\)，\(0<r\le R_0,\ rL(t)\ge1\)，以及 \(0<d\le 1/64\)，在子午面圆盘上有
\[
 \boxed{\quad
 \left(\dashint_{B_{dr}(r,z)} |G(t,r',z')|^2\,dr'dz'\right)^{1/2}
 \le C\frac{L(t)}{r^2}\sqrt{rL(t)\log(e/d)} .
 \quad}\tag{V2}
\]
圆盘平均用二维 Lebesgue 面积，常数可依 \(C_\Gamma\)。不以未知的初始局部涡量支付右侧。

下面固定 \(t,r,z\)，写 \(L=L(t),\ \epsilon=(rL)^{-1}\le1\)。取
\[
 v=t+(r/L)s,\qquad (r',z')=(r(1+y_1),z+r y_2),\quad x=1+y_1,\qquad
 b=(u^r,u^z)/L,\quad w=r^2 G/L .
\]
右侧场均在 \((v,r',z')\) 读取。取 \(-1\le s\le0\)，因 \(r/L\le a/2\) 不早于 \(a/2\)。设 \(m(s)=\|u(v)\|_\infty/L\)，则对每个 \(0<\tau\le1\)
\[
                        \int_{-\tau}^0 m(s)\,ds\le\tau .
                        \tag{V3}
\]
这只控制后向平均，允许中途速度骤增。

原方程为
\[
 (\partial_v+u^r\partial_{r'}+u^z\partial_{z'})G
 =(\partial_{r'r'}+3(r')^{-1}\partial_{r'}+\partial_{z'z'})G
     +\partial_{z'}((f/r')^2).
\]
它由径向与轴向方程交叉微分，再除以 \(r'\) 得到。于 \(|y|<1/2\) 严格有
\[
 \begin{split}
 w&=x^{-1}(\partial_2 b_1-\partial_1 b_2),\\
 \partial_s w+q\cdot\nabla w&=\epsilon\Delta w+\partial_2 J,\\
 q&=b-3\epsilon x^{-1}e_1,\quad
 \operatorname{div}q=-b_1/x+3\epsilon/x^2,\qquad
 J=(f/L)^2/x^2,\quad |J|\le C\epsilon^2 .
 \end{split}\tag{V4}
\]
这里 \(\partial_i=\partial_{y_i}\)，\(\Delta\) 为普通二维拉普拉斯。最后用 \(|r'f|\le C_\Gamma\)。用固定光滑截断把 \(q\) 延拓到整个平面，保持在 \(B_{3/8}\) 内原样，支撑在 \(B_{1/2}\) 内。可取 \(D(s)=C_0(1+m(s))\) 控制 \(\|q\|_\infty+\|\operatorname{div}q\|_\infty\)。固定 \(0<\tau_*<1\) 足够小，由 (V3) 有
\[
                    \int_{-\tau_*}^0 D\le 1/128 .
                    \tag{V5}
\]
常数 \(C_0,\tau_*\) 均独立于当前前缀和中心。全篇 \(B_\rho\) 单下标表示放大平面中以零为心的圆盘。

## 2. 先给边界层一个粗界

要证
\[
 \sup_{-\tau_*/2\le s\le0}\int_{B_{1/4}} w^2\,dy\le C/\epsilon.
 \tag{V6}
\]
这一步需避免把 (V3) 用成 \(\int m^2\) 上界。对 \(0\le\theta\le1\) 令
\[
 \ell_\theta=(1+\theta)\tau_*/2,\qquad
 R_\theta(s)=1/4+\theta/16+\int_s^0D(v)\,dv,\qquad
 \mathcal Q_\theta=\{-\ell_\theta\le s\le0,\ |y|<R_\theta(s)\}.
\]
写 \(E_\theta=\sup_{-\ell_\theta\le s\le0}\int_{B_{R_\theta(s)}}w^2+
 \epsilon\int_{\mathcal Q_\theta}|\nabla w|^2\)。边界随时间向内移动，所有半径小于 \(3/8\)。

给定 \(\theta<\theta'\)，写 \(h=\theta'-\theta,\ \theta_m=(\theta+\theta')/2\)。选空间截断 \(\phi\)，在 \(R_\theta\) 内为一，至 \(R_{\theta_m}\) 降到零。取为 \((|y|-R_\theta(s))/h\) 的固定非增函数，则
\[
    (\partial_s+q\cdot\nabla)\phi\le0,\qquad
    |\nabla\phi|\le C/h,\quad |\Delta\phi|\le C/h^2 .
\]
用 \(\phi^2w\) 测 (V4)，时间截断从 \(-\ell_{\theta_m}\) 至 \(-\ell_\theta\) 升到一。散度项只需 \(D(s)\int\phi^2w^2\)，源项分部积分后用半份梯度和 \(C\epsilon^{-1}\int J^2\) 及截断误差。由 (V5) 作 Gronwall 得
\[
                E_\theta\le C h^{-2}\left(1+\int_{\mathcal Q_{\theta_m}} w^2\right).
                \tag{V7}
\]

在各时刻，令 \(Y_m=\int_{B_{R_{\theta_m}}}w^2,\ Y'=\int_{B_{R_{\theta'}}}w^2,\ D'=\int_{B_{R_{\theta'}}}|\nabla w|^2\)。撇号仅表示外层。取另一截断在中层为一、外层内消失。用 (V4) 第一式把一份 \(w\) 写成速度旋度，空间分部积分给
\[
      Y_m\le C m(s)\big(\sqrt{D'}+h^{-1}\sqrt{Y'}\big).
\]
确实，导数只落到另一份 \(w\)、\(x^{-1}\) 或截断，积分区域面积一致有界。升到 \(2/3\) 次方，使用 Hölder 指数 \(3/2,3\) 及 (V3)，有
\[
 \int_{\mathcal Q_{\theta_m}} w^2
    \le (\sup Y_m)^{1/3}\int_{-\ell_{\theta_m}}^0 Y_m^{2/3}\,ds
    \le C h^{-2/3}\epsilon^{-1/3}E_{\theta'}^{2/3}.
\]
因此 \(F_\theta=1+\epsilon E_\theta\) 满足 \(F_\theta\le C h^{-3} F_{\theta'}^{2/3}\)。取 \(\theta_n=1-2^{-n}\)，迭代对数式，\(\sum (2/3)^n(1+n)<\infty\)。每个固定正规前缀 \(F_1<\infty\)，最后的 \((2/3)^n\log F_1\) 先在该前缀取极限即消失。得 (V6)。

## 3. 对目标小圆盘反向取平均

令 \(T_0=\tau_*/2\)，取[伴随密度引理](density.md)的单位质量 \(\rho(h,y)\)，\(0\le h\le T_0\)。此处 \(h=-s\) 表示后向时间。密度从 \(B_{2d}\) 内的平滑函数出发，在 \(B_d\) 上初值至少 \(c/d^2\)，满足
\[
    \partial_h\rho=\epsilon\Delta\rho+\operatorname{div}(q(-h)\rho).
\]
取 \(0\le\chi\le1\) 平滑，等于一于 \(B_{1/8}\)，支撑在 \(B_{1/4}\)。省略 \(w,q,J\) 的时间 \(-h\)，写
\[
 Y=\int\chi^2 w^2\rho,\qquad D_w=\int\chi^2|\nabla w|^2\rho,\qquad
 I=\int |\nabla\rho|^2/\rho .
\]
伴随引理给 \(\int_0^{T_0} I\le C\log(e/d)/\epsilon\) 及 \(\sup_{h,|y|\ge1/8}\rho\le C e^{-c/\epsilon}\)，后者对任意小 \(d\) 一致。

先对 \(h>0\) 求导，再取 \(h\downarrow0\) 的起点极限。由 (V4) 有
\[
 \begin{split}
 \frac{dY}{dh}={}&2\epsilon D_w-2\int\chi^2 w\,\partial_2J\,\rho\\
  &+\int(-q\cdot\nabla\chi^2+\epsilon\Delta\chi^2)w^2\rho
       +4\epsilon\int w\,\nabla\chi^2\cdot\nabla w\,\rho .
 \end{split}\tag{V8}
\]
正的梯度平方来自时间反向。最后一项吸收至多 \(\epsilon D_w/2\)，剩余与前一项一起由 \(C(1+D(-h))e^{-c/\epsilon}/\epsilon\) 控制，使用 (V6)。源项沿 \(y_2\) 分部积分。用 \(|J|\le C\epsilon^2\)，三类项依次至多
\[
 C\epsilon^2\sqrt{D_w},\qquad C\epsilon^2\sqrt Y,\qquad
 C\epsilon^2\sqrt{YI}.
\]
故有非负 \(E(h)\) 满足
\[
    \frac{dY}{dh}+C Y+E(h)\ge c\epsilon D_w,\qquad
    \int_0^{T_0}E\,dh\le C\left(1+\epsilon^3\log(e/d)\right).
    \tag{V9}
\]
其中只用了源本身的幅度，没假设源的轴向导数小。

另一方面，仍从 \(w=x^{-1}(\partial_2 b_1-\partial_1 b_2)\) 出发，分部积分一次，导数分别落在 \(w\)、\(\chi^2/x\)、\(\rho\) 上，得到
\[
          Y\le C m(-h)
          \left(\sqrt{D_w}+\sqrt Y+\sqrt{Y I}\right).
          \tag{V10}
\]
这一步使用同一真实速度和真实涡量。对高源标签不能直接写 (V10)。

## 4. 用速度适中的时刻消去未知入口

令 \(P(h)=e^{Ch}Y(h)+\int_0^h e^{Cv}E(v)\,dv\)。由 (V9) 有 \(P'\ge c\epsilon D_w\)。若 \(Y(0)\le2\int_0^{T_0}e^{Cv}E(v)\,dv\)，所需上界已成立。否则 \(Y\le P\le2e^{CT_0}Y\)，因为 \(P\ge P(0)=Y(0)\)。

集合 \(H=\{h\in[0,T_0]:m(-h)\le2\}\) 的长度至少 \(T_0/2\)，只用 (V3)。由 (V10) 平方，在 \(H\) 上有 \(1\le C[D_w/P^2+(1+I)/P]\)。于是
\[
 \frac{T_0}{2}
 \le C\int_0^{T_0}\left(\frac{P'}{\epsilon P^2}
                       +\frac{1+I}{P}\right)dh
 \le\frac{C\log(e/d)}{\epsilon Y(0)} .
\]
两种情形都给出 \(Y(0)\le C\log(e/d)/\epsilon\)。初始密度在 \(B_d\) 上的下界给出同样的 \(w^2\) 圆盘平均界。按 (V4) 换回物理量即为 (V2)。

若只使用 (V6)，直接缩小圆盘会损失 \(d^{-2}\)。本证明把这项损失改为 \(\log(e/d)\)。代价是平均区域必须落在受控的外环局部，且需要 (V4) 的速度与旋度关系、局部环量上界及整个回看时段。
