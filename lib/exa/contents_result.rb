require 'forwardable'

module Exa

  ContentsResultItemSchema = DynamicSchema::Struct.define do
    id                  String
    url                 String
    title               String
    author              String
    text                String
    highlights          String, array: true
    highlight_scores    Float, array: true, as: :highlightScores
    summary             String
    image               String
    favicon             String
  end

  class ContentsResultItem < ContentsResultItemSchema
  end

  ContentsResultSchema = DynamicSchema::Struct.define do
    request_id          String, as: :requestId
    results             ContentsResultItem, array: true
  end

  class ContentsResult < ContentsResultSchema
    extend Forwardable
    include Enumerable

    def_delegators :results, :each, :[], :count, :size, :length, :first, :last, :empty?

    def success?
      true
    end
  end

end
