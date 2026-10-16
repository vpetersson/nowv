# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Podcast RSS feed generator for **Nerding Out With Viktor**. Episodes are defined in a single YAML file, and GitHub Actions builds and publishes the RSS feeds (video + audio-only) to Cloudflare R2.

## Commands

### Lint
```bash
yamllint -f github -d "{rules: {line-length: false}}" podcast_config.yaml
```

There are no local build or test commands. Feed generation runs in CI via the `vpetersson/podcast-rss-generator` GitHub Action.

## Architecture

`podcast_config.yaml` → GitHub Actions → RSS XML → Cloudflare R2

- **`podcast_config.yaml`** — single source of truth for all podcast metadata and episodes
- **`.github/workflows/publish.yml`** — CI pipeline: lints YAML, generates video feed, converts to MP3 + generates audio feed, deploys both to R2
- **`.prompts/description.prompt`** — AI prompt template for writing episode descriptions

## Episode Conventions

- Numbering resets per season (`season: 3, episode: 1`)
- Asset URL pattern: `https://podcast.nerdingoutwithviktor.com/S{season:02d}E{episode:02d}.mp4`
- Episode link: `https://vpetersson.com/podcast/s{season:02d}e{episode:02d}/` (lowercase, trailing slash: the canonical page; the `S..E...html` and `/S..E../` forms are only redirect aliases)
- Transcript URL: `https://vpetersson.com/transcript/s{season:02d}e{episode:02d}.json` (lowercase)
- Description style: 3rd person, present tense, ~150-200 words, 3-4 paragraphs (see `.prompts/description.prompt`)
