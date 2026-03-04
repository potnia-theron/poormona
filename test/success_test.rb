require "test_helper"

class SuccessTestSubclass < Success; end

class SuccessTest < Minitest::Test
  def test_success
    result = Success.new("big payload")
    assert result.success?
    refute result.failure?

    success = case result
    in Success[payload: payload] then true
    else false
    end
    assert success
    assert_equal "big payload", payload
  end

  def test_subclass_success
    result = SuccessTestSubclass.new("payload")
    assert result.success?

    success = case result
    in Success then true
    else false
    end
    assert success
  end
end
