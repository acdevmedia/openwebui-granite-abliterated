# Open WebUI · Granite 4.1 8B Abliterated

Private chat with document search (RAG), web search and PostgreSQL + pgvector in one GPU pod.

**This model has its refusal behaviour deliberately weakened.** It was released for research. Do not give access to people you do not trust.

## Before deploying
1. Create the Runpod secret `OPENWEBUI_ADMIN_PASSWORD` (12+ characters).
2. Set `WEBUI_ADMIN_EMAIL` to your email.
3. Optional secrets: `OPENWEBUI_DB_APP_PASSWORD`, `OPENWEBUI_DB_VECTOR_PASSWORD`, `HUGGINGFACE_TOKEN`.

## GPU and disk
48 GB recommended, 24 GB minimum (tight). CUDA 13 host driver. 60 GB volume at `/workspace`, 30 GB container disk.

## Use
- Port 8080: Open WebUI. Sign-up is closed.
- TCP 5432: PostgreSQL, TLS only; private networks unless you allow your own IP.
- TCP 22: SSH, only if you set `PUBLIC_KEY`.

The first start downloads about 22 GB; wait for `READY` in the container log.

The terminal is off unless you connect a separate Open Terminal.

Not yet tested on a GPU. Details: https://github.com/acdevmedia/openwebui-granite-abliterated
