#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：系统监控工具
# 日期：$(date)

echo "系统内存使用情况报告"
echo "========================"
echo "生成时间: $(date)"
echo ""

# 使用free命令获取内存信息
echo "内存使用详情:"
free -h

echo ""
echo "内存使用百分比:"
# 获取内存使用百分比
MEM_INFO=$(free | grep Mem)
TOTAL_MEM=$(echo $MEM_INFO | awk '{print $2}')
USED_MEM=$(echo $MEM_INFO | awk '{print $3}')
MEM_PERCENTAGE=$(echo "scale=2; $USED_MEM * 100 / $TOTAL_MEM" | bc)
echo "内存使用率: ${MEM_PERCENTAGE}%"

echo ""
echo "交换空间使用详情:"
free -h | grep Swap

echo ""
echo "详细内存信息:"
cat /proc/meminfo | head -10

echo ""
echo "完成内存检查"