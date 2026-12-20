class AddsweetnessToPosts < ActiveRecord::Migration[8.0]
  def change
    add_column :posts, :sweetness, :integer, default: 3, null: false
  end
end
