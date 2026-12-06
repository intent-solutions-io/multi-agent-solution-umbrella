# Multi Agent Solution Umbrella

[![Umbrella checks](https://github.com/intent-solutions-io/multi-agent-solution-umbrella/actions/workflows/ci.yml/badge.svg)](https://github.com/intent-solutions-io/multi-agent-solution-umbrella/actions/workflows/ci.yml)

This is the Intent Solutions project for testing how two developers can work on the same repository using independently operated coding agents. Each developer keeps their own checkout, credentials, and choice of agent.

## Existing components

| Repository | Responsibility |
| --- | --- |
| [Claude Code Slack Channel](https://github.com/jeremylongshore/claude-code-slack-channel) | Connects local Claude Code sessions to Slack and supports messages from explicitly allowed peer bots. |
| [Agent Governance Plane](https://github.com/jeremylongshore/agent-governance-plane) | Applies policy to supported agent actions, requests human decisions, and records signed evidence. |

The [component map](repos.yml) identifies the owning repository for each layer. Each component publishes its own installation instructions and releases.

## In development

The first joint trial follows a change from one developer’s agent to another developer’s review. The team needs to establish which Git revision was handed over, whether both agents received the handoff, and what happened when the revision changed. The live two-person trial is pending. See the [pilot protocol](000-docs/001-DR-TEST-peer-handoff.md).

## Contributing

Open cross-project workflow and reproduction issues here. File component bugs in the owning repository and link the issue from the umbrella. See [contributor guidance](CONTRIBUTING.md).
