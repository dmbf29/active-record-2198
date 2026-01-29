# create the restaurants table inside of my DB
# use Active record methods to build SQL statements
class CreateRestaurants < ActiveRecord::Migration[7.0]
  # you will always have a method called change (up / down)
  def change
    # drop_table :restaurants
    create_table :restaurants do |t|
      # set the columns for this table
      # t.data_type :name_of_column
      t.string :name
      t.string :address

      # this will create the created_at and updated_at columns
      t.timestamps
    end
  end
end
