module Exa
  module ResponseMethods
    def self.install( response, result )
      response.instance_variable_set( "@_exa_result", result )
      response.extend( ResponseMethods )
    end

    def result
      @_exa_result
    end
  end
end
