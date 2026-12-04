FROM python:3.13-slim
WORKDIR /proyecto
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["sh", "-c", "cd notebooks && for n in 0*.ipynb; do jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=1800 $n || exit 1; done"]
