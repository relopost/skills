---
name: relopost-publish
description: Preflight and adapt posts in ReloPost, obtain scoped workspace access, save drafts, and request confirmation for an individual publication. Use for ReloPost publishing or account connection, not for direct posting on the destination platform.
---

# ReloPost

Connect to the hosted MCP endpoint configured by the workspace. The default endpoint is `https://mcp.relopost.com/mcp`.

1. Use `list_platforms` or `get_platform_schema` to identify the platform requirements. Submit the draft to `preflight_validate` and use `adapt_preview` when adapting copy to several platforms. These tools require no credential.
2. Present the preview and its validation results to the owner. To save a draft, call `claim_session_create` with `agentName`, `requestedScopes: ["posts:draft"]`, and an optional `draftPreview`. Share the `claimUrl` with the owner. Keep the `pollToken` private.
3. After the owner approves, call `claim_session_poll` with `claimCode` and `pollToken` at the provided interval. Save the returned `accessToken` securely on first receipt and use the approved `profileKey`. Open a new claim if the link expires or the credential is lost.
4. Call `matrix_publish` with the scoped token in the `Authorization: Bearer` header. Set `action` to `draft` by default. Request `posts:publish` only to propose a specific publication or schedule. To link an account, request `accounts:connect` and use `connect_session_create`.
5. When `matrix_publish` returns `pending_approval`, give `reviewUrl` to the workspace owner for the separate confirmation. The grant alone does not approve a post. Use `list_publication_statuses` with `posts:status` and the original `jobId`. Share `taskUrl` when a workspace operator needs to follow up. A pre-submission retry or cancellation is a human action on that task. For `verify_platform`, check the destination platform before doing anything else. For `await_platform_review`, wait for the platform. Do not submit again in either case. Report a post as public only when the task is `published` and has a platform receipt.

If a write returns `402` with `QUOTA_EXCEEDED`, show the owner the `checkoutUrl` and wait for their decision. Reuse an accepted `requestHash` when retrying the same request.
