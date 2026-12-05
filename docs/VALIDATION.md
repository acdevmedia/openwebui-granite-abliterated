# Validation

Runpod Secure Cloud, RTX PRO 4500 Blackwell Server Edition (32 GB), driver 595.112.07, 5 December 2026. vLLM 0.34.0, Open WebUI 0.13.5, base commit `b47961c`.

## Passed on the GPU

| Check | Result |
|---|---|
| Start to `READY`, new pod | About 5 minutes, including a 16 GB model download |
| `/v1/models`, streamed chat | 139 chunks, 43.6 chunks/s, first token 0.03 s (single request, warm prefix cache; not a benchmark) |
| Native tool call (`granite4` parser) | Structured `run_python` call, then a correct answer from the supplied result. The code was not executed |
| GPU memory | 28.5 of 32.6 GB, used by vLLM only |
| Administrator sign-in, chat through Open WebUI | Passed |
| DOCX upload, retrieval and answer with citation | Passed |
| Web search (SearXNG) | 28 results |
| Database storage | Volume cannot hold permissions; databases ran on local disk |
| Stop and resume the pod | Local disk was wiped; databases and keys came back from the shutdown backup; all checks passed again |
| Remote PostgreSQL | TCP mapping works, TLS 1.3 with `verify-full`; Runpod preserves the client IP; unlisted addresses are refused |

## Passed in CI without a GPU

Database access rules, pgvector, backup and restore, closed sign-up, Tika PDF and DOCX parsing, BGE-M3 retrieval with reranking, restart persistence, and the second-pod lock. See openwebui-base.

## Not tested

- An authenticated query from outside the pod (set `PG_PUBLIC_ACCESS=true` and `PG_PUBLIC_CIDRS` to your IP first).
- Web search citations in a chat answer.
- A code execution terminal (off by default): the "run Python and download a file" requirement is **incomplete**.
- 24 GB GPUs, longer context, FP8 KV cache, CPU KV offload, concurrent load.
- Runpod Hub deployment, and the Serverless proxy.
