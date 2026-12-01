# Output from my machine

## tessl whoami

```
You are logged in to Tessl
Username  dana
```

## tessl org list

```
Name       ID                                    Credits used
northwind  6b0f2c1e-4d7a-4a51-9e0b-2f9b8c1d7e44  Unlimited
```

## tessl list

```
tessl/agent-signals 0.1.0
northwind/sql-style 2.3.1
```

## env | grep TESSL

```
TESSL_SHARE_USAGE_DATA=0
TESSL_REGISTRY_CACHE=/home/dana/.cache/tessl
```

## ls ~/.tessl/agent-signals/claude-code/

```
-home-dana-src-billing
```

## wc -l ~/.tessl/agent-signals/claude-code/-home-dana-src-billing/signals.jsonl

```
412 /home/dana/.tessl/agent-signals/claude-code/-home-dana-src-billing/signals.jsonl
```

## head -n 2 of that file

```
{"signalType":"skill.invocation","provider":"claude-code","sessionId":"5b1e","name":"sql-style","namespace":"northwind","signalTimestamp":"2026-11-24T09:12:03Z"}
{"signalType":"mcp.tool_activation","provider":"claude-code","sessionId":"5b1e","name":"query","namespace":"warehouse","signalTimestamp":"2026-11-24T09:14:40Z"}
```

The oldest line in the file is from 21 November. I have started and ended many
Claude Code sessions since then.
