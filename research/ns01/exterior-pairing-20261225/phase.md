# 外侧旋流在轴向两边怎样配对

接[主稿](proof.md)。固定原接收选择 \(0\le a_\xi\le1\)，取 \(w=w_O,w_H\) 或两者之和。三种情形均有 \(0\le w\le C\Pi_t\)。以下用
\[
                   P(w)=\mathcal I(a_\xi wY_{\mathcal F}) .
\]
若要与轴向耗散比较，使用总和一次。分开使用时只问某项能否达到 \(cB\)。全篇将物理测度写为 \(d\mu=r\,dr\,dz\)。

## 1. 核的轴向反射差

固定 \(t,R\) 和时间格 \(j\)。[入口选取 §1–2](../entry-and-recent-swirl-20261225/windows.md) 保证若格起点为 \(b_j\)，则 \(b_j\le t\le b_j+2l_R\)，所以固定 \(t,R\) 至多三格。入口 \(s_j\) 和时间权 \(\psi_j(v)\) 已经共用。令
\[
 m_{t,R,j}(r,z)d\mu=\sqrt{V(t)}
      \,{\rm proj}_{r,z}\big(\mathbf1_{R,j}\,a_\xi w\,d\lambda_t^0(\xi)\big).
\]
这是包含选择、覆盖、接收集和四次权的密度。由[主稿 §2](proof.md) 的覆盖和环量界，
\[
  0\le m_{t,R,j}\le C\sqrt{V(t)}\Pi_t\mathbf1_{R\le r<2R},\qquad
  \sum_{R,j}\int R^2\|m_{t,R,j}\|_{2,\mu}^2dt\le C\kappa B .          \tag{9}
\]
将所有接收先合成一个有符号函数 \(g=g_{t,R,j}\)。对涡量的终点 \(Y=(p,y)\)，令 \(d^2=(r-p)^2+(z-y)^2\)，用[差核 (K1)–(K2)](../intermediate-ring-bound-20261225/ring.md)，
\[
 \begin{split}
 k(r,z;p,y)&=-\frac{3(y-z)p}{2\pi}
 \big[\chi(d/h_0)-\chi(d/h_2)\big]
 \int_0^\pi\frac{\sin^2\theta\,d\theta}{(d^2+2rp(1-\cos\theta))^{5/2}},\\
 h_0&=r\sqrt\kappa/\mathcal L,\qquad h_2=\delta r,\qquad
 g(p,y)=\int k(r,z;p,y)m(r,z)d\mu .
 \end{split}
\]
从二维有效核到这里除以了 \(p^2\)，一次换物理测度，一次换[上游 (T2)](../outward-source-return-20261225/transfer.md) 的传播变量。因 \(\chi\) 非增，\(h_0<h_2\)，故
\[
 \boxed{\quad g(p,y)=
 \int_R^{2R}r\,dr\int_0^\infty |k(r,y-u;p,y)|
             \big[m(r,y-u)-m(r,y+u)\big]du .\quad}                  \tag{10}
\]
一个正的到达涡量对较小 \(z\) 一侧提供正读数，对较大 \(z\) 一侧提供负读数。两侧接收密度镜像相等就抵消。这里必须比较实际密度。即便 \(f\) 自身对称，选择正部、截取轴段或区分两种来源都可能打破对称性。

## 2. 哪些轴向频率还可能工作

用酉归一化的轴向 Fourier 变换，\(\zeta\) 为频率。对 \(x=R|\zeta|>0\) 有
\[
  \|\widehat g(\cdot,\zeta)\|_{L^2(p\,dp)}
     \le C\min\{\delta^2 x,\delta,\mathcal L/x\}
                         \|\widehat m(\cdot,\zeta)\|_{L^2(r\,dr)} . \tag{11}
\]
零频率处算子为零。确实，\(k\) 对 \(y-z\) 为奇函数，支撑在 \(h_0\le d\le 4\delta R\)，\(R/2<p<3R\)，且
\[
               |k|\le C/(R^2 d),\qquad |\partial_z k|\le C/(R^2d^2).
\]
导数界由 (K2) 和两截断的导数支撑得到。对固定频率的径向积分核，分别取绝对积分、在振荡因子中减一、或沿轴分部积分。以 \(r\,dr\) 和 \(p\,dp\) 分别估计行列和，至多为
\[
   \frac C R\int_0^{4\delta R}du,\qquad
   \frac{C|\zeta|}R\int_0^{4\delta R}u\,du,\qquad
   \frac C{R|\zeta|}\int_{R\sqrt\kappa/\mathcal L}^{4\delta R}\frac{du}u .
\]
两侧用同样的环带比较，Schur 估计给 (11)。

