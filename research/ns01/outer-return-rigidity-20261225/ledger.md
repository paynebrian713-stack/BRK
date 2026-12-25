# 真实反向流和原轴向梯度各用了几次

[主稿](proof.md)从方程约束失败配对的大小。这里另核对[同格分账 (4)–(9)](../signed-low-rate-cells-20261225/proof.md)，避免在原目标里多扣。\(j\) 在前两节表示空间格号。后两节采用主稿的时间下标。

## 1. 在真实向外的点计算余项

固定 \(t,r\)，沿 \(\xi=z/r\) 令
\[
 v=\min(-u^r,-rU_g),\qquad B_{\rm ang}=\mathbf1_{\mathcal H}(rv)_+,\qquad
 h_0=\mathbf1_{\mathcal C_0}(B_{\rm ang}-1)_+,\qquad
 n=\tfrac12(1-B_{\rm ang})_++(rv)_-,\qquad g=h_0-n .
\]
\(g,h_0\) 只指旧稿的空间量。令 \(P'=g+\beta,\ c=\alpha=\beta=1/4\)，在一格内取左右最大增量
\[
 A=P(\xi)-\min_{s\le\xi}P(s),\qquad
 D=\max_{s\ge\xi}P(s)-P(\xi),\qquad
 K_j=\{A,D\ge c\},
\]
\[
 c_*=\min(c,(A+D)/2),\quad
 y=\min(A,c_*)-\min(D,c_*),\quad C_j=K_j\cap\mathcal C_0,\qquad
 n_j^*=\frac{y_\xi-g+\mathbf1_{C_j}h_0-y^2/\alpha}{r^2}.
\]
在 \(u^r>0\) 上令 \(p=(rv)_-\ge r u^r\)。有 \(h_0=0,\ g=-1/2-p,\ P'=-1/4-p<0\)。由[左右最大增量的导数](../joint-compression-action-20261225/pair.md)，几乎处处 \(A'=\mathbf1_{A>0}P',\ D'=-\mathbf1_{D>0}P'\)，在零集用绝对连续函数的导数几乎处处为零。

在上述向外区域上写 \(y_\xi=\lambda P'\)。可取
\[
 \lambda=
 \begin{cases}
 0 & A,D\ge c,\\
 (\mathbf1_{A>0}+\mathbf1_{D>0})/2 & A+D\le 2c,\ (A,D)\notin[c,\infty)^2,\\
 \mathbf1_{A>0} & A+D>2c,\ A<c,\\
 \mathbf1_{D>0} & A+D>2c,\ D<c.
 \end{cases}
\]
第二行用 \(y=(A-D)/2\)。分界处在相应等值集上取导数，式子几乎处处成立。于是
\[
 n_j^*=(1-\lambda)\frac{u^r}{r}
       +(1-\lambda)\frac{p-r u^r}{r^2}
       +\frac{1/2-\lambda/4-y^2/\alpha}{r^2}.
       \tag{L1}
\]
三项皆非负，最后一项用 \(|y|\le1/4\)。\(K_j\) 内向外速度完整进入余项。但当 \(A,D>0\) 且 \(A+D<2c\)，\(\lambda=1\)，显式的 \(p\) 项完全被导数抵消。若在这个位置再加一整份 \(u^r/r\)，(L1) 就不成立。导数和边界、平方、未通过检验的正功合在一起才给原恒等式。

## 2. 真正未使用的非负量在哪里

令 \(J\) 表示整个空间格，\(\{I\}\) 是格内所有候选区间，尚未按正负或后续门删除。沿用同格稿的低层合格集 \(F_{\rm lo}\)，令 \(H_j=C_j\setminus F_{\rm lo}\)，有
\[
 \mathcal P_j=n_j^*W^2+\alpha|D_jW|^2,\qquad
 D_jW=\partial_zW+yW/(\alpha r),\qquad
 \Delta_I=\int_{I\cap C_j\cap F_{\rm lo}}qW^2dz-\int_I\mathcal P_jdz .
\]
记同格稿 (8) 右侧为 \(B_j^{\rm up}\)，包括格边界项。由该稿 (6) 逐项相减，因每个低层合格点都在相应区间内至多差零测集，
\[
 B_j^{\rm up}
 -\int_J(gW^2/r^2-\alpha|\partial_zW|^2)dz
 =\int_{J\setminus\cup I}\mathcal P_jdz+\sum_I(-\Delta_I)_+ .
 \tag{L2}
\]
正余额内的余项已用完。负余额内最多可回收该式中的超出部分。区间外的余项才是整份保留。后续没有通过强度门的正余额另有删除上界，不能再算成一份负功。(L2) 针对上界形成的这一步，没有把格边界估计的可能余量混进来。

## 3. 哪些反向流可以从本次例外中读到

对[上轮 (O3)](../fixed-interval-returns-20261225/outer.md)后保留的配对，\(\Pi_t\ge\Lambda_Q,\ E_{ij}\le h_0\kappa m_P/16\)，此处 \(h_0\) 恢复为配对常数。因此
\[
 \int_{V_{ij}}\!\!\int_P\frac{(u^r)_+}{r}\Pi_t dzdt
 \le m_P\,|V_{ij}|\sup_{V_{ij}\times P}\frac{|u^r|}r+E_{ij}
 \le C\kappa m_P .
\]
由主稿 (5)，好配对的整段真实向外功为零。例外大小为 \(o(Z)\)，上式对例外按 \(r\,dr\,dz_-dz_+/l^2\) 求和至多 \(o(\kappa Z)=o(B)\)。即便全部算作未使用，来自这批间隔的真实反向功也不足以付出 \(B\) 量级。该结论既不涵盖未入选的所有时空点，也不把 (L1) 的其余两项等同于向外功。

## 4. 轴向梯度的对应

在这些间隔的覆盖区，\(1/r\le C\kappa M_h\) 对 \(t\in J_h\) 成立。对任何支撑在这里、介于零一之间的权 \(\chi\)，
\[
 \int_a^T\!\!\int\chi\,W^2/r^2\,d\mu dt\le C\kappa^2 Z .
\]
因 \(|y|/\alpha\le1\) 且 \(\int_a^T X^2dt\le B\)，得到
\[
 \int_a^T\!\!\int\chi\,\alpha
      \left||D_jW|^2-|\partial_zW|^2\right|d\mu dt
 \le C\{\sqrt{B\kappa^2 Z}+\kappa^2 Z\}
 =O(\sqrt\kappa B).
 \tag{L3}
\]
这里 \(D_j\) 随当前空间格取值。故在 \(B\) 的尺度上，原来的修正平方与本轮四分之一轴向梯度只有小量差。不能重复使用。即使主稿 (10) 给出第二类配对大小 \(o(Z)\)，仍可能有大梯度集中于很小的配对族。当前证明只把整段正功下界放在好配对上，未对所有例外梯度声称一致可积。
