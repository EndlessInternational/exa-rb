module Exa

  CitationSchema = DynamicSchema::Struct.define do
    id                  String
    url                 String
    title               String
    author              String
    published_date      String, as: :publishedDate
    text                String
    image               String
    favicon             String
  end

  class Citation < CitationSchema
  end

  AnswerResultSchema = DynamicSchema::Struct.define do
    request_id          String, as: :requestId
    answer              String
    citations           Citation, array: true
  end

  class AnswerResult < AnswerResultSchema
    def success?
      true
    end
  end

end
