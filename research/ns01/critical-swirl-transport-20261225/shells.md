# 更强输运时，出生区域能提供多少接收旋流

接[合计稿 (B1)–(B4)](aggregate.md)。本稿恢复上轮全部短历史和高幅出生，允许 \(E_+\) 无上界及 \(V(v)/V(t)\) 任意大。不使用接近最低代价的假设。只在已有截断后的原有符号功中移去部分接收与出生的配对。

## 1. 对每一档定义检验

记 \(a_V=V(v)/V(t)>0\)，仍按 \(2^{-j-1}R<r'\le2^{-j}R\) 给涡量出生编号。上稿 \(r'<\kappa^{1/3}\mathcal L R\)，所以 \(j\ge c\mathcal L\) 于充分晚报告成立。令
\[
         H_j=\mathcal L^4(1+j)2^{j/2}\sqrt{a_V} .
\]
对实际接收点和这批出生，若
\[
         D_{v,R}(t)>H_j\,|f(t)|                                 \tag{S1}
\]
则标记。这里 \(D_{v,R}\) 是[振幅稿 (A4)](amplitude.md) 中的正传播。用 \(w=\Pi_t\mathbf1_{\rm (S1)}\)，由 (A4) 有
\[
      \int_{R\le r<2R} w\,d\mu\le H_j^{-4} a_V,\qquad
      \int_{R\le r<2R} V(t) w^2 d\mu\le C R^{-4} H_j^{-4}a_V .
                                                                    \tag{S2}
\]
第二式用接收处 \(|f(t)|\le C/R\)。若 \(f(t)=0\)，原权本就为零。

## 2. 在原功下合计

用[上稿指数鞅](../outward-source-return-20261225/transfer.md) 的恒等式
\[
       e^{I-Q}=e^\ell M_1,\qquad e^\ell=R_t/r'\le 6\cdot2^j
\]
于差核支撑。于是 (B1) 在该档的包络可先用 \(\mathcal T_1\) 传播 \(g_{v,t,R}\)，再乘 \(6\cdot2^j \sqrt{a_V}/r'\) 后按 \(t\) 积分。这个比较也可以直接由物理伴随得到，反向 \(L_{-1}+b\cdot\nabla\) 的零轴迹传播正是 \(\mathcal T_1\)，把物理终端 \(P_\xi=r_Y k_\xi\) 除以 \(r'^2\) 给同样的半径比。任何附加路径限制都可在取正包络后放宽。

对 \(t\) 用时长 \(3DR^2\) 的 Cauchy–Schwarz 及 (B4)，现在 \(m=H_j^{-4}a_V\)。按 (B7) 同一次序求和，有
\[
 \begin{split}
    \sum_R\|A_{j,R}^{\rm mark}\|_2^2
       &\le C_\rho \frac{D^3\mathcal L}{\kappa}
            \sum_R\int_{J_R}\frac{dt}{R^2}
            \sup_v\big[2^{2j} a_V^2 H_j^{-4}\big]\\
       &\le C_\rho\mathcal L^{-6}(1+j)^{-4} B .
 \end{split}
\]
第一行的上确界恰为 \(\mathcal L^{-16}(1+j)^{-4}\)，第二行用 \(D=\mathcal L^3\)。固定 \(j\) 的不同 \(R\) 在出生处不交，再对 \(j\) 取二范数三角不等式。由 (B1)
\[
 \boxed{\qquad
       \mathcal B_{\rm mark}(\Pi_t)
          \le C_\rho\mathcal L^{-3}\sqrt{B G_z^W}
          \le C_\rho\mathcal L^{-3} B .
       \qquad}                                                    \tag{S3}
\]
这里 (S1) 含 \(j\)，故左侧将标记作为 (B1) 的路径及端点筛选写入。不同档的梯度不能单独计费。只对已经筛选好的短历史及其子族使用 (S3)，不把它追溯到早先按真实涡量抵消才移除的历史。

## 3. 通过检验的配对

对剩余每一接收和出生，(A4) 给任意 \(0<h\le1\) 同时成立的界
\[
  \frac1r\mathcal C(t,v)\big[\mathbf1_{r_0\le hR}|\Gamma(v)|\big]\, (r,z)
        \le h H_j |f(t,r,z)| .                                  \tag{S4}
\]
这条不等式的左边先取初始绝对值，因此可控制任意子区域的供给。令 \(h=C_0 2^{-j}\)，\(C_0\) 固定，则出生半径固定倍数内的旋流对终端振幅的贡献至多为
\[
        C_0\mathcal L^4(1+j) 2^{-j/2}\sqrt{V(v)/V(t)}\,|f(t)|.
                                                                 \tag{S5}
\]
在 \(V(v)/V(t)\le C\) 时，因 \(2^{-j}\le 2\kappa^{1/3}\mathcal L\)，该系数至多为 \(\kappa^{1/6-o(1)}\)，不需要 \(E_+\) 接近下界。在[上稿 (7)](../outward-source-return-20261225/proof.md) 的临界情形 \(\gamma=0\)，系数至多为 \(\kappa^{1/2-o(1)}\)。若同式中 \(\gamma<1/2\) 固定，则上界为 \(\kappa^{1/2-\gamma-o(1)}\)。

若 \(V(v)/V(t)\) 很大，不应省去 (S5) 的比值。例如，出生半径固定倍数内要在保留配对上提供至少 \(\epsilon |f(t)|>0\)，就必须有
\[
           \frac{V(v)}{V(t)}
              \ge\frac{\epsilon^2\,2^j}{C_0^2\mathcal L^8(1+j)^2}.
                                                                 \tag{S6}
\]
(S3) 只删去原有符号读数中的小量，(S4) 是未删配对的振幅比例上界。对全体强输运路径，尚未把 (S4) 的小比例逐项替换到全功的绝对积分里。接近最低代价时另由 (B9) 验证四次方替换。
