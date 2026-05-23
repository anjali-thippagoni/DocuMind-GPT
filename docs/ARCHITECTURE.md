# System Architecture

## 🏗️ High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      Client (Browser)                       │
│                                                               │
│  ┌────────────────────────────────────────────────────────┐ │
│  │           React.js Frontend Application              │ │
│  │  - Landing Page                                      │ │
│  │  - Authentication (Login/Register)                   │ │
│  │  - Dashboard                                          │ │
│  │  - Document Management                                │ │
│  │  - Chat Interface                                     │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                           ↑ HTTP/HTTPS
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                  API Gateway / Server                       │
│                                                               │
│  ┌────────────────────────────────────────────────────────┐ │
│  │              FastAPI Application                      │ │
│  │                                                        │ │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │ │
│  │  │ Auth Routes  │  │ Document API │  │  Chat API    │ │ │
│  │  └──────────────┘  └──────────────┘  └──────────────┘ │ │
│  │                                                        │ │
│  │  ┌──────────────────────────────────────────────────┐ │ │
│  │  │           Business Logic Services              │ │ │
│  │  │  - SecurityUtils (JWT, password hashing)       │ │ │
│  │  │  - DocumentProcessor (PDF, DOCX extraction)    │ │ │
│  │  │  - RAGService (semantic search, LLM response)  │ │ │
│  │  │  - EmbeddingService (vector embeddings)        │ │ │
│  │  └──────────────────────────────────────────────────┘ │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                           ↑ TCP/IP
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                   External Services                         │
│                                                               │
│  ┌────────────────────────┐  ┌─────────────────────────┐  │
│  │   MongoDB Database     │  │   OpenAI API Services  │  │
│  │  - Users Collection    │  │  - GPT-3.5-turbo       │  │
│  │  - Documents Collection│  │  - Text Embeddings     │  │
│  │  - Chat History        │  │                        │  │
│  └────────────────────────┘  └─────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

---

## 📊 Data Flow Architecture

### User Registration & Login Flow

```
User Input → Frontend Form
    ↓
API Request (POST /auth/register or /auth/login)
    ↓
Backend Route Handler
    ↓
SecurityUtils (password hashing/verification)
    ↓
Database (MongoDB)
    ↓
JWT Token Generation
    ↓
Response to Frontend
    ↓
Store Token in LocalStorage
    ↓
Redirect to Dashboard
```

### Document Upload & Processing Flow

```
User Selects File → Frontend Upload Component
    ↓
Drag & Drop or File Select
    ↓
File Validation (type, size)
    ↓
FormData with file → Backend (POST /documents/upload)
    ↓
Backend Route Handler
    ↓
Save File to Disk
    ↓
DocumentProcessor.extract_text() → Extract text content
    ↓
DocumentProcessor.chunk_text() → Split into chunks (500 words)
    ↓
EmbeddingService.generate_embeddings() → Call OpenAI API
    ↓
Store in MongoDB:
- Raw text content
- Chunks array
- Embeddings vectors
- Metadata (filename, size, date)
    ↓
Return document_id to Frontend
    ↓
Add document to sidebar list
```

### Chat & RAG Flow

```
User Types Question → Chat Input
    ↓
Send Message (POST /chat)
    ↓
Backend Chat Route Handler
    ↓
Get Document from MongoDB
    ↓
RAGService.retrieve_context():
   - Generate query embedding (OpenAI API)
   - Calculate cosine similarity with all chunk embeddings
   - Sort by similarity score
   - Return top-3 chunks
    ↓
Concatenate relevant chunks as context
    ↓
RAGService.generate_response():
   - Create prompt with context + user question
   - Call OpenAI GPT-3.5-turbo
   - Get response
    ↓
Save conversation to MongoDB
    ↓
Return response + source chunks to Frontend
    ↓
Display in Chat Interface with animation
    ↓
Add to Chat History Sidebar
```

---

## 🗂️ Directory Structure & Responsibilities

### Frontend Structure

```
frontend/
├── src/
│   ├── components/           # Reusable React components
│   │   ├── DocumentUpload.jsx       # Upload component
│   │   ├── ChatInterface.jsx        # Chat component
│   │   ├── DocumentList.jsx         # Documents list
│   │   ├── UserProfile.jsx          # User profile
│   │   └── ProtectedRoute.jsx       # Route guard
│   │
│   ├── pages/                # Page-level components
│   │   ├── Landing.jsx              # Landing page
│   │   ├── Login.jsx                # Login page
│   │   ├── Register.jsx             # Register page
│   │   └── Dashboard.jsx            # Main dashboard
│   │
│   ├── hooks/                # Custom React hooks
│   │   └── useAuthStore.js          # Auth state management
│   │
│   ├── utils/                # Utility functions
│   │   └── (api helpers, formatters, etc.)
│   │
│   ├── styles/               # CSS and styling
│   │   └── index.css                # Global styles
│   │
│   ├── App.jsx               # Root component
│   └── main.jsx              # App entry point
│
├── index.html                # HTML template
├── package.json              # Dependencies
├── vite.config.js            # Vite configuration
├── tailwind.config.js        # Tailwind CSS config
└── postcss.config.js         # PostCSS config
```

