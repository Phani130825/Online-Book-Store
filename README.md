# Online Bookstore 📚

A comprehensive online bookstore management system built with Spring Boot, MySQL, and Thymeleaf. This application provides a complete e-commerce platform for buying and selling books with user authentication, admin panel, and order management.

## Features ✨

### User Features

- **User Authentication & Registration**: Secure user registration and login system
- **Book Browsing**: Browse and search through a vast collection of books
- **Advanced Search & Filter**: Search books by title, author, category, or description
- **Book Details**: View detailed information about each book
- **Category Filtering**: Browse books by category
- **Order Management**: View order history and track order status

### Admin Features

- **Admin Dashboard**: Comprehensive dashboard with statistics
- **Book Management**: Full CRUD operations for books
- **User Management**: Manage users and their access
- **Order Management**: View and update order status
- **Inventory Control**: Manage stock quantities

## Technology Stack 🛠️

- **Backend**: Java 17, Spring Boot 3.2.2
  - Spring Data JPA (Hibernate)
  - Spring Security
  - Spring Web MVC
- **Frontend**: Thymeleaf, Bootstrap 5, Font Awesome
- **Database**: MySQL 8.0 (PostgreSQL also supported)
- **Build Tool**: Maven
- **Others**: Lombok, Spring DevTools

## Prerequisites 📋

Before running this application, make sure you have the following installed:

- **Java JDK 17** or higher
- **Maven 3.6+**
- **MySQL 8.0+** or **PostgreSQL 13+**
- **Git** (optional, for cloning)

## Database Setup 🗄️

### MySQL Setup

1. Install MySQL and start the MySQL service

2. Create a database:

```sql
CREATE DATABASE bookstore_db;
```

3. Update the database credentials in `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/bookstore_db?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=your_password
```

### PostgreSQL Setup (Alternative)

1. Install PostgreSQL and start the service

2. Create a database:

```sql
CREATE DATABASE bookstore_db;
```

3. Rename `application-postgres.properties` to `application.properties` or activate the postgres profile

4. Update credentials in the properties file

## Installation & Running 🚀

### Option 1: Using Maven

1. Clone or navigate to the project directory:

```bash
cd "c:\Online Book Store"
```

2. Update database credentials in `application.properties`

3. Build the project:

```bash
mvn clean install
```

4. Run the application:

```bash
mvn spring-boot:run
```

### Option 2: Using JAR

1. Build the JAR file:

```bash
mvn clean package
```

2. Run the JAR:

```bash
java -jar target/online-bookstore-1.0.0.jar
```

The application will start on `http://localhost:8080`

## Default Credentials 🔐

### Creating Admin User

Since passwords are encrypted, you'll need to create users through the application:

1. Start the application
2. Go to `http://localhost:8080/register`
3. Register a new user
4. Manually update the user's role in the database:

```sql
UPDATE users SET role = 'ADMIN' WHERE username = 'your_username';
```

### Sample Users

After running the application, register users with the following credentials for testing:

**Admin User:**

- Username: `admin`
- Password: `admin123`
- Email: `admin@bookstore.com`
- (Remember to update role to 'ADMIN' in database)

**Regular User:**

- Username: `john`
- Password: `password`
- Email: `john@bookstore.com`

## Application Structure 📁

