require_relative 'test_helper'

class AnswerOptionsTest < Minitest::Test

  def test_build_with_text
    options = Exa::AnswerOptions.build do
      text true
    end

    assert_equal true, options.to_h[ :text ]
  end

  def test_build_with_text_false
    options = Exa::AnswerOptions.build do
      text false
    end

    assert_equal false, options.to_h[ :text ]
  end

  def test_build_with_stream
    options = Exa::AnswerOptions.build do
      stream true
    end

    assert_equal true, options.to_h[ :stream ]
  end

  def test_build_with_stream_false
    options = Exa::AnswerOptions.build do
      stream false
    end

    assert_equal false, options.to_h[ :stream ]
  end

  def test_build_with_hash
    options = Exa::AnswerOptions.build( {
      text: true,
      stream: false
    } )

    assert_equal true, options.to_h[ :text ]
    assert_equal false, options.to_h[ :stream ]
  end

  def test_build_with_multiple_options
    options = Exa::AnswerOptions.build do
      text true
      stream true
    end

    assert_equal true, options.to_h[ :text ]
    assert_equal true, options.to_h[ :stream ]
  end

end
