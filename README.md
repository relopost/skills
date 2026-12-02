# ReloPost Agent Skills

Use ReloPost to check posts against platform requirements, save drafts in an authorized workspace, and request approval for a specific post.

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
sh examples/preflight.sh
```

The example checks a sample Xiaohongshu draft. Look for `valid: true` and a `requestHash` in the JSON result. For a self-hosted ReloPost instance, set `RELOPOST_MCP_URL` before running the commands.

See the [ReloPost publishing skill](skills/relopost-publish/SKILL.md) for workspace authorization, draft submission, and publication approval.

This repository is available under the [MIT License](LICENSE).
