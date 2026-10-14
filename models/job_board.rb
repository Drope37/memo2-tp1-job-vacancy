require_relative '../errors/errors'
require_relative 'billing_report_entry'
require_relative 'offer_search'

class JobBoard
  def initialize(job_offer_repository:, job_application_repository:, clock_repository:, user_repository:)
    @job_offer_repository = job_offer_repository
    @job_application_repository = job_application_repository
    @clock_repository = clock_repository
    @user_repository = user_repository
  end

  def register(name:, email:, password:, plan:)
    raise DuplicatedEmailError if @user_repository.exists_with_email?(email.downcase)

    user = User.new(name:, email:, password:, plan: PlanCatalog.named(plan))

    user.plan.valid_email?(user.email)

    @user_repository.save(user) || raise(InvalidUserError, user.errors.full_messages)
  end

  def create_offer(title:, location:, description:, tag_names:, owner:)
    today = @clock_repository.current_date
    owner.plan.verify_offer_limit(offers_created_in_month_of(today, owner))
    tag_list = TagList.new(tag_names)
    job_offer = JobOffer.new({ title:, location:, description: }, tag_list)
    job_offer.owner = owner
    job_offer.created_on = today
    @job_offer_repository.save(job_offer)
  end

  def update_offer(job_offer:, title:, location:, description:, tag_names:)
    tag_list = TagList.new(tag_names)
    job_offer.update_attributes(title:, location:, description:, tag_list:)
    @job_offer_repository.save(job_offer)
  end

  def activate_offer(offer_id:, user:)
    job_offer = find_owned_offer(offer_id:, user:)
    job_offer.activate
    @job_offer_repository.save(job_offer)
  end

  def deactivate_offer(offer_id:, user:)
    job_offer = find_owned_offer(offer_id:, user:)
    job_offer.deactivate
    @job_offer_repository.save(job_offer)
  end

  def billing_report
    @user_repository.all.map do |user|
      BillingReportEntry.new(user:, offers: @job_offer_repository.count_by(owner: user),
                             active_offers: @job_offer_repository.count_active_by(owner: user))
    end
  end

  def apply_to_offer(applicant_data:, offer_id:)
    job_offer = find_offer(offer_id)
    applicant = build_applicant(applicant_data)
    raise DuplicatedApplicationError if already_applied?(offer: job_offer, email: applicant.email)

    job_application = JobApplication.create_for(applicant:, offer: job_offer,
                                                application_date: @clock_repository.current_date)
    @job_application_repository.save(job_application)
    notify_offerer(job_application)
  end

  def already_applied?(email:, offer:)
    @job_application_repository.exists_for?(email:, job_offer: offer)
  end

  def get_job_applicants(offer_id:, user:)
    job_offer = find_owned_offer(offer_id:, user:)
    @job_application_repository.get_applicants_for(job_offer:)
  end

  def find_offer_for_edit(offer_id:, user:)
    find_owned_offer(offer_id:, user:)
  end

  def find_offer_for_apply(offer_id:)
    find_offer(offer_id)
  end

  def remove_offer(offer_id:, user:)
    job_offer = find_owned_offer(offer_id:, user:)
    @job_application_repository.delete_all_for(job_offer)
    @job_offer_repository.destroy(job_offer)
  end

  def search_offers(text:)
    offer_search = OfferSearch.new(text)
    @job_offer_repository.all_active.select { |job_offer| offer_search.matches?(job_offer) }
  end

  private

  def build_applicant(applicant_data)
    Applicant.new(email: applicant_data[:email],
                  name: applicant_data[:name],
                  surname: applicant_data[:surname],
                  birth_date: applicant_data[:birth_date],
                  linkedin_profile_url: applicant_data[:linkedin_profile_url].presence)
  end

  def find_offer(offer_id)
    @job_offer_repository.find(offer_id)
  rescue Sequel::NoMatchingRow
    raise InexistentOfferError
  end

  def find_owned_offer(offer_id:, user:)
    job_offer = find_offer(offer_id)
    raise UnauthorizedOfferAccessError unless job_offer.owned_by?(user)

    job_offer
  end

  def offers_created_in_month_of(date, owner)
    @job_offer_repository.count_created_by(owner:, since: Date.new(date.year, date.month, 1))
  end

  # NOTE: calling the framework's mailer directly here breaks hexagonal architecture
  # (the application layer shouldn't depend on infrastructure/framework code). Left as-is
  # per course guidance so JobBoard specs can stub the real mailer without an extra adapter.
  def notify_offerer(job_application)
    JobVacancy::App.deliver(:notification, :contact_info_email, job_application)
  end
end
