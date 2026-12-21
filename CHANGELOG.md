# Changelog

All notable changes to this project are documented in this file.

## [0.6.0] - 2026-12-21

### Features

- Add Redmine 7 container

### Bug Fixes

- Minitest@v6 rejects 2nd arg in assert_raises

### Documentation

- Add support for Redmine 7

## [0.5.1] - 2026-10-16

### Features

- Automate version bumping with convco

### Bug Fixes

- Preserve first line indentation in diagram blocks

## [0.5.0] - 2025-11-23

### Features

- Basic flake + direnv
- Support Font Awesome v7.0.1

### Bug Fixes

- Font Awesome icons fail to render when using Mermaid backend
- Properly display FA icons with no text
- Correct display of all shapes with icons

### Performance

- Only load fontawesome CSS if icons are in the diagram

### Documentation

- Update local URLs for Redmine 5 & 6

## [0.4.0] - 2025-05-11

### Features

- Add v6 container with dark-theme & theme-changer

### Bug Fixes

- Embed excalidraw font with assets pipeline
- Include frontend styles with assets pipeline
- Embed_font tests are failing because it now output link tag
- Test-stop target is not passing the correct flag
- Wait just a little longer for setting up DB in test

### Documentation

- Fix test-stop target name in dev setup
- Update themes path for Redmine 6
- Add example compose file

## [0.3.5] - 2025-03-23

### Features

- Force Excalifont for excalidraw diagram type

### Bug Fixes

- No redmine secret key base might crash server restart

### Documentation

- Rewrite Kroki server configuration for new instances

## [0.3.4] - 2025-03-07

### Features

- Add makefile
- Add test-stop to makefile

### Bug Fixes

- Mermaid subgraph bold titles are truncated
- Force SSL connection for external Kroki server using HTTPS

### Documentation

- Update readme to use makefile commands

## [0.3.2] - 2024-06-27

### Features

- Add error messages localization

### Bug Fixes

- Hide white dropshadows on *Diag $ Ditaa
- Include Redmine TestHelpers & tweak tests
- Start all containers during ci-tests
- Reduce container count in test since moved to sqlite

## [0.3.1] - 2024-06-24

### Features

- Localize settings
- Add css cache buster

### Bug Fixes

- Mermaid label text is truncated
- DBML text is too small
- Vertically center *Diag text in boxes
- Resized diagrams are centered

## [0.3.0] - 2024-06-23

### Features

- Add watch script to test continuously
- Add example data
- Do not append plugin options to request
- Resize diagrams with diagram options

### Bug Fixes

- Nomnoml 400 error on page render not preview
- Pikchr 400 error on page render not preview
- Only accept px for diagram sizing

### Documentation

- Add kroki URL kept secret in feature list
- Add diagram sizing options

## [0.2.1] - 2024-06-21

### Bug Fixes

- Force utf-8 to prevent 500 error on rendering
- Defaults not populated
- Render error if Redmine_Theme_Changer not installed

## [0.2.0] - 2024-06-17

### Bug Fixes

- Bump version to 0.1.0

## [0.1.0] - 2024-06-16

### Features

- Support diagram options (#1)

## [0.0.2] - 2024-06-09

### Features

- Add endpoint settings
- Display converted images in macro
- Responsive text input layout in settings
- Add yaml linters and formatters
- Display error if no diagram type
- Use Redmine macro error instead of custom styles
- Throw syntax error on bad request
- Compose structure for tests
- Add test script
- Add some more tests
- Support uppercase characters in diagram type
- Support spaces in diagram type
- Support hyphen in diagram type

### Bug Fixes

- Define diagramsnet host in kroki container
- Add kroki server port in default address
- Yaml formatting in compose.test

### Documentation

- Add readme
- Complete the readme
- Add screenshot to readme
- Review feature list and add issue link
- Fix typo in feature list
- Add release link
- Fix typo in readme
- Fix typos in readme
- Fix typo in readme
