class AddRatingToRestaurants < ActiveRecord::Migration[7.0]
  def change
    # add_column :table, :column, :data_type, default: value
    add_column :restaurants, :rating, :integer, default: 0
    # remove_column
    # add_reference
  end
end
