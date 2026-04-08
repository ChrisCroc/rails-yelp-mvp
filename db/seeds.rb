# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "cleaning the database..."
Restaurant.destroy_all

puts "creating the instances"
Restaurant.create!(name: "Katiki", address: "Chaussée de Boondael, Bruxelles", category: "japanese")
Restaurant.create!(name: "Le Grenier d'Elvire", address: "Chaussée de Boondael, Bruxelles", category: "belgian", phone_number: "00326492470")
Restaurant.create!(name: "Bouillon", address: "Place d'Italie, Paris", category: "french", phone_number: "0033666259235")
Restaurant.create!(name: "Chez Momo", address: "Rue Saint-Antoine, Paris", category: "italian", phone_number: "003663259735")
Restaurant.create!(name: "Tokyo Heat", address: "Onizuwa street, Tokyo", category: "japanese")
Restaurant.create!(name: "Dishoom", address: "Quai des tourterelels, Quimper", category: "chinese")
Restaurant.create!(name: "Le Blé Noir", address: "Passage de Choiseul, Paris", category: "french")

puts "DFinished! Created #{Restaurant.count} restaurants"