令 \(\mathsf P_R\) 为轴向正交投影到
\(\kappa^\sigma\le R|\zeta|\le\kappa^{-\sigma}\)。
令 \(m^b=\mathsf P_R m,\ g^b=\mathsf P_R g\)，由轴向平移不变性有 \(g^b=k m^b\)，此处 \(k\) 表示积分算子。所有选择均在投影前完成。由 (9)–(11)、Plancherel 和输出半径有界重叠，
\[
 \begin{split}
 J_{\rm err}&=\int\left\|p\sum_{R,j}|g-g^b|\right\|_{2,\mu}^2dt
                        \le C\mathcal L^2\kappa^{2\sigma}\kappa B,\\
 J_b&=\int\left\|p\sum_{R,j}|g^b|\right\|_{2,\mu}^2dt
              \le C\delta^2\sum_{R,j}\int R^2\|m^b\|_{2,\mu}^2dt
              \le C\delta^2\kappa B .
 \end{split}
\]
给 \(P(w)\) 的传播输入换成 \(g^b\)，所得有符号积分记为 \(P_b\)。由[主稿 (2) 的证明](proof.md)，接收合并后可对终端差取绝对值，
\[
       |P(w)-P_b|\le\kappa^{-1/2-o(1)}\sqrt{G_z^W J_{\rm err}}
                   \le\kappa^{\sigma-o(1)}B .                     \tag{12}
\]
同样 \(|P_b|\le\kappa^{-1/2-o(1)}\sqrt{G_z^W J_b}\)。因此若 \(P(w)\ge cB\)，对任意固定 \(\alpha>0\) 充分晚时均须有
\[
                 \sum_{R,j}\int R^2\|m^b\|_{2,\mu}^2dt
                             \ge \kappa^{1+\alpha}B .
\]
这是**带权接收分布**的频率条件，不能直接归于未筛选的旋流。投影也不保持正性。若将选择 \(a_\xi\) 搬到投影之后，(12) 的证明失去依据。

## 3. 先合并回访，再在源的两端相减

