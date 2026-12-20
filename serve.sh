#!/usr/bin/env bash
# Preview the website locally at http://localhost:4000 (needs Docker).
# Changes to pages are picked up automatically; restart after editing _config.yml.
cd "$(dirname "$0")"
docker run --rm -it -p 4000:4000 -p 35729:35729 \
  -v "$PWD":/srv/site -v agdf_bundle:/usr/local/bundle -w /srv/site ruby:3.3 \
  bash -c "bundle install --quiet && bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling"
