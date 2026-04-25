#!/bin/bash
# =============================================================================
# Hermes ↔ Claude Code Skills Sync Script
# =============================================================================
# 同步 ~/.hermes/skills/ 到 ~/.claude/skills/
# Hermes skill 结构: ~/.hermes/skills/<category>/<skill-name>/SKILL.md
# Claude Code 结构:   ~/.claude/skills/<skill-name>/SKILL.md
#
# 用法:
#   ./sync-skills-to-claude.sh          单向同步 Hermes → Claude Code (默认)
#   ./sync-skills-to-claude.sh --pull   单向同步 Claude Code → Hermes
#   ./sync-skills-to-claude.sh --bi     双向同步
#   ./sync-skills-to-claude.sh --list   列出所有 skill
# =============================================================================

set -e

HERMES_SKILLS="$HOME/.hermes/skills"
CLAUDE_SKILLS="$HOME/.claude/skills"
LOG_DIR="$HOME/.hermes/logs"
LOG_FILE="$LOG_DIR/skill-sync.log"

# 日志函数
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# 确保日志目录存在
mkdir -p "$LOG_DIR"

# =============================================================================
# 从 Hermes skill 路径提取 skill 名称
# 例如: ~/.hermes/skills/apple/apple-reminders/SKILL.md → apple-reminders
# =============================================================================
extract_hermes_skill_name() {
    local skill_path="$1"
    # skill 路径是 ~/.hermes/skills/<category>/<skill-name>/SKILL.md
    # skill-name 是倒数第二个目录名
    local dir=$(dirname "$skill_path")
    basename "$dir"
}

# =============================================================================
# 从 Claude Code skill 路径提取 skill 名称
# 例如: ~/.claude/skills/apple-reminders/SKILL.md → apple-reminders
# =============================================================================
extract_claude_skill_name() {
    local skill_path="$1"
    # skill 路径是 ~/.claude/skills/<skill-name>/SKILL.md
    local dir=$(dirname "$skill_path")
    basename "$dir"
}

# =============================================================================
# 单向同步: Hermes → Claude Code
# =============================================================================
sync_to_claude() {
    log "开始同步 Hermes skills → Claude Code"

    local count=0
    local skipped=0

    # 查找所有 Hermes SKILL.md 文件
    while IFS= read -r skill_path; do
        local skill_name=$(extract_hermes_skill_name "$skill_path")
        local dest_dir="$CLAUDE_SKILLS/$skill_name"
        local dest_file="$dest_dir/SKILL.md"

        # 检查是否需要同步
        if [[ -f "$dest_file" ]] && [[ "$dest_file" -nt "$skill_path" ]]; then
            log "  ⊘ 跳过(已是最新): $skill_name"
            ((skipped++))
        else
            mkdir -p "$dest_dir"
            cp "$skill_path" "$dest_file"
            log "  ✓ 同步: $skill_name"
            ((count++))
        fi
    done < <(find "$HERMES_SKILLS" -name "SKILL.md" 2>/dev/null)

    log "同步完成，${count} 个更新，${skipped} 个跳过"
}

# =============================================================================
# 单向同步: Claude Code → Hermes
# =============================================================================
sync_from_claude() {
    log "开始同步 Claude Code skills → Hermes"

    local count=0

    # Claude Code skill 结构是扁平的，直接查找 SKILL.md
    while IFS= read -r skill_path; do
        local skill_name=$(extract_claude_skill_name "$skill_path")

        # 查找 Hermes 中对应 skill 的位置（可能在某个 category 子目录下）
        local hermes_skill_path=$(find "$HERMES_SKILLS" -mindepth 2 -name "SKILL.md" -path "*/$skill_name/SKILL.md" 2>/dev/null | head -1)

        if [[ -n "$hermes_skill_path" ]]; then
            # Hermes 已有这个 skill，比较时间
            if [[ "$skill_path" -nt "$hermes_skill_path" ]]; then
                cp "$skill_path" "$hermes_skill_path"
                log "  ✓ 更新: $skill_name"
                ((count++))
            else
                log "  ⊘ 跳过(已是最新): $skill_name"
            fi
        else
            # Hermes 没有这个 skill，创建目录
            # 默认放到 openclaw-imports category 下
            local new_dir="$HERMES_SKILLS/openclaw-imports/$skill_name"
            mkdir -p "$new_dir"
            cp "$skill_path" "$new_dir/SKILL.md"
            log "  ✓ 新增: $skill_name (到 openclaw-imports/)"
            ((count++))
        fi
    done < <(find "$CLAUDE_SKILLS" -name "SKILL.md" 2>/dev/null)

    log "同步完成，共 ${count} 个更新"
}

# =============================================================================
# 双向同步
# =============================================================================
sync_bidirectional() {
    log "=== 双向同步开始 ==="
    sync_to_claude
    log ""
    sync_from_claude
    log "=== 双向同步完成 ==="
}

# =============================================================================
# 列出所有 skill
# =============================================================================
list_skills() {
    echo "=== Hermes Skills ($(find "$HERMES_SKILLS" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')个) ==="
    find "$HERMES_SKILLS" -name "SKILL.md" 2>/dev/null | while IFS= read -r p; do
        extract_hermes_skill_name "$p"
    done | sort | sed 's/^/  /'

    echo ""
    echo "=== Claude Code Skills ($(find "$CLAUDE_SKILLS" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')个) ==="
    find "$CLAUDE_SKILLS" -name "SKILL.md" 2>/dev/null | while IFS= read -r p; do
        extract_claude_skill_name "$p"
    done | sort | sed 's/^/  /'
}

# =============================================================================
# 主入口
# =============================================================================
case "${1:-}" in
    --to-claude|"")
        sync_to_claude
        ;;
    --pull)
        sync_from_claude
        ;;
    --bi)
        sync_bidirectional
        ;;
    --list|-l)
        list_skills
        ;;
    --help|-h)
        echo "Hermes ↔ Claude Code Skills Sync"
        echo ""
        echo "用法:"
        echo "  $0              单向同步 Hermes → Claude Code"
        echo "  $0 --to-claude  单向同步 Hermes → Claude Code"
        echo "  $0 --pull       单向同步 Claude Code → Hermes"
        echo "  $0 --bi         双向同步"
        echo "  $0 --list       列出所有 skill"
        echo "  $0 --help       显示帮助"
        ;;
    *)
        echo "未知参数: $1"
        echo "使用 --help 查看帮助"
        exit 1
        ;;
esac
