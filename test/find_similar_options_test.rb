require_relative 'test_helper'

class FindSimilarOptionsTest < Minitest::Test

  def test_build_with_num_results
    options = Exa::FindSimilarOptions.build do
      num_results 10
    end

    assert_equal 10, options.to_h[ :numResults ]
  end

  def test_build_with_exclude_source_domain
    options = Exa::FindSimilarOptions.build do
      exclude_source_domain true
    end

    assert_equal true, options.to_h[ :excludeSourceDomain ]
  end

  def test_build_with_include_domains
    options = Exa::FindSimilarOptions.build do
      include_domains [ 'github.com', 'gitlab.com' ]
    end

    assert_equal [ 'github.com', 'gitlab.com' ], options.to_h[ :includeDomains ]
  end

  def test_build_with_exclude_domains
    options = Exa::FindSimilarOptions.build do
      exclude_domains [ 'example.com' ]
    end

    assert_equal [ 'example.com' ], options.to_h[ :excludeDomains ]
  end

  def test_build_with_date_filters
    options = Exa::FindSimilarOptions.build do
      start_published_date '2024-01-01T00:00:00Z'
      end_published_date '2024-12-31T23:59:59Z'
    end

    assert_equal '2024-01-01T00:00:00Z', options.to_h[ :startPublishedDate ]
    assert_equal '2024-12-31T23:59:59Z', options.to_h[ :endPublishedDate ]
  end

  def test_build_with_contents_text
    options = Exa::FindSimilarOptions.build do
      contents do
        text do
          max_characters 1000
        end
      end
    end

    assert_equal 1000, options.to_h[ :contents ][ :text ][ :maxCharacters ]
  end

  def test_build_with_contents_summary
    options = Exa::FindSimilarOptions.build do
      contents do
        summary do
          query 'summarize the content'
        end
      end
    end

    assert_equal 'summarize the content', options.to_h[ :contents ][ :summary ][ :query ]
  end

  def test_build_with_hash
    options = Exa::FindSimilarOptions.build( {
      num_results: 5,
      exclude_source_domain: true
    } )

    assert_equal 5, options.to_h[ :numResults ]
    assert_equal true, options.to_h[ :excludeSourceDomain ]
  end

  def test_build_with_multiple_options
    options = Exa::FindSimilarOptions.build do
      num_results 10
      exclude_source_domain true
      exclude_domains [ 'spam.com' ]
      contents do
        summary { query 'brief summary' }
      end
    end

    assert_equal 10, options.to_h[ :numResults ]
    assert_equal true, options.to_h[ :excludeSourceDomain ]
    assert_equal [ 'spam.com' ], options.to_h[ :excludeDomains ]
    assert_equal 'brief summary', options.to_h[ :contents ][ :summary ][ :query ]
  end

end
