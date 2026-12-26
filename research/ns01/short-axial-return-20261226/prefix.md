# 短段与其余滞后的同一份增长预算

2026-12-26 · NS-01 · [判断](README.md) · [精确分解](pairing.md) · [短段估计](defect.md) · [脉冲检验](pulses.md)

## 1. 分界取自实际接收时刻

记 \(h(u)=T_*-u,\ \sigma(u)=\log(h(a)/h(u)),\ S=\sigma(T)\)。取
\[
 L(t)=\min\{t-a,1/\mathcal D(t)\},\qquad P(t)=P_{L(t)}(t).
\]
在 \(t-u>1/\mathcal D(t)\) 的其余部分，仍依照[上一稿 (4)–(9)](../joint-reception-20261226/history.md) 先按同一作用时刻合计。定义
\[
 \begin{split}
 F_T^{\rm far}(u)&=\int_u^T\mathbf1_{\{(t-u)\mathcal D(t)>1\}}
       \langle\Pi(t),\mathcal U H_{t-u}q(u)\rangle_\mu\,dt,\\
 Y_T^{\rm far}(u)&=\int_u^T\mathbf1_{\{(t-u)\mathcal D(t)>1\}}
                                    (t-u)^{-3/2}\,dt .
 \end{split}
\]
等号归短段。这里的分组看热滞后，完整 \(q\) 仍带有实际历史。由[上一稿 (10)–(13)](../joint-reception-20261226/kernel.md)，
\[
 |F_T^{\rm far}(u)|\le C e(u)Y_T^{\rm far}(u),\qquad
 e(u)=\int(J+\omega^2)d\mu .
\]
对每个 \(T<T_*\)，
\[
 \mathcal N(T)=\tfrac14\log(V(T)/V(a))
  =I_a(T)+\int_a^T\left(P+F_T^{\rm far}-\mathcal A-\tfrac34\mathcal D\right)du ,
                                                                    \tag{12}
\]
\(I_a=O_a(1)\)。短段在接收端合计，长段在输入端合计，各用各自的变量，最后都对 \([a,T]\) 积分。式 (12) 不要求两者在同一时刻是同一个局部分解。

## 2. 长段低读数的全部费用

对长段有 \(h(u)=h(t)+(t-u)\ge t-u\)。因此
\[
 \int_a^T\frac{Y_T^{\rm far}(u)}{\sqrt{h(u)}}du
  \le\int_a^T\int_{1/\mathcal D(t)}^\infty \tau^{-2}d\tau\,dt
  =\int_a^T\mathcal D(t)dt .                                       \tag{13}
\]
这是所有长滞后的合计。无须从每个时间段各拿一份费用。置
\[
 b(t)=P(t)-\mathcal D(t)/4,\quad
 c_T(u)=F_T^{\rm far}(u)-Y_T^{\rm far}(u)/(4\sqrt{h(u)}),\quad
 R_T=\tfrac14\int_a^T(\mathcal D-Y_T^{\rm far}/\sqrt h)du\ge0 .
\]
取 \(\mathcal L_T=R_T+\int_a^T(b_-+(c_T)_-)du\)，其中正负部均取非负值。把 (12) 直接重排得
\[
 \boxed{\quad
 \int_a^T(b_++(c_T)_+)du-\mathcal L_T-
        \int_a^T(\mathcal A+\tfrac14\mathcal D)du=\mathcal N(T)-I_a(T).
 \quad}                                                            \tag{14}
\]
沿[原必要报告](../joint-quartic-reception-20261225/proof.md) 的同一列终点，右边至少为 \((1/8-o(1))S\)。这个分法各取四分之一梯度给短段和长段，保留四分之一。\(R_T\) 是整段非负量，不要求其被积函数逐点非负。这里没有同时领取上次式 (19) 的筛选收益。

短段超额 \(b_+\) 必须通过[式 (10)](defect.md) 的方向条件。长段超额只在 \(\sqrt h\,F_T^{\rm far}/Y_T^{\rm far}>1/4\) 才可能出现。因此若 (14) 两个正项扣除同一份负项和费用后的全前缀上极限斜率严格小于 \(1/8\)，即可排除这条假想历史。尚未证明这一上界。

## 3. 若要把长段也改写成平方条件

令 \(p(\sigma(u))=(\sqrt{h(u)}F_T^{\rm far}(u)/Y_T^{\rm far}(u)-1/4)_+\)，零分母读零。写 \(Z(\sigma(t))=h(t)\mathcal D(t)\)。作 \(s=\sigma(t)-\sigma(u)>0\) 代换，得到
\[
 \int_a^T(c_T)_+du
  =\int_0^S\int_0^\xi p(\xi-s)\mathbf1_{\{s>s_0\}}
                   k(s)\,ds\,d\xi,\quad
 k(s)=\frac{e^{-s}}{(1-e^{-s})^{3/2}},\quad
 s_0=\log(1+1/Z(\xi)).
\]
注意截断后的核不再非增。用非增的 \(k(\max(s,s_0))\) 从上方覆盖。对 \(z=Z(\xi)>0\)，该覆盖核总质量为
\[
 z\sqrt{1+z}\log(1+1/z)+2(\sqrt{1+z}-1)\le3\sqrt z .
\]
第一项用 \(\log x\le(x-1)/\sqrt x\) 对 \(x\ge1\) 成立，令 \(x=e^y\) 后由 \(y\le2\sinh(y/2)\) 得到。\(z=0\) 取零。由[上一稿 (20) 的单侧最大平均证明](../joint-reception-20261226/budget.md)，
\[
 \int_a^T(c_T)_+du
 \le 3\int_0^S M^-p\,\sqrt Z\,d\xi
 \le6\|p\|_2\left(\int_a^T\mathcal D\,dt\right)^{1/2}.
\]
最大化 \(6\|p\|_2 x-x^2/4\)，代回 (14)，在必要报告上得到
\[
 \boxed{\quad
 \int_a^T b_+(t)dt+36\int_0^S p^2d\sigma
       \ge(1/8-o(1))S+\mathcal L_T+\int_a^T\mathcal A\,dt .
 \quad}                                                            \tag{15}
\]
若短段全部净功已在其梯度份额内，长段单独需要至少 \(1/288\) 的超额平方积分对数斜率。若只能控制一部分短段，则保留其余贡献。反过来，若长段不足，仍要量化短段中能反复满足方向条件的部分。上次的 \(g_T\) 与这里的 \(p\) 使用不同的滞后集合和归一化，不能直接以阈值大小比较结果。
