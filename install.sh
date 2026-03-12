#!/bin/bash
# Feishu Multi-Agent Team Skill 安装脚本

set -e

echo "🚀 Feishu Multi-Agent Team Skill 安装器"
echo "========================================"

# 检查参数
if [ $# -lt 2 ]; then
    echo "用法: ./install.sh <项目名> <群组ChatID>"
    echo "示例: ./install.sh my-project oc_123456789"
    exit 1
fi

PROJECT_NAME=$1
CHAT_ID=$2
SKILL_DIR="$(dirname "$0")"
PROJECT_DIR="/workspace/projects/${PROJECT_NAME}"

echo ""
echo "📋 安装信息"
echo "项目名: ${PROJECT_NAME}"
echo "目录: ${PROJECT_DIR}"
echo "群组: ${CHAT_ID}"
echo ""

# 创建目录结构
echo "📁 创建目录结构..."
mkdir -p "${PROJECT_DIR}/workspace-agents"/{project-manager,team-a,team-b,quality-checker}
mkdir -p "${PROJECT_DIR}/projects/${PROJECT_NAME}/.coordination"/{tasks,notifications}

# 复制模板文件
echo "📄 复制模板文件..."
cp "${SKILL_DIR}/templates/workspace-agents/project-manager/SOUL.md" "${PROJECT_DIR}/workspace-agents/project-manager/"
cp "${SKILL_DIR}/templates/workspace-agents/team-a/SOUL.md" "${PROJECT_DIR}/workspace-agents/team-a/"
cp "${SKILL_DIR}/templates/workspace-agents/team-b/SOUL.md" "${PROJECT_DIR}/workspace-agents/team-b/"
cp "${SKILL_DIR}/templates/workspace-agents/quality-checker/SOUL.md" "${PROJECT_DIR}/workspace-agents/quality-checker/"

# 初始化项目状态文件
echo "📝 初始化项目状态..."
cat > "${PROJECT_DIR}/projects/${PROJECT_NAME}/.coordination/project-status.json" << EOF
{
  "projectName": "${PROJECT_NAME}",
  "projectId": "${PROJECT_NAME}-$(date +%Y%m%d)",
  "startDate": "$(date +%Y-%m-%d)",
  "targetDate": "$(date -d '+30 days' +%Y-%m-%d)",
  "overallProgress": 0,
  "lastUpdate": "$(date -Iseconds)",
  "tasks": [
    {
      "id": "task-001",
      "name": "任务A",
      "assignee": "team-a",
      "status": "assigned",
      "progress": 0,
      "deadline": "$(date -d '+7 days' +%Y-%m-%d)"
    },
    {
      "id": "task-002",
      "name": "任务B",
      "assignee": "team-b",
      "status": "assigned",
      "progress": 0,
      "deadline": "$(date -d '+14 days' +%Y-%m-%d)"
    }
  ]
}
EOF

# 创建 OpenClaw 配置片段
echo "⚙️  生成配置模板..."
cat > "${PROJECT_DIR}/openclaw-config-snippet.json" << EOF
{
  "agents": {
    "list": [
      {
        "id": "${PROJECT_NAME}-manager",
        "name": "项目主管",
        "workspace": "${PROJECT_DIR}/workspace-agents/project-manager"
      },
      {
        "id": "${PROJECT_NAME}-team-a",
        "name": "执行组A",
        "workspace": "${PROJECT_DIR}/workspace-agents/team-a"
      },
      {
        "id": "${PROJECT_NAME}-team-b",
        "name": "执行组B",
        "workspace": "${PROJECT_DIR}/workspace-agents/team-b"
      },
      {
        "id": "${PROJECT_NAME}-quality",
        "name": "质量审核",
        "workspace": "${PROJECT_DIR}/workspace-agents/quality-checker"
      }
    ]
  },
  "tools": {
    "agentToAgent": {
      "enabled": true,
      "allow": [
        "${PROJECT_NAME}-manager",
        "${PROJECT_NAME}-team-a",
        "${PROJECT_NAME}-team-b",
        "${PROJECT_NAME}-quality"
      ]
    }
  },
  "bindings": [
    {
      "agentId": "${PROJECT_NAME}-manager",
      "match": {
        "channel": "feishu",
        "accountId": "${PROJECT_NAME}-manager"
      }
    },
    {
      "agentId": "${PROJECT_NAME}-team-a",
      "match": {
        "channel": "feishu",
        "accountId": "${PROJECT_NAME}-team-a"
      }
    },
    {
      "agentId": "${PROJECT_NAME}-team-b",
      "match": {
        "channel": "feishu",
        "accountId": "${PROJECT_NAME}-team-b"
      }
    },
    {
      "agentId": "${PROJECT_NAME}-quality",
      "match": {
        "channel": "feishu",
        "accountId": "${PROJECT_NAME}-quality"
      }
    }
  ],
  "channels": {
    "feishu": {
      "groups": {
        "${CHAT_ID}": {
          "requireMention": true,
          "groupPolicy": "open",
          "enabled": true
        }
      }
    }
  }
}
EOF

# 创建使用说明
echo "📖 生成使用说明..."
cat > "${PROJECT_DIR}/README.md" << EOF
# ${PROJECT_NAME} - 多智能体协作项目

## 项目结构

\`\`\`
${PROJECT_DIR}/
├── workspace-agents/
│   ├── project-manager/SOUL.md
│   ├── team-a/SOUL.md
│   ├── team-b/SOUL.md
│   └── quality-checker/SOUL.md
├── projects/${PROJECT_NAME}/.coordination/
│   └── project-status.json
└── openclaw-config-snippet.json
\`\`\`

## 配置步骤

1. **配置 OpenClaw**
   - 将 openclaw-config-snippet.json 的内容合并到您的 openclaw.json
   - 填入飞书应用的 App ID 和 App Secret

2. **修改角色定义**
   - 编辑各 workspace-agents/*/SOUL.md
   - 根据您的项目需求调整

3. **重启 Gateway**
   \`\`\`
   openclaw gateway restart
   \`\`\`

## 使用流程

1. **话题1** - @项目主管 启动项目
2. **话题2** - @执行组A 开始工作
3. **话题3** - @执行组B 开始工作
4. **话题4** - @质量审核 准备审核

## 更多信息

查看 SKILL.md 获取完整文档。
EOF

echo ""
echo "✅ 安装完成！"
echo ""
echo "📁 项目目录: ${PROJECT_DIR}"
echo ""
echo "📝 下一步:"
echo "1. 编辑 ${PROJECT_DIR}/openclaw-config-snippet.json"
echo "2. 填入飞书应用的 App ID 和 App Secret"
echo "3. 将配置合并到您的 openclaw.json"
echo "4. 编辑各 SOUL.md 文件自定义角色"
echo "5. 重启 Gateway: openclaw gateway restart"
echo ""
echo "📖 查看 ${PROJECT_DIR}/README.md 获取使用说明"
echo ""
