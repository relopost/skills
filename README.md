# ReloPost Agent Skills

[简体中文](README.zh-CN.md)

Check social posts against platform requirements, send drafts for team approval, and track publication results with ReloPost.

## Install the skill

```sh
npx skills add relopost/skills --skill relopost-publish
```

Connect your MCP client to `https://mcp.relopost.com/mcp` using Streamable HTTP. Start with `list_platforms` to find a platform, `get_platform_schema` to check its fields, and `preflight_validate` to check a draft. These operations require no token.

The hosted MCP endpoint and npm package are pending public launch. To use the skill today, connect your MCP client to a running ReloPost instance.

## Try an anonymous preflight

Install the CLI with npm. Then run the sample from a local copy of this repository.

```sh
npm install --global @relopost/mcp
relopost doctor --json
relopost platforms --region global --media-type video
relopost preflight examples/tiktok-draft.json
```

The example checks the fields for a TikTok video draft. Look for `valid: true` and a `requestHash` in the JSON result. It runs without uploading a video or publishing a post. For a self-hosted ReloPost instance, set `RELOPOST_MCP_URL` before running the commands. The [Chinese guide](README.zh-CN.md) includes a Xiaohongshu image-and-text example.

See the [ReloPost publishing skill](skills/relopost-publish/SKILL.md) for workspace authorization, draft submission, and publication approval.

This repository is available under the [MIT License](LICENSE).
