# 在多少个不交时窗里必须补给，跨半径能否得到额外限制

2026-12-26 · NS-01 · [判断](README.md) · [柱内动能 (30)–(36)](supply.md)

## 1. 同一分量族，同一接收

设[原受测子族](slice.md) 中合计权重至少 \(\delta X\) 的分量都有 \(C_0\ge\gamma\lambda,\ \alpha,\chi\le L\)，其中 \(A,\delta,\gamma,L\) 固定。此页不要求 \(\beta\) 有界。以下对其中合计至少 \(\delta X/2\) 的分量成立。只按 \(Z_J\) 计算覆盖，分量内时窗之间不重叠。

取 \(q\le Q=128/\delta\)，最多损失 \(\delta X/4\)。再选固定小量 \(b_*>0\)，可使 \(C_A\sqrt{L b_*}<\gamma/16\)，其中 \(C_A\) 为 (31) 的常数。对任意 \(N_*>1\)，有
\[
 \sum Z_J q(I\cap\{V>N_*\lambda\})\le32X/N_* .                       \tag{37}
\]
由 \(Z_J\le16\lambda^2\ell\)，逐时刻对 \(\lambda<V/N_*\) 的二倍层级求和至多 \(2V/N_*\)。故可取足够大的固定 \(N_*\) 再损失至多 \(\delta X/4\)，使剩下的每一段对任意可测 \(S\subset I\) 都有
\[
        q(S)\le b_*+N_*|S|/\ell .
\]
特别地，存在固定 \(c_*>0\)，凡 \(|S|\le c_*\ell\)，就有 \(\int_S|W_0|\le\gamma\lambda/8\)。这一步避免把全部工作集中在被丢掉的很短时间内。也说明 \(|I|>c_*\ell\)。

## 2. 可以反复要求补给的真实时窗

取[式 (35)–(36)](supply.md) 的合格半径 \(R=\sigma e^x,\ 1\le x\le x_{\max}\)。先固定充分小的 \(\epsilon>0\)，再选充分大的固定 \(K\)，取
\[
             \Delta_R=K R^2(1+x).
\]
由 (30)，\(\Delta_R/\ell\le (K/m_*)\eta(1+x_{\max})=o(1)\) 一致成立。对每个合格半径可选一组长度 \(\Delta_R\) 的两两内部不交时窗 \(I_i=[t_i,t_i+\Delta_R]\subset I\)。其中至少
\[
      c\,\ell/\Delta_R
\]
个同时满足，写 \(D_i=D_R(I_i)\)，
\[
 \boxed{\quad
 \begin{split}
  \int_{I_i} W_0dt&\ge c\lambda\,\Delta_R/\ell,\\
  c\,\mathfrak D\,\Delta_R/\ell
             \ \le D_i&\le C\,\mathfrak D\,\Delta_R/\ell,\\
  \tfrac12D_i\le J_R^B(I_i)&\le\tfrac32D_i .
 \end{split}
 \quad}                                                          \tag{38}
\]
它们合计的原极内圈有符号功至少为 \(\gamma\lambda/2\)。常数允许依赖固定参数，不随半径、分量和报告改变。正功仍由同一原接收读出。这里 \(J_R^B\) 为进入柱内的子午动能对流与子午压力功之和。

**证明。** 把间距 \(\Delta_R\) 的时间网格平移一个周期，所有落在 \(I\) 内的网格点 \(K_R\) 之和的平均为 \(\int_I K_Rdt/\Delta_R\)。由 (34)，选取平移使该和至多 \(C_L\mathfrak D/K\)。保留完整时窗，两端漏掉的总时长至多 \(2\Delta_R\)。在每窗定义
\[
 e_i=K_R(t_i)+K_R(t_i+\Delta_R)+L_R^{\rm abs}(I_i)
       +F_R^{\rm abs}(I_i)+R\int_{I_i}\int|v p_\theta|(t,R,\zeta)d\zeta dt .
\]
由 (32) 有 \(|D_i-J_R^B(I_i)|\le e_i\)。每个网格端点至多计入两次，故
\[
 \sum e_i\le(2C_L/K+2\epsilon+\sqrt{LQ}\eta^2)\mathfrak D .
\]
以下选常数可全部事先只依固定参数完成。

* 去掉 \(e_i>D_i/2\) 的窗。其 \(D_i\) 之和至多 \(2\sum e_i\)。再去掉 \(D_i<c_1\mathfrak D\Delta_R/\ell\) 的窗，至多另失 \(c_1Q\mathfrak D\) 的耗散，因为 \(|I|\le Q\ell\)。先选 \(\epsilon,c_1\) 小、\(K\) 大，再取晚报告，由 (31) 两批合计损失的绝对功至多 \(\gamma\lambda/8\)。
* 去掉 \(D_i>C_1\mathfrak D\Delta_R/\ell\) 的窗。由 (30) 其合计时长至多 \(L\ell/C_1\)。选 \(C_1\) 足够大，连同首尾未覆盖时间，长度至多 \(c_*\ell\)。由 (37) 后的短时估计，合计损失至多 \(\gamma\lambda/8\)。
* 再去掉 \(\int_{I_i}W_0dt<c_2\lambda\Delta_R/\ell\) 的窗。被删的有符号总功至多 \(c_2Q\lambda\)，取 \(c_2\) 使其低于 \(\gamma\lambda/8\)。负功可以随之去掉。

