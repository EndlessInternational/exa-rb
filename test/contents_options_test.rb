require_relative 'test_helper'

class ContentsOptionsTest < Minitest::Test

  def test_build_with_text
    options = Exa::ContentsOptions.build do
      text do
        max_characters 2000
      end
    end

    assert_equal 2000, options.to_h[ :text ][ :maxCharacters ]
  end

  def test_build_with_text_include_html_tags
    options = Exa::ContentsOptions.build do
      text do
        max_characters 1000
        include_html_tags true
      end
    end

    text = options.to_h[ :text ]
    assert_equal 1000, text[ :maxCharacters ]
    assert_equal true, text[ :includeHtmlTags ]
  end

  def test_build_with_highlights
    options = Exa::ContentsOptions.build do
      highlights do
        num_sentences 2
        highlights_per_url 3
      end
    end

    highlights = options.to_h[ :highlights ]
    assert_equal 2, highlights[ :numSentences ]
    assert_equal 3, highlights[ :highlightsPerUrl ]
  end

  def test_build_with_highlights_query
    options = Exa::ContentsOptions.build do
      highlights do
        num_sentences 3
        query 'focus on technical details'
      end
    end

    highlights = options.to_h[ :highlights ]
    assert_equal 3, highlights[ :numSentences ]
    assert_equal 'focus on technical details', highlights[ :query ]
  end

  def test_build_with_summary
    options = Exa::ContentsOptions.build do
      summary do
        query 'summarize the main concepts'
      end
    end

    assert_equal 'summarize the main concepts', options.to_h[ :summary ][ :query ]
  end

  def test_build_with_livecrawl_never
    options = Exa::ContentsOptions.build do
      livecrawl :never
    end

    assert_equal :never, options.to_h[ :livecrawl ]
  end

  def test_build_with_livecrawl_fallback
    options = Exa::ContentsOptions.build do
      livecrawl :fallback
    end

    assert_equal :fallback, options.to_h[ :livecrawl ]
  end

  def test_build_with_livecrawl_always
    options = Exa::ContentsOptions.build do
      livecrawl :always
      livecrawl_timeout 20000
    end

    assert_equal :always, options.to_h[ :livecrawl ]
    assert_equal 20000, options.to_h[ :livecrawlTimeout ]
  end

  def test_build_with_subpages
    options = Exa::ContentsOptions.build do
      subpages 5
      subpage_target 'documentation'
    end

    assert_equal 5, options.to_h[ :subpages ]
    assert_equal 'documentation', options.to_h[ :subpageTarget ]
  end

  def test_build_with_hash
    options = Exa::ContentsOptions.build( {
      text: { max_characters: 5000 },
      livecrawl: :fallback
    } )

    assert_equal 5000, options.to_h[ :text ][ :maxCharacters ]
    assert_equal :fallback, options.to_h[ :livecrawl ]
  end

  def test_build_with_multiple_options
    options = Exa::ContentsOptions.build do
      text do
        max_characters 3000
        include_html_tags false
      end
      highlights do
        num_sentences 2
        highlights_per_url 4
      end
      summary do
        query 'provide a brief overview'
      end
      livecrawl :fallback
    end

    assert_equal 3000, options.to_h[ :text ][ :maxCharacters ]
    assert_equal 2, options.to_h[ :highlights ][ :numSentences ]
    assert_equal 'provide a brief overview', options.to_h[ :summary ][ :query ]
    assert_equal :fallback, options.to_h[ :livecrawl ]
  end

  def test_build_with_extras_links
    options = Exa::ContentsOptions.build do
      extras do
        links 5
      end
    end

    assert_equal 5, options.to_h[ :extras ][ :links ]
  end

  def test_build_with_extras_image_links
    options = Exa::ContentsOptions.build do
      extras do
        image_links 3
      end
    end

    assert_equal 3, options.to_h[ :extras ][ :imageLinks ]
  end

  def test_build_with_extras_both_options
    options = Exa::ContentsOptions.build do
      extras do
        links 10
        image_links 5
      end
    end

    extras = options.to_h[ :extras ]
    assert_equal 10, extras[ :links ]
    assert_equal 5, extras[ :imageLinks ]
  end

  def test_build_with_extras_hash
    options = Exa::ContentsOptions.build( {
      extras: { links: 8, image_links: 4 }
    } )

    extras = options.to_h[ :extras ]
    assert_equal 8, extras[ :links ]
    assert_equal 4, extras[ :imageLinks ]
  end

end
