class RegistrationForm
  attr_reader :name, :email, :password, :password_confirmation, :plan

  def initialize(name: nil, email: nil, password: nil, password_confirmation: nil, plan: PlanCatalog.default.name)
    @name = name
    @email = email
    @password = password
    @password_confirmation = password_confirmation
    @plan = plan
  end

  def self.from(params)
    new(name: params[:name], email: params[:email], password: params[:password],
        password_confirmation: params[:password_confirmation], plan: params[:plan])
  end

  def passwords_match?
    password == password_confirmation
  end

  def to_user
    User.new(name:, email:, password:, plan: PlanCatalog.named(plan))
  end

  def without_email
    RegistrationForm.new(name:, password:, password_confirmation:, plan:)
  end

  def without_passwords
    RegistrationForm.new(name:, email:, plan:)
  end
end
