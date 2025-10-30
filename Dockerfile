# Dockerfile for AnythingLLM (wrapper build)
FROM mintplexlabs/anythingllm:latest

# Set user IDs (samakan dengan host kamu bila perlu agar tidak ada masalah permission)
ENV UID=1000 \
    GID=1000

# Expose port UI AnythingLLM
EXPOSE 3001

# Pastikan storage di-mount agar data tidak hilang (lihat compose di bawah)
VOLUME ["/app/server/storage"]

# (Opsional) Healthcheck sederhana
HEALTHCHECK --interval=30s --timeout=5s --retries=5 \
  CMD wget -qO- http://localhost:3001 || exit 1
