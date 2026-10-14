class JobOfferRepository < BaseRepository
  self.table_name = :job_offers
  self.model_class = 'JobOffer'

  def all_active
    load_collection dataset.where(is_active: true)
  end

  def find_by_owner(user)
    load_collection dataset.where(user_id: user.id)
  end

  def deactivate_old_offers
    all_active.each do |offer|
      if offer.old_offer?
        offer.deactivate
        update(offer)
      end
    end
  end

  def search_by_title(title)
    load_collection dataset.where(Sequel.like(:title, "%#{title}%"))
  end

  def save(offer)
    DB.transaction do
      saved = super
      persist_tags(offer) if saved
      saved
    end
  end

  def count_created_by(owner:, since:)
    dataset.where(user_id: owner.id).where(Sequel[:created_on] >= since).count
  end

  def count_active_by(owner:)
    dataset.where(user_id: owner.id).where(is_active: true).count
  end

  def count_by(owner:)
    dataset.where(user_id: owner.id).count
  end

  protected

  def load_object(a_record)
    job_offer = super
    # TODO: Eager load user to avoid N+1 queries
    user = UserRepository.new.find(job_offer.user_id)
    job_offer.owner = user

    tag_names = DB[:job_offer_tags]
                .where(job_offer_id: job_offer.id)
                .order(:id)
                .select_map(:tag)
    job_offer.tag_list = TagList.new(tag_names)
    job_offer
  end

  def persist_tags(offer)
    DB[:job_offer_tags].where(job_offer_id: offer.id).delete
    offer.tag_list.tags.each do |tag|
      DB[:job_offer_tags].insert(job_offer_id: offer.id, tag: tag.name)
    end
  end

  def changeset(offer)
    {
      title: offer.title,
      location: offer.location,
      description: offer.description,
      is_active: offer.is_active,
      user_id: offer.owner&.id || offer.user_id
    }
  end
end
