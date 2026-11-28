# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=3.4.2
FROM ghcr.io/rails/devcontainer/images/ruby:$RUBY_VERSION

# PostgreSQL につなぐ部品と、画像を扱う部品
USER root
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y libpq-dev postgresql-client libvips && \
    rm -rf /var/lib/apt/lists/*
USER vscode
