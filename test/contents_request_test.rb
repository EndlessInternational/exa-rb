require_relative 'test_helper'

class ContentsRequestTest < Minitest::Test

  def setup
    raise "An EXA_API_KEY must be defined in the environment." unless ENV[ 'EXA_API_KEY' ]
    @urls = [
      'https://www.ruby-lang.org/en/',
      'https://rubygems.org/'
    ]
  end

  def contents_request
    @contents_request ||= Exa::ContentsRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
  end

  # basic contents

  def test_contents_with_no_options_returns_results
    vcr_cassette do
      response = contents_request.submit( @urls )

      assert_kind_of Faraday::Response, response
      assert_successful_response response
      assert_kind_of Exa::ContentsResult, response.result

      result = response.result
      assert result.success?
      refute_nil result.results
      refute_empty result.results
    end
  end

  def test_contents_returns_request_id
    vcr_cassette do
      response = contents_request.submit( @urls )

      assert_successful_response response
      refute_nil response.result.request_id
    end
  end

  def test_contents_with_single_url
    vcr_cassette do
      response = contents_request.submit( 'https://www.ruby-lang.org/en/' )

      assert_successful_response response
      result = response.result
      assert result.success?
      assert_equal 1, result.results.length
    end
  end

  # text

  def test_contents_with_text
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        text { max_characters 1000 }
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_nil item.text
        refute_empty item.text
      end
    end
  end

  def test_contents_with_text_no_limit
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        text {}
      end

      response = contents_request.submit( [ 'https://www.ruby-lang.org/en/' ], options )

      assert_successful_response response
      result = response.result
      assert result.success?

      first_result = result.results.first
      refute_nil first_result.text
      refute_empty first_result.text
    end
  end

  # highlights

  def test_contents_with_highlights
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        highlights do
          num_sentences 2
          highlights_per_url 3
        end
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_nil item.highlights
      end
    end
  end

  def test_contents_with_highlights_query
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        highlights do
          num_sentences 3
          query 'programming language features'
        end
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
    end
  end

  # summary

  def test_contents_with_summary
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        summary { query 'describe the main purpose' }
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_nil item.summary
        refute_empty item.summary
      end
    end
  end

  # combined options

  def test_contents_with_text_and_summary
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        text { max_characters 500 }
        summary { query 'brief summary' }
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_nil item.text
        refute_nil item.summary
      end
    end
  end

  # livecrawl

  def test_contents_with_livecrawl_fallback
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        text { max_characters 500 }
        livecrawl :fallback
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result
      assert result.success?
    end
  end

  # module convenience method

  def test_module_contents_method
    vcr_cassette do
      Exa.api_key ENV[ 'EXA_API_KEY' ]

      response = Exa.contents( @urls, { text: { max_characters: 500 } } )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

  # result accessors

  def test_contents_result_has_expected_accessors
    vcr_cassette do
      options = Exa::ContentsOptions.build do
        text { max_characters 500 }
      end

      response = contents_request.submit( @urls, options )

      assert_successful_response response
      result = response.result

      first_result = result.results.first
      refute_nil first_result.url
      refute_nil first_result.title
    end
  end

end
