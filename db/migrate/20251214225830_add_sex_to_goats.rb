class AddSexToGoats < ActiveRecord::Migration[8.0]
  def change
    add_column :goats, :sex, :integer
  end
end
