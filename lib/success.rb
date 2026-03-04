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
end
