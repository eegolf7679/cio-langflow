# Pin a recent stable Langflow release
FROM langflowai/langflow:latest

ENV PYTHONUNBUFFERED=1 \
    LANGFLOW_HOST=0.0.0.0 \
    LANGFLOW_LOG_LEVEL=info \
    LANGFLOW_AUTO_LOGIN=false \
    LANGFLOW_NEW_USER_IS_ACTIVE=false

# Railway provides $PORT at runtime
EXPOSE 7860

CMD ["sh","-c","langflow run --host 0.0.0.0 --port ${PORT:-7860} --backend-only false"]
