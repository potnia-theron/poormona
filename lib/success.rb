class Success
  DECONSTRUCTABLE_KEYS = [:payload].freeze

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

  # https://alchemists.io/articles/ruby_pattern_matching#_classes
  def deconstruct_keys(keys)
    to_h.slice(*(keys ? DECONSTRUCTABLE_KEYS.intersection(keys) : DECONSTRUCTABLE_KEYS))
  end

  def to_h = {payload:}
end
