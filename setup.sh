#!/bin/bash
# 飞书话题团队模式 - 配置管理脚本
# 功能：生成配置模板、检查配置完整性、显示配置指南、运行技术演示
# 注意：交互式配置向导已由 SKILL.md workflow 处理
# Usage: ./setup.sh [选项]

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

print_help() {
    cat << 'EOF'
飞书话题团队模式 - 配置管理脚本

使用方式:
  ./setup.sh --status       查看当前配置状态
  ./setup.sh --template     生成配置模板（用于手动编辑）
  ./setup.sh --check        检查配置完整性
  ./setup.sh --guide        显示飞书配置指南
  ./setup.sh --demo         运行技术流程演示
  ./setup.sh --reset        重置配置为默认状态
  ./setup.sh --help         显示此帮助信息

💡 提示：
  交互式配置向导：发送触发词 '话题团队'
  信息展示菜单：./guide.sh

EOF
}

# 查看配置状态
show_status() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  📊 配置状态${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    # 检查项目信息
    if [ -f "config/project-info.json" ]; then
        echo -e "${GREEN}✓${NC} 项目信息配置已存在"
        
        if command -v python3 &> /dev/null; then
            local project_name=$(python3 -c "import json; d=json.load(open('config/project-info.json')); print(d.get('project_name', '未设置'))" 2>/dev/null || echo "读取失败")
            local scenario=$(python3 -c "import json; d=json.load(open('config/project-info.json')); print(d.get('scenario', '未设置'))" 2>/dev/null || echo "读取失败")
            
            echo ""
            echo "当前配置："
            echo "  项目名称: $project_name"
            echo "  场景类型: $scenario"
        fi
    else
        echo -e "${YELLOW}⚠${NC}  项目信息配置不存在"
        echo "    发送触发词 '话题团队' 可自动生成"
    fi
    
    echo ""
}

# 生成配置模板
generate_template() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  📝 生成配置模板${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    # 生成项目信息模板
    cat > config/project-info.template.json << 'JSONEOF'
{
  "_comment": "飞书话题团队模式 - 项目信息配置",
  "project_name": "【在此填写项目名称】",
  "scenario": "【选择场景编号 1-8】",
  "scenario_name": "【场景名称】",
  "deadline": "2026-04-30",
  "topics": [
    {"name": "话题1", "role": "角色1", "bot_name": "Bot-1"},
    {"name": "话题2", "role": "角色2", "bot_name": "Bot-2"},
    {"name": "话题3", "role": "角色3", "bot_name": "Bot-3"},
    {"name": "汇总", "role": "汇总专家", "bot_name": "Bot-Summary"}
  ],
  "_notice": "可通过发送触发词 '话题团队' 自动生成此配置"
}
JSONEOF
    
    echo -e "${GREEN}✓${NC} 已生成配置模板: config/project-info.template.json"
    echo ""
    echo "说明："
    echo "  此模板供手动编辑使用"
    echo "  建议：发送触发词 '话题团队' 启动交互式向导自动生成配置"
    echo ""
}

# 检查配置完整性
check_config() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  ✅ 配置完整性检查${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    local all_good=true
    local warning_count=0
    
    # 检查项目信息文件
    echo "检查项目信息配置..."
    
    if [ -f "config/project-info.json" ]; then
        echo -e "  ${GREEN}✓${NC} config/project-info.json 存在"
        
        if grep -q "【" config/project-info.json 2>/dev/null; then
            echo -e "  ${YELLOW}⚠${NC}  项目信息中需要填写"
            warning_count=$((warning_count + 1))
            all_good=false
        else
            echo -e "  ${GREEN}✓${NC} 项目信息已填写"
        fi
    else
        echo -e "  ${YELLOW}⚠${NC}  config/project-info.json 不存在"
        echo "     发送触发词 '话题团队' 可自动生成"
        all_good=false
    fi
    
    # 检查其他配置文件
    echo ""
    echo "检查其他配置文件..."
    files=(
        "SKILL.md"
        "README.md"
        "QUICKSTART.md"
        "START_HERE.md"
        "tech_demo.py"
    )
    
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            echo -e "  ${GREEN}✓${NC} $file"
        else
            echo -e "  ${YELLOW}⚠${NC}  $file (缺失)"
        fi
    done
    
    # 总结
    echo ""
    echo "═══════════════════════════════════════════════════════"
    if [ "$all_good" = true ]; then
        echo -e "${GREEN}✅ 所有配置完整！可以开始使用。${NC}"
        echo ""
        echo "下一步："
        echo "  发送触发词 '话题团队' 启动配置向导"
    else
        echo -e "${YELLOW}⚠️  配置需要完善${NC}"
        if [ $warning_count -gt 0 ]; then
            echo "   有 $warning_count 项需要修改"
        fi
        echo ""
        echo "建议操作："
        echo "  1. 发送触发词 '话题团队' 生成交互式配置"
        echo "  2. 按配置清单完成飞书设置"
        echo "  3. 再次运行 ./setup.sh --check 检查配置"
    fi
    echo "═══════════════════════════════════════════════════════"
    echo ""
}

