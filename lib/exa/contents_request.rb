module Exa
  class ContentsRequest < Request

    def submit( urls, options = nil, &block )
      urls = Array( urls ).map( &:to_s )

      if options
        options = options.is_a?( ContentsOptions ) ? options : ContentsOptions.build!( options.to_h )
        options = options.to_h
      else
        options = {}
      end
      options[ :urls ] = urls

      response = post( "#{ BASE_URI }/contents", options, &block )
      attributes = ( JSON.parse( response.body, symbolize_names: true ) rescue nil )

      result = if response.success?
        ContentsResult.new( attributes )
      else
        ErrorResult.new( response.status, attributes )
      end

      ResponseMethods.install( response, result )
    end

  end
end
