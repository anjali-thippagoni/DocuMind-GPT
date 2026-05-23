# DocuMind GPT - AI-Powered PDF Chat & Document Assistant

A full-stack web application that allows users to upload PDF/documents and intelligently chat with them using Generative AI and Retrieval-Augmented Generation (RAG).

## 🌟 Features

### Authentication
- User Signup/Login with JWT
- Secure password hashing with bcrypt
- User session management
- Protected API routes

### Document Management
- Upload PDF, TXT, DOCX files
- Drag-and-drop upload UI
- File validation and storage
- Display uploaded documents list
- Delete documents

### AI Chat System
- Chat with uploaded documents
- Context-aware responses using RAG
- Conversational memory
- Semantic search with embeddings
- Chat history saving
- Support for multiple documents

### UI/UX
- Modern SaaS dashboard design
- Glassmorphism cards and effects
- Smooth Framer Motion animations
- Gradient buttons and text
- Dark theme
- Mobile responsive design
- Loading indicators and toast notifications

## 🛠️ Tech Stack

### Frontend
- **React.js** - UI library
- **Tailwind CSS** - Styling
- **Framer Motion** - Animations
- **Vite** - Build tool
- **Axios** - HTTP client
- **Zustand** - State management
- **React Router** - Navigation
- **Lucide React** - Icons

### Backend
- **Python 3.9+**
- **FastAPI** - Web framework
- **MongoDB** - Database
- **PyJWT** - JWT authentication
- **Passlib + Bcrypt** - Password hashing
- **PyPDF2** - PDF text extraction
- **python-docx** - DOCX processing
- **OpenAI API** - LLM for responses
- **NumPy** - Vector operations

### AI/NLP
- **OpenAI GPT-3.5-turbo** - Language model
- **Text Embeddings** - Semantic search
- **RAG (Retrieval-Augmented Generation)** - Context-aware responses

## 📋 Prerequisites

- Node.js 16+ and npm
- Python 3.9+
- MongoDB (local or Atlas)
- OpenAI API key

## 🚀 Installation

### 1. Clone and Setup

```bash
cd documind-gpt
```

### 2. Frontend Setup

```bash
cd frontend
npm install
```

Create `.env.local`:
```
VITE_API_URL=http://localhost:8000
```

### 3. Backend Setup

```bash
cd ../backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

pip install -r requirements.txt
```

Create `.env`:
```
MONGO_URL=mongodb://localhost:27017
DB_NAME=documind_gpt
SECRET_KEY=your-secret-key-here
OPENAI_API_KEY=your-openai-api-key-here
```

## 🏃 Running the Application

### Development Mode

**Terminal 1 - Backend:**
```bash
cd backend
source venv/bin/activate
python main.py
# Server runs on http://localhost:8000
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
# App runs on http://localhost:3000 or http://localhost:5173
```

### Production Build

Frontend:
```bash
cd frontend
npm run build
# Output in dist/
```

## 📚 API Documentation

### Authentication Endpoints

#### Register
```
POST /api/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "secure-password"
}
```

#### Login
```
POST /api/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "secure-password"
}

Response:
{
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "token_type": "bearer",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "created_at": "2024-01-15T10:30:00"
  }
}
```

### Document Endpoints

#### Upload Document
```
POST /api/documents/upload
Authorization: Bearer {token}
Content-Type: multipart/form-data

file: [PDF/TXT/DOCX file]

Response:
{
  "message": "Document uploaded successfully",
  "document_id": "507f1f77bcf86cd799439011",
  "filename": "sample.pdf",
  "chunks": 10
}
```

#### List Documents
```
GET /api/documents/list
Authorization: Bearer {token}

Response:
[
  {
    "id": "507f1f77bcf86cd799439011",
    "filename": "sample.pdf",
    "file_size": 2048576,
    "pages": 10,
    "upload_date": "2024-01-15T10:30:00"
  }
]
```

