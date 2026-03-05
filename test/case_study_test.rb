require "test_helper"

class CaseStudyTest < Minitest::Test
  def test_success
    result = Success.new("hurray!")

    value = case result
    in Success[payload: payload]
      payload
    in Failure[error: error]
      error
    else
      raise "shoult not happen"
    end

    assert_equal "hurray!", value
  end

  def test_failure
    result = Failure.new("bad evil")

    value = case result
    in Success[payload: payload]
      payload
    in Failure[error: error]
      error
    else
      raise "shoult not happen"
    end

    assert_equal "bad evil", value
  end

  def test_fatal
    assert_raises do
      case "What's this?"
      in Success[payload: payload]
        payload
      in Failure[error: error]
        error
      else
        raise "shoult not happen"
      end
    end
  end
end
