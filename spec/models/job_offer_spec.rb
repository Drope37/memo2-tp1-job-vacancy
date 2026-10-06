require 'spec_helper'

describe JobOffer do
  describe 'valid?' do
    it 'should be invalid when title is blank' do
      check_validation(:title, "Title can't be blank") do
        described_class.new(location: 'a location')
      end
    end

    it 'should be valid when title is not blank' do
      job_offer = described_class.new(title: 'a title')
      expect(job_offer).to be_valid
    end
  end

  describe 'owned_by?' do
    it 'should be true when the user is the owner' do
      job_offer = described_class.new(title: 'a title', user_id: 1)
      user = User.new(name: 'Joe', email: 'joe@doe.com', crypted_password: 'secure_pwd')
      user.id = 1

      expect(job_offer.owned_by?(user)).to eq true
    end

    it 'should be false when the user is not the owner' do
      job_offer = described_class.new(title: 'a title', user_id: 1)
      user = User.new(name: 'Ana', email: 'ana@doe.com', crypted_password: 'secure_pwd')
      user.id = 2

      expect(job_offer.owned_by?(user)).to eq false
    end
  end

  describe 'tags' do
    it 'should be empty if no tags are provided' do
      job_offer = described_class.new(title: 'a title')
      expect(job_offer.tag_list.empty?).to be true
    end

    it 'should add the tags provided to the job offer' do
      tag_list = TagList.new(%w[ruby python])
      job_offer = described_class.new({ title: 'a title' }, tag_list)
      expect(job_offer.tag_list).to eq tag_list
    end
  end

  describe 'update_attributes' do
    let(:tag_list) { TagList.new(%w[ruby python]) }
    let(:job_offer) do
      described_class.new({ title: 'a title', location: 'a location', description: 'a description' }, tag_list)
    end

    it 'should update the attributes of the job offer' do
      job_offer.update_attributes(title: 'new title', location: 'new location', description: 'new description',
                                  tag_list:)

      expect(job_offer.title).to eq('new title')
      expect(job_offer.location).to eq('new location')
      expect(job_offer.description).to eq('new description')
    end
  end
end
