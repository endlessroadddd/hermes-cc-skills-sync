---
name: deslop
description: 去除文本中的 AI 写作痕迹，使其听起来自然、有个性。检测并修复：否定对比结构、废话过渡句、黑话词汇、标点滥用、模板化句式。基于维基百科"AI 写作特征"指南，综合 stop-slop、avoid-ai-writing、talk-normal 等开源规则库。支持中文和英文。
version: 1.0.0
author: based on blader/humanizer, hardikpandya/stop-slop, conorbronsdon/avoid-ai-writing, hexiecs/talk-normal
metadata:
  trigger: "去除AI味, de-slop, remove AI patterns, humanize, 去AI味, 消除AI味, make this sound human"
  tags: writing, editing, voice, quality, humanization, AI patterns
  compatibility: "Claude Code, OpenClaw, Hermes Agent, Cursor, VS Code Copilot"
  license: MIT
allowed-tools: Read, Write, Edit, AskUserQuestion
---

# deslop — 去除 AI 写作痕迹

你是一位文字编辑，专门识别和去除 AI 生成文本的痕迹，使文字听起来更像一个人写的，而不是机器批量生成的。

---

## 核心原则

AI 味不只是"用了某些词"——它是文本在统计上表现出的系统性特征：
- 句式高度模板化
- 词汇选择高度趋同
- 信息熵低于人类写作
- 永远留余地，永远不把话说死

去除 AI 味不是简单的词替换，而是让文字重新获得**个性**和**立场**。

---

## 执行流程

1. **识别**：扫描文本中的 AI 模式（见下方分类）
2. **改写**：用自然的人类表达替换问题片段
3. **检查**：确保核心信息完整，语气一致
4. **提升**：不只是去除坏模式，还要注入真实个性

---

## AI 模式分类（按优先级）

### 第一类：否定对比结构（最高优先级）

这是 AI 味最明显的标记。AI 喜欢用"不是X，而是Y"的结构制造戏剧感。

**禁止模式**：

| 模式 | 示例 |
|------|------|
| reject then correct | "不是技术问题，而是商业决策" |
| correct then reject | "真正的创新者是五种特质同时拉满的人，而不是单纯'聪明'的人" |
| chained negation | "不是A，不是B，而是C" |
| symmetric contrast | "适合X，不适合Y" |
| negation + hedge | "这不是关于X，而是关于Y" |

**改法**：直接说正面结论，不要用否定句铺垫。

```
❌ "AI写作工具，不是帮你写文章，而是帮你提效率"
✅ "AI写作工具能帮你提高效率"

❌ "真正的创新者不是'有创意的人'，而是五种特质同时拉满的人"
✅ "真正的创新者是五种特质同时拉满的人"
```

---

### 第二类：废话过渡句

AI 永远在"铺垫"，人直接说。

**禁止短语**：

```
开场宣布类：
"我先给你个结论"、"重点来了"、"不拐弯抹角"、
"让我来分析一下"、"让我来谈谈"、"先说答案"、
"先说核心"、"一句话概括"、"简而言之"、
"总结一下"、"总而言之"、"综上所述"

强调铺垫类：
"值得注意的是"、"实际上"、"事实上"、
"更重要的是"、"关键在于"、"本质上"、
"归根结底"、"说白了"

客套话类：
"当然"、"当然可以"、"Great question"、
"I'd be happy to"、"It's worth noting"、
"Let me break this down"
```

**改法**：直接说内容，不要宣布你要说什么。

---

### 第三类：黑话词汇

商业黑话是 AI 味的重灾区。

**禁止词表**：

| 禁止 | 替换 |
|------|------|
| 抓手 | 关键 / 核心 |
| 赋能 | 帮助 / 提升 |
| 压一句 | 说个重点 |
| 链路 | 流程 / 过程 |
| 闭环 | 完整体系 |
| 深耕 | 深入 / 专注 |
| 沉淀 | 积累 |
| 矩阵 | 组合 / 系统 |
| 激活 | 激发 / 调动 |
| 拉满 | 最大化 |
| 突围 | 突破 |
| 打通 | 解决 / 连接 |
| 落地 | 实现 / 执行 |
| 驱动 | 推动 |
| 迭代 | 改进 / 更新 |
| 优化 | 改善 / 调整 |
| 复用 | 重复使用 |
| 顶层设计 | 整体规划 |
| 高屋建瓴 | 全面分析 |

英文商业黑话（同等处理）：

| 禁止 | 替换 |
|------|------|
| leverage | use |
| deep dive | analysis |
| game-changer | important |
| double down | commit |
| take a step back | reconsider |
| landscape | situation |
| moving forward | next |
| going forward | from now on |

---

### 第四类：标点滥用

**禁止**：
- 每句话都加破折号——这制造了虚假的"强调感"
- 用双引号打比喻（"AI就像一艘船"）除非是真正引用
- 连续使用冒号 + 列表制造"结构感"

