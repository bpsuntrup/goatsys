class AddColumnsToGoat < ActiveRecord::Migration[8.0]
  def change
    add_column :goats, :has_semen, :boolean
    add_column :goats, :for_sale, :boolean
    add_column :goats, :birth, :date
    add_column :goats, :death, :date
  end
end
