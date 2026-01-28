require 'json'
require 'uri'

require 'faraday'
require 'dynamic_schema'

require_relative 'exa/version'

require_relative 'exa/helpers'
require_relative 'exa/error_result'
require_relative 'exa/request'
require_relative 'exa/response_methods'

require_relative 'exa/search_options'
require_relative 'exa/search_result'
require_relative 'exa/search_request'

require_relative 'exa/contents_options'
require_relative 'exa/contents_result'
require_relative 'exa/contents_request'

require_relative 'exa/find_similar_options'
require_relative 'exa/find_similar_result'
require_relative 'exa/find_similar_request'

require_relative 'exa/answer_options'
require_relative 'exa/answer_result'
require_relative 'exa/answer_request'

require_relative 'exa/module_methods'

module Exa
  extend ModuleMethods
end
