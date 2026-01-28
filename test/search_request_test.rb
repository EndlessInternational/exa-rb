require_relative 'test_helper'

class SearchRequestTest < Minitest::Test

  def setup
    raise "An EXA_API_KEY must be defined in the environment." unless ENV[ 'EXA_API_KEY' ]
  end

  def search_request
    @search_request ||= Exa::SearchRequest.new( api_key: ENV[ 'EXA_API_KEY' ] )
  end

  # basic search

  def test_search_with_no_options_returns_results
    vcr_cassette do
      response = search_request.submit( 'ruby programming language' )

      assert_kind_of Faraday::Response, response
      assert_successful_response response
      assert_kind_of Exa::SearchResult, response.result

      result = response.result
      assert result.success?
      refute_nil result.results
      refute_empty result.results

      first_result = result.results.first
      refute_nil first_result.title
      refute_nil first_result.url
    end
  end

  def test_search_returns_request_id
    vcr_cassette do
      response = search_request.submit( 'ruby programming' )

      assert_successful_response response
      refute_nil response.result.request_id
    end
  end

  # num_results

  def test_search_with_num_results
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 5
      end

      response = search_request.submit( 'ruby web frameworks', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      assert_equal 5, result.results.length
    end
  end

  # type

  def test_search_with_neural_type
    vcr_cassette do
      options = Exa::SearchOptions.build do
        type :neural
        num_results 3
      end

      response = search_request.submit( 'best practices for API design', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

  def test_search_with_keyword_type
    vcr_cassette do
      options = Exa::SearchOptions.build do
        type :keyword
        num_results 3
      end

      response = search_request.submit( 'ruby gem development', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

  # include_domains

  def test_search_with_include_domains
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 5
        include_domains [ 'github.com' ]
      end

      response = search_request.submit( 'ruby', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        assert_match( /github\.com/, item.url )
      end
    end
  end

  # contents with text

  def test_search_with_contents_text
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 2
        contents do
          text { max_characters 500 }
        end
      end

      response = search_request.submit( 'ruby programming', options )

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

  # contents with highlights

  def test_search_with_contents_highlights
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 2
        contents do
          highlights do
            num_sentences 2
            highlights_per_url 3
          end
        end
      end

      response = search_request.submit( 'ruby metaprogramming', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results

      result.results.each do | item |
        refute_nil item.highlights
      end
    end
  end

  # contents with summary

  def test_search_with_contents_summary
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 2
        contents do
          summary { query 'summarize the content' }
        end
      end

      response = search_request.submit( 'ruby design patterns', options )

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

  # contents with multiple options

  def test_search_with_contents_text_and_summary
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 2
        contents do
          text { max_characters 1000 }
          summary { query 'brief overview' }
        end
      end

      response = search_request.submit( 'ruby testing frameworks', options )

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

  # category

  def test_search_with_category
    vcr_cassette do
      options = Exa::SearchOptions.build do
        num_results 3
        category :github
      end

      response = search_request.submit( 'ruby http client', options )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

  # module convenience method

  def test_module_search_method
    vcr_cassette do
      Exa.api_key ENV[ 'EXA_API_KEY' ]

      response = Exa.search( 'ruby gems', { num_results: 3 } )

      assert_successful_response response
      result = response.result
      assert result.success?
      refute_empty result.results
    end
  end

end
