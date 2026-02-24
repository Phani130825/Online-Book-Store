# Maven Setup Guide

## Found Installation

✅ Maven is installed at: `C:\apache-maven-3.9.9`

## Quick Setup (Choose One Method)

---

### Method 1: Automated Setup ⚡ (Fastest)

1. **Right-click PowerShell** and select **"Run as Administrator"**

2. **Run the setup script:**

   ```powershell
   cd "C:\Online Book Store"
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\setup-maven-env.ps1
   ```

3. **Close and Restart PowerShell**

4. **Verify it works:**
   ```powershell
   mvn -version
   ```

---

### Method 2: Manual Setup 🔧 (Step-by-Step)

#### Step 1: Open Environment Variables

1. Press `Win + X` and select **"System"**
2. Click **"Advanced system settings"** on the right
3. Click **"Environment Variables"** button at the bottom

#### Step 2: Create MAVEN_HOME Variable

1. Under **"System variables"** (bottom section), click **"New"**
2. Variable name: `MAVEN_HOME`
3. Variable value: `C:\apache-maven-3.9.9`
4. Click **"OK"**

#### Step 3: Update PATH Variable

1. Find **"Path"** in **"System variables"**
2. Select it and click **"Edit"**
3. Click **"New"**
4. Add: `%MAVEN_HOME%\bin`
5. Click **"OK"** on all windows

#### Step 4: Verify Installation

1. **Close all PowerShell/CMD windows** (very important!)
2. **Open a new PowerShell window**
3. Run:
   ```powershell
   mvn -version
   ```

You should see output like:

```
Apache Maven 3.9.9
Maven home: C:\apache-maven-3.9.9
Java version: 22
```

---

## After Maven is Working

Once `mvn -version` works, you're ready to run the application!

### 1. Setup Database

```cmd
setup-database.bat
```

### 2. Update Database Credentials

Edit `src\main\resources\application.properties`:

```properties
spring.datasource.username=your_mysql_username
spring.datasource.password=your_mysql_password
```

### 3. Build and Run

```cmd
mvn clean install
mvn spring-boot:run
```

Or use the helper script:

```cmd
run-app.bat
```

### 4. Open Browser

http://localhost:8080

---

## Troubleshooting

### "mvn is not recognized" after setup

- ✅ Make sure you **closed and reopened** PowerShell/CMD
- ✅ Verify MAVEN_HOME is set correctly
- ✅ Check that `%MAVEN_HOME%\bin` is in PATH

### Check environment variables:

```powershell
$env:MAVEN_HOME
$env:PATH -split ';' | Select-String maven
```

### Still not working?

Try this temporary fix to test Maven:

```powershell
$env:PATH += ";C:\apache-maven-3.9.9\bin"
mvn -version
```

If that works, the environment variables weren't set correctly. Go back to Method 2.

---

## Quick Reference

**Maven Location:** `C:\apache-maven-3.9.9`  
**Required Variables:**

- MAVEN_HOME = `C:\apache-maven-3.9.9`
- Add to PATH = `%MAVEN_HOME%\bin`

**Verification Command:** `mvn -version`
