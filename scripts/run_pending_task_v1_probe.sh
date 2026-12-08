#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
previous=${PREVIOUS_GRPO_ROOT:-/workspace/experiment-run}
export HF_HUB_OFFLINE=1 STORE_BACKEND=memory
exec "${PYTHON_BIN:-$previous/grpo-venv/bin/python}" scripts/run_pending_task_v1.py probe \
  --base "${BASE_MODEL:-/workspace/models/Qwen3.5-2B-Base}" \
  --adapter "${SFT_ADAPTER:-/workspace/experiment-run/pipeline/full/adapter}" \
  --snapshot "${SNAPSHOT:-/workspace/AgenticArXiv-RL/data/mock_arxiv_snapshot.json}" "$@"
