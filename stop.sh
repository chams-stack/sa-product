#!/bin/bash

echo "Stopping all services..."

# Function to stop a service by PID file
stop_service() {
    local service_name=$1
    local pid_file="logs/${service_name}.pid"
    
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        if ps -p $pid > /dev/null 2>&1; then
            echo "Stopping $service_name (PID: $pid)..."
            kill $pid
            sleep 2
            # Force kill if still running
            if ps -p $pid > /dev/null 2>&1; then
                echo "Force stopping $service_name..."
                kill -9 $pid
            fi
            rm "$pid_file"
            echo "$service_name stopped."
        else
            echo "$service_name is not running (stale PID file)."
            rm "$pid_file"
        fi
    else
        echo "$service_name PID file not found."
    fi
}

# Stop all services
stop_service "sa-core"
stop_service "core"
stop_service "gateway"
stop_service "sm-connector"
stop_service "app"
stop_service "connector"

echo "All services stopped."
