FROM python:3.15.3-slim-bookworm@sha256:d774b04182cb28e408cc2857045ca7de23fcd4e813e901ea7c7038c0f43c8017

# The application uses only the standard library. Remove installer tooling and its vendored packages.
RUN python -m pip uninstall --yes setuptools msgpack urllib3 pip \
    && python -c "import shutil, sysconfig; from pathlib import Path; shutil.rmtree(Path(sysconfig.get_path('stdlib')) / 'ensurepip' / '_bundled', ignore_errors=True)" \
    && python -c "import importlib.util; assert all(importlib.util.find_spec(name) is None for name in ('pip', 'setuptools', 'msgpack', 'urllib3'))"

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY --chown=1000:1000 bridge/hook.py ./
USER 1000:1000
ENTRYPOINT ["python", "/app/hook.py"]
