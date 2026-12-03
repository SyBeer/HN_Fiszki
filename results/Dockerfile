FROM python:3.15-slim

WORKDIR /app
COPY results/results.py ./
RUN mkdir /data && chown nobody /data

USER nobody
EXPOSE 8000
CMD ["python", "-u", "results.py"]
