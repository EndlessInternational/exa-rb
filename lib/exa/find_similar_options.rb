module Exa
  class FindSimilarOptions
    include DynamicSchema::Definable
    include Helpers

    LIVECRAWL_OPTIONS = [ :never, :fallback, :always ]

    schema do

      # result control
      num_results           Integer, as: :numResults
      exclude_source_domain [ TrueClass, FalseClass ], as: :excludeSourceDomain

      # domain filtering
      include_domains       String, array: true, as: :includeDomains
      exclude_domains       String, array: true, as: :excludeDomains

      # date filtering
      start_crawl_date      String, as: :startCrawlDate
      end_crawl_date        String, as: :endCrawlDate
      start_published_date  String, as: :startPublishedDate
      end_published_date    String, as: :endPublishedDate

      # content filtering
      include_text          String, array: true, as: :includeText
      exclude_text          String, array: true, as: :excludeText

      # content retrieval options
      contents              do
        text                do
          max_characters    Integer, as: :maxCharacters
          include_html_tags [ TrueClass, FalseClass ], as: :includeHtmlTags
        end
        highlights          do
          num_sentences       Integer, as: :numSentences
          highlights_per_url  Integer, as: :highlightsPerUrl
          query               String
        end
        summary             do
          query             String
        end
        livecrawl           Symbol, in: LIVECRAWL_OPTIONS
        livecrawl_timeout   Integer, as: :livecrawlTimeout
      end

    end

    def self.build( options = nil, &block )
      new( api_options: builder.build( options, &block ) )
    end

    def self.build!( options = nil, &block )
      new( api_options: builder.build!( options, &block ) )
    end

    def initialize( options = {}, api_options: nil )
      @options = self.class.builder.build( options || {} )
      @options = api_options.merge( @options ) if api_options
    end

    def to_h
      @options.to_h
    end

  end
end
