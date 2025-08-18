class CreateUserProfile < ActiveRecord::Migration[8.0]
  def change
    create_table :user_profiles do |t|
      t.string :name
      t.string :email
      t.string :designation
      t.string "ancestry"

      t.timestamps
    end
  end
end