class Account < ApplicationRecord
  has_many :users_accounts, dependent: :destroy
  has_many :users, through: :users_accounts

  validates :name, presence: true
end
