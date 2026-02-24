# Online Bookstore - Quick Start Guide

## Prerequisites Status

- ✅ Java 22 (Installed)
- ✅ MySQL 9.0 (Running)
- ❌ Maven (Not installed)

## Step-by-Step Setup

### 1️⃣ Install Maven (Choose ONE method)

**Method A: Using Chocolatey (Fastest)**

```powershell
choco install maven
```

**Method B: Manual Installation**

1. Download from: https://maven.apache.org/download.cgi
2. Extract to: `C:\Program Files\Apache\Maven`
3. Add to PATH: `C:\Program Files\Apache\Maven\bin`
4. Restart PowerShell and verify: `mvn -version`

### 2️⃣ Setup Database

**Option A: Use the automated script**

```cmd
setup-database.bat
```

**Option B: Manual setup**

```sql
mysql -u root -p
CREATE DATABASE bookstore_db;
EXIT;
```

### 3️⃣ Configure Database Credentials

Edit `src\main\resources\application.properties`:

```properties
spring.datasource.username=root
spring.datasource.password=your_mysql_password
```

### 4️⃣ Run the Application

**Option A: Use the run script**

```cmd
run-app.bat
```

**Option B: Manual Maven commands**

```cmd
mvn clean install
mvn spring-boot:run
```

**Option C: Using an IDE**

- Open project in IntelliJ IDEA/Eclipse/VS Code
- Right-click `OnlineBookstoreApplication.java`
- Select "Run"

### 5️⃣ Access the Application

Once running, open your browser:

- **Home Page**: http://localhost:8080
- **Login**: Click "Login" or go to http://localhost:8080/login
- **Register**: Click "Register" or go to http://localhost:8080/register

## Default Test Accounts

You'll need to register first. The first user you create can be promoted to admin:

1. Register a new user via: http://localhost:8080/register
2. To make admin, run this SQL:

```sql
mysql -u root -p
USE bookstore_db;
UPDATE users SET role = 'ADMIN' WHERE username = 'your_username';
```

## Troubleshooting

### Maven not found

- Ensure Maven is in your PATH
- Restart PowerShell/CMD after installation
- Verify with: `mvn -version`

### Database connection error

- Check MySQL is running: `Get-Service MySQL90`
- Verify credentials in `application.properties`
- Ensure database exists: `SHOW DATABASES;`

### Port 8080 already in use

- Change port in `application.properties`:
  ```properties
  server.port=8081
  ```

### Build fails

- Ensure Java 17+ is installed
- Check internet connection (Maven downloads dependencies)
- Try: `mvn clean install -U`

## Available Scripts

- `setup-database.bat` - Creates the database
- `run-app.bat` - Builds and runs the application
- `install-maven-wrapper.bat` - Installs Maven Wrapper (requires Maven)

## Next Steps After Running

1. Browse books on the home page
2. Use the search functionality
3. Register a new account
4. Explore different categories
5. Create an admin account to access `/admin`

## Need Help?

Check the main [README.md](README.md) for detailed documentation.