```
online-bookstore/
├── src/
│   ├── main/
│   │   ├── java/com/bookstore/
│   │   │   ├── config/
│   │   │   │   └── SecurityConfig.java
│   │   │   ├── controller/
│   │   │   │   ├── AdminController.java
│   │   │   │   ├── AuthController.java
│   │   │   │   ├── BookController.java
│   │   │   │   ├── HomeController.java
│   │   │   │   └── OrderController.java
│   │   │   ├── model/
│   │   │   │   ├── Book.java
│   │   │   │   ├── Order.java
│   │   │   │   ├── OrderItem.java
│   │   │   │   └── User.java
│   │   │   ├── repository/
│   │   │   │   ├── BookRepository.java
│   │   │   │   ├── OrderRepository.java
│   │   │   │   ├── OrderItemRepository.java
│   │   │   │   └── UserRepository.java
│   │   │   ├── security/
│   │   │   │   └── CustomUserDetailsService.java
│   │   │   ├── service/
│   │   │   │   ├── BookService.java
│   │   │   │   ├── OrderService.java
│   │   │   │   └── UserService.java
│   │   │   └── OnlineBookstoreApplication.java
│   │   └── resources/
│   │       ├── templates/
│   │       │   ├── admin/
│   │       │   ├── auth/
│   │       │   ├── books/
│   │       │   ├── orders/
│   │       │   ├── index.html
│   │       │   └── search.html
│   │       ├── application.properties
│   │       ├── application-postgres.properties
│   │       ├── data.sql
│   │       └── schema.sql
│   └── test/
└── pom.xml
```

## API Endpoints 🌐

### Public Endpoints

- `GET /` - Home page
- `GET /login` - Login page
- `GET /register` - Registration page
- `GET /books` - List all books
- `GET /books/{id}` - View book details
- `GET /search` - Search books

### User Endpoints (Authentication Required)

- `GET /orders/my-orders` - View user's orders
- `GET /orders/{id}` - View order details
- `POST /orders/{id}/cancel` - Cancel an order

### Admin Endpoints (Admin Role Required)

- `GET /admin` - Admin dashboard
- `GET /admin/books` - Manage books
- `POST /admin/books` - Create new book
- `POST /admin/books/edit/{id}` - Update book
- `POST /admin/books/delete/{id}` - Delete book
- `GET /admin/users` - Manage users
- `GET /admin/orders` - Manage orders
- `POST /admin/orders/{id}/update-status` - Update order status

## Database Schema 🗃️

### Tables

- **users** - User information and authentication
- **books** - Book catalog
- **orders** - Customer orders
- **order_items** - Order line items

## Configuration ⚙️

### Application Properties

Key configurations in `application.properties`:

```properties
# Server Port
server.port=8080

# Database
spring.datasource.url=jdbc:mysql://localhost:3306/bookstore_db
spring.datasource.username=root
spring.datasource.password=root

# JPA/Hibernate
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true

# Thymeleaf
spring.thymeleaf.cache=false
```

## Sample Data 📊

The application includes sample data in `data.sql` with 20 books across various categories:

- Fiction
- Science Fiction
- Fantasy
- Mystery
- Technology
- History
- Biography
- Self-Help

## Security 🔒

- Password encryption using BCrypt
- Spring Security for authentication and authorization
- Role-based access control (USER, ADMIN)
- CSRF protection enabled
- Session management

## Development 💻

### Running in Development Mode

The application includes Spring DevTools for development:

- Automatic restart on code changes
- LiveReload support
- Disabled template caching

### Building for Production

```bash
mvn clean package -DskipTests
java -jar target/online-bookstore-1.0.0.jar
```

## Troubleshooting 🔧

### Common Issues

1. **Database Connection Error**
   - Verify MySQL/PostgreSQL is running
   - Check database credentials in `application.properties`
   - Ensure database exists

2. **Port Already in Use**
   - Change port in `application.properties`: `server.port=8081`

3. **Build Failures**
   - Ensure Java 17+ is installed: `java -version`
   - Clean Maven cache: `mvn clean`

## Future Enhancements 🚀

Potential features to add:

- Shopping cart functionality
- Payment gateway integration
- Book reviews and ratings
- Wishlist feature
- Email notifications
- Advanced analytics dashboard
- REST API for mobile apps
- Multi-language support

## Contributing 🤝

Contributions are welcome! Please feel free to submit pull requests or open issues.

## License 📄

This project is created for educational purposes.

## Contact 📧

For questions or support, please contact the development team.

---

**Happy Reading! 📖**
