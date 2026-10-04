class Tag
  MAX_CHARACTERS = 20

  attr_reader :name

  def initialize(name)
    raise TagTooManyCharactersError if name.length > MAX_CHARACTERS

    @name = name.downcase
  end
end
