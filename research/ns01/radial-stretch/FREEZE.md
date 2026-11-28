# 径向／伸展主轨冻结进展包

**版本：Freeze 1.0 · 2026-11-28（Asia/Shanghai）**  
**研究范围：NS-108—126、此前直接承重的恢复与审计材料；下一阶段 NS-127—129。**  
**性质：研究交接、证据冻结与待验收规格；不是 NS 正则性证明，不是生产账本写入。**

## 0. 冻结裁定与使用方式

本包独立于 AH/Gate P/Ξ 主轨。径向／伸展轨的近期目标是完成轴对称瞬时伸展锐性与记录恢复障碍的独立数学论文，并将其承重解析链真实形式化。跨轨引用只产生“源定理 + 新恢复义务”，不自动支付目标研究债务。

- 本轮实际回读 BRK 七份任务完整回执，并保存源码与日志；七份各自的源、日志 SHA-256 全部与回执一致。五份旧任务为历史证据，两份 v1.6 乘积提升任务为当前证据。旧径向、截断证明被 v1.6 组合链真实重验，不改变旧独立回执的历史状态。
- 旧审计归档中 63 个嵌入文件已按归档声明的字节长度和 SHA-256 全部恢复，含七个局部审计的原文、脚本、Lean 源码、日志、候选载荷及报告。不是声称取回原 409 文件 ZIP。
- v0.1a 原稿已恢复；v0.1b 及英文最终稿尚未定位独立原文件。本包第3节是根据 v0.1a 原文与第116—117步已知上下文重建的精确命题规格，**不是 v0.1b-EN 的逐字节冻结原件**。原稿文件仍须另一方补齐。
- 本轮不重跑 Lean、不提交新任务、不改契约/预算/消费者，不评价 AH51—192 的内部正确性。

### 0.1 证据等级（本包约定）

| 标记 | 含义与限制 |
|---|---|
| A | 完整解析证明文本可追溯；不等于独立专家复核或 Lean 完整形式化。若仅恢复命题或有待核前件，则加注 A-candidate/conditional。 |
| L-current | 本轮回读的实际 `verified-lemma,current=true,exit_code=0`，作用域仅精确 checked statement。 |
| L-historical | 实际成功的历史 Lean 回执，当前指纹或上下文不匹配；仍保留原证明事实。 |
| L-local-archive | 恢复的本地实际 Lean 源码、公理审计与日志；不是当前远程证书。 |
| S | 有可定位的符号检查结果与脚本；只检查所列公式。 |
| S-reported | 旧会话声称执行了符号/数值检查，但原执行日志未取回；不作为当前独立核验证据。 |
| N | 数值诊断，非区间证明，不认证全称命题。 |
| C | 研究候选、条件性归约或未完成绑定。 |
| X-scope | 在明确模型/命题范围内已得到反例或否定；不得扩大成对 NS 路线的全局否定。 |

### 0.2 生产账本状态（实际回读）

