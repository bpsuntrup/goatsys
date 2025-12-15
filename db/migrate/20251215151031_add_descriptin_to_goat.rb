class AddDescriptinToGoat < ActiveRecord::Migration[8.0]
  def change
    add_column :goats, :description, :text
  end
end
