require 'spec_helper'

describe User do
  subject(:user) { described_class.new({}) }

  describe 'model' do
    it { is_expected.to respond_to(:id) }
    it { is_expected.to respond_to(:name) }
    it { is_expected.to respond_to(:crypted_password) }
    it { is_expected.to respond_to(:email) }
  end

  describe 'valid_password' do
    it 'should create a user with strong password' do
      user = described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'Password!',
                                 password_confirmation: 'Password!', plan: FreePlan.new)
      expect(user).to be_valid
    end

    it 'should raise an error when password is shorter than 8 characters' do
      expect do
        described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'Passwo!')
      end.to raise_error(WeakPasswordError)
    end

    it 'should raise an error when password has no uppercase letter' do
      expect do
        described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'password!')
      end.to raise_error(WeakPasswordError)
    end

    it 'should raise an error when password has no lowercase letter' do
      expect do
        described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'PASSWORD!')
      end.to raise_error(WeakPasswordError)
    end

    it 'should raise an error when password has no special character' do
      expect do
        described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'Password')
      end.to raise_error(WeakPasswordError)
    end

    it 'should raise an error when the only special character is not on the list' do
      expect do
        described_class.new(name: 'John Doe', email: 'johndoe@test.com', password: 'Password@')
      end.to raise_error(WeakPasswordError)
    end
  end

  describe 'valid?' do
    it 'should be false when name is blank' do
      user = described_class.new(email: 'john.doe@someplace.com',
                                 crypted_password: 'a_secure_passWord!')
      expect(user.valid?).to eq false
      expect(user.errors).to have_key(:name)
    end

    it 'should be false when email is not valid' do
      user = described_class.new(name: 'John Doe', email: 'john',
                                 crypted_password: 'a_secure_passWord!')
      expect(user.valid?).to eq false
      expect(user.errors).to have_key(:email)
    end

    it 'should be false when password is blank' do
      user = described_class.new(name: 'John Doe', email: 'john')
      expect(user.valid?).to eq false
      expect(user.errors).to have_key(:crypted_password)
    end

    it 'should be true when all field are valid' do
      user = described_class.new(name: 'John Doe', email: 'john@doe.com',
                                 crypted_password: 'a_secure_passWord!')
      expect(user.valid?).to eq true
    end
  end

  describe 'email' do
    it 'should be stored in lowercase' do
      user = described_class.new(name: 'John Doe', email: 'John@doe.com',
                                 crypted_password: 'a_secure_passWord!')

      expect(user.email).to eq 'john@doe.com'
    end
  end

  describe 'has password?' do
    let(:password) { 'Password!' }
    let(:user) do
      described_class.new(password:,
                          email: 'john.doe@someplace.com',
                          name: 'john doe')
    end

    it 'should return false when password do not match' do
      expect(user).not_to have_password('invalid')
    end

    it 'should return true when password do match' do
      expect(user).to have_password(password)
    end
  end

  describe 'plan' do
    it 'should be free by default' do
      expect(user.plan.name).to eq 'Free'
    end

    it 'should be the given plan' do
      user = described_class.new(name: 'John Doe', plan: PremiumPlan.new)

      expect(user.plan.name).to eq 'Premium'
    end
  end
end
