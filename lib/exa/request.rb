module Exa
  class Request

    BASE_URI = 'https://api.exa.ai'

    def initialize( connection: nil, api_key: nil )
      @connection = connection || Exa.connection
      @api_key = api_key || Exa.api_key
      raise ArgumentError,
            "The API key is required but was not provided; configure it using " \
            "'Exa.api_key' or pass it directly." unless @api_key
    end

  protected

    def post( uri, body, &block )
      headers = {
        'x-api-key' => @api_key,
        'Content-Type' => 'application/json'
      }

      @connection.post( uri ) do | request |
        headers.each { | key, value | request.headers[ key ] = value }
        request.body = body.is_a?( String ) ? body : JSON.generate( body )
        block.call( request ) if block
      end
    end

    def get( uri, &block )
      headers = {
        'x-api-key' => @api_key,
        'Content-Type' => 'application/json'
      }

      @connection.get( uri ) do | request |
        headers.each { | key, value | request.headers[ key ] = value }
        block.call( request ) if block
      end
    end

  end
end
