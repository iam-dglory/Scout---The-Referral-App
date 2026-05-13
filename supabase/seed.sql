-- ============================================================
-- SCOUT  —  Seed Data
-- Run AFTER schema.sql
-- ============================================================

insert into places (id,name,category,cat_label,address,rating,review_count,price_range,is_open,hours,phone,cover_url,tags,description,lat,lng,coupon_text,coupon_pts,coupon_code,coupon_icon) values
('bombay-garden','The Bombay Garden','restaurant','Indian Restaurant','14 Spice Lane, Shoreditch',4.7,284,'££',true,'Mon–Sun 11:30am–10:30pm','+44 20 7946 0123','https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600&q=80',array['Halal','Vegan Options','Dine-in','curry','biryani','noodles'],'Authentic North Indian cuisine in Shoreditch. Family recipes passed down through generations.',51.523,-0.075,'5% off your total bill',200,'SCOU-5OFF-BG24','🍛'),
('brew-co','Brew & Co.','cafe','Specialty Café','8 Hoxton Square',4.5,156,'£',true,'Mon–Fri 7am–7pm, Sat–Sun 8am–8pm','+44 20 7946 0456','https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&q=80',array['WiFi','Outdoor Seating','Vegan Milk','coffee','latte','espresso'],'Award-winning specialty coffee roasted in-house. Seasonal single-origin beans.',51.528,-0.080,'Free pastry with any large drink',150,'BREW-FREE-PASTRY','☕'),
('grand-vienna','Grand Vienna Hotel','hotel','Boutique Hotel','22 Park Lane, Mayfair',4.9,412,'££££',true,'Check-in: 3pm · Check-out: 11am','+44 20 7946 0789','https://images.unsplash.com/photo-1582719508461-905c673771fd?w=600&q=80',array['Pool','Spa','Concierge','Valet Parking','Pet Friendly'],'A masterpiece of Victorian architecture. 87 rooms with bespoke British furnishings.',51.507,-0.153,'10% off room rates',300,'VIENNA-10OFF','🏨'),
('spice-route','Spice Route','restaurant','Pan-Asian Restaurant','33 Brick Lane',4.6,198,'££',true,'Tue–Sun 12pm–11pm','+44 20 7946 0321','https://images.unsplash.com/photo-1547592180-85f173990554?w=600&q=80',array['Vegan','Gluten-Free','noodles','ramen','pho','asian','thai'],'A culinary journey across Asia. Noodles, curries, dim sum and street food classics.',51.520,-0.072,'15% off weekday lunch',250,'SPICE-15OFF','🌶️'),
('interstellar','Interstellar Re-Release','movie','Sci-Fi Epic','Now Showing',4.9,1892,'PG-13',true,'Showtimes: 2pm · 5pm · 8pm · 11pm',NULL,'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=600&q=80',array['Sci-Fi','IMAX','Epic','Christopher Nolan','Matthew McConaughey'],'The definitive sci-fi experience returns to IMAX. A journey beyond space and time.',NULL,NULL,'Free popcorn combo',100,'IMAX-POPCORN','🎬'),
('spiderman-verse','Spider-Man: Across the Spider-Verse','movie','Animated Feature','Now Showing',4.8,2341,'PG',true,'Showtimes: 11am · 2pm · 5pm · 8pm',NULL,'https://images.unsplash.com/photo-1635805737707-575885ab0820?w=600&q=80',array['Animated','Action','Marvel','Award-Winning','Family'],'The most visually stunning animated film ever made. Miles Morales returns.',NULL,NULL,'2-for-1 on opening weekend',150,'SPIDER-2FOR1','🕷️')
on conflict (id) do nothing;

insert into coupons (place_id, title, code, discount, points_cost, valid_days) values
('bombay-garden','5% off your total bill','SCOU-5OFF-BG24','5%',200,7),
('brew-co','Free pastry with any large drink','BREW-FREE-PASTRY','Free item',150,14),
('grand-vienna','10% off room rates','VIENNA-10OFF','10%',300,30),
('spice-route','15% off weekday lunch','SPICE-15OFF','15%',250,7)
on conflict (code) do nothing;
