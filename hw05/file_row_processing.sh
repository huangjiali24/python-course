#!/usr/bin/env bash
# 1. 开启错误处理：任一命令返回非零退出码时立即终止
set -e

# 定义并使用变量
input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

# 检查文件是否存在，如果没有就报错退出
if [ ! -f "$input_text" ]; then
  echo "错误: 找不到 $input_text" >&2
  exit 1
fi
if [ ! -f "$rows_file" ]; then
  echo "错误: 找不到 $rows_file" >&2
  exit 1
fi

# 清空输出文件
> "$output_file"

count=0
# 从 rows.txt 读取行号
while IFS= read -r line_no; do
  # 跳过空行
  [ -z "$line_no" ] && continue
  
  # 提取对应行
  row_content=$(sed -n "${line_no}p" "$input_text")
  echo "第 ${line_no} 行: $row_content"
  echo "第 ${line_no} 行: $row_content" >> "$output_file"
  
  # 统计处理的行数
  count=$((count + 1))
done < "$rows_file"

# 把总行数打印在屏幕上，并写入结果文件
echo "共处理行数: $count"
echo "共处理行数: $count" >> "$output_file"
