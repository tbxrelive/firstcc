# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

单文件 HTML 节日惊喜互动页集合，主流浪页是 `summer-wind.html`（《夏天的风》音乐 + 星空粒子 + 飘动孔明灯 + 告白信）。

## Build

```bash
# 将 windsunm.mp3 内嵌为 base64，生成能通过微信发送的单文件 HTML
bash build.sh
```

构建流程：取 `summer-wind.html` 模板 → 将 `windsunm.mp3` base64 编码 → 替换 `__AUDIO_DATA_URI__` 占位符 → 输出 `summer-wind-final.html`。

## 文件说明

| 文件 | 用途 |
|------|------|
| `summer-wind.html` | 模板源文件（含占位符 `__AUDIO_DATA_URI__`） |
| `summer-wind-final.html` | 构建产物（内嵌音频，~5MB） |
| `summer-wind-version1.html` | 桌面版（backdrop-filter + 100 粒子 + 140 心形） |
| `summer-wind-version2.html` | 移动版（去 backdrop-filter + 减粒子/心形 + GPU 合运动画） |
| `windsunm.mp3` | 音频源（3.7MB, 128kbps），构建时内嵌到 HTML |
| `F000000gUIWf0kGZbD.flac` | 原始无损音频（29MB，已弃用） |
| `build.sh` | 构建脚本 |
| `index.html` | 旧版情人节页面（粉色主题） |
| `pomodoro.html` | 番茄钟（独立项目，与 summer-wind 无关） |

## 关键约束

- **微信内置浏览器兼容**：不支持 `backdrop-filter`，文件需控制在 ~5MB 以内
- **单文件交付**：所有 CSS/JS/音频内嵌在一个 HTML 文件中
- **移动端性能**：动画只用 GPU 合成属性（`opacity` + `transform`），避免触发 layout
- **音频只在首次用户点击后播放**：利用 AudioContext 自动播放策略

## summer-wind.html 架构

- **Canvas 2D**：渲染萤火虫粒子 + 向日葵花瓣粒子（`#particleCanvas`）
- **CSS 绘制**：留声机（转盘 + 唱臂 + 喇叭 + 旋转黑胶唱片）、孔明灯（渐变灯体 + 光晕 + 闪烁火星）
- **核心 JS 逻辑**：
  - `FloatingLantern` 类：控制每个孔明灯的漂移、边缘回弹
  - `onLanternClick()`：点击灯 → 弹出随机文案（2.5s 自动消失）→ 第 7 次点击触发告白信
  - `showConfession()`：展示特殊粉色告白卡片，仅点击背景关闭
  - `createHeartFormation()`：~90 颗心形参数方程排列 → 停留 1.8s → opacity+scale 爆炸散开
- **文案库**：`REQUIREMENTS.md` 中的 10 句夏天/风相关的句子
