#检查是否传了参
if [ $# -ne 1 ]; then
    echo "Usage: $0 <csv_file>" >&2
    exit 1
fi

CSV_FILE="$1"
#检查文件是否存在
if [ ! -f "$CSV_FILE" ] || [ ! -r "$CSV_FILE" ]; then
    echo "Error: File '$CSV_FILE' does not exist or is not readable." >&2
    exit 1
fi
#输出5xx数量最多的前2个path（按次数降序，相同按path字典序）
echo "Top 2 Paths with 5xx Errors"
awk -F',' '$4 ~ /^5/ {count[$3]++} END {for (p in count) print count[p], p}' "$CSV_FILE" | sort -k1,1nr -k2,2 | head -n 2
#输出全部数据行的平均latency_ms
echo "Average Latency"
awk -F',' 'NR > 1 {sum += $5; count++} END {if (count > 0) printf "%.2f\n", sum/count; else print "0"}' "$CSV_FILE"
