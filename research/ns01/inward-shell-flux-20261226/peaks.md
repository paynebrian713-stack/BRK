# 回落费用小的时候，峰值本身必须靠近轴

[重复起落稿 (3)](budget.md) 追踪下降段内的耗散。角向耗散集中尚未说明峰值时旋流四次量的空间分布。本节给出一条独立可检验的峰值定位结论。

沿用[主稿](proof.md) 及[重复起落稿 §1–2](budget.md) 的快涨分支、同一历史、同一端与 \(n=n_*\) 个时刻 \(t_i\)。记 \(\mathcal C(J)=\mathfrak R(J)+3\mathcal G(J)/4\)。对每个 \(i<n\)，在 \([t_i,t_{i+1}]\) 选 \(V\) 的第一个最大值时刻 \(p_i\)。因该区间内已有一次快涨且下一读数仍通过与同一出生的比较，
\[
  t_i<p_i<t_{i+1},\quad V(t_{i+1})< e^{-4}V(p_i).
\]
\(p_i\) 可晚于第一次快涨所在细格。取 \(b_i\) 为 \(p_i\) 后 \(V\) 首次降至 \(e^{-4}V(p_i)\) 的时刻，记 \(E_i=[p_i,b_i]\)，\(\Delta_i=b_i-p_i\)。这些区间互不重叠。

**结论。** 如果 \(\mathcal C(J)<n/128\)，则至少 \(n/2-1\) 个不同的实际峰值满足
\[
 \boxed{\quad
 \int_{r<Y_i}\Pi_{p_i}\,d\mu>\tfrac12,\qquad
 Y_i=\sqrt{48\Delta_i}\le\sqrt{192h/n}\,R,\qquad
 \|\partial_r W(p_i)\|_2^2>\frac1{192\Delta_i}.
 \quad}                                                          \tag{1}
\]
这是对全空间归一化四次量的比例要求。随着报告列前进，\(Y_i/R\le\kappa^{1/2+o(1)}\)。选择 \(p_i\) 用了 \(t_{i+1}\)，结论限于事后历史。没有断言 \(R\) 上接收的那一批粒子都走到了 \(Y_i\)。

## 1. 只看外侧能保留多少四次量

