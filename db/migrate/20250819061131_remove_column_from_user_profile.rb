class RemoveColumnFromUserProfile < ActiveRecord::Migration[8.0]
  def change
    remove_column :user_profiles, :email
  end
end
