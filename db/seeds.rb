# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."

Restaurant.create!(
  name: "Dishoom",
  address: "7 Boundary St, London E2 7JE",
  phone_number: "01 23 45 67 89",
  category: "french"
)
puts "Created Dishoom"

Restaurant.create!(
  name: "Pizza East",
  address: "56A Shoreditch High St, London E1 6PQ",
  phone_number: "01 98 76 54 32",
  category: "italian"
)
puts "Created Pizza East"

Restaurant.create!(
  name: "Sushi Samba",
  address: "Heron Tower, London EC2N 4AY",
  phone_number: "01 11 22 33 44",
  category: "japanese"
)
puts "Created Sushi Samba"

Restaurant.create!(
  name: "Panda Garden",
  address: "22 Avenue de Shanghai, 75013 Paris",
  phone_number: "01 40 33 22 11",
  category: "chinese"
)
puts "Created Panda Garden"

Restaurant.create!(
  name: "Bruxelles Corner",
  address: "10 Rue de Belgique, 75018 Paris",
  phone_number: "01 48 88 77 66",
  category: "belgian"
)
puts "Created Bruxelles Corner"

puts "Finished! Created #{Restaurant.count} restaurants."
