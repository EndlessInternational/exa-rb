require_relative 'test_helper'

class FindSimilarRequestTest < Minitest::Test

  def setup
    raise "An EXA_API_KEY must be defined in the environment." unless ENV[ 'EXA_API_KEY' ]
    @url = 'https://www.ruby-lang.org/en/'
  end

  def find_similar_request
    @find_similar_request ||= Exa::FindSimilarRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
  end

  # basic find similar

  def test_find_similar_with_no_options_returns_results
    vcr_cassette do
      response = find_similar_request.submit( @url )

      assert_kind_of Faraday::Response, response
      assert_successful_response response
      assert_kind_of Exa::FindSimilarResult, response.result

      result = response.result
      assert result.success?
      refute_nil result.results
      refute_empty result.results

      first_result = result.results.first
      refute_nil first_result.title
      refute_nil first_result.url
    end
  end

  def test_find_similar_returns_request_id
    vcr_cassette do
      response = find_similar_request.submit( @url )

      assert_successful_response response
      refute_nil response.result.request_id
    end
  end

  # num_results

  def test_find_similar_with_num_results
    vcr_cassette do
      options = Exa::FindSimilarOptions.build do
        num_results 5
      end

      response = find_similar_request.submit( @url, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      assert result.results.length <= 5
      refute_empty result.results
    end
  end

  # exclude_source_domain

  def test_find_similar_with_exclude_source_domain
    vcr_cassette do
      options = Exa::FindSimilarOptions.build do
        num_results 5
        exclude_source_domain true
      end

      response = find_similar_request.submit( @url, options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_match( /ruby-lang\.org/, item.url )
      end
    end
  end

  # contents with summary

  def test_find_similar_with_contents_summary
    vcr_cassette do
      options = Exa::FindSimilarOptions.build do
        num_results 3
        contents do
          summary { query 'describe the programming language' }
        end
      end

      response = find_similar_request.submit( @url, options )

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

  # contents with text

  def test_find_similar_with_contents_text
    vcr_cassette do
      options = Exa::FindSimilarOptions.build do
        num_results 2
        contents do
          text { max_characters 500 }
        end
      end

      response = find_similar_request.submit( @url, options )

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

  # module convenience method

  def test_module_find_similar_method
    vcr_cassette do
      Exa.api_key ENV[ 'EXA_API_KEY' ]

      response = Exa.find_similar( @url, { num_results: 3 } )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

end
