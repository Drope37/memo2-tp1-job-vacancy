class OfferSearch
  def initialize(text)
    @text = text.downcase
  end

  def matches?(job_offer)
    job_offer.title.downcase.include?(@text) || job_offer.tag_list.has_tag?(@text)
  end
end
