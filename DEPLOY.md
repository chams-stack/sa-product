# Deployment Guide

## System Requirements
- **Operating System**: Linux (Ubuntu 20.04+ recommended) or Windows Server
- **Java Runtime**: JDK 21 or JRE 21
- **Node.js**: Version 20 or higher
- **Database**: PostgreSQL 14+

## Installation
1. Install Java 21 and Node.js.
2. Ensure PostgreSQL is running and the database `datatest` exists.
3. Configure `backend/application.properties` files with your database credentials if different from default.
4. Configure `connector/.env` with your API keys.
5. **Install NestJS dependencies**: Navigate to `connector/` and run `npm install --omit=dev`

## Starting the Application

### Linux
1. Grant execution permissions: `chmod +x start.sh`
2. Run the script: `./start.sh`
3. Logs will be available in the `logs/` directory.

### Windows
1. Double-click `start.bat`
2. Command windows will open for each service.

## Services
- **Frontend**: http://localhost:8080 (via sa-app)
- **Gateway**: http://localhost:8080 (or 9999 depending on config)
- **Core API**: Internal use
- **SM Connector**: Internal use (Port 9003)
- **NestJS Connector**: Internal use
