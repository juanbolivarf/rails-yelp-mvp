puts "Cleaning the database..."
Restaurant.destroy_all

restaurants = [
  { name: "Epicure", address: "112 Rue du Faubourg Saint-Honoré, 75008 Paris", phone_number: "01 53 43 43 40", category: "french" },
  { name: "Da Michele", address: "Via Cesare Sersale 1, Napoli", phone_number: "+39 081 553 9204", category: "italian" },
  { name: "Sukiyabashi Jiro", address: "4-2-15 Ginza, Chuo City, Tokyo", phone_number: "+81 3-3535-3600", category: "japanese" },
  { name: "Din Tai Fung", address: "194 Xinyi Road, Taipei", phone_number: "+886 2 2321 8928", category: "chinese" },
  { name: "Chez Léon", address: "Rue des Bouchers 18, 1000 Bruxelles", phone_number: "+32 2 511 14 15", category: "belgian" }
]

restaurants.each do |attributes|
  restaurant = Restaurant.create!(attributes)
  puts "Created #{restaurant.name}"
end

puts "Finished! #{Restaurant.count} restaurants."
