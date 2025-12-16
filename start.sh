#!/bin/bash
mkdir -p logs

echo "Starting SA Core..."
nohup java -jar backend/sa-core-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-core-application.properties > logs/sa-core.log 2>&1 &
echo $! > logs/sa-core.pid

echo "Starting Core Backend..."
nohup java -jar backend/Core-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/Core-application.properties > logs/core.log 2>&1 &
echo $! > logs/core.pid

echo "Starting SA Gateway..."
nohup java -jar backend/sa-gateway-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-gateway-application.properties > logs/gateway.log 2>&1 &
echo $! > logs/gateway.pid

echo "Starting SA SM Connector..."
nohup java -jar backend/sa-sm-connector-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-sm-connector-application.properties > logs/sm-connector.log 2>&1 &
echo $! > logs/sm-connector.pid

echo "Starting SA App (Frontend)..."
nohup java -jar backend/sa-app-0.0.1-SNAPSHOT.jar --spring.config.location=file:backend/sa-app-application.properties > logs/app.log 2>&1 &
echo $! > logs/app.pid

echo "Starting NestJS Connector..."
cd connector
nohup node dist/main.js > ../logs/connector.log 2>&1 &
echo $! > ../logs/connector.pid
cd ..

echo "All services started."
