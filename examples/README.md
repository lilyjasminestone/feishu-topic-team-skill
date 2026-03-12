# 多场景应用示例

本目录包含不同应用场景的配置示例，帮助您快速理解和使用本 Skill。

## 📚 示例目录

### 1. content-writing/ - 内容创作
**适用场景**: 技术文档、教材、报告编写

**角色配置**:
- 文档主管 (Doc-Manager)
- API文档组 (API-Writer)
- 用户指南组 (Guide-Writer)
- 技术审核 (Tech-Reviewer)
- 语言审核 (Lang-Reviewer)

**核心特点**: 多轮审核、格式统一、专业术语

---

### 2. software-dev/ - 软件开发
**适用场景**: 敏捷开发、项目管理

**角色配置**:
- Tech Lead
- Frontend Team
- Backend Team
- QA Team

**核心特点**: Sprint管理、代码审核、Bug跟踪

---

### 3. marketing-campaign/ - 营销活动
**适用场景**: 产品发布、市场推广

**角色配置**:
- Campaign Manager
- Creative Team
- Production Team
- Compliance Team

**核心特点**: 创意策划、合规审核、预算控制

---

### 4. training-course/ - 课程开发
**适用场景**: 在线课程、培训材料

**角色配置**:
- Course Producer
- Subject Expert
- Instructional Designer
- Media Producer

**核心特点**: 教学设计、多媒体制作、学习目标

---

## 🎯 如何选择示例

### 按项目类型选择

| 您的项目 | 参考示例 | 主要调整 |
|---------|---------|---------|
| 文档/内容 | content-writing | 专业术语、格式规范 |
| IT/软件 | software-dev | 技术栈、质量标准 |
| 市场/品牌 | marketing-campaign | 创意流程、合规要求 |
| 教育/培训 | training-course | 学习目标、教学设计 |

### 按团队规模选择

| 团队规模 | 建议Agent数 | 参考配置 |
|---------|-----------|---------|
| 3人 | 3个 | 主管+执行+审核 |
| 4-5人 | 4个 | 主管+2执行+审核 |
| 6人+ | 5-6个 | 主管+多执行+多审核 |

## 🚀 快速启动

### 方式1：直接复制示例

```bash
# 选择最接近的示例
cp -r examples/content-writing ~/my-doc-project/

# 修改配置
cd ~/my-doc-project
# 编辑各SOUL.md

# 启动
@Doc-Manager 启动项目
```

### 方式2：混合多个示例

```bash
# 从多个示例中借鉴
cp examples/software-dev/Tech-Lead/SOUL.md ~/my-project/manager/
cp examples/content-writing/Doc-Reviewer/SOUL.md ~/my-project/reviewer/

# 自定义整合
# 编辑融合后的SOUL.md
```

## 💡 示例使用技巧

### 技巧1：先跑通示例
1. 选择一个示例完整配置
2. 测试确保能正常运行
3. 理解工作机制
4. 再进行自定义

### 技巧2：渐进式修改
```
第1轮: 只改名称和基本描述
第2轮: 调整工作流程
第3轮: 添加专业知识
第4轮: 优化输出格式
```

### 技巧3：积累自己的模板
```
my-templates/
├── doc-project/        # 文档项目模板
├── dev-project/        # 开发项目模板
├── marketing-project/  # 营销项目模板
└── course-project/     # 课程项目模板
```

## 📝 示例贡献

如果您创建了新的应用场景，欢迎贡献！

**提交格式**:
```
examples/your-scenario/
├── README.md      # 场景说明
├── manager.md     # 主管SOUL.md
├── executor.md    # 执行组SOUL.md
└── reviewer.md    # 审核员SOUL.md
```

**README.md 包含**:
- 场景描述
- 团队配置表
- 工作流程图
- 关键定制点
- 实际效果

---

**找到适合您的示例，开始定制吧！** 🎨
