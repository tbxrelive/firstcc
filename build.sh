#!/bin/bash
set -e
cd "D:/user/agent/firstcc"

HTML="summer-wind.html"
AUDIO="F000000gUIWf0kGZbD.flac"
OUTPUT="summer-wind-final.html"

echo "=== 构建内嵌音乐版页面 ==="

# Base64 编码 FLAC
echo "[1/3] 编码音频文件 (29MB → base64)..."
certutil -encode "$AUDIO" temp_flac_b64.txt 2>/dev/null
echo "      完成"

# 找到 audio 标签所在行
AUDIO_LINE=$(grep -n 'src="__AUDIO_DATA_URI__"' "$HTML" | head -1 | cut -d: -f1)
TOTAL=$(wc -l < "$HTML")
echo "[2/3] 音频标签位于第 $AUDIO_LINE 行，共 $TOTAL 行"

# 组装最终文件
echo "[3/3] 组装最终 HTML..."

# audio 标签之前的内容
head -n $((AUDIO_LINE - 1)) "$HTML" > "$OUTPUT"

# 替换整行：写入新 audio 标签 + base64 数据
echo -n '<audio id="bgm" loop preload="auto" src="data:audio/flac;base64,' >> "$OUTPUT"
sed '1d;$d' temp_flac_b64.txt | tr -d '\r\n' >> "$OUTPUT"
echo '"></audio>' >> "$OUTPUT"

# audio 标签之后的内容
tail -n $((TOTAL - AUDIO_LINE)) "$HTML" >> "$OUTPUT"

# 清理
rm -f temp_flac_b64.txt

echo ""
echo "=== 构建完成 ==="
echo "输出文件: $OUTPUT"
ls -lh "$OUTPUT" | awk '{print "文件大小: " $5}'
echo ""
echo "把这个文件通过微信发送给对方即可。"
