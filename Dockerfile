ARG TAG=6-alpine

FROM redmine:${TAG}

ARG THEME_PATH
ADD https://github.com/martin-svoboda/bs-redmine-theme-dark.git \
  $THEME_PATH/dark_theme/

ARG PLUGIN_PATH=/usr/src/redmine/plugins
ADD https://github.com/haru/redmine_theme_changer.git#0.7.0 \
  $PLUGIN_PATH/redmine_theme_changer/

# Dev gems for hot reload
RUN set -eux; \
  apk add --no-cache --virtual .build-deps \
    build-base~=0.5 \
    libffi-dev~=3.8; \
  printf 'development:\n  adapter: sqlite3\n' > config/database.yml; \
  bundle config set --local without test; \
  bundle install --jobs "$(nproc)"; \
  rm config/database.yml; \
  chmod -R ugo+rwX Gemfile.lock "$GEM_HOME"; \
  rm -rf ~redmine/.bundle; \
  apk del --no-network .build-deps

COPY additional_environment.rb /usr/src/redmine/config/additional_environment.rb
