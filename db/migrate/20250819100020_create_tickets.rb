class CreateTickets < ActiveRecord::Migration[8.0]
  def change
    create_table :tickets do |t|
      t.string :name, null: false
      t.text :description
      t.string :status, default: "to_do"#to_do, in_progress, closed  
      t.string :ticket_type#bug, add_feature, optimize | also avoid using type as it is a reserved column name in STI          
      t.datetime :deadline

      t.references :creator, null: false, foreign_key: { to_table: :users }
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
