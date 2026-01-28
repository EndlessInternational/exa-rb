module Exa
  module ModuleMethods

    def connection( connection = nil )
      @connection = connection if connection
      @connection ||= Faraday.new { | builder | builder.adapter Faraday.default_adapter }
    end

    def api_key( api_key = nil )
      @api_key = api_key || @api_key
      @api_key
    end

    def search( query, options = nil, &block )
      Exa::SearchRequest.new.submit( query, options, &block )
    end

    def contents( urls, options = nil, &block )
      Exa::ContentsRequest.new.submit( urls, options, &block )
    end

    def find_similar( url, options = nil, &block )
      Exa::FindSimilarRequest.new.submit( url, options, &block )
    end

    def answer( query, options = nil, &block )
      Exa::AnswerRequest.new.submit( query, options, &block )
    end

  end
end
