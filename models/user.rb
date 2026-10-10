require_relative 'plan_catalog'

class User
  include ActiveModel::Validations

  attr_accessor :id, :name, :email, :crypted_password, :updated_on, :created_on

  attr_reader :plan

  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d-]+(\.[a-z]+)*\.[a-z]+\z/i
  MIN_PASSWORD_LENGHT = 8

  validates :name, :crypted_password, presence: true
  validates :email, presence: true, format: { with: VALID_EMAIL_REGEX,
                                              message: 'invalid' }

  def initialize(data = {})
    valid_password(data[:password]) if data[:password]
    @id = data[:id]
    @name = data[:name]
    @email = data[:email]&.downcase
    @crypted_password = encrypted_password(data[:password], data[:crypted_password])
    @plan = data[:plan] || PlanCatalog.default
    @updated_on = data[:updated_on]
    @created_on = data[:created_on]
  end

  def has_password?(password)
    Crypto.decrypt(crypted_password) == password
  end

  private

  def encrypted_password(password, crypted_password)
    if password.nil?
      crypted_password
    else
      Crypto.encrypt(password)
    end
  end

  def valid_password(password)
    raise WeakPasswordError unless password.length >= MIN_PASSWORD_LENGHT
    raise WeakPasswordError unless password.match?(/\A(?=.*[A-Z])(?=.*[a-z])/)
    raise WeakPasswordError unless password.match?(%r{[¿?¡!#%/()=]})
  end
end
