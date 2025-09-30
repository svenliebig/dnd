class AddDataToRace < ActiveRecord::Migration[8.0]
  def change
    add_column :races, :speed, :integer
  end
end
