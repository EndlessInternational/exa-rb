module Exa
  class ContentsOptions
    include DynamicSchema::Definable
    include Helpers

    LIVECRAWL_OPTIONS = [ :never, :fallback, :always ]

    schema do

      # text retrieval
      text                  do
        max_characters      Integer, as: :maxCharacters
        include_html_tags   [ TrueClass, FalseClass ], as: :includeHtmlTags
      end

      # highlights
      highlights            do
        num_sentences       Integer, as: :numSentences
        highlights_per_url  Integer, as: :highlightsPerUrl
        query               String
      end

      # summary
      summary               do
        query               String
      end

      # crawling control
      livecrawl             Symbol, in: LIVECRAWL_OPTIONS
      livecrawl_timeout     Integer, as: :livecrawlTimeout

      # subpages
      subpages              Integer
      subpage_target        String, as: :subpageTarget

      # extras
      extras                do
        links               Integer
        image_links         Integer, as: :imageLinks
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
