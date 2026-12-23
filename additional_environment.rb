# frozen_string_literal: true

# Reload on init.rb changes
config.watchable_files.concat(Dir[config.root.join('plugins/*/init.rb').to_s])
