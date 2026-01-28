# Answer

The answer endpoint provides AI-generated answers to questions using web sources. It searches the web, retrieves relevant content, and generates a comprehensive answer with citations.

## Basic Usage

```ruby
request = Exa::AnswerRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
response = request.submit( 'What is the Ruby programming language?' )

if response.success?
  puts response.result.answer
  puts "\nCitations:"
  response.result.citations.each do | citation |
    puts "- #{ citation.title }: #{ citation.url }"
  end
end
```

## Options

Options can be passed as a hash or built using the DSL:

```ruby
# using DSL
options = Exa::AnswerOptions.build do
  text true
end

# using hash
options = { text: true }

response = request.submit( query, options )
```

---

## Available Options

```ruby
options = Exa::AnswerOptions.build do
  text true
  stream true
end
```

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `text` | boolean | false | Include full text content from citations |
| `stream` | boolean | false | Enable streaming response |

---

## Response

When the request succeeds, `response.result` is an `AnswerResult` object.

### Result Accessors

| Accessor | Type | Description |
|----------|------|-------------|
| `request_id` | string | Unique request identifier |
| `answer` | string | The AI-generated answer |
| `citations` | array | Array of `Citation` objects |

### Citation Accessors

| Accessor | Type | Description |
|----------|------|-------------|
| `id` | string | Unique citation identifier |
| `url` | string | Source URL |
| `title` | string | Page title |
| `author` | string | Author name |
| `published_date` | string | Publication date (ISO 8601) |
| `text` | string | Extracted text (if `text: true`) |
| `image` | string | Image URL |
| `favicon` | string | Favicon URL |

---

## Examples

### Basic Answer

```ruby
Exa.api_key ENV[ 'EXA_API_KEY' ]

response = Exa.answer( 'What are the benefits of using Ruby on Rails?' )

if response.success?
  puts response.result.answer
end
```

### Answer with Full Citation Text

```ruby
options = Exa::AnswerOptions.build do
  text true
end

response = Exa.answer( 'How does garbage collection work in Ruby?', options )

if response.success?
  puts response.result.answer
  puts "\n" + "=" * 60
  puts "Sources:"
  response.result.citations.each do | citation |
    puts "\n#{ citation.title }"
    puts citation.url
    puts "-" * 40
    puts citation.text[ 0, 500 ] + "..." if citation.text
  end
end
```

### Answer with Block

```ruby
Exa.answer( 'What is metaprogramming in Ruby?' ) do | options |
  options.text true
end
```

---

## Module Method

You can use the convenience method on the `Exa` module:

```ruby
Exa.api_key ENV[ 'EXA_API_KEY' ]

# with options hash
response = Exa.answer( 'query', { text: true } )

# with options object
options = Exa::AnswerOptions.build { text true }
response = Exa.answer( 'query', options )

# with block
response = Exa.answer( 'query' ) { | o | o.text true }
```
