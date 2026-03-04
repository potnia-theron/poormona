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

  # TODO: only return requested keys
  def deconstruct_keys(keys)
    to_h
  end

  def to_h
    {error: error}
  end
end
