# Test Guidelines

## Running Tests

```bash
bin/test          # run all minitest tests
```

## Directory Structure

Tests are organized hierarchically by component and feature permutations:

```
test/
├── test_helper.rb
├── README.md
├── search_request_test.rb
├── search_options_test.rb
├── contents_request_test.rb
├── contents_options_test.rb
└── fixtures/
    └── cassettes/
```

## Naming Conventions

### Files

- use snake_case for file names
- suffix all test files with `_test.rb`
- name files after the feature being tested, not the option name
  - `search_request_test.rb` not `search_request_option_test.rb`

### Directories

- use directories to represent feature permutations
- nest directories when testing combinations of features

### Classes and Modules

- use modules to namespace related tests within a file
- do not include "Option" or "Test" suffix in module names
- class names should end with `Test`
  - `class BasicTest < Minitest::Test`

### Test Methods

- prefix all test methods with `test_`
- use descriptive names that explain what is being tested
- avoid abbreviations

```ruby
# good
def test_returns_search_results
def test_raises_for_missing_api_key

# bad
def test_search_res
def test_api_key_missing
```

## Code Style

### Spacing

follow project CODESTYLE.md:
- spaces inside parentheses: `method( arg )`
- spaces inside brackets: `array[ index ]`
- spaces inside block braces: `{ | block | ... }`

### Comments

- keep comments minimal
- use lowercase for comments
- explain why, not what

```ruby
# good
# exa returns empty array when no results found
assert_equal [], result.results

# bad
# Assert that the results array is empty
assert_equal [], result.results
```

## Test Organization

### Modules for Grouping

use modules to group related tests within a file:

```ruby
module Exa
  module Search

    class BasicTest < Minitest::Test
      # tests for basic search functionality
    end

    class WithOptionsTest < Minitest::Test
      # tests for search with options
    end

  end
end
```

### Test Helpers

define helpers in `test_helper.rb`:

```ruby
class Minitest::Test

  def vcr_cassette( name = nil, options = {}, &block )
    # vcr cassette helper
  end

  def assert_successful_response( response )
    assert response.success?,
      "Expected successful response but got: #{response.result.error_description rescue response.status}"
  end

end
```

## VCR Cassettes

Tests use VCR to record and replay HTTP interactions:

```ruby
def test_search_returns_results
  vcr_cassette do
    Exa.api_key 'your-api-key'
    response = Exa.search( 'artificial intelligence' )
    assert response.success?
  end
end
```

Environment variable controls:
- `VCR=off` - ignore cassettes, make live requests
- `VCR=record` - record new cassettes (overwrite existing)
