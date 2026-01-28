require 'forwardable'

module Exa

  FindSimilarResultItemSchema = DynamicSchema::Struct.define do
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

  class FindSimilarResultItem < FindSimilarResultItemSchema
  end

  FindSimilarResultSchema = DynamicSchema::Struct.define do
    request_id          String, as: :requestId
    results             FindSimilarResultItem, array: true
  end

  class FindSimilarResult < FindSimilarResultSchema
    extend Forwardable
    include Enumerable

    def_delegators :results, :each, :[], :count, :size, :length, :first, :last, :empty?

    def success?
      true
    end
  end

end
