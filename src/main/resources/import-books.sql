-- Clear existing books
DELETE FROM order_items;
DELETE FROM orders;
DELETE FROM books;

-- Insert 30 diverse books with featured books
INSERT INTO books (title, author, isbn, description, category, publisher, publication_year, price, stock_quantity, image_url, available, rating, created_at, updated_at) VALUES
-- Featured Books (High ratings)
('The Midnight Library', 'Matt Haig', '978-0525559474', 'Between life and death there is a library. When Nora Seed finds herself in the Midnight Library, she has a chance to make things right. A stunning novel about all the choices that go into a life well lived.', 'Fiction', 'Viking', 2020, 16.99, 50, 'https://m.media-amazon.com/images/I/81StSOpmkjL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Atomic Habits', 'James Clear', '978-0735211292', 'An Easy & Proven Way to Build Good Habits & Break Bad Ones. Tiny changes, remarkable results. Transform your life with this practical guide.', 'Self-Help', 'Avery', 2018, 27.00, 100, 'https://m.media-amazon.com/images/I/81YkqyaFVEL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Project Hail Mary', 'Andy Weir', '978-0593135204', 'A lone astronaut must save the earth from disaster in this incredible new science-based thriller from the author of The Martian.', 'Science Fiction', 'Ballantine Books', 2021, 28.99, 75, 'https://m.media-amazon.com/images/I/91vS2wHF8oL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', '978-1501161933', 'Aging and reclusive Hollywood movie icon Evelyn Hugo is finally ready to tell the truth about her glamorous and scandalous life.', 'Fiction', 'Washington Square Press', 2017, 17.99, 60, 'https://m.media-amazon.com/images/I/81c2B6Re+fL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Educated', 'Tara Westover', '978-0399590504', 'A memoir about a young girl who, kept out of school, leaves her survivalist family and goes on to earn a PhD from Cambridge University.', 'Biography', 'Random House', 2018, 18.00, 45, 'https://m.media-amazon.com/images/I/71-4MkLN5jL._SL1500_.jpg', true, 5.0, NOW(), NOW()),

