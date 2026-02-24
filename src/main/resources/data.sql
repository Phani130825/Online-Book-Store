-- Sample Data for Online Bookstore
-- Note: Password for all users is 'password' (will be bcrypt encoded by the application)

-- Insert sample users (passwords will be encoded by the application when using the register form)
-- Admin user: username=admin, password=admin123 (bcrypt: $2a$10$JqQXXXvVt7JuXXXXXX...)
-- Regular user: username=john, password=password (bcrypt: $2a$10$...)

-- Insert sample books
INSERT INTO books (title, author, isbn, description, category, publisher, publication_year, price, stock_quantity, image_url, available, rating) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 'A classic American novel set in the Jazz Age, exploring themes of wealth, love, and the American Dream.', 'Fiction', 'Scribner', 1925, 14.99, 50, 'https://m.media-amazon.com/images/I/81QuEGw8VPL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.5),
('To Kill a Mockingbird', 'Harper Lee', '9780060935467', 'A gripping tale of racial injustice and childhood innocence in the American South.', 'Fiction', 'Harper Perennial', 1960, 12.99, 45, 'https://m.media-amazon.com/images/I/81gepf1eMqL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.8),
('1984', 'George Orwell', '9780451524935', 'A dystopian social science fiction novel and cautionary tale about totalitarianism.', 'Science Fiction', 'Signet Classic', 1949, 13.99, 60, 'https://m.media-amazon.com/images/I/71kxa1-0mfL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.7),
('Pride and Prejudice', 'Jane Austen', '9780141439518', 'A romantic novel of manners that critiques the British landed gentry of the early 19th century.', 'Romance', 'Penguin Classics', 1813, 11.99, 40, 'https://m.media-amazon.com/images/I/71Q1tPupKjL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.6),
('The Hobbit', 'J.R.R. Tolkien', '9780547928227', 'A fantasy novel about the quest of home-loving hobbit Bilbo Baggins.', 'Fantasy', 'Mariner Books', 1937, 15.99, 35, 'https://m.media-amazon.com/images/I/710+HcoP38L._AC_UF1000,1000_QL80_.jpg', TRUE, 4.7),
('Harry Potter and the Philosopher Stone', 'J.K. Rowling', '9780439708180', 'The first novel in the Harry Potter series about a young wizard discovering his magical heritage.', 'Fantasy', 'Scholastic', 1997, 16.99, 100, 'https://m.media-amazon.com/images/I/81YOuOGFCJL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.9),
('The Catcher in the Rye', 'J.D. Salinger', '9780316769174', 'A story about teenage rebellion and alienation narrated by Holden Caulfield.', 'Fiction', 'Little, Brown and Company', 1951, 13.99, 30, 'https://m.media-amazon.com/images/I/8125BDk3l9L._AC_UF1000,1000_QL80_.jpg', TRUE, 4.0),
('The Lord of the Rings', 'J.R.R. Tolkien', '9780544003415', 'An epic high-fantasy novel about the quest to destroy the One Ring.', 'Fantasy', 'Mariner Books', 1954, 24.99, 25, 'https://m.media-amazon.com/images/I/71jLBXtWJWL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.9),
('Animal Farm', 'George Orwell', '9780451526342', 'A satirical allegorical novella about Soviet totalitarianism.', 'Fiction', 'Signet Classic', 1945, 10.99, 55, 'https://m.media-amazon.com/images/I/71+OcIOqWLL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.3),
('Brave New World', 'Aldous Huxley', '9780060850524', 'A dystopian novel set in a futuristic World State of genetically modified citizens.', 'Science Fiction', 'Harper Perennial', 1932, 14.99, 40, 'https://m.media-amazon.com/images/I/81p48YHcN5L._AC_UF1000,1000_QL80_.jpg', TRUE, 4.2),
('The Da Vinci Code', 'Dan Brown', '9780307474278', 'A mystery thriller novel following symbologist Robert Langdon.', 'Mystery', 'Anchor Books', 2003, 17.99, 70, 'https://m.media-amazon.com/images/I/815WORuYMML._AC_UF1000,1000_QL80_.jpg', TRUE, 4.1),
('The Alchemist', 'Paulo Coelho', '9780062315007', 'A philosophical story about a young Andalusian shepherd on his journey to find treasure.', 'Fiction', 'HarperOne', 1988, 13.99, 50, 'https://m.media-amazon.com/images/I/71aFt4+OTOL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.4),
('Clean Code', 'Robert C. Martin', '9780132350884', 'A handbook of agile software craftsmanship and coding best practices.', 'Technology', 'Prentice Hall', 2008, 42.99, 20, 'https://m.media-amazon.com/images/I/51E2055ZGUL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.7),
('Introduction to Algorithms', 'Thomas H. Cormen', '9780262033848', 'A comprehensive introduction to the modern study of computer algorithms.', 'Technology', 'MIT Press', 2009, 89.99, 15, 'https://m.media-amazon.com/images/I/61Pgdn8Ys-L._AC_UF1000,1000_QL80_.jpg', TRUE, 4.6),
('Sapiens', 'Yuval Noah Harari', '9780062316110', 'A brief history of humankind from the Stone Age to the modern age.', 'History', 'Harper Perennial', 2015, 18.99, 45, 'https://m.media-amazon.com/images/I/71lY0JNkMxL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.5),
('Educated', 'Tara Westover', '9780399590504', 'A memoir about a young woman who grows up in a strict survivalist family.', 'Biography', 'Random House', 2018, 16.99, 35, 'https://m.media-amazon.com/images/I/71-+TechXOL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.6),
('Becoming', 'Michelle Obama', '9781524763138', 'A memoir by the former First Lady of the United States.', 'Biography', 'Crown', 2018, 19.99, 40, 'https://m.media-amazon.com/images/I/81h2gWPTYJL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.8),
('The Subtle Art of Not Giving a F*ck', 'Mark Manson', '9780062457714', 'A counterintuitive approach to living a good life.', 'Self-Help', 'HarperOne', 2016, 15.99, 60, 'https://m.media-amazon.com/images/I/71QKQ9mwV7L._AC_UF1000,1000_QL80_.jpg', TRUE, 4.3),
('Atomic Habits', 'James Clear', '9780735211292', 'An easy and proven way to build good habits and break bad ones.', 'Self-Help', 'Avery', 2018, 16.99, 75, 'https://m.media-amazon.com/images/I/81YkqyaFVEL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.7),
('The 7 Habits of Highly Effective People', 'Stephen R. Covey', '9781982137274', 'A business and self-help book about aligning oneself to principles.', 'Self-Help', 'Simon & Schuster', 1989, 17.99, 50, 'https://m.media-amazon.com/images/I/71UB4OJecoL._AC_UF1000,1000_QL80_.jpg', TRUE, 4.6);

-- Note: Users should be created through the registration form to ensure passwords are properly encrypted
-- Or you can insert them here with pre-encrypted passwords