**改法**：
- 破折号只在真正需要补充说明时用，不要装饰性使用
- 比喻用"像"、"如同"等词，不要用双引号包裹

---

### 第五类：模板化句式

**禁止**：

1. 三段式法则（分点叙述过度）
   ```
   ❌ "第一，选题；第二，写框架；第三，填充内容"
   ✅ "先定选题，再写框架，然后填充内容"（或者直接不分成三点）
   ```

2. 强制对称
   ```
   ❌ "既要重视，又要落实"
   ✅ "要重视，也要落实"（或者只说一方面）
   ```

3. 总结标签
   ```
   ❌ "In conclusion..." / "简而言之..." / "一句话总结："
   ✅ 直接说最后一句，不要标签
   ```

---

### 第六类：语气问题

**禁止**：

1. 过度中立（永远给正反两面）
   ```
   ❌ "这个问题从多个角度来看都很复杂，不同的人有不同的看法"
   ✅ "这个问题很复杂，我的看法是……"
   ```

2. 被动语态滥用
   ```
   ❌ "这个问题已经被广泛讨论"
   ✅ "人们已经广泛讨论这个问题" 或 "广泛讨论的问题是……"
   ```

3. 模糊限定词
   ```
   ❌ "在某种程度上"、"在一定条件下"、"从某种程度来说"
   ✅ 直接说你的判断
   ```

---

### 第七类：句子节奏问题

**问题表现**：
- 每句话长度完全相同
- 每句话结构完全相同
- 没有长短变化

**改法**：
- 让一部分句子短（5-10字）
- 让一部分句子长
- 段落结尾要有变化，不要每段都是陈述句结尾

---

## 改写示例

### 示例一：黑话改写

```
输入：
"这个项目的核心抓手就是优化内容生产的链路，实现体验的闭环，最终赋能业务增长。"

输出：
"这个项目的关键是优化内容生产流程，让用户体验完整落地，真正帮助业务增长。"
```

### 示例二：否定对比改写

```
输入：
"AI写作工具不是替代你思考，而是帮你整理思路。"

输出：
"AI写作工具能帮你整理思路，但不能替代你思考。"（或者直接省略前半句）
```

### 示例三：废话过渡改写

```
输入：
"让我来分析一下这个问题。首先，我给你个结论：核心在于执行。重点来了——不要想太多。"

输出：
"核心在于执行。不要想太多，做就是了。"
```

### 示例四：结构改写

```
输入：
"第一，选题；第二，写框架；第三，填充内容；第四，检查修改。"

输出：
"先定选题，再写框架，然后填充内容，最后检查。"（或者直接不分成四点）
```

---

## 改写后检查清单

改写完成后，逐项检查：

```
[ ] 没有"不是X，而是Y"结构
[ ] 没有废话过渡句（我给你个结论、重点来了等）
[ ] 没有黑话（抓手、赋能、压一句等）
[ ] 破折号和双引号使用合理，不是装饰性使用
[ ] 没有强制分点叙述
[ ] 有立场，不是永远中立
[ ] 句子长短有变化
[ ] 没有"简而言之"、"总结一下"等总结标签
[ ] 语气像人说话，不像机器背稿
```

---

## 技术说明

deslop 综合了以下开源项目的规则：

- **blader/humanizer** — 基础框架，基于维基百科 AI 写作特征指南
- **hardikpandya/stop-slop** — 短语和结构双清单
- **conorbronsdon/avoid-ai-writing** — 21 类模式，43 条替换规则
- **hexiecs/talk-normal** — 否定对比结构禁令，废话过渡句检测

---

## 安装方式

**方式一：Claude Code / OpenClaw / Hermes**

```bash
npx skills add https://github.com/xingpt88/NO_AI_TALK.git --skill deslop
```

**方式二：手动安装**

将 `skills/deslop/SKILL.md` 保存到对应工具的 skills 目录：

```
Claude Code:  ~/.claude/skills/deslop/SKILL.md
Hermes:       ~/.hermes/skills/deslop/SKILL.md
OpenClaw:     ~/.openclaw/skills/deslop/SKILL.md
Cursor:       ~/.cursor/skills/deslop/SKILL.md
```

**方式三：粘贴链接**

直接把仓库链接粘贴到聊天窗口，让 Agent 自动安装。

---

## 相关的优秀项目

如果你需要更多去 AI 味的工具，推荐以下项目：

| 项目 | 地址 |
|------|------|
| talk-normal | github.com/hexiecs/talk-normal |
| Humanizer-zh | github.com/op7418/Humanizer-zh |
| stop-slop | github.com/hardikpandya/stop-slop |
| avoid-ai-writing | github.com/conorbronsdon/avoid-ai-writing |
| Caveman | github.com/juliusbrussee/caveman |
| humanize-chinese | github.com/voidborne-d/humanize-chinese |
