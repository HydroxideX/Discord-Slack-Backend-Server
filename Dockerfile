FROM ruby:3.3

WORKDIR /app

# System dependencies
RUN apt-get update -qq && apt-get install -y \
  nodejs \
  default-mysql-client \
  build-essential \
  curl

# Gems
COPY Gemfile Gemfile.lock ./
RUN gem install bundler
RUN bundle install

# Copy app
COPY . .

# Ensure tmp/pids exists
RUN mkdir -p tmp/pids

CMD ["bash"]
