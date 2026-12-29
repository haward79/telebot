
ARG CI_REGISTRY
ARG CI_PROJECT_NAMESPACE

FROM $CI_REGISTRY/$CI_PROJECT_NAMESPACE/lazy_images/uv

COPY ./pyproject.toml ./uv.lock ./.python-version ./*.py ./*.bash ./library /app/

RUN uv sync --no-dev

WORKDIR /app

ENTRYPOINT ["bash", "-c", "uv run --no-dev python calendar_notification.py &; uv run --no-dev python reply.py"]
