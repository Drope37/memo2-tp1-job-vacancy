class UserDoubleRepository
  @storage = []

  class << self
    attr_accessor :storage
  end

  def save(user)
    user.id ||= self.class.storage.length + 1
    self.class.storage << user
    true
  end

  def exists_with_email?(email)
    self.class.storage.any? { |user| user.email == email }
  end

  def all
    self.class.storage
  end
end
