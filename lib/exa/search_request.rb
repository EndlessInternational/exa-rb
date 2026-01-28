module Exa
  class SearchRequest < Request

    def submit( query, options = nil, &block )
      if options
        options = options.is_a?( SearchOptions ) ? options : SearchOptions.build!( options.to_h )
        options = options.to_h
      else
        options = {}
      end
      options[ :query ] = query.to_s

      response = post( "#{ BASE_URI }/search", options, &block )
      attributes = ( JSON.parse( response.body, symbolize_names: true ) rescue nil )

      result = if response.success?
        SearchResult.new( attributes )
      else
        ErrorResult.new( response.status, attributes )
      end

      ResponseMethods.install( response, result )
    end

  end
end
