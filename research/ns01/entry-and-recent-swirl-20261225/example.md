# 旧入口真的能连续维持许多个速度时间吗

用[上稿短时真解族 (E1)–(E4)](../intermediate-ring-bound-20261225/example.md)作正向检验。每个 \(\lambda\) 对应一条由光滑紧支撑无散初值产生的局部 NS 强解。下文用真实总涡量，未强加 #414 的生产纪录。这个例子只检验短时维持的可行性。

## 1. 回到同一份初值

令 \(R=\lambda^2,\ M=(\lambda R)^{-1},\ H=R\lambda^{1/8}\)。上稿初值的旋流支撑在子午圆盘 \(d=\sqrt{(r-R)^2+z^2}\le H/4\)，初始 \(G(0)\) 支撑在 \(H/2\le d\le H\)。在 \(d\le H/2\) 内有 \(u^r(0)=-RM/r\)。取核心 \(d\le H/8\)，时间区间
\[
             0\le t\le T_\lambda=(H/M)\lambda^{1/4}.
\]
上稿给 \(\|u(t)\|_\infty\le CM,\ \|f(t)\|_\infty\le C/R\)，且核心上 \(-U_0(t)\asymp M/R\)。用本次主稿的差核 \(\mathcal T\)，将内半径改为 \(r\sqrt\lambda/\log(e/\lambda)\)，外半径仍为 \(\delta r\)。则在整个核心和全段上
\[
             \mathcal T G(t)=-U_0(t)+O(\lambda^{1/8}M/R).
\]
核心内的向内速度在较小平均圈保持 \(M\) 量级，大圈在初始速度支撑外。由上稿 (E2) 相同的速度差保持到 \(T_\lambda\)。

现在只取一次入口 \(s=0\)，令 \(G^o(t)=\mathcal S(t,0)G(0)\)。
在[局部稿](local.md)中以 \(R,R^2\) 为单位。由于
\[
       T_\lambda/R^2=\lambda^{11/8},\quad
       \int_0^{T_\lambda}\|u\|_\infty dt/R\le C\lambda^{3/8},
       \quad R^3\|G(0)\|_\infty\le C\lambda^{-9/8},
\]
条件直接满足。最后一界由原流函数两次微分，\(\|G(0)\|_\infty\le CM/(R H)\)。局部源 \(|J|\le C\) 在此处直接由旋流上界给出，不需要整族的高阶初值范数一致有界。由 (L2)、无源最大值原理和 (L4) 的八层估计，在核心各点所需的盘上，\(R^3(G-G^o)\) 的无量纲平方积分至多 \(C\lambda\)。故
\[
 |\mathcal T(G-G^o)|\le C\lambda^{3/2}\sqrt{\log(e/\lambda)}\,M/R,
 \qquad
             \mathcal T G^o\ge c M/R .
\]
这是同一份真实初始涡量沿实际漂移演化，连续保持到上述终点。没有逐次补换入口。

## 2. 总收益

由上稿 (E4)，核心的 \(\pi_t=W^2d\mu\) 质量有固定正下界，且全空间四次梯度与角向费用为 \(O(\lambda^{3/4}M/R)\)。因此单读核心上的
\(\min(-U_0,\mathcal T G^o)\) 并扣上述全空间费用，正读数仍为 \(M/R\) 量级。没有读取核心外的速度功，不能当作整场净增长。

具体地，连续维持的速度时间数与累计量满足
\[
         M^2T_\lambda=\lambda^{-5/8}\to\infty,\qquad
         (M/R)T_\lambda=\lambda^{3/8}\to0.
\]
所以单次入口可连续维持许多短时段。即便如此，其有效时间仍远短于一个 \(R/M\) 的输运时长。这里没有展示同一条首次奇异历史上持续维持至全前缀所需量级，也不满足[主稿 (1)](proof.md) 的报告条件。
