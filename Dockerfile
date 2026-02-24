FROM python:3.11-slim-bookworm
WORKDIR /app

# 1. ADD THIS: Install the C++ compiler and LightGBM dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    build-essential \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

COPY . /app

# 2. Upgrade pip to ensure smooth installation of heavy ML libraries
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# 3. ADD THIS: Download the NLTK data so your preprocessing doesn't crash
RUN python3 -m nltk.downloader stopwords wordnet

EXPOSE 8000

CMD ["python3", "app.py"]