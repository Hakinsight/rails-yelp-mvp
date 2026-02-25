# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Restaurant.destroy_all
Restaurant.create!(name: "Bloop", address: "rue du bloop", phone_number: "+33666666666", category: "french")
Restaurant.create!(name: "Boubilou", address: "rue du boubilou", phone_number: "+33666666666", category: "chinese")
Restaurant.create!(name: "Babar", address: "rue du babar", phone_number: "+33666666666", category: "chinese")
Restaurant.create!(name: "Baaah", address: "rue du baaah", phone_number: "+33666666666", category: "japanese")
Restaurant.create!(name: "Beurk", address: "rue du beurk", phone_number: "+33666666666", category: "italian")
