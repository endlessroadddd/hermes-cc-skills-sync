# Hermes ↔ Claude Code Skills Sync

双向同步 Hermes 和 Claude Code 的 skill 目录，始终保持两边一致。

## 功能

- **单向同步 Hermes → cc**：把 Hermes 的所有 skill 同步到 Claude Code
- **单向同步 cc → Hermes**：把 Claude Code 的所有 skill 同步回 Hermes
- **双向同步**：两边同时保持一致
- **查看列表**：列出两边的所有 skill

## 原理

Hermes skill 结构：`~/.hermes/skills/<category>/<skill-name>/SKILL.md`

Claude Code 结构：`~/.claude/skills/<skill-name>/SKILL.md`

脚本自动处理嵌套目录的展平/恢复问题。

## 安装

```bash
curl -fsSL https://raw.githubusercontent.com/endlessroadddd/hermes-cc-skills-sync/main/sync-skills.sh -o ~/sync-skills.sh
chmod +x ~/sync-skills.sh
```

或者直接克隆整个仓库：

```bash
git clone https://github.com/endlessroadddd/hermes-cc-skills-sync.git ~/hermes-cc-skills-sync
ln -s ~/hermes-cc-skills-sync/sync-skills.sh ~/sync-skills.sh
```

## 使用方法

```bash
~/sync-skills.sh              # 单向同步 Hermes → Claude Code
~/sync-skills.sh --to-cc      # 单向同步 Hermes → Claude Code
~/sync-skills.sh --pull       # 单向同步 Claude Code → Hermes
~/sync-skills.sh --bi         # 双向同步（推荐）
~/sync-skills.sh --list       # 查看两边的所有 skill
~/sync-skills.sh --help       # 显示帮助
```

## 自动同步

### Hermes Cron Job

把以下 cron job 加到 Hermes，实现每 5 分钟自动双向同步：

```
*/5 * * * * ~/.hermes/scripts/sync-skills-to-claude.sh --bi
```

### macOS LaunchAgent

或者用 launchd 每 5 分钟执行：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.endlessroadddd.skills-sync</string>
    <key>ProgramArguments</key>
    <array>
        <string>/path/to/sync-skills.sh</string>
        <string>--bi</string>
    </array>
    <key>StartInterval</key>
    <integer>300</integer>
</dict>
</plist>
```

## 已包含 Skills

| Skill | 分类 | 功能 |
|-------|------|------|
| **deslop** | writing | 去除 AI 写作痕迹，去除"不是X而是Y"、废话过渡、黑话词汇、标点滥用等，让文字更自然 |

## 推荐使用场景

- 你在 Hermes 创建/修改了 skill，想在 Claude Code 里用
- 你在 Claude Code 里创建/修改了 skill，想在 Hermes 里用
- 两个 agent 工具想共享同一套 skill 库

## 工作流程

```
┌─────────────────┐         ┌─────────────────┐
│     Hermes      │ ←──────→ │  Claude Code    │
│  ~/.hermes/     │  双向     │  ~/.claude/     │
│    skills/      │  同步     │    skills/      │
└─────────────────┘         └─────────────────┘
        ↓                            ↓
   (category/               (扁平结构，
    skill-name/)             skill-name/)
```

## 依赖

- bash
- find
- 标准 Unix 工具（cp, mkdir, sed, tee）

## License

MIT
