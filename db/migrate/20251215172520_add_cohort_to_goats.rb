class AddCohortToGoats < ActiveRecord::Migration[8.0]
  def change
    add_column :goats, :cohort, :string
  end
end
