require_relative '../lib/exa'

query = ARGV[ 0 ]
unless query
  puts "Usage: ruby #{ $0 } <search query>"
  exit 1
end

Exa.api_key ENV[ 'EXA_API_KEY' ]

response = Exa.search( query, {
  num_results: 5,
  contents: {
    summary: { query: "describe the content of the page" }
  }
} )

if response.success?
  response.result.results.each do | result |
    puts "=" * 80
    puts result.title
    puts result.url
    puts "-" * 80
    puts result.summary if result.summary
    puts
  end
else
  puts "Error: #{ response.result.error_description }"
end
