# NS-129：正确风险、三个 minimax 与朴素 sup 反例

2026-12-06（Asia/Shanghai）。来源 main 7abe1a247258001d1c4f84421f0a22016f66123c，整合基准 3ccf6e62ad3b8588825aba61783854756f0977e1。新R/M/C均实际五阶段Formal，导出时verified-lemma/current=true，实际仅Classical.choice、Quot.sound、propext。

| 模块 | Formal任务 | 实际范围 |
| --- | --- | --- |
| [R](R/target.json) | `lean_315710225dbf4bccac701c58976cf8ce` | 任意非空X/读出/实消费者的ENNReal风险与inf/sup，两点下界；明确全类界前件下的裁剪等值与有限实数inf/sup |
| [M](M/target.json) | `lean_c226b5afeff6425a88a459501cfa652e` | 完整R与原同参数I/X/A输出为前件，将原三个消费者接到实际XP/记录像上的条件minimax下界，保留signed原常数及absolute原1/4 |
| [C](C/target.json) | `lean_43d3d30cf2b748459e36f5de85a2c62b` | 闭合Nat×Bool例子：正确minimax=1，朴素实数inf/sup=0，无界G(n)=n风险为∞而其朴素实sup为0；非PDE反例 |

原G仍遍历完整记录像上的任意实函数，无可测/连续/有界/有限风险前件。R先在ENNReal取sup/inf。只有另付全部X的|f|≤B、B≥0后，才由逐点裁剪不增误差证明可无损限制到[-B,B]报告，并有MM=ofReal(RM_B)、MM.toReal=RM_B及0≤RM_B≤B。M的全类消费者上界明确是条件前件，未被本轮证明，不能以两个见证的界代替。

M保持原eps/K前固定的csharp/K0、实际XP、完整Pi/PiQ与三个指定消费者，分别给csharp sqrt(logK)、csharp/4 sqrt(logK)、csharp sqrt(logK)的条件扩展minimax下界。旧I/X/A输出逐字嵌入，完整旧目标/实际源/current核对，I的E及其余旧N/R/G/D/部件条件不删。R到M完整结论逐字同值，非无前提整链重放。未新增abs+PiQ。

[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手来源](literature-and-scope.md)、[原当前证据](predecessor-current-evidence.json)、[形式索引](formal-index.json)和[执行史](execution-history.json)可审阅。独立脚本12精确式/12实际错误对照/1407标量裁剪、9模型及3033有理报告场景通过，不读取候选/证据，不冒充PDE证明。初稿常真控制已改成具体记录改变对照，v1源/输出仅为历史诊断。

全部5 Explore/3 Formal/3准备及失败源/完整日志保留；完成阶段user CPU 252.949283秒，charged 252.949283秒，未知测量[]，模型tokens/父CPU未测为null。实际限额/SDK/累计用量不改，无宿主Lean。R的隐式函数/局部定义展开、C的反身性收尾与非正目标tactic修正均不改冻结目标。完整receipt/result本地逐页核验，公开保留哈希指针，全依赖图未下载。

`python verify-export.py --output verification.json`只核对离线字节/接口/范围，不执行Lean或刷新current；独立脚本需已有SymPy。原稿/FREEZE/eta/两独立平方范数/静态/固定eps非统一能量、NS127/Gaussian历史及并发Xi/Pc原门保持。并发#273工件与其他既有文件按字节保留，只追加原NS-01行。新支付0、五根与生产消费者未结。

原全类P02/上界与C sqrt(logK)常数、一般Hadamard/极坐标全类形式识别、整篇无前提组合仍开放。下一项支付原全类解析上界的实际形式桥。不宣称整篇Lean/NS认证、独立同行评审或原创性确认。
