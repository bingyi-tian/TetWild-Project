#!/bin/bash

# 设置环境变量 (记得把下面的 key 换成你新生成的！)
export ANTHROPIC_BASE_URL="https://api.moonshot.cn/anthropic"
export ANTHROPIC_AUTH_TOKEN="sk-H7kcJLarBRpWSJPFxM9UWJ7rosQyKL2sdUwTNOzgAY86X7BZ"

# 统一模型变量
export ANTHROPIC_MODEL="kimi-k2-thinking-turbo"
export ANTHROPIC_DEFAULT_OPUS_MODEL="kimi-k2-thinking-turbo"
export ANTHROPIC_DEFAULT_SONNET_MODEL="kimi-k2-thinking-turbo"
export CLAUDE_CODE_SUBAGENT_MODEL="kimi-k2-thinking-turbo"

# 启动 claude (全局命令不需要 ./)
claude
