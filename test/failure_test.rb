require "test_helper"

class FailureTestSubclass < Failure; end

class FailureTest < Minitest::Test
  def test_failure?
    result = Failure.new("payload")
    assert result.failure?
    refute result.success?

    failure = case result
    in Failure then true
    else false
    end
    assert failure
  end

  def test_subclass_failure?
    result = FailureTestSubclass.new("payload")
    assert result.failure?

    failure = case result
    in Failure then true
    else false
    end
    assert failure
  end
end
