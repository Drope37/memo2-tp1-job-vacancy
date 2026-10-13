class JobOfferDoubleRepository
  @storage = []

  class << self
    attr_accessor :storage
  end

  def find(id)
    self.class.storage.find { |job_offer| job_offer.id == id } || raise(InexistentOfferError)
  end

  def save(job_offer)
    job_offer.id = self.class.storage.length + 1
    self.class.storage << job_offer
    true
  end

  def all_active
    self.class.storage.select(&:is_active)
  end

  def count_created_by(owner:, since:)
    self.class.storage.count { |offer| offer.owner.id == owner.id && offer.created_on >= since }
  end

  def destroy(job_offer)
    self.class.storage.reject! { |offer| offer.id == job_offer.id }
    true
  end

  def search_by_title(title)
    self.class.storage.select { |offer| offer.title.downcase.include?(title.downcase) }
  end

  def count_active_by(owner:)
    self.class.storage.count { |offer| offer.owned_by?(owner) && offer.is_active }
  end

  def count_by(owner:)
    self.class.storage.count { |offer| offer.owned_by?(owner) }
  end
end
