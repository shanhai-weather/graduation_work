FROM ruby:3.4.13-slim-bookworm

# Railsの実行に必要なパッケージをインストール
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    postgresql-client \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# 作業ディレクトリ
WORKDIR /app

# Bundlerの設定
ENV BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3 \
    RAILS_ENV=production

# Gemをインストール
COPY Gemfile Gemfile.lock ./
RUN bundle install

# アプリケーションをコピー
COPY . .

# 本番環境用のアセットを事前にコンパイル
RUN SECRET_KEY_BASE_DUMMY=1 bundle exec rails assets:precompile

# Renderから指定されるポートを使用
EXPOSE 3000

# PumaでRailsを起動
CMD ["bash", "-c", "bundle exec rails db:prepare && bundle exec puma -C config/puma.rb"]
