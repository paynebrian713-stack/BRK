# 定向文献对照与复用范围

2026-12-04。本轮只核对J_z所需Gaussian矩、导数规范与缩放，不重新声称完成整个NS论文的文献检索。

1. [固定mathlib源码：GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)。2026-12-04实际读取了这个精确提交的源码及[官方文档](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.html)。源码的integral_gaussian给实际积分∫exp(−b z²)=√(π/b)，integrable_rpow_mul_exp_neg_mul_sq提供多项式乘Gaussian可积性。本链固定Lean4.36.0及上述mathlib提交，当前滚动文档仅辅助定位，Formal实际工具链才决定可用声明。Gaussian模块原作者为Sébastien Gouëzel，源码Apache2.0；不把经典积分归为本项目原创。

2. [NIST DLMF §18.3](https://dlmf.nist.gov/18.3)及[§18.5](https://dlmf.nist.gov/18.5)。2026-12-04定向读取其Hermite标准化/显式表示入口。我们的H=−H₂e^(−z²)、C=−H₃e^(−z²)使用物理学家Hermite规范。平方后的权为e^(−2z²)，不能直接套用表中权e^(−z²)的Hermite范数；本链独立重算M0/M2/M4/M6并得3I及15I。交叉项消失来自实际z反射的奇性，不依赖把不同权下的多项式宣称正交。

3. 原科学目标来自本仓库[显式常数稿§4](../../manuscript-v0.2-explicit-constants-20261129.md)，不是本轮新猜测。复用[PR #221](https://github.com/paynebrian713-stack/BRK/pull/221)实际公开源码中的径向、乘积空间及反射正交证明，在新冻结目标内真实重放；旧task ID只是来源定位，不成为公理或自动导入。

新增内容是把原J=−F_z的实际二阶导数、有限L²、精确平方式、原δ¹⁰背景控制及原C_Jz绑定到单一可核验目标。Gaussian矩与伸缩法本身是经典内容。本轮未寻得或排除整个静态伸展/相位恢复定理的先行文献，不确认原创性或独立同行验收；原论文的广泛文献审查状态仍按既有稿保留。
