# 用同半径的净功缩小反向功重复使用的范围

接[原功预算稿](budget.md)。那里先把 \(U_+\) 在全空间逐点取出。现在利用[回落稿 (4)](proof.md) 中的 \(\chi\) 只依赖半径和时间，先沿轴相减。保持原接收选择，尤其不在 Hodge 核内重新取正部。以下和[全前缀稿](returns.md) 并行使用时，应各自构造时间函数及删集，最后可以取两个原功上界的较小者。

## 1. 同格上界中可单独留下的一份余额

在每个 \((t,r)\) 上，先记
\[
        i=\int U_-\Pi\,dz,\qquad o=\int U_+\Pi\,dz .
\]
沿用[同格稿 (4)–(9)](../signed-low-rate-cells-20261225/proof.md) 的固定平移、轴向格 \(j\)、旧 \(g,q,H_j,I,\Delta_I\) 和 \(\alpha=c=1/4\)。此处 \(g,q\) 仅指同格稿的空间量。令
\[
 \begin{split}
 L_*&=\int(g\Pi/r^2-\alpha|\partial_z W|^2)dz,\\
 B_*&=\sum_j\left[
       \int_{H_j}q\Pi\,dz+\sum_{I\subset j}[\Delta_I]_+
               +\frac c r\big(\Pi(z_{j,-})+\Pi(z_{j,+})\big)\right],\\
 S_*&=B_*-L_*,\qquad \sigma_*=\min\{o,S_*\}.
 \end{split}                                                     \tag{1}
\]
\(z_{j,\pm}\) 是该轴向格的两端。取 (9) 及后续删除**以前**的全部候选区间。由[原恒等式 (L2)](../outer-return-rigidity-20261225/ledger.md)，\(S_*\) 是各格内候选区间外的余项、区间负余额及格端点绝对上界与原带符号边界之差的合计，各项非负。旧边界项原本就是按 \(c\) 乘两端上界估计，再选同一平移。这里读取这个上界和带符号边界之差，没有额外提高原来的边界预算。

因此 \(B_*\ge0,\ S_*\ge0\)。旧稿 \(g\le rv-1/2,\ v\le-u^r\) 给 \(L_*\le i-o\)。从而
\[
     (o-i)_+\le \sigma_*\le o,\qquad
           i-o+\sigma_*=\min\{i,\ i-o+B_*-L_*\}\ge0.              \tag{2}
\]
把[旧未使用额 (B9)](../receiver-turnover-20261226/balance.md) 的被积量记为 \(f_{\rm free}(t,r)\)，相对于 \(r\,dr\,dt\)。按其定义和 (L2)，
\(0\le f_{\rm free}\le o\) 且 \(f_{\rm free}\le S_*\)，故 \(f_{\rm free}\le\sigma_*\)。这是同一差额的更大子量，不把两个子量相加。

写 \(\Sigma=\int_a^T\int_0^\infty \sigma_*\,r\,dr\,dt\)。从 \(L_*\le B_*-\sigma_*\) 开始，原有的边界、区间删除和 \(H_j\) 正项估计都继续作用于同一 \(B_*\)。由[同格稿 §6 的严格余量](../signed-low-rate-cells-20261225/proof.md) 按原来的报告列得到
\[
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
   \ge\tfrac7{64} S+\tfrac13\mathcal G+\mathcal L_0+\Sigma,\qquad
          \mathfrak R_{\rm free}\le\Sigma\le\mathfrak R .          \tag{3}
\]
这一步直接替换 (B9) 的推导。后续不再次减去原来的未使用额。

## 2. 只向真实核输入要求向内份额

把[原功稿 (1)](budget.md) 用到的逐点常数单列为 \(C_m\)。对原接收密度 \(m_{t,R,k}\)（\(k\) 是原时间格），定义
\[
  a_*(t,r)=\frac1{C_m\kappa}
        \sum_{(R,I)\in\mathcal E}\mathbf1_{I\cap\mathcal J_R}(t)
                   \sum_k \int R^2|m_{t,R,k}(r,z)|^2\,dz .
\]
此处 \(I\) 在 \(\mathcal E\) 中为细时间格，与 (1) 的轴向区间不同。尚未作未来最小值删除。可取与原功稿相同的固定常数，使 \(0\le a_*\le i\)。确实，在实际支撑上 \(U_-\ge b_0/(2\kappa R^2)\)，
\(\sum_k R^2 |m_{t,R,k}|^2\le C\Pi/R^2\)。每时每个 \(r\) 只在一个原接收环内。此定义直接计核前输入的平方，核行列常数在最后另计。

