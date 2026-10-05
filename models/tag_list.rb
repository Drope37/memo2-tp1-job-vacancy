require_relative 'tag'

class TagList
  attr_accessor :tags

  MAX_TAGS = 5

  def initialize(tag_names = [])
    tag_names = tag_names.uniq(&:downcase)
    raise TooManyTagsError if tag_names.length > MAX_TAGS

    @tags = []
    tag_names.each do |tag_name|
      @tags << Tag.new(tag_name)
    end
  end

  def empty?
    @tags.empty?
  end
end
