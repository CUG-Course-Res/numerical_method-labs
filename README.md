# Overview 

<一段对本仓库的介绍 , 说明是数值方法课程的上机作业>

<文件树结构说明> 
    1. [./src](./src/) 保存相关代码
    2. [./notes](./notes) 保存对于计算过程的详细说明

## Quick Start 

<说明下面的命令是用于快速检验数值结果的 仅供你快速启动查看效果 , 更详细的介绍应该在下一个章节中查看>
<下一个章节的名字我暂定为 details , 但是这个不太好 , 因为我希望写的比较简略 , 更详细的介绍应该在 ./details/ 下面每题写一个 md 文档来解释>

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

数值结果打印在终端。第二至五题的图保存在仓库根目录的 `output/`，目录不存在时会自动创建。第五题还会保存 `output/q5_values.csv`。

## Details 

### 1. 迭代法求解方程组

<说明完整以下是启动命令>

```sh
# 说明下面这行命名的位置 , 可以用 cd src/ 的形式 , 相对路径 , 或者 cd .
<运行命令>
```

<说明下面是简略过程 要使用latex语法 尽量行内公式 简明>
1. 设初值是 (0,0,0)T
2. 求解方程得到 
    $$
        x_1 = ...
    $$
3.  Jacobi 迭代法 要求使用上一轮的结果 , Gauss-Seidel 迭代法要求使用上一轮和这一轮已经求出的结果更新
4. 停止条件说明 , 通过检验 ... , 当 ... 的时候 , 得到结果

详细过程在 [./details/<第一题文件名>](./details/文件名.md)

### 2. 