-- Fiction
('Where the Crawdads Sing', 'Delia Owens', '978-0735219090', 'A mysterious and mesmerizing story of Kya Clark, the Marsh Girl, who raises herself in the marshes outside of her small town.', 'Fiction', 'G.P. Putnam''s Sons', 2018, 16.20, 55, 'https://m.media-amazon.com/images/I/81O1u3jcPDL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('The Silent Patient', 'Alex Michaelides', '978-1250301697', 'Alicia Berenson''s life is seemingly perfect. Then one evening she shoots her husband and never speaks another word.', 'Mystery', 'Celadon Books', 2019, 15.99, 40, 'https://m.media-amazon.com/images/I/81Ue5KgDjcL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('The Invisible Life of Addie LaRue', 'V.E. Schwab', '978-0765387561', 'A Life No One Will Remember. A Story You Will Never Forget. France, 1714: in a moment of desperation, a young woman makes a Faustian bargain.', 'Fantasy', 'Tor Books', 2020, 18.99, 35, 'https://m.media-amazon.com/images/I/91zU70vnIbL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('The Song of Achilles', 'Madeline Miller', '978-0062060617', 'A tale of gods, kings, immortal fame and the human heart, The Song of Achilles is a dazzling literary feat.', 'Fiction', 'Ecco', 2012, 17.00, 38, 'https://m.media-amazon.com/images/I/81euLjWjYlL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Normal People', 'Sally Rooney', '978-1984822178', 'A story of mutual fascination, friendship and love between two young people in Ireland.', 'Fiction', 'Hogarth', 2019, 17.00, 42, 'https://m.media-amazon.com/images/I/71XFfrtrp-L._SL1500_.jpg', true, 4.0, NOW(), NOW()),

-- Mystery & Thriller
('The Thursday Murder Club', 'Richard Osman', '978-1984880987', 'Four unlikely friends meet weekly to investigate unsolved killings. But when a local developer is found dead, they find themselves in the middle of their first live case.', 'Mystery', 'Pamela Dorman Books', 2020, 17.00, 50, 'https://m.media-amazon.com/images/I/91L4zlwFiCL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('Gone Girl', 'Gillian Flynn', '978-0307588371', 'On a warm summer morning in North Carthage, Missouri, it is Nick and Amy Dunne''s fifth wedding anniversary. Presents are being wrapped and reservations are being made when Nick''s wife disappears.', 'Mystery', 'Crown', 2012, 16.00, 33, 'https://m.media-amazon.com/images/I/81FTiV0FXML._SL1500_.jpg', true, 4.0, NOW(), NOW()),
('The Guest List', 'Lucy Foley', '978-0062868930', 'A wedding celebration turns dark and deadly in this deliciously wicked and atmospheric thriller.', 'Mystery', 'William Morrow', 2020, 16.99, 28, 'https://m.media-amazon.com/images/I/91gBjuVb0kL._SL1500_.jpg', true, 4.0, NOW(), NOW()),

-- Science Fiction & Fantasy
('Dune', 'Frank Herbert', '978-0441172719', 'Set on the desert planet Arrakis, Dune is the story of the boy Paul Atreides, heir to a noble family tasked with ruling an inhospitable world.', 'Science Fiction', 'Ace', 1965, 19.99, 65, 'https://m.media-amazon.com/images/I/81ym3QcYymL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('The Name of the Wind', 'Patrick Rothfuss', '978-0756404741', 'The riveting first-person narrative of a young man who grows to be the most notorious magician his world has ever seen.', 'Fantasy', 'DAW', 2007, 18.99, 45, 'https://m.media-amazon.com/images/I/91b8oKbD8xL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('The Way of Kings', 'Brandon Sanderson', '978-0765326355', 'Roshar is a world of stone and storms. Uncanny tempests of incredible power sweep across the rocky terrain.', 'Fantasy', 'Tor Books', 2010, 24.99, 40, 'https://m.media-amazon.com/images/I/91rehmDJ0ML._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Neuromancer', 'William Gibson', '978-0441569595', 'The Matrix is a world within the world, a global consensus-hallucination, the representation of every byte of data in cyberspace.', 'Science Fiction', 'Ace', 1984, 15.99, 30, 'https://m.media-amazon.com/images/I/71qLNN1aIrL._SL1200_.jpg', true, 4.0, NOW(), NOW()),

-- Technology & Programming
('Clean Code', 'Robert C. Martin', '978-0132350884', 'Even bad code can function. But if code isn''t clean, it can bring a development organization to its knees.', 'Technology', 'Prentice Hall', 2008, 47.99, 80, 'https://m.media-amazon.com/images/I/51E2055ZGUL._SL1000_.jpg', true, 5.0, NOW(), NOW()),
('The Pragmatic Programmer', 'David Thomas', '978-0135957059', 'Your Journey To Mastery. From journeyman to master, this book is a timeless guide for programmers.', 'Technology', 'Addison-Wesley', 2019, 44.99, 60, 'https://m.media-amazon.com/images/I/71VvitLVVlL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Designing Data-Intensive Applications', 'Martin Kleppmann', '978-1449373320', 'The Big Ideas Behind Reliable, Scalable, and Maintainable Systems. Essential reading for software engineers.', 'Technology', 'O''Reilly Media', 2017, 59.99, 55, 'https://m.media-amazon.com/images/I/91aR2JHFVyL._SL1500_.jpg', true, 5.0, NOW(), NOW()),

-- Self-Help & Business
('Thinking, Fast and Slow', 'Daniel Kahneman', '978-0374533557', 'The definitive book on how we think by Nobel Prize-winning economist Daniel Kahneman.', 'Self-Help', 'Farrar, Straus and Giroux', 2011, 20.00, 70, 'https://m.media-amazon.com/images/I/71YvT47G9aL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('The 7 Habits of Highly Effective People', 'Stephen Covey', '978-1982137274', 'One of the most inspiring and impactful books ever written, The 7 Habits has captivated readers for nearly three decades.', 'Self-Help', 'Simon & Schuster', 2020, 19.99, 90, 'https://m.media-amazon.com/images/I/71frSxwinoL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('Start with Why', 'Simon Sinek', '978-1591846444', 'Why do you do what you do? Start With Why shows that the leaders who inspire us think, act and communicate the same way.', 'Self-Help', 'Portfolio', 2009, 18.99, 65, 'https://m.media-amazon.com/images/I/71mrJTrVUvL._SL1500_.jpg', true, 4.5, NOW(), NOW()),

-- History & Biography
('Sapiens', 'Yuval Noah Harari', '978-0062316097', 'A Brief History of Humankind. From a renowned historian comes a groundbreaking narrative of humanity''s creation and evolution.', 'History', 'Harper', 2015, 24.99, 50, 'https://m.media-amazon.com/images/I/713jIoMO3UL._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('Becoming', 'Michelle Obama', '978-1524763138', 'An intimate, powerful, and inspiring memoir by the former First Lady of the United States.', 'Biography', 'Crown', 2018, 32.50, 40, 'https://m.media-amazon.com/images/I/81NbPkx9p+L._SL1500_.jpg', true, 5.0, NOW(), NOW()),
('The Diary of a Young Girl', 'Anne Frank', '978-0553296983', 'Discovered in the attic where she spent the last years of her life, Anne Frank''s diary has become a world classic.', 'Biography', 'Bantam', 1993, 8.99, 25, 'https://m.media-amazon.com/images/I/51yqKTG7RRL._SL1000_.jpg', true, 5.0, NOW(), NOW()),

-- Romance & Contemporary
('It Ends with Us', 'Colleen Hoover', '978-1501110368', 'A brave and heartbreaking novel that asks: how far will you go to break the pattern?', 'Fiction', 'Atria Books', 2016, 16.99, 55, 'https://m.media-amazon.com/images/I/81SjbF7qPZL._SL1500_.jpg', true, 4.5, NOW(), NOW()),
('The Love Hypothesis', 'Ali Hazelwood', '978-0593336823', 'A contemporary rom-com about fake dating in academia that will have you laughing out loud.', 'Fiction', 'Berkley', 2021, 16.00, 48, 'https://m.media-amazon.com/images/I/81l7C0FMReL._SL1500_.jpg', true, 4.0, NOW(), NOW()),
('Beach Read', 'Emily Henry', '978-1984806734', 'A romance writer who no longer believes in love and a literary writer stuck in a rut engage in a summer-long challenge.', 'Fiction', 'Berkley', 2020, 16.00, 42, 'https://m.media-amazon.com/images/I/81aaF5OyHtL._SL1500_.jpg', true, 4.0, NOW(), NOW()),

-- Young Adult
('The Hunger Games', 'Suzanne Collins', '978-0439023481', 'In the ruins of a place once known as North America lies the nation of Panem, a shining Capitol surrounded by twelve outlying districts.', 'Fantasy', 'Scholastic Press', 2008, 14.99, 60, 'https://m.media-amazon.com/images/I/71WSzDk3xwL._SL1500_.jpg', true, 4.5, NOW(), NOW());
