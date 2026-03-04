class Failure
  def initialize(error)
    @error = error
  end

  attr_reader :error

  def failure?
    true
  end

  def success?
    false
  end

  def ===(other)
    other.is_a?(Failure)
  end
end
