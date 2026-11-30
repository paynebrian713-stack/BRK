# 定向文献与库对照：双范数中的常数、伸缩和径向核心

核查日：2026-12-01。范围只覆盖本有限任务使用的标准积分工具和规范，不确认构造、对数锐性或相位恢复障碍的原创性。

## Gaussian 矩的标准来源

[NIST DLMF 5.2.1](https://dlmf.nist.gov/5.2.E1) 给出正实部参数的 Gamma 积分；[5.5.1](https://dlmf.nist.gov/5.5.E1) 给出递推关系。对 β>0，变量代换 t=βz² 后推得

\[
 \int_\mathbb R z^{2n}e^{-\beta z^2}\,dz
 =\beta^{-n-1/2}\Gamma(n+1/2),\qquad
 M_{n+1}/M_n=(2n+1)/(2\beta).
\]

这是从标准公式作出的本轮推导。β=2 的递推分母为4，β=4的分母为8，后者用于 (BV_*)²。β、权重或单双侧积分的误配都会改变常数。38项精确复算另算了 B²、H²、Al′²、z²H²、z⁴H²、(BV_*)²、D_*V_*、D_*W，与原数值一致。

## 形式工具的精确版本

锁定 mathlib 提交为 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`，Lean 4.36.0。M0/M1 的实际 Candidate、FrozenBase 及可信重放日志限定最终使用范围。参考的原始源码为：

- [GaussianIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：标准 Gaussian 积分及多项式乘 Gaussian 的可积性。本轮矩递推在实际源中由可积全导数的积分为零推导，不把有限个待证常数作为假设。
- [IntegralEqImproper.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean)：可积全导数的积分工具；使用时实际导数、导数可积及原函数可积均在源中支付。
- [Integrals/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Integrals/Basic.lean)：原始文件已读取，`intervalIntegral.integral_one_div_of_pos` 的结论是 log(b/a)，要求两个端点为正；a=1/4,b=1/2 给 log2。该环带实例化在本文解析证明中使用，未称为 R0 的正式输出。
- [FundThmCalculus.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean)：R0 实际源用 `integral_eq_sub_of_hasDerivAt`，原函数导数与区间可积性分别证明。

本地旧库只用作 API 搜索提示；实际接受由锁定库下的隔离 Linux 内核检查决定。本轮没有把未查到的奇函数积分 API 名称写成已使用的形式步骤。奇偶正交在解析证明中由反射保测及交叉项的绝对可积性给出。

## 对照结论的边界

这些标准来源支撑 Gaussian 矩、变量代换和有限区间微积分；它们不证明 BRK 原实际 q/Y/ρ/χ 的全部组合，不认证两范数最终拼接，不是对论文的外部审稿。没有进行覆盖所有相关轴对称流论文的原创性排查；原论文的文献比较和三类 minimax 范围保持原样。
