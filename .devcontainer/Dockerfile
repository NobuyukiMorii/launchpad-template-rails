# Rails 公式の開発用の土台。3.4.13 の土台がまだ無いので、3.4.12 の土台に 3.4.13 を足して使う（3.4.13 の土台が出たら、そちらに替える）
FROM ghcr.io/rails/devcontainer/images/ruby:3.4.12

# PostgreSQL につなぐ部品と、画像を扱う部品
USER root
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y libpq-dev postgresql-client libvips && \
    rm -rf /var/lib/apt/lists/*
USER vscode

# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=3.4.13
RUN /home/vscode/.local/bin/mise install ruby@$RUBY_VERSION && \
    /home/vscode/.local/bin/mise use --global ruby@$RUBY_VERSION
