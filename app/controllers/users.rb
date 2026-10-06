JobVacancy::App.controllers :users do
  get :new, map: '/register' do
    @registration_form = RegistrationForm.new
    render 'users/new'
  end

  post :create do
    @registration_form = RegistrationForm.from(params[:registration_form])

    if @registration_form.passwords_match?
      user = @registration_form.to_user
      if build_job_board.register(user)
        flash[:success] = 'User created'
        redirect '/'
      else
        flash.now[:error] = user.errors.full_messages.join(', ')
        render 'users/new'
      end
    else
      flash.now[:error] = 'Passwords do not match'
      render 'users/new'
    end
  rescue DuplicatedEmailError, OrgEmailRequiredError => e
    @registration_form = @registration_form.without_email
    flash.now[:error] = e.message
    render 'users/new'
  end
end
