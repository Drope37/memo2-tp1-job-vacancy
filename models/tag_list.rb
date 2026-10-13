require_relative 'tag'

class TagList
  attr_accessor :tags

  MAX_TAGS = 5

  def initialize(tag_names = [])
    @tags = tag_names.map { |tag_name| Tag.new(tag_name) }
                     .reject { |tag| tag.name.empty? }
                     .uniq(&:name)
    raise TooManyTagsError if @tags.length > MAX_TAGS
  end

  def empty?
    @tags.empty?
  end

  def has_tag?(tag_name)
    @tags.any? { |tag| tag.name == tag_name }
  end

  def includes_in_a_row?(tag_names)
    return false if tag_names.empty?

    names.each_cons(tag_names.length).include?(tag_names)
  end

  private

  def names
    @tags.map(&:name)
  end
end
