class Tag
  MAX_CHARACTERS = 20

  attr_reader :name

  def initialize(name)
    normalized_name = name.strip.downcase
    raise TagTooManyCharactersError if normalized_name.length > MAX_CHARACTERS

    @name = normalized_name
  end
end
