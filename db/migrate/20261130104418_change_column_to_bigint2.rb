class ChangeColumnToBigint2 < ActiveRecord::Migration[8.0]
  def change
    change_column :admin_sessions, :admin_id, :bigint
  end
end
