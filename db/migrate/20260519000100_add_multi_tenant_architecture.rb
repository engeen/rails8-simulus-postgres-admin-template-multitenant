class AddMultiTenantArchitecture < ActiveRecord::Migration[8.1]
  class MigrationUser < ApplicationRecord
    self.table_name = "users"
  end

  class MigrationAccount < ApplicationRecord
    self.table_name = "accounts"
  end

  class MigrationUsersAccount < ApplicationRecord
    self.table_name = "users_accounts"
  end

  def up
    create_table :accounts do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :users_accounts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :account, null: false, foreign_key: true
      t.integer :role, null: false, default: 1
      t.timestamps
    end

    add_index :users_accounts, [:user_id, :account_id], unique: true

    MigrationUser.reset_column_information
    MigrationAccount.reset_column_information
    MigrationUsersAccount.reset_column_information

    MigrationUser.find_each do |user|
      account = MigrationAccount.create!(
        name: user.email.to_s.split("@").first.to_s.humanize.presence || "Account #{user.id}"
      )

      MigrationUsersAccount.create!(
        user_id: user.id,
        account_id: account.id,
        role: 1
      )
    end
  end

  def down
    drop_table :users_accounts
    drop_table :accounts
  end
end
