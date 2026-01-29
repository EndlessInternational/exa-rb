module Exa
  class ErrorResult

    attr_reader :error_type, :error_description

    def initialize( status_code, attributes = nil )
      @error_type, @error_description = status_code_to_error( status_code )
      if attributes&.respond_to?( :[] ) && attributes[ :error ]
        @error_description = attributes[ :error ]
      end
    end

  private

    def status_code_to_error( status_code )
      case status_code
      when 200
        [ :unexpected_error,
          "The response was successful but it did not include a valid payload." ]
      when 400
        [ :invalid_request_error,
          "The request is invalid due to malformed parameters, malformed JSON, or " \
          "missing required fields." ]
      when 401
        [ :authentication_error,
          "The API key is missing or invalid." ]
      when 403
        [ :forbidden_error,
          "The API key is valid but has insufficient permissions or the rate limit " \
          "has been exceeded." ]
      when 404
        [ :not_found_error,
          "The requested resource was not found." ]
      when 409
        [ :conflict_error,
          "The requested resource already exists." ]
      when 429
        [ :rate_limit_error,
          "The rate limit has been exceeded." ]
      when 500..599
        [ :server_error,
          "The Exa server encountered an error while processing the request." ]
      else
        [ :unknown_error,
          "The Exa service returned an unexpected status code: '#{ status_code }'." ]
      end
    end

  end
end