令 \(X=(r',z')\)，在每个 \(R\) 上暂不加源的幅度门。用 (1) 及其上游四项路径检验，定义返回到出生点的有符号响应
\[
 \begin{split}
 A_R(v,X)&=\frac1{r'}\sum_j\int_v^T
      \mathbf1_{\{q_{N(R)}\le v\le s_j,\ r'<\kappa^{1/3}\mathcal L R\}}
       \psi_j(v)\sqrt{V(v)/V(t)}\\
 &\hspace{17mm}\cdot
    \mathbb E_{v,X}\!\left[\mathbf1_{\mathcal F}e^{I-Q}
                                  g^b_{t,R,j}(X_t)\right]dt,\\
 A_{\rm abs}&=\sum_R|A_R|,\qquad
 \lambda_R(v,r')=L_{N(R)}r'^2/\sqrt{V(v)},\qquad
 A^\lambda(v,X)=\sum_{R:\lambda_R(v,r')<\lambda}A_R(v,X).
 \end{split}                                                       \tag{13}
\]
这里路径指标沿用原来的公式，即使未通过幅度门也可评价。路径检验中的 \(R_t\) 是速度核终点的半径。固定 \(t,R,j\) 后没有额外依赖某个具体接收点的路径筛选，核支撑已在 \(g\) 内。调用[上游 (T2)–(T4)](../outward-source-return-20261225/transfer.md)，(1) 的指数上界不依源的幅度门，故
\[
 \|A_{\rm abs}\|_{L^2(dv\,d\mu)}^2
      \le\kappa^{-1-o(1)}J_b\le\kappa^{-o(1)}B,\qquad
 P_b=\int_a^T\int\partial_zW(v,X)\,A^{W(v,X)}(v,X)d\mu\,dv .       \tag{14}
\]
特别地，幅度门由 \(W>\lambda_R\) 精确放回，不能在不同 \(R\) 上先对同一 \(\partial_zW\) 各用一份耗散。

固定 \(v,r'\)，对几乎所有 \(\lambda>0\)，将 \(\{z': W(v,r',z')>\lambda\}\) 分为开区间 \((z_-,z_+)\)。这里用的是源的轴向坐标，和接收配对中的轴段端点分开。记
\[
 h_\pm=|\partial_zW(v,r',z_\pm)|,\qquad
 \Delta A=A^\lambda(v,r',z_-)-A^\lambda(v,r',z_+),\qquad
 d\vartheta=r'dr'\,dv\,d\lambda .
\]
一维换元给出
\[
 \boxed{\quad
   P_b=\int\sum_{(z_-,z_+)}\Delta A\,d\vartheta,\qquad
   G_z^W=\int\sum_{(z_-,z_+)}(h_-+h_+)\,d\vartheta .\quad}          \tag{15}
\]
确实，\(W\) 沿轴趋零，正的常规水平具有有界超水平集，左端上升、右端下降。在导数非零的各个开区间上作单调换元，临界值集长度为零。后一事实也可在每个紧段将零导数集放入 \(|\partial_z W|<\varepsilon\) 的开集，按连通分支估计像的总长度，再令 \(\varepsilon\to0\)。所有端点评价按换元中几乎处处的代表理解。由 (14) 和 Cauchy–Schwarz，有符号积分绝对收敛，无需对路径筛选或 \(A^\lambda\) 求空间导数。

## 4. 真正可以对照原轴向耗散的量

令 \(H=h_-+h_+\)，定义
\[
 D_+^2=\int\sum\frac{(\Delta A)_+^2}{H}\,d\vartheta .
\]
只在常规水平求和。则
\[
          P_b\le \sqrt{G_z^W}\,D_+,\qquad
 D_+^2\le \|A_{\rm abs}\|_{L^2(dv\,d\mu)}^2\le\kappa^{-o(1)}B .      \tag{16}
\]
第一步用 (15)。第二步可精确分出一个非负量。记 \(a_\pm=A^\lambda(v,r',z_\pm)\)，则
\[
 \frac{a_-^2}{h_-}+\frac{a_+^2}{h_+}
    -\frac{(\Delta A)_+^2}{H}
   =\frac{(h_+a_-+h_-a_+)^2}{h_-h_+H}
        +\frac{(\Delta A)_-^2}{H}.
\]
左边前两项按 (15) 同样换元，合计为
\(\int_{\partial_z W\ne0}|A^{W}|^2d\mu\,dv\)。响应在两端相同的部分自动剔除，反号差也无助于正功。若仅取满足
\[
      (\Delta A)_+\le\kappa^\sigma
           (A_{\rm abs}(v,r',z_-)+A_{\rm abs}(v,r',z_+))
\]
的区间，其正贡献至多 \(\kappa^{\sigma-o(1)} B\)，对上述两个非负端点上界用同一加权平方估计即得。于是 \(P(w)\ge cB\) 时，即使删去这些弱正差，剩余的 \(D_+^2\) 仍至少为 \(c'B\)。

再令 \(\lambda_0>0\) 为拟对照的梯度系数。由 (15) 直接配方，
\[
 P_b-\lambda_0 G_z^W
 =\frac{D_+^2}{4\lambda_0}
 -\int\sum\left[
       \lambda_0\left(\sqrt H-\frac{(\Delta A)_+}{2\lambda_0\sqrt H}\right)^2
              +(\Delta A)_-\right]d\vartheta .                    \tag{17}
\]
(17) 仅作一次比较。是否还有可用的 \(\lambda_0 G_z^W\)，要在原前缀不等式里核算，不能将已经扣过的轴向项再用一次。(12) 的误差还要带回。现在的 (16) 允许 \(D_+^2\) 达到 \(B\) 量级，尚未得到吸收。下一项应直接检验 (13) 由同一真实漂移返回的两端响应，能否反复提供与 \(H\) 匹配的正差。仅把两端单独取绝对值会退回旧上界。
