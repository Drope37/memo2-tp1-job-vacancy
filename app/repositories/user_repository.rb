class UserRepository < BaseRepository
  self.table_name = :users
  self.model_class = 'User'

  def find_by_email(email)
    row = dataset.first(email:)
    load_object(row) unless row.nil?
  end

  def exists_with_email?(email)
    dataset.where(email:).any?
  end

  protected

  def load_object(a_record)
    super(a_record.merge(plan: PlanCatalog.named(a_record[:plan])))
  end

  def changeset(user)
    {
      name: user.name,
      crypted_password: user.crypted_password,
      email: user.email,
      plan: user.plan.name
    }
  end
end
