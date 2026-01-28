require_relative 'test_helper'

class ResultForwardingTest < Minitest::Test

  def test_search_result_forwards_each
    result = Exa::SearchResult.new( results: mock_search_items )

    collected = []
    result.each { | item | collected << item.title }

    assert_equal [ 'Title 1', 'Title 2', 'Title 3' ], collected
  end

  def test_search_result_forwards_count
    result = Exa::SearchResult.new( results: mock_search_items )

    assert_equal 3, result.count
  end

  def test_search_result_forwards_size
    result = Exa::SearchResult.new( results: mock_search_items )

    assert_equal 3, result.size
  end

  def test_search_result_forwards_first
    result = Exa::SearchResult.new( results: mock_search_items )

    assert_equal 'Title 1', result.first.title
  end

  def test_search_result_forwards_last
    result = Exa::SearchResult.new( results: mock_search_items )

    assert_equal 'Title 3', result.last.title
  end

  def test_search_result_forwards_bracket_accessor
    result = Exa::SearchResult.new( results: mock_search_items )

    assert_equal 'Title 2', result[ 1 ].title
  end

  def test_search_result_forwards_empty
    empty_result = Exa::SearchResult.new( results: [] )
    result = Exa::SearchResult.new( results: mock_search_items )

    assert empty_result.empty?
    refute result.empty?
  end

  def test_search_result_includes_enumerable
    result = Exa::SearchResult.new( results: mock_search_items )

    urls = result.map( &:url )
    assert_equal [ 'https://example.com/1', 'https://example.com/2', 'https://example.com/3' ], urls
  end

  def test_contents_result_forwards_each
    result = Exa::ContentsResult.new( results: mock_contents_items )

    collected = []
    result.each { | item | collected << item.title }

    assert_equal [ 'Content 1', 'Content 2' ], collected
  end

  def test_contents_result_forwards_count
    result = Exa::ContentsResult.new( results: mock_contents_items )

    assert_equal 2, result.count
  end

  def test_contents_result_forwards_first
    result = Exa::ContentsResult.new( results: mock_contents_items )

    assert_equal 'Content 1', result.first.title
  end

  def test_find_similar_result_forwards_each
    result = Exa::FindSimilarResult.new( results: mock_find_similar_items )

    collected = []
    result.each { | item | collected << item.title }

    assert_equal [ 'Similar 1', 'Similar 2' ], collected
  end

  def test_find_similar_result_forwards_count
    result = Exa::FindSimilarResult.new( results: mock_find_similar_items )

    assert_equal 2, result.count
  end

  def test_find_similar_result_forwards_first
    result = Exa::FindSimilarResult.new( results: mock_find_similar_items )

    assert_equal 'Similar 1', result.first.title
  end

  private

  def mock_search_items
    [
      Exa::SearchResultItem.new( title: 'Title 1', url: 'https://example.com/1' ),
      Exa::SearchResultItem.new( title: 'Title 2', url: 'https://example.com/2' ),
      Exa::SearchResultItem.new( title: 'Title 3', url: 'https://example.com/3' )
    ]
  end

  def mock_contents_items
    [
      Exa::ContentsResultItem.new( title: 'Content 1', url: 'https://example.com/c1' ),
      Exa::ContentsResultItem.new( title: 'Content 2', url: 'https://example.com/c2' )
    ]
  end

  def mock_find_similar_items
    [
      Exa::FindSimilarResultItem.new( title: 'Similar 1', url: 'https://example.com/s1' ),
      Exa::FindSimilarResultItem.new( title: 'Similar 2', url: 'https://example.com/s2' )
    ]
  end

end
