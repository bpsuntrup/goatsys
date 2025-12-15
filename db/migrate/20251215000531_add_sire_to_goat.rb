class AddSireToGoat < ActiveRecord::Migration[8.0]
  def change
    add_reference :goats, :sire, null: true, foreign_key: { to_table: :goats }
  end
end