置
\[
  \omega_*=(a_*-i+o-\sigma_*)_+,\quad a_{\rm paid}=a_*-\omega_*,
      \qquad \Omega=\int_a^T\!\int_0^\infty\omega_*\, r\,dr\,dt .
\]
由 (2) 有
\[
 \begin{split}
  &0\le a_{\rm paid}=\min\{a_*,i-o+\sigma_*\}\le i-o+\sigma_*,\\
  &0\le\omega_*\le\min\{a_*,\,o-\sigma_*,\,(a_*-B_*)_+\},\\
  &\Sigma+\Omega\le\mathfrak R,\qquad \Omega\le\mathfrak R_{\rm rest}.
 \end{split}                                                       \tag{4}
\]
第二行的最后一项由 \(i-o+\sigma_*\ge\min(i,B_*)\) 得到。若 \(a_*=0\)，或原同格正项与边界上界 \(B_*\) 已覆盖 \(a_*\)，或其他向内功 \(i-a_*\) 已足以配掉 \(o-\sigma_*\)，则该时刻该半径的 \(\omega_*=0\)。这三种情形都不要求 \(o=0\)。增大 \(C_m\) 会降低 \(a_*\)，但同时会按 \(\sqrt{C_m}\) 增大最终核常数，不能免费缩小缺额。 还有一个等价的定位公式。因 \(a_*\le i\)，
\[
 \omega_*=\big(a_*-B_*-(i-o-L_*)\big)_+,\qquad
 i-o-L_*\ge\int\left(\frac{\Pi}{2r^2}+
                      \tfrac14|\partial_z W|^2\right)dz .
\]
最后一步用同格稿 \(g\le rv-1/2\) 与 \(v\le -u^r\)。这里只把它们当成识别 \(\omega_*=0\) 的条件，没有另外扣除这些费用。

## 3. 代入同一时间证明

对于[全前缀稿 §2](returns.md) 中同一分段内的任意起点，\(a_{\rm paid}>0\) 的半径都在活跃环，故该处 \(\chi\ge4\)，其他位置 \(\chi\ge0\)。按同半径先沿 \(z\) 积分，
\[
 \int\chi(U_--U_+)\Pi\,dz
    =\chi(i-o)\ge\chi(a_{\rm paid}-\sigma_*)
                    \ge4a_{\rm paid}-\tfrac{17}3\sigma_* .
\]
因此在[回落稿 (4)](proof.md) 仍保留原漂移符号时插入上式。配方及以后的时间论证逐式适用，取
\[
 A(t)=\int a_{\rm paid}(t,r)\,r\,dr,\qquad
 d(t)=\tfrac{17}3\int\sigma_*(t,r)\,r\,dr+27G_r'(t)+4G_z'(t).
\]
二者固定后都不随启动时刻而变。新 \(H,h,m,K\) 仍满足全前缀稿 (3)–(9)，尤其其新删集与出生无关。在保留时间集合中加回一次 \(\omega_*\)，其积分至多 \(\Omega\)。由 \(a_*\) 的定义与[原功稿 §2](budget.md) 的同一核常数 \(x=C_{\rm op}\delta e^\Lambda\)，
\[
 \boxed{\quad |P|\le x\sqrt{G_z\left(\tfrac{17}9\Sigma+\Omega+
                              9G_r+\tfrac43G_z\right)}+o(B).\quad} \tag{5}
\]
因 (4)，这个版本至多与原功稿 (2) 同样大。尤其原先整笔 \(\mathfrak R_{\rm rest}\) 的位置只剩支撑受限的 \(\Omega\)。由原功稿 §4 同样的 \(\theta,\Delta,b_G,b_R\)，置 \(b_\Omega=x/(2\sqrt{\Delta})\)。代入 (3) 得
\[
 \begin{split}
 \mathfrak W(E_{\rm hi})+\mathfrak D_{\rm lo}
 \ge{}&\tfrac7{64}S+\mathcal L_0+|P|+
              (\tfrac13-b_G)\mathcal G\\
      &+(1-b_R)\Sigma-b_\Omega\Omega-o(B).
 \end{split}                                                       \tag{6}
\]
仍须核实 \(x\) 与剩余系数、左侧覆盖和 \(\Omega\) 的量级。下一项优先针对 \(\omega_*>0\) 的实际支撑检查同一时刻、同一半径的接收和同格净余额。不能把两次访问时的区间正余额默认扩展到整个中间时段，也不能将近处没有向外速度推广为轴向整条直线上没有反向功。
