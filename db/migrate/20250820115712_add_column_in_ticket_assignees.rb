class AddColumnInTicketAssignees < ActiveRecord::Migration[8.0]
  def change
    add_column :ticket_assignees, :status, :integer, null: false, default: 0
  end
end
