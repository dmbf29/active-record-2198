# to get all restaurants
Restaurant.all

# get one restaurant by id
Restaurant.find(1)

# get one restaurant by name
Restaurant.find_by(name: 'Sukiya')
Restaurant.find_by(address: 'Meguro')

# get all restaurants by address
Restaurant.where(address: 'Meguro')

# order the restaruants by name
Restaurant.order(name: :asc)

# get the first restaurant
Restaurant.first
# get the last restaurant
Restaurant.last

# more complex SQL query
Restaurant.where('rating > ?', 3)
Restaurant.where('name LIKE ?', '%mos burger%')

# Create an instance
restaurant = Restaurant.new(name: 'adsa', address: 'asda', rating: 2)
# save that instance in the DB
restaurant.save

# update an attribute
restaurant.address = 'new address'
restaurant.save

# bulk update
restaurant.update(name: 'new name', address: 'new address')

# remove from the db
restaurant.destroy

# delete all of the restaurants
Restaurant.destroy_all

# how many restaurants we have in the db
Restaurant.count
