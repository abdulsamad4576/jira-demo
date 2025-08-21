class ReplaceColumnTypeAndData < ActiveRecord::Migration[8.0]
  def change
    add_column :tickets, :status_int, :integer
    execute <<~SQL
      UPDATE tickets SET status_int = 0 WHERE status = 'to_do';
      UPDATE tickets SET status_int = 1 WHERE status = 'in_progress';
      UPDATE tickets SET status_int = 2 WHERE status = 'done';
    SQL
    remove_column :tickets, :status
    rename_column :tickets, :status_int, :status
  end
end
