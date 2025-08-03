# Python 公式の軽量イメージをベースに
FROM python:3.11-slim

# 作業ディレクトリを作成
WORKDIR /sample

# ローカルのファイルをコンテナにコピー
COPY . .

# 必要なライブラリをインストール
RUN pip install --no-cache-dir -r requirements.txt

# Flaskを外部からアクセス可能に
ENV FLASK_APP=sample.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_ENV=development

# Flask起動ポートを開放
EXPOSE 5000

# Flaskアプリを実行
CMD ["flask", "run"]
