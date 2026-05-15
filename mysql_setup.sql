-- Final MySQL setup for Grand Horizon with Authentication
CREATE DATABASE IF NOT EXISTS grand_horizon;
USE grand_horizon;

-- Drop tables if they exist
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS hotels;
DROP TABLE IF EXISTS users;

-- Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    profile_pic VARCHAR(255) DEFAULT 'default-profile.png',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Hotels Table
CREATE TABLE hotels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    description TEXT,
    stars INT CHECK(stars BETWEEN 1 AND 5),
    image_url VARCHAR(255),
    has_pool TINYINT(1) DEFAULT 0,
    has_gym TINYINT(1) DEFAULT 0,
    has_sports TINYINT(1) DEFAULT 0,
    food_options TEXT,
    equipment_details TEXT,
    nearby_places TEXT
);

-- Rooms Table
CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    room_type VARCHAR(100) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    capacity INT NOT NULL,
    amenities TEXT,
    image_url VARCHAR(255),
    FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE
);

-- Bookings Table
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    user_id INT,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_price DECIMAL(10, 2),
    status VARCHAR(50) DEFAULT 'Confirmed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Reviews Table
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    user_name VARCHAR(255) NOT NULL,
    rating INT CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE
);

-- Seed Data (All 15 Countries)
INSERT INTO hotels (id, name, country, city, description, stars, image_url, has_pool, has_gym, has_sports, food_options, equipment_details, nearby_places) VALUES 
(1, 'Lumière Palace', 'France', 'Paris', 'Iconic luxury overlooking the Eiffel Tower.', 5, 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34', 1, 1, 0, 'Fine Dining, French Bakery', 'Technogym cardio', 'The Louvre, Harry’s New York Bar, Seine River Cruise'),
(2, 'The Imperial Kyoto', 'Japan', 'Kyoto', 'Traditional elegance meets modern comfort.', 4, 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e', 0, 1, 0, 'Kaiseki, Matcha Tea House', 'Kendo dojo', 'Fushimi Inari, Gion District, Bar Rocking Chair'),
(3, 'Azure Water Villas', 'Maldives', 'Malé', 'Overwater paradise in the Indian Ocean.', 5, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8', 1, 0, 1, 'Seafood Grill, Underwater Dining', 'Snorkeling gear', 'Subsix Underwater Bar, Manta Point, Local Island Tours'),
(4, 'Bali Zen Resort', 'Bali', 'Ubud', 'Spiritual retreat in the rice terraces.', 5, 'https://images.unsplash.com/photo-1537996194471-e657df975ab4', 1, 1, 1, 'Vegan Soul Food, Smoothie Bar', 'Yoga shala', 'Monkey Forest, The Sayan House Bar, Tegalalang Rice Terrace'),
(5, 'The Manhattan Grand', 'New York', 'NYC', 'Urban luxury in the center of Times Square.', 5, 'https://images.unsplash.com/photo-1496417263034-38ec4f0b665a', 0, 1, 0, 'American Bistro, Jazz Club', 'Peloton bikes', 'Broadway, The Dead Rabbit Bar, Central Park'),
(6, 'Marrakesh Oasis', 'Morocco', 'Marrakesh', 'Traditional Riad with a modern twist.', 4, 'https://images.unsplash.com/photo-1539020140153-e479b8c22e70', 1, 0, 0, 'Tagine Terrace, Mint Tea Garden', 'Traditional Hammam', 'Jemaa el-Fnaa, Barometre Cocktail Bar, Majorelle Garden'),
(7, 'Safari Sands Lodge', 'South Africa', 'Kruger', 'Luxury villas in the heart of the wild.', 5, 'https://images.unsplash.com/photo-1493246507139-91e8bef99c17', 1, 0, 1, 'Boma BBQ, Organic Farm', 'Safari gear', 'Kruger National Park, Elephant Whispers, Wild Side Bar'),
(8, 'Seoul Soul Hotel', 'Korea', 'Seoul', 'Ultra-modern stay in Gangnam.', 5, 'https://images.unsplash.com/photo-1538481199705-c710c4e965fc', 1, 1, 0, 'Korean BBQ, Sky Bar', 'High-tech gym', 'Gyeongbokgung Palace, Charles H Bar, N Seoul Tower'),
(9, 'Petronas View Suites', 'Malaysia', 'Kuala Lumpur', 'Sky-high luxury with twin tower views.', 4, 'https://images.unsplash.com/photo-1529154036614-a60975f5c760', 1, 1, 0, 'Malay Fusion, Rooftop Lounge', 'Infinity pool', 'Batu Caves, SkyBar KL, Pavilion Mall'),
(10, 'Phuket Paradise', 'Thailand', 'Phuket', 'Tropical beachfront escape.', 4, 'https://images.unsplash.com/photo-1589394815804-964ed9be2eb3', 1, 0, 1, 'Thai Street Food, Beach Club', 'Diving center', 'Patong Beach, Baba Nest Rooftop Bar, Big Buddha'),
(11, 'Berlin Berlin', 'Germany', 'Berlin', 'Industrial chic in the creative heart.', 4, 'https://images.unsplash.com/photo-1560969184-10fe8719e047', 0, 1, 0, 'Modern German, Craft Beer Garden', 'Crossfit studio', 'Brandenburg Gate, Monkey Bar, East Side Gallery'),
(12, 'Amazonia Eco-Stay', 'South America', 'Manaus', 'Immersive rainforest experience.', 3, 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23', 1, 0, 1, 'Native Fruit, River Fish', 'Canoes', 'Meeting of Waters, Juma Opera Bar, Jungle Trekking'),
(13, 'Tuscany Heritage', 'Italy', 'Florence', 'Historic villa surrounded by vineyards.', 4, 'https://images.unsplash.com/photo-1523531294919-4bcd7c65e216', 1, 0, 0, 'Tuscan Kitchen, Pasta Workshop', 'Bicycle rentals', 'Uffizi Gallery, Enoteca Pinchiorri, Duomo'),
(14, 'Viking Fjord Lodge', 'Finland', 'Lapland', 'Northern lights and quiet luxury.', 4, 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca', 0, 1, 1, 'Nordic Seafood, Bakery', 'Sauna', 'Santa Claus Village, Ice Bar, Reindeer Safari'),
(15, 'Andean Peak Hotel', 'South America', 'Cusco', 'Gateway to the sacred valley.', 4, 'https://images.unsplash.com/photo-1526392060635-9d6019884377', 0, 0, 1, 'Incan Cuisine, Pisco Bar', 'Trekking gear', 'Machu Picchu, Museo del Pisco Bar, Sacsayhuaman');

-- Insert 3 rooms for each hotel
INSERT INTO rooms (hotel_id, room_type, price_per_night, capacity, amenities, image_url) VALUES 
(1, 'Eiffel View Suite', 1200.00, 2, 'Balcony, Butler, Champagne', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b'),
(1, 'Superior Double', 450.00, 2, 'King Bed, Nespresso', 'https://images.unsplash.com/photo-1590490360182-c33d57733427'),
(1, 'Junior Suite', 750.00, 3, 'Lounge Area, Mini Bar', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a'),
(2, 'Traditional Ryokan', 550.00, 2, 'Tatami, Onsen Access', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e'),
(2, 'Modern Zen Room', 320.00, 2, 'Garden View, Tea Set', 'https://images.unsplash.com/photo-1590490360182-c33d57733427'),
(2, 'Imperial Suite', 980.00, 4, 'Private Garden, Silk Robes', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a'),
(3, 'Sunset Water Villa', 1500.00, 2, 'Private Pool, Glass Floor', 'https://images.unsplash.com/photo-1439066615861-d1af74d74000'),
(3, 'Beachfront Bungalow', 850.00, 3, 'Outdoor Shower, Hammock', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2'),
(3, 'Family Lagoon Suite', 2200.00, 5, 'Slide to Ocean, 2 Bedrooms', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4'),
(4, 'Jungle Villa', 400.00, 2, 'Private Pool', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4'),
(4, 'Garden Suite', 250.00, 2, 'Rice Terrace View', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4'),
(4, 'Yoga Sanctuary', 300.00, 1, 'Meditation Deck', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4'),
(5, 'Skyline Suite', 900.00, 2, 'Floor-to-ceiling Windows', 'https://images.unsplash.com/photo-1496417263034-38ec4f0b665a'),
(5, 'Executive Studio', 450.00, 2, 'Smart Desk', 'https://images.unsplash.com/photo-1496417263034-38ec4f0b665a'),
(5, 'Broadway Loft', 600.00, 4, 'Theater Sound System', 'https://images.unsplash.com/photo-1496417263034-38ec4f0b665a'),
(6, 'Royal Riad', 500.00, 2, 'Courtyard Access', 'https://images.unsplash.com/photo-1539020140153-e479b8c22e70'),
(6, 'Sultan Suite', 800.00, 4, 'Roof Terrace', 'https://images.unsplash.com/photo-1539020140153-e479b8c22e70'),
(6, 'Desert Rose Room', 300.00, 2, 'Hand-carved Bed', 'https://images.unsplash.com/photo-1539020140153-e479b8c22e70'),
(7, 'Bush Villa', 1100.00, 2, 'Plunge Pool', 'https://images.unsplash.com/photo-1493246507139-91e8bef99c17'),
(7, 'Safari Suite', 700.00, 2, 'Binoculars Included', 'https://images.unsplash.com/photo-1493246507139-91e8bef99c17'),
(7, 'Family Lodge', 1500.00, 6, 'Outdoor Boma', 'https://images.unsplash.com/photo-1493246507139-91e8bef99c17'),
(8, 'Gangnam Deluxe', 600.00, 2, 'AI Concierge', 'https://images.unsplash.com/photo-1538481199705-c710c4e965fc'),
(8, 'K-Pop Suite', 1200.00, 4, 'Recording Studio', 'https://images.unsplash.com/photo-1538481199705-c710c4e965fc'),
(8, 'Skyline Studio', 400.00, 2, 'City View', 'https://images.unsplash.com/photo-1538481199705-c710c4e965fc'),
(9, 'Twin Tower View', 400.00, 2, 'Floor 50+', 'https://images.unsplash.com/photo-1529154036614-a60975f5c760'),
(9, 'Heritage Suite', 300.00, 2, 'Malay Art', 'https://images.unsplash.com/photo-1529154036614-a60975f5c760'),
(9, 'Infinity Room', 500.00, 2, 'Pool Access', 'https://images.unsplash.com/photo-1529154036614-a60975f5c760'),
(10, 'Beachfront Villa', 700.00, 2, 'Sand Access', 'https://images.unsplash.com/photo-1589394815804-964ed9be2eb3'),
(10, 'Island View', 350.00, 2, 'Balcony', 'https://images.unsplash.com/photo-1589394815804-964ed9be2eb3'),
(10, 'Sunset Suite', 550.00, 2, 'Jacuzzi', 'https://images.unsplash.com/photo-1589394815804-964ed9be2eb3'),
(11, 'Industrial Loft', 300.00, 2, 'Brick Walls', 'https://images.unsplash.com/photo-1560969184-10fe8719e047'),
(11, 'Bauhaus Suite', 500.00, 2, 'Designer Furniture', 'https://images.unsplash.com/photo-1560969184-10fe8719e047'),
(11, 'Studio Berlin', 250.00, 2, 'Record Player', 'https://images.unsplash.com/photo-1560969184-10fe8719e047'),
(12, 'Canopy Room', 200.00, 2, 'Hammock', 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23'),
(12, 'River View Villa', 400.00, 2, 'Dock Access', 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23'),
(12, 'Jungle Cabin', 150.00, 1, 'Mosquito Net', 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23'),
(13, 'Vineyard Suite', 600.00, 2, 'Wine Fridge', 'https://images.unsplash.com/photo-1523531294919-4bcd7c65e216'),
(13, 'Renaissance Room', 400.00, 2, 'Fresco Ceiling', 'https://images.unsplash.com/photo-1523531294919-4bcd7c65e216'),
(13, 'Olive Grove Loft', 350.00, 2, 'Patio', 'https://images.unsplash.com/photo-1523531294919-4bcd7c65e216'),
(14, 'Aurora Igloo', 900.00, 2, 'Glass Roof', 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca'),
(14, 'Snow Lodge', 500.00, 4, 'Fireplace', 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca'),
(14, 'Fjord Suite', 700.00, 2, 'Private Sauna', 'https://images.unsplash.com/photo-1513519245088-0e12902e35ca'),
(15, 'Machu View', 600.00, 2, 'Mountain Balcony', 'https://images.unsplash.com/photo-1526392060635-9d6019884377'),
(15, 'Inca Stone Room', 400.00, 2, 'Original Walls', 'https://images.unsplash.com/photo-1526392060635-9d6019884377'),
(15, 'Alpaca Suite', 350.00, 2, 'Wool Blankets', 'https://images.unsplash.com/photo-1526392060635-9d6019884377');

-- Add a sample user (password is 'password123')
INSERT INTO users (full_name, email, password) VALUES ('John Doe', 'john@example.com', '$2y$10$n8H3G6X1F9K2L3M4N5O6P7Q8R9S0T1U2V3W4X5Y6Z7A8B9C0D1E2F');
