#!/bin/bash
# 飞书话题团队模式 - 安装脚本
# Feishu Topic Team Skill Installer
# 形式四：单群组 + 多话题 + 多AI专家协作

set -e

echo "🚀 飞书话题团队模式（形式四）安装器"
echo "======================================"
echo ""
echo "📋 模式说明："
echo "  • 单群组：1个飞书群组（开启话题模式）"
echo "  • 多话题：3-8个话题（根据不同场景）"
echo "  • 多AI专家：每个话题1个AI机器人"
echo "  • 最终汇总：汇总智能体整合各方意见"
echo ""

# 检查参数
if [ $# -lt 2 ]; then
    echo "用法: ./install.sh <项目名> <场景编号>"
    echo ""
    echo "场景编号（1-8）："
    echo "  【类型一】利益不同方视角"
    echo "    1. 人才培养方案制定 ⭐ 最常用"
    echo "    2. 校企合作单位考察评估"
    echo "    3. 专业建设质量诊断"
    echo "    4. 教学比赛作品评价（利益方视角）"
    echo ""
    echo "  【类型二】多个评价标准角度"
    echo "    5. 课题/项目评审"
    echo "    6. 教学比赛作品评价（评价标准视角）"
    echo "    7. 在线开放课程评审"
    echo "    8. 教学成果奖申报评审"
    echo ""
    echo "示例: ./install.sh my-project 1"
    exit 1
fi

PROJECT_NAME=$1
SCENARIO_ID=$2
SKILL_DIR="$(dirname "$0")"
PROJECT_DIR="/workspace/projects/${PROJECT_NAME}"

# 验证场景编号
if ! [[ "$SCENARIO_ID" =~ ^[1-8]$ ]]; then
    echo "❌ 错误：场景编号必须是1-8之间的数字"
    exit 1
fi

# 场景名称映射
declare -A SCENARIO_NAMES=(
    [1]="人才培养方案制定"
    [2]="校企合作单位考察评估"
    [3]="专业建设质量诊断"
    [4]="教学比赛作品评价（利益方视角）"
    [5]="课题/项目评审"
    [6]="教学比赛作品评价（评价标准视角）"
    [7]="在线开放课程评审"
    [8]="教学成果奖申报评审"
)

# 场景类型映射
declare -A SCENARIO_TYPES=(
    [1]="利益不同方视角"
    [2]="利益不同方视角"
    [3]="利益不同方视角"
    [4]="利益不同方视角"
    [5]="多个评价标准角度"
    [6]="多个评价标准角度"
    [7]="多个评价标准角度"
    [8]="多个评价标准角度"
)

# 话题数量映射
declare -A TOPIC_COUNTS=(
    [1]=6
    [2]=5
    [3]=5
    [4]=4
    [5]=6
    [6]=6
    [7]=8
    [8]=6
)

SCENARIO_NAME="${SCENARIO_NAMES[$SCENARIO_ID]}"
SCENARIO_TYPE="${SCENARIO_TYPES[$SCENARIO_ID]}"
TOPIC_COUNT="${TOPIC_COUNTS[$SCENARIO_ID]}"

echo "📋 安装信息"
echo "项目名: ${PROJECT_NAME}"
echo "场景: ${SCENARIO_NAME}"
echo "类型: ${SCENARIO_TYPE}"
echo "话题数: ${TOPIC_COUNT}个"
echo "目录: ${PROJECT_DIR}"
echo ""

# 创建目录结构
echo "📁 创建目录结构..."
mkdir -p "${PROJECT_DIR}/config"
mkdir -p "${PROJECT_DIR}/shared/topics"
mkdir -p "${PROJECT_DIR}/shared/summary"
mkdir -p "${PROJECT_DIR}/shared/status"
mkdir -p "${PROJECT_DIR}/shared/reports"

# 复制模板文件
echo "📄 复制模板文件..."
cp "${SKILL_DIR}/templates/config/project-info.template.json" "${PROJECT_DIR}/config/project-info.json"
cp "${SKILL_DIR}/templates/config/topics-config.template.yaml" "${PROJECT_DIR}/config/topics-config.yaml"

# 生成项目信息文件
echo "📝 生成项目信息配置..."
cat > "${PROJECT_DIR}/config/project-info.json" << EOF
{
  "_comment": "飞书话题团队模式 - 项目信息配置",
  "project_name": "${PROJECT_NAME}",
  "scenario": "${SCENARIO_ID}",
  "scenario_name": "${SCENARIO_NAME}",
  "scenario_type": "${SCENARIO_TYPE}",
  "deadline": "$(date -d '+30 days' +%Y-%m-%d)",
  "topics_count": ${TOPIC_COUNT},
  "topics": [
    【根据场景${SCENARIO_ID}配置${TOPIC_COUNT}个话题】
  ],
  "feishu_config": {
    "chat_id": "【请填写群组Chat ID】",
    "chat_name": "【请填写群组名称】",
    "apps": [
      【请配置${TOPIC_COUNT}个飞书应用】
    ]
  },
  "_next_step": "发送触发词 '话题团队' 可启动交互式配置向导"
}
EOF

# 生成OpenClaw配置片段
echo "⚙️  生成OpenClaw配置模板..."
cat > "${PROJECT_DIR}/openclaw-config-snippet.json" << EOF
{
  "_comment": "飞书话题团队模式 - OpenClaw配置片段（形式四）",
  "_mode": "单群组 + 多话题 + 多AI专家",
  "_setup_guide": "将此配置合并到您的openclaw.json",
  
  "agents": {
    "list": [
      【${TOPIC_COUNT}个Agent配置，每个话题1个】
    ]
  },
  
  "channels": {
    "feishu": {
      "enabled": true,
      "requireMention": true,
      "accounts": {
        【${TOPIC_COUNT}个飞书应用账号配置】
      },
      "groups": {
        "YOUR_CHAT_ID": {
          "requireMention": true,
          "groupPolicy": "open",
          "enabled": true,
          "topicMode": true
        }
      }
    }
  },
  
  "bindings": [
    【Agent与飞书账号的绑定配置】
  ]
}
EOF

# 生成飞书配置清单
echo "📱 生成飞书配置清单..."
cat > "${PROJECT_DIR}/feishu-setup-checklist.md" << EOF
# ${PROJECT_NAME} - 飞书配置清单

## 项目信息
- 场景: ${SCENARIO_NAME}
- 类型: ${SCENARIO_TYPE}
- 话题数: ${TOPIC_COUNT}个

## 配置步骤（用户与AI协作）

### 步骤1: 创建飞书群组（您操作）
- [ ] 在飞书创建群组
- [ ] 开启【话题模式】
- [ ] 获取群组 Chat ID

### 步骤2: 创建${TOPIC_COUNT}个飞书应用（您操作）
访问: https://open.feishu.cn/app/

创建以下应用：
EOF

# 根据场景添加话题列表
case $SCENARIO_ID in
    1)
        echo "- [ ] 应用1: 企业视角" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用2: 行业专家视角" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用3: 学校视角" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用4: 教师视角" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用5: 学生视角" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用6: 方案汇总" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        ;;
    5)
        echo "- [ ] 应用1: 创新性评审" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用2: 可行性评审" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用3: 预算合理性" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用4: 学术规范性" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用5: 产业应用" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用6: 评审汇总" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        ;;
    7)
        echo "- [ ] 应用1: 教师团队" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用2: 课程设计" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用3: 课程建设" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用4: 课程实施" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用5: 应用效果" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用6: 课程创新" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用7: 否定性指标" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        echo "- [ ] 应用8: 评审汇总" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        ;;
    *)
        for i in $(seq 1 $TOPIC_COUNT); do
            echo "- [ ] 应用${i}: 话题${i}" >> "${PROJECT_DIR}/feishu-setup-checklist.md"
        done
        ;;
