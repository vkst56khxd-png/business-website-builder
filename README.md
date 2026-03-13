# Business Website Builder

快速创建企业官网/落地页并部署到 GitHub Pages 的 OpenClaw Skill。

## 功能

- 🚀 快速生成响应式企业官网
- 🎨 多种颜色主题可选
- 📱 移动端优先设计
- 🔗 一键部署到 GitHub Pages
- 🌐 自动生成公开访问链接

## 适用场景

- 本地服务类商家（维修、美容、家政等）
- 医疗健康 / 医疗旅游
- 教育培训
- 企业展示

## 安装

```bash
openclaw skills add https://github.com/vkst56khxd-png/business-website-builder.skill
```

## 使用

安装后，直接描述你的业务需求：

> "帮我做一个空调维修公司的网站，公司叫'速冷家电维修'，在上海"

## 项目结构

```
business-website-builder/
├── SKILL.md              # Skill 说明文档
├── scripts/
│   └── deploy-to-github.sh  # GitHub Pages 部署脚本
└── assets/
    └── template/         # 网站模板
        ├── index.html
        └── README.md
```

## 部署示例

生成的网站会自动部署到：
`https://<用户名>.github.io/<仓库名>/`

## License

MIT
