# Feishu Multi-Agent Team - 快速参考

## 🚀 3分钟快速启动

```bash
# 1. 安装 Skill
./install.sh my-project oc_your_chat_id

# 2. 配置飞书应用（4个）
# - 项目主管
# - 执行组A  
# - 执行组B
# - 质量审核

# 3. 填入配置
# 编辑 openclaw-config-snippet.json
# 填入 App ID 和 App Secret

# 4. 合并配置到 openclaw.json
# 重启 Gateway
openclaw gateway restart

# 5. 开始使用！
```

## 📋 常用命令

### 启动项目
```
@项目主管 启动项目
```

### 激活执行组
```
@执行组A 开始工作
@执行组B 开始工作
```

### 查看进度
```
@项目主管 汇报进度
```

### 执行审核
```
@质量审核 审核第1章
```

## 📁 文件位置

| 文件 | 路径 |
|-----|------|
| 项目状态 | `projects/xxx/.coordination/project-status.json` |
| 通知文件 | `projects/xxx/.coordination/notifications/` |
| 主管配置 | `workspace-agents/project-manager/SOUL.md` |
| 执行组A配置 | `workspace-agents/team-a/SOUL.md` |

## 🔧 关键配置

### requireMention（必须）
```json
{
  "channels": {
    "feishu": {
      "groups": {
        "oc_xxxx": {
          "requireMention": true
        }
      }
    }
  }
}
```

### Cron自动汇报（可选）
```json
{
  "schedule": { "kind": "every", "everyMs": 1800000 },
  "payload": {
    "kind": "agentTurn",
    "message": "@项目主管 执行协调检查"
  }
}
```

## 🐛 故障排查

### Agent不回复
- ✅ 飞书应用已发布
- ✅ 权限已开通（im:message:send_as_bot）
- ✅ requireMention 配置正确
- ✅ Gateway 已重启

### 话题混乱
- ✅ 每个话题只@一个机器人
- ✅ 不在一个话题中@多个机器人
- ✅ 话题模式已开启

### 文件无法读取
- ✅ 文件路径正确
- ✅ 目录权限正确
- ✅ Agent有文件系统访问权限

## 💡 最佳实践

1. **先初始化** - 主管先启动，创建协调文件
2. **再激活** - 依次@各Agent激活
3. **定时查看** - 等自动报告，少手动干预
4. **按需审核** - 完成一项审核一项
5. **及时决策** - 有问题立即@主管协调

## 📚 更多文档

- [完整指南](SKILL.md)
- [架构设计](docs/architecture.md)
- [用户指南](docs/human-user-guide.md)
- [示例项目](examples/)
