#!/bin/bash

# 设置颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 设置路径
TETWILD_PATH="/home/administrator/Paper_Recreations/tetwild/TetWild/build/TetWild"
FTETWILD_PATH="/home/administrator/Paper_Recreations/tetwild/fTetWild/build/FloatTetwild_bin"

# 欢迎信息
clear
echo -e "${CYAN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                                                                ║${NC}"
echo -e "${CYAN}║  ${YELLOW}🎉 欢迎使用 TetWild 四面体网格生成系统！ 🎉${NC}                     ${CYAN}║${NC}"
echo -e "${CYAN}║                                                                ║${NC}"
echo -e "${CYAN}║  ${GREEN}这是一个强大的三维四面体网格生成工具${NC}                          ${CYAN}║${NC}"
echo -e "${CYAN}║  ${GREEN}支持从三角形表面网格生成高质量的四面体网格${NC}                  ${CYAN}║${NC}"
echo -e "${CYAN}║                                                                ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# 算法选择
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              步骤 1: 选择算法${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "我们提供两种算法："
echo ""
echo -e "${GREEN}1) TetWild${NC} - SIGGRAPH 2018 发表的经典算法"
echo -e "   ${CYAN}特点：${NC}"
echo -e "   - 稳定可靠，经过充分验证"
echo -e "   - 生成高质量的四面体网格"
echo -e "   - 适合对质量要求高的场景"
echo ""
echo -e "${GREEN}2) fTetWild${NC} - SIGGRAPH 2020 发表的最新算法"
echo -e "   ${CYAN}特点：${NC}"
echo -e "   - ${YELLOW}比TetWild快很多${NC}，计算效率更高"
echo -e "   - 保持相同的鲁棒性"
echo -e "   - 适合大规模数据处理"
echo -e "   - ${MAGENTA}推荐使用！${NC}"
echo ""
read -p "请选择 (1 或 2, 默认: 2): " ALGORITHM_CHOICE

if [ "$ALGORITHM_CHOICE" == "1" ]; then
    ALGORITHM="TetWild"
    EXECUTABLE="$TETWILD_PATH"
else
    ALGORITHM="fTetWild"
    EXECUTABLE="$FTETWILD_PATH"
fi

echo -e "${GREEN}已选择: $ALGORITHM${NC}"
echo ""

# 输入文件
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              步骤 2: 输入文件${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${CYAN}支持的输入格式：${NC}"
echo "  • .off  - Object File Format"
echo "  • .obj  - Wavefront OBJ格式"
echo "  • .stl  - STL立体光刻格式"
echo "  • .ply  - Polygon File Format"
echo ""
echo -e "${YELLOW}提示：${NC} 请输入您的三角形表面网格文件路径"
echo -e "${YELLOW}      文件必须包含封闭的三角形表面${NC}"
echo ""
read -e -p "输入文件路径: " INPUT_FILE

# 验证文件存在
while [ ! -f "$INPUT_FILE" ]; do
    echo -e "${RED}错误：文件不存在！${NC}"
    read -e -p "请重新输入: " INPUT_FILE
done

INPUT_NAME=$(basename "$INPUT_FILE")
INPUT_DIR=$(dirname "$INPUT_FILE")
echo -e "${GREEN}✓ 找到文件: $INPUT_NAME ${NC}"
echo ""

# 输出文件
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              步骤 3: 输出设置${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${CYAN}支持的输出格式：${NC}"
echo "  • .msh  - Gmsh格式（默认，包含质量信息）"
echo "  • .mesh - Medit格式"
echo ""
DEFAULT_OUTPUT="${INPUT_FILE%.*}_tet.msh"
read -e -p "输出文件路径 (默认: $DEFAULT_OUTPUT): " OUTPUT_FILE

if [ -z "$OUTPUT_FILE" ]; then
    OUTPUT_FILE="$DEFAULT_OUTPUT"
fi

OUTPUT_NAME=$(basename "$OUTPUT_FILE")
echo -e "${GREEN}✓ 输出将保存到: $OUTPUT_NAME ${NC}"
echo ""

# 参数配置
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              步骤 4: 参数配置${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# 边长配置
echo -e "${MAGENTA}📏 边长控制${NC}"
echo "   控制生成四面体的尺寸和密度"
echo ""
echo "有两种设置方式："
echo "  1) 相对边长 (相对于包围盒大小)"
echo "  2) 绝对边长 (固定大小，单位与模型一致)"
echo ""
read -p "使用相对边长吗? (y/n, 默认: y): " USE_RELATIVE

if [ "$USE_RELATIVE" != "n" ]; then
    echo -e "${CYAN}相对边长系数 (lr):${NC}"
    echo "  取值范围: 0.01 ~ 0.2"
    echo "  默认值: 0.05"
    echo "  ${YELLOW}提示:${NC} 值越大，网格越稀疏，计算越快"
    echo "       值越小，网格越精细，质量越高"
    read -p "lr值 (默认: 0.05): " LR_VALUE
    if [ -z "$LR_VALUE" ]; then
        LR_VALUE="0.05"
    fi
    EDGE_PARAMS="-l $LR_VALUE"
else
    echo -e "${CYAN}绝对边长 (la):${NC}"
    echo "  单位与您的模型一致"
    echo "  例如: 0.1, 1.0, 10.0"
    read -p "边长值: " LA_VALUE
    EDGE_PARAMS="-a $LA_VALUE"
fi
echo ""

# 容差配置
echo -e "${MAGENTA}📐 容差控制 (epsilon/${NC}"
echo "   控制算法对几何特征的敏感度"
echo "   值越小，保留的特征越多，计算越慢"
echo ""
read -p "容差值 (epsr, 默认: 0.001): " EPS_VALUE
if [ -z "$EPS_VALUE" ]; then
    EPS_VALUE="0.001"
fi
echo -e "${GREEN}✓ 容差设置: $EPS_VALUE${NC}"
echo ""

# 质量配置
echo -e "${MAGENTA}⭐ 质量控制${NC}"
echo "   控制生成网格的质量"
echo ""
echo -e "${CYAN}过滤能量 (filter-energy):${NC}"
echo "  控制优化停止条件"
echo "  范围: 3 ~ +∞"
echo "  默认值: 10"
echo "  ${YELLOW}提示:${NC} 值越大，优化越少，计算越快但质量较低"
echo "       值越小，优化越多，质量越高但计算更慢"
echo "  ${RED}注意:${NC} 复杂模型不建议小于8"
read -p "能量阈值 (默认: 10): " ENERGY_VALUE
if [ -z "$ENERGY_VALUE" ]; then
    ENERGY_VALUE="10"
fi
echo -e "${GREEN}✓ 能量阈值: $ENERGY_VALUE${NC}"
echo ""

# 高级选项
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              步骤 5: 高级选项${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

ADVANCED_PARAMS=""

# Laplacian平滑
echo -e "${CYAN}是否对孔洞进行拉普拉斯平滑?${NC}"
echo "   可以使得填充的孔洞更加光滑"
read -p "(y/n, 默认: n): " USE_LAPLACIAN
if [ "$USE_LAPLACIAN" == "y" ]; then
    ADVANCED_PARAMS="$ADVANCED_PARAMS --is-laplacian"
    echo -e "${GREEN}✓ 启用拉普拉斯平滑${NC}"
fi
echo ""

# 安静模式
echo -e "${CYAN}是否减少控制台输出?${NC}"
read -p "安静模式 (y/n, 默认: n): " USE_QUIET
if [ "$USE_QUIET" == "y" ]; then
    ADVANCED_PARAMS="$ADVANCED_PARAMS --is-quiet"
    echo -e "${GREEN}✓ 启用安静模式${NC}"
fi
echo ""

# 总结
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}              🎯 任务总结${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${GREEN}算法:${NC} $ALGORITHM"
echo -e "${GREEN}输入文件:${NC} $INPUT_NAME"
echo -e "${GREEN}输出文件:${NC} $OUTPUT_NAME"
echo -e "${GREEN}边长参数:${NC} $EDGE_PARAMS"
echo -e "${GREEN}容差:${NC} -e $EPS_VALUE"
if [ "$ALGORITHM" == "TetWild" ]; then
    echo -e "${GREEN}能量阈值:${NC} --filter-energy $ENERGY_VALUE"
else
    echo -e "${GREEN}能量阈值:${NC} --stop-energy $ENERGY_VALUE"
fi
echo -e "${GREEN}高级选项:${NC} $ADVANCED_PARAMS"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# 确认执行
read -p "是否开始执行? (y/n, 默认: y): " CONFIRM
if [ "$CONFIRM" == "n" ]; then
    echo -e "${RED}任务已取消${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  🚀 开始执行四面体网格生成...                                 ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# 构建命令
if [ "$ALGORITHM" == "TetWild" ]; then
    CMD="$EXECUTABLE $INPUT_FILE $OUTPUT_FILE $EDGE_PARAMS -e $EPS_VALUE --filter-energy $ENERGY_VALUE $ADVANCED_PARAMS"
else
    CMD="$EXECUTABLE -i $INPUT_FILE -o $OUTPUT_FILE $EDGE_PARAMS -e $EPS_VALUE --stop-energy $ENERGY_VALUE $ADVANCED_PARAMS"
fi

echo -e "${CYAN}执行命令:${NC}"
echo "  $CMD"
echo ""

# 执行
cd $(dirname "$0")
eval $CMD

# 检查结果
if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║  ✨ 任务完成！                                                 ║${NC}"
    echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}输出文件:${NC} $OUTPUT_FILE"
    if [ -f "${OUTPUT_FILE%.*}.msh__sf.obj" ]; then
        echo -e "${GREEN}表面网格:${NC} ${OUTPUT_FILE%.*}.msh__sf.obj"
    fi
    echo ""
    echo -e "${YELLOW}您可以使用以下工具查看结果：${NC}"
    echo "  • Gmsh (推荐): gmsh $OUTPUT_FILE"
    echo "  • ParaView: paraview $OUTPUT_FILE"
    echo ""
    echo -e "${GREEN}谢谢使用！${NC}"
else
    echo -e "${RED}执行失败，请检查错误信息${NC}"
    exit 1
fi
