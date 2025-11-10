@echo off
echo ================================
echo Restarting Image load balancer...
echo ================================

docker compose -f docker-compose.yml down -v
docker compose -f docker-compose.yml up -d --build

echo.
echo ==========================================
echo  Image Load Balancer is now running!
echo ==========================================
echo.

pause
endlocal