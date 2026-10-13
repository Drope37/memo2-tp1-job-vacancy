require 'spec_helper'
require_relative '../../models/job_board'
require_relative '../doubles/job_offer_double_repository'
require_relative '../doubles/user_double_repository'
require_relative '../doubles/job_application_double_repository'
require_relative '../doubles/clock_double_repository'

describe JobBoard do
  let(:clock_repository) { ClockDoubleRepository.new }

  let(:job_board) do
    described_class.new(job_offer_repository: JobOfferDoubleRepository.new,
                        job_application_repository: JobApplicationDoubleRepository.new,
                        clock_repository:,
                        user_repository: UserDoubleRepository.new)
  end

  let(:owner) do
    user = User.new(name: 'Joe', email: 'joe@doe.com', crypted_password: 'secure_pwd')
    UserDoubleRepository.new.save(user)
    user.id = 1
    user
  end

  let(:job_offer) do
    offer = JobOffer.new(title: 'a title', user_id: owner.id)
    JobOfferDoubleRepository.new.save(offer)
    offer
  end

  def other_job_offer
    offer = JobOffer.new(title: 'another title', user_id: owner.id)
    JobOfferDoubleRepository.new.save(offer)
    offer
  end

  def other_owner
    user = User.new(name: 'Joe', email: 'joe@doe.com', crypted_password: 'secure_pwd')
    UserDoubleRepository.new.save(user)
    user.id = 2
    user
  end

  describe 'valid?' do
    before(:each) do
      allow(JobVacancy::App).to receive(:deliver)
    end

    let(:applicant_params) do
      {
        applicant_data: { email: 'juan@perez.com', name: 'juan', surname: 'perez', birth_date: '1998-10-21',
                          linkedin_profile_url: '' }, offer_id: job_offer.id
      }
    end

    it 'I can apply to a job' do
      job_board.apply_to_offer(**applicant_params)
      expect(job_board.already_applied?(email: 'juan@perez.com', offer: job_offer)).to eq true
    end

    it 'notifies the offerer with the applicant contact info' do
      expect(JobVacancy::App).to receive(:deliver)
        .with(:notification, :contact_info_email, having_attributes(applicant_email: 'juan@perez.com'))
      job_board.apply_to_offer(**applicant_params)
    end

    it 'raises/rejects when the email already applied to that offer' do
      job_board.apply_to_offer(**applicant_params)
      expect do
        job_board.apply_to_offer(**applicant_params)
      end.to raise_error(DuplicatedApplicationError)
    end

    it 'does not persist an invalid application' do
      applicant_params[:applicant_data][:name] = ''
      expect do
        job_board.apply_to_offer(**applicant_params)
      end.to raise_error(ActiveModel::ValidationError)
      expect(job_board.already_applied?(email: 'juan@perez.com', offer: job_offer)).to eq false
    end

    it 'returns false when the email never applied' do
      expect(job_board.already_applied?(email: 'nunca@aplico.com', offer: job_offer)).to eq false
    end

    it 'allows applying to a different offer with the same email' do
      job_board.apply_to_offer(**applicant_params)
      applicant_params[:offer_id] = other_job_offer.id
      expect do
        job_board.apply_to_offer(**applicant_params)
      end.not_to raise_error
    end

    it 'should raise an error when a minor applies to a job' do
      applicant_params[:applicant_data][:birth_date] = '2025-10-10'
      clock_repository.set(Date.new(2026, 11, 13))
      expect do
        job_board.apply_to_offer(**applicant_params)
      end.to raise_error(AgeRestrictionApplicationError)
    end

    it 'should receive an empty list if there are not any applicants for a job' do
      expect(job_board.get_job_applicants(offer_id: job_offer.id, user: owner)).to eq []
    end

    it 'should receive a list with the applicant who applied for the job' do
      job_board.apply_to_offer(**applicant_params)
      applicants = job_board.get_job_applicants(offer_id: job_offer.id, user: owner)
      expect(applicants.map(&:email)).to eq(['juan@perez.com'])
    end

    it 'should receive a list of the applicants who actually applied for the job' do
      job_board.apply_to_offer(**applicant_params)
      applicant_params[:applicant_data][:email] = 'jose@nandez.com'
      job_board.apply_to_offer(**applicant_params)
      applicants = job_board.get_job_applicants(offer_id: job_offer.id, user: owner)
      expect(applicants.map(&:email)).to eq(%w[juan@perez.com jose@nandez.com])
    end

    it 'Should receive an error if i try to get the applicants list of an inexistent offer' do
      expect do
        job_board.get_job_applicants(offer_id: 99, user: owner)
      end.to raise_error(InexistentOfferError)
    end

    it 'Should receive an error if i try to get the applicants list of another owner' do
      job_board.apply_to_offer(**applicant_params)
      expect do
        job_board.get_job_applicants(offer_id: job_offer.id, user: other_owner)
      end.to raise_error(UnauthorizedOfferAccessError)
    end
  end

  describe 'find_offer_for_edit' do
    it 'returns the offer when the current user is its owner' do
      expect(job_board.find_offer_for_edit(offer_id: job_offer.id, user: owner)).to eq(job_offer)
    end

    it 'raises an error when the current user is not the owner' do
      expect do
        job_board.find_offer_for_edit(offer_id: job_offer.id, user: other_owner)
      end.to raise_error(UnauthorizedOfferAccessError)
    end

    it 'raises an error when the offer does not exist' do
      expect do
        job_board.find_offer_for_edit(offer_id: 99, user: owner)
      end.to raise_error(InexistentOfferError)
    end
  end

  describe 'find_offer_for_apply' do
    it 'returns the offer regardless of who is asking' do
      expect(job_board.find_offer_for_apply(offer_id: job_offer.id)).to eq(job_offer)
    end

    it 'raises an error when the offer does not exist' do
      expect do
        job_board.find_offer_for_apply(offer_id: 99)
      end.to raise_error(InexistentOfferError)
    end
  end

  describe 'remove_offer' do
    before(:each) do
      allow(JobVacancy::App).to receive(:deliver)
    end

    let(:applicant_params) do
      {
        applicant_data: { email: 'juan@perez.com', name: 'juan', surname: 'perez', birth_date: '1998-10-21',
                          linkedin_profile_url: '' }, offer_id: job_offer.id
      }
    end

    it 'removes the offer when the current user is its owner' do
      job_board.remove_offer(offer_id: job_offer.id, user: owner)
      expect do
        job_board.find_offer_for_apply(offer_id: job_offer.id)
      end.to raise_error(InexistentOfferError)
    end

    it 'also removes the applications submitted to that offer' do
      job_board.apply_to_offer(**applicant_params)
      job_board.remove_offer(offer_id: job_offer.id, user: owner)
      remaining = JobApplicationDoubleRepository.storage.select { |a| a.job_offer_id == job_offer.id }
      expect(remaining).to be_empty
    end

    it 'raises an error when the current user is not the owner' do
      expect do
        job_board.remove_offer(offer_id: job_offer.id, user: other_owner)
      end.to raise_error(UnauthorizedOfferAccessError)
    end

    it 'raises an error when the offer does not exist' do
      expect do
        job_board.remove_offer(offer_id: 99, user: owner)
      end.to raise_error(InexistentOfferError)
    end
  end

  describe 'register' do
    before(:each) do
      UserDoubleRepository.storage = []
    end

    it 'should register a user whose email is not registered' do
      job_board.register(name: 'John', email: 'john@doe.com', password: 'Password!', plan: 'Free')

      expect(UserDoubleRepository.new.exists_with_email?('john@doe.com')).to eq true
    end

    it 'should reject a user whose email is already registered' do
      job_board.register(name: 'John', email: 'john@doe.com', password: 'Password!', plan: 'Free')

      expect do
        job_board.register(name: 'John', email: 'john@doe.com', password: 'Password!',
                           plan: 'Free')
      end.to raise_error(DuplicatedEmailError)
    end

    it 'should reject a user whose email is registered with a different case' do
      job_board.register(name: 'John', email: 'john@doe.com', password: 'Password!', plan: 'Free')

      expect do
        job_board.register(name: 'John', email: 'JOHN@doe.com', password: 'Password!',
                           plan: 'Free')
      end.to raise_error(DuplicatedEmailError)
    end

    it 'should reject an oper source user whose email is not a .org email' do
      expect do
        job_board.register(name: 'Test', email: 'test@test.com', password: 'Password!',
                           plan: 'Open Source')
      end.to raise_error(OrgEmailRequiredError)
    end

    it 'should register an open source user whose email is a .org email' do
      expect do
        job_board.register(name: 'Test', email: 'test@test.org', password: 'Password!',
                           plan: 'Open Source')
      end.not_to raise_error
    end

    context 'when the repository does not save the user' do
      let(:user_repository) { instance_double(UserRepository, exists_with_email?: false, save: false) }
      let(:job_board) do
        described_class.new(job_offer_repository: JobOfferDoubleRepository.new,
                            job_application_repository: JobApplicationDoubleRepository.new,
                            clock_repository:, user_repository:)
      end

      it 'should raise an invalid user error' do
        expect do
          job_board.register(name: '', email: 'john@doe.com', password: 'Password!', plan: 'Free')
        end.to raise_error(InvalidUserError)
      end
    end
  end

  describe 'create_offer' do
    before(:each) do
      JobOfferDoubleRepository.storage = []
      clock_repository.set(Date.new(2026, 10, 15))
    end

    def create_offers(amount, user)
      amount.times do
        job_board.create_offer(title: 'Offer', location: 'Location', description: 'Description',
                               tag_names: %w[tag1 tag2], owner: user)
      end
    end

    def premium_user
      user = User.new(name: 'Jane', email: 'jane@doe.com', crypted_password: 'secure_pwd', plan: PremiumPlan.new)
      user.id = 2
      user
    end

    it 'should create the offer correctly with the given title and tags' do
      job_board.create_offer(title: 'Offer Title', location: '', description: '', tag_names: %w[tag1 tag2], owner:)
      last_offer = JobOfferDoubleRepository.new.search_by_title('Offer Title').last
      expect(last_offer).not_to be_nil
      expect(last_offer.tag_list.tags.map(&:name)).to match_array(%w[tag1 tag2])
      expect(last_offer.owner).to eq(owner)
    end

    it 'should create the offer on the current date' do
      create_offers(1, owner)
      last_offer = JobOfferDoubleRepository.new.search_by_title('Offer').last
      expect(last_offer.created_on).to eq Date.new(2026, 10, 15)
    end

    it 'should let a free user create the third offer of the month' do
      create_offers(2, owner)

      expect { create_offers(1, owner) }.not_to raise_error
    end

    it 'should not let a free user create a fourth offer in the same month' do
      create_offers(3, owner)

      expect { create_offers(1, owner) }.to raise_error(OfferLimitReachedError)
    end

    it 'should not count the offers created in previous months' do
      clock_repository.set(Date.new(2026, 9, 20))
      create_offers(3, owner)
      clock_repository.set(Date.new(2026, 10, 15))

      expect { create_offers(1, owner) }.not_to raise_error
    end

    it 'should let a premium user create more offers than the free limit' do
      create_offers(3, premium_user)

      expect { create_offers(1, premium_user) }.not_to raise_error
    end
  end

  describe 'update_offer' do
    before(:each) do
      JobOfferDoubleRepository.storage = []
      clock_repository.set(Date.new(2026, 10, 15))
    end

    let(:an_offer) do
      job_board.create_offer(title: 'Offer Title', location: '', description: '', tag_names: %w[tag1 tag2],
                             owner:)
      JobOfferDoubleRepository.new.search_by_title('Offer Title').last
    end

    it 'should update the offer correctly with the given title and tags' do
      job_board.update_offer(job_offer: an_offer, title: 'Updated Title', location: '', description: '',
                             tag_names: %w[tag3 tag4])
      updated_offer = JobOfferDoubleRepository.new.search_by_title('Updated Title').last
      expect(updated_offer).not_to be_nil
      expect(updated_offer.tag_list.tags.map(&:name)).to match_array(%w[tag3 tag4])
    end
  end

  describe 'activate_offer' do
    before(:each) do
      JobOfferDoubleRepository.storage = []
    end

    def open_source_owner
      user = User.new(name: 'Org', email: 'org@doe.org', crypted_password: 'secure_pwd', plan: OpenSourcePlan.new)
      user.id = 3
      user
    end

    def save_offer(user, active:)
      offer = JobOffer.new(title: 'Offer', user_id: user.id, is_active: active)
      JobOfferDoubleRepository.new.save(offer)
      offer
    end

    it 'should activate an offer of its owner' do
      offer = save_offer(owner, active: false)

      job_board.activate_offer(offer_id: offer.id, user: owner)

      expect(offer.is_active).to eq true
    end

    it 'should let an open source user activate a sixth offer' do
      5.times { save_offer(open_source_owner, active: true) }
      offer = save_offer(open_source_owner, active: false)

      job_board.activate_offer(offer_id: offer.id, user: open_source_owner)

      expect(offer.is_active).to eq true
    end

    it 'raises an error when the current user is not the owner' do
      offer = save_offer(owner, active: false)

      expect do
        job_board.activate_offer(offer_id: offer.id, user: other_owner)
      end.to raise_error(UnauthorizedOfferAccessError)
    end
  end

  describe 'deactivate_offer' do
    before(:each) do
      JobOfferDoubleRepository.storage = []
    end

    def save_active_offer(user)
      offer = JobOffer.new(title: 'Offer', user_id: user.id, is_active: true)
      JobOfferDoubleRepository.new.save(offer)
      offer
    end

    it 'should deactivate an offer of its owner' do
      offer = save_active_offer(owner)

      job_board.deactivate_offer(offer_id: offer.id, user: owner)

      expect(offer.is_active).to eq false
    end

    it 'raises an error when the current user is not the owner' do
      offer = save_active_offer(owner)

      expect do
        job_board.deactivate_offer(offer_id: offer.id, user: other_owner)
      end.to raise_error(UnauthorizedOfferAccessError)
    end
  end

  describe 'billing_report' do
    before(:each) do
      UserDoubleRepository.storage = []
      JobOfferDoubleRepository.storage = []
    end

    def save_offers(user, amount, active:)
      amount.times do
        JobOfferDoubleRepository.new.save(JobOffer.new(title: 'Offer', user_id: user.id, is_active: active))
      end
    end

    it 'should be empty when there are no users' do
      expect(job_board.billing_report).to be_empty
    end

    it 'should have an entry for every user' do
      owner
      other_owner

      expect(job_board.billing_report.size).to eq 2
    end

    it 'should report the offers and active offers of the user' do
      save_offers(owner, 2, active: true)
      save_offers(owner, 1, active: false)

      entry = job_board.billing_report.first

      expect(entry.offers).to eq 3
      expect(entry.active_offers).to eq 2
    end
  end

  describe 'search_offers' do
    before(:each) do
      JobOfferDoubleRepository.storage = []
    end

    def save_offer(title, tag_names, is_active: true)
      offer = JobOffer.new({ title:, user_id: owner.id, is_active: }, TagList.new(tag_names))
      JobOfferDoubleRepository.new.save(offer)
    end

    it 'should return the offers that match the search' do
      save_offer('Ruby developer', %w[ruby rails])
      save_offer('Java developer', %w[java spring])

      offers = job_board.search_offers(text: 'rails')

      expect(offers.map(&:title)).to eq ['Ruby developer']
    end

    it 'should not return the inactive offers' do
      save_offer('Ruby developer', %w[ruby rails], is_active: false)

      expect(job_board.search_offers(text: 'rails')).to be_empty
    end
  end
end
