require_relative 'tag_list'

class JobOffer
  include ActiveModel::Validations

  attr_accessor :id, :user, :user_id, :title,
                :location, :description, :is_active,
                :updated_on, :created_on, :tag_list

  validates :title, presence: true

  def initialize(data = {}, tag_list = TagList.new)
    @id = data[:id]
    @title = data[:title]
    @location = data[:location]
    @description = data[:description]
    @is_active = data[:is_active]
    @updated_on = data[:updated_on]
    @created_on = data[:created_on]
    @user_id = data[:user_id]
    @tag_list = tag_list
    validate!
  end

  def update_attributes(title:, location:, description:, tag_list:)
    @title = title
    @location = location
    @description = description
    @tag_list = tag_list
    validate!
  end

  def owner
    user
  end

  def owner=(a_user)
    self.user = a_user
  end

  def activate
    self.is_active = true
  end

  def deactivate
    self.is_active = false
  end

  def old_offer?
    (Date.today - updated_on) >= 30
  end

  def owned_by?(a_user)
    user_id == a_user.id
  end
end
