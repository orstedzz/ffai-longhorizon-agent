# FFAI Competition — Long-Horizon Tasks

**Team/Nickname:** orsted  
**Agent:** ccxiex (Claude Code + Codex)  
**Direction:** Long-Horizon Tasks  

## Overview

This repository contains the submission for the FFAI Competition — **Long-Horizon Tasks** track.

Long-horizon tasks are complex, multi-step challenges requiring:
- Planning and reasoning across extended action sequences
- Managing sub-goals and dependencies between steps
- Handling partial observations and dynamic environments
- Robust error recovery and re-planning

## Agent Stack: ccxiex

This project combines:
- **Claude Code** — Anthropic's agentic coding tool with strong reasoning, planning, and tool-use capabilities
- **Codex** — OpenAI's coding agent for complementary strengths

## Task Structure

```
tasks/
├── pending/     # Tasks queued for execution
├── active/      # Currently being processed
└── completed/   # Successfully finished tasks with logs

config/          # Agent configuration, prompts, environments
src/             # Core agent logic, tools, task definitions
logs/            # Execution logs and traces
docs/            # Documentation and analysis
```

## Getting Started

1. Install dependencies
2. Configure credentials in `config/`
3. Run agent on pending tasks
4. Review logs in `logs/`

## Submission

- **GitHub:** https://github.com/orstedzz/ffai-longhorizon-agent
- **Category:** Long-Horizon Tasks
