# ReloPost Agent Skill

[English](README.md)

用 ReloPost 按各平台要求校稿，把草稿交给团队审批，并跟进每条内容的发布结果。

## 安装 Skill

```sh
npx skills add relopost/skills --skill relopost-publish
```

在 Agent 客户端配置工作区的 MCP 地址，使用 Streamable HTTP。先用 `list_platforms` 查平台，按需用 `get_platform_schema` 核对字段，再用 `preflight_validate` 检查草稿。这些操作无需提供令牌。

正式 MCP 地址 `https://mcp.relopost.com/mcp` 和 npm 包将在正式上线时开放。现阶段可把客户端连接到已经运行的 ReloPost 实例。

## 预检一份小红书图文

安装 CLI 后，在本仓库的本地副本中运行示例。连接自托管实例时，先把 `RELOPOST_MCP_URL` 设置成该实例的 MCP 地址。

```sh
npm install --global @relopost/mcp
sh examples/preflight.sh
```

成功时，结果包含 `valid: true` 和 `requestHash`。示例只检查标题、正文和话题等稿件字段，不上传图片或发帖。

团队协作时，先请工作区所有者授权，再用 `matrix_publish` 保存草稿。需要发稿时，把该任务的审核链接交给工作区所有者确认。详细权限和回执流程见 [Skill 操作说明](skills/relopost-publish/SKILL.md)。

本仓库采用 [MIT 许可](LICENSE)。
