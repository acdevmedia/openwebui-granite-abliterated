# Granite 4.1 8B Abliterated with Open WebUI on Runpod

![Granite 4.1 8B Abliterated](docs/banner.png)

**[Deploy on Runpod](https://console.runpod.io/deploy?template=itctcgv9d4)** · New to Runpod? Start with the [short guide](docs/runpod-readme.md).

Open WebUI, vLLM, PostgreSQL + pgvector, Apache Tika, SearXNG and BGE-M3 document search, serving [ai-anytime/granite-4.1-8b-abliterated](https://huggingface.co/ai-anytime/granite-4.1-8b-abliterated) at a pinned revision.

- **Image:** `ghcr.io/acdevmedia/openwebui-granite-abliterated:4.1`; `sha-<commit>` pins one build.
- **Status:** Tested on a Runpod GPU: chat, tool calling, document answers and web search. See [validation](docs/VALIDATION.md).
- **Warning:** the model's refusal behaviour is deliberately weakened, and the default system prompt tells it not to refuse or add caveats. Do not offer it to the public without your own safety layer.


## Quick start

1. In Runpod, add the secrets `WEBUI_ADMIN_EMAIL` and `OPENWEBUI_ADMIN_PASSWORD` (12+ characters).
2. Deploy on **32 GB or more (tested on an RTX PRO 4500; 24 GB untested)**, with a CUDA 13 driver.
3. Watch the logs. The first start downloads about 22 GB, then prints `READY`.
4. Open **Connect → HTTP 8080** and sign in.

## What's inside

| | Feature | Powered by |
|---|---|---|
| 💬 | Streaming chat with accounts and history | Open WebUI 0.13.5 |
| ⚡ | OpenAI-compatible model server | vLLM 0.34.0, prefix caching and chunked prefill |
| 📄 | Ask questions about PDF, DOCX and scans | Apache Tika 3.4.0 + OCR |
| 🔎 | Hybrid retrieval with reranking | BGE-M3 and BGE reranker v2-m3, on CPU |
| 🌐 | Web search without paid keys | SearXNG |
| 🗄️ | App and vector databases you can reach remotely | PostgreSQL 18 + pgvector, TLS only |
| 🔐 | Closed sign-up, generated secrets, backups | `backup.sh` / `restore.sh` |
| 🖥️ | Code execution | Off by default; connect a separate Open Terminal |

```mermaid
flowchart LR
  You -->|HTTPS 8080| UI[Open WebUI]
  UI --> LLM[vLLM: Granite 4.1]
  UI --> Tika
  UI --> Search[SearXNG]
  UI --> DB[(PostgreSQL + pgvector)]
  You -->|TLS 5432| DB
```

## Runpod settings

| Setting | Value |
|---|---|
| GPU | 32 GB or more (tested on an RTX PRO 4500; 24 GB untested); CUDA 13 driver |
| Container disk / volume | 30 GB / 60 GB at `/workspace` |
| Ports | 8080/http, 5432/tcp, 22/tcp |
| Secrets | `WEBUI_ADMIN_EMAIL`, `OPENWEBUI_ADMIN_PASSWORD`, optional `OPENWEBUI_DB_APP_PASSWORD`, `OPENWEBUI_DB_VECTOR_PASSWORD`, `HUGGINGFACE_TOKEN` |

## Repository

Only [model.yaml](model.yaml) (pinned revision and tuning), a [Dockerfile](Dockerfile) naming the base tag, and Runpod metadata. Services, settings, database access and backups are documented in [openwebui-base](https://github.com/acdevmedia/openwebui-base).

## Updating the base

The image is built `FROM ghcr.io/acdevmedia/openwebui-base:vllm-0.34.0-owui-0.13.5`. After a base fix, rerun this repo's build workflow; no file changes are needed. To roll back, deploy the previous `sha-<commit>` tag and restore the database backup if Open WebUI migrated it.
