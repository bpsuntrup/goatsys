class AddColumnToGoats < ActiveRecord::Migration[8.0]
  def change
    add_column :goats, :is_wether, :boolean
  end
end
