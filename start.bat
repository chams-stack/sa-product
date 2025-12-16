@echo off
if not exist logs mkdir logs

echo Starting SA Core...
start "SA Core" java -jar backend\sa-core-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-core-application.properties

echo Starting Core Backend...
start "Core Backend" java -jar backend\Core-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/Core-application.properties

echo Starting SA Gateway...
start "SA Gateway" java -jar backend\sa-gateway-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-gateway-application.properties

echo Starting SA SM Connector...
start "SA SM Connector" java -jar backend\sa-sm-connector-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-sm-connector-application.properties

echo Starting SA App (Frontend)...
start "SA App" java -jar backend\sa-app-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-app-application.properties

echo Starting NestJS Connector...
cd connector
start "SA Connector Node" node dist\main.js
cd ..

echo All services launched.
pause
