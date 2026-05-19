class UsersAccount < ApplicationRecord
  enum :role, { member: 0, owner: 1 }, default: :member

  belongs_to :user
  belongs_to :account

  validates :user_id, uniqueness: { scope: :account_id }
end
