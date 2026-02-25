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
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

Restaurant.create!(
  name: "Golden Dragon",
  address: "12 Chinatown Street",
  phone_number: "0123456789",
  category: "chinese"
)

Restaurant.create!(
  name: "La Piazza",
  address: "45 Rome Avenue",
  phone_number: "0987654321",
  category: "italian"
)

Restaurant.create!(
  name: "Sakura House",
  address: "7 Tokyo Road",
  phone_number: "0111222333",
  category: "japanese"
)

Restaurant.create!(
  name: "Le Gourmet",
  address: "3 Paris Boulevard",
  phone_number: "0445566778",
  category: "french"
)

Restaurant.create!(
  name: "Brussels Corner",
  address: "99 Belgian Square",
  phone_number: "0222333444",
  category: "belgian"
)

puts "Finished!"