- research_id: `NS_INTERACTION_DEV_V01`；contract: `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`；head: `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- Revision 1，19项候选、5项开放核心义务、`verified_results=[]`。冻结域为归一化周期光滑瞬时场；未导入完整 NS 原历史。消费者、支付及恢复记录未建立。
- 五项核心义务：consumer-control / commutator / joint-budget / scale-uniformity / formal-binding。本文各局部数学证书均 `debt_settlement=false`。
- `NS_AXISYM_STRETCH_SHARPNESS_V01`：本主轨拟议的独立契约，未注册；`NS_CROSS_RECORD_XI_V01`：另一主轨拟议独立契约，此前查询服务器未开放。二者不与现有周期契约混合。
- 完整状态、契约记录、前沿及能力原数据在 `evidence/`。任务 ID、时间、运行成本、摘要、原源码、日志见 `EVIDENCE_INDEX.md` 和 `evidence/lean_tasks/`。当前网关策略 `brk-controlled-lean-v4`，三个解析模板 + 受限实代数；未开放任意新证明源码。

## 1. 统一记号、对象与消费者

径向/伸展主轨取实值轴对称无散度 $u=u^r e_r+u^\theta e_\theta+u^z e_z$。除另说明，瞬时定理在 $\mathcal S(\mathbb R^3)$ 中，演化定理另需光滑真实无外力 NS 解及能量/边界合法性。柱坐标测度 $d\mu=r\,dr\,dz$，省略共同角向因子 $2\pi$；径向、轴向测度分别为 $r\,dr$ 和 $dz$；沿 $z$ 的 Fourier 变换单位化。

$$F=u^\theta/r,\quad \Gamma=r^2F,\quad J=\omega^r/r=-F_z,\quad \Omega=\omega^\theta/r,\quad U=u^r/r,\quad V=U_z,$$
$$L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\qquad L_5U=\Omega_z.$$

子午流函数 $y$：$u^r=-ry_z,\ u^z=2y+ry_r,\ U=-y_z,\ \Omega=-L_5y$。$y$ 的径向光滑偶延拓保障笛卡尔轴上光滑；不能只检查 $r>0$ 的公式。

**原始伸展消费者（瞬时整空间）：**
$$T=\int u^\theta(J_zU_r-J_rU_z)d\mu=\int r^2F(F_{rz}U_z-F_{zz}U_r)drdz.$$
全空间分部积分得 $T=\int J(\omega^r U_r+\omega^z U_z)d\mu$；裁剪有限半径时必须保留边界项，不将局部子项当成完整能量恒等式。对于满足所需正则、衰减条件的无外力轴对称 NS 解，
$$\frac d{dt}\|J\|_2^2+2\nu\|\nabla J\|_2^2+2\nu\int J(0,z)^2dz=2T.$$
$\Omega$ 的平方能量伸展生产项为 $-4\int FJ\Omega\,d\mu$；在分离见证中该项为零，**不等于整个联合演化被控制**。

**子项及压缩记录：** $T_{R,z}=-\int_{r<R}u^\theta J_rV\,d\mu$，$Q_R=\int_{r<R}|u^\theta V|^2d\mu$；$|T_{R,z}|\le\|J_r\|_2\sqrt{Q_R}$。定义
$$W(r,t)=\sup_z|\Gamma(r,z,t)|,\quad B_R=\int_0^R W^2/r^2\,dr,\quad \Sigma_R^2=\int_0^R W^2/r\,dr,$$
$$m_R(k)=\int_0^R\frac{W^2}{r}\min\{1,(|k|r)^{-1}\}\,dr,\quad M_R=\int_{\mathbb R}k^2m_R(k)\|\widehat\Omega(\cdot,k)\|_{L^2(rdr)}^2dk.$$
$k=0$ 的 min 取1，其加权贡献为零。$M_R$ 与后文手稿中的 $M=\|\Gamma\|_\infty$ 不同。历史能量权重 $\lambda_E>0$（原材料记 $\lambda$）与后文尺度参数 $\lambda$ 不同。

**历史恢复候选（#13）：** $A_{\lambda_E}=\|J\|_2^2+\lambda_E\|\Omega\|_2^2$；候选目标是
$$T_{R,z}\le \eta_J\nu\|\nabla J\|_2^2+\eta_\Omega\lambda_E\nu\|\nabla\Omega\|_2^2+g_RA_{\lambda_E}+f_R,$$
其中 $g_R,f_R\ge0$，须独立于待证能量有界性而可积，所有吸收份额联合计费。其逐时/累计、带符号/绝对值接受规则仍未冻结绑定；原消费者不可擅自换为 $Q_R$、$M_R$ 或 $B_R^2$。证据 C。#13 是历史恢复记录，不是已恢复全部早期研究正文；#14—20 均为此方向的未绑定审计。

## 2. 此前承重结果与失败作用域

以下早期 # 编号是 BRK 候选记录，不是 NS 步骤编号；不强行把两者逐项对应。完整早期证据均以 `historical_sources/extracted/` 中原文件为准。108—111 的步骤归属来自已恢复复盘和校正文本，不冒称原始逐步聊天记录。

### R1. 独立径向预算（NS-108；候选 #14）

令 $H_R=\int_{r<R}|u^\theta/r|^2d\mu$，$Z_R=\int_{r<R}|\partial_z u^\theta|^2d\mu$。对轴向切片 $H^1(\mathbb R)$ a.e.、几何项和轴向导数可积的轴对称场：
$$B_R\le2\sqrt{H_RZ_R}\le H_R+Z_R\le\|\nabla u\|_2^2.$$
最后范数为真实三维速度梯度在抑制 $2\pi$ 后的平方积分。理由为一维 FTC/Sobolev 上确界界与加权 CS；$W^2/r^2=\sup_z|u^\theta|^2$。若同一无外力 NS 轨道满足能量不等式，$E_{\rm kin}=\frac12\|u(0)\|_2^2$，则 $\int_0^T B_Rdt\le E_{\rm kin}/\nu$。

若 $0\le W\le\varepsilon$ 且 $B_R<\infty$，则
$$\Sigma_R^2\le\varepsilon^2\log(1+RB_R/\varepsilon^2).$$
这是放松的径向权重类的锐上界：固定 $B_R$ 时按比值 $r$ 把权重集中至外侧区间 $[a_*,R]$，$a_*=(R^{-1}+B_R/\varepsilon^2)^{-1}$，$W^2=\varepsilon^2\mathbf1_{[a_*,R]}$ 取等。**不是** NS 轨道或固定光滑场类的等号实现。能量归一化修正：不要把 $E_{\rm kin}/\nu$ 写为 $E_{\rm kin}/(2\nu)$；若 $E_0=\|u_0\|_2^2$，后者才以 $E_0$ 成立。

消费者：固定频带独立支付、近轴径向包络。证据 A + S + L-local-archive（#14 的 Lean 只覆盖抽象标量预算及测度单调传递等，不覆盖完整切片/物理梯度绑定）；锐权重结论 A-candidate，源于复盘。文件 `NS_BUDGET_ELLIPTIC_AUDIT.md`，`results/ns_budget_audit/`。

### R2. 频率分辨椭圆核（NS-109；#15）

对 $\kappa>0$，$A_r=\partial_{rr}+3r^{-1}\partial_r$；正则轴、无穷远衰减 Green 逆，源 $h\in C_c^\infty((0,\infty))$ 后按 $L^2(s\,ds)$ 稠密性扩张点值：
$$|\kappa^2(\kappa^2-A_r)^{-1}h(r)|^2\le24\kappa^2\min\{1,(\kappa r)^{-1}\}\|h\|_{L^2(sds)}^2,\quad r>0.$$
常数24不主张最优。Green 表示最初用 $s^3ds$，换到源空间 $sds$ 时核为 $\kappa^2(s/r)I_1(\kappa\min(r,s))K_1(\kappa\max(r,s))$，此测度转换不可错置。由 $\widehat{U_z}=k^2(k^2-A_r)^{-1}\hat\Omega$、单位化 Plancherel、Tonelli 及 $|u^\theta|\le W/r$ 得
$$Q_R\le24M_R,\qquad |T_{R,z}|\le\sqrt{24}\|J_r\|_2\sqrt{M_R}.$$
对固定 $K_0>0$，$|k|\le K_0$ 时 $k^2m_R(k)\le K_0B_R$，故固定频带份额 $\le K_0B_R\|\Omega\|_2^2$；其时间系数由 R1 控制。源边界、轴上合法性、时间可测及同一解仍需绑定。**supersession：** #15 的解析估计填补 #14 当时未证明的径向点值界，不使 #13 的完整消费者成为已验收。证据 A + N + L-local-archive（仅条件性标量 near/far 与合成引理；Bessel/Green、Plancherel、完整算子未 Lean）。文件 `NS_RADIAL_ENVELOPE.md`，`results/ns_radial_audit/`。

### R3. 频率消费者静态严格分离（NS-109—110 复盘）

$D_{\rm old}=\Sigma_R^2\|\Omega_z\|_2^2$，$D_{\rm freq}=M_R\le D_{\rm old}$。固定非零光滑紧支撑旋流，取轴外紧支撑光滑 $\phi(r),\zeta(z)$ 的非零剖面及 $y_n=n^{-5/2}\phi(r)\zeta(z)\cos(nz)$；由流函数构造相容子午场。保持固定旋流、基本能量与瞬时 $H^1$ 预算，$\|\Omega_n\|_2\asymp n^{-1/2}$、$\|\Omega_{n,z}\|_2\asymp n^{1/2}$，因而 $D_{\rm old}\asymp n$ 而 $D_{\rm freq}=O(1)$（R2 的频率权重或 $M_R\le B_R\|\Omega\|_2\|\Omega_z\|_2$）。消费者：证明旧粗包络控制强于频率分辨充分控制；不将反向关系当等价。证据 A-candidate/旧复盘；完整原构造未恢复，须重审具体固定预算及支撑。不是统一 $H^2$ 预算下的分离，不是时间累计分离。NS-110 还报告高频交互产生低频的障碍；其原始精确命题和完整见证未定位，记 C，不据此排除所有低频路线。

### R4. 移动频带与 B² 预算障碍（#16）

令 $X=\|\Omega\|_2,Y=\|\Omega_z\|_2,B=B_R$。在可测有限量的 Fourier 域，
$$M_R\le BXY\le dY^2+\frac{B^2}{4d}X^2\quad(d>0).$$
与 R2 合成（固定 $\eta_J,\eta_\Omega,\lambda_E,\nu>0$）：
$$|T_{R,z}|\le\eta_J\nu\|\nabla J\|_2^2+\eta_\Omega\lambda_E\nu\|\nabla\Omega\|_2^2+\frac9{\eta_J^2\eta_\Omega\lambda_E\nu^3}B_R^2\|\Omega\|_2^2.$$
可测截止 $K(t)>0$ 若 $m_R(K,t)\le d$，则 $M_R\le KB_RX^2+dY^2$；粗选 $K=\max(K_0,B_R/d)$ 引入 $K_0B_R+B_R^2/d$。不能从 R1 自动得到新 $L^2_t$ 预算。

精确分离器：$R=1,N\ge2,t\in(0,1/N)$ 上令 $W_N^2=4d\mathbf1_{[1/N,2/N]}$，$\widehat\Omega_N=h(r)\mathbf1_{N\le|k|\le2N}/\sqrt{2N}$，$\|h\|_{L^2(rdr)}=1$（如 $2e^{-r^2}$），区间外为零。$B_N=2dN,X_N^2=1,Y_N^2=7N^2/3,M_N=3dN^2$，$\int B_N=2d$，$\int(M_N-dY_N^2)=2dN/3\to\infty$。由此否定“仅共同 $L^1(B)$ 与有界 $X^2$ 就可对全部独立包络数据统一支付”的命题。证据 A + S + L-local-archive（代数子引理）+ X-scope。W、Ω未由同一速度场实现，更非真实 NS 轨道；不能否定原 signed T 或其他实际结构的支付路线。文件 `NS_MOVING_BAND.md`、`results/ns_moving_band_audit/`。

### R5. 同一瞬时速度场中的相对位置障碍（#17）

固定 $a,b>0$，$L\in\mathbb R$，$y=a e^{-r^2-z^2}$，$u^\theta=br e^{-r^2-(z-L)^2}$，子午流由统一公式给出。$U=2az e^{-r^2-z^2}$，$V=2a(1-2z^2)e^{-r^2-z^2}$，$\Omega=a(10-4r^2-4z^2)e^{-r^2-z^2}$。各场均轴上光滑、无散度、Schwartz。$W=br^2e^{-r^2}$、完整 Ω、全空间基本能量、梯度及 J/Ω 范数与 $L$ 无关。

取 $R=1$，$c_Q=(1-5e^{-4})/32$，$c_T=(1-4e^{-3})/18$：
$$Q_1(L)=\frac{a^2b^2c_Q\sqrt\pi}{8}(4L^4-4L^2+11)e^{-L^2},$$
$$T_{1,z}(L)=\frac{16ab^2c_T\sqrt\pi}{27\sqrt3}L(4L^2-9)e^{-2L^2/3}.$$
局部两项之和另为 $32ab^2c_T\sqrt\pi L(L^2-3)e^{-2L^2/3}/(9\sqrt3)$，不可混淆。$Q_1(1)=e^{-1}Q_1(0)>0$，$Q_1(L)\to0$；$L=\pm1$ 的 Q 相同而 T 子项反号；$T_{1,z}(0)=0$ 但 Q>0。消费者：投影 $(W,\Omega)$ 无法精确恢复 Q 或 signed 子项，甚至不能有统一 $cQ\le|T_{1,z}|$ 的正系数。证据 A + S + L-local-archive（抽象恢复与多项式子引理）+ X-scope。不是不能给充分上界，也不是时间轨道分离。文件 `NS_JOINT_LOCATION.md`、`results/ns_joint_location_audit/`。

### R6. 重叠演化及黏性反查（#18）

此处 $f=u^\theta$，不是后文径向 $f_\delta$。令 $\mathcal D=\partial_t+u^r\partial_r+u^z\partial_z$，$\Delta_a=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}$，$h=fV$。足够光滑无外力 NS：
$$\mathcal Df=\nu(\Delta_a-r^{-2})f-Uf,\quad \mathcal DV=\nu L_5V+\partial_z(f^2/r^2)-p_{rz}/r.$$
后式通过保留输运交换项得到自伸展消去，非局部压力与旋流源仍在。
$$\mathcal D(h^2/2)=\nu\Delta_a(h^2/2)-\nu|\nabla h|^2-2\nu h\nabla f\cdot\nabla V+2\nu hfV_r/r-\nu h^2/r^2-Uh^2+hf\partial_z(f^2/r^2)-hf p_{rz}/r.$$
固定 R、轴向衰减、内轴边界合法时，$Q_R'/2$ 等于上述非 Laplace 项积分加外边界 $R\int[\nu hh_r-u^rh^2/2]_{r=R}dz$。这不是闭合预算。

#17 初值的精确 Stokes 演化：$s=1+4\nu t$，$y_s=a s^{-5/2}e^{-(r^2+z^2)/s}$，$f_s=b r s^{-5/2}e^{-[r^2+(z-L)^2]/s}$。令 $P(x)=4x^2-4x+11,C=a^2b^2\sqrt\pi/256$，
$$Q_1^{\rm Stokes}=Cs^{-19/2}[1-(1+4/s)e^{-4/s}]P(L^2/s)e^{-L^2/s}.$$
初始黏性导数为 $2\nu Ce^{-L^2}[(1-5e^{-4})P_1(L^2)-32e^{-4}P(L^2)]$，$P_1(x)=8x^3-100x^2+106x-209$。$L=4$ 时括号 $8655-74347e^{-4}>0$；$L\to\infty$ 时黏性导数/( $L^2Q_1(0)$ ) $\to4\nu$。否定对全部该族的单调黏性重叠、仅靠这些平移不变量的统一有限齐次黏性系数。Stokes 族**不是 NS 轨道**：在指定 $a=b=1,L=4,r=1/2,z=0,s=1$ 旋流非线性残差为 $6e^{-33/2}$。证据 A + S + L-local-archive（局部代数及条件正性）+ X-scope。#18 v01 结构相等比较过早中止，v02 为后续归档；不是数学反例。文件 `NS_OVERLAP_EVOLUTION.md`、`results/ns_overlap_evolution_audit/`。

### R7. 真实初始压力与反向配对（#19）

沿用 R5 初值和 $a,b>0,R=1$。令 $G=e^{-2(r^2+z^2)}$，$H_p=\frac14\int_0^1e^{-2v^2(r^2+z^2)}dv$，下标 L 为 z 平移；全空间衰减 Poisson 压力为
$$p=a^2[(7/4)H_{p,zz}+(1/4-r^2)G]-(b^2/4)[G_L+(H_{p,L})_{zz}].$$
在充分光滑局部 NS 解具有该初值并满足求导合法性的条件下，NS-consistent 初始 $Q_1'$ 的非黏性项在 $L\mapsto-L$ 下反号，黏性项不变。$Q_1'(+4)+Q_1'(-4)=2D_{\nu,a,b}(4)>0$，其中 $D_{\nu,a,b}(4)$ 是 R6 真实黏性导数；至少一个真实初始导数为正，无需数值积分确定哪一个。消费者：排除整个光滑初值族上的普适重叠单调性。证据 A-conditional + S + N + L-local-archive（反向配对及正性子引理）。不能由初始 jet 推出长期轨道或反稀疏；单个压力积分的数值符号不升级为严格证书。文件 `NS_PRESSURE_JET.md`、`results/ns_pressure_jet_audit/`。

### R8. 旋流势独立质量及短时间源（#20）

仍记 $f=u^\theta$，定义不同于截断的旋流势
$$\chi_{\rm sw}(r,z,t)=-\int_r^\infty f(s,z,t)^2/s\,ds\le0.$$
全空间衰减 $K=(-\Delta)^{-1}$，足够光滑衰减与轴上正则使 Poisson 和导数合法，则 $p_{\rm swirl}=\chi_{\rm sw}+K\partial_{zz}\chi_{\rm sw}$；
$$\mathcal DV=\nu L_5V-(p_{\rm poloidal})_{rz}/r+\mathcal R_\chi,\qquad \mathcal R_\chi=-r^{-1}\partial_{rz}(K\partial_{zz}\chi_{\rm sw}).$$
局部旋流源与势的局部梯度精确消去；剩余非局部响应未支付。Tonelli 给出 $\|\chi_{\rm sw}\|_{L^1(d\mu)}=\frac12\|u^\theta\|_2^2\le E_{\rm kin}$，有限时间积分 $\le TE_{\rm kin}$；不是响应导数或压力功预算。

纯旋流初值 $u^r=u^z=0,f_0=re^{-r^2-z^2}$：$V_0=0$，$V_t(0)=\int_0^1(-12v^6z+16v^8z^3)e^{-2v^2(r^2+z^2)}dv$，在 $r=z=1/2$ 非零。若同一真实局部解允许所需二阶求导/强收敛，$Q_1(0)=Q_1'(0)=0$ 而 $Q_1(t)=C_*t^2+o(t^2)$，$C_*=\int_{r<1}f_0^2\mathcal R_{\chi_0}^2d\mu>0$。否定在该类上仅有齐次 $Q'\le gQ,g\in L^1$ 的普适传播，无论 g 如何依赖这些初始量；不否定独立加性源、带符号估计或更强联合状态量。证据 A-conditional + S + N + L-local-archive（局部标量引理）；未建立完整实际轨道。文件 `NS_SWIRL_POTENTIAL.md`、`results/ns_swirl_potential_audit/`；v01 的 CAS 端点问题保留在历史报告，v02 为归档，非数学反例。

## 3. 第一篇独立数学论文：NS-111—117 的冻结命题

**依据：** 已恢复 `historical_sources/manuscript_v0.1a_original.txt` 和第114步审稿文本；v0.1b/英文最终原稿未取回，以下按已知声明及修订记录重建，标签 A-candidate。原稿独立专家复核及首创性审查仍开放。不能把历史审稿意见或经典 Fourier 相位不唯一性称为新定理的外部认证。

### 3.1 精确对象和三类恢复误差

取 $0<\varepsilon\le1,K>1$。$X_{\varepsilon,K}$ 为实值无散度轴对称 Schwartz 瞬时场，旋流径向支撑 $[0,1/2]$，方位涡量支撑 $[1,2]$；定义
$$M=\|\Gamma\|_\infty,\quad \lambda=(\|F\|_2\|J\|_2)^{1/2},\quad M_1=(1+M)\|u\|_2,\quad M_0=(\|J\|_2+\|\Omega\|_2)M_1^3,$$
$$D_\varepsilon=\varepsilon(\|J_r\|_2+\|J_z\|_2)\|\Omega_z\|_2>0,\quad C_\varepsilon=T/D_\varepsilon.$$
要求 $M\le\varepsilon,\lambda\le\varepsilon K$。记录
$$\mathcal N=(\|u\|_2^2,M,M_0,M_1,\lambda,\|J_r\|_2,\|J_z\|_2,\|\Omega_z\|_2),$$
$$\Pi=(W,\Omega,|\widehat F(r,k)|,\mathcal N),\quad \Pi_Q=(\Pi,(Q_R)_{R>0}).$$

**定理1：** 存在独立于 ε,K 的 $0<c\le C,K_0>1$，所有 ε∈(0,1]、K≥K0，
$$c\sqrt{\log K}\le\inf_{G}\sup_{u\in X_{\varepsilon,K}}|C_\varepsilon(u)-G(\Pi(u))|\le C\sqrt{\log K}.$$
同阶上下界还分别适用于 $(|C_\varepsilon|,\Pi)$ 与 $(C_\varepsilon,\Pi_Q)$。G 遍历记录像上的所有实值函数，不假设可计算/连续。**没有**声明 $(|C_\varepsilon|,\Pi_Q)$ 的同阶下界。上下界是归一化消费者的恢复误差，不是物理功在固定能量预算上的增长结论。

**定理2：** 任给 η>0、固定 ε∈(0,1]，存在 $K_S\to\infty,u_S\in X_{\varepsilon,K_S}$，
$$\liminf_{S\to\infty}\frac{|\int u_S^\theta J_{S,r}U_{S,z}d\mu|}{\|J_{S,r}\|_2\sqrt{Q_\infty(u_S)}}\ge1-\eta.$$
见证可成对使 Π_Q 精确相同而 T 精确反号。实际相容性本身不能提供统一严格小于1的 Cauchy–Schwarz 常数。第118—119步替代构造拟加强为极限1及 $1-O(1/S)$；尚未修改原稿冻结目标。

### 3.2 上界：独立于见证构造的承重事实（P02）

设 k≠0，$v=\widehat U(\cdot,k), A_k=\partial_{rr}+r^{-1}\partial_r-k^2$。对正则轴、无穷衰减的 v（$v_r(0)=0$），直接分部积分：
$$\|A_kv+2v_r/r\|_{rdr}^2=\|A_kv\|_{rdr}^2+8\int_0^\infty |v_r|^2dr/r+2k^2|v(0)|^2.$$
由 $A_kv+2v_r/r=ik\hat\Omega$ 与 Plancherel，$\|U_r/r\|_2\le\|\Omega_z\|_2/\sqrt8$。标准零阶 Hankel 变换用 $|J_0|\le1$、$\int_0^\infty s/(s^2+k^2)^2ds=1/(2k^2)$ 得 $\sup_r\|U_z(r,\cdot)\|_{L^2_z}\le\|\Omega_z\|_2/\sqrt2$。
$$\int W^2dr/r^3\le2\|F\|_2\|J\|_2=2\lambda^2,\quad \int_0^1W^2dr/r\le\varepsilon^2(2+\log K).$$
第二式在 $1/K$ 分割。于是
$$|T|\le\varepsilon\left[\sqrt{(2+\log K)/2}\,\|J_r\|_2+\|J_z\|_2/\sqrt8\right]\|\Omega_z\|_2.$$
G=0 即全部上界。A；Hankel、复数 Fourier、轴线边界等完整 Lean 未做。上界本身不作为原创性主张。此上界与 R2 的频率核估计并列，不互相假冒为对方的形式证明。

### 3.3 原见证与 supersession（P03—P07）

原 v0.1a 路线：固定 $h\ge0,h\not\equiv0$，$h\in C_c^\infty((1,2))$，固定实偶非零 Schwartz $A_0$，$\operatorname{supp}\hat A_0\subset\{1\le|k|\le2\}$。令 Ω=h A0，以五维径向提升的 $(-\Delta_5)^{-1}$ 构造 y，轴向谱隙保证 Schwartz。$H(z)=U_z(0,z)$，
$$\widehat H(k)=\frac{|k|^3}{2}\widehat A_0(k)\int_1^2 K_1(|k|s)h(s)s^2ds.$$ 
故 H 非零、实偶、零均值。对 $0\le r\le1/2$ 有 $|V-H|\le C_Nr^2(1+|z|)^{-N}$、$|U_r|\le C_Nr(1+|z|)^{-N}$。$V$ 偶、$U_r$ 奇。选 $B=\zeta H'$（非负偶紧支撑 ζ，B 非零），$I_B=\int B'H=-\int\zeta |H'|^2<0$；或截断 $-\int_{-\infty}^zH$ 得近匹配。

设 $\delta=e^{-S}\le1/4,\ell=\delta^{-4},\gamma=c_0\varepsilon$；$\chi$ 固定偶光滑截断，1于 r≤1/4、0于 r≥1/2；$f_\delta=\chi/(r^2+\delta^2),g_\delta=-\chi\log(r^2+\delta^2)/2$；$A$ 实偶紧支撑平台在原点为1。$F^\sigma=\gamma[f_\delta A(z/\ell)+\sigma g_\delta B(z)],\sigma\in\{+1,-1\}$；辅助剖面先固定，再取足够小固定 c0 使 M≤ε。全部见证为同一个速度/涡量相容的瞬时对象。反射 $F^-(r,z)=F^+(r,-z)$，Π_Q 相同、T 反号。纯背景及纯扰动项奇偶消失；大 S 时平台在 B 支撑内恒1。由径向共同对数积分得 $T^\sigma=\sigma\gamma^2(S|I_B|+O(1))$，$\|J_r\|_2^2=\gamma^2(S\|B'\|_2^2+O(1))$，$\|J\|\asymp\gamma,\|J_z\|=O(\gamma),\|F\|\asymp\gamma\delta^{-3}$，$\lambda\asymp\varepsilon e^{3S/2}$。选 $S=(2/3)\log K-C_*$ 保证尺度条件，$|C_\varepsilon|\asymp\sqrt{\log K}$。$Q_\infty=\gamma^2(S\|H\|_2^2+O(1))$。近饱和通过截断反导数使 $|\langle B',H\rangle|/(\|B'\|\|H\|)$ 任意接近1；选择 η 所需 B，再固定 c0，再取 S→∞。

只平移旋流至轴向无穷远时 Π 不变，固定 δ 下 T→0；因此绝对值消费者的 Π 恢复同样有障碍。平移不保证 Π_Q 不变。一般纤维振幅下界：同记录两值相差 d，则任意 G 的最大误差≥d/2（不是独创逻辑事实）。全空间分离见证不是正则性轨道；反射、平移不能自动保留同一 parent 的动力学历史。

预算审计：原见证 $\|u\|_2^2\asymp1+\varepsilon^2e^{4S}S$，$M_0\asymp(1+\varepsilon^2e^{4S}S)^{3/2}$；固定 ε 时不统一有界。取 ε_S=e^{-2S}/\sqrt S 可保 M0、能量，但不保基础瞬时耗散；ε_S=e^{-3S} 可保后续同型构造的 F 范数和基本梯度，而 $|T|\asymp S e^{-6S}\to0$。这是幅值可缩的静态归一化障碍，不是固定 ε 临界动力学分离。完整原稿仍需逐项复核上述预算和常数。NS-117 另提过五维球面平均/Fourier 调和内核替代 Bessel；第118步进一步用高斯角平均替代，该替代只针对下界构造，原上界不变。

## 4. NS-118—126 时间线与 supersession

日期均以 Asia/Shanghai 为准；精确任务提交时刻由回执的 `created` 转换，不能当作解析推导或完成时刻。没有可追溯独立时间戳的研究步骤仅冻结相对次序。前期资料中的 NS 步骤与 BRK 候选号分别计数。

| 步骤 | 时间/顺序 | 结果与证据 | supersession / 当前用途 |
|---|---|---|---|
| 108 | 118 前 | 独立物理预算、径向放松锐界，R1 | 保留，非 NS 临界历史最优性 |
| 109—110 | 108 后 | 频率分辨消费者与低频障碍，R2—R4 | 固定低频预算仍成立；移动频带需新支付 |
| 111—113 | 114 前 | 分离支撑的伸展下界及其改进 | 收束为论文定理1、2的候选证明；旧逐步原文未齐 |
| 114 | 11-28 04:06:40 的审稿文本文件可定位 | 解析审稿、缺口清单 | 审稿不是证明替代 |
| 115 | 11-28 04:11:05 的 v0.1a 原稿文件可定位 | 修订原稿 | 实际文件归档 |
| 116—117 | 118 前；历史上下文记录 04:28、04:30 附近 | v0.1b 及英文版声明、上界常数、下界替代思路 | 保留为候选主定理版本；最终原文件待取回，不以重建冒充原稿 |
| 118 | 117 后 | Gaussian 调和子午流、直接相位匹配，A-candidate | 下界构造替代 Bessel/五维逆；上界未替代 |
| 119 | 118 后 | 五项对齐残差、定量近饱和，A-candidate；符号/数值 S-reported | 用范数对齐与极化代替逐项伸展积分；仍需独立范数渐近 |
| 120 | 119 后 | 对数内核闭式积分、误差、有限尺度传递阈值，A | 作为正式解析模板规格 |
| 121 | 11-28 05:08:31、05:08:53 | 两份真实标量 Lean，今 L-historical | 仅 P04-c 条件代数传递，不能代替函数绑定 |
| 122 | 121 后 | 解析验证能力规格，C | 非新增数学定理 |
| 123 | 05:39:50 | 实际径向内核 Lean，今 L-historical | 其证明被 125、126 真实纳入新链 |
| 124 | 123 后 | 截断缺陷与三项预算的有理常数，A | 替代分散的环带估计 |
| 125 | 06:11:24 本地、06:13:57 远程 | 完整截断积分，19项审计；今独立 L-historical | v1.6 组合链重验；提出乘积提升 |
| 126 | 06:35:00 本地、15:26:26 远程 | 真实乘积测度、MemLp、范数及一般有限和，29项审计，L-current | P04-a.1—5 与 P04-b.1 的当前可复用链；五项具体实例仍开放 |

注意：旧 #14—20 的精确数学内容在第2节及归档中；其本地登记序号、运行报告优先于跨会话叙述。第121—126步 task 的完整时间（微秒）、请求名、成本及摘要在证据索引。不把提交次数、审计声明数当成独立成果数量。

### 4.1 NS-118：显式调和子午流（P03 候选替代）

取 $q(s,z)=e^{s^2-z^2}\cos(2sz)$，满足 $q_{ss}+q_{zz}=0$。定义
$$Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)d\theta.$$
对 r>0，$\partial_\theta q_s=-r\sin\theta q_{ss}$，角度分部积分给出 $Y_{rr}+Y_{zz}=-3Y_r/r$，即 $L_5Y=0$。取固定实偶光滑径向截断 ρ=1 于 |r|≤1、0 于 |r|≥2，$y=\rho Y$。使用第1节的流函数公式得无散度子午流、$\Omega=-L_5y$ 支撑于 [1,2]。y 在 r 为偶光滑，径向有界支撑、轴向 Gaussian 衰减（任意有限阶导数由多项式乘 Gaussian 控制）；Cartesian 恢复为 Schwartz。轴线上
$$H(z)=V(0,z)=(2-4z^2)e^{-z^2},\quad B(z)=-2ze^{-z^2},\quad B'=-H,\quad H(0)=2.$$
H 实偶、B 实奇，$\int Hdz=0$。V 偶、$U_r$ 奇；对 r≤1/2，$|V-H|\le C_N r^2(1+|z|)^{-N}$、$|U_r|\le C_Nr(1+|z|)^{-N}$。常数依赖固定 ρ、N，不依赖 δ/ε。Ω 不恒零：若 $L_5y=0$ 全空间，乘 y 在 $r^3drdz$ 下分部积分得梯度为0，衰减与 $y(0,0)=1$ 矛盾。快速轴向衰减又推出 $\|\Omega_z\|_2>0$。替换原非负可分离 Ω 和谱隙辅助性质；二者不是定理1、2对象类前件。

仍取原 fδ,gδ,γ,ℓ，但背景换为 $A(z)=e^{-z^2}, A_\ell=A(z/\ell)$，$F^\sigma=\gamma(f_\delta A_\ell+\sigma g_\delta B)$，不再使用紧支撑 B 或平台。$\sigma=\pm1$，固定 0<δ≤1/4。完整交叉项必须保留：
$$T^\sigma=\sigma\gamma^2\int r^2[(fg'A_\ell B'+gf'BA_\ell')V-fg(A_\ell B''+BA_\ell'')U_r]drdz.$$
$|A_\ell-1|\le z^2\ell^{-2}$、$|A_\ell'|\le2|z|\ell^{-2}$、$|A_\ell''|\le2\ell^{-2}+4z^2\ell^{-4}$。近轴加权衰减与 $\int r^2|fg'|=O(1+S)$、$\int r^2|gf'|=O((1+S)^2)$、$\int r^3|fg|=O(1)$ 使新增交叉误差为 $O(\gamma^2(1+S)^2\ell^{-2})$。尺度与原记录不变量保持。高斯 $m:=\|H\|_{L^2_z}^2=3\sqrt{\pi/2}$，拟得 $T^\sigma=\sigma\gamma^2(mS+O(1))$ 及近饱和比→1。消费者：主定理下界和真实重叠；证据 A-candidate，未 Lean 核验 P03 或完整见证，Gaussian 矩也未验收。

### 4.2 NS-119：实际五项对齐残差（P04-b 主目标）

记 $j=J_r^\sigma,h=u^{\theta,\sigma}V=rF^\sigma V$，$e=g_\delta'+rf_\delta$，$G=(j+\sigma h)/\gamma$（γ>0）。由真实导数 $j=\gamma(-f_\delta'A_\ell'+\sigma g_\delta'H)$，精确恒等式：
$$\boxed{G=-f_\delta'A_\ell'+\sigma eH+\sigma rf_\delta A_\ell(V-H)+\sigma rf_\delta(A_\ell-1)H+rg_\delta BV.}$$
第五项无 σ，因 σ²=1。第128步必须实际构造与 δ 无关的非负 $D_*,V_*\in L^2(dz)$，满足 r≤1/2 时 $|V-H|\le r^2D_*$、$|V|\le V_*$，并有 $BV_*\in L^2$。证明用五个可分离非负因子乘积支配 G（第7节），得到 $\|G\|_2^2\le C_R$，$C_R$ 不依赖 δ,ε,S。由 $B'=-H$、奇偶正交和径向误差分别证明
$$\|j\|^2=\gamma^2(mS+O(1)),\quad \|h\|^2=\gamma^2(mS+O(1)).$$
**必须独立证明这两个平方范数的有界加性误差；仅对齐残差 $O(1)$ 只够产生 $O(\sqrt S)$ 的平方范数交叉误差。** 由极化 $-2\sigma\langle j,h\rangle=\|j\|^2+\|h\|^2-\|j+\sigma h\|^2$ 得径向带符号主项。另一项用 P02 和 $\|J_z\|=O(\gamma)$ 控制：$|\int u^\theta J_z U_r|\le\varepsilon\|J_z\|\|U_r/r\|=O(\gamma^2)$（固定 $c_0$）。所以全 T 的带符号渐近不丢项。近饱和 $1-C/S\le |\langle j,h\rangle|/(\|j\|\|h\|)\le1$。常数依赖固定剖面；S 大且正分母。

证据 A-candidate（已有完整自然语言解析路线）；先前会话报告 10 项符号及两档求积等诊断，原日志/脚本未定位，**只列 S-reported，不认证其实际执行或数值表**。后续 Lean 只通过以下子链，不是全残差通过。

### 4.3 NS-120、121、123：对数内核与传递阈值

对所有实数 a>0、δ>0，令 x=δ²/a²、$I=\int_0^a r^3/(r^2+\delta^2)^2dr$，$L=-\log\delta+\log a-1/2$。精确式
$$I=L+R(x),\quad R(x)=\tfrac12(\log(1+x)+x/(1+x)),\quad0\le R(x)\le x.$$
原函数 $P(r)=\frac12[\log(r^2+\delta^2)+\delta^2/(r^2+\delta^2)]$；真实导数、端点、可积性和 $0\le\log(1+x)\le x$，$0\le x/(1+x)\le x$。内核 χ=1 时 $-r^2fg'=r(g')^2=r^3f^2=r^3/(r^2+\delta^2)^2$。此处不需要 δ≤a。任务 `lean_5226a5919d944a30850483deac98a84e` 的精确声明和 6 项公理审计为 L-historical，证明在 v1.6 组合链中已重验（L-current）。消费者：三个承重径向积分的共同内核。

标量传递 P04-c：记 $A_j=\gamma^{-2}\|j\|^2,B_h=\gamma^{-2}\|h\|^2,P=-\sigma\gamma^{-2}\langle j,h\rangle,R_G=\gamma^{-2}\|j+\sigma h\|^2,L=mS$。若 $A_j\ge L-C_j,B_h\ge L-C_h,R_G=A_j+B_h-2P,R_G\le C_R,L\ge C_j+C_h+C_R$，则 $2P\ge L$。历史实际 Lean `lean_e7cc06dbd58a461fa83ef9fc92681f90`。令实数 a,b 分别为归一化范数（此处不是截断半径），$R_G=a^2+b^2-2P\le C_R$，则 $2ab\le2P+C_R$（平方非负），历史实际 Lean `lean_11b0ffebc0344ba8a041b470b14c60da`。若两范数非负且 $mS\ge2\max(C_j,C_h)>0$，实际 $ab\ge mS/2$，因而 $|P|/(ab)\ge1-C_R/(mS)$。最后的具体范数实例、除法与阈值需另外绑定，不能标为已验收。两份历史证据均是条件实代数，不含 L²、PDE。第122步只是提出解析模板规格。

### 4.4 NS-124、125：完整有限截断积分定理（P04-a.1—5）

固定 a=1/4,b=1/2，$0<\delta\le a$。**正式前件** χ:ℝ→ℝ、$C^1$，χ=1 于 [0,a]、χ=0 于 r≥b，$C_0,C_1\ge0$ 且对 r≥0 有 $|\chi|\le C_0,|\chi'|\le C_1$；没有 0≤χ≤1 或单调性假设。沿用 fδ,gδ 定义和真实 e=deriv g+rf，
$$e=-\tfrac12\chi'\log(r^2+\delta^2),\quad e|_{[0,a]\cup[b,\infty)}=0,\quad |e|\le2C_1,\quad r^2|f|\le C_0\ (r\ge0).$$
定义真实有限区间积分
$$I_1=-\int_0^b r^2fg'dr,\ I_2=\int_0^b r(g')^2dr,\ I_3=\int_0^b r^3f^2dr,$$
$$X=\int_a^b r^2fe\,dr,\ Y=\int_a^b re^2dr,\ Z=\int_a^b r^3f^2dr.$$
（本节 Y 与118的调和函数 Y 不同；正式 Lean 定义为 `BRKCutoff.Y`。）
$$I_1=I_3-X,\quad I_2=I_3-2X+Y,\quad I_3=I(a,\delta)+Z,\quad I_2+I_3-2I_1=Y,$$
$$|X|\le C_0C_1/2,\quad0\le Y\le3C_1^2/8,\quad0\le Z\le C_0^2.$$
$$\begin{aligned}|I_1-L|&\le C_0^2+C_0C_1/2+\delta^2/a^2,\\|I_2-L|&\le C_0^2+C_0C_1+3C_1^2/8+\delta^2/a^2,\\|I_3-L|&\le C_0^2+\delta^2/a^2.\end{aligned}$$
原理：环带内 $1/16\le r^2+\delta^2\le5/16$，$|\log(r^2+\delta^2)|/2\le2$；结合点值、实际积分分割、导数与连续可积性。NS-125 远程 `lean_3567f1e01bd544d6a440148052b06ab7`、本地 `lean_4f6164de9ae7462d89f689ce8ed02297`，19项实际公理审计。旧回执 L-historical；NS-126 同链重验后相同声明为 L-current。完整 checked statements、Hyp 与源码在各自回执目录。不把有限 I1/I2/I3 到全正半轴所有积分/具体场的形式绑定声称已完成；下一节只已完成 e 的正半轴平方积分绑定。

### 4.5 NS-125.1—125.3、NS-126：真实测度与可分离包络（P04-b.1）

Lean 实际定义 `BRKProduct.radial = (volume.restrict (Ioi 0)).withDensity (fun r => ENNReal.ofReal r)`，`cylindrical = radial.prod volume`，有 σ-finite 实例。它在 r>0 等于 r dr，r≤0 无测度；省略2π。对上节 Hyp、δ 的每一实例，证明 e 的 `MemLp e 2 radial`，实际平方积分等于 Y。对任意 `H : ℝ → ℝ` 满足 `MemLp H 2 volume`，证明 E(r,z)=e(r)H(z) 的 `MemLp E 2 cylindrical`（结论非假设），以及
$$\int E^2d\mu=\|E\|_{L^2(d\mu)}^2=Y\|H\|_{L^2(dz)}^2\le(3/8)C_1^2\|H\|_{L^2(dz)}^2.$$
范数为真实 `Lp.toLp`；不只积分标量。一般引理125.3：任意 n∈ℕ（含0），p,q:Fin n→(ℝ→ℝ)，每个 pᵢ∈MemLp₂(radial)、qᵢ∈MemLp₂(volume)，逐点非负；G:ℝ×ℝ→ℝ 在 cylindrical 下 AEStronglyMeasurable，a.e. $|G(r,z)|\le\sum_i p_i(r)q_i(z)$，则 G∈MemLp₂(cylindrical)，且
$$\|G\|^2\le n\sum_i\|p_i\|^2_{radial}\|q_i\|^2_z.$$
真实 Tonelli/Fubini、平方和 Cauchy–Schwarz、积分单调性与 Lp 商类范数绑定。形式声明 `BRKProduct.candidate, cutoff_norm, radial_sq, product_memLp, product_sq, norm_sq, finite_sum_bound, finite_sum_norm` 等，完整 29 项审计含重验旧19项、新10项。v1.6 当前任务 `lean_84d1cafdf9d144f59cf93f49dc90d8fc`（远程）及 `lean_39eb8a2b5d704401a082946a68725f3c`（本地）。二者源码和日志一致、运行耗时不同，不是29个独立 NS 成果，也不证明实际成本节省。**消费者：**第119步残差中 eH 项；一般包络提升服务五项和，但其他因子及轴向具体 H 尚未实例认证。整个 P04-b、T 估计、真实速度场与原核心消费者仍开放。

## 5. 失败、禁用升级和重新打开条件

| 失败/不可升级项 | 准确作用域与重新打开条件 |
|---|---|
| B² 的时间支付 | R4 分段可测独立 W/Ω 模型否定一般抽象推论。只有证明真实共同场、移动频带结构/独立时间预算或有利 signed 抵消才能重开；不要求强行加入 B∈L² 作为目标。 |
| 频率粗化反向恢复 | R3 仅静态低阶预算类；新增 H² 或时间条件须重审。高频/低频生成的早期完整反例未恢复，不排除所有低频路线。 |
| 丢掉位置与相位 | R5 精确同场投影碰撞；定理1候选强化到 Π、Π_Q 指定对象。只否定相应恢复目标，不否定单侧足够界；Π_Q 的绝对值恢复结论未建立。 |
| 重叠单调/齐次传播 | R6 Stokes 黏性诊断、R7 真实初始 jet、R8 条件局部二阶源分别作用于不同范围。不可互换；可研究加性源、耦合或压力的独立支付。 |
| 旋流势质量→压力功 | L¹ 质量不控制剩余非局部高阶响应；必须新证明。裁剪压力源必须处理外域及边界。 |
| 固定 ε 的统一 M0 锐性 | 原下界见证固定 ε 的 M0 发散；缩 ε 的见证不提供固定 ε 结论。不声称证明既有正则性对数判据最优性。 |
| 初始伸展见证→全局奇性/同父历史 | 瞬时相容不等于实际时间演化。移位/反射可以改变轨道；须独立实现同一 parent 和历史约束。 |
| 已有解析公式→Lean 全定理 | 真实回执仅覆盖实际声明；P02/P03/P05/P07 等未完成。声明匹配、测度、边界、常数与预算不能被抽象自由变量替换。 |
| 工程失败 | v1.5 原20秒用户CPU受限试验未获验收（开发报告，`limited-trial.json` 未取回）；v1.6 调试 API、类型实例、积分方向及预编译依赖问题为报告级历史，不是数学反例。#18 v01、#20 v01 的历史失败见归档；不得把缺日志的失败重建成确定命题。 |
| 历史状态变化 | 旧 v1.3—v1.5 回执因验证器指纹变化为 historical，非数学被否定。v1.6 真实重新编译已引用内核/截断声明；不得只看 task_id 就算证明复用。 |
| 首创性与独立复审 | A/B/C/D 旧多会话审稿、标量逻辑回执及文献核验的部分原件未定位；同模型赞同数不是独立证明。论文投稿/学术优先权须另做可靠文献和专家审查。 |

## 6. 向 AH/Gate P/Ξ 输出的接口与恢复义务

### 6.1 另一轨冻结请求（未审 AH 原文件）

以下仅复述用户转交的接口需求，不是 AH51—192 的裁定。`NS_CROSS_RECORD_XI_V01` 待另一主轨冻结。希望在同一 parent 的 first-singular、good-D、fixed-gap record lineage 上，构造 representation-invariant、canonical、source-owned、cofinal、pairwise-disjoint 的 $I_{n_k}$，证明 $\sum_k\Xi_{n_k}^{-1}=\infty$。消费者链为 $\mu_u(I_n)\ge c_{\lambda,\kappa}\Xi_n^{-1}$，$\sum_k\mu_u(I_{n_k})<\infty$，其中 c>0 须对同一序列一致。实际定义 $M_n,B_n,L_n,\Lambda_n,\mathfrak d_n,\Xi_n,\mu_u,I_n$、record/predecessor/cofinal/same-parent；first-hit normalization、finite parent dissipation、common diagonal/subsequence；AH88 statewise QSRC reentry、AH95 $L_n\mathfrak d_n\ge c$、AH96 survivor reciprocal-Ξ 可和性；Gate P payment positivity、history fibre、boundary avoidance、source-fresh bounded participation 等，**全部待另一主轨冻结**。不将这些候选输入记为 BRK-certified。AH51—192 原文件未在本轮读取；用户提及的分割缺 multiplicity、event counting 可 Zeno、有界相邻比不足、scalar/OU/changing-parent 非同父 NS 等也只记录为另一轨失败接口需求，不代裁定具体 AH 原证明。

### 6.2 可供另一轨引用的输出逐项审计

桥接矩阵的五列均为待对方精确命题确定后偿还的义务，不是已存在的 transport certificate；“不适用”仅表示纯数学引用本身不需要动力学，作为目标支付仍须绑定。

| 输出及源证据 | object（数学对象） | recovery（目标消费者） | budget（共同支付） | history（共同历史） | uniformity（常数/尺度） |
|---|---|---|---|---|---|
| R1 独立 B_R 预算，A+局部历史 Lean | 记录内 Γ/W、全轴切片、轴对称与测度；确认与 B_n 是否同量 | B_R 的 L¹_t 如何推到 μ_u(I_n) 的可用支付，方向不能反置 | 同一初始 Ekin、ν；不得复用已支出耗散 | 同一 NS parent 及记录区间可积性 | R 变化、重标度与归一化；无固定常数漂移 |
| R2 频率 Green 核 Q_R≤24M_R，A | 轴对称全空间、源 r dr 与正确径向逆/边界 | Q 只是 signed 子项充分界；具体 Ξ/目标上或下界需另证 | 频带吸收与其余 J/Ω 梯度份额联合计费 | 同一实际 u(t) 的 Ω 与旋流，非独立频谱 | 24 对 r,k,R 一致；转换到记录尺度另验 |
| R3 静态严格分离，A-candidate | 固定旋流及 y_n 的可用低阶预算类 | 仅阻止粗/细消费者反向等价；目标是否采用该粗化 | 不继承统一 H² 或累计预算 | 非时间历史，需同父实现才能作动态障碍 | n→∞ 与记录尺度一致性未知 |
| R4 B² 障碍，X-scope | 独立可测 W/Ω 包络，不是 NS 场 | 仅反驳抽象 L¹→统一支付，不反驳 Gate P | 不能要求增加 B² 就算偿还 | 无同一速度场、更无 parent；必须恢复实际关联 | d>0 固定，N→∞；不能外推真实 good-D |
| R5 位置/符号碰撞，A+S；论文定理1候选 | 实际瞬时轴对称场；Π/Π_Q 域与 record projection 对照 | 投影精确恢复障碍；单侧 payment positivity 并未自动否定 | R5 基本能量固定；锐性族固定 ε M0 不统一 | 各瞬时场不同，不能作为同父 extraction | 固定 R、移位 L 或 δ→0；目标常数另审 |
| R6—R7 重叠演化与压力 jet，A-conditional | 区分 Stokes 与真实 NS；压力归一化、边界 | 非单调仅排除特定机制，需目标消费者的动力学支付 | 保留压力/源/交叉扩散/边界，份额不可重复 | Stokes 非 NS；初始 jet 仅条件局部同场，不是长时 parent | 小时间、固定 R/参数；跨记录一致性未证 |
| R8 旋流势质量及二阶源，A-conditional | 全空间势与残余非局部响应，轴上正则 | 质量不等压力功；齐次传播反例只约束相应假设 | 质量来自同一 Ekin，不是新增预算 | 局部 jet 正性需真实局部解，未到 first-singular | 时间展开常数、缩放及边界另证 |
| 120/124/126 解析库，L-current 组合 | 固定定义/依赖与 r dr、dz；输入 Hyp、MemLp | 仅径向积分及乘积范数；需目标因子和真实不等式绑定 | 数学定理可复用，物理耗散不可重复收费 | 纯数学引理无历史断言；实例需同父 | δ 范围、C0/C1 与 n；目标包络须统一 |
| 118—119、定理2对齐候选 | 显式 Schwartz、支撑分离、真实 j,h | 归一化伸展与 CS 近饱和，不是 μ_u 正支付 | 固定 ε 的能量限制、其余非线性未支付 | 静态见证，不能拼接成同父历史 | 固定剖面、S、ε 的量词与目标记录兼容未证 |

跨轨最小登记：源 statement/source hash/回执 ID/证据状态 + 目标 research/head/冻结消费者 + 上述五桥的具体命题、前件、验收结果、未知成本。未付桥不能被源 Lean-current 遮盖。反向输入也是同样规则。本包不导出 Gate P、SFKE、LIFE-1 或 Clay landing 的结清声明。

## 7. NS-127—129：冻结前沿与验收出口

当前优先顺序保持第126步约定：径向预算→轴向包络→实际五项残差。以下是**候选规格**，不是已提交任务或已通过证明。若新开发架构就绪，均用普通数学包及锁定依赖完成，无需增加专用网关分支；若尚未就绪，明确返回能力缺失，不模拟验收。

### NS-127 / P04-b.2：五项真实径向预算

复用 `BRKCutoff.Hyp`、f,g,e 的精确 Lean 定义和 `BRKProduct.radial`。a=1/4,b=1/2，0<δ≤a，C0,C1≥0，χ 全实轴 C¹ 且内核、外部和点值界同4.4。设径向范数为真实 L²(radial)。

| 编号 | 实际因子（在 r>0） | 需证明真实平方范数界 | 状态 |
|---|---|---|---|
| 127.1 | $f_\delta'$ | $\delta^4\|f_\delta'\|^2\le2C_0^2+3C_1^2/16$ | A-candidate，未 Lean |
| 127.2 | $e_\delta$ | $\|e_\delta\|^2\le3C_1^2/8$ | L-current，直接引用 v1.6 |
| 127.3 | $r^3 f_\delta$ | $\|r^3 f_\delta\|^2\le C_0^2/64$ | A-candidate，未 Lean |
| 127.4 | $\delta^8 r f_\delta$ | $\delta^{16}\|r f_\delta\|^2\le C_0^2/64$ | A-candidate，未 Lean |
| 127.5 | $rg_\delta$ | $\|rg_\delta\|^2\le C_0^2/8$ | A-candidate，未 Lean |

对所有五个因子均要求结论为 `MemLp` 及真实 `Lp.toLp` 范数界；不能把可积性或目标范数界写入前件。需要全正半轴与有限区间通过支撑及 density 测度建立转换。

解析路线与常数：真实导数 $f'=\chi'/(r^2+\delta^2)-2r\chi/(r^2+\delta^2)^2$。第一项利用 $(a+b)^2\le2a^2+2b^2$，χ' 只在环带有贡献，且
$$\int_a^b r\,dr=3/32,\qquad \int_0^b\frac{4r^3}{(r^2+\delta^2)^4}dr\le\int_0^b\frac{4r}{(r^2+\delta^2)^3}dr\le\delta^{-4}.$$
因此 $\|f'\|^2\le3C_1^2/(16a^4)+2C_0^2\delta^{-4}$，乘 δ⁴。第三项 $r^3|f|\le C_0r$，$\int_0^b r^3dr=1/64$。第四项无需对数渐近：$|f|\le C_0\delta^{-2}$，$\delta^{16}\|rf\|^2\le C_0^2\delta^{12}/64\le C_0^2/64$。第五项在 0<r≤b 时 $r^2+\delta^2\le5/16<1$、$|g|\le C_0|\log r|\le C_0/r$，故平方积分≤$C_0^2\int_0^b r dr=C_0^2/8$。每个固定 δ>0 时由连续及紧径向支撑获得可积性，不以 r=0 的奇异粗界替代真实可积性。

**完成判据：** 实际完整量词、五因子归属与常数的 Lean checked statement；锁定并真实引用旧定理；记录声明、公理审计、源码日志哈希、运行配置、成功/失败成本；前件无偷换、无 `sorryAx`/自定义公理；五项全部通过后才标记 127 的局部数学目标完成。不是 P04-b 或 NS 结清。

### NS-128 / P04-b.3：轴向 Gaussian、具体包络与 P03 的连接

固定 A(z)=e^{-z²}, H=(2−4z²)e^{-z²}, B=−2ze^{-z²}, ℓ=δ⁻⁴；必须使用真实函数，不是抽象 L² 常数。第一阶段精确冻结：
$$B'=-H,\quad \|H\|_z^2=m=3\sqrt{\pi/2}>0,\quad\|A\|_z^2=\|A'\|_z^2=\sqrt{\pi/2},$$
$$\|A_\ell^{(j)}\|_z^2=\ell^{1-2j}\|A^{(j)}\|_z^2\ (j=0,1,2),\quad |A_\ell|\le1,\quad|A_\ell-1|\le z^2\ell^{-2}.$$
给出真实 `MemLp` 归属：A、A'、A''、H、z²H、B 及所用衰减包络；尺度换元以 ℓ>0 为前件，δ⁴ 系数必须精确匹配 127.1。Gaussian 绝对矩若不计算常数，应证明存在有限、固定的数值上界；m 的精确值是拟验收的主项规格。

第二阶段：使用4.1的实际角积分、固定偶光滑 ρ（不可把待证 $L_5Y=0$、V−H 余项或场一致性作为结论的前件），证明足够正则、相容、真实导数与近轴界，构造非负 D*,V*∈L²(z) 与 $BV_*\in L^2$，
$$|V(r,z)-H(z)|\le r^2D_*(z),\quad |V(r,z)|\le V_*(z),\quad 0\le r\le b.$$
可用固定 N≥2 的包络 C(1+|z|)^−N，由实际角积分导数的 Gaussian 加权衰减和 r 偶性证明；记录其依赖的 ρ、N，不能依赖 δ,ε,S。还需 $|U_r|\le r C(1+|z|)^{-N}$、V 偶/U_r 奇、Ω_z 非零，服务后续全 T 与分母绑定。可先验收一般 V,H 包络条件下的引理，但必须另列这一步真实构造的解除条件，不能将条件版本标成具体 Gaussian witness 已完成。

**完成判据：** 实际轴向函数与缩放、m、所有 `MemLp`、正半轴窗口的真实包络及源身份明确；若 P03 未全部形式化，则 128 只能标为轴向/条件包络部分通过，不能提前标记实际场通过。所有常数对尺度一致，附实际源码、日志、公理审计和精确作用域。

### NS-129 / P04-b.4：完整实际伸展残差的组合

精确目标为4.2的真实场 $F^\sigma=\gamma(fA_\ell+\sigma g B)$，γ>0，σ=±1。由实际 z、r 偏导定义 J,j，从实际 $U_z=V$ 定义 h，不能把 j,h 声明为独立自由 L² 元素而不绑定。

| i | 非负径向因子 pᵢ | 非负轴向因子 qᵢ | 预算来源 |
|---|---|---|---|
| 1 | $|f'|$ | $|A_\ell'|$ | 127.1、128 缩放 |
| 2 | $|e|$ | $|H|$ | 126、128 |
| 3 | $r^3|f|$ | $D_*$ | 127.3、128 |
| 4 | $\delta^8r|f|$ | $z^2|H|$ | 127.4、128 |
| 5 | $r|g|$ | $|B|V_*$ | 127.5、128 |

`BRKProduct.finite_sum_norm` 要求实轴上的非负输入，故含 r 的 p 在 r≤0 明确取0或以 |r| 等定义，证明在 radial-a.e. 上等价；不改变真实正半轴范数。证明 G 的实际 AEStronglyMeasurable、五项真实残差恒等式及 AE 逐点包络（r>b 的零支撑也需要绑定）。以 n=5 调用当前定理，得到
$$\|j+\sigma h\|^2\le\gamma^2 C_R,$$
$$C_R=5\big[(2C_0^2+3C_1^2/16)\|A'\|^2_z+(3/8)C_1^2\|H\|^2_z+(C_0^2/64)\|D_*\|^2_z+(C_0^2/64)\|z^2H\|^2_z+(C_0^2/8)\|BV_*\|^2_z\big].$$
**最小停止判据：** 五项完整实际残差、真正 MemLp 及上述一致界获得独立 Lean 验收；不允许只证明抽象包络存在或再次验收通用125.3。若使用条件性 V 包络，必须明确与实际 Gaussian 构造的未完成桥。

**扩展组合判据：** 分别认证 j、h 的 $\gamma^2(mS+O(1))$ 平方范数，不以残差单独替代。j 使用 Aℓ' 奇、H 偶的正交；h 使用 B 奇、Aℓ 与 V 偶的正交以及 $V-H=O(r^2D_*)$，$A_\ell-1$ 的可积小误差；由124的 I2/I3 误差、固定常数及实际 Gaussian 积分得 $C_j,C_h$。随后极化传递（121历史代数在新可信链中真实调用/必要时重验）、正分母、$S\ge(C_j+C_h+C_R)/m$ 的 signed 下界和 $S\ge2\max(C_j,C_h)/m$ 且 mS>0 的近饱和率。再结合 P02 和实际 J_z 预算支付完整 T 的第二项。只有具体场和范数均完成才能标记 P04-b 完成；组合通过仍不是全论文定理或 NS 结清。

### 7.4 全部开放债务与研究停止标准

| 债务 | 状态 | 验收出口 |
|---|---|---|
| P01 几何/方程 | A，未完整形式化 | 轴对称笛卡尔恢复、涡量、能量恒等式；有限半径边界与真实域 |
| P02 上界 | A，未完整形式化 | Hankel/Fourier/径向 trace、明确常数与 λ 条件 |
| P03 见证 | A-candidate | Gaussian 调和及截断真实场、Schwartz 与 Ω_z>0 |
| P04-a.1—5 | L-current（126链） | 已完成有限积分及 e 正半轴绑定；I1/2/3 其他全半轴/场实例需补 |
| P04-b.1 | L-current | 已完成 eH 及一般有限包络，具体 H 归属由128提供 |
| P04-b.2 | 开放 | NS-127 五项径向因子 |
| P04-b.3 | 开放 | NS-128 轴向预算、实际包络 |
| P04-b.4 | 开放 | NS-129 实际五项残差及独立范数渐近 |
| P04-c | L-historical（两个标量条件引理） | 在真实具体范数上实例、组合及需要时重验 |
| P05 记录同纤维 | A-candidate | Π、Π_Q 的全部不变量、反号、轴向平移、绝对值与 signed 分别证明 |
| P06 恢复下界逻辑 | A-candidate/历史报告 | 原稿完整 minimax 量词，三类结论独立；旧隔离标量证明原件待取回 |
| P07 尺度/预算 | A-candidate | λ≤εK、M≤ε、D>0、固定 ε 的真实预算限制及变 ε corollary |
| P08 主定理组合 | 开放 | 定理1、2 两个完整 frozen target，真实 witness/消费者/常数/适用域 |
| 另一轨桥接 | 开放 | 第6节五维桥；无授权契约修改、不自动支付 |

这里 P01—P08 为本包提出的可核验分解（P04-a/b/c 沿用原会话）；不假定这些名称已经在生产账本登记。论文完成须另满足可读的自包含解析稿、原 v0.1b-EN 文件恢复/版本对照、完整定理复核和文献首创性审查。Lean 全定理验收与学术发表条件分别记录。未来 BRK 研究效率的主张还需独立前瞻实验；历史成功耗时不含全部研发/失败/人工/模型成本。

## 8. 文件与证据索引

详见 `EVIDENCE_INDEX.md`（本地/远程来源、全部已恢复原件路径、回执时间、哈希、缺失清单）、`frontier.json`（机器可读交接规格）、`MANIFEST.sha256`（本包实际文件摘要）与 `verify_evidence.py`（只做离线完整性检查，不执行证明）。

先读本文件，再从确切 task ID 定位源码和证据。旧证明链在当前126源码中存在不等于所有历史原始回执变成 current；读取后续研究状态时必须重新查询实际契约与指纹。禁止将本包的研究候选或拟议新研究 ID 当作自动创建的账本记录。
