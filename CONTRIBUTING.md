# Contributing to DocuMind GPT

## Code of Conduct

Be respectful, inclusive, and professional in all interactions.

---

## Getting Started

### 1. Fork the Repository
```bash
git clone https://github.com/yourusername/documind-gpt.git
cd documind-gpt
```

### 2. Create a Feature Branch
```bash
git checkout -b feature/your-feature-name
```

### 3. Make Your Changes

### 4. Test Your Changes
```bash
# Frontend
cd frontend
npm run dev
npm run lint

# Backend
cd backend
source venv/bin/activate
pytest
```

### 5. Commit and Push
```bash
git add .
git commit -m "Add feature: description"
git push origin feature/your-feature-name
```

### 6. Create Pull Request
- Go to GitHub repository
- Click "Compare & pull request"
- Provide clear description of changes
- Wait for review

---

## Coding Standards

### Frontend (React/JavaScript)

- Use functional components with hooks
- Use meaningful variable names
- Add comments for complex logic
- Follow camelCase naming
- Use Tailwind CSS for styling

Example:
```jsx
// Good
function UserProfile({ userId }) {
  const [user, setUser] = useState(null)
  
  useEffect(() => {
    fetchUser(userId)
  }, [userId])
  
  return <div className="p-4">{user?.name}</div>
}
```

### Backend (Python/FastAPI)

- Use type hints for all functions
- Follow PEP 8 style guide
- Add docstrings to functions
- Use async/await for I/O operations
- Handle errors gracefully

Example:
```python
async def get_user(user_id: str) -> dict:
    """Retrieve user by ID"""
    db = get_database()
    user = db.users.find_one({"_id": ObjectId(user_id)})
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    return user
```

---

## Commit Message Format

```
<type>: <subject>

<body>

<footer>
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

Example:
```
feat: Add document upload feature

- Implement file upload endpoint
- Add drag-and-drop UI
- Validate file types and sizes

Fixes #123
```

---

## PR Checklist

- [ ] Code follows style guidelines
- [ ] Tests pass locally
- [ ] Documentation updated
- [ ] No breaking changes
- [ ] Commit messages are descriptive

---

## Issues

### Reporting Bugs
Include:
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots if applicable
- System information

### Feature Requests
Include:
- Clear description of feature
- Use cases
- Proposed implementation
- Mockups if applicable

---

## Review Process

1. Code review by maintainers
2. Automated tests must pass
3. At least 1 approval required
4. Squash and merge to main

---

## Questions?

Open an issue with label `question` or start a discussion.
