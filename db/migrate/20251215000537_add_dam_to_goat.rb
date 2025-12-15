class AddDamToGoat < ActiveRecord::Migration[8.0]
  def change
    add_reference :goats, :dam, null: true, foreign_key: { to_table: :goats }
  end
end
