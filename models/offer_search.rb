class OfferSearch
  TAG_SEPARATOR = ','.freeze

  def initialize(text)
    @text = text.downcase
  end

  def matches?(job_offer)
    job_offer.title.downcase.include?(@text) || job_offer.tag_list.includes_in_a_row?(searched_tag_names)
  end

  private

  def searched_tag_names
    @text.split(TAG_SEPARATOR).map(&:strip)
  end
end
