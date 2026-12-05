# NS-129：原固定参数平移的真实积分与衰减

2026-12-06，基准 main 018413538aae9eb17ef8580f644fefda01ca859a。[完整审阅包](lean/NS129-translation-decay-20261206/README.md)接续 #254，含两份冻结目标、真实源、五阶段验收、所有失败和独立复算。

G `lean_8f2a044160ca4989ac57392ee63e289a` 在明确物理 L² 信号和可测有界趋零背景输入下，证明换元后 DT=Kdom(|ab|+|ac|)、DQ=Kdom²a² 为共同 L¹ 支配，支付两个 T 方向/平方重叠可积、实 L→+∞ 极限及所有 R 同一阈值。A `lean_1e1016e07cca48deb1a4dce82dd83b7e` 以完整原 J/E、旧 A 精确完整结论及 G 为前件，从实际 Gaussian 包络推出 Kdom，连接原 F^sigma 的每个平移实际 T/Q 可积及 T/Qinf/Q_R 衰减，显式正 D 下 C 衰减，显式初始 C≠0/Q_1>0 下同 Pi 且不同 PiQ。两项导出时 current=true/五阶段 exit0/实际标准三公理。

仅旋流平移、背景固定，换元 P/V 为 z+L；先固定原剖面、C0/C1、d/gamma/sigma、ell=d^-4 再选 L0，未增统一 d 极限。正分母与非退化条件未假装已从任意 gamma 的 Valid 得到。28 精确式、12 错误对照、96 实际 Gaussian 局部诊断通过；7 Explore（2 诊断）/2 Formal/3 准备，失败源日志与真实成本完整保留，限额不改。工具摘要漏列两条带标签错误，补读完整日志已定位并修正。

旧 A 仍有原 B/Sw/RF/IT/L 完整依赖，新 A 是条件连接；原 X/记录像、正见证非退化和三类 minimax 的完整形式组合为下一项。保留 (C,Pi)、(|C|,Pi)、(C,PiQ)，不增 (|C|,PiQ) 下界。原 eta/两平方范数、静态/固定 eps 非统一物理能量、NS127/Gaussian 历史及并发 Xi/Pc 原门保持，新支付 0、五根消费者未结。不宣称独立同行评审、原创性确认或完整 Lean/NS 认证。
