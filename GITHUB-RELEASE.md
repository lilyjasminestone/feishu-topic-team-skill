# GitHub 发布文案

## 📦 Release 标题

```
Feishu Topic Team Skill v1.0 - 飞书单群组多智能体话题协作模式
```

## 📝 Release 描述

```markdown
## 🎉 Feishu Topic Team Skill v1.0 正式发布！

飞书单群组多智能体话题协作模式 - 让多个 AI 机器人在单一飞书群组中通过话题隔离实现高效协作。

---

## ✨ 核心特性

- 🎯 **单群组 + 话题模式** - 所有Agent在一个群组中，通过话题隔离上下文
- 🤖 **多机器人协作** - 4个机器人在同一群组，@不同机器人触发不同Agent
- 📁 **共享状态协调** - 通过文件系统实现跨话题状态同步
- ⏰ **自动化工作流** - Cron定时汇报，人类只需做决策
- 🚀 **一键部署** - 提供完整模板和安装脚本

---

## 🎨 适用场景

- 📚 **教材/文档编写** - 多人协作编写技术文档、培训教材
- 💻 **软件开发管理** - 需求分析、任务分配、代码审核
- 📋 **项目管理** - 活动策划、产品迭代、咨询交付
- 🔬 **专业审核** - 论文审核、代码评审、合规审查
- 🎓 **教育培训** - 课程开发、考试命题、作业批改
- 💼 **企业运营** - 招聘流程、客户服务、财务审核

---

## 🚀 快速开始

### 1. 下载

```bash
wget https://github.com/YOUR_USERNAME/feishu-topic-team-skill/releases/download/v1.0/feishu-topic-team-skill-v1.0.tar.gz
tar -xzvf feishu-topic-team-skill-v1.0.tar.gz
```

### 2. 安装

```bash
cd feishu-topic-team
./install.sh my-project oc_your_chat_id
```

### 3. 配置

- 创建4个飞书企业自建应用
- 填入 App ID 和 App Secret
- 重启 OpenClaw Gateway

### 4. 使用

```
话题1: @Project-Manager 启动项目
话题2: @Team-A 开始工作
话题3: @Team-B 开始工作
话题4: @Quality-Checker 准备审核
```

---

## 📁 包含内容

```
feishu-topic-team/
├── README.md                   # 项目介绍
├── SKILL.md                    # 详细文档
├── QUICKSTART.md              # 快速参考
├── install.sh                 # 一键安装脚本
├── templates/                 # 配置模板
│   ├── openclaw-config.json
│   └── workspace-agents/     # 4个Agent模板
├── examples/                  # 4个场景示例
│   ├── content-writing/      # 内容创作
│   ├── software-dev/         # 软件开发
│   ├── marketing-campaign/   # 营销活动
│   └── training-course/      # 课程开发
└── docs/                      # 详细文档
    ├── architecture.md       # 架构设计
    ├── customization-guide.md # 自定义指南
    └── best-practices.md     # 最佳实践
```

---

## 🎯 四种模式定位

本 Skill 实现 **OpenClaw 多智能体协作的第四种模式**：

| 模式 | 名称 | 核心机制 | 适用场景 |
|-----|------|---------|---------|
| 形式一 | Pipeline | 顺序执行 | 标准化生成 |
| 形式二 | File Blackboard | 文件黑板 | 复杂项目管理 |
| 形式三 | Multi-Group | 多群组分离 | 团队协作 |
| **形式四** | **Topic Team** ✅ | **单群组+话题隔离** | **最佳用户体验** |

---

## 📸 效果展示

### 场景：教材编写项目

```
📌 话题1: 教材主管
@Textbook-Manager 启动项目
→ 👨‍💼 项目已启动，任务已分配

📌 话题2: 编写组A  
@Writing-Group-A 开始编写第1章
→ 📝 第1章已生成（850字），请审核

📌 话题3: 编写组B
@Writing-Group-B 开始编写第5章
→ ✍️ 第5章已生成（900字），请审核

📌 话题4: 质量审核
@Quality-Reviewer 审核第1章
→ 🔍 审核完成！评分82分，建议修改2处
```

---

## ⚡ 为什么选择这个 Skill？

✅ **管理简单** - 单一群组，历史记录统一  
✅ **协作高效** - 话题隔离，互不干扰  
✅ **体验优秀** - @提及触发，符合直觉  
✅ **易于扩展** - 模板化设计，快速定制  
✅ **文档完善** - 从架构到实践，一应俱全  

---

## 📚 文档资源

- [快速开始](QUICKSTART.md)
- [详细文档](SKILL.md)
- [架构设计](docs/architecture.md)
- [自定义指南](docs/customization-guide.md)
- [最佳实践](docs/best-practices.md)
- [四种模式总览](../FOUR-MODES-OVERVIEW.md)

---

## 🤝 贡献

欢迎提交 Issue 和 PR！

---

## 📄 许可证

MIT License

---

**开始构建你的 AI 协作团队吧！** 🚀
```

---

## 🏷️ Tags（标签）

```
openclaw, feishu, lark, multi-agent, skill, collaboration, ai-team, topic-mode
```

## 🎯 标题选项（选一个）

选项1（推荐）：
```
Feishu Topic Team Skill v1.0 - 飞书单群组多智能体话题协作模式
```

选项2：
```
飞书多智能体话题协作 Skill v1.0 发布
```

选项3：
```
OpenClaw 多智能体协作第四种模式：单群组话题协作 v1.0
```

---

复制上面的内容到 GitHub Release 即可！
