# Proposed peer handoff trial

Use a disposable repository with a backend response and a client that consumes it. Two developers operate separate machines and credentials. One directs Claude Code and the other directs Codex.

1. Identify the receiving Slack bot on each side. Verify each can receive a mention and reply to the other. Record the adapter versions and any missing receiver.
2. Publish a backend change on a task branch. Send its commit ID and response contract to the client developer in the shared thread.
3. Have the client developer fetch that revision, run the contract check, and publish a dependent change. Record both commit IDs.
4. Disconnect one runner, reconnect, and verify its uncommitted work survives. Record which revision each side resumes.
5. Request human review. After approval, publish another commit. Verify the protected repository requires fresh approval before integration.
6. Record the integration result, elapsed handoff time, and human interventions. Repeat with ordinary Git review as the comparison.

A publishable receipt includes reproduction commands, component versions, observed outcomes, and limits. Record which steps used live humans, agents, and machines. Redact credentials, private conversations, and infrastructure identifiers.
