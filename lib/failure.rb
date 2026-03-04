class Failure
  DECONSTRUCTABLE_KEYS = [:error].freeze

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

  # https://alchemists.io/articles/ruby_pattern_matching#_classes
  def deconstruct_keys(keys)
    to_h.slice(*(keys ? DECONSTRUCTABLE_KEYS.intersection(keys) : DECONSTRUCTABLE_KEYS))
  end

  def to_h = {error:}
end
