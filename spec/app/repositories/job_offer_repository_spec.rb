require 'integration_spec_helper'

describe JobOfferRepository do
  let(:repository) { described_class.new }

  let(:owner) do
    user = User.new(name: 'Joe', email: 'joe@doe.com', crypted_password: 'secure_pwd')
    UserRepository.new.save(user)
    user
  end

  describe 'deactive_old_offers' do
    let!(:today_offer) do
      today_offer = JobOffer.new(title: 'a title',
                                 updated_on: Date.today,
                                 is_active: true,
                                 user_id: owner.id)
      repository.save(today_offer)
      today_offer
    end

    let!(:thirty_day_offer) do
      thirty_day_offer = JobOffer.new(title: 'a title',
                                      updated_on: Date.today - 45,
                                      is_active: true,
                                      user_id: owner.id)
      repository.save(thirty_day_offer)
      thirty_day_offer
    end

    it 'should deactivate offers updated 45 days ago' do
      repository.deactivate_old_offers

      updated_offer = repository.find(thirty_day_offer.id)
      expect(updated_offer.is_active).to eq false
    end

    it 'should not deactivate offers created today' do
      repository.deactivate_old_offers

      not_updated_offer = repository.find(today_offer.id)
      expect(not_updated_offer.is_active).to eq true
    end
  end

  it 'should persist tags when saving a job offer' do
    tag_list = TagList.new(%w[ruby java python])
    job_offer = JobOffer.new({ title: 'a title', updated_on: Date.today, is_active: true, user_id: owner.id }, tag_list)
    repository.save(job_offer)
    saved_offer = repository.find(job_offer.id)
    expect(saved_offer.tag_list.tags.map(&:name)).to match_array(%w[ruby java python])
  end

  it 'should keep the order of the tags when loading a job offer' do
    tag_list = TagList.new(%w[ruby java python])
    job_offer = JobOffer.new({ title: 'a title', is_active: true, user_id: owner.id }, tag_list)
    repository.save(job_offer)

    saved_offer = repository.find(job_offer.id)

    expect(saved_offer.tag_list.tags.map(&:name)).to eq %w[ruby java python]
  end

  describe 'count_created_by' do
    def save_offer(created_on:, user: owner)
      repository.save(JobOffer.new(title: 'a title', created_on:, user_id: user.id))
    end

    it 'should count the offers created by an owner since a date' do
      save_offer(created_on: Date.new(2026, 9, 30))
      save_offer(created_on: Date.new(2026, 10, 1))
      save_offer(created_on: Date.new(2026, 10, 15))

      expect(repository.count_created_by(owner:, since: Date.new(2026, 10, 1))).to eq 2
    end

    it 'should not count the offers of other owners' do
      other = User.new(name: 'Jane', email: 'jane@doe.com', crypted_password: 'secure_pwd')
      UserRepository.new.save(other)
      save_offer(created_on: Date.new(2026, 10, 15), user: other)

      expect(repository.count_created_by(owner:, since: Date.new(2026, 10, 1))).to eq 0
    end
  end

  it 'should keep the creation date when an offer is updated' do
    offer = JobOffer.new(title: 'a title', created_on: Date.new(2026, 10, 15), user_id: owner.id)
    repository.save(offer)

    repository.save(JobOffer.new(id: offer.id, title: 'a new title', user_id: owner.id))

    expect(repository.find(offer.id).created_on).to eq Date.new(2026, 10, 15)
  end

  describe 'count_active_by' do
    def save_offer(is_active:, user: owner)
      repository.save(JobOffer.new(title: 'a title', is_active:, user_id: user.id))
    end

    it 'should count the active offers of an owner' do
      save_offer(is_active: true)
      save_offer(is_active: false)
      save_offer(is_active: true)

      expect(repository.count_active_by(owner:)).to eq 2
    end

    it 'should not count the offers of other owners' do
      other = User.new(name: 'Jane', email: 'jane@doe.com', crypted_password: 'secure_pwd')
      UserRepository.new.save(other)
      save_offer(is_active: true, user: other)

      expect(repository.count_active_by(owner:)).to eq 0
    end
  end

  describe 'count_by' do
    def save_offer(is_active:, user: owner)
      repository.save(JobOffer.new(title: 'a title', is_active:, user_id: user.id))
    end

    it 'should count all the offers of an owner, active or not' do
      save_offer(is_active: true)
      save_offer(is_active: false)

      expect(repository.count_by(owner:)).to eq 2
    end

    it 'should not count the offers of other owners' do
      other = User.new(name: 'Jane', email: 'jane@doe.com', crypted_password: 'secure_pwd')
      UserRepository.new.save(other)
      save_offer(is_active: true, user: other)

      expect(repository.count_by(owner:)).to eq 0
    end
  end
end
