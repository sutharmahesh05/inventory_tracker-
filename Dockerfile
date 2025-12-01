FROM python:3.10-slim
RUN pip install pytest
WORKDIR /app
COPY . .
CMD ["bash", "run-tests.sh"]
