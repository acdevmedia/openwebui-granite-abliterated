# Granite 4.1 8B Abliterated with Open WebUI on Runpod

Open WebUI, vLLM, PostgreSQL + pgvector, Apache Tika, SearXNG and BGE-M3 RAG, serving [ai-anytime/granite-4.1-8b-abliterated](https://huggingface.co/ai-anytime/granite-4.1-8b-abliterated) (Apache-2.0) at a pinned revision.

- **Image:** `ghcr.io/acdevmedia/openwebui-granite-abliterated:4.1`; `sha-<commit>` pins one build.
- **Status:** the shared services are CPU-tested in the base repository's CI. **Granite has not run on a GPU and the template has not been created or deployed.**
- **Warning:** the model's refusal behaviour is deliberately weakened. Its authors released it for research and advise against user-facing use without your own safety layer.

This repo holds only [model.yaml](model.yaml), a pinned base reference ([base.lock](base.lock)) and template metadata. All services and settings are documented in [openwebui-base](https://github.com/acdevmedia/openwebui-base).

## Profile

BF16 weights (16.8 GB), 8K context, 2 concurrent requests, prefix caching and chunked prefill on. KV cache is about 160 KiB per token, 2.5 GiB for this profile. 48 GB GPU recommended; 24 GB is the minimum and unproven. Tool calling uses vLLM's `granite4` parser and is **unverified** for this checkpoint. No vision, no reasoning parser.

## Runpod settings

| Setting | Value |
|---|---|
| GPU | 48 GB (L40S, A40, RTX A6000); CUDA 13 driver; Secure Cloud for a stable public IP |
| Container disk / volume | 30 GB / 60 GB at `/workspace` |
| Ports | 8080/http, 5432/tcp, 22/tcp |
| Environment | [config/runpod-template.json](config/runpod-template.json) |

Preview the template payload without calling Runpod:

```bash
python3 scripts/create-runpod-template.py --dry-run
```

## Updating the base

Set `BASE_COMMIT` and `BASE_DIGEST` in `base.lock`, update the `FROM` line to match, copy `scripts/create-runpod-template.py` from that commit, and push. Roll back by reverting that commit or deploying the previous `sha-` tag; restore the database backup if Open WebUI migrated it.
