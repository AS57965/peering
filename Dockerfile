# Create a Jekyll container from a Ruby Alpine image
FROM ruby:4.0-alpine

WORKDIR /srv/jekyll

# Add Jekyll dependencies to Alpine
RUN apk add --no-cache build-base git openssl-dev

RUN addgroup -g 1000 jekyll \
 && adduser -D -u 1000 -G jekyll jekyll \
 && chown -R jekyll:jekyll /srv/jekyll /usr/local/bundle

COPY --chown=jekyll:jekyll Gemfile Gemfile.lock ./

USER jekyll

# Install the Bundler version the lockfile was created with, then Jekyll
RUN gem install bundler -v "$(tail -n 1 Gemfile.lock | tr -d ' ')" \
 && bundle install
