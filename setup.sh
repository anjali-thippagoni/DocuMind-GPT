#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=====================================${NC}"
echo -e "${BLUE}  DocuMind GPT - Setup Script${NC}"
echo -e "${BLUE}=====================================${NC}\n"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${RED}Node.js is not installed. Please install it first.${NC}"
    exit 1
fi

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}Python 3 is not installed. Please install it first.${NC}"
    exit 1
fi

# Setup Backend
echo -e "${BLUE}Setting up backend...${NC}"
cd backend

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Copy environment file
if [ ! -f .env ]; then
    cp .env.example .env
    echo -e "${GREEN}✓ Backend .env created. Please update it with your settings.${NC}"
else
    echo -e "${GREEN}✓ Backend .env already exists${NC}"
fi

cd ..

# Setup Frontend
echo -e "${BLUE}Setting up frontend...${NC}"
cd frontend

# Install dependencies
npm install

# Create environment file
if [ ! -f .env.local ]; then
    echo "VITE_API_URL=http://localhost:8000" > .env.local
    echo -e "${GREEN}✓ Frontend .env.local created${NC}"
else
    echo -e "${GREEN}✓ Frontend .env.local already exists${NC}"
fi

cd ..

echo -e "${GREEN}✓ Setup complete!${NC}\n"
echo -e "${BLUE}Next steps:${NC}"
echo "1. Update backend/.env with your OpenAI API key"
echo "2. Make sure MongoDB is running"
echo "3. Run ./start.sh to start the application"
