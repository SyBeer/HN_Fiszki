FROM python:3.13-slim

# łatki Debiana + bez pip (serwer to czysta biblioteka standardowa;
# pip niesie własne urllib3/msgpack, które skaner zgłasza jako podatne)
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/* \
 && pip uninstall -y pip

WORKDIR /app
COPY results/results.py ./
RUN mkdir /data && chown nobody /data

USER nobody
EXPOSE 8000
CMD ["python", "-u", "results.py"]