# 显示飞书配置指南
show_feishu_guide() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  📱 飞书配置指南（用户与AI协作）${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    cat << 'EOF'
💡 配置理念：您操作飞书界面，AI负责配置文件编辑和系统重启

【步骤 1：创建飞书群组（您操作）】
────────────────────────────────────────────────────────
1. 在飞书中创建一个群组
2. 开启【话题模式】（群组设置 → 开启话题）
3. 获取群组 Chat ID

【步骤 2：创建3-5个飞书应用（您操作）】
────────────────────────────────────────────────────────

访问：https://open.feishu.cn/app/

根据选择的场景创建应用：

┌────┬────────────────────┬──────────────────────┐
│ 序号│ 应用名称            │ 用途                 │
├────┼────────────────────┼──────────────────────┤
│ 1  │ Topic-1-App        │ 话题1机器人          │
│ 2  │ Topic-2-App        │ 话题2机器人          │
│ 3  │ Topic-3-App        │ 话题3机器人          │
│ 4  │ Topic-4-App        │ 话题4机器人（汇总）  │
└────┴────────────────────┴──────────────────────┘

【步骤 3：发送凭证给AI，AI完成配置（协作）】
────────────────────────────────────────────────────────

将应用的 App ID 和 App Secret 发送给AI，格式：

1. Topic-1-App
   App ID: cli_xxxxxx
   App Secret: xxxxxxxx
...

AI收到后将自动完成 OpenClaw 配置更新。

【步骤 4：添加机器人、开通权限、发布应用（您操作）】
────────────────────────────────────────────────────────

在每个应用中：
  ✅ 添加机器人
  ✅ 开通权限：im:message:send_as_bot、im:message.group_msg、im:chat:readonly
  ✅ 设置事件订阅为"长链接"
  ✅ 添加事件：接收消息 v2.0
  ✅ 发布应用

【步骤 5：告诉AI应用已发布，AI完成配对（协作）】
────────────────────────────────────────────────────────

发送消息："应用已发布"

AI将完成应用与 OpenClaw 的配对。

【步骤 6：将机器人加入群组（您操作）】
────────────────────────────────────────────────────────

在飞书群组中添加所有机器人。

【步骤 7：发送Chat ID给AI，AI完成最终配置（协作）】
────────────────────────────────────────────────────────

发送：群组Chat ID: oc_xxxxxx

AI将编辑配置、重启系统、完成所有配置。

【步骤 8：测试启动】
────────────────────────────────────────────────────────

在群组的话题中发送：
  @话题1机器人 开始分析

如果收到回复，说明配置成功！🎉

EOF
}

# 运行技术演示
run_demo() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  🔧 运行技术流程演示${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    if [ -f "tech_demo.py" ]; then
        echo "正在启动技术演示..."
        echo ""
        python3 tech_demo.py
    else
        echo -e "${RED}错误：找不到 tech_demo.py${NC}"
        echo "请确保文件存在于当前目录"
    fi
    echo ""
}

# 重置配置
reset_config() {
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  🔄 重置配置${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    
    read -rp "确定要重置配置吗？(y/N): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        rm -f config/project-info.json
        rm -f config/project-info.template.json
        rm -f config/topics-config.yaml
        echo ""
        echo -e "${GREEN}✅ 配置已重置${NC}"
        echo ""
        echo "您可以："
        echo "  1. 发送触发词 '话题团队' 启动交互式向导"
        echo "  2. 运行 ./setup.sh --template 生成配置模板"
    else
        echo "已取消"
    fi
    echo ""
}

# 主函数
main() {
    case "${1:-}" in
        --status)
            show_status
            ;;
        --template)
            generate_template
            ;;
        --check)
            check_config
            ;;
        --guide)
            show_feishu_guide
            ;;
        --demo)
            run_demo
            ;;
        --reset)
            reset_config
            ;;
        --help|-h)
            print_help
            ;;
        *)
            print_help
            ;;
    esac
}

main "$@"
