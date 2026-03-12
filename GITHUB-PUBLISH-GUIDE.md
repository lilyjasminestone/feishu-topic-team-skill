# GitHub 发布操作指南

## 📋 准备工作

### 1. 注册/登录 GitHub
- 打开 https://github.com
- 登录您的账号（如果没有，先注册）

### 2. 准备材料
确保您有：
- ✅ GitHub 账号
- ✅ Skill 代码（已在 `/workspace/projects/workspace-textbook/skills/feishu-topic-team/`）
- ✅ 发布文案（见 GITHUB-RELEASE.md）

---

## 🚀 步骤一：创建仓库

### 方式A：网页创建（推荐新手）

1. 登录 GitHub
2. 点击右上角 **+** → **New repository**
3. 填写信息：
   ```
   Repository name: feishu-topic-team-skill
   Description: 飞书单群组多智能体话题协作模式 - OpenClaw Skill
   Public/Private: Public（推荐公开）
   ✓ Add a README file
   ✓ Add .gitignore: None
   ✓ Choose a license: MIT License
   ```
4. 点击 **Create repository**

### 方式B：命令行创建

```bash
# 安装 gh CLI（如果还没有）
# https://cli.github.com/

# 登录
ght auth login

# 创建仓库
ght repo create feishu-topic-team-skill \
  --description "飞书单群组多智能体话题协作模式" \
  --public \
  --add-readme \
  --license MIT
```

---

## 📤 步骤二：上传代码

### 方式A：网页上传（最简单）

1. 进入刚创建的仓库
2. 点击 **Add file** → **Upload files**
3. 将以下文件拖入：
   - `feishu-topic-team/` 目录下的所有文件
   - `FOUR-MODES-OVERVIEW.md`
4. 填写提交信息：
   ```
   Commit message: Initial commit: Feishu Topic Team Skill v1.0
   ```
5. 点击 **Commit changes**

### 方式B：命令行上传（推荐）

在服务器上执行：

```bash
# 1. 进入 Skill 目录
cd /workspace/projects/workspace-textbook/skills/feishu-topic-team

# 2. 初始化 Git
git init

# 3. 添加所有文件
git add .

# 4. 提交
git commit -m "Initial commit: Feishu Topic Team Skill v1.0

- 单群组多机器人话题协作模式
- 4个标准角色：主管、执行组A、执行组B、审核员
- 支持话题隔离和共享文件协调
- 包含4个示例项目"

# 5. 关联远程仓库
git remote add origin https://github.com/YOUR_USERNAME/feishu-topic-team-skill.git

# 6. 推送代码
git push -u origin main
```

---

## 🏷️ 步骤三：创建 Release

### 网页操作

1. 进入仓库主页
2. 点击右侧 **Releases** → **Create a new release**
3. 填写信息：

   **Choose a tag**: 输入 `v1.0`，点击 **Create new tag: v1.0**

   **Release title**: 
   ```
   Feishu Topic Team Skill v1.0 - 飞书单群组多智能体话题协作模式
   ```

   **Describe this release**: 
   （复制 GITHUB-RELEASE.md 中的内容）

4. 上传压缩包：
   - 点击 **Attach binaries** 
   - 选择 `feishu-topic-team-skill-v1.0.tar.gz`

5. 勾选 **This is a pre-release**（如果是测试版）或留空（正式版）

6. 点击 **Publish release**

---

## 📣 步骤四：分享推广

### 获取下载链接

发布后，您会得到：

```
# 代码仓库
https://github.com/YOUR_USERNAME/feishu-topic-team-skill

# Release 页面
https://github.com/YOUR_USERNAME/feishu-topic-team-skill/releases/tag/v1.0

# 直接下载链接
https://github.com/YOUR_USERNAME/feishu-topic-team-skill/releases/download/v1.0/feishu-topic-team-skill-v1.0.tar.gz
```

### 分享渠道

1. **技术社区**
   - V2EX: https://v2ex.com
   - 知乎: 写一篇介绍文章
   - 开源中国: https://oschina.net

2. **飞书/OpenClaw 社区**
   - OpenClaw Discord/论坛
   - 飞书开发者社区

3. **社交媒体**
   - 微信朋友圈
   - Twitter/X
   - 技术博客

---

## 📝 推广文案模板

### 中文推广文案

```
🎉 发布：飞书多智能体话题协作 Skill v1.0

让多个 AI 机器人在单一飞书群组中通过话题隔离实现高效协作！

✨ 特点：
• 单群组管理，简单易用
• 话题隔离，互不干扰
• @提及触发，符合直觉
• 完整文档，易于定制

📦 包含：
• 4个Agent角色模板
• 4个场景示例
• 一键安装脚本
• 详细使用文档

🔗 GitHub: https://github.com/YOUR_USERNAME/feishu-topic-team-skill

欢迎试用和反馈！
```

### 英文推广文案

```
🎉 Release: Feishu Topic Team Skill v1.0

Enable multiple AI agents to collaborate in a single Feishu group via topic isolation!

✨ Features:
• Single group management
• Topic-based isolation
• @mention routing
• Complete documentation

🔗 GitHub: https://github.com/YOUR_USERNAME/feishu-topic-team-skill

Try it out and share your feedback!
```

---

## ✅ 发布检查清单

- [ ] 创建 GitHub 仓库
- [ ] 上传代码
- [ ] 创建 Release (v1.0)
- [ ] 上传 tar.gz 文件
- [ ] 填写发布文案
- [ ] 获取下载链接
- [ ] 分享到社区

---

## 🆘 常见问题

### Q: 我没有 GitHub 账号怎么办？
A: 访问 https://github.com/signup 注册，免费。

### Q: 代码上传失败怎么办？
A: 检查网络连接，或使用网页上传方式。

### Q: 可以私有仓库吗？
A: 可以，但公开仓库更容易被发现和使用。

### Q: 如何更新版本？
A: 修改代码 → 提交 → 创建新 Release (v1.1)。

---

**准备好了吗？开始发布吧！** 🚀
