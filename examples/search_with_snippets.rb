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
    text: { max_characters: 500 },
    highlights: { num_sentences: 2, highlights_per_url: 3 }
  }
} )

if response.success?
  response.result.results.each do | result |
    puts "=" * 80
    puts result.title
    puts result.url
    puts "-" * 80
    if result.highlights&.any?
      result.highlights.each { | h | puts "• #{ h }" }
    elsif result.text
      puts result.text[ 0, 300 ] + "..."
    end
    puts
  end
else
  puts "Error: #{ response.result.error_description }"
end
