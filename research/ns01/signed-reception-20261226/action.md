# 强收缩、轴向错位和首达前后的反射差

2026-12-26 · NS-01 · [摘要](README.md) · [首达分解](crossing.md) · [前缀检验](prefix.md)

## 1. 两段要分别有差异

用[首达稿](crossing.md) 的一对实际区间和移动中线 \(m\)。在 \(z'=2m(u)-z\) 处作反射，定义
\[
 \Delta_m(u,r,z)=
     \big(v(u,r,z)-v(u,r,z'),\ b(u,r,z)+b(u,r,z')-2m'(u)\big).
\]
径向公共项 \(-1/r\) 抵消。\(|\Delta_m|^2\) 反射不变。用每条路径的真实速度定义
\[
 \begin{split}
 E_{\rm pre}&=\tfrac18\sum_{i=L,R}
    \mathbb E_i\int_s^{\tau\wedge t\wedge\zeta}|\Delta_m(u,R_u,Z_u)|^2du,\\
 E_{\rm post}&=\tfrac18\sum_{i=L,R}
    \mathbb E_i\left[\mathbf1_{\tau<t\wedge\zeta}
             \int_{\tau}^{t\wedge\zeta}|\Delta_m(u,R_u,Z_u)|^2du\right].
 \end{split}
\]
对这一区间对，两段在每条路径上不交。它们是反射差的路径积分，不是全场黏性耗散，跨不同区间对也不自动互斥。则
\[
   \boxed{\quad A\le E_{\rm pre},\qquad D_1\le2E_{\rm post},
       \qquad m_+\le\sqrt{2 E_{\rm pre} E_{\rm post}}
                          \le(E_{\rm pre}+E_{\rm post})/\sqrt2 .\quad} \tag{7}
\]
因两项不平衡相乘，单靠首达后很大的偏移并不能解除首达前的要求。

**概率比较。** 对概率律 \(P,Q\) 和任意可测输出，若其两个输出分布是 \(\alpha,\beta\)，则
\[
  2\int \left|\frac{d(\alpha-\beta)}{d(\alpha+\beta)}\right|^2d(\alpha+\beta)
                 \le {\rm KL}(P\Vert Q)+{\rm KL}(Q\Vert P).
\]
在原空间上由 \((p-q)\log(p/q)\ge2(p-q)^2/(p+q)\) 得到，取输出后用条件 Jensen。允许舍去失败标志的非负贡献。

对于扩散系数 \(\sqrt2\) 的两种同起点漂移，停止前的漂移差为 \(d\)，第一方向的路径相对熵至多为 \(\mathbb E_P\int |d|^2/4\)。这里沿用[上游停止漂移比较](../cross-record-xi/xi-midpoint-local-reflection-budget-20261209/README.md) 的方法。具体在 \(R>\epsilon\) 上先停止，由两漂移相差的布朗控制 \(d/\sqrt2\)，对数密度在 \(P\) 下为均值零的 Itô 积分加 \(\int |d|^2/4\)。固定正规前缀、区间对和 \(C^1\) 中线时差有界，指数鞅满足可积条件。只看停止路径或其可测输出只会减小该界。轴端停止后可用共同的墓地状态。令 \(\epsilon\downarrow0\)，对活着到达的事件，截断前后分布按递增事件限制收敛。对其余事件只记失败，漂移平方积分按停止时刻收敛。由条件平方差的下半连续性（或固定有限分区求和再取上确界）即可放宽。

先在左端出发，将右端律关于 \(m(u)\) 反射到左端，止于首达、终点和杀死三者中最早者。反射把轴向布朗增量变号，漂移差为 \(\Delta_m\)。两律的有效输出正好是 \(\nu_L,\nu_R\)。用上式得 \(A\le E_{\rm pre}\)。再从每个相同的首达点出发，把真实后段与反射后段比较。对只取右侧的输出，两律给 \(p_+,p_-\)，左侧反过来给 \(p_-,p_+\)。只用右侧已给
\[
 \int y^2dp\le \tfrac14
          \mathbb E_{a_*}\int_\tau^{t\wedge\zeta}|\Delta_m|^2du .
\]
对 \(\nu\) 积分并用强 Markov 性得 (7) 的前两式。这里若利用左右两侧同时比较，还可以将 \(2E_{\rm post}\) 改为 \(E_{\rm post}\)。下文给出这个较强版本的具体核对。

**两侧同时使用。** 输出直接记录活着的终端和原侧别。两律的对称相对熵上界为
\(\frac12\mathbb E_{a_*}\int_\tau^{t\wedge\zeta}|\Delta_m|^2du\)。
其下界为 \(2\int y^2dp+2\int(-y)^2dp\)，两侧是同一输出的两个不交部分。因此
\[
 \boxed{\quad D_1\le E_{\rm post},\qquad
           m_+\le\sqrt{E_{\rm pre}E_{\rm post}}
                 \le(E_{\rm pre}+E_{\rm post})/2 .\quad}           \tag{8}
\]
后面只用 (8)，没有把两种比较加起来。

## 2. 一条随真实出生中心移动的中线

从 \(R(s)=\rho,\ Z(s)=z_0\) 出发，解 \(R'=v(u,R,Z),\ Z'=b(u,R,Z)\)，用确定性轨迹，区别于上节的扩散样本。记
\[
 a_0=v(u,R,Z)/R,\quad A_0(u)=R(u)/\rho,\quad
 Q(u)=\int_s^u A_0(v_0)^4dv_0,\qquad
 \sigma^2=Q(t)/A_0(t)^4 .
\]
\(\sigma\) 是参考演化的轴向热长度，采用热时间的平方根约定。上次的[伸缩与反演 (9)–(12)](../axial-cancellation-20261226/affine.md) 对出生中点同样适用。特别地 \(Q(c_j)\le(c_j-s)/16\) 时，轨迹最晚在 \(s+16Q(c_j)\) 前半径减半。此处以区间中点标记强收缩，不能据此推断整个区间每一点都曾减半。可按这个标志把 (4) 分成两组，所有符号式和上界均逐对成立。

令 \(d_z=y_0-Z(t)\)。为同时经过两个中点，取
\[
 m(u)=Z(u)+\frac{A_0(t)^2 d_z}{A_0(u)^2}\frac{Q(u)}{Q(t)} .
\]
把参考轴向速度写成 \(b_0(u,z)=Z'-2a_0(z-Z)\)，则
\[
 \chi=m'-b_0(u,m)=A_0(t)^2d_z\,A_0(u)^2/Q(t),\qquad
                     \int_s^t\chi^2du=d_z^2/\sigma^2.             \tag{9}
\]
这是连接两端时相对该仿射速度的最小平方费用。任意连接曲线都满足 \((A_0^2(m-Z))'=A_0^2\chi\)，故由 Cauchy–Schwarz 得下界，所选曲线取等号。没有宣称它对真实非线性漂移也全局最优。

用 \(B_0=(a_0 r,b_0)\)，定义真实偏差 \(C=B-B_0\) 及
\[
 L_m=(C^r(u,r,z)-C^r(u,r,z'),\ C^z(u,r,z)+C^z(u,r,z')),\qquad
 E_{\rm res}=\tfrac18\sum_{i=L,R}
     \mathbb E_i\int_s^{t\wedge\zeta}|L_m|^2du .
\]
因此 \(\Delta_m=L_m-(0,2\chi)\)，真实费用先相减再平方，保留相互抵消。由 (9) 得
\[
 \sqrt{E_{\rm pre}+E_{\rm post}}
                 \le\sqrt{E_{\rm res}}+|d_z|/\sigma .              \tag{10}
\]
设接收中心跟随物质中心，且真实漂移对这条移动线满足反射对称。此时 \(\Delta_m=0\)，(5) 给 \(\mathfrak p=-N_0\le0\)，即使早期出现非常强的径向收缩。这一符号排除还允许反射对称的非线性形变。若中心并不跟随，则即使仿射模型本身也可能给出正功，见[线性对照](example.md)。

## 3. 与前稿形变余项的关系

对每个区间对直接使用原始真实传播，(5) 已经包含全部形变和终端反演。若要从前稿复核，在[前稿 (4)–(5)](../axial-cancellation-20261226/affine.md) 取未减平均的轴向热核导数，从 \(z_L\) 到 \(z_R\) 积分原子初值，正好得到 \(\delta_{z_L}-\delta_{z_R}\)。每个原子的参考项及真实 Duhamel 差项必须先相加。当前用同一对端点的真实路径直接计算该和，再通过 (9)–(10) 区分中点错位与形变。不能给 (5) 另外加一次参考贡献，或在 (10) 右端两项各自取有利符号。
