# DocuMind GPT - Docker Deployment Guide

## Using Docker

### Prerequisites
- Docker installed
- Docker Compose installed
- OpenAI API key

### Quick Start

1. **Copy environment file**
```bash
cp backend/.env.example backend/.env
```

2. **Update .env with your settings**
```bash
# Edit backend/.env
OPENAI_API_KEY=your-api-key-here
```

3. **Run with Docker Compose**
```bash
docker-compose up
```

This will start:
- Frontend on http://localhost:3000
- Backend on http://localhost:8000
- MongoDB on localhost:27017

### Build Individual Images

**Backend:**
```bash
docker build -t documind-backend ./backend
docker run -p 8000:8000 documind-backend
```

**Frontend:**
```bash
docker build -t documind-frontend ./frontend
docker run -p 3000:3000 documind-frontend
```

### Environment Variables

In `docker-compose.yml`, update:
```yaml
environment:
  OPENAI_API_KEY: ${OPENAI_API_KEY}
  SECRET_KEY: your-secret-key
  MONGO_URL: mongodb://mongodb:27017
```

### Volumes

- MongoDB data persists in `mongodb_data` volume
- Backend `uploads` directory is mapped
- Backend code hot-reloads with volume mount

### Stopping Services

```bash
docker-compose down
```

### View Logs

```bash
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Clean Up

```bash
docker-compose down -v  # Remove volumes too
```

---

## Production Deployment

### Vercel (Frontend)

1. Push to GitHub
2. Connect repository to Vercel
3. Set environment variables
4. Deploy

### Render (Backend)

1. Create Dockerfile (already included)
2. Push to GitHub
3. Create Web Service on Render
4. Connect repository
5. Deploy

### MongoDB Atlas

1. Create cluster
2. Get connection string
3. Update MONGO_URL in environment

---

## Health Checks

Check if services are healthy:

```bash
# Backend
curl http://localhost:8000/health

# Frontend
curl http://localhost:3000
```
