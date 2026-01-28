module Exa
  class ErrorResult

    attr_reader :error_type, :error_description

    def initialize( status_code, attributes = nil )
      @error_type, @error_description = status_code_to_error( status_code )
      @error_description = attributes[ :error ] if attributes&.respond_to?( :[] ) && attributes[ :error ]
    end

  private

    def status_code_to_error( status_code )
      case status_code
      when 200
        [ :unexpected_error,
          "The response was successful but it did not include a valid payload." ]
      when 400
        [ :invalid_request_error,
          "Invalid request parameters, malformed JSON, or missing required fields." ]
      when 401
        [ :authentication_error,
          "Missing or invalid API key." ]
      when 403
        [ :forbidden_error,
          "Valid API key but insufficient permissions or rate limit exceeded." ]
      when 404
        [ :not_found_error,
          "The requested resource was not found." ]
      when 409
        [ :conflict_error,
          "Resource already exists." ]
      when 429
        [ :rate_limit_error,
          "Rate limit exceeded." ]
      when 500..599
        [ :server_error,
          "An error occurred on the Exa servers." ]
      else
        [ :unknown_error,
          "The Exa service returned an unexpected status code: '#{ status_code }'." ]
      end
    end

  end
end
