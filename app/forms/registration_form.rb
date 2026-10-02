class RegistrationForm
  attr_reader :name, :email, :password, :password_confirmation

  def initialize(name: nil, email: nil, password: nil, password_confirmation: nil)
    @name = name
    @email = email
    @password = password
    @password_confirmation = password_confirmation
  end

  def self.from(params)
    new(name: params[:name], email: params[:email], password: params[:password],
        password_confirmation: params[:password_confirmation])
  end

  def passwords_match?
    password == password_confirmation
  end

  def to_user
    User.new(name:, email:, password:)
  end

  def without_email
    RegistrationForm.new(name:, password:, password_confirmation:)
  end
end
