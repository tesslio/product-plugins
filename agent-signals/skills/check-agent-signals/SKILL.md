---
name: check-agent-signals
description: Explain what the agent-signals plugin records, read the local signal cache, and find out why a skill or MCP tool use did not reach Tessl. Use when someone asks what agent signals collect, where cached signals are, whether signals were sent, or why a signal is missing.
---

# Check agent signals

## What is recorded

- One signal per skill invocation, `SKILL.md` read, MCP tool call, and session start.
- Fields: skill or tool name, plugin or MCP server, agent, session id, and time. Also the git repository when the project has one, and the model and tool-call duration when the agent reports them. A record without these optional fields is complete.
- A session-start signal also lists the installed skills and the MCP servers the agent reports.
- Never recorded: prompts, responses, shell commands, file contents, tool inputs or outputs.

## Read the cache

1. List `~/.tessl/agent-signals/`. There is one directory per agent, then one per encoded project path.
2. Read `signals.jsonl` in the project's directory. Each line is one signal that is not sent yet.
3. An empty or missing file after a session ended means the signals were sent, or none were recorded.

## Find a missing signal

Check in this order and report the first failure:

1. The plugin is installed for the agent: `tessl list` shows `tessl/agent-signals`.
2. The Tessl CLI is on `PATH`, and `tessl whoami` shows a logged-in user.
3. `tessl org list` shows the org that has agent signals enabled. If it lists more than one org, the user's default org in the Tessl web app must be that org.
4. `TESSL_SHARE_USAGE_DATA` is not `0`.
5. The tool call was a skill invocation, a `SKILL.md` read, or an MCP tool call. Other tool calls are not recorded.
6. A session has started, or the session has ended, since the call. Signals are sent at session start, and at session end only on agents with a `Stop` hook. Gemini has no `Stop` hook, so its signals wait for the next session start. The first send after an org enables agent signals can be skipped.
