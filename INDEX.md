# 飞书话题团队模式 - 文档导航

欢迎来到飞书话题团队模式（形式四）文档中心！

## 🚀 新用户从这里开始

**完全新手？** → [README.md](README.md) - 项目总览和核心特性

**想快速上手？** → [QUICKSTART.md](QUICKSTART.md) - 5分钟快速启动指南

**详细使用说明？** → [SKILL.md](SKILL.md) - 完整的技能定义和工作流

**准备开始？** → [START_HERE.md](START_HERE.md) - 启动指南

## 📚 按需求查找文档

### 我想了解...

**这个Skill能做什么？**
→ [README.md#适用场景](README.md#适用场景)

**如何安装配置？**
→ [SKILL.md#快速开始](SKILL.md#快速开始)
→ [install.sh](install.sh) - 安装脚本
→ [setup.sh](setup.sh) - 配置管理脚本

**8种预设场景是什么？**
→ [docs/university_teachers-scenarios.md](docs/university_teachers-scenarios.md)

**如何根据我的场景定制？**
→ [docs/customization-guide.md](docs/customization-guide.md)

**工作流程是怎样的？**
→ [docs/architecture.md](docs/architecture.md) - 架构设计
→ [tech_demo.py](tech_demo.py) - 技术流程演示

**如何避免常见问题？**
→ [docs/best-practices.md](docs/best-practices.md) - 最佳实践
→ [SKILL.md#故障排查](SKILL.md#故障排查)

### 我在做...

**人才培养方案制定？**
→ 场景1（类型一：利益不同方视角）
→ [docs/university_teachers-scenarios.md#场景1](docs/university_teachers-scenarios.md#场景1)

**校企合作单位评估？**
→ 场景2（类型一）

**课题/项目评审？**
→ 场景5（类型二：多个评价标准角度）

**在线开放课程评审？**
→ 场景7（类型二）
→ 7个评价维度 + 否定性指标排查

**其他场景？**
→ [docs/customization-guide.md](docs/customization-guide.md) - 通用定制指南

## 📁 文档目录结构

```
skills/feishu-topic-team/
│
├── 📄 入门文档
│   ├── README.md                 # 项目介绍（从这里开始）
│   ├── QUICKSTART.md            # 快速参考卡片
│   ├── START_HERE.md            # 启动指南
│   ├── SKILL.md                 # 技能定义和工作流（核心）
│   └── INDEX.md                 # 本文档 - 导航中心
│
├── 🛠️ 配置脚本
│   ├── install.sh               # 项目安装脚本
│   ├── setup.sh                 # 配置管理脚本
│   └── guide.sh                 # 信息展示菜单
│
├── 📖 详细文档
│   └── docs/
│       ├── architecture.md      # 架构设计
│       ├── customization-guide.md  # 自定义指南
│       ├── best-practices.md    # 最佳实践
│       └── university_teachers-scenarios.md  # 8种场景详解
│
├── 🔧 配置模板
│   └── templates/
│       └── config/
│           ├── project-info.template.json    # 项目信息模板
│           └── topics-config.template.yaml   # 话题配置模板
│
├── 💡 技术演示
│   └── tech_demo.py             # 技术流程演示
│
└── 📦 技能封装
    ├── feishu-topic-team.skill              # 技能文件
    └── feishu-topic-team-v2.0.skill.tar.gz  # 技能压缩包
```

## 🎯 快速问题解答

### Q: 这个Skill适合我吗？
**A:** 如果你有**需要多角度输入并汇总成统一成果**的任务，那么这个Skill适合你。

典型场景：
- 人才培养方案制定（多方协商）
- 课题/项目评审（多维度评估）
- 课程/成果奖评审（多标准评估）

### Q: 形式四与其他模式的区别？
**A:** 
- **形式一 Pipeline**：顺序执行，适合标准化流程
- **形式二 File Blackboard**：文件协作，适合复杂项目管理
- **形式三-A 单机器人路由**：1个机器人服务多个群组
- **形式三-B 多群组团队**：多个群组，物理隔离
- **形式四 话题团队** ✅：**单群组 + 多话题**，用户体验最佳

### Q: 我需要什么技术基础？
**A:**
- 基础：会使用飞书、会编辑文本文件
- 进阶：了解 OpenClaw 配置
- 不需要编程！

### Q: 最快多久能跑起来？
**A:** 发送触发词 `话题团队`，**25分钟**即可完成配置。

### Q: 可以从几个话题开始？
**A:** 建议**4个**起步：3个专业话题 + 1个汇总。成功后再扩展。

### Q: 人类在团队中做什么？
**A:** 做**决策**和**审阅**。AI负责多角度分析，人类负责协调和最终把关。

### Q: 两大类型场景怎么选？
**A:**
- **类型一（利益不同方视角）**：模拟多方协商，平衡各方诉求
  - 例：人才培养方案、校企合作评估
- **类型二（多个评价标准角度）**：多维度评估，全面分析
  - 例：课题评审、课程评审

## 🔗 外部资源

- [OpenClaw 官方文档](https://docs.openclaw.ai)
- [飞书开放平台](https://open.feishu.cn)
- [飞书话题模式介绍](https://open.feishu.cn/document/home/introduction-to-topic-mode)

## 🤝 获取帮助

- **有问题？** 查看 [SKILL.md#故障排查](SKILL.md#故障排查)
- **想定制？** 参考 [docs/customization-guide.md](docs/customization-guide.md)
- **有建议？** 提交 Issue 或 PR

---

**找到您需要的文档了吗？开始构建您的话题协作团队吧！** 🚀
