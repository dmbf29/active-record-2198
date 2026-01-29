require 'faker'
# This is where you can create initial data for your app.
puts 'Cleaning the DB...'
Restaurant.destroy_all

puts 'Creating restaurants....'
30.times do
  restaurant = Restaurant.new(
    name: Faker::Restaurant.unique.name,
    address: Faker::Address.street_address,
    rating: rand(1..5)
  )
  restaurant.save
end
puts "... created #{Restaurant.count} restaurants."
