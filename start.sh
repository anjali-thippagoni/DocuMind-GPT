#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}=====================================${NC}"
echo -e "${BLUE}  DocuMind GPT - Development Server${NC}"
echo -e "${BLUE}=====================================${NC}\n"

# Function to start backend
start_backend() {
    echo -e "${GREEN}Starting backend...${NC}"
    cd backend
    source venv/bin/activate
    python main.py &
    BACKEND_PID=$!
}

# Function to start frontend
start_frontend() {
    echo -e "${GREEN}Starting frontend...${NC}"
    cd frontend
    npm run dev &
    FRONTEND_PID=$!
}

# Start both services
start_backend
start_frontend

echo -e "${GREEN}✓ Both services started!${NC}\n"
echo -e "${BLUE}URLs:${NC}"
echo "Frontend: http://localhost:5173 or http://localhost:3000"
echo "Backend:  http://localhost:8000"
echo "API Docs: http://localhost:8000/docs"
echo ""
echo -e "${BLUE}Press Ctrl+C to stop both services${NC}"

# Wait for Ctrl+C
wait
