# Development Guide

## Getting Started

This guide helps developers understand the codebase structure and contribute to DocuMind GPT.

### Prerequisites
- Node.js 16+
- Python 3.9+
- MongoDB 4.4+
- Familiarity with React, FastAPI, and async programming

---

## Frontend Development

### Project Structure

```
frontend/src/
├── components/          # Reusable components
├── pages/              # Page components
├── hooks/              # Custom hooks
├── utils/              # Helper functions
└── styles/             # CSS files
```

### Adding a New Component

1. **Create component file** in `src/components/`:
```jsx
// src/components/NewComponent.jsx
import { motion } from 'framer-motion'

export default function NewComponent() {
  return (
    <motion.div
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
    >
      {/* Component content */}
    </motion.div>
  )
}
```

2. **Import in parent component**:
```jsx
import NewComponent from '../components/NewComponent'
```

3. **Use Tailwind CSS**:
```jsx
<div className="bg-gradient-to-r from-blue-500 to-purple-500 p-4 rounded-lg">
  Content
</div>
```

### State Management with Zustand

```javascript
// Create store
import { create } from 'zustand'

export const useStore = create((set) => ({
  count: 0,
  increment: () => set((state) => ({ count: state.count + 1 })),
}))

// Use in component
function MyComponent() {
  const count = useStore((state) => state.count)
  return <div>{count}</div>
}
```

### API Calls with Axios

```javascript
import axios from 'axios'

const API_BASE_URL = 'http://localhost:8000/api'

// Get token from storage
const token = localStorage.getItem('token')
axios.defaults.headers.common['Authorization'] = `Bearer ${token}`

// Make request
const response = await axios.get(`${API_BASE_URL}/documents/list`)
```

### Adding Animations with Framer Motion

```jsx
import { motion } from 'framer-motion'

const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: { staggerChildren: 0.2 }
  }
}

export default function AnimatedComponent() {
  return (
    <motion.div
      variants={containerVariants}
      initial="hidden"
      animate="visible"
    >
      {/* Children will animate with stagger */}
    </motion.div>
  )
}
```

### Testing

```bash
# Run tests (when testing framework added)
npm run test

# Generate coverage report
npm run test:coverage
```

---

## Backend Development

### Project Structure

```
backend/
├── app/
│   ├── api/              # Route handlers
│   ├── models/           # Pydantic schemas
│   ├── services/         # Business logic
│   └── utils/            # Utilities
├── main.py               # Entry point
└── requirements.txt      # Dependencies
```

### Creating a New API Route

1. **Create route file** in `app/api/`:
```python
from fastapi import APIRouter, Depends
from app.utils.security import get_current_user

router = APIRouter()

@router.get("/example")
async def get_example(current_user: dict = Depends(get_current_user)):
    return {"message": "Example endpoint"}
```

2. **Add to main.py**:
```python
from app.api import example
app.include_router(example.router, prefix="/api/example", tags=["Example"])
```

### Database Queries

```python
from app.utils.database import get_database

db = get_database()

# Insert
result = db.collection.insert_one({"key": "value"})

# Find
doc = db.collection.find_one({"_id": id})

# Update
db.collection.update_one({"_id": id}, {"$set": {"key": "new_value"}})

# Delete
db.collection.delete_one({"_id": id})
```

### Error Handling

```python
from fastapi import HTTPException, status

raise HTTPException(
    status_code=status.HTTP_400_BAD_REQUEST,
    detail="Error message"
)
```

### Async/Await

```python
async def async_function():
    # Async operations
    result = await some_async_operation()
    return result

@router.get("/endpoint")
async def endpoint():
    return await async_function()
```

### Testing

```bash
# Create test file: backend/tests/test_auth.py
import pytest
from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_register():
    response = client.post("/api/auth/register", json={
        "name": "Test User",
        "email": "test@example.com",
        "password": "password123"
    })
    assert response.status_code == 200
```

---

## Common Tasks

### Adding a New Dependency

**Frontend:**
```bash
cd frontend
npm install new-package
```

**Backend:**
```bash
cd backend
pip install new-package
pip freeze > requirements.txt
```

### Environment Variables

Create `.env` files for sensitive data:

```bash
# Backend
cp backend/.env.example backend/.env
# Edit with real values

# Frontend
echo "VITE_API_URL=http://localhost:8000" > frontend/.env.local
```

### Database Management

```bash
# Connect to MongoDB
mongosh

# List databases
show databases

# Use database
use documind_gpt

# List collections
show collections

# Find documents
db.users.find()

# Create index
db.documents.createIndex({ "user_id": 1 })
```

### Debugging

**Frontend:**
- Use browser DevTools (F12)
- Add console.log statements
- Use Redux DevTools (if added)

**Backend:**
- Add print statements
- Use Python debugger: `import pdb; pdb.set_trace()`
- Check logs: `uvicorn main:app --log-level debug`

### Git Workflow

```bash
# Create feature branch
git checkout -b feature/description

# Make changes
git add .
git commit -m "Description of changes"

# Push to GitHub
git push origin feature/description

# Create Pull Request
# Review and merge
```

---

## Performance Tips

### Frontend
- Use React.memo() for expensive components
- Lazy load routes
- Use code splitting
- Minimize bundle size

### Backend
- Use database indexes
- Cache frequently accessed data
- Use async/await for I/O operations
- Batch API calls

---

## Contributing Guidelines

1. **Fork the repository**
2. **Create a feature branch**
3. **Make meaningful commits**
4. **Add tests for new features**
5. **Update documentation**
6. **Submit pull request**

---

## Troubleshooting

### Port Already in Use
```bash
# Kill process using port
lsof -i :8000  # Find PID
kill -9 <PID>
```

### Dependencies Issues
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
```

### MongoDB Connection
```bash
# Test connection
mongosh "mongodb://localhost:27017"
```

---

## Additional Resources

- [React Docs](https://react.dev)
- [FastAPI Docs](https://fastapi.tiangolo.com)
- [MongoDB Docs](https://docs.mongodb.com)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Framer Motion](https://www.framer.com/motion/)
