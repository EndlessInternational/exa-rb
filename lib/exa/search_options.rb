module Exa
  class SearchOptions
    include DynamicSchema::Definable
    include Helpers

    SEARCH_TYPES = [ :neural, :keyword, :auto ]
    CATEGORIES = [ :company, :research_paper, :news, :pdf, :github, :tweet, :personal_site,
                   :linkedin_profile, :financial_report ]
    LIVECRAWL_OPTIONS = [ :never, :fallback, :always ]

    schema do

      # search configuration
      type                  Symbol, in: SEARCH_TYPES
      category              Symbol, in: CATEGORIES
      use_autoprompt        [ TrueClass, FalseClass ], as: :useAutoprompt
      user_location         String, as: :userLocation

      # result control
      num_results           Integer, as: :numResults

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
