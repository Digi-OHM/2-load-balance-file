@echo off
echo ================================
echo Restarting File Storage (MinIO)...
echo ================================

:: Restart docker compose
docker compose -f docker-compose.yml down -v
docker compose -f docker-compose.yml up -d

:: Get Wi-Fi IPv4 address
for /f "tokens=14 delims= " %%A in ('ipconfig ^| findstr /C:"Wireless LAN adapter Wi-Fi" /C:"IPv4 Address"') do (
    set IP=%%A
)

:: Remove any trailing characters
for /f "tokens=1 delims=:" %%B in ("%IP%") do set IP=%%B

:: Display final MinIO URL
echo.
echo ==========================================
echo File Storage (MinIO) is now running!
echo Access it at: http://%IP%:9001
echo ==========================================
echo.
pause
