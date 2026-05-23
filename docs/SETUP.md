# Setup & Installation Guide

## System Requirements

### Minimum Requirements
- Node.js 16.x or higher
- Python 3.9 or higher
- MongoDB 4.4 or higher
- 2GB RAM
- 500MB disk space

### Recommended
- Node.js 18.x LTS
- Python 3.11
- MongoDB Atlas (cloud)
- 4GB RAM
- 2GB disk space

---

## Prerequisites Setup

### 1. Node.js Installation

#### Windows
1. Download from https://nodejs.org (LTS version)
2. Run the installer
3. Verify installation:
```bash
node --version
npm --version
```

#### macOS
```bash
brew install node
```

#### Linux (Ubuntu/Debian)
```bash
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### 2. Python Installation

#### Windows
1. Download from https://www.python.org/downloads/
2. Check "Add Python to PATH"
3. Run installer
4. Verify:
```bash
python --version
pip --version
```

#### macOS
```bash
brew install python@3.11
```

#### Linux (Ubuntu/Debian)
```bash
sudo apt-get update
sudo apt-get install python3.11 python3.11-venv python3-pip
```

### 3. MongoDB Setup

#### Option A: Local MongoDB

**Windows:**
1. Download from https://www.mongodb.com/try/download/community
2. Run installer
3. Choose "Install as Service"
4. Start MongoDB service

**macOS:**
```bash
brew tap mongodb/brew
brew install mongodb-community
brew services start mongodb-community
```

**Linux:**
```bash
wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list
sudo apt-get update
sudo apt-get install -y mongodb-org
sudo systemctl start mongod
```

#### Option B: MongoDB Atlas (Cloud)

1. Visit https://www.mongodb.com/cloud/atlas
2. Create account
3. Create free cluster
4. Get connection string
5. Add to `.env` file

---

## Installation Steps

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/documind-gpt.git
cd documind-gpt
```

### 2. Backend Setup

```bash
# Navigate to backend directory
cd backend

# Create Python virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
cp .env.example .env

# Edit .env and add your configuration
nano .env  # or use your preferred editor
```

**Update .env with:**
```env
MONGO_URL=mongodb://localhost:27017
DB_NAME=documind_gpt
SECRET_KEY=your-secure-secret-key-here
OPENAI_API_KEY=sk-your-openai-api-key
```

### 3. Frontend Setup

```bash
# Navigate back to root, then to frontend
cd ../frontend

# Install dependencies
npm install

# Create .env.local file
echo "VITE_API_URL=http://localhost:8000" > .env.local
```

---

## Running the Application

### Development Mode

**Terminal 1 - Backend:**
```bash
cd backend
source venv/bin/activate  # or venv\Scripts\activate on Windows
python main.py
```

Expected output:
```
✓ MongoDB connection successful
INFO:     Uvicorn running on http://0.0.0.0:8000 (Press CTRL+C to quit)
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

Expected output:
```
  VITE v5.0.0  ready in 123 ms

  ➜  Local:   http://localhost:5173/
  ➜  press h to show help
```

### Access Application
- Frontend: http://localhost:5173 or http://localhost:3000
- Backend API: http://localhost:8000
- API Documentation: http://localhost:8000/docs

---

## Environment Variables Configuration

### Backend (.env)

| Variable | Description | Example |
|----------|-------------|---------|
| MONGO_URL | MongoDB connection string | mongodb://localhost:27017 |
| DB_NAME | Database name | documind_gpt |
| SECRET_KEY | JWT secret key | your-super-secret-key |
| OPENAI_API_KEY | OpenAI API key | sk-... |
| SERVER_HOST | Server host | 0.0.0.0 |
| SERVER_PORT | Server port | 8000 |
| DEBUG | Debug mode | True or False |
| MAX_FILE_SIZE | Max upload size in bytes | 52428800 (50MB) |

### Frontend (.env.local)

| Variable | Description | Example |
|----------|-------------|---------|
| VITE_API_URL | Backend API URL | http://localhost:8000 |

---

## Get OpenAI API Key

1. Visit https://platform.openai.com/api-keys
2. Sign up or log in
3. Click "Create new secret key"
4. Copy the key
5. Add to `.env` file as `OPENAI_API_KEY`

⚠️ **Never commit API keys to git!** Use `.env` and add it to `.gitignore`

---

## Troubleshooting

### MongoDB Connection Error
```
Error: MongoError: connect ECONNREFUSED 127.0.0.1:27017
```

**Solution:**
- Make sure MongoDB is running
- Check connection string in `.env`
- Windows: Check if MongoDB service is started
- macOS: `brew services start mongodb-community`
- Linux: `sudo systemctl start mongod`

### Port Already in Use

Backend:
```bash
# Windows
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :8000
kill -9 <PID>
```

Frontend:
```bash
npm run dev -- --port 3000  # Use different port
```

### Python Virtual Environment Not Activating

```bash
# Reinstall venv
python -m venv venv --clear
source venv/bin/activate
pip install -r requirements.txt
```

### OpenAI API Errors

- Check API key is correct
- Verify account has credits
- Check rate limits: https://platform.openai.com/account/rate-limits

### PDF Extraction Not Working

Install system dependencies:

**Ubuntu/Debian:**
```bash
sudo apt-get install libpoppler-cpp-dev
```

**macOS:**
```bash
brew install poppler
```

---

## Production Deployment

### Frontend (Vercel)

1. Push code to GitHub
2. Sign up at https://vercel.com
3. Import project
4. Add environment variables
5. Deploy

### Backend (Render)

1. Push code to GitHub
2. Sign up at https://render.com
3. Create new Web Service
4. Connect GitHub repository
5. Add environment variables
6. Deploy

### Database (MongoDB Atlas)

1. Create free tier cluster
2. Get connection string
3. Update backend environment variables
4. Add whitelist IP addresses

---

## Testing the Installation

```bash
# Test backend API
curl http://localhost:8000/health

# Test frontend (should redirect to landing)
curl http://localhost:3000
```

---

## Next Steps

1. Read [API.md](./API.md) for API endpoints
2. Check [FEATURES.md](./FEATURES.md) for feature documentation
3. Review [ARCHITECTURE.md](./ARCHITECTURE.md) for system design
