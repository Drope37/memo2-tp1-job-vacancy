class Tags
  attr_accessor :names

  MAX_TAGS = 5

  def initialize(names = [])
    raise TooManyTagsError if names.length > MAX_TAGS

    @names = names
  end

  def empty?
    @names.empty?
  end
end
