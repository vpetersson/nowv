---
name: yaml-lint-podcast-config
version: "1.0.0"
description: >
  Passes only when podcast_config.yaml lints cleanly
  with yamllint run in GitHub format and the line-length
  rule disabled.
---

# YAML lint only check

The CI executes the two commands you listed:

```bash
# Install yamllint
apt-get -qq update && apt-get -qq install -y yamllint

# Lint the target file with GitHub output,
# disabling the line-length rule
yamllint -f github -d "{rules: {line-length: false}}" podcast_config.yaml

