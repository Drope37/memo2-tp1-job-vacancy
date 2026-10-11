JobVacancy::App.controllers :users do
  get :new, map: '/register' do
    @registration_form = RegistrationForm.new
    render 'users/new'
  end

  post :create do
    @registration_form = RegistrationForm.from(params[:registration_form])

    if @registration_form.passwords_match?
      build_job_board.register(
        name: @registration_form.name,
        email: @registration_form.email,
        password: @registration_form.password,
        plan: @registration_form.plan
      )
      flash[:success] = 'User created'
      redirect '/'
    else
      flash.now[:error] = 'Passwords do not match'
      render 'users/new'
    end
  rescue DuplicatedEmailError, OrgEmailRequiredError, InvalidUserError => e
    @registration_form = @registration_form.without_email
    flash.now[:error] = e.message
    render 'users/new'
  rescue WeakPasswordError => e
    @registration_form = @registration_form.without_passwords
    flash.now[:error] = e.message
    render 'users/new'
  end
end
