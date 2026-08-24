#!/bin/bash

echo "Starting Minecraft 1.14.4..."

cd /workspaces/mt/server
/usr/local/sdkman/candidates/java/8.0.502-tem/bin/java -Xms1G -Xmx2G -jar server.jar nogui &
SERVER_PID=$!

echo "Minecraft server started (PID $SERVER_PID)"
echo "Waiting 5 seconds before starting Velocity..."
sleep 5

echo "Starting Velocity..."

cd /workspaces/mt/velocity
/usr/local/sdkman/candidates/java/21.0.12+1.1-tem/bin/java -jar velocity.jar &
VELOCITY_PID=$!

echo "Velocity started (PID $VELOCITY_PID)"
echo "Both servers are running."

wait
