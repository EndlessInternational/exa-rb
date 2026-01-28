# Search

The search endpoint performs web searches using neural or keyword-based methods. You can configure search type, filtering, and content retrieval options.

## Basic Usage

```ruby
request = Exa::SearchRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
response = request.submit( 'Ruby web frameworks' )

if response.success?
  response.result.results.each do | result |
    puts result.title
    puts result.url
  end
end
```

## Options

Options can be passed as a hash or built using the DSL:

```ruby
# using DSL
options = Exa::SearchOptions.build do
  num_results 10
  type :neural
end

# using hash
options = { num_results: 10, type: :neural }

response = request.submit( query, options )
```

---

## Search Configuration

```ruby
options = Exa::SearchOptions.build do
  type :neural
  category :research_paper
  use_autoprompt true
  user_location 'US'
end
```

| Option | Type | Description |
|--------|------|-------------|
| `type` | symbol | Search method: `:neural`, `:keyword`, or `:auto` |
| `category` | symbol | Focus area (see categories below) |
| `use_autoprompt` | boolean | Enable automatic query enhancement |
| `user_location` | string | Two-letter ISO country code |

### Categories

| Category | Description |
|----------|-------------|
| `:company` | Company websites and pages |
| `:research_paper` | Academic and research papers |
| `:news` | News articles |
| `:pdf` | PDF documents |
| `:github` | GitHub repositories and pages |
| `:tweet` | Twitter/X posts |
| `:personal_site` | Personal websites and blogs |
| `:linkedin_profile` | LinkedIn profiles |
| `:financial_report` | Financial reports and filings |

---

## Result Control

```ruby
options = Exa::SearchOptions.build do
  num_results 20
end
```

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `num_results` | integer | 10 | Number of results to return (1-100) |

---

## Domain Filtering

```ruby
options = Exa::SearchOptions.build do
  include_domains [ 'github.com', 'stackoverflow.com' ]
  exclude_domains [ 'pinterest.com' ]
end
```

| Option | Type | Description |
|--------|------|-------------|
| `include_domains` | array | Only return results from these domains |
| `exclude_domains` | array | Exclude results from these domains |

---

## Date Filtering

```ruby
options = Exa::SearchOptions.build do
  start_published_date '2024-01-01T00:00:00Z'
  end_published_date '2024-12-31T23:59:59Z'
  start_crawl_date '2024-06-01T00:00:00Z'
  end_crawl_date '2024-12-31T23:59:59Z'
end
```

| Option | Type | Description |
|--------|------|-------------|
| `start_published_date` | string | Start of published date range (ISO 8601) |
| `end_published_date` | string | End of published date range (ISO 8601) |
| `start_crawl_date` | string | Start of crawl date range (ISO 8601) |
| `end_crawl_date` | string | End of crawl date range (ISO 8601) |

---

## Content Filtering

```ruby
options = Exa::SearchOptions.build do
  include_text [ 'Ruby' ]
  exclude_text [ 'Python' ]
end
```

| Option | Type | Description |
|--------|------|-------------|
| `include_text` | array | Required text in results (max 1 string, max 5 words) |
| `exclude_text` | array | Forbidden text in results (max 1 string, max 5 words) |

---

## Content Retrieval

The `contents` block controls what content is retrieved with search results.

### Text Options

```ruby
options = Exa::SearchOptions.build do
  contents do
    text do
      max_characters 1000
      include_html_tags false
    end
  end
end
```

| Option | Type | Description |
|--------|------|-------------|
| `max_characters` | integer | Maximum characters to retrieve |
| `include_html_tags` | boolean | Include HTML structure markers |

### Highlights Options

```ruby
options = Exa::SearchOptions.build do
  contents do
    highlights do
      num_sentences 3
      highlights_per_url 5
      query 'Focus on implementation details'
    end
  end
end
```

| Option | Type | Description |
|--------|------|-------------|
| `num_sentences` | integer | Sentences per snippet |
| `highlights_per_url` | integer | Snippets per result |
| `query` | string | Custom highlight selection query |

### Summary Options

```ruby
options = Exa::SearchOptions.build do
  contents do
    summary do
      query 'Summarize the key technical points'
    end
  end
end
```

| Option | Type | Description |
|--------|------|-------------|
| `query` | string | Custom summary directive |

### Crawling Options

```ruby
options = Exa::SearchOptions.build do
  contents do
    livecrawl :fallback
    livecrawl_timeout 10000
  end
end
```

| Option | Type | Description |
|--------|------|-------------|
| `livecrawl` | symbol | `:never`, `:fallback`, or `:always` |
| `livecrawl_timeout` | integer | Timeout in milliseconds |

---

## Response

When the request succeeds, `response.result` is a `SearchResult` object.

### Result Accessors

| Accessor | Type | Description |
|----------|------|-------------|
| `request_id` | string | Unique request identifier |
| `resolved_search_type` | string | The search type that was used |
| `autoprompt_string` | string | The enhanced query if autoprompt was used |
| `autoprompt` | object | Autoprompt details with `query` accessor |
| `results` | array | Array of `SearchResultItem` objects |

### SearchResultItem Accessors

| Accessor | Type | Description |
|----------|------|-------------|
| `id` | string | Unique result identifier |
| `url` | string | The URL of the result |
| `title` | string | Page title |
| `score` | float | Relevance score |
| `published_date` | string | Publication date (ISO 8601) |
| `author` | string | Author name |
| `text` | string | Page text (if requested) |
| `highlights` | array | Highlight snippets (if requested) |
| `highlight_scores` | array | Scores for each highlight |
| `summary` | string | Summary text (if requested) |
| `image` | string | Image URL |
| `favicon` | string | Favicon URL |

### Success Check

```ruby
response = Exa.search( query, options )

if response.success?
  result = response.result
  puts "Found #{ result.results.length } results"
  result.results.each do | item |
    puts "#{ item.title } - #{ item.url }"
  end
end
```

---

## Examples

### Simple Search

```ruby
Exa.api_key ENV[ 'EXA_API_KEY' ]

response = Exa.search( 'Ruby metaprogramming techniques' )

if response.success?
  response.result.results.each do | result |
    puts result.title
    puts result.url
    puts
  end
end
```

### Search with Summaries

```ruby
options = Exa::SearchOptions.build do
  num_results 5
  type :neural
  contents do
    summary do
      query 'Summarize the main concepts and examples'
    end
  end
end

response = Exa.search( 'Ruby design patterns', options )

if response.success?
  response.result.results.each do | result |
    puts "=" * 60
    puts result.title
    puts result.url
    puts "-" * 60
    puts result.summary
    puts
  end
end
```

### Filtered Search

```ruby
options = Exa::SearchOptions.build do
  num_results 10
  category :research_paper
  start_published_date '2023-01-01T00:00:00Z'
  include_domains [ 'arxiv.org', 'openreview.net' ]
  contents do
    highlights do
      num_sentences 2
      highlights_per_url 3
    end
  end
end

response = Exa.search( 'transformer architecture improvements', options )
```