esac

cat >> "${PROJECT_DIR}/feishu-setup-checklist.md" << EOF

### 步骤3: 发送凭证给AI，AI完成配置（协作）
将应用的 App ID 和 App Secret 发送给我

### 步骤4: 添加机器人、开通权限、发布应用（您操作）
每个应用：
- [ ] 添加机器人
- [ ] 开通权限（im:message:send_as_bot, im:message.group_msg, im:chat:readonly）
- [ ] 设置事件订阅为"长链接"
- [ ] 添加事件：接收消息 v2.0
- [ ] 发布应用

### 步骤5: 告诉AI应用已发布，AI完成配对（协作）
发送消息："应用已发布"

### 步骤6: 将机器人加入群组（您操作）
将${TOPIC_COUNT}个机器人添加到群组

### 步骤7: 发送Chat ID给AI，AI完成最终配置（协作）
发送：群组Chat ID: oc_xxxxxx

### 步骤8: 测试启动
在群组的话题中发送：
\`\`\`
@话题1机器人 开始分析
\`\`\`
EOF

# 创建使用说明
echo "📖 生成使用说明..."
cat > "${PROJECT_DIR}/README.md" << EOF
# ${PROJECT_NAME} - 飞书话题团队模式

## 项目信息
- **场景**: ${SCENARIO_NAME}
- **类型**: ${SCENARIO_TYPE}
- **话题数**: ${TOPIC_COUNT}个

## 项目结构

\`\`\`
${PROJECT_DIR}/
├── config/
│   ├── project-info.json        # 项目信息配置
│   └── topics-config.yaml       # 话题配置
├── shared/
│   ├── topics/                  # 各话题讨论记录
│   ├── summary/                 # 汇总成果
│   ├── status/                  # 状态跟踪
│   └── reports/                 # 生成的报告
├── openclaw-config-snippet.json # OpenClaw配置片段
├── feishu-setup-checklist.md    # 飞书配置清单
└── README.md                    # 本文件
\`\`\`

## 快速开始

### 方式1: 交互式配置向导（推荐）
发送触发词：
\`\`\`
话题团队
\`\`\`
系统将自动引导您完成配置。

### 方式2: 手动配置
1. 按 feishu-setup-checklist.md 完成飞书设置
2. 将 openclaw-config-snippet.json 合并到您的 openclaw.json
3. 填入飞书应用的 App ID 和 App Secret
4. 重启 Gateway: openclaw gateway restart

## 使用方式

在飞书群组的不同话题中@对应的AI机器人：

\`\`\`
话题1: @企业视角 分析岗位技能要求
话题2: @教师视角 评估教学可行性
...
话题${TOPIC_COUNT}: @汇总 生成最终方案
\`\`\`

## 更多信息

- 详细文档: [SKILL.md](../SKILL.md)
- 快速开始: [QUICKSTART.md](../QUICKSTART.md)
- 8种场景: [docs/university_teachers-scenarios.md](../docs/university_teachers-scenarios.md)
EOF

echo ""
echo "✅ 安装完成！"
echo ""
echo "📁 项目目录: ${PROJECT_DIR}"
echo ""
echo "📝 下一步:"
echo "1. 查看 ${PROJECT_DIR}/feishu-setup-checklist.md 获取配置清单"
echo "2. 发送触发词 '话题团队' 启动交互式配置向导"
echo "3. 或手动按清单完成飞书配置"
echo ""
echo "📖 查看 ${PROJECT_DIR}/README.md 获取使用说明"
echo ""
