# 两端共同到达的部分会消去多少

沿用[主稿](proof.md) 中保留下来的端点对。只在这里比较两端的原始传播，所有路径筛选都放回。\(Y=(p,y)\) 是子午面终点，并非实际接收位置。结论在端点换元的几乎处处意义下成立。

## 1. 用同一把尺度计算两端读数

固定 \(v,r',\lambda,z_\pm\) 和一档 \(R\)。两端起点 \(X_\pm=(r',z_\pm)\)。对每个 \(t\) 令
\[
 \begin{split}
 \nu_\pm(dY)&=\mathbb E_{v,X_\pm}\left[
          \mathbf1_{\mathcal P}\mathbf1_{E\le K}
               e^{I-Q-K/4}\,\mathbf1_{\{X_t\in dY\}}\right],\\
 G_{t,R,j}(Y)&=R^4\sqrt{V(t)}\,g_{t,R,j}(Y),\\
 b_{t,R,j}&=\int G_{t,R,j}\,d(\nu_--\nu_+).
 \end{split}                                                       \tag{O1}
\]
\(b_{t,R,j}\) 仅表示这一次的有符号读数差。由于 \(I-Q\le E/4\)，两测度质量均至多一。这里在整个子午面评价四项路径条件，不将终点径向支撑另作硬切。若原条件中对 \(\ell=\log(R_t/r')\) 的表达式在支撑之外没有定义，统一取不通过。核在该处为零。由[传播稿 §1](transport.md)
\[
     \|G_{t,R,j}\|_\infty\le C,\qquad
     {\rm Lip}(G_{t,R,j})\le C\mathcal L/R .                     \tag{O2}
\]
\(\nu_\pm\) 随 \(v,r',z_\pm,t\) 和筛选变化。两端使用同一归一化，绝不分别除以各自的存活质量。

用 (T1) 展开真实响应，
\[
 r'^3\sqrt{V(v)}\,\Delta A
 = e^{K/4}\sum_{\lambda_R<\lambda}\left(\frac{r'}R\right)^2
   \int_v^T\sum_j c_{R,j}(v,r',t)\frac{V(v)}{V(t)}
                            b_{t,R,j}\frac{dt}{R^2}.             \tag{O3}
\]
这是有符号等式。只有满足 (T3) 的档在右边有非零贡献。若满足[主稿 (2)](proof.md)，则左边大于
\(\kappa^\theta\gamma^2\ge\kappa^{3/2+3\theta}\)。每项非零系数满足
\[
 e^{K/4}(r'/R)^2 V(v)/V(t)\le\kappa^{3/2-o(1)} .
\]
满足 (T3) 的档数至多 \(C\mathcal L\)。因此充分晚时，某个通过源水平门的 \(R\) 必有
\[
     \int_v^T\sum_j c_{R,j}(v,r',t)(b_{t,R,j})_+\frac{dt}{R^2}
                                      \ge\kappa^{4\theta}.        \tag{O4}
\]
此处取各次正部只为从总和正差推出必要条件。原功仍按 (O3) 计算。

实际时间范围长至多 \(3DR^2\)，每时刻至多三格，且 \(|b_{t,R,j}|\le2C\)。满足 \(b_{t,R,j}<\kappa^{5\theta}\) 的项对 (O4) 左边至多给 \(9D\kappa^{5\theta}=o(\kappa^{4\theta})\)。于是
\[
 \left|\left\{ t:\ \exists j,\ c_{R,j}>0,\quad b_{t,R,j}
                                      \ge\kappa^{5\theta}\right\}\right|
                               \ge \kappa^{5\theta}R^2 .          \tag{O5}
\]
集合允许不连通，取出的档可随端点对改变。这个测度下界不承诺一个连续时间窗，也没有将同一接收对不同出生重复计时。

## 2. 即使尽量配对仍需留下的差

对每个 (O5) 中的时刻和合格的 \(j\)，记 \(m_\pm=\nu_\pm(\mathbb R_+\times\mathbb R)\)。取任意非负联合测度 \(\pi\)，两个边缘分别不超过 \(\nu_-,\nu_+\)，总质量为 \(\min(m_-,m_+)\)。它总是存在，例如把较大的一份等比例缩小再取归一化乘积，零质量情形取零。对 \(0<\delta_1<1\)，由 (O2) 对配上的部分逐点相减，得
\[
 \kappa^{5\theta}\le b_{t,R,j}
 \le C|m_--m_+|+C\mathcal L\delta_1+
                     2C\,\pi\{|Y_--Y_+|\ge\delta_1 R\} .          \tag{O6}
\]
故取 \(\delta_1=\kappa^{6\theta}\)，充分晚时，必有
\[
 \boxed{\quad |m_--m_+|\ge\kappa^{6\theta}
   \quad\text{或}\quad
   \forall\pi,\quad\pi\{|Y_--Y_+|\ge\kappa^{6\theta}R\}
                          \ge\kappa^{6\theta} .\quad}             \tag{O7}
\]
特别地，若两端分布有公共部分，可以先将它对角配对，在 (O6) 中精确消去。哪怕分布不完全相同，只要能以很小位移配上，也不能维持 (O5) 的读数。反过来，仅有总权差或者空间距离还不能保证所需符号。

## 3. 在同一布朗运动下看清分离的代价

把两个三维起点放在相同方位，用同一布朗运动和真实 \(b\) 运行。令 \(F_\pm=\{\mathcal P,\ E\le K\}\) 为各自路径通过事件，\(\chi_\pm=\mathbf1_{F_\pm}e^{I_\pm-Q_\pm-K/4}\)，\(q=\min(\chi_-,\chi_+)\)，\(G_\pm=G_{t,R,j}(Y_\pm)\)。不要求两端有共同的通过事件。由代数恒等式
\[
 b_{t,R,j}=\mathbb E\big[q(G_--G_+)
             +(\chi_--q)G_--(\chi_+-q)G_+\big] .                  \tag{O8}
\]
令
\[
 \begin{split}
 J_1&=\mathbb E[\mathbf1_{F_-\triangle F_+}|\chi_--\chi_+|],\\
 J_2&=\mathbb E[\mathbf1_{F_-\cap F_+}|\chi_--\chi_+|],\\
 J_3&=\mathbb E[q\,\mathbf1_{\{|Y_--Y_+|\ge\kappa^{6\theta}R\}}] .
 \end{split}
\]
同 (O6) 可得 \(b_{t,R,j}\le C(J_1+J_2+2J_3)+C\mathcal L\kappa^{6\theta}\)。所以在 (O5) 所选的每个读数中，至少有一项达到 \(\kappa^{6\theta}\)。第一项允许只在一端发生硬筛选，第二项记录都通过却仍有权差的情形。第三项需要两条真实路径在同一噪声下分离。(O7) 讨论终点测度所有最大质量配对，(O8) 固定一对运动的共同噪声，权重不相等时的剩余质量也可能在其他配对中重新配上，不能将两组下界相加。

若 \(J_3\ge\kappa^{6\theta}\)，相应事件在原共同布朗运动下的概率至少为 \(\kappa^{6\theta}\)。令 \(\mathcal X^\pm_w\) 为三维位置，\(D_w=\mathcal X^-_w-\mathcal X^+_w\)。正规前缀上同噪声使差满足常微分方程，初始距离为 \(d>0\)，沿有限路径邻域的空间光滑性保证不相撞。三维距离不小于子午面距离，故在上述分离事件上
\[
 \boxed{\quad
 \int_v^t
 \frac{D_w\cdot(b(w,\mathcal X^-_w)-b(w,\mathcal X^+_w))}{|D_w|^2}dw
 =\log\frac{|D_t|}{d}
       \ge (1-7\theta-o(1))L .\quad}                             \tag{O9}
\]
这里用 \(d\le\kappa^{-\theta}r'\) 及 \(r'/R=\kappa^{1+o(1)}\)。该式测量两条轨道间的相对伸长。即使只有径向距离被放大，也可能满足 (O9)。没有推出轴向导数必须沿单一路径取正，更没有将伸长积分改记成一份独立的能量耗散。

## 4. 原四项路径检验的单侧落选能否独自解释结果

还能要求同一批重要读数在暂时放宽 \(\mathcal P\) 后依然有正差。下面始终保留原来的 \(E\le K\) 和 (T3) 半径档。记 \(\bar b_{t,R,j}\) 为在 (O1) 中仅移除 \(\mathcal P\) 所得的差，定义
\[
 l_{t,R,j}=\sum_{\pm}\mathbb E_{v,X_\pm}
 \left[\mathbf1_{\mathcal P^c}\mathbf1_{E\le K}
        e^{I-Q-K/4}|G_{t,R,j}(X_t)|\right],\qquad
 |b_{t,R,j}-\bar b_{t,R,j}|\le l_{t,R,j}.
\]
在 (O3) 右边限于 (T3)，将 \(b_{t,R,j}\) 换成 \(l_{t,R,j}\) 再除以 \(r'^3\sqrt{V(v)}\)，记为 \(J_{\rm old}\)。由[传播稿 (T4)](transport.md) 证明中先取绝对值的包络和[端点稿 (E1)](edges.md)
\[
        \int\sum J_{\rm old}\,d\vartheta\le C B/\mathcal L .
\]
(T3) 在此不可省略。(O3) 的实际非零项全部在 (T3) 中，但恢复先前被删的路径时不能无界扩大半径范围。

从 \(\mathcal C_\theta\) 再舍去 \(J_{\rm old}>\Delta A/2\) 的端点对，损失正差至多 \(2CB/\mathcal L\)。余下端点对可用 \(b_{t,R,j}-l_{t,R,j}\) 代替 (O3) 右边的读数差，合计至少保留原来一半。重复 (O4)–(O5)，可在同一档、同一批时刻和格中要求
\[
             b_{t,R,j}\ge\kappa^{5\theta},\qquad
             \bar b_{t,R,j}\ge\kappa^{5\theta}.
\]
因此 (O7) 和 (O8) 的必要条件也适用于只检查 \(E\le K\) 的两份放宽测度。此时 \(J_1\) 只剩向外速度平方上限的单侧跨越。两次判别落入的情形可以不同，仍然只计算一次实际正功。这一步没有控制临界上限 \(K\) 本身的跨越代价。
