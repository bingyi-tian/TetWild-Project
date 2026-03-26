# TetWild 四面体网格生成系统

本目录包含两个先进的四面体网格生成算法：

## 🎯 算法介绍

### 1. TetWild (SIGGRAPH 2018)
经典鲁棒四面体网格生成算法
- **特点**: 稳定性高，经过充分验证
- **适用**: 对网格质量要求极高的场景
- **速度**: 相对较慢但质量可靠

### 2. fTetWild (SIGGRAPH 2020) ⭐推荐
快速四面体网格生成算法
- **特点**: 比TetWild快很多，保持相同鲁棒性
- **适用**: 大规模数据处理
- **速度**: 计算效率更高

## 🚀 快速开始

### 使用交互式脚本（推荐）

运行用户友好的交互式脚本：

```bash
cd /home/administrator/Paper_Recreations/tetwild
./run_tetwild_friendly.sh
```

脚本将引导您：
- 选择算法（TetWild或fTetWild）
- 输入文件路径
- 配置参数
- 显示每个参数的详细说明
- 执行网格生成

### 直接使用可执行文件

#### TetWild
```bash
cd /home/administrator/Paper_Recreations/tetwild/TetWild/build
./TetWild --help
```

#### fTetWild
```bash
cd /home/administrator/Paper_Recreations/tetwild/fTetWild/build
./FloatTetwild_bin --help
```

## 📁 文件结构

```
tetwild/
├── TetWild/              # TetWild算法源码
│   └── build/
│       └── TetWild       # TetWild可执行文件
├── fTetWild/             # fTetWild算法源码
│   └── build/
│       └── FloatTetwild_bin  # fTetWild可执行文件
├── run_tetwild_friendly.sh  # 用户友好的交互脚本 ⭐
└── README.md             # 本文件
```

## 💡 示例

### 示例1：基本使用
```bash
./run_tetwild_friendly.sh
# 按照提示输入即可
```

### 示例2：快速测试
创建一个测试立方体：
```bash
cat > cube.off << 'EOF'
OFF
8 12 0
-1.0 -1.0 -1.0
 1.0 -1.0 -1.0
 1.0  1.0 -1.0
-1.0  1.0 -1.0
-1.0 -1.0  1.0
 1.0 -1.0  1.0
 1.0  1.0  1.0
-1.0  1.0  1.0
3 0 1 2
3 0 2 3
3 4 7 6
3 4 6 5
3 0 4 5
3 0 5 1
3 1 5 6
3 1 6 2
3 2 6 7
3 2 7 3
3 4 0 3
3 4 3 7
EOF
```

然后运行脚本选择这个文件。

## 🔧 参数说明

### 边长控制
- **相对边长 (-l)**: 0.01 ~ 0.2，默认0.05
  - 值越大：网格越稀疏，计算越快
  - 值越小：网格越精细，质量越高

### 容差控制 (-e)
- **epsr**: 默认0.001
  - 控制对几何特征的敏感度
  - 值越小：保留的特征越多，计算越慢

### 质量控制
- **能量阈值**: 3 ~ +∞，默认10
  - 控制优化停止条件
  - 值越大：优化越少，速度越快但质量较低

## 📊 可视化结果

生成.msh文件后，可以使用以下工具查看：

1. **Gmsh** (推荐)
```bash
gmsh output.msh
```

2. **ParaView**
```bash
paraview output.msh
```

## 📖 参考文献

- **TetWild**: Yixin Hu, et al. "Tetrahedral Meshing in the Wild." SIGGRAPH 2018.
- **fTetWild**: Yixin Hu, et al. "Fast Tetrahedral Meshing in the Wild." SIGGRAPH 2020.

## 🆘 帮助

如有问题，请运行：
```bash
./run_tetwild_friendly.sh
```

或查看算法帮助：
```bash
./TetWild --help
./FloatTetwild_bin --help
```
