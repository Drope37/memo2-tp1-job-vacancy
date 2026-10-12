require_relative '../../errors/errors'
JobVacancy::App.controllers :job_offers do
  get :my do
    @offers = JobOfferRepository.new.find_by_owner(current_user)
    render 'job_offers/my_offers'
  end

  get :index do
    @offers = JobOfferRepository.new.all_active
    render 'job_offers/list'
  end

  get :new do
    @job_offer = JobOfferForm.new
    render 'job_offers/new'
  end

  get :latest do
    @offers = JobOfferRepository.new.all_active
    render 'job_offers/list'
  end

  get :edit, with: :offer_id do
    job_offer = build_job_board.find_offer_for_edit(offer_id: params[:offer_id], user: current_user)
    @job_offer = JobOfferForm.from(job_offer)
    render 'job_offers/edit'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect '/job_offers/my'
  end

  get :apply, with: :offer_id do
    @job_offer = JobOfferForm.from(build_job_board.find_offer_for_apply(offer_id: params[:offer_id]))
    @job_application = JobApplicationForm.new
    render 'job_offers/apply'
  rescue InexistentOfferError => e
    flash[:error] = e.message
    redirect '/job_offers'
  end

  get :applicants, with: :offer_id do
    @applicants = build_job_board.get_job_applicants(offer_id: params[:offer_id], user: current_user)
    render 'job_offers/applicants'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect '/job_offers/my'
  end

  post :search do
    @offers = JobOfferRepository.new.search_by_title(params[:q])
    render 'job_offers/list'
  end

  post :apply, with: :offer_id do
    form = JobApplicationForm.new(params[:job_application_form])
    build_job_board.apply_to_offer(applicant_data: form.applicant_data, offer_id: params[:offer_id])
    flash[:success] = 'Contact information sent.'
    redirect '/job_offers'
  rescue DuplicatedApplicationError, AgeRestrictionApplicationError, InvalidLinkedInProfileError => e
    flash.now[:error] = e.message
    render_apply_form(params[:offer_id])
  rescue ActiveModel::ValidationError => e
    @errors = e.model.errors
    flash.now[:error] = 'Please review the errors'
    render_apply_form(params[:offer_id])
  end

  post :create do
    if build_job_board.create_offer(title: job_offer_params[:title], location: job_offer_params[:location],
                                    description: job_offer_params[:description],
                                    tag_names: job_offer_params[:tags].split(','), owner: current_user)
      flash[:success] = 'Offer created'
      redirect '/job_offers/my'
    end
  rescue TooManyTagsError, TagTooManyCharactersError, OfferLimitReachedError => e
    @job_offer = JobOfferForm.new
    flash.now[:error] = e.message
    render 'job_offers/new'
  rescue ActiveModel::ValidationError => e
    @job_offer = JobOfferForm.new
    @errors = e.model.errors
    flash.now[:error] = 'Please review the errors'
    render 'job_offers/new'
  end

  post :update, with: :offer_id do
    job_offer = build_job_board.find_offer_for_edit(offer_id: params[:offer_id], user: current_user)
    if build_job_board.update_offer(job_offer:, title: job_offer_params[:title],
                                    location: job_offer_params[:location],
                                    description: job_offer_params[:description],
                                    tag_names: job_offer_params[:tags].split(','))
      flash[:success] = 'Offer updated'
      redirect '/job_offers/my'
    end
  rescue TooManyTagsError, TagTooManyCharactersError => e
    job_offer = build_job_board.find_offer_for_edit(offer_id: params[:offer_id], user: current_user)
    @job_offer = JobOfferForm.from(job_offer)
    flash.now[:error] = e.message
    render 'job_offers/edit'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect '/job_offers/my'
  rescue ActiveModel::ValidationError => e
    job_offer = build_job_board.find_offer_for_edit(offer_id: params[:offer_id], user: current_user)
    @job_offer = JobOfferForm.from(job_offer)
    @errors = e.model.errors
    flash.now[:error] = 'Please review the errors'
    render 'job_offers/edit'
  end

  put :activate, with: :offer_id do
    build_job_board.activate_offer(offer_id: params[:offer_id], user: current_user)
    flash[:success] = 'Offer activated'
    redirect '/job_offers/my'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect '/job_offers/my'
  end

  put :deactivate, with: :offer_id do
    build_job_board.deactivate_offer(offer_id: params[:offer_id], user: current_user)
    flash[:success] = 'Offer deactivated'
    redirect '/job_offers/my'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect '/job_offers/my'
  end

  delete :destroy do
    build_job_board.remove_offer(offer_id: params[:offer_id], user: current_user)
    flash[:success] = 'Offer deleted'
    redirect 'job_offers/my'
  rescue InexistentOfferError, UnauthorizedOfferAccessError => e
    flash[:error] = e.message
    redirect 'job_offers/my'
  end
end
