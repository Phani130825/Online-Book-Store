@echo off
echo Installing Maven Wrapper...
echo.
echo This requires Maven to be installed temporarily.
echo If you don't have Maven, please use Option 1 or 2 from the guide.
echo.
pause

mvn -N wrapper:wrapper
echo.
echo Maven Wrapper installed successfully!
echo You can now use .\mvnw.cmd instead of mvn
pause
