## Usage

在仓库根目录任选一行运行。五道题互相独立：

```sh
octave --no-gui --quiet --eval "addpath('src'); q1_linear_system"
octave --no-gui --quiet --eval "addpath('src'); q2_cos_interpolation"
octave --no-gui --quiet --eval "addpath('src'); q3_runge"
octave --no-gui --quiet --eval "addpath('src'); q4_temperature"
octave --no-gui --quiet --eval "addpath('src'); q5_fractional_integral"
```

数值结果打印在终端。第二至五题的图保存在仓库根目录的 `output/`，目录不存在时会自动创建。第五题还会保存 `output/q5_values.csv`。
