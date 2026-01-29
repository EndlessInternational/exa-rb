# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.3.0] - 2025-01-29

### Added

- `extras` option in `ContentsOptions` with `links` and `image_links` parameters for extracting
  links and image URLs from pages

### Changed

- Improved error message text

## [1.2.0] - 2025-01-28

### Added

- Shim file (`lib/exa-rb.rb`) for automatic Bundler require support

## [1.1.0] - 2025-01-28

### Added

- Enumerable forwarding on result classes (`SearchResult`, `ContentsResult`, `FindSimilarResult`)
- Results can now be iterated directly: `response.result.each`, `response.result.count`, `response.result.first`, etc.
- Full `Enumerable` support via delegated `each` method (`map`, `select`, `find`, etc.)

## [1.0.0] - 2025-01-27

### Added

- Initial release
- Command-line interface (`exa` command) with search, answer, and similar commands
- Search endpoint (`Exa.search`) with neural and keyword search support
- Contents endpoint (`Exa.contents`) for retrieving page content from URLs
- Find Similar endpoint (`Exa.find_similar`) for finding pages similar to a URL
- Answer endpoint (`Exa.answer`) for AI-generated answers with citations
- Support for text, highlights, and summary content retrieval
- Domain filtering (include/exclude)
- Date filtering (published and crawl dates)
- Category filtering (research_paper, news, github, etc.)
- Livecrawl options for fresh content
- VCR-based test suite
