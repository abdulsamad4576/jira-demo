class CreateTicketComment < ActiveRecord::Migration[8.0]
  def change
    create_table :ticket_comments do |t|
      t.text :content
      t.references :ticket, null: false, foreign_key: true
      t.references :creator, null: false, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end
