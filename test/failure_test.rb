require "test_helper"

class FailureTestSubclass < Failure; end

class FailureTest < Minitest::Test
  def test_failure?
    result = Failure.new("bad error")
    assert result.failure?
    refute result.success?

    failure = case result
    in Failure[error: error] then
      true
    else false
    end
    assert failure
    assert_equal "bad error", error
  end

  def test_subclass_failure?
    result = FailureTestSubclass.new("bad error")
    assert result.failure?

    failure = case result
    in Failure[error: error] then
      true
    else false
    end
    assert failure
    assert_equal "bad error", error
  end
end
