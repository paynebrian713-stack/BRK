# 定向原始来源对照

本轮对照原[显式常数稿§4–5](https://github.com/paynebrian713-stack/BRK/blob/658ffa4def7e26ac190cfd2973e18fa4b6def6ef/research/ns01/radial-stretch/manuscript-v0.2-explicit-constants-20261129.md)的Lg、CF、CJ、Cλ、c0、C*/K0。新证明用正δ的光滑原函数和P的次可加性支付Lg，所得常数与原端点积分一致；不把已有解析稿升级为先前已获Lean认证。

所用库工具锁定实际验证环境mathlib提交fc4f59e577feb1a4956671bc04ac18aaaf8cd842：

- [GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：实际多项式Gaussian的可积性、基积分和矩递推。实际B/H矩的证明体从已发表#205源中重放，原任务ID不是Lean公理。
- [Measure/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Prod.lean)与[Integral/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)：同一r dr dz下的分离积分、AE区域与实际反射保测。这个奇偶正交没有改变χ，也不是跨NS父历史的交接。
- [LpSeminorm/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)及[L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：有限范数、真实平方积分恒等式以及AE有界函数的L∞归属。先支付L²/L∞，再解释toReal；无穷eLpNorm转实数的总定义不替代有限性。

上述均为具体库接口与经典工具的原始来源对照，不是领域优先权搜索。原论文的NS文献与minimax新颖性边界继续保留；不由预算的形式验收推断原始性、独立同行评议或完整NS定理。