剩下的窗合计有符号功大于 \(\gamma\lambda/2\)。故它们的合计长度大于 \(c_*\ell\)，证明数量下界。每一窗均由自身的 (32) 得到通量约束。对固定 \(R\)，这些窗已经足以要求 \(J_R^B\) 在选中时窗的合计至少为常数倍 \(\mathfrak D\)。仍有可能是同一股连续流经每个时窗，未推导出同样多个独立来源。

## 3. 在不同柱面使用同一时段

不同半径的网格可不同。为了获得跨半径的联合限制，另选对所有半径共用的时间。取 \(R_{\max}=\sqrt\eta\,d\)，由 (34) 在 \([s,s+\sqrt\eta\,\ell]\) 内选 \(s'\) 使
\[
 K_{R_{\max}}(s')\le C_L
 \frac{\eta d^2(1+x_{\max})}{\sqrt\eta\,\ell}\mathfrak D=o(\mathfrak D).
\]
晚报告的这段早期时间包含在 \(I\) 中，漏掉的绝对功至多 \(\gamma\lambda/8\)。于是对 \(I'=[s',u]\)，(31) 给出 \(D_\sigma(I')\ge c_3\mathfrak D\)。式 (32) 中 \(K_R(u)\ge0\)，且每个合格半径上的三项误差由 (33)、(35)、(36) 控制。若预先取 \(2\epsilon<c_3/2\)，则
\[
              J_R^B(I')\ge c_4\mathfrak D                            \tag{39}
\]
在所有合格半径上同时成立，\(c_4>0\)。不把 (38) 和 (39) 当作两笔收入。

设合格的 \(x\) 集合为 \(\mathcal G\)。其补集在 \([1,x_{\max}]\) 内的 \(dx/x\) 测度至多某固定 \(M\)。因此 \(|\mathcal G|\ge e^{-M}x_{\max}-1\)，因为给定长度的集合在最小 \(x\) 处取得最大 \(dx/x\) 测度。尤其 \(|\mathcal G|\ge c_5\log(1/\eta)\) 对充分晚的报告成立。令 \(\Omega=\{\rho:\log(\rho/\sigma)\in\mathcal G\}\)。对 (39) 按 \(dx=dR/R\) 积分，得到一次真实的空间积分
\[
 c_6\mathfrak D\log(1/\eta)
 \le -\int_{I'}\!\int_{\rho\in\Omega}(v/\rho)(k_B+p_B)d\mu dt
 \le\left(\int_I A_zdt\right)^{1/2}
    \left(\int_{I'}\!\int_{\rho\in\Omega}(k_B+p_B)^2d\mu dt\right)^{1/2}.
\]
第一因子使用 (2)。合格半径不是不交的能量库，这里积的是不同空间位置上的实际通量密度。

因为 \(\int p_B^2\le\int |B|^4\)，有
\[
 \boxed{\quad
 \left(\frac{1}{\lambda\ell}\int_I A_zdt\right)
 \left(\frac{1}{\lambda\ell}\int_I\!\int |B|^4d\mu dt\right)
       \ \ge\ c\,\eta^{-8}\log^2(1/\eta).
 \quad}                                                           \tag{40}
\]
特别地，若还满足 \(\beta\le L\)，第二个因子至少为 \(c'\eta^{-6}\log^2(1/\eta)\)。即使不设 \(\beta\) 上界，仅用 \(2Z\le E\) 和 \(\alpha\le L\)，在本页其余条件下也至少为 \(c'\eta^{-4}\log^2(1/\eta)\)。在 (40) 之前，第二因子对应的压力与动能组合已有局部下界。将它换成纯速度四次量才需取全空间。

这项放大与[固定切片例子](example.md) 的区别可以直接核对。例中极内圈 \(b\) 振幅为 \(\eta^{-2}\)，轴向宽度固定，径向宽度 \(O(\eta)\)，因此单时刻 \(\int |B|^4d\mu\asymp\eta^{-6}\)。即便另加所述固定外场，这个量级也不变。若在本页条件下沿原段只维持相应的两项上界 \(Z=O(\eta^{-2})\) 和 \(\int_I\int |B|^4/(\lambda\ell)=O(\eta^{-6})\)，便与 (40) 矛盾。因此那组切片尺度无法原样供给整段。这里没有把不同初值的切片拼接成一条解。

## 4. 限制

没有证明 \(\alpha,\chi\) 有界的子族一定承担固定正比例 \(X\)。没有证明全体子午速度的四次量不能按 (40) 放大。三维基本动能只给出另一种时间可积性。若 \(\alpha,\chi\) 无界或极内圈并不承担固定份额，须保留原分支。不同分量之间的时窗可以重叠，不能把每次的柱面输入当作永久消耗的独立预算。
