class Tags

  attr_reader :names
    
  def initialize(names=[])
    @names = names
  end

  def empty?
    @names.empty?
  end
end