任取 \(Y>0\)，置
\[
  \psi=(Y^4+r^4)^{-1},\qquad w=r^4\psi,\qquad
  \chi=-r^5\psi'=4w^2,\qquad M_Y(t)=\int w f^4d\mu.
\]
复用[接收后稿 (2)–(3)](arrival.md) 的空间分部积分，时间上保留原 \(V(t)\)，得
\[
 M_Y' = V\int\left[
    \chi(U_--U_+)\Pi
     -3w|\nabla W|^2-\frac{4\chi-12w+r\chi'}{r^2}\Pi\right]d\mu.
\]
此处测试函数在外侧也非零。径向截止在 \([K,2K]\) 时新增项由
\(C(\|u\|_\infty/K+K^{-2})V\) 控制，固定正规前缀上趋零，轴端与轴向同前。由 \(rw'=4w(1-w)\)，
\[
 4\chi-12w+r\chi'=w\{6-32(w-3/4)^2\}\le6w,\qquad
              w/r^2\le 1/(2Y^2).
\]
故 \(M_Y'\ge -V(4\mathfrak R'+3\mathcal G'+3/Y^2)\)。在 \(E_i\) 上 \(V\le V(p_i)\)，同时 \(M_Y(b_i)\le e^{-4}V(p_i)\)。积分得
\[
 \int w\Pi_{p_i}\,d\mu\le
               e^{-4}+4\mathcal C(E_i)+3\Delta_i/Y^2 .            \tag{2}
\]
未规定 \(V\) 从峰值到首次回落的中间形状。向内漂移在这个测试里的贡献非负，任意强的向内漂移都不能直接使 \(M_Y\) 快速减少。

## 2. 计数与径向梯度

因 \(\sum_i\Delta_i\le hR^2\)，满足 \(\Delta_i>4hR^2/n\) 的区间少于 \(n/4\)。若 \(\mathcal C(J)<n/128\)，满足 \(\mathcal C(E_i)\ge1/32\) 的也少于 \(n/4\)。在余下至少 \(n/2-1\) 个时刻，取 \(Y=Y_i\)，(2) 右侧至多 \(e^{-4}+1/8+1/16<1/4\)。由于 \(r\ge Y\) 时 \(w\ge1/2\)，得 (1) 的质量下界。

最后取 \(F_Y(r)=\min(r,Y^2/r)\)。它连续，\((rF_Y)'/r=2\mathbf1_{r<Y}\) 几乎处处成立。在 \(d\mu\) 下分部积分，因 \(0\le F_Y\le Y\)，
\[
  \int_{r<Y}\Pi\,d\mu=-\int F_Y W\partial_rW\,d\mu
                            \le Y\|\partial_rW\|_2 .
\]
这给出 (1) 的最后一式。特别地，若大多数实际峰值处都没有足够的近轴质量，\(\mathcal C(J)\) 不能低于 \(n/128\)。

## 3. 高位持续的时间可以直接换回原积分

在 \(E_i\) 上令
\[
  H_i=\{s\in E_i: V(s)\ge V(p_i)/2\},\qquad
        \rho_i=|H_i|/\Delta_i .
\]
此处 \(\rho_i\) 表示时间比例。高位时段允许断开，也无需以单调下降近似真实 \(V\)。有
\[
 \boxed{\quad
 \mathcal C(E_i)\ge\min\left\{\frac1{128},
                 \frac1{256}\log\frac1{1-\rho_i}\right\}
               \ \ge\ \frac{\rho_i}{256},
 \qquad
       \mathcal C(J)\ge\frac1{256}\sum_{i<n}\rho_i .
 \quad}                                                          \tag{3}
\]
为证此式，若 \(\mathcal C(E_i)\ge1/128\) 已足够。其余情形对任意 \(s\in H_i\)，从 \(s\) 到 \(b_i\) 重做 (2)，整个时段仍用 \(V(p_i)\) 作上界。取 \(Y^2=48(b_i-s)\)，则
\[
 \int w\Pi_s\,d\mu
 \le\frac{V(p_i)}{V(s)}\left[e^{-4}+4\mathcal C(E_i)+1/16\right]
 \le2\left(e^{-4}+\tfrac1{32}+\tfrac1{16}\right)<\tfrac14 .
\]
因此每一个这样的 \(s\) 都有
\(\|\partial_r W(s)\|_2^2\ge1/[192(b_i-s)]\)。这次是在整段高位集合上证明了梯度下界。积分后乘 \(3/4\)，得到
\[
 \mathcal C(E_i)\ge\frac1{256}\int_{H_i}\frac{ds}{b_i-s}
             \ge\frac1{256}\log\frac1{1-\rho_i}.
\]
最后一步将给定长度的集合移到区间最左侧，只会减小递增函数的积分。连续性及 \(V(b_i)<V(p_i)/2\) 保证 \(\rho_i<1\)。区间不交，得 (3)。合并不同 \(J\) 时仍按[重复起落稿 §2](budget.md) 的时间重叠约束收费。

**限度。** 若一列这样的历史上 \(\mathcal C(J)=o(n)\)，则对任意固定 \(\eta>0\)，只有 \(o(n)\) 次能有 \(\rho_i\ge\eta\)。也即绝大部分峰值必须在其各自下降段中很早就首次降至一半，此后重回高位的总时长也很短。这里比较的分母是从峰顶到首次降至 \(e^{-4}\) 倍的时间，不是整个 \(J\)。目前未证明真实接收强迫 \(\sum\rho_i\) 与 \(n\) 同阶，未证明局部 \(\mathcal C(J)\) 必为 \(o(n)\)。
