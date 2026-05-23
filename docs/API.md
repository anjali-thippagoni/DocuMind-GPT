# API Reference Guide

## Base URL
```
http://localhost:8000/api
```

## Authentication
All protected endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer {access_token}
```

## Error Responses
All errors follow this format:
```json
{
  "detail": "Error message"
}
```

## Rate Limiting
Rate limiting will be applied per IP address:
- 100 requests per minute for authenticated users
- 20 requests per minute for unauthenticated endpoints

---

## Authentication API

### Register User
Create a new user account.

**Endpoint:** `POST /auth/register`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "SecurePassword123!"
}
```

**Response (200):**
```json
{
  "message": "User registered successfully",
  "user_id": "507f1f77bcf86cd799439011"
}
```

**Error Responses:**
- `400` - Email already registered
- `422` - Validation error

---

### Login User
Authenticate and get access token.

**Endpoint:** `POST /auth/login`

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "SecurePassword123!"
}
```

**Response (200):**
```json
{
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
  "token_type": "bearer",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "created_at": "2024-01-15T10:30:00"
  }
}
```

**Error Responses:**
- `401` - Invalid credentials

---

### Logout
Logout current user.

**Endpoint:** `POST /auth/logout`

**Headers:**
```
Authorization: Bearer {access_token}
```

**Response (200):**
```json
{
  "message": "Logged out successfully"
}
```

---

## Documents API

### Upload Document
Upload a new document for analysis.

**Endpoint:** `POST /documents/upload`

**Headers:**
```
Authorization: Bearer {access_token}
Content-Type: multipart/form-data
```

**Request:**
- `file` - PDF, TXT, or DOCX file (max 50MB)

**Response (200):**
```json
{
  "message": "Document uploaded successfully",
  "document_id": "507f1f77bcf86cd799439011",
  "filename": "analysis.pdf",
  "chunks": 15
}
```

**Error Responses:**
- `400` - Invalid file type
- `413` - File too large
- `500` - Processing error

---

### List Documents
Get all uploaded documents for the current user.

**Endpoint:** `GET /documents/list`

**Headers:**
```
Authorization: Bearer {access_token}
```

**Response (200):**
```json
[
  {
    "id": "507f1f77bcf86cd799439011",
    "filename": "analysis.pdf",
    "file_size": 2048576,
    "pages": 15,
    "upload_date": "2024-01-15T10:30:00"
  },
  {
    "id": "507f1f77bcf86cd799439012",
    "filename": "report.docx",
    "file_size": 1024576,
    "pages": 8,
    "upload_date": "2024-01-16T14:22:00"
  }
]
```

---

### Delete Document
Remove a document from the system.

**Endpoint:** `DELETE /documents/{document_id}`

**Headers:**
```
Authorization: Bearer {access_token}
```

**Response (200):**
```json
{
  "message": "Document deleted successfully"
}
```

**Error Responses:**
- `404` - Document not found

---

## Chat API

### Send Message
Send a message and get a response based on the document content.

**Endpoint:** `POST /chat`

**Headers:**
```
Authorization: Bearer {access_token}
Content-Type: application/json
```

**Request Body:**
```json
{
  "document_id": "507f1f77bcf86cd799439011",
  "message": "What are the main points discussed in this document?"
}
```

**Response (200):**
```json
{
  "response": "The main points discussed in this document include: 1) The importance of semantic search in RAG systems... 2) How embeddings improve context retrieval... 3) Best practices for chunking large documents...",
  "sources": [
    "This is the first relevant chunk from the document that helped generate the response...",
    "This is the second relevant chunk that provided additional context..."
  ]
}
```

**Error Responses:**
- `404` - Document not found
- `500` - Error processing chat

---

### Get Chat History
Retrieve conversation history for a specific document.

**Endpoint:** `GET /chat/history/{document_id}`

**Headers:**
```
Authorization: Bearer {access_token}
```

**Query Parameters:**
- `limit` (optional) - Number of conversations to retrieve (default: 50)
- `offset` (optional) - Pagination offset (default: 0)

**Response (200):**
```json
[
  {
    "id": "507f1f77bcf86cd799439013",
    "messages": [
      {
        "role": "user",
        "content": "What is the main topic?",
        "timestamp": "2024-01-15T10:30:00"
      },
      {
        "role": "assistant",
        "content": "The main topic is semantic search and its applications...",
        "timestamp": "2024-01-15T10:31:00"
      }
    ],
    "created_at": "2024-01-15T10:30:00"
  }
]
```

---

## Status Codes

| Code | Meaning |
|------|---------|
| 200 | OK - Request successful |
| 400 | Bad Request - Invalid parameters |
| 401 | Unauthorized - Invalid or missing token |
| 404 | Not Found - Resource doesn't exist |
| 413 | Payload Too Large - File too big |
| 422 | Unprocessable Entity - Validation error |
| 500 | Internal Server Error - Server error |

---

## Examples

### Complete Flow Example

1. **Register User:**
```bash
curl -X POST http://localhost:8000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Alice Smith",
    "email": "alice@example.com",
    "password": "SecurePass123!"
  }'
```

2. **Login:**
```bash
curl -X POST http://localhost:8000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "SecurePass123!"
  }'
```

3. **Upload Document:**
```bash
curl -X POST http://localhost:8000/api/documents/upload \
  -H "Authorization: Bearer {access_token}" \
  -F "file=@document.pdf"
```

4. **Chat with Document:**
```bash
curl -X POST http://localhost:8000/api/chat \
  -H "Authorization: Bearer {access_token}" \
  -H "Content-Type: application/json" \
  -d '{
    "document_id": "507f1f77bcf86cd799439011",
    "message": "Summarize the main points"
  }'
```

---

## Webhooks (Future)

Webhooks will be available for:
- Document processing completion
- Chat response generation
- Error notifications

(Implementation coming soon)