#### Delete Document
```
DELETE /api/documents/{document_id}
Authorization: Bearer {token}
```

### Chat Endpoints

#### Send Message
```
POST /api/chat
Authorization: Bearer {token}
Content-Type: application/json

{
  "document_id": "507f1f77bcf86cd799439011",
  "message": "What is the main topic of this document?"
}

Response:
{
  "response": "The main topic of this document is...",
  "sources": [
    "Relevant chunk 1...",
    "Relevant chunk 2..."
  ]
}
```

#### Get Chat History
```
GET /api/chat/history/{document_id}
Authorization: Bearer {token}

Response:
[
  {
    "id": "507f1f77bcf86cd799439011",
    "messages": [
      {
        "role": "user",
        "content": "What is the main topic?",
        "timestamp": "2024-01-15T10:30:00"
      },
      {
        "role": "assistant",
        "content": "The main topic is...",
        "timestamp": "2024-01-15T10:31:00"
      }
    ],
    "created_at": "2024-01-15T10:30:00"
  }
]
```

## 📁 Project Structure

```
documind-gpt/
├── frontend/
│   ├── src/
│   │   ├── components/          # React components
│   │   ├── pages/               # Page components
│   │   ├── hooks/               # Custom React hooks
│   │   ├── utils/               # Utility functions
│   │   ├── styles/              # CSS and Tailwind
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── public/
│   ├── index.html
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   └── postcss.config.js
│
├── backend/
│   ├── app/
│   │   ├── api/                 # API endpoints
│   │   │   ├── auth.py
│   │   │   ├── documents.py
│   │   │   └── chat.py
│   │   ├── models/              # Pydantic schemas
│   │   ├── services/            # Business logic
│   │   │   ├── document_processor.py
│   │   │   └── rag_service.py
│   │   ├── utils/               # Utilities
│   │   │   ├── database.py
│   │   │   └── security.py
│   │   └── lifespan.py
│   ├── main.py                  # Application entry point
│   ├── requirements.txt
│   ├── .env.example
│   └── .env
│
├── uploads/                     # Uploaded documents
├── vector_store/                # Vector embeddings
├── docs/                        # Documentation
├── .gitignore
├── package.json                 # Monorepo config
└── README.md
```

## 🔐 Security Features

- JWT-based authentication
- Password hashing with bcrypt
- CORS protection
- Rate limiting ready
- Environment variable management
- Secure API routes with dependency injection

## 🚀 Deployment

### Frontend Deployment (Vercel)

1. Push to GitHub
2. Connect repository to Vercel
3. Set environment variables
4. Deploy

### Backend Deployment (Render)

1. Push to GitHub
2. Create new Web Service on Render
3. Set environment variables:
   ```
   MONGO_URL=mongodb+srv://...
   SECRET_KEY=...
   OPENAI_API_KEY=...
   ```
4. Deploy

### Database (MongoDB Atlas)

1. Create MongoDB Atlas account
2. Create a cluster
3. Get connection string
4. Set `MONGO_URL` in environment

## 📊 Performance Optimization

- Text chunking with overlap for better context
- Vector embeddings for semantic search
- MongoDB indexing for fast queries
- Gzip compression in API responses
- Lazy loading of components

## 🔄 Future Enhancements

- [ ] Multi-document conversation
- [ ] Chat export to PDF
- [ ] Real-time collaboration
- [ ] Custom LLM model selection
- [ ] Advanced RAG with re-ranking
- [ ] File preview on dashboard
- [ ] Conversation sharing
- [ ] Advanced analytics
- [ ] Voice input/output
- [ ] Mobile app (React Native)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📧 Contact

For questions or feedback, please open an issue on GitHub.

## 🙏 Acknowledgments

- OpenAI for GPT and Embeddings API
- FastAPI community
- React community
- Tailwind CSS
- All contributors and users

---

Built with ❤️ for document-powered AI conversations
