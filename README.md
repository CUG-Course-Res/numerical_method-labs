# Overview 

本仓库收录 2026 年秋季《计算方法》课程的五道上机题 , 包含 Octave 程序和计算过程说明 .

1. [src/](./src/) : 各题的程序 .
2. [details/](./details/) : 按题整理的推导与计算过程 .
3. [docs/](./docs) : 任务发布 .

## Quick Start

在上机仓库根目录（`shangji/`）按题号选择一条命令 , 即可查看该题结果 . 计算思路见下文 "题解概览" .

```sh
octave --no-gui --quiet --eval "addpath('src'); q1_linear_system"
```

```sh
octave --no-gui --quiet --eval "addpath('src'); q2_cos_interpolation"
```

```sh
octave --no-gui --quiet --eval "addpath('src'); q3_runge"
```

```sh
octave --no-gui --quiet --eval "addpath('src'); q4_temperature"
```

```sh
octave --no-gui --quiet --eval "addpath('src'); q5_fractional_integral"
```

数值结果打印在终端 . 第二至五题的图保存在仓库根目录的 `output/` , 目录不存在时会自动创建 . 第五题还会保存 `output/q5_values.csv` .

## 题解概览

### 1. 迭代法求解方程组

```sh
octave --no-gui --quiet --eval "addpath('src'); q1_linear_system"
```

1. 设初值 : 两种方法都从 $x^{(0)}=(0,0,0,0,0)^T$ 出发 .
2. 逐行移项 : 把每行的对角项留在左边 , 再除以 $4$ , 得到五个分量的更新式 :

$$
\begin{aligned}
x_1&=(100+x_2)/4, & x_2&=(x_1+x_3)/4, & x_3&=(x_2+x_4)/4,\\
x_4&=(x_3+x_5)/4, & x_5&=(200+x_4)/4.
\end{aligned}
$$

3. 更新分量 : Jacobi 同一轮全用旧值 ; Gauss-Seidel 按行计算 , 已经更新的分量立即用新值 . 例如第一轮两者都算出 $x_1^{(1)}=25$ , 但算第 2 行时 , Jacobi 仍用旧值 $0$ , 得到 $x_2^{(1)}=0$ ; Gauss-Seidel 用新值 $25$ , 得到 $x_2^{(1)}=6.25$ .
4. 停止并报告结果 : 程序在最大绝对残差 $\|b-Ax^{(k)}\|_\infty<10^{-10}$ 时停止 . Jacobi 用了 33 轮 , Gauss-Seidel 用了 18 轮 . 按题意保留 6 位有效数字 , 两者均得到 $(27.0513,\,8.20513,\,5.76923,\,14.8718,\,53.7179)^T$ .

详细过程见 [./details/q1_linear_system.md](./details/q1_linear_system.md) .

### 2. 余弦函数的 Lagrange 插值

```sh
octave --no-gui --quiet --eval "addpath('src'); q2_cos_interpolation"
```

1. 选节点 : 在 $[0,\pi]$ 上为二、三、五次插值分别取 3、4、6 个节点 , 节点值为 $y_i=\cos x_i$ .
2. 构造多项式 : 用 Lagrange 基函数 $L_i$ 加权节点值 , 得到 $P(x)=\sum_i y_iL_i(x)$ .
3. 比较曲线 : 把原函数和三条插值曲线画在 `output/q2_cos.png` . 在 1001 个绘图点上 , 三组最大绝对误差依次约为 $0.349144$、$0.0109556$、$0.000262478$ .

详细过程见 [./details/q2_cos_interpolation.md](./details/q2_cos_interpolation.md) .

### 3. 验证 Runge 现象

```sh
octave --no-gui --quiet --eval "addpath('src'); q3_runge"
```

1. 选节点 : 对 $f(x)=1/(1+12x^2)$ , 在 $[-1,1]$ 上分别取 5、9、13、17 个等距节点 .
2. 构造插值 : 每组节点构造一个整体 Lagrange 多项式 , 在 $x=0.98$ 处求值 , 并与题给真值 $0.079841594276955$ 比较 .
3. 比较结果 : 从 5 个节点增至 17 个时 , 该点的绝对误差由 $0.0716836$ 增至 $2.62095$ . 在 `output/q3_runge.png` 中观察两端附近节点之间的振荡 .

详细过程见 [./details/q3_runge.md](./details/q3_runge.md) .

### 4. 用最小二乘法拟合气温

```sh
octave --no-gui --quiet --eval "addpath('src'); q4_temperature"
```

1. 建立模型 : 使用 $t=0,\ldots,24$ 的 25 个整点观测值 , 令 $u=(t-12)/12$ , 分别拟合三次和五次多项式 .
2. 求系数 : 设计矩阵每行取 $(1,u_i,\ldots,u_i^d)$ , 解正规方程 $A^TAa=A^Ty$ , 使残差平方和最小 .
3. 比较结果 : 三次、五次拟合的残差平方和分别为 $98.44668626$ 和 $19.85473110$ . 散点与两条曲线见 `output/q4_temperature.png` .

详细过程见 [./details/q4_temperature.md](./details/q4_temperature.md) .

### 5. 反常积分的数值计算

```sh
octave --no-gui --quiet --eval "addpath('src'); q5_fractional_integral"
```

1. 写出积分 : 代入 $\alpha=1-\beta$ 和 $f(s)=-\cos s$ , 得 $J_\beta(t)=-\int_0^t(t-s)^{-\beta}\cos s\,ds$ .
2. 判断端点 : $\beta=0$ 时为 $-\sin t$ ; $0<\beta<1$ 时奇性可积 ; $\beta=1$ 在本题所有正时间采样点上发散 .
3. 计算有限值 : 令 $t-s=tu^{10}$ 消去端点奇性 , 再用复化 Simpson 公式求积 , 不调用 `integral` .
4. 查看结果 : `output/q5_values.csv` 保留全部参数行 , `output/q5_integral.png` 只绘制 $\beta=0,0.1,\ldots,0.9$ 的有限值 .

详细过程见 [./details/q5_fractional_integral.md](./details/q5_fractional_integral.md) .
