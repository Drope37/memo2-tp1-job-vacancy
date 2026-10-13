class OfferSearch
  def initialize(text)
    @text = text
  end

  def matches?(job_offer)
    job_offer.title.include?(@text) || job_offer.tag_list.has_tag?(@text.downcase)
  end
end
