
ARG CI_REGISTRY
ARG CI_PROJECT_NAMESPACE

FROM $CI_REGISTRY/$CI_PROJECT_NAMESPACE/lazy_images/uv

COPY ./pyproject.toml ./uv.lock ./.python-version ./*.py ./*.bash /app/
COPY ./library /app/library

RUN adduser -s /sbin/nologin -D -H uvruntime && chown -R uvruntime /app

WORKDIR /app

USER uvruntime

RUN uv sync --no-dev

ENTRYPOINT ["sh", "-c", "uv run --no-dev python calendar_notification.py & uv run --no-dev python reply.py"]
