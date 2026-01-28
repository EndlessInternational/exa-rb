require 'forwardable'

module Exa

  SearchResultItemSchema = DynamicSchema::Struct.define do
    id                  String
    url                 String
    title               String
    score               Float
    published_date      String, as: :publishedDate
    author              String
    text                String
    highlights          String, array: true
    highlight_scores    Float, array: true, as: :highlightScores
    summary             String
    image               String
    favicon             String
  end

  class SearchResultItem < SearchResultItemSchema
  end

  AutopromptSchema = DynamicSchema::Struct.define do
    query               String
  end

  class Autoprompt < AutopromptSchema
  end

  SearchResultSchema = DynamicSchema::Struct.define do
    request_id          String, as: :requestId
    resolved_search_type String, as: :resolvedSearchType
    autoprompt_string   String, as: :autopromptString
    autoprompt          Autoprompt
    results             SearchResultItem, array: true
  end

  class SearchResult < SearchResultSchema
    extend Forwardable
    include Enumerable

    def_delegators :results, :each, :[], :count, :size, :length, :first, :last, :empty?

    def success?
      true
    end
  end

end
