class User < ApplicationRecord
  attr_accessor :account_name

  enum :role, { user: 0, admin: 1 }, default: :user

  has_many :users_accounts, dependent: :destroy
  has_many :accounts, through: :users_accounts

  after_create :ensure_personal_account!

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :confirmable,
         :recoverable, :rememberable, :validatable

  def primary_account
    users_accounts.includes(:account).find_by(role: :owner)&.account || accounts.first
  end

  private

  def ensure_personal_account!
    return if users_accounts.exists?

    account = accounts.create!(name: resolved_account_name)
    users_accounts.find_by!(account: account).update!(role: :owner)
  end

  def resolved_account_name
    value = account_name.to_s.strip
    return value if value.present?

    email.split("@").first.humanize.presence || I18n.t("accounts.defaults.personal_name")
  end
end
