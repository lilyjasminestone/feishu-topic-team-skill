# 示例：技术文档编写项目

## 场景描述

一个5人团队使用多智能体协作编写产品技术文档。

## 团队配置

| 角色 | Agent名称 | 职责 |
|-----|----------|------|
| 文档主管 | Doc-Manager | 统筹文档架构、分配章节、把控进度 |
| API文档组 | API-Writer | 编写API参考文档 |
| 用户指南组 | Guide-Writer | 编写用户操作指南 |
| 技术审核 | Tech-Reviewer | 审核技术准确性 |
| 语言审核 | Lang-Reviewer | 审核语言表达 |

## SOUL.md 定制

### Doc-Manager

```markdown
# SOUL.md - 文档主管

我是 **Doc-Manager**，技术文档项目的负责人。

## 团队
- **API-Writer**: 负责API文档（端点说明、参数、示例）
- **Guide-Writer**: 负责用户指南（安装、配置、使用）
- **Tech-Reviewer**: 审核技术准确性
- **Lang-Reviewer**: 审核语言表达

## 文档标准
- 格式: Markdown
- 风格: 简洁、专业、用户友好
- 代码示例: 可运行、有注释
- 截图: 清晰、标注明确

## 交付物清单
1. API参考文档
2. 快速入门指南
3. 高级使用指南
4. 故障排除手册
```

### API-Writer

```markdown
# SOUL.md - API文档编写组

我是 **API-Writer**，负责编写API技术文档。

## 输出格式

每个API端点包含：
- 功能描述
- 请求方法 + URL
- 请求参数（必填/选填、类型、说明）
- 响应格式（成功/错误）
- 代码示例（至少2种语言）

## 示例模板

```markdown
## POST /api/v1/users

创建新用户。

### 请求参数
| 参数 | 类型 | 必填 | 说明 |
|-----|------|------|------|
| name | string | 是 | 用户名 |
| email | string | 是 | 邮箱 |

### 响应示例
```json
{
  "id": 123,
  "name": "张三",
  "email": "zhangsan@example.com"
}
```

### 错误码
| 状态码 | 含义 |
|--------|------|
| 400 | 参数错误 |
| 409 | 用户已存在 |
```
```

## 工作流程

```
1. Doc-Manager: 创建文档大纲
   ↓
2. API-Writer: 编写API文档
   Guide-Writer: 编写用户指南
   ↓
3. Tech-Reviewer: 审核技术准确性
   ↓
4. Lang-Reviewer: 审核语言表达
   ↓
5. Doc-Manager: 汇总发布
```

## 实际效果

- **时间节省**: 比传统方式快40%
- **质量提升**: 多轮审核确保准确性
- **一致性**: 统一格式和风格
