require_relative 'test_helper'

class AnswerRequestTest < Minitest::Test

  def setup
    raise "An EXA_API_KEY must be defined in the environment." unless ENV[ 'EXA_API_KEY' ]
    @query = 'What is the Ruby programming language?'
  end

  def answer_request
    @answer_request ||= Exa::AnswerRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
  end

  # basic answer

  def test_answer_with_no_options_returns_result
    vcr_cassette do
      response = answer_request.submit( @query )

      assert_kind_of Faraday::Response, response
      assert_successful_response response
      assert_kind_of Exa::AnswerResult, response.result

      result = response.result
      assert result.success?
      refute_nil result.answer
      refute_empty result.answer
    end
  end

  def test_answer_returns_request_id
    vcr_cassette do
      response = answer_request.submit( @query )

      assert_successful_response response
      refute_nil response.result.request_id
    end
  end

  def test_answer_returns_citations
    vcr_cassette do
      response = answer_request.submit( @query )

      assert_successful_response response
      result = response.result
      refute_nil result.citations
      refute_empty result.citations

      first_citation = result.citations.first
      refute_nil first_citation.url
      refute_nil first_citation.title
    end
  end

  # with text option

  def test_answer_with_text_option
    vcr_cassette do
      options = Exa::AnswerOptions.build do
        text true
      end

      response = answer_request.submit( @query, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_nil result.answer
      refute_empty result.answer

      result.citations.each do | citation |
        refute_nil citation.text
        refute_empty citation.text
      end
    end
  end

  # module convenience method

  def test_module_answer_method
    vcr_cassette do
      Exa.api_key ENV[ 'EXA_API_KEY' ]

      response = Exa.answer( @query )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_nil result.answer
      refute_empty result.answer
    end
  end

  def test_module_answer_with_hash_options
    vcr_cassette do
      Exa.api_key ENV[ 'EXA_API_KEY' ]

      response = Exa.answer( @query, { text: true } )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_nil result.answer
    end
  end

end
