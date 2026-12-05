# Granite 4.1 8B Abliterated with Open WebUI on Runpod

![Granite 4.1 8B Abliterated](docs/banner.png)

New to Runpod? Start with the [short guide](docs/runpod-readme.md).

Open WebUI, vLLM, PostgreSQL + pgvector, Apache Tika, SearXNG and BGE-M3 document search, serving [ai-anytime/granite-4.1-8b-abliterated](https://huggingface.co/ai-anytime/granite-4.1-8b-abliterated) at a pinned revision.

- **Image:** `ghcr.io/acdevmedia/openwebui-granite-abliterated:4.1`; `sha-<commit>` pins one build.
- **Status:** The shared services pass automated CPU tests. **This model has not yet been run on a GPU.**
- **Warning:** the model's refusal behaviour is deliberately weakened. Do not offer it to the public without your own safety layer.

This repo holds only [model.yaml](model.yaml), a [Dockerfile](Dockerfile) naming the base tag, and Runpod metadata. Services, settings, database access and backups are documented in [openwebui-base](https://github.com/acdevmedia/openwebui-base).

## Runpod settings

| Setting | Value |
|---|---|
| GPU | 32 GB or more (24 GB is the tight minimum); CUDA 13 driver |
| Container disk / volume | 30 GB / 60 GB at `/workspace` |
| Ports | 8080/http, 5432/tcp, 22/tcp |
| Secrets | `WEBUI_ADMIN_EMAIL`, `OPENWEBUI_ADMIN_PASSWORD`, optional `OPENWEBUI_DB_APP_PASSWORD`, `OPENWEBUI_DB_VECTOR_PASSWORD`, `HUGGINGFACE_TOKEN` |

## Updating the base

The image is built `FROM ghcr.io/acdevmedia/openwebui-base:vllm-0.34.0-owui-0.13.5`. After a base fix, rerun this repo's build workflow; no file changes are needed. To roll back, deploy the previous `sha-<commit>` tag and restore the database backup if Open WebUI migrated it.