### Backend Structure

```
backend/
├── app/
│   ├── api/                  # API endpoints
│   │   ├── auth.py                 # Authentication routes
│   │   ├── documents.py            # Document routes
│   │   └── chat.py                 # Chat routes
│   │
│   ├── models/               # Pydantic schemas
│   │   └── schemas.py              # Request/response models
│   │
│   ├── services/             # Business logic
│   │   ├── document_processor.py    # Text extraction & chunking
│   │   └── rag_service.py          # RAG & embeddings logic
│   │
│   ├── utils/                # Utilities
│   │   ├── database.py             # MongoDB connection
│   │   └── security.py             # JWT & password utils
│   │
│   └── lifespan.py           # App lifecycle
│
├── main.py                   # Application entry point
├── requirements.txt          # Python dependencies
└── .env.example              # Environment template
```

---

## 🔄 Component Interaction

### Frontend Components

```
App.jsx (Root)
├── Landing.jsx
├── Login.jsx
├── Register.jsx
└── Dashboard.jsx
    ├── DocumentUpload.jsx
    ├── DocumentList.jsx
    ├── ChatInterface.jsx
    └── UserProfile.jsx
```

### Backend Modules

```
FastAPI App
├── Auth Service
│   ├── Registration
│   ├── Login
│   └── Logout
│
├── Document Service
│   ├── Document Upload
│   ├── List Documents
│   └── Delete Document
│
└── Chat Service
    ├── Send Message
    ├── Retrieve Context
    └── Get History
```

---

## 🗄️ Database Schema

### MongoDB Collections

#### Users Collection
```json
{
  "_id": ObjectId("..."),
  "name": "John Doe",
  "email": "john@example.com",
  "password": "$2b$12$...",  // bcrypt hash
  "created_at": ISODate("2024-01-15T10:30:00Z")
}
```

#### Documents Collection
```json
{
  "_id": ObjectId("..."),
  "user_id": ObjectId("..."),
  "filename": "analysis.pdf",
  "file_path": "uploads/user_id_analysis.pdf",
  "file_size": 2048576,
  "file_type": "application/pdf",
  "text_content": "Full extracted text...",
  "chunks": ["chunk1", "chunk2", ...],
  "embeddings": [[0.1, 0.2, ...], [0.3, 0.4, ...], ...],
  "upload_date": ISODate("2024-01-15T10:30:00Z"),
  "pages": 15
}
```

#### Chat History Collection
```json
{
  "_id": ObjectId("..."),
  "user_id": ObjectId("..."),
  "document_id": ObjectId("..."),
  "messages": [
    {
      "role": "user",
      "content": "What is the main topic?",
      "timestamp": ISODate("2024-01-15T10:30:00Z")
    },
    {
      "role": "assistant",
      "content": "The main topic is...",
      "timestamp": ISODate("2024-01-15T10:31:00Z")
    }
  ],
  "created_at": ISODate("2024-01-15T10:30:00Z"),
  "updated_at": ISODate("2024-01-15T10:31:00Z")
}
```

---

## 🔌 Integration Points

### External APIs

1. **OpenAI API**
   - Text Embeddings (text-embedding-3-small)
   - Chat Completions (GPT-3.5-turbo)
   - Error handling for rate limits and failures

2. **MongoDB**
   - Connection pooling
   - Transactions (future)
   - Backup & recovery (future)

---

## 🛡️ Security Architecture

### Authentication Flow
1. User credentials sent (HTTPS only in production)
2. Password verified against bcrypt hash
3. JWT token generated with 30-min expiration
4. Token stored in browser localStorage
5. Token included in Authorization header for protected requests
6. Server validates token signature and expiration

### Data Protection
- Passwords hashed with bcrypt (rounds: 12)
- API keys stored in environment variables
- CORS restricts cross-origin requests
- User data isolated by user_id

---

## ⚡ Performance Optimization

### Frontend
- Code splitting via React Router
- Lazy loading of components
- Tailwind CSS purging unused styles
- Vite HMR for fast development

### Backend
- MongoDB indexes on user_id, document_id
- Batch API calls for embeddings
- Gzip compression for responses
- Async/await for non-blocking operations

### Database
- Connection pooling
- Query optimization with indexes
- Efficient vector similarity search
