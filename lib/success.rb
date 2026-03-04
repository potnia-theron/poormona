class Success
  def initialize(payload)
    @payload = payload
  end

  attr_reader :payload

  def failure?
    false
  end

  def success?
    true
  end

  # TODO: only return requested keys
  def deconstruct_keys(keys)
    {payload: payload}
  end
end
