class Tags
  attr_accessor :names

  def initialize(names = [])
    @names = names
  end

  def empty?
    @names.empty?
  end
end
