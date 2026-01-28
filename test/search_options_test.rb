require_relative 'test_helper'

class SearchOptionsTest < Minitest::Test

  def test_build_with_type
    options = Exa::SearchOptions.build do
      type :neural
    end

    assert_equal :neural, options.to_h[ :type ]
  end

  def test_build_with_num_results
    options = Exa::SearchOptions.build do
      num_results 20
    end

    assert_equal 20, options.to_h[ :numResults ]
  end

  def test_build_with_category
    options = Exa::SearchOptions.build do
      category :research_paper
    end

    assert_equal :research_paper, options.to_h[ :category ]
  end

  def test_build_with_use_autoprompt
    options = Exa::SearchOptions.build do
      use_autoprompt true
    end

    assert_equal true, options.to_h[ :useAutoprompt ]
  end

  def test_build_with_include_domains
    options = Exa::SearchOptions.build do
      include_domains [ 'github.com', 'stackoverflow.com' ]
    end

    assert_equal [ 'github.com', 'stackoverflow.com' ], options.to_h[ :includeDomains ]
  end

  def test_build_with_exclude_domains
    options = Exa::SearchOptions.build do
      exclude_domains [ 'pinterest.com' ]
    end

    assert_equal [ 'pinterest.com' ], options.to_h[ :excludeDomains ]
  end

  def test_build_with_date_filters
    options = Exa::SearchOptions.build do
      start_published_date '2024-01-01T00:00:00Z'
      end_published_date '2024-12-31T23:59:59Z'
    end

    assert_equal '2024-01-01T00:00:00Z', options.to_h[ :startPublishedDate ]
    assert_equal '2024-12-31T23:59:59Z', options.to_h[ :endPublishedDate ]
  end

  def test_build_with_text_filters
    options = Exa::SearchOptions.build do
      include_text [ 'Ruby' ]
      exclude_text [ 'Python' ]
    end

    assert_equal [ 'Ruby' ], options.to_h[ :includeText ]
    assert_equal [ 'Python' ], options.to_h[ :excludeText ]
  end

  def test_build_with_contents_text
    options = Exa::SearchOptions.build do
      contents do
        text do
          max_characters 1000
          include_html_tags false
        end
      end
    end

    contents = options.to_h[ :contents ]
    assert_equal 1000, contents[ :text ][ :maxCharacters ]
    assert_equal false, contents[ :text ][ :includeHtmlTags ]
  end

  def test_build_with_contents_highlights
    options = Exa::SearchOptions.build do
      contents do
        highlights do
          num_sentences 3
          highlights_per_url 5
          query 'focus on examples'
        end
      end
    end

    highlights = options.to_h[ :contents ][ :highlights ]
    assert_equal 3, highlights[ :numSentences ]
    assert_equal 5, highlights[ :highlightsPerUrl ]
    assert_equal 'focus on examples', highlights[ :query ]
  end

  def test_build_with_contents_summary
    options = Exa::SearchOptions.build do
      contents do
        summary do
          query 'summarize the key points'
        end
      end
    end

    summary = options.to_h[ :contents ][ :summary ]
    assert_equal 'summarize the key points', summary[ :query ]
  end

  def test_build_with_contents_livecrawl
    options = Exa::SearchOptions.build do
      contents do
        livecrawl :always
        livecrawl_timeout 15000
      end
    end

    contents = options.to_h[ :contents ]
    assert_equal :always, contents[ :livecrawl ]
    assert_equal 15000, contents[ :livecrawlTimeout ]
  end

  def test_build_with_hash
    options = Exa::SearchOptions.build( {
      num_results: 10,
      type: :neural,
      include_domains: [ 'example.com' ]
    } )

    assert_equal 10, options.to_h[ :numResults ]
    assert_equal :neural, options.to_h[ :type ]
    assert_equal [ 'example.com' ], options.to_h[ :includeDomains ]
  end

  def test_build_with_multiple_options
    options = Exa::SearchOptions.build do
      type :neural
      num_results 15
      category :news
      include_domains [ 'reuters.com', 'bbc.com' ]
      contents do
        summary { query 'summarize the news' }
      end
    end

    assert_equal :neural, options.to_h[ :type ]
    assert_equal 15, options.to_h[ :numResults ]
    assert_equal :news, options.to_h[ :category ]
    assert_equal [ 'reuters.com', 'bbc.com' ], options.to_h[ :includeDomains ]
    assert_equal 'summarize the news', options.to_h[ :contents ][ :summary ][ :query ]
  end

end
