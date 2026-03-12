# 飞书多智能体团队协作 - 架构设计

## 系统架构

```
┌─────────────────────────────────────────────────────────────────┐
│                        飞书群组（单群组）                         │
│                    Chat ID: oc_xxxxxxxx                          │
│                      话题模式启用                                 │
├──────────────┬──────────────┬──────────────┬──────────────────┤
│   话题1       │   话题2       │   话题3       │     话题4        │
│  项目主管     │  执行组A      │  执行组B      │    质量审核      │
│  Manager     │   Team A     │   Team B     │ Quality Checker │
├──────────────┴──────────────┴──────────────┴──────────────────┤
│                      OpenClaw Gateway                           │
│                    WebSocket 长连接                              │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      Agent 工作区目录                             │
│  workspace-agents/                                              │
│  ├── project-manager/SOUL.md                                    │
│  ├── team-a/SOUL.md                                            │
│  ├── team-b/SOUL.md                                            │
│  └── quality-checker/SOUL.md                                   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    共享文件系统（协调层）                         │
│  projects/project-name/.coordination/                           │
│  ├── project-status.json     ← 项目总状态                        │
│  ├── notifications/                                             │
│  │   ├── notify-team-a.json  ← 通知执行组A                      │
│  │   ├── notify-team-b.json  ← 通知执行组B                      │
│  │   └── notify-quality.json ← 通知审核员                      │
│  └── tasks/                                                     │
│      └── task-001.json       ← 任务详情                        │
└─────────────────────────────────────────────────────────────────┘
```

## 核心设计理念

### 1. 话题隔离
- 每个Agent在独立话题中工作
- 避免消息混淆和上下文污染
- 用户可根据需要关注特定话题

### 2. 共享文件协调
- Agent之间不直接通信
- 通过文件系统传递状态和信息
- 主管Agent负责汇总和协调

### 3. 人类决策中心
- Agent生成内容和报告
- 人类做最终决策
- Agent执行决策结果

## 数据流

### 任务分配流
```
用户@主管启动项目
    ↓
主管创建 project-status.json
    ↓
主管创建 notify-team-a.json
主管创建 notify-team-b.json
    ↓
用户@Team-A 开始工作
    ↓
Team-A 读取通知文件
    ↓
Team-A 生成内容
    ↓
Team-A 更新 project-status.json
    ↓
Cron 触发主管检查
    ↓
主管发现状态更新
    ↓
主管建议用户触发审核
    ↓
用户@审核员执行审核
    ↓
审核员生成报告
    ↓
审核员更新状态
```

### 进度汇报流
```
Cron 定时触发（每30分钟）
    ↓
主管读取 project-status.json
    ↓
主管分析各任务状态
    ↓
主管检查 deadline
    ↓
主管生成进度报告
    ↓
主管发送给用户
```

## 关键技术点

### 1. requireMention: true
- 确保只有被@的Agent回复
- 避免所有Agent同时响应
- 关键配置：群组级别和账号级别都要设置

### 2. 话题ID隔离
- 每个话题有唯一 thread_id
- Agent在不同话题中有独立会话
- OpenClaw 自动管理会话隔离

### 3. 文件系统API
```javascript
// Agent通过工具读取协调文件
read_file("projects/xxx/.coordination/project-status.json")

// Agent更新状态
write_file("projects/xxx/.coordination/tasks/task-001.json", newContent)

// Agent创建通知
create_notification("team-a", "new_task", "任务已分配")
```

### 4. Cron定时任务
```json
{
  "schedule": { "kind": "every", "everyMs": 1800000 },
  "payload": {
    "kind": "agentTurn",
    "message": "@主管执行协调检查"
  }
}
```

## 扩展性设计

### 添加新Agent
1. 复制模板目录
2. 修改 SOUL.md 角色定义
3. 在 openclaw.json 添加账号配置
4. 更新 agentToAgent.allow 列表
5. 添加 binding 配置

### 修改任务流程
1. 编辑 project-status.json 任务列表
2. 调整各Agent SOUL.md 中的响应逻辑
3. 修改 Cron 触发频率（如需）

### 自定义输出格式
修改各Agent的SOUL.md中的"输出模板"部分：
- 主管的汇报格式
- 执行组的内容格式
- 审核员的报告格式

## 故障处理

### 场景1：Agent不回复
- 检查飞书应用是否发布
- 检查权限是否开通
- 检查 requireMention 配置
- 查看 OpenClaw 日志

### 场景2：跨话题通信失败
- 确认共享文件目录存在
- 检查文件读写权限
- 确认主管Cron正常运行

### 场景3：定时任务不触发
- 检查 Cron 配置格式
- 查看 Gateway 日志
- 手动触发测试
